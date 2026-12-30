typedef DbRow = Map<String,Object?>;
typedef WorkspaceModel = ({
  int actor, bool admin, bool sell, DbRow counts,
  List<DbRow> terminals, List<DbRow> desks,
});
