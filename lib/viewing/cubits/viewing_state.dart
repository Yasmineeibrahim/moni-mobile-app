class ViewingState {
  final bool live;
  final bool walls;
  final bool cleanMap;
  final int room;
  final bool sheet;

  const ViewingState({
    this.live = true,
    this.walls = false,
    this.cleanMap = false,
    this.room = -1,
    this.sheet = false,
  });

  ViewingState copyWith({
    bool? live,
    bool? walls,
    bool? cleanMap,
    int? room,
    bool? sheet,
  }) {
    return ViewingState(
      live: live ?? this.live,
      walls: walls ?? this.walls,
      cleanMap: cleanMap ?? this.cleanMap,
      room: room ?? this.room,
      sheet: sheet ?? this.sheet,
    );
  }
}
