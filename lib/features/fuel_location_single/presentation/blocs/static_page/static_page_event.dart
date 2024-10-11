part of 'static_page_bloc.dart';

abstract class StaticPageEvent extends Equatable {
  const StaticPageEvent();
}

class GetStaticPageListEvent extends StaticPageEvent {
  @override
  List<Object?> get props => [];
}

class GetSingleStaticPageEvent extends StaticPageEvent {
  final String type;

  const GetSingleStaticPageEvent({required this.type});
  @override
  List<Object?> get props => [type];
}
