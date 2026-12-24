import SwiftUI

/// 批次0 壳：原生 TabView（首页/动态/我的 + 搜索圆钮），
/// 底栏收缩与液态玻璃全由系统提供，不自绘模拟。
struct RootView: View {
    var body: some View {
        TabView {
            Tab("首页", systemImage: "house") {
                HomeView()
            }
            Tab("动态", systemImage: "square.grid.2x2") {
                DynamicsView()
            }
            Tab("我的", systemImage: "person.crop.circle") {
                MineView()
            }
            Tab(role: .search) {
                SearchView()
            }
        }
        .tabBarMinimizeBehavior(.onScrollDown)
    }
}

// MARK: - 首页

struct HomeView: View {
    private let tabs = ["直播", "推荐", "热门", "分区", "番剧", "影视"]
    @State private var selectedTab = "推荐"
    @State private var path: [Route] = []

    var body: some View {
        NavigationStack(path: $path) {
            ScrollView {
                LazyVStack(spacing: 12) {
                    ForEach(0..<12, id: \.self) { _ in
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.secondary.opacity(0.12))
                            .aspectRatio(16 / 10, contentMode: .fit)
                    }
                }
                .padding()
            }
            .navigationTitle("首页")
            .navigationDestination(for: Route.self) { PlaceholderView(route: $0) }
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button { path.append(.search) } label: {
                        Image(systemName: "magnifyingglass")
                    }
                    .accessibilityLabel("搜索")
                }
                ToolbarItemGroup(placement: .topBarTrailing) {
                    Button { path.append(.sysMsg) } label: {
                        Image(systemName: "bell")
                    }
                    .accessibilityLabel("消息")
                    Button { path.append(.login) } label: {
                        Image(systemName: "person.crop.circle")
                    }
                    .accessibilityLabel("头像")
                }
                ToolbarItem(placement: .principal) {
                    Picker("首页分类", selection: $selectedTab) {
                        ForEach(tabs, id: \.self) { Text($0).tag($0) }
                    }
                    .pickerStyle(.segmented)
                    .fixedSize()
                }
            }
        }
    }
}

// MARK: - 动态

struct DynamicsView: View {
    @State private var path: [Route] = []

    var body: some View {
        NavigationStack(path: $path) {
            ScrollView {
                LazyVStack(spacing: 12) {
                    ForEach(0..<8, id: \.self) { _ in
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.secondary.opacity(0.12))
                            .frame(height: 160)
                    }
                }
                .padding()
            }
            .navigationTitle("动态")
            .navigationDestination(for: Route.self) { PlaceholderView(route: $0) }
        }
    }
}

// MARK: - 我的

struct MineView: View {
    private let entries: [Route] = [
        .history, .fav, .later, .subscription, .download,
        .follow, .fan, .fansMedal, .setting, .about,
    ]

    var body: some View {
        NavigationStack {
            List {
                Section {
                    NavigationLink(value: Route.login) {
                        HStack(spacing: 12) {
                            Image(systemName: "person.crop.circle.fill")
                                .font(.system(size: 44))
                                .foregroundStyle(Theme.accent)
                            VStack(alignment: .leading, spacing: 2) {
                                Text("点击登录").font(.headline)
                                Text("登录后同步历史与收藏")
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                        }
                        .padding(.vertical, 4)
                    }
                }
                Section {
                    ForEach(entries, id: \.self) { route in
                        NavigationLink(value: route) {
                            Label(route.title, systemImage: route.systemImage)
                        }
                    }
                }
            }
            .navigationTitle("我的")
            .navigationDestination(for: Route.self) { PlaceholderView(route: $0) }
        }
    }
}

// MARK: - 搜索

struct SearchView: View {
    @State private var query = ""

    var body: some View {
        NavigationStack {
            ContentUnavailableView("搜索", systemImage: "magnifyingglass")
                .navigationTitle("搜索")
                .searchable(text: $query, prompt: "搜索视频、UP主、番剧")
        }
    }
}
