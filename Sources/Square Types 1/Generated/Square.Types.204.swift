public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogItemFoodAndBeverageDetails: Hashable, Sendable, JSON.Coded {
        public var calorieCount: Int64?
        public var dietaryPreferences: [Square.CatalogItemFoodAndBeverageDetailsDietaryPreference]?
        public var ingredients: [Square.CatalogItemFoodAndBeverageDetailsIngredient]?

        public init(
            calorieCount: Int64? = nil,
            dietaryPreferences: [Square.CatalogItemFoodAndBeverageDetailsDietaryPreference]? = nil,
            ingredients: [Square.CatalogItemFoodAndBeverageDetailsIngredient]? = nil
        ) {
            self.calorieCount = calorieCount
            self.dietaryPreferences = dietaryPreferences
            self.ingredients = ingredients
        }
    }
}
