
enum Category: String, CaseIterable {
    case all = "All"
    case pain = "Pain Relief"
    case antibiotic = "Antibiotic"
    case supplement = "Supplement"
    case allergy = "Allergy"
    case gastro = "Gastro"
}

final class ProductListViewModel {

    private let service = ProductService()
    private let cart = CartManager()

    private var allProducts: [Product] = []
    private(set) var products: [Product] = []
    
    private var keyword: String = ""
    private var category: Category = .all


    var onUpdate: (() -> Void)?

    func load() {
        allProducts = service.fetchProducts()
        products = allProducts
        onUpdate?()
    }

    func search(keyword: String) {
        if keyword.isEmpty {
            products = allProducts
        } else {
            products = allProducts.filter {
                $0.name.lowercased().contains(keyword.lowercased())
            }
        }
        onUpdate?()
    }

    func increase(_ product: Product) {
        cart.update(productId: product.id, delta: 1)
        onUpdate?()
    }

    func decrease(_ product: Product) {
        cart.update(productId: product.id, delta: -1)
        onUpdate?()
    }

    func quantity(of product: Product) -> Int {
        cart.quantity(for: product.id)
    }
    
    func updateCategory(_ category: Category) {
          self.category = category
          applyFilter()
      }

      private func applyFilter() {
          products = allProducts.filter { product in
              let matchName =
                  keyword.isEmpty ||
                  product.name.lowercased().contains(keyword.lowercased())

              let matchCategory =
                  category == .all ||
                  product.category == category.rawValue

              return matchName && matchCategory
          }
          onUpdate?()
      }
}
