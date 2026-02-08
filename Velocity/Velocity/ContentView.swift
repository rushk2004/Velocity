import SwiftUI
import Combine

struct ContentView: View {
    @ObservedObject var viewModel: LauncherViewModel
    
    var body: some View {
        VStack(spacing: 0) {
            // HEADER
            HStack {
                Text(viewModel.isShowingSearch ? "Add to Velocity" : "My Vault")
                    .font(.system(size: 13, weight: .bold))
                Spacer()
                
                Button(action: {
                    // Using Main thread for the toggle
                    DispatchQueue.main.async {
                        withAnimation(.spring()) {
                            viewModel.isShowingSearch.toggle()
                            viewModel.isEditMode = false
                            viewModel.searchText = ""
                        }
                    }
                }) {
                    Image(systemName: viewModel.isShowingSearch ? "chevron.left.circle.fill" : "plus.circle.fill")
                        .foregroundColor(.orange)
                        .font(.title3)
                }
                .buttonStyle(.plain)
                
                if !viewModel.isShowingSearch && !viewModel.savedApps.isEmpty {
                    Button(viewModel.isEditMode ? "Done" : "Edit") {
                        withAnimation { viewModel.isEditMode.toggle() }
                    }
                    .buttonStyle(.bordered)
                    .controlSize(.small)
                }
            }
            .padding()
            .background(Color.primary.opacity(0.05))
            // MAIN CONTENT
            if viewModel.isShowingSearch {
                VStack(spacing: 0) {
                    TextField("Search all apps...", text: $viewModel.searchText)
                        .textFieldStyle(.plain)
                        .padding(10)
                        .background(Color.black.opacity(0.1))
                    
                    // SWITCHED FROM LIST TO SCROLLVIEW FOR STABILITY
                    ScrollView {
                        LazyVStack(spacing: 2) {
                            let results = viewModel.filteredResults
                            
                            if results.isEmpty && !viewModel.searchText.isEmpty {
                                Text("No apps found")
                                    .foregroundColor(.secondary)
                                    .padding(.top, 20)
                            } else {
                                ForEach(results) { app in
                                    AppRow(app: app, isEditMode: false, showAddIcon: true,
                                           onAction: { viewModel.addToVault(app) },
                                           onDelete: {})
                                }
                            }
                        }
                        .padding(8)
                    }
                    .background(Color(NSColor.controlBackgroundColor))
                }

            } else {
                ScrollView {
                    LazyVStack(spacing: 4) {
                        if viewModel.savedApps.isEmpty {
                            VStack(spacing: 12) {
                                Image(systemName: "tray").font(.title)
                                Text("Your vault is empty.").font(.caption)
                            }
                            .foregroundColor(.secondary)
                            .padding(.top, 60)
                        } else {
                            ForEach(viewModel.savedApps) { app in
                                AppRow(app: app,
                                       isEditMode: viewModel.isEditMode,
                                       showAddIcon: false,
                                       onAction: { viewModel.launch(app) },
                                       onDelete: {
                                           withAnimation { viewModel.deleteApp(app) }
                                       })
                            }
                        }
                    }
                    .padding(8)
                }
                .background(Color(NSColor.controlBackgroundColor))
            }
            
            Divider()
            
            HStack {
                Spacer()
                Button("Quit") { NSApplication.shared.terminate(nil) }
                    .padding(8).font(.caption2).foregroundColor(.secondary).buttonStyle(.plain)
            }
        }
        .frame(width: 300, height: 450)
    }
}

// MARK: - AppRow Definition
// This was likely what the compiler was missing!
struct AppRow: View {
    let app: VelocityAppItem
    let isEditMode: Bool
    let showAddIcon: Bool
    let onAction: () -> Void
    let onDelete: () -> Void
    
    @State private var isHovering = false

    var body: some View {
        HStack(spacing: 8) {
            if isEditMode {
                Button(action: onDelete) {
                    Image(systemName: "minus.circle.fill")
                        .foregroundColor(.red)
                        .font(.title3)
                }
                .buttonStyle(.plain)
                .transition(.move(edge: .leading).combined(with: .opacity))
            }
            
            HStack {
                Image(nsImage: app.icon)
                    .resizable()
                    .frame(width: 20, height: 20)
                Text(app.name)
                    .font(.subheadline)
                    .lineLimit(1)
                Spacer()
                if showAddIcon {
                    Image(systemName: "plus.circle.fill").foregroundColor(.orange)
                } else if !isEditMode && isHovering {
                    Image(systemName: "arrow.up.right.square.fill").foregroundColor(.orange).font(.caption)
                }
            }
            .padding(8)
            .background(isHovering && !isEditMode ? Color.primary.opacity(0.1) : Color.clear)
            .cornerRadius(8)
            .contentShape(Rectangle())
            .onTapGesture {
                onAction()
            }
        }
        .onHover { isHovering = $0 }
    }
}
