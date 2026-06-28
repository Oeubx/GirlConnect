import '../database.dart';

class BadgeTable extends SupabaseTable<BadgeRow> {
  @override
  String get tableName => 'Badge';

  @override
  BadgeRow createRow(Map<String, dynamic> data) => BadgeRow(data);
}

class BadgeRow extends SupabaseDataRow {
  BadgeRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => BadgeTable();

  String? get badgeId => getField<String>('badge_id');
  set badgeId(String? value) => setField<String>('badge_id', value);

  String? get userIdRef => getField<String>('user_idRef');
  set userIdRef(String? value) => setField<String>('user_idRef', value);

  String get badgeName => getField<String>('badge_name')!;
  set badgeName(String value) => setField<String>('badge_name', value);

  String? get badgeType => getField<String>('badge_type');
  set badgeType(String? value) => setField<String>('badge_type', value);

  String? get badgeDescription => getField<String>('badge_description');
  set badgeDescription(String? value) =>
      setField<String>('badge_description', value);

  String? get badgeImgLink => getField<String>('badge_imgLink');
  set badgeImgLink(String? value) => setField<String>('badge_imgLink', value);
}
