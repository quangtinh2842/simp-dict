//
//  ListWordsView.swift
//  simp-dict
//
//  Created by Soren Inis Ngo on 03/02/2026.
//

import SwiftUI

struct ListWordsView: View {
  @State private var _isShowingAddNewWordView = false
  @State private var _selectedWord: WordModel? = nil
  
  @State private var _allWords: [WordModel] = []
  
  var body: some View {
    NavigationStack {
      VStack {
        List(_allWords, id: \.self) { word in
          Button(action: {
            _selectedWord = word
          }) {
            VStack(alignment: .leading) {
              Text(word.word)
                .font(.custom("Roboto-Medium", size: 17))
              Text(word.definition)
                .font(.custom("Roboto-Light", size: 17))
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .frame(maxHeight: .infinity)
            .contentShape(Rectangle())
          }
          .buttonStyle(.plain)
        }
      }
      .navigationTitle("Tra từ")
      .navigationBarTitleDisplayMode(.inline)
      .toolbarBackground(.visible, for: .navigationBar)
      .toolbar {
        ToolbarItem(placement: .navigationBarTrailing) {
          Button(action: {
            _isShowingAddNewWordView = true
          }) {
            Image(systemName: "plus")
          }
        }
      }
      .sheet(item: $_selectedWord) { word in
        EditWordView(word: word, onSave: {
          _allWords = []
          _allWords = WordsStore.allWords
        })
      }
      .sheet(isPresented: $_isShowingAddNewWordView) {
        EditWordView(word: nil, onSave: {
          _allWords = WordsStore.allWords
        })
      }
    }
    .onAppear {
      _allWords = WordsStore.allWords
    }
  }
}

struct ListWordsView_Previews: PreviewProvider {
  static var previews: some View {
    ListWordsView()
  }
}
