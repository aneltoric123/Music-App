//
//  ContentView.swift
//  music
//
//  Created by Anel Torić on 22. 2. 26.
//

import SwiftUI
import AVFoundation
import SwiftData
import Swift
enum Route: Hashable {
    case song(Song)
    case queue
    case addQueuePlaylist([Song])
    case addSingleSong(Song)
}

struct ContentView: View {
    
    @EnvironmentObject var audioManager: AudioPlayerManager
    @EnvironmentObject var authManager: AuthManager
    @EnvironmentObject var networkManager: NetworkMonitor
    @Environment(\.modelContext) private var context
    @Environment(\.scenePhase) private var scenePhase
    @State var notOnline:Bool = false
    @State private var navPath = NavigationPath()
    @State private var currentDay = Calendar.current.startOfDay(for: Date())
    var likedSongsPlaylist:Playlist { authManager.likedSongsPlaylist!
    }
    var likedSongs:[Song] {likedSongsPlaylist.songs}
    @Query var allSongs:[Song]
    @State var songs:[Song] = []
    var body: some View {
       
       
        NavigationStack(path: $navPath){
            
            TabView {
                HomeView(navPath: $navPath,songs:songs).tabItem{
                    Label("Home",systemImage: "house")
                    
                }
                SearchView(songs:songs).tabItem{
                    Label("Search",systemImage: "magnifyingglass")
                }
                LibraryView().tabItem{
                    Label("Library",systemImage: "folder.fill")
                }
                SettingsView().tabItem{
                    Label("Settings",systemImage: "gearshape.fill")
                }
            }
            .task{
                if allSongs.isEmpty {
                    importData(context: context)
                    songs = generateSongs()
                    audioManager.songs = songs
                }
                else{
                    
                    deleterepeatArtists()
                }
                songs = generateSongs()
                audioManager.songs = songs
                
            }
            .navigationDestination(for: Route.self) { route in
                switch route {
                    
                case .queue:
                    QueueView(navPath: $navPath)
                    
                case .song(let song):
                    SongView(song: song, navPath: $navPath)
                    
                case .addQueuePlaylist(let songs):
                    AddSongsPlaylistView(songs: songs,navPath:$navPath)
                    
                case .addSingleSong(let song):
                    AddSongPlaylistView(song: song)
                }
            }.environmentObject(audioManager).environmentObject(authManager)
            
            .onChange(of: scenePhase) { _, phase in
                if phase == .active{
                    resetSkips()
                }
                if phase != .active && audioManager.currentSong != nil { audioManager.saveNow() }
                
            }
            .onChange(of: networkManager.isOnline){
                if(!networkManager.isOnline && authManager.currentUser?.plan != "Tier 3"){
                    notOnline = true
                }
                else{
                    notOnline = false
                }
            }
            .onChange(of: authManager.currentUser?.plan){
                if(!networkManager.isOnline && authManager.currentUser?.plan != "Tier 3"){
                    notOnline = true
                }
                else{
                    notOnline = false
                }
                if(authManager.currentUser != nil){
                    songs = generateSongs()
                    audioManager.songs = songs
                }
            }
            .onAppear{
                resetSkips()
            }.sheet(isPresented:$notOnline){
                Text("Error:No internet connection.Please connect to Wifi or Mobile Data to continue using app.").padding().interactiveDismissDisabled().presentationDetents([.large])
            }
            
            
            
        } .overlay(alignment: .bottom) {
            if audioManager.currentSong != nil && audioManager.isShowingMiniPlayer{
                MiniPlayerView(navPath:$navPath)
                    .padding(.bottom,50)
                    .transition(.move(edge: .bottom))
            }
            else if  audioManager.currentSong != nil && audioManager.isShowingMiniPlayerBottom{
                MiniPlayerView(navPath:$navPath)
                    .transition(.move(edge: .bottom))
            }
        }
    }
    func resetSkips(){
        let today = Calendar.current.startOfDay(for: Date())
        if today != currentDay{
            currentDay = today
            audioManager.skips = 0
        }
        print(audioManager.skips)
    }
    func generateSongs() -> [Song] {
        let plan = authManager.currentUser!.plan
        var songs:[Song] = []
        let genres:[String] = ["Balkan","Rap","Pop"]
        var limit:Int
        if(plan == "Tier 3"){
            return (try? context.fetch(FetchDescriptor<Song>())) ?? []
        }
        switch(plan){
        case "Tier 1": limit = 2000
        case "Tier 2": limit = 3000
        default:
            limit = 1000
        }
        for genre in genres {
            var descriptor = FetchDescriptor<Song>(
                predicate: #Predicate<Song> {$0.genre!.name == genre}
            )
            descriptor.fetchLimit = limit
            songs += (try? context.fetch(descriptor)) ?? []
        }
        
        return songs
    }
    
    

    func clearDatabase() {
        let container = try! ModelContainer(for: Song.self, Artist.self)
        let context = ModelContext(container)

        do {
           
            let songs = try context.fetch(FetchDescriptor<Song>())
            for song in songs {
                context.delete(song)
            }
        
            try context.save()
            print("Database cleared successfully.")
        } catch {
            print("Error clearing database: \(error)")
        }
    }
    private func deleterepeatArtists(){
        do{
            let descriptor = FetchDescriptor<Artist>()
            let result = try context.fetch(descriptor)
            for artist in result {
                if artist.songs.count == 0{
                    context.delete(artist)
                }
            }
            
        }
        catch{
            print("\(error)")
        }
    }

    private func checkAndImport() {
        do {
            let descriptor = FetchDescriptor<Song>()
            let count = try context.fetch(descriptor).count
            
            if count == 0 {
                print("Database empty. Importing JSON...")
                importData(context: context)
            } else {
                print("Database already contains \(count) songs")
            }
        } catch {
            print("Check failed:", error)
        }
    }


}

    
    

