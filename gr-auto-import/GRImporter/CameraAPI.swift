import Foundation

/// 리코 GR 카메라가 Wi-Fi 모드에서 여는 HTTP API 클라이언트.
/// GR II / III / IIIx / IV 공통 (기본 주소 http://192.168.0.1)
struct CameraAPI {
    var baseURL = URL(string: "http://192.168.0.1")!

    struct Props: Decodable {
        let model: String?
        let battery: Int?
    }

    struct PhotoDir: Decodable {
        let name: String
        let files: [String]
    }

    private struct PhotoList: Decodable {
        let dirs: [PhotoDir]
    }

    private var session: URLSession {
        let config = URLSessionConfiguration.default
        config.timeoutIntervalForRequest = 8
        config.timeoutIntervalForResource = 300
        return URLSession(configuration: config)
    }

    /// 카메라 연결 확인 + 모델/배터리 정보
    func fetchProps() async throws -> Props {
        let url = baseURL.appendingPathComponent("v1/props")
        let (data, _) = try await session.data(from: url)
        return try JSONDecoder().decode(Props.self, from: data)
    }

    /// 카메라 안의 전체 사진 목록
    func fetchPhotoList() async throws -> [PhotoDir] {
        let url = baseURL.appendingPathComponent("v1/photos")
        let (data, _) = try await session.data(from: url)
        return try JSONDecoder().decode(PhotoList.self, from: data).dirs
    }

    /// 사진 한 장 다운로드 (원본)
    func downloadPhoto(dir: String, file: String) async throws -> Data {
        let url = baseURL
            .appendingPathComponent("v1/photos")
            .appendingPathComponent(dir)
            .appendingPathComponent(file)
        let (data, response) = try await session.data(from: url)
        guard let http = response as? HTTPURLResponse, http.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        return data
    }

    /// 카메라 전원 끄기
    func powerOff() async {
        var request = URLRequest(url: baseURL.appendingPathComponent("v1/device/finish"))
        request.httpMethod = "POST"
        _ = try? await session.data(for: request)
    }
}
