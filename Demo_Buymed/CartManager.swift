
final class CartManager {
    private(set) var quantities: [Int: Int] = [:]

    func update(productId: Int, delta: Int) {
        let current = quantities[productId] ?? 0
        let next = max(0, min(99, current + delta))
        if next == 0 {
            quantities.removeValue(forKey: productId)
        } else {
            quantities[productId] = next
        }
    }

    func quantity(for productId: Int) -> Int {
        quantities[productId] ?? 0
    }
}
