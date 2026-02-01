
import UIKit

final class ProductCell: UITableViewCell {
    
    static let identifier = "ProductCell"
    
    private let nameLabel = UILabel()
    private let qtyLabel = UILabel()
    private let plusButton = UIButton(type: .system)
    private let minusButton = UIButton(type: .system)
    
    var onPlus: (() -> Void)?
    var onMinus: (() -> Void)?
    
    private let categoryLabel: UILabel = {
        let lb = UILabel()
        lb.font = .systemFont(ofSize: 13)
        lb.textColor = .secondaryLabel
        return lb
    }()
    
    private let priceLabel: UILabel = {
        let lb = UILabel()
        lb.font = .systemFont(ofSize: 14, weight: .medium)
        lb.textColor = .systemBlue
        return lb
    }()
    
    private let rxBadge: UILabel = {
        let lb = UILabel()
        lb.text = "Rx"
        lb.font = .boldSystemFont(ofSize: 12)
        lb.textColor = .white
        lb.backgroundColor = .systemRed
        lb.textAlignment = .center
        lb.layer.cornerRadius = 4
        lb.clipsToBounds = true
        return lb
    }()
    
    private let infoStack = UIStackView()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError()
    }
    
    private func setupUI() {
          selectionStyle = .none

          // Labels style
          nameLabel.font = .boldSystemFont(ofSize: 16)
          nameLabel.numberOfLines = 0

          categoryLabel.font = .systemFont(ofSize: 13)
          categoryLabel.textColor = .secondaryLabel

          priceLabel.font = .systemFont(ofSize: 14, weight: .medium)
          priceLabel.textColor = .systemBlue

          qtyLabel.textAlignment = .center
          qtyLabel.font = .systemFont(ofSize: 14)

          plusButton.setTitle("+", for: .normal)
          minusButton.setTitle("-", for: .normal)

          plusButton.addTarget(self, action: #selector(didTapPlus), for: .touchUpInside)
          minusButton.addTarget(self, action: #selector(didTapMinus), for: .touchUpInside)

          // Name row (name + Rx)
          let nameRow = UIStackView(arrangedSubviews: [nameLabel, rxBadge])
          nameRow.axis = .horizontal
          nameRow.spacing = 8
          nameRow.alignment = .center

          // Left info stack
          let infoStack = UIStackView(arrangedSubviews: [
              nameRow,
              categoryLabel,
              priceLabel
          ])
          infoStack.axis = .vertical
          infoStack.spacing = 4

          // Right cart stack
          let cartStack = UIStackView(arrangedSubviews: [
              plusButton,
              qtyLabel,
              minusButton
          ])
          cartStack.axis = .vertical
          cartStack.spacing = 6
        cartStack.alignment = .trailing

          // Root horizontal stack
          let rootStack = UIStackView(arrangedSubviews: [
              infoStack,
              cartStack
          ])
          rootStack.axis = .horizontal
          rootStack.spacing = 12
          rootStack.alignment = .center

          rootStack.translatesAutoresizingMaskIntoConstraints = false
          contentView.addSubview(rootStack)

          NSLayoutConstraint.activate([
              rootStack.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
              rootStack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
              rootStack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
              rootStack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12),

              rxBadge.widthAnchor.constraint(equalToConstant: 28),
              rxBadge.heightAnchor.constraint(equalToConstant: 20),

              qtyLabel.widthAnchor.constraint(equalToConstant: 30)
          ])
      }
    
    @objc private func didTapPlus() { onPlus?() }
    @objc private func didTapMinus() { onMinus?() }
    
    func configure(product: Product, qty: Int) {
        nameLabel.text = product.name
        qtyLabel.text = "\(qty)"
    }
    
    func bind(_ product: Product) {
        nameLabel.text = product.name
        categoryLabel.text = product.category
        priceLabel.text = formatPrice(product.price)
        rxBadge.isHidden = !product.isPrescription
    }
    
    private func formatPrice(_ price: Int) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = "."
        return "\(formatter.string(from: NSNumber(value: price)) ?? "\(price)") đ"
    }
}
