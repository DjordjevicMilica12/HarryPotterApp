//
//  CircleImage.swift
//  HarryPotter
//
//  Created by Milica Djordjevic on 16. 3. 2026..
//

import SwiftUI


struct CircleImage: View {
    let imageURL: String?
    var sizeWidth: CGFloat = 60
    var sizeHeight: CGFloat = 50
    
    var body: some View {
        Group{
            if let imageURL,
               let url = URL(string: imageURL), !imageURL.isEmpty{
                AsyncImage(url: url){
                    image in
                    image.resizable()
                        .scaledToFill()
                        .clipShape(Circle())
                } placeholder:{
                    ProgressView()
                }
            }else {
                Image(systemName: "person.crop.circle.fill")
                    .resizable()
                    .scaledToFill()
                    .foregroundStyle(.gray)
            }
        }
        .frame(width: sizeWidth, height: sizeHeight)
    }
}

#Preview {
    CircleImage(imageURL: "https://ik.imagekit.io/hpapi/harry.jpg")
}
