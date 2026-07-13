import Foundation
import Photos
import UIKit

/// 새 사진만 골라 내려받아 사진 앱에 저장하는 핵심 로직.
/// 받은 파일 목록은 UserDefaults에 기록해 중복 저장을 막는다.
@MainActor
final class ImportManager: ObservableObject {

    enum Status: Equatable {
        case idle
        case searching
        case connected(model: String, battery: Int?)
        case importing(done: Int, total: Int)
        case finished(imported: Int, failed: Int)
        case error(String)
    }

    @Published var status: Status = .idle
    @Published var includeRAW = false
    @Published var powerOffWhenDone = false
    @Published var log: [String] = []

    private let api = CameraAPI()
    private let downloadedKey = "downloadedPhotos"
    private var backgroundTask: UIBackgroundTaskIdentifier = .invalid

    private var downloaded: Set<String> {
        get { Set(UserDefaults.standard.stringArray(forKey: downloadedKey) ?? []) }
        set { UserDefaults.standard.set(Array(newValue), forKey: downloadedKey) }
    }

    /// 메인 동작: 연결 확인 → 목록 조회 → 새 사진만 다운로드 → 사진 앱 저장
    func importNewPhotos() async {
        // 홈 화면으로 나가도 iOS가 허용하는 동안 전송이 이어지도록 백그라운드 작업 등록
        backgroundTask = UIApplication.shared.beginBackgroundTask { [weak self] in
            self?.endBackgroundTask()
        }
        defer { endBackgroundTask() }

        status = .searching
        let props: CameraAPI.Props
        do {
            props = try await api.fetchProps()
        } catch {
            status = .error("카메라를 찾을 수 없어요.\n설정 → Wi-Fi에서 GR_XXXXXX에 연결됐는지 확인하세요.")
            return
        }
        status = .connected(model: props.model ?? "RICOH GR", battery: props.battery)

        guard await ensurePhotoPermission() else {
            status = .error("사진 앱 저장 권한이 필요해요.\n설정 → GR Importer → 사진 → '추가만 허용'을 켜주세요.")
            return
        }

        let dirs: [CameraAPI.PhotoDir]
        do {
            dirs = try await api.fetchPhotoList()
        } catch {
            status = .error("사진 목록을 불러오지 못했어요. 카메라 연결을 확인해주세요.")
            return
        }

        var already = downloaded
        var todo: [(dir: String, file: String)] = []
        for dir in dirs {
            for file in dir.files {
                let key = "\(dir.name)/\(file)"
                if already.contains(key) { continue }
                if !includeRAW && file.uppercased().hasSuffix(".DNG") { continue }
                todo.append((dir.name, file))
            }
        }

        if todo.isEmpty {
            appendLog("새로 받을 사진이 없어요.")
            status = .finished(imported: 0, failed: 0)
            return
        }

        appendLog("새 사진 \(todo.count)장 발견")
        var imported = 0
        var failed = 0
        for (index, item) in todo.enumerated() {
            status = .importing(done: index, total: todo.count)
            do {
                let data = try await api.downloadPhoto(dir: item.dir, file: item.file)
                try await saveToPhotoLibrary(data: data, filename: item.file)
                already.insert("\(item.dir)/\(item.file)")
                downloaded = already   // 한 장마다 기록 → 중간에 끊겨도 이어받기
                imported += 1
            } catch {
                failed += 1
                appendLog("실패: \(item.file)")
            }
        }

        if powerOffWhenDone && failed == 0 {
            await api.powerOff()
            appendLog("카메라 전원을 껐어요.")
        }
        appendLog("완료 — \(imported)장 저장" + (failed > 0 ? ", \(failed)장 실패" : ""))
        status = .finished(imported: imported, failed: failed)
    }

    /// 받은 기록 초기화 (전체 다시 받기용)
    func resetHistory() {
        downloaded = []
        appendLog("받은 기록을 초기화했어요. 다음 실행 때 전체를 다시 받습니다.")
    }

    // MARK: - 사진 앱 저장

    private func ensurePhotoPermission() async -> Bool {
        let current = PHPhotoLibrary.authorizationStatus(for: .addOnly)
        if current == .authorized || current == .limited { return true }
        let granted = await PHPhotoLibrary.requestAuthorization(for: .addOnly)
        return granted == .authorized || granted == .limited
    }

    private func saveToPhotoLibrary(data: Data, filename: String) async throws {
        try await PHPhotoLibrary.shared().performChanges {
            let request = PHAssetCreationRequest.forAsset()
            let options = PHAssetResourceCreationOptions()
            options.originalFilename = filename
            request.addResource(with: .photo, data: data, options: options)
        }
    }

    private func appendLog(_ message: String) {
        log.append(message)
    }

    private func endBackgroundTask() {
        if backgroundTask != .invalid {
            UIApplication.shared.endBackgroundTask(backgroundTask)
            backgroundTask = .invalid
        }
    }
}
