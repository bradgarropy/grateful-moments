//
//  MomentEntryView.swift
//  GratefulMoments
//
//  Created by Brad Garropy on 10/28/25.
//

import SwiftUI
import PhotosUI

struct MomentEntryView: View {
    @State private var title: String = ""
    @State private var note: String = ""
    @State private var image: PhotosPickerItem?
    
    var body: some View {
        NavigationStack {
            ScrollView {
                contentStack
            }
            .scrollDismissesKeyboard(.interactively)
            .navigationTitle("Grateful For")
        }

    }

    var contentStack: some View {
        VStack(alignment: .leading) {
            TextField("Title (Required)", text: $title)
                .font(.title.bold())
                .padding(.top, 48)
            
            Divider()
            
            TextField("Log your small wins", text: $note, axis: .vertical)
                .multilineTextAlignment(.leading)
                .lineLimit(5...Int.max)
            
            photoPicker
        }.padding()
    }
    
    private var photoPicker: some View {
        PhotosPicker(selection: $image) {
            Image(systemName: "photo.badge.plus.fill")
                .font(.largeTitle)
                .frame(height: 250)
                .frame(maxWidth: .infinity)
                .background(Color(white: 0.4, opacity: 0.32))
                .clipShape(RoundedRectangle(cornerRadius: 16))
        }
    }
}

#Preview {
    MomentEntryView()
}
