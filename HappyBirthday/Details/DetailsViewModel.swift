//
//  DetailsViewModel.swift
//  HappyBirthday
//
//  Created by Rati Jalalishvili on 12.09.25.
//

import Foundation
import Observation

@Observable
final class DetailsViewModel: ObservableObject {
    var name: String = ""
    
    var birthDay: Date = {
        Calendar.current.date(from: DateComponents(year: 2024, month: 1, day: 1))!
    }()
    
    var isButtonDisabled: Bool {
        name.isEmpty
    }
}
