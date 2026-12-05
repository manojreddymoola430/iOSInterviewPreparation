//
//  LoginPage.swift
//  ShyBank
//
//  Created by Manoj Reddy on 12/3/26.
//

import SwiftUI

struct LoginView:View {
    
//    ShyBank logo (we'll use a placeholder initially).
//    Username TextField.
//    Password SecureField.
//    Login button.
//    Forgot Password button.
//    Privacy and Terms text.
    
    @State var loginViewModel = LoginViewModel()
    var body: some View
    {
        VStack(alignment: .center) {
            Image(systemName: "person")
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            
            Spacer()
            TextField(text: $loginViewModel.userName) {
                Text("UserName")
            }.padding()
            SecureField(text: $loginViewModel.password) {
                Text("Password")
            }
            Spacer()
            Button {
                print("Login button tapped")
            } label: {
                Text("Login")
            }
           
            Button {
                print("forgot password button tapped")
            } label: {
                Text("Forgot Password")
            }
            
            Text("Privacy")


            
        }
        
    }
}
