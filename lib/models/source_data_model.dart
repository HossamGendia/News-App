class SourcesDataModel {
  final String status;
  final List<SourceDetailsModel> sources;

  SourcesDataModel({required this.status, required this.sources});

  factory SourcesDataModel.fromJson(Map<String, dynamic> json) =>
      SourcesDataModel(
        status: json["status"],
        sources:
            (json["sources"] as List).map((data) {
              return SourceDetailsModel.fromJson(data);
            }).toList(),
      );
}

class SourceDetailsModel {
  final String id;
  final String name;

  SourceDetailsModel({
    required this.id,
    required this.name,
  });

  factory SourceDetailsModel.fromJson(Map<String, dynamic> json) =>
      SourceDetailsModel(
        id: json["id"],
        name: json["name"],
      );
}
