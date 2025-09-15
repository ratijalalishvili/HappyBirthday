//
//  BirthdayStore.swift
//  HappyBirthday
//
//  Created by Rati Jalalishvili on 15.09.25.
//

import Foundation
import UIKit

protocol BirthdayStore {
    func load() throws -> BirthdayProfile?
    func save(profile: BirthdayProfile, image: UIImage?) throws
    func loadImage(named: String) -> UIImage?
}

final class DiskBirthdayStore: BirthdayStore {
    static let shared = DiskBirthdayStore()

    private let fm = FileManager.default
    private let profileFileName = "birthday_profile.json"
    private let imagesDirName = "images"

    private var documentsURL: URL {
        fm.urls(for: .documentDirectory, in: .userDomainMask).first!
    }

    private var profileURL: URL {
        documentsURL.appendingPathComponent(profileFileName)
    }

    private var imagesDirURL: URL {
        let url = documentsURL.appendingPathComponent(imagesDirName, isDirectory: true)
        if !fm.fileExists(atPath: url.path) {
            try? fm.createDirectory(at: url, withIntermediateDirectories: true)
        }
        return url
    }

    // MARK: Load/Save

    func load() throws -> BirthdayProfile? {
        guard fm.fileExists(atPath: profileURL.path) else { return nil }
        let data = try Data(contentsOf: profileURL)
        return try JSONDecoder().decode(BirthdayProfile.self, from: data)
    }

    func save(profile: BirthdayProfile, image: UIImage?) throws {
        var profileToSave = profile

        if let image {
            let fileName = "\(UUID().uuidString).jpg"
            let fileURL = imagesDirURL.appendingPathComponent(fileName)
            guard let jpeg = image.jpegData(compressionQuality: 0.9) else {
                throw NSError(domain: "DiskBirthdayStore", code: -1, userInfo: [NSLocalizedDescriptionKey: "Failed to encode image"])
            }
            try jpeg.write(to: fileURL, options: .atomic)

            // Optionally delete old image if replacing
            if let old = profile.imageFileName, old != fileName {
                let oldURL = imagesDirURL.appendingPathComponent(old)
                try? fm.removeItem(at: oldURL)
            }
            profileToSave.imageFileName = fileName
        }

        let data = try JSONEncoder().encode(profileToSave)
        try data.write(to: profileURL, options: .atomic)
    }

    func loadImage(named: String) -> UIImage? {
        let url = imagesDirURL.appendingPathComponent(named)
        guard let data = try? Data(contentsOf: url) else { return nil }
        return UIImage(data: data)
    }
}
