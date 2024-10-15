import 'package:equatable/equatable.dart';

class WorkTimesEntity extends Equatable {
  const WorkTimesEntity(
      {required this.start, required this.day, required this.end});

  final int day;
  final String start;
  final String end;

  @override
  List<Object?> get props => [day, start, end];
}
