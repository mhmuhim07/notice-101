import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';


part 'notice_model.freezed.dart';
part 'notice_model.g.dart';

@freezed
abstract class NoticeModel with _$NoticeModel {
  const NoticeModel._();

  const factory NoticeModel({
    required String id,
    required String category,
    @JsonKey(name: 'title_en') required String titleEn,
    @JsonKey(name: 'title_bn') required String titleBn,
    @JsonKey(name: 'body_en') required String bodyEn,
    @JsonKey(name: 'body_bn') required String bodyBn,
    @JsonKey(name: 'published_at') required String publishedAt,
    @JsonKey(name: 'is_read') required bool isRead,
    String? link,
  }) = _NoticeModel;

  factory NoticeModel.fromJson(Map<String, dynamic> json) =>
      _$NoticeModelFromJson(json);

  Notice toEntity() => Notice(
    id: id,
    category: category,
    titleEn: titleEn,
    titleBn: titleBn,
    bodyEn: bodyEn,
    bodyBn: bodyBn,
    publishedAt: publishedAt,
    isRead: isRead,
    link: link,
  );
}
