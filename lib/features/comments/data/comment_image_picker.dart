import '../../../core/platform/local_image_picker.dart';
import '../../../l10n/current_l10n.dart';
import '../domain/comment_composer.dart';

import 'package:image_picker/image_picker.dart';

Future<List<CommentLocalImage>> pickCommentImages(
  int remaining, {
  ImagePicker? imagePicker,
  int? viewId,
}) async => [
  for (final image in await pickLocalImages(
    remaining,
    imagePicker: imagePicker,
    viewId: viewId,
    label: CurrentL10n.value.commentImageFileLabel,
  ))
    CommentLocalImage(image.bytes, image.mimeType),
];
