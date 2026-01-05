//
//  ElectronicListVC.swift
//  iOSAssignment
//
//  Created by Jyotiraditya Satyam on 03/01/26.
//

import UIKit

private let electronicListCellIdentifier = ElectronicListTableViewCell.identifier

class ElectronicListVC: UIViewController {
    
    // MARK: - IBOutlet propertys
    @IBOutlet weak var electromicListTableView: UITableView!
    
    // MARK: - Type propertys
    private let electronicListVM = ElectronicListVM()
    
    private lazy var noInternetView: NoInternetView = {
        let view = NoInternetView(frame: self.electromicListTableView.bounds)
        view.onRetry = { [weak self] in
            guard AppleReachability.shared.isConnected else { return }
            self?.getElectronicList()
        }
        
        return view
    }()
    
    // MARK: - UIViewController life cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        initialSetup()
    }
    
    // MARK: - Private helper methods
    private func initialSetup() {
        let nib = UINib(nibName: electronicListCellIdentifier, bundle: nil)
        electromicListTableView.register(nib, forCellReuseIdentifier: electronicListCellIdentifier)
        
        NotificationCenter.default.addObserver(self, selector: #selector(networkStatusChanged),
                                               name: .reachabilityNetworkChanged, object: nil)
        
        getElectronicList()
    }
    
    @objc private func networkStatusChanged() {
        if !AppleReachability.shared.isConnected {
            DispatchQueue.main.async { [weak self] in
                guard let self else { return }
                self.electronicListVM.electronicList = nil
                self.electromicListTableView.reloadData()
                self.electromicListTableView.backgroundView = noInternetView
                
            }
        }
    }
}

// MARK: - UITableView DataSource
extension ElectronicListVC: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        self.electronicListVM.electronicList?.data.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: electronicListCellIdentifier) as? ElectronicListTableViewCell else {
            return UITableViewCell()
        }
        
        let electronic = self.electronicListVM.electronicList?.data[indexPath.row]
        cell.setupCellData(with: electronic)
        return cell
    }
}

// MARK: - UITableViewDelegate
extension ElectronicListVC: UITableViewDelegate {
    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        let lastIndex = (self.electronicListVM.electronicList?.data.count ?? 1) - 1
        if indexPath.row == lastIndex,
           self.electronicListVM.electronicList?.pagination.total != self.electronicListVM.electronicList?.pagination.page {
            let page = (self.electronicListVM.electronicList?.pagination.page ?? 0) + 1
            self.getElectronicList(page: page)
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let productDetails = self.electronicListVM.electronicList?.data[indexPath.row]
        let mainStoryBoard: UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
        let destinationVC = mainStoryBoard.instantiateViewController(withIdentifier: "ProductDetailsVC") as! ProductDetailsVC
        destinationVC.productDetails = productDetails
        self.navigationController?.pushViewController(destinationVC, animated: true)
    }
}

// MARK: - Calling rest api methods
extension ElectronicListVC {
    func getElectronicList(page: Int = 0) {
        if page != 0 {
            self.electromicListTableView.showFooterLoader()
        }
        
        self.electronicListVM.getElectronicList(page: page) { result in
            switch result {
            case .success(_):
                DispatchQueue.main.async { [weak self] in
                    guard let self else { return }
                    self.electromicListTableView.backgroundView = nil
                    self.electromicListTableView.hideFooterLoader()
                    self.electromicListTableView.reloadData()
                    
                    if self.electronicListVM.electronicList == nil ||
                        self.electronicListVM.electronicList?.data.isEmpty ?? true {
                        self.electromicListTableView.setEmptyMessage("No Data Found.")
                    }
                }
                
            case .failure(let failure):
                let error = failure as NSError
                if error.code == 1009 {
                    self.networkStatusChanged()
                } else {
                    DispatchQueue.main.async { [weak self] in
                        guard let self else { return }
                        self.electromicListTableView.setEmptyMessage("No Data Found.")
                    }
                }
                
                debugPrint("Electronic List api error \(failure.localizedDescription)")
            }
        }
    }
}
