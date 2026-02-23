import SwiftUI
import CoreData

@available(iOS 17.0, *)
@main
struct MyApp: App {
    
    let persistenceController = PersistenceController.shared
    
    init() {
        // MARK: - Reset Core Data Store Before Launch
        // This completely deletes the SQLite database file
        // and recreates a fresh empty store.
        // ⚠️ This runs EVERY time the app launches.
        
        let container = persistenceController.container
        
        if let storeURL = container.persistentStoreDescriptions.first?.url {
            do {
                try container.persistentStoreCoordinator.destroyPersistentStore(
                    at: storeURL,
                    ofType: NSSQLiteStoreType,
                    options: nil
                )
                
                // Reload the persistent stores after deletion
                container.loadPersistentStores { description, error in
                    if let error = error {
                        fatalError("Failed to reload store: \(error)")
                    }
                }
                
            } catch {
                fatalError("Failed to destroy store: \(error)")
            }
        }
    }
    
    var body: some Scene {
        WindowGroup {
            MainContentView()
                .environment(\.managedObjectContext,
                             persistenceController.container.viewContext)
        }
    }
}
