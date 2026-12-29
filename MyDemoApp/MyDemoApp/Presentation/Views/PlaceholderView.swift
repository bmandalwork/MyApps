//
//  PlaceholderView.swift
//  MyDemoApp
//
//  Created by Binod Mandal on 29/12/26.
//

import SwiftUI

struct PlaceholderView: View {
    let title: String
    let icon: String

    var body: some View {
        VStack(spacing: 12) {
            AppImage(.system(icon), font: .largeTitle)
            AppText(title, font: .title2.bold())
            AppText(Strings.comingSoon, color: \.textSecondary)
        }
    }
}

