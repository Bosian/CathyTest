//
//  ViewModel.swift
//  CathyTest
//
//  Created by 劉柏賢 on 2026/4/15.
//

import Foundation
import Combine

final class ViewModel {

    private(set) var model: [GetUserModel] = []
    let cellViewModels: CurrentValueSubject<[MemberCellViewModel], Never> = CurrentValueSubject<[MemberCellViewModel], Never>([])

    init() {
        refresh()
    }
    
    func refresh() {
        Task { @MainActor in
            self.model = try await callGetUserWebAPI()
            let rows: [MemberCellViewModel] = model.map { (item: GetUserModel) -> MemberCellViewModel in
                return MemberCellViewModel(model: item)
            }
            cellViewModels.send(rows)
        }
    }

    private func callGetUserWebAPI() async throws -> [GetUserModel] {
        let getUserWebAPI = GetUserWebAPI()
        let model = try await getUserWebAPI.send()
        print(model)
        return model
    }
}
