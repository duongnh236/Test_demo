
import UIKit

final class ProductListViewController: UIViewController {

    private let searchBar = UISearchBar()
    private let tableView = UITableView()

    private let viewModel = ProductListViewModel()
    private let debouncer = Debouncer(delay: 0.3)
    private let categoryControl: UISegmentedControl = {
        let items = Category.allCases.map { $0.rawValue }
        let control = UISegmentedControl(items: items)
        control.selectedSegmentIndex = 0
        return control
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupNavigationTitle()
        setupUI()
        bind()
        setupSearch()
        viewModel.load()
    }

    private func setupUI() {

        searchBar.translatesAutoresizingMaskIntoConstraints = false
        tableView.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(searchBar)
        view.addSubview(tableView)

        NSLayoutConstraint.activate([
            searchBar.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            searchBar.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            searchBar.trailingAnchor.constraint(equalTo: view.trailingAnchor),

            tableView.topAnchor.constraint(equalTo: searchBar.bottomAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])

        tableView.register(ProductCell.self, forCellReuseIdentifier: ProductCell.identifier)
        tableView.dataSource = self
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 150
        
        categoryControl.addTarget(
            self,
            action: #selector(categoryChanged),
            for: .valueChanged
        )
    }
    
    private func setupNavigationTitle() {
        let titleLabel = UILabel()
        titleLabel.text = "Quick Order"
        titleLabel.font = .boldSystemFont(ofSize: 18)

        categoryControl.selectedSegmentIndex = 0
        categoryControl.setContentHuggingPriority(.required, for: .horizontal)

        let container = UIStackView(arrangedSubviews: [titleLabel, categoryControl])
        container.axis = .horizontal
        container.spacing = 12
        container.alignment = .center

        navigationItem.titleView = container
    }
  

    @objc private func categoryChanged() {
        let index = categoryControl.selectedSegmentIndex
        let category = Category.allCases[index]
        viewModel.updateCategory(category)
    }

    private func setupSearch() {
        searchBar.delegate = self
        searchBar.placeholder = "Search product"
    }

    private func bind() {
        viewModel.onUpdate = { [weak self] in
            self?.tableView.reloadData()
        }
    }
}

extension ProductListViewController: UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.products.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: ProductCell.identifier, for: indexPath) as! ProductCell
        let product = viewModel.products[indexPath.row]

        cell.configure(product: product, qty: viewModel.quantity(of: product))
        cell.onPlus = { [weak self] in self?.viewModel.increase(product) }
        cell.onMinus = { [weak self] in self?.viewModel.decrease(product) }
        cell.bind(product)
        return cell
    }
    
}

extension ProductListViewController: UISearchBarDelegate {

    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        debouncer.call { [weak self] in
            self?.viewModel.search(keyword: searchText)
        }
    }
}
