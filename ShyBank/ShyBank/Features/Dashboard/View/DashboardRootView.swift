//
//  DashboardRootView.swift
//  ShyBank
//
//  Created by Manoj Reddy on 12/5/26.
//
import SwiftUI

struct DashboardRootView: View
{
    var body:some View
    {
        TabView {
            Tab("Accounts", systemImage: "books.vertical.circle.fill") {
                NavigationStack {
                    AccountsListView()
                }.navigationTitle("Accounts")
                    .navigationDestination(for: AccountsRouter.self) { viewToPush in
                        switch viewToPush {
                        case .accountsList:
                            
                            
                        case .accountsDetails
                        default:
                            <#code#>
                        }
                    }
            }
            Tab("Payments", systemImage: "dollarsign.circle.fill") {
                NavigationStack
                {
                    PaymentsView()
                }.navigationTitle("Payments")
            }
            Tab("Settings", systemImage: "gear.circle.fill") {
                NavigationStack
                {
                    SettingsView()
                }.navigationTitle("Settings")
            }
        }
        
    }
}
