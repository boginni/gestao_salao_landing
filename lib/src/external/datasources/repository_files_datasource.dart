abstract interface class RepositoryFilesDatasource {
  /// Returns the text of the file at [path] from the project root.
  Future<String> readText(String path);
}
