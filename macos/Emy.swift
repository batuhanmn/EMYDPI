import SwiftUI
import AppKit
import ServiceManagement

private let repository = "https://github.com/yigitislamoglu/EMYDPI"
private let version = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "0"
#if arch(arm64)
private let architecture = "arm64"
#else
private let architecture = "x86_64"
#endif

@MainActor
final class Controller: ObservableObject {
    @Published var running = false
    @Published var busy = false
    @Published var notice = ""
    @Published var report = ""
    @Published var modes: [String] = []
    @Published var login = SMAppService.mainApp.status == .enabled
    @Published var updateURL: URL?
    @Published var updateText = ""
    @Published var discord = UserDefaults.standard.object(forKey: "discord") as? Bool ?? true {
        didSet { UserDefaults.standard.set(discord, forKey: "discord") }
    }
    @Published var roblox = UserDefaults.standard.bool(forKey: "roblox") {
        didSet { UserDefaults.standard.set(roblox, forKey: "roblox") }
    }
    @Published var mode = UserDefaults.standard.string(forKey: "mode") ?? "auto" {
        didSet { UserDefaults.standard.set(mode, forKey: "mode") }
    }
    private var engine: Process?
    private var stopping = false
    var selected: [String] { (discord ? ["Discord"] : []) + (roblox ? ["Roblox"] : []) }
    private var arguments: [String] { ["--mode", mode, "--services"] + selected }
    private func process(_ args: [String]) -> Process {
        let p = Process()
        p.executableURL = Bundle.main.bundleURL.appendingPathComponent("Contents/Helpers/emy-engine")
        p.arguments = args
        return p
    }

    func read(_ action: String) {
        guard !busy else { return }
        busy = true
        let p = process([action] + (action == "test" ? arguments : []))
        let pipe = Pipe()
        p.standardOutput = pipe
        if action != "modes" { report = "" }
        notice = action == "test" ? "DNS ve HTTPS baÄŸlantÄ±larÄ± deneniyorâ€¦" : ""
        do { try p.run() } catch {
            busy = false
            notice = error.localizedDescription
            return
        }
        DispatchQueue.global().async {
            let text = String(decoding: pipe.fileHandleForReading.readDataToEndOfFile(), as: UTF8.self)
            p.waitUntilExit()
            DispatchQueue.main.async {
                self.busy = false
                self.notice = ""
                if action == "modes" && p.terminationStatus == 0 {
                    self.modes = text.split(separator: "\n").map(String.init)
                    if !self.modes.contains(self.mode) { self.mode = "auto" }
                } else if action == "clean" && p.terminationStatus == 0 {
                    self.notice = "EMYDPI yÃ¶nlendirmeleri kaldÄ±rÄ±ldÄ±."
                } else {
                    self.report = text.isEmpty ? "Motor Ã§alÄ±ÅŸtÄ±rÄ±lamadÄ±." : text
                }
            }
        }
    }

    func toggle() {
        if let p = engine {
            stopping = true
            busy = true
            notice = "Durduruluyorâ€¦"
            p.terminate()
            return
        }
        guard !selected.isEmpty else { return }
        busy = true
        stopping = false
        notice = "YÃ¶nlendirme iÃ§in macOS izni bekleniyorâ€¦"
        let p = process(["serve", "--parent", String(ProcessInfo.processInfo.processIdentifier)] + arguments)
        let pipe = Pipe()
        p.standardOutput = pipe
        engine = p
        do { try p.run() } catch {
            busy = false
            engine = nil
            notice = error.localizedDescription
            return
        }
        DispatchQueue.global().async {
            let message = String(decoding: pipe.fileHandleForReading.availableData, as: UTF8.self)
            DispatchQueue.main.async {
                if message.hasPrefix("READY") {
                    self.running = true
                    self.busy = false
                    self.notice = "BaÄŸlantÄ± iÃ§in aÃ§Ä±k uygulamalarÄ± yeniden baÅŸlatabilirsin."
                }
            }
            p.waitUntilExit()
            DispatchQueue.main.async {
                self.running = false
                self.busy = false
                self.engine = nil
                self.notice = self.stopping ? "Durduruldu." :
                    (message.hasPrefix("Hata") ? message : "Motor durdu. Gerekirse yÃ¶nlendirmeleri temizle.")
            }
        }
    }

