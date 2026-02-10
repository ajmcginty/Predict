//
//  ContentView.swift
//  Predict
//
//  Created by Aidan McGinty on 2/9/26.
//

import SwiftUI
import AVFAudio

struct ContentView: View {
    let choicesArray = ["It is certain",
                        "It is decidedly so",
                        "Without a doubt",
                        "Yes, definitely",
                        "You may rely on it",
                        "As I see it, yes",
                        "Most likely",
                        "Outlook good",
                        "Yes",
                        "Signs point to yes",
                        "Reply hazy try again",
                        "Ask again later",
                        "Better not tell you now",
                        "Cannot predict now",
                        "Concentrate and ask again",
                        "Don't count on it",
                        "My reply is no",
                        "My sources say no",
                        "Outlook not so good",
                        "Very doubtful"]
    @State private var prediction = ""
    @State private var audioPlayer: AVAudioPlayer!
    var body: some View {
        VStack {
            
            Spacer()
            
            ZStack {
                Image("predict-ball-image")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 350, height: 350)
                
                Circle()
                    .frame(width: 140, height: 140)
                    .foregroundStyle(.indigo)
                    .offset(y: -20)
                
                Text(prediction)
                    .font(.largeTitle)
                    .frame(width: 90, height: 120)
                    .multilineTextAlignment(.center)
                    .minimumScaleFactor(0.4)
                    .animation(.default, value: prediction)
                    .foregroundStyle(.white)
                    .offset(y: -20)
            }
            
            Spacer()
            
            Button("Hit Me!") {
                prediction = choicesArray.randomElement() ?? "No choices"
                playSound(soundName: "wand")
            }
            .font(.title2)
            .buttonStyle(.glassProminent)
            .tint(.indigo)
        }
        .padding()
    }
    func playSound(soundName: String) {
        if audioPlayer != nil && audioPlayer.isPlaying {
            audioPlayer.stop()
        }
        guard let soundFile = NSDataAsset(name: soundName) else{
            print("😡 Could not read file named \(soundName)")
            return
        }
        do {
            audioPlayer = try AVAudioPlayer(data: soundFile.data)
            audioPlayer.play()
        } catch {
            print("😡 ERROR: \(error.localizedDescription) creating audioPlayer")
        }
    }
}

#Preview {
    ContentView()
}
