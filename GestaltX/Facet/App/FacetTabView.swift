// SPDX-License-Identifier: GPL-3.0-only
//
//  FacetTabView.swift
//  Facet section inside GestaltX: Tools / Backups / Log switched via a
//  segmented picker in the toolbar — a single tab bar only. The six Facet
//  models are owned by ContentView and injected app-wide so every
//  NavigationLink destination sees them.
//

import SwiftUI

struct FacetTabView: View {
    @EnvironmentObject private var app: AppModel
    @State private var section = 0

    var body: some View {
        Group {
            switch section {
            case 1: FacetBackupsView()
            case 2: FacetLogView()
            default: ToolsView()
            }
        }
        .navigationTitle(section == 0 ? Brand.name : section == 1 ? L("Backups") : L("Session Log"))
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Picker("", selection: $section) {
                    Text(L("Tools")).tag(0)
                    Text(L("Backups")).tag(1)
                    Text(L("Session Log")).tag(2)
                }
                .pickerStyle(.segmented)
                .frame(width: 210)
            }
        }
        .task { await app.bootstrap() }
        .fullScreenCover(isPresented: $app.isRespringing) { NeoSpringView() }
        .alert(L("Facet"), isPresented: Binding(get: { app.alertMessage != nil }, set: { if !$0 { app.alertMessage = nil } })) {
            Button(L("OK"), role: .cancel) { app.alertMessage = nil }
        } message: {
            Text(app.alertMessage ?? "")
        }
    }
}
