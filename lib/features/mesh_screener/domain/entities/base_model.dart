/// Base abstract class for all models in the mesh_screener feature
/// Ensures all models have JSON serialization capabilities
abstract class BaseModel {
  /// Converts the model to a JSON map
  Map<String, dynamic> toJson();
  
  /// Creates a model instance from a JSON map
  /// This should be implemented by each concrete class
  // factory BaseModel.fromJson(Map<String, dynamic> json);
}

/// Abstract class for selectable items in the screener
/// Used for items that can be selected in radio lists or dropdowns
abstract class SelectableModel extends BaseModel {
  /// Returns the display label for this selectable item
  String get displayLabel;
  
  /// Returns a unique identifier for this item
  String get identifier => displayLabel;
}

/// Abstract class for material-related models
abstract class MaterialModel extends SelectableModel {
  /// The name of the material
  String get materialName;
  
  @override
  String get displayLabel => materialName;
}

/// Abstract class for process-related models
abstract class ProcessModel extends SelectableModel {
  /// The type of process
  String get processType;
  
  @override
  String get displayLabel => processType;
}

/// Abstract class for corrosion loop models
abstract class CorrosionLoopModel extends SelectableModel {
  /// The corrosion loop identifier
  String get loopIdentifier;
  
  @override
  String get displayLabel => loopIdentifier;
}
