//
//  String+Masking.swift
//  MyDemoApp
//
//  Created by Binod Mandal on 29/12/26.
//

import Foundation

extension String {
    /// "tester@gmail.com" becomes "tes*****@gmail.com". At least one character stays hidden.
    var maskedEmail: String {
        guard let at = lastIndex(of: "@") else { return self }
        let name = self[..<at]
        let visible = name.prefix(min(3, max(name.count - 1, 0)))
        return visible + "*****" + self[at...]
    }
}
