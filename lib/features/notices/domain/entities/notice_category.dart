import 'package:json_annotation/json_annotation.dart';

@JsonEnum(fieldRename: FieldRename.snake)
enum NoticeCategory { classes, exams, general }

extension NoticeCategoryX on NoticeCategory {
  String get labelKey => switch (this) {
        NoticeCategory.classes => 'classCategory',
        NoticeCategory.exams => 'examCategory',
        NoticeCategory.general => 'generalCategory',
      };
}
