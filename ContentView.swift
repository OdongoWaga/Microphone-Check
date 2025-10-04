//
// Copyright iOS Mastery.
// All Rights Reserved.

import Foundation
import SwiftUI

struct ContentView: View {
    @Binding var manager:VM
    
    
    var body: some View {
        NavigationStack{
            VStack {

                switch manager.audioCapturerState {
                case .started:
                    HStack {
                        RecordButtonView(action: {
                            Task {
                                do {
                                    try await manager.stopTranscription()
                                } catch (let error) {
                                    manager.error = error
                                }

                            }
                        }, col: Color.red, image: "stop.circle")
                        RecordButtonView(action: {
                            manager.pauseRealTimeTranscription()
                        }, col: Color.red, image: "pause.circle")
                    }
                    
                case .paused:
                    HStack {
                        RecordButtonView(action: {
                            Task {
                                do {
                                    try await manager.stopTranscription()
                                } catch (let error) {
                                    manager.error = error
                                }

                            }
                        }, col: Color.red, image: "stop.circle")
                        RecordButtonView(action: {
                            do {
                                try manager.resumeRealTimeTranscription()
                            } catch (let error) {
                                manager.error = error
                            }
                        }, col: Color.red, image: "play.circle")
                    }
                   
                case .stopped:
                    RecordButtonView(action: {
                        Task {
                            do {
                                try await manager.startRealTimeTranscription()
                            } catch (let error) {
                                manager.error = error
                            }
                        }
                    }, col: Color.red, image: "mic.fill")
                }
                
                if manager.audioCapturerState != .stopped, let event = manager.audioInputEvents {
                    
                    MetricsView(elapsedTime: event)
                }
                
                TranscriptionView(manager: $manager)
                
                
            }
            .navigationTitle("Speak")
        }
        
        
        
        
        
        
    }
}

#Preview {
    ContentView(manager: .constant(VM()))
}


struct RecordButtonView: View {
    let action: () -> Void
    let col: Color
    let image: String
    
    var body: some View {
        
        Button(action: action){
            ZStack {
                Circle()
                    .fill(col)
                    .frame(width: 80, height: 80)
                   

                Image(systemName:  image)
                    .font(.system(size: 40))
                    .foregroundStyle(.white)
            }
            
        }
    }
}

struct MetricsView: View {
    
    var elapsedTime: TimeInterval

    private static let sig2Formatter: NumberFormatter = {
        let f = NumberFormatter()
        f.numberStyle = .decimal
        f.usesSignificantDigits = true
        f.minimumSignificantDigits = 2
        f.maximumSignificantDigits = 2
        return f
    }()

    private var elapsedTimeString: String {
        Self.sig2Formatter.string(from: NSNumber(value: elapsedTime)) ?? String(elapsedTime)
    }
    
    
    var body: some View {
       

        VStack(alignment: .leading, spacing: 24) {
            HStack {
                Text("Elapsed time: ")
                    .font(.subheadline)
                    .fontWeight(.semibold)

                Text(elapsedTimeString)
                    .foregroundStyle(.secondary)

            }



        }
    }
}

