//
//  BirthdayModel.swift
//  HappyBirthday
//
//  Created by Rati Jalalishvili on 15.09.25.
//

import Foundation

struct BirthdayProfile: Codable, Equatable {
    var name: String
    var birthDay: Date
    var imageFileName: String?
}
