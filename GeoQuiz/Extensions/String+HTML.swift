//
//  String+HTML.swift
//  GeoQuiz
//
//  Created by user290835 on 4/27/26.
//

import Foundation

extension String {
    func decodeHTML() -> String {
        var result = self
        let replacements: [String: String] = [
            "&amp;": "&",
            "&lt;": "<",
            "&gt;": ">",
            "&quot;": "\"",
            "&#039;": "'",
            "&eacute;": "é",
            "&ntilde;": "ñ",
            "&uuml;": "ü",
            "&ouml;": "ö",
            "&auml;": "ä",
            "&iacute": "Í",
            "&aacute;": "á",
            "$ocirc;": "ô"
        ]
        for (key, value) in replacements {
            result = result.replacingOccurrences(of: key, with: value)
        }
        return result
    }
}
