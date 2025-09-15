//
//  DetailsView.swift
//  HappyBirthday
//
//  Created by Rati Jalalishvili on 12.09.25.
//

import SwiftUI
import PhotosUI


struct DetailsView: View {
    @StateObject var viewModel = DetailsViewModel()
    
    var body: some View {
        NavigationStack(path: $viewModel.path) {
            VStack(spacing: 16) {
                Text("Happy Birthday")
                    .font(.largeTitle)
                    .fontWeight(.heavy)
                    .padding(.vertical, 32)
                
                Text("Name")
                    .font(.title)
                    .fontWeight(.bold)
                
                TextField("Please Enter Name", text: $viewModel.name)
                    .font(.title)
                    .padding(.horizontal, 64)
                    .frame(height: 40)
                
                Text("Choose Birtday")
                    .font(.title)
                    .fontWeight(.bold)
                
                birthdayPicker
                
                photoSection
                
                Spacer()
                showBirthdayScreen
            }
            .sheet(isPresented: $viewModel.showCamera) {
                CameraPicker(image: $viewModel.avatarImage)
                    .ignoresSafeArea()
            }
            .alert("Camera Access Needed",
                   isPresented: $viewModel.showSettingsAlert) {
                Button("Open Settings") { viewModel.openAppSettings() }
                Button("Cancel", role: .cancel) { }
            } message: {
                Text("Please allow camera access in Settings to take a photo.")
            }.navigationDestination(for: Route.self) { route in
                switch route {
                case .birthday:
                    let factory = BirthdayCardFactory()
                    factory.createBirthdayCard(
                        name: viewModel.name,
                        birthDay: viewModel.birthDay,
                        avatar: viewModel.avatarSwiftImage
                    )
                }
            }
        }
    }
    
    var birthdayPicker: some View {
        DatePicker("",
                   selection: $viewModel.birthDay,
                   in: Calendar.current.date(from: DateComponents(year: 1980))!...Date.now,
                   displayedComponents: .date)
        .datePickerStyle(.wheel)
        .padding(.horizontal, 64)
    }
    
    var photoSection: some View {
        VStack(spacing: 12) {
            photoPreview
                .clipShape(Circle())
            imageProviderHStack
        }
        .padding(.top, 8)
        .padding(.horizontal, 24)
    }
    
    var showBirthdayScreen: some View {
        Button {
            viewModel.showBirthdayScreen()
        } label: {
            Text("Show birthday screen")
                .font(.title)
                .foregroundStyle(.white)
                .padding()
                .background { Color.blue}
                .clipShape(RoundedRectangle(cornerRadius: 16))
        }
        .disabled(viewModel.isButtonDisabled)
        .padding(.vertical, 16)
    }
    
    var photoPreview: some View {
        Group {
            if let avatarImage = viewModel.avatarImage {
                Image(uiImage: avatarImage)
                    .resizable()
                    .frame(width: 120, height: 120)
                    .scaledToFill()
            } else {
                Image(systemName: "photo.fill")
                    .resizable()
                    .foregroundStyle(.gray)
            }
        }
        .frame(width: 120, height: 120)
        
    }
    
    var imageProviderHStack: some View {
        HStack(spacing: 12) {
            PhotosPicker(
                selection: $viewModel.selectedPhotoItem,
                matching: .images,
                photoLibrary: .shared()
            ) {
                Label("Choose Photo", systemImage: "photo.on.rectangle")
                    .font(.headline)
                    .padding(.vertical, 10)
                    .padding(.horizontal, 14)
                    .background(Color.blue.opacity(0.12))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            
            Button {
                viewModel.handleCameraButtonTapped()
            } label: {
                Label("Take Photo", systemImage: "camera")
                    .font(.headline)
                    .padding(.vertical, 10)
                    .padding(.horizontal, 14)
                    .background(Color.green.opacity(0.12))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            .disabled(!UIImagePickerController.isSourceTypeAvailable(.camera))
        }
    }
}

#Preview {
    DetailsView()
}
