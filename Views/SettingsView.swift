//
//  SettingsView.swift
//  music
//
//  Created by Anel Torić on 2. 3. 26.
//

import SwiftUI
import SwiftData
import Foundation

struct SettingsView:View{
    @EnvironmentObject var authManager: AuthManager
    @EnvironmentObject var audioManager:AudioPlayerManager
    @State private var showingImporter:Bool = false
    @State private var showingImporterCover:Bool = false
    var faceIDEnabled = true
    var body: some View{
        ZStack{
        ZStack {
            LinearGradient(
                colors: [
                    .black,
                    Color(red: 0.08, green: 0.05, blue: 0.15),
                    Color(red: 0.02, green: 0.02, blue: 0.05)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            Circle()
                .fill(.purple.opacity(0.25))
                .frame(width: 300)
                .blur(radius: 100)
                .offset(x: -120, y: -250)
            
            Circle()
                .fill(.cyan.opacity(0.18))
                .frame(width: 250)
                .blur(radius: 100)
                .offset(x: 140, y: 250)
        }
        VStack(spacing: 20){
            Text("Settings").padding().font(.system(size:34, weight: .bold,design: .default))
            NavigationLink(destination: StatView()){
                HStack(spacing:8){
                    Text("View Stats").font(.headline).foregroundColor(.white)
                }.foregroundStyle(.white)
                    .padding()
                    
                    .frame(maxWidth: .infinity)
                    .background(.white.opacity(0.08))
                    .clipShape(RoundedRectangle(cornerRadius: 18))
                    .shadow(color: .green.opacity(0.4), radius: 10)
            }.background(
                LinearGradient(
                    colors: [.green, .mint],
                    startPoint: .leading,
                    endPoint: .trailing
                )
            ).cornerRadius(30)
            .padding(.horizontal)
            NavigationLink(destination: WrappedView()){
                HStack(spacing:8){
                    Text("Your Wrapped").font(.headline).foregroundColor(.white)
                }.foregroundStyle(.white)
                    .padding()
                    
                    .frame(maxWidth: .infinity)
                    .background(.white.opacity(0.08))
                    .clipShape(RoundedRectangle(cornerRadius: 18))
                    .shadow(color: .green.opacity(0.4), radius: 10)
            }.background(
                LinearGradient(
                    colors: [.green, .mint],
                    startPoint: .leading,
                    endPoint: .trailing
                )
            ).cornerRadius(30)
            .padding(.horizontal)
            Button(action: showImport) {
                HStack(spacing: 8) {
                    Text("Import Songs").font(.headline).foregroundColor(.white)
                }
                .foregroundStyle(.white)
                .padding()
                .frame(maxWidth: .infinity)
                .background(.white.opacity(0.08))
                .clipShape(RoundedRectangle(cornerRadius: 18))
                .shadow(color: .green.opacity(0.4), radius: 10)
            }
            .background(
                LinearGradient(
                    colors: [.green, .mint],
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
            .cornerRadius(30)
            .padding(.horizontal)
            .buttonStyle(.plain)
            Button(action: showImportCover) {
                HStack(spacing: 8) {
                    Text("Import Covers").font(.headline).foregroundColor(.white)
                }
                .foregroundStyle(.white)
                .padding()
                .frame(maxWidth: .infinity)
                .background(.white.opacity(0.08))
                .clipShape(RoundedRectangle(cornerRadius: 18))
                .shadow(color: .green.opacity(0.4), radius: 10)
            }
            .background(
                LinearGradient(
                    colors: [.green, .mint],
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
            .cornerRadius(30)
            .padding(.horizontal)
            .buttonStyle(.plain)
            
            NavigationLink(destination: SubscriptionsView()){
                
                     HStack(spacing: 8) {
                         Text("Subscriptions").font(.headline).foregroundColor(.white)
                     }
                     .foregroundStyle(.white)
                     .padding()
                     .frame(maxWidth: .infinity)
                     .background(.white.opacity(0.08))
                     .clipShape(RoundedRectangle(cornerRadius: 18))
                     .shadow(color: .green.opacity(0.4), radius: 10)
                 
                 
                 .background(
                     LinearGradient(
                         colors: [.green, .mint],
                         startPoint: .leading,
                         endPoint: .trailing
                     )
                 )
                 .cornerRadius(30)
                 .padding(.horizontal)
                 .buttonStyle(.plain)
            }
                
            
            HStack{
                Button{
                    if audioManager.isPlaying{
                        audioManager.togglePlayPause()
                    }
                    authManager.logout()
                }
                label: {
                    Text("Logout")
                        .font(.headline)
                        .foregroundStyle(.black)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            LinearGradient(
                                colors: [.red],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 18))
                        .shadow(color: .green.opacity(0.4), radius: 10)
                        .cornerRadius(30)
                }
            }
            .sheet(isPresented: $showingImporter) {
                FolderImporter { mp3URLs in
                    showingImporter = false
                    Task { await audioManager.importSongs(from: mp3URLs) }
                   print("Found \(mp3URLs.count) songs!")
                    
                }
            }
            .sheet(isPresented: $showingImporterCover) {
                FolderImporterCover { mp3URLs in
                    showingImporterCover = false
                    Task { await audioManager.importCovers(from: mp3URLs) }
                   print("Found \(mp3URLs.count) songs!")
                    
                }
            }
            .padding(.horizontal)
            
            
        }
        .onAppear{
            audioManager.isShowingMiniPlayer = true
            audioManager.isShowingMiniPlayerBottom = false
        }
    }
}
    @MainActor func showImport(){
        showingImporter = true
    }
    @MainActor func showImportCover(){
        showingImporterCover = true
    }
}

struct SubscriptionsView:View {
    @State private var showInfoTier1:Bool = false
    @State private var showInfoTier2:Bool = false
    @State private var showInfoTier3:Bool = false
    @EnvironmentObject var authManager:AuthManager
    @EnvironmentObject var audioManager:AudioPlayerManager
    private var currentPlan: String {
       authManager.currentUser?.plan ?? "free"
       
    }
    private func setPlan(_ plan:String){
        authManager.currentUser?.plan = plan
    }

    
    var body: some View {
        ZStack{
            ZStack {
                LinearGradient(
                    colors: [
                        .black,
                        Color(red: 0.08, green: 0.05, blue: 0.15),
                        Color(red: 0.02, green: 0.02, blue: 0.05)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                Circle()
                    .fill(.purple.opacity(0.25))
                    .frame(width: 300)
                    .blur(radius: 100)
                    .offset(x: -120, y: -250)
                
                Circle()
                    .fill(.cyan.opacity(0.18))
                    .frame(width: 250)
                    .blur(radius: 100)
                    .offset(x: 140, y: 250)
            }
            VStack(spacing:10){
                
                Text("Subscription Plan").font(.title).fontWeight(.bold).padding()
                if(currentPlan == "Free"){
                    Text("Your are currently on the \(currentPlan) plan").font(.title2).fontWeight(.bold)
                }
                else{
                    Text("Your current tier is \(currentPlan)").font(.title2).padding()
                }
                tierView("Tier 1").sheet(isPresented: $showInfoTier1){
                    InfoPopupView(tier: "Tier 1").presentationDetents([.medium,.large])
                }
                tierView("Tier 2").sheet(isPresented: $showInfoTier2){
                    InfoPopupView(tier: "Tier 2").presentationDetents([.medium,.large])
                }
                tierView("Tier 3").sheet(isPresented: $showInfoTier3){
                    InfoPopupView(tier: "Tier 3").presentationDetents([.medium,.large])
                }
                
                
                if(currentPlan != "Free"){
                    Button("Cancel plan"){
                        setPlan("Free")
                    }
                }
                Spacer()
            }
        }.onAppear{
            audioManager.isShowingMiniPlayerBottom = true
            audioManager.isShowingMiniPlayer = false
        }
        
        
    }
    private func tierView(_ tier: String) -> some View{
        HStack{
            Button{
                if(tier == "Tier 1"){
                    showInfoTier1 = true
                }
                else if(tier == "Tier 2"){
                    showInfoTier2 = true
                }
                else{
                   showInfoTier3 = true
                }
            }
            label:{
                Image(systemName: "info.circle").resizable().scaledToFit().frame(width: 20, height: 20).padding(.leading,10)
        }
            Text("\(tier) plan").font(.title2).padding(.vertical,5)
            
            Spacer()
            
            Button
            {
                setPlan(tier)
                audioManager.updateNavigationButtons()
            }
            label:
            {
                Text(currentPlan != tier ? "Switch to \(tier)": "Your plan").frame(height:40).frame(width: 150).padding(5)
                
                    .font(.title3).background(
                        Group {
                            if currentPlan == tier{
                                LinearGradient(colors: [.green,.mint], startPoint: .leading, endPoint: .trailing)
                            }
                            else{
                                Color.clear
                            }
                        }
                    ).foregroundColor(currentPlan == tier  ? .white : .primary).cornerRadius(20).overlay(
                        RoundedRectangle(cornerRadius: 20).stroke(currentPlan == tier ? .green : .gray, lineWidth:2)
                    )
            }
        }.buttonStyle(.plain).padding(5)
    }
    
    
}
struct InfoPopupView:View {
    var tier:String
    @Environment(\.dismiss) private var dismiss
    var body: some View {
        VStack{
            HStack{
                Text("\(tier) info").font(.title).fontWeight(.bold).padding()
                Spacer()
                
                Button{
                    dismiss()
                }label:
                {
                    Image(systemName: "xmark.circle.fill").foregroundColor(.secondary)
                }.padding()
            }
            
            if(tier == "Free"){
                Text("With a \(tier) subscription you have 20 skips a day and 1000 diffrenet songs from each genre you can listen to anytime with a network connection.If you want to unlock unlimited skips and more songs look at other plans :)").font(.title2).padding()
            }
            else if (tier == "Tier 1"){
                Text("With a \(tier) subscription you have unlimited skips 2000 single songs from each genre and  you can listen to anytime with an network connection.You can have all of this for the cheap price of: 1.99$/m").font(.title2).padding()
                
            }
            else if (tier == "Tier 2"){
                Text("With a \(tier) subscription you have unlimited skips and 3000 songs from each genre and  you can listen to anytime with an network connection.You can have all of this for the cheap price of: 2.99$/m").font(.title2).padding()
            }
            else if (tier == "Tier 3"){
                Text("With a \(tier) subscription you have unlimited skips and unlimited diffrenet songs from each genre you can listen to anytime without a network connection.You can have all of this for the cheap price of: 4.99$/m or you can have a one time yearly of 30$").font(.title2).padding()
            }
        
          
        }
        
    }
}
