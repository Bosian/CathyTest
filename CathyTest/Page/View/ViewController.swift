//
//  ViewController.swift
//  CathyTest
//
//  Created by 劉柏賢 on 2026/4/15.
//

import UIKit
import Combine

class ViewController: UIViewController {

    @IBOutlet var tableView: UITableView!
    private var viewModel: ViewModel!

    private var cancellables: Set<AnyCancellable> = []

    override func viewDidLoad() {
        super.viewDidLoad()

        viewModel = ViewModel()
        
        viewModel.cellViewModels
            .receive(on: DispatchQueue.main)
            .sink { [weak self] _ in
                self?.tableView.reloadData()
            }
            .store(in: &cancellables)
    }


}

extension ViewController: UITableViewDelegate, UITableViewDataSource {

    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.model.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cellViewModel = viewModel.cellViewModels.value[indexPath.row]

        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath) as! MemberCell
        cell.viewModel = cellViewModel
        return cell
    }
}

#Preview {
    let storyboard = UIStoryboard(name: "Main", bundle: Bundle.main)
    return storyboard.instantiateInitialViewController()!
}
