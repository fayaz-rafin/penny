import SwiftUI
import Charts

struct ContentView: View {
    @State private var search = ""

    var body: some View {
        TabView {
            // Home Tab
            Tab("Home", systemImage: "house.fill") {
                HomeTabView()
            }

            // Spending Tab (from Spending.swift)
            Tab("Spending", systemImage: "chart.xyaxis.line") {
                SpendingView()
            }

            // Profile Tab (from Profile.swift)
            Tab("Profile", systemImage: "person.fill") {
                ProfileView()
            }

            // Search Tab (kept inline)
            Tab("Search", systemImage: "magnifyingglass", role: .search) {
                NavigationStack {
                    VStack(spacing: 16) {
                        Text("Search")
                            .font(.largeTitle.bold())
                        Text("Use the search bar to look up transactions, merchants, etc.")
                            .multilineTextAlignment(.center)
                            .foregroundColor(.secondary)
                    }
                    .padding()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color(uiColor: .systemGray6))
                }
            }
        }
        .searchable(text: $search)
    }
}

// MARK: - Home Tab Content

struct HomeTabView: View {
    var body: some View {
        ZStack(alignment: .bottom) {
            // Ambient Background
            Color(uiColor: .systemGray6).ignoresSafeArea()

            GeometryReader { proxy in
                Circle()
                    .fill(Color.blue.opacity(0.2))
                    .frame(width: 400, height: 400)
                    .blur(radius: 100)
                    .offset(x: proxy.size.width * 0.5, y: -100)

                Circle()
                    .fill(Color.orange.opacity(0.15))
                    .frame(width: 500, height: 500)
                    .blur(radius: 100)
                    .offset(x: -100, y: proxy.size.height * 0.6)
            }
            .ignoresSafeArea()

            // Main Content
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    // Header
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Welcome Back,")
                            .font(.system(size: 34, weight: .bold))
                            .foregroundColor(.primary)

                        Text("Jack!")
                            .font(.system(size: 34, weight: .bold))
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [.primary, .primary.opacity(0.6)],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                    }
                    .padding(.top, 20)

                    // Spending Chart
                    SpendingChartCard()

                    // Subscriptions
                    VStack(alignment: .leading, spacing: 16) {
                        HStack {
                            Text("Your Subscriptions")
                                .font(.headline)
                            Spacer()
                            Button("See All") { }
                                .font(.subheadline)
                                .foregroundColor(.orange)
                        }

                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 16) {
                                ForEach(1...3, id: \.self) { _ in
                                    TrackerCard()
                                }
                            }
                            .padding(.bottom, 20)
                        }
                    }

                    // Recent Activity
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Recent Activity")
                            .font(.headline)

                        ForEach(0..<4) { _ in
                            ActivityRow()
                        }
                    }

                    Color.clear.frame(height: 40)
                }
                .padding(.horizontal, 24)
            }
        }
    }
}

// MARK: - Models

struct MonthlySpend: Identifiable {
    let id = UUID()
    let month: String
    let amount: Double
}

// MARK: - Subviews

struct SpendingChartCard: View {
    let data: [MonthlySpend] = [
        .init(month: "Jan", amount: 186),
        .init(month: "Feb", amount: 305),
        .init(month: "Mar", amount: 237),
        .init(month: "Apr", amount: 73),
        .init(month: "May", amount: 209),
        .init(month: "Jun", amount: 214)
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            VStack(alignment: .leading, spacing: 4) {
                Text("Total Spending")
                    .font(.caption.weight(.bold))
                    .foregroundColor(.secondary)

                HStack(alignment: .firstTextBaseline, spacing: 8) {
                    Text("$1,224")
                        .font(.system(size: 32, weight: .bold, design: .rounded))
                        .foregroundColor(.primary)

                    HStack(spacing: 4) {
                        Image(systemName: "arrow.up.right")
                            .font(.caption.weight(.bold))
                        Text("5.2%")
                            .font(.caption.weight(.bold))
                    }
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.green.opacity(0.1))
                    .foregroundColor(.green)
                    .clipShape(Capsule())
                }

                Text("January - June 2024")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Chart(data) { item in
                AreaMark(
                    x: .value("Month", item.month),
                    y: .value("Amount", item.amount)
                )
                .interpolationMethod(.catmullRom)
                .foregroundStyle(
                    LinearGradient(
                        colors: [
                            .orange.opacity(0.6),
                            .orange.opacity(0.05)
                        ],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )

                LineMark(
                    x: .value("Month", item.month),
                    y: .value("Amount", item.amount)
                )
                .interpolationMethod(.catmullRom)
                .lineStyle(StrokeStyle(lineWidth: 3))
                .foregroundStyle(.orange)

                PointMark(
                    x: .value("Month", item.month),
                    y: .value("Amount", item.amount)
                )
                .symbol {
                    ZStack {
                        Circle()
                            .fill(.white)
                        Circle()
                            .stroke(Color.orange, lineWidth: 2)
                    }
                    .frame(width: 12, height: 12)
                }
            }
            .frame(height: 220)
            .chartXAxis {
                AxisMarks(position: .bottom) { _ in
                    AxisValueLabel()
                        .foregroundStyle(Color.secondary)
                }
            }
            .chartYAxis {
                AxisMarks(position: .leading) { _ in
                    AxisGridLine()
                        .foregroundStyle(Color.gray.opacity(0.2))
                    AxisValueLabel()
                        .foregroundStyle(Color.secondary)
                }
            }
        }
        .padding(24)
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 32))
        .overlay(
            RoundedRectangle(cornerRadius: 32)
                .stroke(.white.opacity(0.4), lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.1), radius: 15, x: 0, y: 8)
    }
}

struct TrackerCard: View {
    var body: some View {
        ZStack {
            Color.white

            GeometryReader { _ in
                Circle()
                    .fill(Color.orange.opacity(0.15))
                    .frame(width: 80, height: 80)
                    .blur(radius: 20)
                    .offset(x: 80, y: -20)
            }

            VStack(alignment: .leading) {
                Circle()
                    .fill(Color.orange.opacity(0.1))
                    .frame(width: 44, height: 44)
                    .overlay(
                        Image(systemName: "creditcard.fill")
                            .foregroundColor(.orange)
                    )

                Spacer()

                Text("$14.99")
                    .font(.title2.weight(.bold))
                    .foregroundColor(.primary)

                Text("Netflix")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .padding(20)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .frame(width: 160, height: 200)
        .clipShape(RoundedRectangle(cornerRadius: 24))
        .overlay(
            RoundedRectangle(cornerRadius: 24)
                .stroke(.white.opacity(0.5), lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.05), radius: 10, x: 0, y: 5)
    }
}

struct ActivityRow: View {
    var body: some View {
        HStack(spacing: 16) {
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.gray.opacity(0.1))
                .frame(width: 48, height: 48)
                .overlay(
                    Image(systemName: "arrow.up.circle.fill")
                        .resizable()
                        .padding(12)
                        .foregroundColor(.gray)
                )

            VStack(alignment: .leading, spacing: 4) {
                Text("Spotify Premium")
                    .font(.subheadline.weight(.semibold))
                Text("Yesterday • Automatic Payment")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()

            Text("-$9.99")
                .font(.subheadline.weight(.bold))
                .foregroundColor(.primary)
        }
        .padding(16)
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(.white.opacity(0.5), lineWidth: 1)
        )
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
