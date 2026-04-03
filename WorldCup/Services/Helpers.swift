//
//  Helpers.swift
//  WorldCup
//
//  Created by user290835 on 4/3/26.
//

import Foundation

func imgURL(_ string: String?) -> URL? {
    guard let string = string, !string.isEmpty else { return nil }
    let secure = string.hasPrefix("https://")
        ? string.replacingOccurrences(of: "http//", with: "http://")
        : string
    return URL(string: secure)
    
}
