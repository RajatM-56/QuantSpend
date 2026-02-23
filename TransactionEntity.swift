import Foundation
import CoreData

@objc(TransactionEntity)
public class TransactionEntity: NSManagedObject, Identifiable {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<TransactionEntity> {
        NSFetchRequest<TransactionEntity>(entityName: "TransactionEntity")
    }

    @NSManaged public var id: Int64
    @NSManaged public var date: Date
    @NSManaged public var amount: Double
    @NSManaged public var categoryId: Int64
    @NSManaged public var categoryName: String
    @NSManaged public var categoryIcon: String
    @NSManaged public var note: String?      // this one IS optional in your model
    @NSManaged public var transactionTypeRaw: String
}
