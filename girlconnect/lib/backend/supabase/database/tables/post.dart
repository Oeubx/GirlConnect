import '../database.dart';

class PostTable extends SupabaseTable<PostRow> {
  @override
  String get tableName => 'Post';

  @override
  PostRow createRow(Map<String, dynamic> data) => PostRow(data);
}

class PostRow extends SupabaseDataRow {
  PostRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => PostTable();

  String? get postId => getField<String>('post_id');
  set postId(String? value) => setField<String>('post_id', value);

  String get postUserRef => getField<String>('post_userRef')!;
  set postUserRef(String value) => setField<String>('post_userRef', value);

  String? get postContent => getField<String>('post_content');
  set postContent(String? value) => setField<String>('post_content', value);

  String? get postImgLinkRef => getField<String>('post_imgLinkRef');
  set postImgLinkRef(String? value) =>
      setField<String>('post_imgLinkRef', value);

  List<String> get postLikes => getListField<String>('post_likes');
  set postLikes(List<String>? value) =>
      setListField<String>('post_likes', value);

  List<String> get postDislikes => getListField<String>('post_dislikes');
  set postDislikes(List<String>? value) =>
      setListField<String>('post_dislikes', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);
}
