import SwiftUI

@main
struct TidyDrawApp: App {
    var body: some Scene {
        WindowGroup { ContentView() }
    }
}

/// 一個 5 分鐘內做得完的整理任務
struct TidyTask: Identifiable, Equatable {
    let id = UUID()
    let title: String
    let area: String
    let minutes: Int
    let symbol: String
    let tip: String
    let color: Color

    static let all: [TidyTask] = [
        .init(title: "清空一個抽屜", area: "書桌", minutes: 5, symbol: "tray.full",
              tip: "全部倒出來，只放回這週有用到的", color: .orange),
        .init(title: "丟掉 5 張收據", area: "錢包", minutes: 2, symbol: "doc.text",
              tip: "發票對完獎就可以丟", color: .yellow),
        .init(title: "刪 20 張截圖", area: "手機", minutes: 3, symbol: "photo.on.rectangle",
              tip: "相簿搜尋「截圖」一次選取", color: .blue),
        .init(title: "擦一個鏡面", area: "浴室", minutes: 3, symbol: "sparkles",
              tip: "由上往下 Z 字形擦，不留水痕", color: .cyan),
        .init(title: "冰箱過期檢查", area: "廚房", minutes: 5, symbol: "refrigerator",
              tip: "從門邊醬料開始看日期", color: .green),
        .init(title: "整理一層鞋櫃", area: "玄關", minutes: 5, symbol: "shoe",
              tip: "半年沒穿的放進捐贈袋", color: .brown),
        .init(title: "清理桌面檔案", area: "電腦", minutes: 4, symbol: "desktopcomputer",
              tip: "全部丟進「待整理」資料夾也算", color: .indigo),
        .init(title: "退訂 3 封電子報", area: "信箱", minutes: 3, symbol: "envelope.badge",
              tip: "搜尋 unsubscribe 最快", color: .purple),
        .init(title: "捲好所有充電線", area: "插座", minutes: 3, symbol: "cable.connector",
              tip: "用麵包袋夾或魔鬼氈固定", color: .gray),
        .init(title: "床底掃一次", area: "臥室", minutes: 5, symbol: "bed.double",
              tip: "灰塵多的地方先吸再拖", color: .pink)
    ]
}

struct ContentView: View {
    @State private var current: TidyTask?
    @State private var done: [TidyTask] = []
    @State private var spinning = false
    @State private var angle = 0.0

    var body: some View {
        VStack(spacing: 24) {
            HStack {
                Text("今天完成 \(done.count) 件")
                    .font(.headline)
                    .contentTransition(.numericText())
                Spacer()
                Text("\(done.reduce(0) { $0 + $1.minutes }) 分鐘")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            if let task = current {
                TaskCard(task: task)
                    .id(task.id)
                    .transition(.asymmetric(insertion: .scale(scale: 0.8).combined(with: .opacity),
                                            removal: .move(edge: .leading).combined(with: .opacity)))
            } else {
                Image(systemName: "dice.fill")
                    .font(.system(size: 96))
                    .foregroundStyle(.tint)
                    .rotationEffect(.degrees(angle))
            }

            Spacer()

            HStack(spacing: 12) {
                if let task = current {
                    Button {
                        withAnimation(.spring) {
                            done.append(task)
                            current = nil
                        }
                    } label: {
                        Label("完成", systemImage: "checkmark")
                            .frame(maxWidth: .infinity, minHeight: 50)
                    }
                    .buttonStyle(.bordered)
                    .tint(.green)
                    .accessibilityIdentifier("doneButton")
                }

                Button(action: draw) {
                    Label(current == nil ? "抽一件" : "換一件", systemImage: "shuffle")
                        .font(.headline)
                        .frame(maxWidth: .infinity, minHeight: 50)
                }
                .buttonStyle(.borderedProminent)
                .disabled(spinning)
                .accessibilityIdentifier("drawButton")
            }
        }
        .padding(24)
        .sensoryFeedback(.success, trigger: done.count)
    }

    private func draw() {
        spinning = true
        withAnimation(.easeInOut(duration: 0.5)) { angle += 360 }
        Task { @MainActor in
            try? await Task.sleep(for: .milliseconds(current == nil ? 500 : 0))
            let pool = TidyTask.all.filter { t in t != current && !done.contains { $0.title == t.title } }
            withAnimation(.spring(duration: 0.45, bounce: 0.35)) {
                current = (pool.isEmpty ? TidyTask.all : pool).randomElement()
            }
            spinning = false
        }
    }
}

struct TaskCard: View {
    let task: TidyTask

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Image(systemName: task.symbol)
                    .font(.system(size: 44))
                    .foregroundStyle(.white)
                    .frame(width: 80, height: 80)
                    .background(task.color.gradient, in: RoundedRectangle(cornerRadius: 22))
                Spacer()
                Label("\(task.minutes) 分", systemImage: "timer")
                    .font(.subheadline.bold())
                    .padding(.horizontal, 12).padding(.vertical, 6)
                    .background(.fill.secondary, in: Capsule())
            }
            Text(task.area).font(.subheadline).foregroundStyle(.secondary)
            Text(task.title).font(.largeTitle.bold())
                .accessibilityIdentifier("taskTitle")
            Text(task.tip).font(.body)
        }
        .padding(24)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.background.secondary, in: RoundedRectangle(cornerRadius: 28))
        .shadow(color: task.color.opacity(0.25), radius: 20, y: 10)
    }
}

#Preview { ContentView() }
