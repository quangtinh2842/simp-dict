//
//  EditWordView.swift
//  simp-dict
//
//  Created by Soren Inis Ngo on 03/02/2026.
//

import SwiftUI

struct EditWordView: View {
  enum Field {
    case word, definition
  }
  
  @FocusState private var _focusedField: Field?
  
  var word: WordModel?
  var onSave: (() -> Void)?
  
  @State private var _wordText: String = ""
  @State private var _definitionText: String = ""
  
  @Environment(\.dismiss) private var _dismiss
  
  var body: some View {
    NavigationStack {
      VStack {
        List {
          Section {
            TextField("", text: $_wordText)
              .font(.custom("Roboto-Medium", size: 17))
              .focused($_focusedField, equals: .word)
              .submitLabel(.next)
              .onSubmit {
                _focusedField = .definition
              }
          } header: {
            Text("Từ chính")
          }
          Section {
            TextEditor(text: $_definitionText)
              .font(.custom("Roboto-Medium", size: 17))
              .frame(minHeight: 150)
              .focused($_focusedField, equals: .definition)
          } header: {
            Text("Giải nghĩa")
          }
        }
      }
      .navigationTitle(word == nil ? "Thêm từ" : "Sửa từ")
      .navigationBarTitleDisplayMode(.inline)
      .toolbarBackground(.visible, for: .navigationBar)
      .toolbar {
        ToolbarItemGroup(placement: .keyboard) {
          Spacer()
          Button("Done") {
            _focusedField = nil
          }
        }
        
        ToolbarItem(placement: .navigationBarLeading) {
          Button("Cancel") {
            _dismiss()
          }
        }
        ToolbarItem(placement: .navigationBarTrailing) {
          Button("Done") {
            if self.word == nil {
              let newWord = WordModel(word: _wordText, definition: _definitionText)
              WordsStore.allWords.append(newWord)
            } else {
              word?.word = _wordText
              word?.definition = _definitionText
            }
            
            UserDefaultsHelper.saveAllWordsToUserDefaults()
            
            if onSave != nil {
              onSave!()
            }
            
            _dismiss()
          }
          .disabled(_wordText.isEmpty || _definitionText.isEmpty)
        }
      }
      .onAppear {
        if self.word != nil {
          _wordText = self.word!.word
          _definitionText = self.word!.definition
        }
      }
    }
  }
}

struct EditWordView_Previews: PreviewProvider {
  static var previews: some View {
    EditWordView()
  }
}
