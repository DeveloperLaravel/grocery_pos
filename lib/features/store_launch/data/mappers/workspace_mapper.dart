import '../models/workspace_model.dart';
import '../../domain/entities/workspace.dart';
Workspace mapWorkspace(WorkspaceModel m) => Workspace(
  staff:m.actor, admin:m.admin, canSell:m.sell,
  empty:m.counts['configured']==0, hasSales:m.counts['sold']==1,
  hasProducts:m.counts['products']==1, hasStock:m.counts['stock']==1,
  terminals:List.unmodifiable([
    for(final t in m.terminals)
      (id:t['id'] as int, store:t['store_id'] as int, name:t['name'] as String,
       site:t['site'] as String, code:t['terminal_code'] as String),
  ]),
  desks:List.unmodifiable([
    for(final r in m.desks)
      (id:r['id'] as int, name:r['name'] as String, shift:r['mine'] as int?,
       occupied:r['mine']==null && r['taken']==1),
  ]),
);