    func setLogin(_ enable: Bool) {
        do {
            if enable { try SMAppService.mainApp.register() }
            else { try SMAppService.mainApp.unregister() }
            login = SMAppService.mainApp.status == .enabled
            if enable && !login { SMAppService.openSystemSettingsLoginItems() }
        } catch { notice = error.localizedDescription }
    }

    func checkUpdates() async {
        struct Release: Decodable {
            struct Asset: Decodable { let name: String }
            let tag_name: String
            let assets: [Asset]
            let draft: Bool
        }
        updateText = "SÃ¼rÃ¼mler kontrol ediliyorâ€¦"
        do {
            let url = URL(string: "https://api.github.com/repos/yigitislamoglu/EMYDPI/releases?per_page=50")!
            let (data, _) = try await URLSession.shared.data(from: url)
            let releases = try JSONDecoder().decode([Release].self, from: data)
            let candidates = releases.filter {
                !$0.draft && $0.assets.contains { $0.name == "EMYDPI-macOS-\(architecture).dmg" }
            }
            guard let release = candidates.first else {
                updateText = "Bu Mac iÃ§in yayÄ±mlanmÄ±ÅŸ paket bulunamadÄ±."
                return
            }
            let latest = String(release.tag_name.drop(while: { !$0.isNumber }))
            if latest.compare(version, options: .numeric) == .orderedDescending {
                updateText = "Yeni sÃ¼rÃ¼m Â· \(release.tag_name)"
                updateURL = URL(string: repository + "/releases/tag/")?.appendingPathComponent(release.tag_name)
            } else { updateText = "SÃ¼rÃ¼m gÃ¼ncel." }
        } catch { updateText = "GitHub sÃ¼rÃ¼mlerine ulaÅŸÄ±lamadÄ±." }
    }
}

