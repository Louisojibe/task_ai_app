import 'package:isar/isar.dart';

part 'project.g.dart';

@collection
class Project {
  Id id = Isar.autoIncrement;
  late String name;
  late DateTime createdAt;

  Project({required this.name, required this.createdAt});
}