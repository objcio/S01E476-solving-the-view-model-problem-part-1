//

import SwiftUI
import Observation

@Observable
class UserViewModel {
    var name: String
    var clicks = 0

    init(name: String) {
        self.name = name
        print("UserViewModel init")
    }
}

struct UserViewModelInit {
    var name: String

    func make() -> UserViewModel {
        UserViewModel(name: name)
    }
}

struct UserView: View {
    @State var viewModel: UserViewModel
    var name: String
    init(name: String) {
        self.name = name
        self.viewModel = UserViewModel(name: name)
    }
    var body: some View {
        VStack {
            Text(viewModel.name)
            Stepper("User clicks \(viewModel.clicks)", value: $viewModel.clicks)
        }
        .onChange(of: name) {
            self.viewModel = UserViewModel(name: name)
        }
        .fixedSize()
    }
}

struct ContentView: View {
    @State var value = 0
    @State var toggle = false
    var body: some View {
        VStack {
            UserView(name: toggle ? "Florian": "Chris")
                .border(.blue)
            Stepper("Counter: \(value)", value: $value)
            Toggle("Switch user", isOn: $toggle)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
