//
//  DetailsView.swift
//  HappyBirthday
//
//  Created by Rati Jalalishvili on 12.09.25.
//

import SwiftUI

struct DetailsView: View {
    @StateObject var viewModel = DetailsViewModel()
    
    
    var body: some View {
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
            
            DatePicker("Choose Birthday",
                       selection: $viewModel.birthDay,
                       in: Calendar.current.date(from: DateComponents(year: 1980))!...Date.now,
                       displayedComponents: .date)
                .datePickerStyle(.wheel)
                .padding(.horizontal, 64)
            Spacer()
            
            Button {
                
            } label: {
                Text("Show birthday screen")
                    .font(.title)
                    .foregroundStyle(.white)
                    .padding()
                    .background { Color.blue}
                    .clipShape(RoundedRectangle(cornerRadius: 16))
            }
            .disabled(viewModel.isButtonDisabled)
        }
    }
}

#Preview {
    DetailsView()
}
