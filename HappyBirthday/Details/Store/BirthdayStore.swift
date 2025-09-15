//
//  BirthdayStore.swift
//  HappyBirthday
//
//  Created by Rati Jalalishvili on 12.09.25.
//

import Foundation
import UIKit

protocol BirthdayStore {
    func load() throws -> BirthdayProfile?
    /// Overwrites previous profile. If `image` is nil, the old image file is deleted.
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
    private var profileURL: URL { documentsURL.appendingPathComponent(profileFileName) }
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

    /// SINGLE-INSTANCE BEHAVIOR:
    /// - Always overwrite the previous JSON.
    /// - If `image` is provided: save it and delete old image (if different).
    /// - If `image` is nil: delete any previous image so nothing stale remains.
    func save(profile: BirthdayProfile, image: UIImage?) throws {
        let previous = try? load()

        var profileToSave = profile
        let oldFileName = previous?.imageFileName

        if let image { // save new image
            let newName = "\(UUID().uuidString).jpg"
            let newURL = imagesDirURL.appendingPathComponent(newName)
            guard let data = image.jpegData(compressionQuality: 0.9) else {
                throw NSError(domain: "DiskBirthdayStore", code: -2,
                              userInfo: [NSLocalizedDescriptionKey: "Image encoding failed"])
            }
            try data.write(to: newURL, options: .atomic)
            profileToSave.imageFileName = newName

            // delete old image if different
            if let old = oldFileName, old != newName {
                try? fm.removeItem(at: imagesDirURL.appendingPathComponent(old))
            }
        } else {
            // caller wants to overwrite WITHOUT an image -> delete old image
            if let old = oldFileName {
                try? fm.removeItem(at: imagesDirURL.appendingPathComponent(old))
            }
            profileToSave.imageFileName = nil
        }

        let encoded = try JSONEncoder().encode(profileToSave)
        try encoded.write(to: profileURL, options: .atomic)
    }

    func loadImage(named: String) -> UIImage? {
        let url = imagesDirURL.appendingPathComponent(named)
        guard let data = try? Data(contentsOf: url) else { return nil }
        return UIImage(data: data)
    }
}
