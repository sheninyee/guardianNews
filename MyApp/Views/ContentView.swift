import SwiftUI
import Playgrounds

struct ContentView: View {
    private let service = GuardianService()
    @State private var query: String = ""
    @State private var categories: [CategoryInfo] = []
    @State private var tags: [TagInfo] = []
    @State private var selectedCategory: CategoryInfo? = nil
    @State private var selectedTag: TagInfo? = nil
    @State private var shownCards: [SummaryCard] = []
    @State private var isLoading: Bool = false
    
    var body: some View {
        NavigationStack {
            VStack() {
                Text("Search News From The Guardian!")
                    .font(.title3)
                    .padding(.vertical, 8)
                SearchBarRow(query: $query) {
                    Task {
                        await loadNews()
                    }
                }
                .padding()
                HStack(spacing: 12) {
                    SectionCategories(
                        categories: CategoryInfo.RandomEX,
                        selectedCategory: $selectedCategory
                    )
                    TagFilters(
                        tags: TagInfo.RandomEX,
                        selectedTag: $selectedTag
                    )
                }
                .padding(.vertical, 8)
                ScrollView {
                    CardList(summaryCards: shownCards)
                }
                .task {
                    await loadNews()
                }
                .onChange(of: selectedCategory) { _, _ in
                    Task { await loadNews() }
                }
                .onChange(of: selectedTag) { _, _ in
                    Task { await loadNews() }
                    
                }
            }
        }
    }
    
//    func getExampleFilters() {
//        let searchText = query.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
//        
//        shownCards = SummaryCard.filter { card in
//            let matchesQuery = searchText.isEmpty ||
//            card.webTitle.lowercased().contains(searchText) ||
//            card.trailText.lowercased().contains(searchText)
//            
//            let matchesCategory = selectedCategory == nil ||
//            card.category?.lowercased() == selectedCategory!.webTitle.lowercased()
//            
//            let matchesTag = selectedTag == nil ||
//            card.tagTitle?.lowercased() == selectedTag!.webTitle.lowercased()
//            
//            return matchesQuery && matchesCategory && matchesTag
//        }
//    }
        
        
    func loadNews() async {
        do {
            async let fetchedSections = service.fetchSections()
            async let fetchedTags = service.fetchTags()
            
            let (sectionResults, tagResults) = try await (fetchedSections, fetchedTags)
            categories = sectionResults.map { CategoryInfo(id: $0.id, webTitle: $0.webTitle) }
            tags = tagResults.map { TagInfo(id: $0.id, webTitle: $0.webTitle) }
        } catch {
            print("Failed to load filters: \(error)")
        }
        
        await loadFilteredData()
    }
    
    func loadFilteredData() async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            let results = try await service.searchContent(
                query: query,
                sectionId: selectedCategory?.id,
                tagId: selectedTag?.id
            )
            shownCards = results.map { SummaryCard(from: $0) }
        } catch {
            print("Failed to load news: \(error)")
        }
    }
}

#Preview {
    ContentView()
}

#Playground {
    _ = 1 + 2
}
