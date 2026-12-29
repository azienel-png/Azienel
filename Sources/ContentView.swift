import SwiftUI

struct Patch: Identifiable {
    let id = UUID()
    let name: String
    let subtitle: String
    var isOn = false
}

struct ContentView: View {
    @State private var patches = [
        Patch(name: "Aim Drag", subtitle: "ACTIVATE PATCH"),
        Patch(name: "Aim Neck", subtitle: "ACTIVATE PATCH"),
        Patch(name: "Antenna", subtitle: "ACTIVATE PATCH"),
        Patch(name: "144 FPS", subtitle: "SIN ARCHIVOS ON"),
        Patch(name: "Aim Body", subtitle: "PATCH ACTIVE", isOn: true),
        Patch(name: "Aim Chest", subtitle: "ACTIVATE PATCH")
    ]

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            RadialGradient(
                colors: [Color.purple.opacity(0.35), .clear],
                center: .top,
                startRadius: 20,
                endRadius: 520
            )
            .ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 20) {
                    header
                    deviceStatus
                    patchHeader
                    patchGrid
                }
                .padding(.horizontal, 18)
                .padding(.top, 18)
                .padding(.bottom, 35)
            }
        }
        .preferredColorScheme(.dark)
    }

    private var header: some View {
        HStack(spacing: 14) {
            ZStack {
                Circle()
                    .fill(Color.white.opacity(0.12))
                    .frame(width: 62, height: 62)

                Image(systemName: "person.fill")
                    .font(.title)
                    .foregroundStyle(.white)

                Circle()
                    .trim(from: 0.15, to: 0.75)
                    .stroke(Color.purple, lineWidth: 3)
                    .frame(width: 68, height: 68)
                    .rotationEffect(.degrees(-35))
            }

            VStack(alignment: .leading, spacing: 3) {
                Text("AZIENEL EXTERNAL")
                    .font(.title3.bold())
                    .foregroundStyle(.white)

                Text("PATCH CONTROL CENTER")
                    .font(.caption.bold())
                    .tracking(2)
                    .foregroundStyle(.purple)
            }

            Spacer()

            Button {
            } label: {
                Image(systemName: "gearshape.fill")
                    .font(.title3)
                    .foregroundStyle(.purple)
                    .frame(width: 54, height: 54)
                    .background(Color.purple.opacity(0.12))
                    .clipShape(Circle())
                    .overlay(Circle().stroke(Color.purple.opacity(0.7)))
            }
        }
    }

    private var deviceStatus: some View {
        VStack(spacing: 16) {
            Label("DEVICE STATUS", systemImage: "shield.fill")
                .font(.subheadline.bold())
                .tracking(2)
                .foregroundStyle(.purple)

            statusRow(icon: "apple.logo", title: "iOS", value: UIDevice.current.systemVersion)
            statusRow(icon: "iphone", title: "Device", value: deviceIdentifier)
            statusRow(icon: "checkmark.seal.fill", title: "Support", value: "SUPPORTED", greenIcon: true)
        }
        .padding(20)
        .background(Color.white.opacity(0.035))
        .clipShape(RoundedRectangle(cornerRadius: 26))
        .overlay(
            RoundedRectangle(cornerRadius: 26)
                .stroke(Color.purple.opacity(0.55))
        )
    }

    private func statusRow(icon: String, title: String, value: String, greenIcon: Bool = false) -> some View {
        HStack {
            Image(systemName: icon)
                .foregroundStyle(greenIcon ? .green : .purple)
                .frame(width: 28)

            Text(title)
                .foregroundStyle(.gray)

            Spacer()

            Text(value)
                .bold()
                .foregroundStyle(.white)
        }
    }

    private var patchHeader: some View {
        HStack {
            Label("PATCH OPTIONS", systemImage: "bolt.fill")
                .font(.subheadline.bold())
                .tracking(1.5)
                .foregroundStyle(.purple)

            Spacer()

            Text("SELECT TO ENABLE")
                .font(.caption2)
                .tracking(1.5)
                .foregroundStyle(.gray)
        }
    }

    private var patchGrid: some View {
        LazyVGrid(
            columns: [GridItem(.flexible(), spacing: 14), GridItem(.flexible())],
            spacing: 14
        ) {
            ForEach($patches) { $patch in
                Button {
                    withAnimation(.spring(response: 0.35)) {
                        patch.isOn.toggle()
                    }
                } label: {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Image(systemName: "bolt.fill")
                                .foregroundStyle(.purple)

                            Spacer()

                            Text(patch.isOn ? "ON" : "OFF")
                                .font(.caption.bold())
                                .foregroundStyle(patch.isOn ? .green : .gray)
                        }

                        Text(patch.name)
                            .font(.title3.bold())
                            .foregroundStyle(.white)

                        Text("FREE FIRE • NORMAL")
                            .font(.caption.bold())
                            .tracking(1.2)
                            .foregroundStyle(.purple)

                        HStack(spacing: 7) {
                            Circle()
                                .fill(patch.isOn ? .green : .gray)
                                .frame(width: 8, height: 8)

                            Text(patch.isOn ? "PATCH ACTIVE" : patch.subtitle)
                                .font(.caption2.bold())
                                .tracking(1)
                                .foregroundStyle(.gray)
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(18)
                    .frame(height: 165)
                    .background(
                        LinearGradient(
                            colors: [
                                Color(red: 0.18, green: 0.03, blue: 0.08),
                                Color.black.opacity(0.9)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 26))
                    .overlay(
                        RoundedRectangle(cornerRadius: 26)
                            .stroke(
                                patch.isOn ? Color.purple : Color.purple.opacity(0.45),
                                lineWidth: patch.isOn ? 2 : 1
                            )
                    )
                    .shadow(
                        color: patch.isOn ? .purple.opacity(0.65) : .clear,
                        radius: 14
                    )
                }
                .buttonStyle(.plain)
            }
        }
    }

    private var deviceIdentifier: String {
        var systemInfo = utsname()
        uname(&systemInfo)
        return withUnsafePointer(to: &systemInfo.machine) {
            $0.withMemoryRebound(to: CChar.self, capacity: 1) {
                String(validatingUTF8: $0) ?? UIDevice.current.model
            }
        }
    }
}
