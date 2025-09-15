//
//  BirthdayCardView.swift
//  HappyBirthday
//
//  Created by Rati Jalalishvili on 15.09.25.
//

import SwiftUI

struct BirthdayCardView: View {
    private var uiSet: UISet = .allCases.randomElement()!
    @ObservedObject private var viewModel: BirthdayCardViewModel
    
    @State private var shareImage: UIImage? = nil
    @State private var isPresentingShareSheet = false
    
    public init(viewModel: BirthdayCardViewModel) {
        self.viewModel = viewModel
    }
    
    var body: some View {
        ZStack {
            backGround
            VStack(spacing: 0) {
                title
                    .padding(.top, 20   )
                ageView
                    .padding(.top, 13)
                bottomTextView
                    .padding(.top, 14)
                avatar
                    .padding(.top, 20)
                nanitLogo
                    .padding(.top, 15)
                    .zIndex(0)
                Spacer()
                shareButton
                    .padding(.vertical, 53)
            }
            .padding(.horizontal, 50)
            .sheet(isPresented: $viewModel.isShowingCamera) {
                CameraPicker(image: $viewModel.capturedImage)
                    .ignoresSafeArea()
            }
            .sheet(isPresented: $isPresentingShareSheet) {
                if let shareImage {
                    ShareSheet(items: [shareImage])
                }
            }
            
        }
    }
    
    var title: some View {
        Text(viewModel.title.uppercased())
            .font(.largeTitle)
            .fontWeight(.heavy)
            .multilineTextAlignment(.center)
            .foregroundStyle(.black)
    }
    
    var bottomTextView: some View {
        Text(viewModel.bottomText.uppercased())
            .font(.largeTitle)
            .fontWeight(.heavy)
            .multilineTextAlignment(.center)
            .foregroundStyle(.black)
    }
    
    var ageView: some View {
        HStack {
            VisualComponent.leftSwirls
                .resizable()
                .frame(width: 50, height: 44)
            VisualComponent.Number(rawValue: viewModel.numberString)!.image
                .resizable()
                .scaledToFit()
                .frame(height: 88)
            VisualComponent.rightSwirls
                .resizable()
                .frame(width: 50, height: 44)
        }
    }
    
    var avatar: some View {
        AvatarCircle(
            image: viewModel.avatar,
            placeholder: uiSet.placeHolderImage, 
            cameraImage: uiSet.cameraImage,
            showCameraIcon: true,
            diameter: 270,
            borderColor: uiSet.primaryColor,
            onCameraTap: {
                viewModel.changeAvatarTapped()
            }
        )
    }
    
    var nanitLogo: some View {
        VisualComponent.nanitLogo
            .resizable()
            .frame(width: 60, height: 20)
    }
    
    var shareButton: some View {
        Button {
            let renderer = ImageRenderer(content: shareableCard)
            renderer.scale = UIScreen.main.scale
            if let uiImage = renderer.uiImage {
                self.shareImage = uiImage
                self.isPresentingShareSheet = true
            }
        } label: {
            HStack {
                Text("Share the news")
                    .foregroundStyle(.white)
                Image(systemName: "paperplane.fill")
                    .resizable()
                    .frame(width: 24, height: 24)
                    .foregroundStyle(.white)
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 12)
            .background {
                VisualComponent.Colors.pink
            }
            .clipShape(RoundedRectangle(cornerRadius: 25))
         
        }
    }
    
    @ViewBuilder
    var backGround: some View {
        uiSet.secondaryColor
            .ignoresSafeArea()
        uiSet.background
            .resizable()
            .ignoresSafeArea()
            .scaledToFill()
    }
}



extension BirthdayCardView {
    @ViewBuilder
    var shareableCard: some View {
        ZStack {
            backGround
            VStack(spacing: 0) {
                title
                    .padding(.top, 20)
                ageView
                    .padding(.top, 13)
                bottomTextView
                    .padding(.top, 14)
                AvatarCircle(
                    image: viewModel.avatar,
                    placeholder: uiSet.placeHolderImage,
                    cameraImage: uiSet.cameraImage,
                    showCameraIcon: false, diameter: 270,
                    borderColor: uiSet.primaryColor,
                    onCameraTap: nil
                )
                .padding(.top, 20)

                nanitLogo
                    .padding(.top, 15)
                    .zIndex(0)

                Spacer(minLength: 0)
            }
            .padding(.horizontal, 50)
        }
    }
}
