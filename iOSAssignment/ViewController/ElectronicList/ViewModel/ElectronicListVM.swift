//
//  ElectronicListVM.swift
//  iOSAssignment
//
//  Created by Jyotiraditya Satyam on 03/01/26.
//

import Foundation

class ElectronicListVM {
    var electronicList: ElectronicListModel?
    
    func getElectronicList(page: Int = 0, completion: @escaping (Result<ElectronicListModel, Error>) -> ()) {
        let uri = "https://fakeapi.net/products?page=\(page)&limit=10&category=electronics"
        
        RestClientHelper.shared.performDataTask(with: uri, method: .get,
                                                responseType: ElectronicListModel.self) { [weak self] result in
            guard let self else { return }
            
            switch result {
            case .success(let electronicListModel):
                if self.electronicList != nil {
                    self.electronicList?.data.append(contentsOf: electronicListModel.data)
                    self.electronicList?.pagination.page = electronicListModel.pagination.page
                    self.electronicList?.pagination.limit = electronicListModel.pagination.limit
                    self.electronicList?.pagination.total = electronicListModel.pagination.total
                } else {
                    self.electronicList = electronicListModel
                }
                
                completion(.success(electronicListModel))
            case .failure(let failure):
                completion(.failure(failure))
            }
        }
    }
}
