import SwiftUI
import AppKit

struct ContentView: View {
    @State private var text = ""
    @State private var textt = ""
    @State private var imageName = "Image" // initial image

    @FocusState private var focusedField: Field?

    enum Field {
        case first, second
    }

    let cornerRadius: CGFloat = 25

    var body: some View {
        GeometryReader { geo in
            ZStack {
                // Background image
                Image(imageName)
                    .resizable()
                    .scaledToFill()
                    .frame(width: geo.size.width, height: geo.size.height)
                    .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
                    .edgesIgnoringSafeArea(.all)
                    .allowsHitTesting(false)
                    .zIndex(0)

                // First text field
                if !text.isEmpty {
                    Rectangle()
                        .fill(Color(red: 177/255, green: 208/255, blue: 233/255))
                        .frame(width: 210, height: 20)
                        .position(x:115, y:241)
                        .zIndex(1)
                }

                TextField("", text: $text)
                    .textFieldStyle(PlainTextFieldStyle())
                    .frame(width: 200, height: 28)
                    .position(x:115, y:241)
                    .zIndex(2)
                    .focused($focusedField, equals: .first)

                // Second text field
                if !textt.isEmpty {
                    Rectangle()
                        .fill(Color(red: 177/255, green: 208/255, blue: 233/255))
                        .frame(width: 220, height: 20)
                        .position(x:120, y:274)
                        .zIndex(1)
                }

                SecureField("", text: $textt)
                    .textFieldStyle(PlainTextFieldStyle())
                    .frame(width: 200, height: 30)
                    .position(x:115, y:274)
                    .zIndex(2)
                    .focused($focusedField, equals: .second)
                    .onChange(of: focusedField) { newValue in
                        if newValue == .second {
                            // Change image when second field is focused
                            imageName = "Image2" // replace with your second image asset name
                        } else {
                            // Restore original image when focus is lost
                            imageName = "Image"
                        }
                    }

                // Invisible button overlay
                Button(action: {
                    print("[DEBUG] Values:", text, textt)
                    // runAppleScriptViaOsascript(...) can go here
                }) {
                    Color.clear
                }
                .frame(width: 300, height: 100)
                .contentShape(Rectangle())
                .position(x:115, y:350)
                .zIndex(3)
            }
        }
        .frame(minWidth: 160, minHeight: 120) // minimum window size
    }
}
