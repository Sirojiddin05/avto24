import 'package:flutter_bloc/flutter_bloc.dart' show EventTransformer;
import 'package:rxdart/rxdart.dart';

EventTransformer<MyEvent> debounceById<MyEvent>(
  Duration duration,
  String Function(MyEvent event) getId,
) {
  return (events, mapper) {
    return events
        // Group events by the unique id
        .groupBy((event) => getId(event))
        // Apply debounce to each group individually
        .flatMap((group) => group.debounceTime(duration))
        // Flatten the groups back into a single stream
        .flatMap(mapper);
  };
}
