import SwiftUI

@main
struct NethuwaAimProApp: App {
    var body: some Scene { WindowGroup { ContentView() } }
}

struct ContentView: View {
    private let devices = ["iPhone 8","iPhone SE (2nd generation)","iPhone X","iPhone XR","iPhone XS","iPhone 11","iPhone 11 Pro","iPhone 11 Pro Max","iPhone 12 mini","iPhone 12","iPhone 12 Pro","iPhone 12 Pro Max","iPhone 13 mini","iPhone 13","iPhone 13 Pro","iPhone 13 Pro Max","iPhone 14","iPhone 14 Plus","iPhone 14 Pro","iPhone 14 Pro Max","iPhone 15","iPhone 15 Plus","iPhone 15 Pro","iPhone 15 Pro Max","iPhone 16e","iPhone 16","iPhone 16 Plus","iPhone 16 Pro","iPhone 16 Pro Max","iPhone 17","iPhone 17 Air","iPhone 17 Pro","iPhone 17 Pro Max","iPhone 18","iPhone 18 Pro","iPhone 18 Pro Max"]
    @State private var device = "iPhone SE (2nd generation)"
    @State private var values = [185.0,180.0,170.0,155.0,90.0,130.0,48.0]
    private let names = ["General","Red Dot","2X Scope","4X Scope","Sniper","Free Look","Fire Button Size (%)"]

    var body: some View {
        NavigationStack {
            ZStack {
                Color(red: 0.04, green: 0.025, blue: 0.07).ignoresSafeArea()
                ScrollView {
                    VStack(alignment: .leading, spacing: 18) {
                        Text("NETHUWA").font(.largeTitle.bold()).foregroundStyle(.white)
                        Text("AIM PRO · ALL iPHONES").font(.headline).foregroundStyle(.purple)
                        GroupBox("DEVICE") {
                            Picker("Choose iPhone", selection: $device) {
                                ForEach(devices, id: \\.self) { Text($0) }
                            }.pickerStyle(.menu)
                        }
                        GroupBox("SENSITIVITY CALIBRATOR · 0–200") {
                            ForEach(values.indices, id: \\.self) { i in
                                VStack(alignment: .leading) {
                                    HStack { Text(names[i]); Spacer(); Text("\\(Int(values[i]))").foregroundStyle(.purple) }
                                    Slider(value: $values[i], in: i == 6 ? 20...100 : 0...200, step: 1)
                                }.padding(.vertical, 5)
                            }
                            Button("Reset starter values") { values = [185,180,170,155,90,130,48] }
                        }
                        GroupBox("DNS PROFILE") {
                            Text("Install the included universal .mobileconfig manually in iOS Settings. An ordinary iOS app cannot silently install or toggle a managed DNS profile.")
                            Text("DNS does not provide aim lock, recoil removal, hitbox changes, or guaranteed lower ping.")
                        }
                        GroupBox("OPTIMIZER & PRACTICE") {
                            Text("Close unused apps, avoid overheating, check network stability, and practise manual drag aim in Training Ground.")
                        }
                        Text("Independent utility. Does not modify or automate Free Fire.")
                            .font(.caption).foregroundStyle(.secondary)
                    }.padding()
                }
            }.toolbar(.hidden, for: .navigationBar)
        }.preferredColorScheme(.dark)
    }
}
