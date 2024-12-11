import 'package:equatable/equatable.dart';

class StaticPageEntity extends Equatable {
  final String title, content;

  const StaticPageEntity({
    this.title = '',
    this.content = '',
  });

  @override
  List<Object?> get props => [title, content];
}
