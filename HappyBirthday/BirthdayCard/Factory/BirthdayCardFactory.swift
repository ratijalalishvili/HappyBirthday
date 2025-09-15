//
//  BirthdayCardFactory.swift
//  HappyBirthday
//
//  Created by Rati Jalalishvili on 15.09.25.
//

import Foundation
import SwiftUI

struct BirthdayCardFactory {
    func createBirthdayCard(name: String, birthDay: Date, avatar: Image? = nil) -> BirthdayCardView {
        let vm = BirthdayCardViewModel(name: name, birthDay: birthDay, avatar: avatar)
        return BirthdayCardView(viewModel: vm)
    }
}
