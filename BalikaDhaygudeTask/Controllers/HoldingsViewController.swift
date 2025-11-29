//
//  HoldingsViewController.swift
//  HoldingApp
//
//  Created by Balika Dhaygude on 27/11/25.
//

import Foundation
import UIKit

final class HoldingsViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    private let tableView = UITableView()
    private let footerView = SummaryFooterView()
    private let viewModel = HoldingsViewModel()

    override func viewDidLoad() {
        super.viewDidLoad()
            setupUI()
    }
    
    func setupUI() {
        view.backgroundColor = .white
        title = "Portfolio"
        
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor(
            red: 3/255.0,
            green: 37/255.0,
            blue: 82/255.0,
            alpha: 1.0
        )
        appearance.titleTextAttributes = [.foregroundColor: UIColor.white]
        navigationController?.navigationBar.standardAppearance = appearance
        navigationController?.navigationBar.scrollEdgeAppearance = appearance
        navigationController?.navigationBar.tintColor = .white

        let profileIcon = UIBarButtonItem(
            image: UIImage(systemName: "person.circle"),
            style: .plain,
            target: self,
            action: #selector(didTapProfile)
        )
        navigationItem.leftBarButtonItem = profileIcon

        let searchIcon = UIBarButtonItem(
            image: UIImage(systemName: "magnifyingglass"),
            style: .plain,
            target: self,
            action: #selector(didTapSearch)
        )

        let filterIcon = UIBarButtonItem(
            image: UIImage(systemName: "arrow.up.arrow.down"),
            style: .plain,
            target: self,
            action: #selector(didTapFilter)
        )


        navigationItem.rightBarButtonItems = [searchIcon, filterIcon]

        setupTable()
        setupFooter()

        viewModel.loadData { [weak self] in
            DispatchQueue.main.async {
                guard let self = self else { return }
                self.footerView.bind(vm: self.viewModel)
                self.tableView.reloadData()
                self.resizeFooter()
            }
        }
    }

    @objc private func didTapSearch() {
        print("Search tapped")
        let alert = UIAlertController(title: "Search", message: "Settings tapped", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

    @objc private func didTapFilter() {
        print("Filter tapped")
        let alert = UIAlertController(title: "Filter", message: "Filter tapped", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

    @objc private func didTapProfile() {
        let alert = UIAlertController(title: "Profile", message: "Profile tapped", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

    private func setupTable() {
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(HoldingCell.self, forCellReuseIdentifier: "HoldingCell")
        view.addSubview(tableView)
        tableView.frame = view.bounds
        tableView.tableFooterView = footerView
    }


    private func setupFooter() {
        let tap = UITapGestureRecognizer(target: self, action: #selector(toggleExpand))
        footerView.addGestureRecognizer(tap)
        resizeFooter()
    }

    @objc private func toggleExpand() {
        viewModel.isExpanded.toggle()
        UIView.animate(withDuration: 0.25) {
            self.footerView.arrow.transform = self.viewModel.isExpanded ? CGAffineTransform(rotationAngle: .pi) : .identity
        }
        tableView.reloadSections(IndexSet(integer: 0), with: .fade)
        resizeFooter()
    }

    private func resizeFooter() {
        // Force layout so Auto Layout calculates intrinsic sizes
        footerView.setNeedsLayout()
        footerView.layoutIfNeeded()

        // Ask Auto Layout for the compressed size
        let targetSize = CGSize(width: view.bounds.width,
                                height: UIView.layoutFittingCompressedSize.height)
        let height = footerView.systemLayoutSizeFitting(targetSize,
                                                        withHorizontalFittingPriority: .required,
                                                        verticalFittingPriority: .fittingSizeLevel).height

        footerView.frame.size = CGSize(width: view.bounds.width, height: height)

        tableView.tableFooterView = footerView
    }



    func numberOfSections(in tableView: UITableView) -> Int { 1 }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.isExpanded ? viewModel.holdings.count : 0
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "HoldingCell", for: indexPath) as! HoldingCell
        cell.configure(viewModel.holdings[indexPath.row])
        return cell
    }
}
