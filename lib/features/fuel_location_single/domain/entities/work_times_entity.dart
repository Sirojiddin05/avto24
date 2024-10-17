import 'package:equatable/equatable.dart';

class WorkTimesEntity extends Equatable {
  const WorkTimesEntity({this.start = '', this.day = -1, this.end = ''});

  final int day;
  final String start;
  final String end;

  @override
  List<Object?> get props => [day, start, end];
}