struct Dashboard: View {
    @ObservedObject var model: Controller
    @State private var tab = 0
    @AppStorage("checkUpdates") var automatic = true
    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            HStack(spacing: 12) {
                Image(systemName: "network").font(.largeTitle).foregroundStyle(.teal)
                VStack(alignment: .leading) {
                    Text("EMYDPI").font(.title2.bold())
                    Text("macOS Â· \(version)").foregroundStyle(.secondary)
                }
                Spacer()
                if model.busy { ProgressView().controlSize(.small) }
                Label(model.running ? "Ã‡alÄ±ÅŸÄ±yor" : "KapalÄ±", systemImage: "circle.fill")
                    .foregroundStyle(model.running ? Color.green : .secondary)
                Button(model.running ? "Durdur" : "BaÅŸlat") { model.toggle() }
                    .buttonStyle(.borderedProminent)
                    .disabled(model.busy || model.selected.isEmpty)
            }
            Picker("Sayfa", selection: $tab) {
                Text("BaÄŸlantÄ±").tag(0)
                Text("TanÄ± ve gÃ¼nlÃ¼k").tag(1)
                Text("Ayarlar").tag(2)
            }.pickerStyle(.segmented).labelsHidden()
            if tab == 0 {
                Form {
                    Section("Servisler") {
                        Toggle("Discord", isOn: $model.discord)
                        Toggle("Roblox", isOn: $model.roblox)
                    }
                    Picker("YÃ¶ntem", selection: $model.mode) {
                        Text("Otomatik").tag("auto")
                        ForEach(model.modes, id: \.self) { Text($0).tag($0) }
                    }
                    Text("BaÅŸlatÄ±nca seÃ§ili adresler bu Macâ€™te tÃ¼m kullanÄ±cÄ±lar iÃ§in yerel proxyâ€™ye yÃ¶nlendirilir. macOS yÃ¶netici izni ister. DurdurduÄŸunda yÃ¶nlendirme kaldÄ±rÄ±lÄ±r.")
                        .foregroundStyle(.secondary).fixedSize(horizontal: false, vertical: true)
                }.formStyle(.grouped).disabled(model.running || model.busy)
            } else if tab == 1 {
                HStack {
                    Button("BaÄŸlantÄ± testi") { model.read("test") }.disabled(model.selected.isEmpty)
                    Button("Discord tanÄ±sÄ±") { model.read("summary") }
                    Button("GÃ¼nlÃ¼k") {
                        let path = FileManager.default.homeDirectoryForCurrentUser.appendingPathComponent("Library/Application Support/EMYDPI/emydpi.log")
                        model.report = (try? String(contentsOf: path, encoding: .utf8).components(separatedBy: "\n").suffix(80).joined(separator: "\n")) ?? "HenÃ¼z kayÄ±t yok."
                    }
                    Spacer()
                    Button("Kopyala") {
                        NSPasteboard.general.clearContents()
                        NSPasteboard.general.setString(model.report, forType: .string)
                    }.disabled(model.report.isEmpty)
                }.disabled(model.busy)
                ScrollView {
                    Text(model.report.isEmpty ? "Discord tanÄ±sÄ± son 5 dakikayÄ± Ã¶zetler. PaylaÅŸmadan Ã¶nce iÃ§eriÄŸi kontrol et." : model.report)
                        .font(.system(.body, design: .monospaced)).textSelection(.enabled)
                        .frame(maxWidth: .infinity, alignment: .leading).padding()
                }.background(.background, in: RoundedRectangle(cornerRadius: 10))
            } else {
                Form {
                    Toggle("Oturum aÃ§Ä±ldÄ±ÄŸÄ±nda uygulamayÄ± aÃ§", isOn: Binding(get: { model.login }, set: model.setLogin))
                    Toggle("AÃ§Ä±lÄ±ÅŸta gÃ¼ncellemeleri kontrol et", isOn: $automatic)
                    HStack {
                        Button("GÃ¼ncellemeleri denetle") { Task { await model.checkUpdates() } }
                        if let link = model.updateURL { Link("SÃ¼rÃ¼mÃ¼ aÃ§", destination: link) }
                    }
                    if !model.updateText.isEmpty { Text(model.updateText) }
                    Button("Kalan yÃ¶nlendirmeleri temizle") { model.read("clean"); tab = 1 }
                        .disabled(model.busy || model.running)
                    Link("GitHubâ€™da sorun bildir", destination: URL(string: repository + "/issues/new/choose")!)
                }.formStyle(.grouped)
            }
            Text(model.notice).foregroundStyle(.secondary).lineLimit(2)
        }.padding(22).frame(minWidth: 610, minHeight: 480)
    }
}

@main
struct EmyApp: App {
    init() {
        if CommandLine.arguments.contains("--smoke-test") {
            let view = NSHostingView(rootView: Dashboard(model: Controller()))
            guard view.fittingSize.width > 0 else { exit(1) }
            print("SwiftUI dashboard OK")
            exit(0)
        }
    }
    @StateObject private var model = Controller()
    var body: some Scene {
        Window("EMYDPI", id: "main") {
            Dashboard(model: model).task {
                model.read("modes")
                if UserDefaults.standard.object(forKey: "checkUpdates") as? Bool ?? true {
                    await model.checkUpdates()
                }
            }
        }
        MenuBarExtra("EMYDPI", systemImage: model.running ? "network" : "circle.dotted") {
            MenuActions(model: model)
        }
    }
}

struct MenuActions: View {
    @Environment(\.openWindow) var openWindow
    @ObservedObject var model: Controller
    var body: some View {
        Button("EMYDPIâ€™yi aÃ§") {
            openWindow(id: "main")
            NSApp.activate(ignoringOtherApps: true)
        }
        Button(model.running ? "Durdur" : "BaÅŸlat") { model.toggle() }
            .disabled(model.busy || model.selected.isEmpty)
        Button("Ã‡Ä±k") { NSApp.terminate(nil) }
    }
}
