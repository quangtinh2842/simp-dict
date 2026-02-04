//
//  ContentView.swift
//  simp-dict
//
//  Created by Soren Inis Ngo on 03/02/2026.
//

import SwiftUI

struct MainView: View {
  @State private var _isShowingAddNewWordView = false
  
  var body: some View {
    NavigationStack {
      VStack {
        Image("logo")
          .resizable()
          .scaledToFill()
          .frame(width: 150, height: 150)
          .cornerRadius(75)
          .padding(.bottom, 32)
        
        VStack(spacing: 16) {
          NavigationLink(destination: ListWordsView()) {
            Text("Tra từ")
            .frame(width: 200, height: 34)
            .background(Color(red: 57/255, green: 152/255, blue: 130/255))
            .foregroundColor(.white)
            .font(.custom("Roboto-Light", size: 17))
            .cornerRadius(8)
          }
          
          Button(action: {
            _isShowingAddNewWordView = true
          }) {
            Text("Thêm từ mới")
              .frame(width: 200, height: 34)
              .background(Color(red: 57/255, green: 152/255, blue: 130/255))
              .foregroundColor(.white)
              .font(.custom("Roboto-Light", size: 17))
              .cornerRadius(8)
          }
          .sheet(isPresented: $_isShowingAddNewWordView) {
            EditWordView()
          }
        }
      }
      .navigationTitle("SimpDict")
      .navigationBarTitleDisplayMode(.inline)
      .toolbarBackground(.visible, for: .navigationBar)
    }
  }
}

struct MainView_Previews: PreviewProvider {
  static var previews: some View {
    MainView()
  }
}
