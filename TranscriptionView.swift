//
// Copyright iOS Mastery.
// All Rights Reserved.


import SwiftUI

struct TranscriptionView: View {
    @Binding var manager: VM

    var body: some View {
        Group {
            if manager.volatileTranscript.characters.isEmpty && manager.finalizedTranscript.characters.isEmpty {
                Text("No Transcripts Available.")
                    .font(.subheadline).foregroundStyle(.secondary)
            } else {
                VStack(alignment: .leading, spacing: 24) {
                    Text(manager.finalizedTranscript + manager.volatileTranscript)
                        .frame(maxWidth: .infinity, alignment: .leading)

                    if let confidence = manager.finalizedTranscript.transcriptionConfidence {
                        HStack {
                            Text("Confidence")
                                .font(.subheadline)
                                .fontWeight(.semibold)
            
                            Text(confidence, format: .number.precision(.fractionLength(2)))
            
                        }
                        .foregroundStyle(.secondary)
                    }
                }
            }
        }
        .listRowInsets(.horizontal, 20)
    }

}
