import CoreData

struct PersistenceController {

    static let shared = PersistenceController()

    let container: NSPersistentContainer

    init(inMemory: Bool = false) {

        // Create model programmatically
        let model = NSManagedObjectModel()

        let entity = NSEntityDescription()
        entity.name = "TransactionEntity"
        entity.managedObjectClassName = NSStringFromClass(TransactionEntity.self)

        var properties: [NSAttributeDescription] = []

        func makeAttribute(name: String,
                           type: NSAttributeType,
                           optional: Bool = false) -> NSAttributeDescription {
            let attribute = NSAttributeDescription()
            attribute.name = name
            attribute.attributeType = type
            attribute.isOptional = optional
            return attribute
        }

        properties.append(makeAttribute(name: "id", type: .integer64AttributeType))
        properties.append(makeAttribute(name: "date", type: .dateAttributeType))
        properties.append(makeAttribute(name: "amount", type: .doubleAttributeType))
        properties.append(makeAttribute(name: "categoryId", type: .integer64AttributeType))
        properties.append(makeAttribute(name: "categoryName", type: .stringAttributeType))
        properties.append(makeAttribute(name: "categoryIcon", type: .stringAttributeType))
        properties.append(makeAttribute(name: "note", type: .stringAttributeType, optional: true))
        properties.append(makeAttribute(name: "transactionTypeRaw", type: .stringAttributeType))

        entity.properties = properties
        model.entities = [entity]

        container = NSPersistentContainer(name: "Model", managedObjectModel: model)

        if inMemory {
            container.persistentStoreDescriptions.first?.url = URL(fileURLWithPath: "/dev/null")
        }

        container.loadPersistentStores { _, error in
            if let error = error {
                fatalError("Core Data load failed: \(error)")
            }
        }

        container.viewContext.automaticallyMergesChangesFromParent = true
    }
}
