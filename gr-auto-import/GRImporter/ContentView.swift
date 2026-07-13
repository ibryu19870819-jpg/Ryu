import SwiftUI

struct ContentView: View {
    @StateObject private var manager = ImportManager()
    @State private var isWorking = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                statusCard

                Button {
                    guard !isWorking else { return }
                    isWorking = true
                    Task {
                        await manager.importNewPhotos()
                        isWorking = false
                    }
                } label: {
                    Label(isWorking ? "가져오는 중..." : "새 사진 가져오기",
                          systemImage: "square.and.arrow.down.on.square")
                        .font(.title3.bold())
                        .frame(maxWidth: .infinity)
                        .padding()
                }
                .buttonStyle(.borderedProminent)
                .disabled(isWorking)

                VStack(alignment: .leading, spacing: 12) {
                    Toggle("RAW(DNG)도 가져오기", isOn: $manager.includeRAW)
                    Toggle("끝나면 카메라 전원 끄기", isOn: $manager.powerOffWhenDone)
                }
                .padding(.horizontal, 4)

                if !manager.log.isEmpty {
                    ScrollView {
                        VStack(alignment: .leading, spacing: 4) {
                            ForEach(Array(manager.log.enumerated()), id: \.offset) { _, line in
                                Text(line)
                                    .font(.footnote)
                                    .foregroundStyle(.secondary)
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    .frame(maxHeight: 160)
                }

                Spacer()

                Text("카메라 Wi-Fi를 켜고, 아이폰을 GR_XXXXXX에 연결한 뒤 버튼을 누르세요.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
            .padding()
            .navigationTitle("GR Importer")
            .toolbar {
                Menu {
                    Button(role: .destructive) {
                        manager.resetHistory()
                    } label: {
                        Label("받은 기록 초기화", systemImage: "arrow.counterclockwise")
                    }
                } label: {
                    Image(systemName: "ellipsis.circle")
                }
            }
        }
    }

    @ViewBuilder
    private var statusCard: some View {
        VStack(spacing: 8) {
            switch manager.status {
            case .idle:
                Image(systemName: "camera")
                    .font(.system(size: 40))
                Text("대기 중")
            case .searching:
                ProgressView()
                Text("카메라 찾는 중...")
            case .connected(let model, let battery):
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 40))
                    .foregroundStyle(.green)
                Text(model)
                if let battery { Text("배터리 \(battery)%").font(.caption) }
            case .importing(let done, let total):
                ProgressView(value: Double(done), total: Double(total))
                Text("\(done + 1) / \(total)장 받는 중...")
            case .finished(let imported, let failed):
                Image(systemName: imported > 0 ? "photo.badge.checkmark" : "checkmark.circle")
                    .font(.system(size: 40))
                    .foregroundStyle(.green)
                Text(imported > 0 ? "\(imported)장을 사진 앱에 저장했어요" : "이미 전부 받았어요")
                if failed > 0 { Text("\(failed)장 실패").font(.caption).foregroundStyle(.red) }
            case .error(let message):
                Image(systemName: "exclamationmark.triangle.fill")
                    .font(.system(size: 40))
                    .foregroundStyle(.orange)
                Text(message)
                    .font(.callout)
                    .multilineTextAlignment(.center)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 28)
        .background(.quaternary.opacity(0.5), in: RoundedRectangle(cornerRadius: 16))
    }
}

#Preview {
    ContentView()
}
