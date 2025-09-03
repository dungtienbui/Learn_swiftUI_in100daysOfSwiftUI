//
//  Bundle-Decodable.swift
//  MoonshotApp
//
//  Created by BÙI TIẾN DŨNG on 20/3/25.
//

import Foundation

extension Bundle {
    func decode<T: Codable>(_ file: String) -> T {
        guard let resourceURL = self.url(forResource: file, withExtension: nil) else {
            fatalError("Can't find the url \(file)")
        }
        
        guard let data = try? Data(contentsOf: resourceURL) else {
            fatalError("Fail to load resource \(file) !")
        }
        
        let decoder = JSONDecoder()
        
        let fomatter = DateFormatter()
        fomatter.dateFormat = "yyy-MM-dd"
        
        decoder.dateDecodingStrategy = .formatted(fomatter)
        
        do {
            return try decoder.decode(T.self, from: data)
        } catch DecodingError.keyNotFound(let key, let context) {
            fatalError("Failed to decode \(file) from bundle due to missing key '\(key.stringValue)' – \(context.debugDescription)")
        } catch DecodingError.typeMismatch(_, let context) {
            fatalError("Failed to decode \(file) from bundle due to type mismatch – \(context.debugDescription)")
        } catch DecodingError.valueNotFound(let type, let context) {
            fatalError("Failed to decode \(file) from bundle due to missing \(type) value – \(context.debugDescription)")
        } catch DecodingError.dataCorrupted(_) {
            fatalError("Failed to decode \(file) from bundle because it appears to be invalid JSON.")
        } catch {
            fatalError("Failed to decode \(file) from bundle: \(error.localizedDescription)")
        }
    }
}
