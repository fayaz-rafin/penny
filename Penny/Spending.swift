import SwiftUI

struct SpendingView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Text("Spending")
                    .font(.largeTitle.bold())
                Text("Build your detailed spending analytics view here.")
                    .multilineTextAlignment(.center)
                    .foregroundColor(.secondary)
            }
            .padding()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(uiColor: .systemGray6))
            .navigationTitle("Spending")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

struct SpendingView_Previews: PreviewProvider {
    static var previews: some View {
        SpendingView()
    }
}
