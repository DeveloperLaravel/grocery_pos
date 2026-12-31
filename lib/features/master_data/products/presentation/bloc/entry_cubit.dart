import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:grocery_pos/core/staff/access.dart';
import '../../domain/entities/purchase_input.dart';
import '../../domain/usecases/manage_catalog.dart';
import '../../domain/usecases/manage_groups.dart';
import '../../domain/usecases/prepare_entry.dart';
import 'products_event.dart';

typedef EntryView = ({
  EntryInput input, EntryPlan? plan, EntryIssue? issue, bool loading,
  bool failed, Map<int,String> stores, Map<int,String> brands, Map<int,String> categories,
});

@injectable
class EntryCubit extends Cubit<EntryView> {
  final PrepareEntry prepare;
  final ManageCatalog catalog;
  final ManageGroups groups;
  final StaffSession session;
  EntryCubit(this.prepare,this.catalog,this.groups,this.session)
      : super((input: (unit:BuyUnit.piece,nested:false,english:false,
          fields:const <EntryField,String>{},store:null,brand:null,category:null),
          plan:null,issue:null,loading:true,failed:false,stores:const <int,String>{},
          brands:const <int,String>{},categories:const <int,String>{}));

  Map<int,String> _stores = const {}, _brands = const {}, _categories = const {};
  final Map<EntryField,String> _fields = {};
  BuyUnit _unit = BuyUnit.piece;
  int? _store, _category, _brand;
  bool _nested = false, _english = false, _attempted = false;
  int? _user;

  Future<void> start(bool english) async {
    _english = english;
    _user = session.id;
    _publish(loading:true);
    try {
      final options = await catalog.options(null);
      _stores = options.stores;
      _store = options.mainStore;
      _categories = Map.unmodifiable({for(final c in await groups.categories()) if(c.isActive) c.id:c.name});
      _brands = Map.unmodifiable({for(final b in await groups.brands()) if(b.isActive) b.id:b.name});
      if(!isClosed) _publish();
    } catch (_) {
      if(!isClosed) _publish(failed:true);
    }
  }

  void edit(EntryField field,String value) { _fields[field]=value; _publish(); }
  void choose(BuyUnit unit) {
    if (_unit == unit) return;
    // A carton price or opening count must never silently become a piece value.
    _fields.remove(EntryField.cost);
    _fields.remove(EntryField.quantity);
    _fields.remove(EntryField.pieces);
    _fields.remove(EntryField.packs);
    _nested=false;
    _unit=unit;
    _publish();
  }
  void nested(bool value) {
    _fields.remove(EntryField.pieces);
    _fields.remove(EntryField.packs);
    _nested=value;
    _publish();
  }
  void store(int? value) { _store=value; _publish(); }
  void brand(int? value) { _brand=value; _publish(); }
  void category(int? value) { _category=value; _publish(); }

  void _publish({bool loading=false,bool failed=false,List<String> photos=const []}) {
    final EntryInput input = (unit:_unit,nested:_nested,english:_english,
      fields:Map.unmodifiable(_fields),store:_store,category:_category,brand:_brand);
    EntryPlan? plan;
    EntryIssue? issue;
    try {
      if (_user == null || session.id != _user || !session.allows('/products')) {
        throw EntryIssue.account;
      }
      plan=prepare(input,actor:_user,now:DateTime.now(),photos:photos);
    } on EntryIssue catch(e) { issue=e; }
    emit((input:input,plan:plan,issue:_attempted?issue:null,
      loading:loading,failed:failed,stores:_stores,brands:_brands,categories:_categories));
  }

  ProductsEvent? submit(List<String> photos) {
    if (state.loading || state.failed) return null;
    _attempted=true;
    _publish(photos:photos);
    final plan=state.plan;
    if (plan==null) return null;
    return ProductsEvent.createWithBaseUnit(product:plan.product,
      unitName:plan.product.baseUnit,changes:plan.changes);
  }

  void clear() {
    _fields.clear();
    _unit=BuyUnit.piece;
    _nested=false;
    _attempted=false;
    _brand=null;
    _category=null;
    _publish();
  }
}
