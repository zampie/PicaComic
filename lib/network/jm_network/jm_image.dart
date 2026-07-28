import 'package:pica_comic/base.dart';

/// 图片 CDN 域名. 会被 [JmNetwork.refreshImgHost] 用 /setting 返回的 img_host 覆盖.
const imageUrls = [
  "https://cdn-msp.jmapinodeudzn.net",
  "https://cdn-msp2.jmapinodeudzn.net",
  "https://cdn-msp3.jmapinodeudzn.net",
  "https://cdn-msp.jmapinodeudzn.net",
  "https://cdn-msp2.jmapinodeudzn.net",
  "https://cdn-msp3.jmapinodeudzn.net",
];

/// 运行时动态获取到的图片 host(优先于 [imageUrls]). 为空时使用内置列表.
String? jmImgHostOverride;

String getBaseUrl() {
  if (jmImgHostOverride != null && jmImgHostOverride!.isNotEmpty) {
    return jmImgHostOverride!;
  }
  var i = (int.tryParse(appdata.settings[37]) ?? 0).clamp(0, imageUrls.length - 1);
  return imageUrls[i];
}

String getJmCoverUrl(String id) {
  return "${getBaseUrl()}/media/albums/${id}_3x4.jpg";
}

String getJmImageUrl(String imageName, String id) {
  return "${getBaseUrl()}/media/photos/$id/$imageName";
}

String getJmAvatarUrl(String imageName) {
  return "${getBaseUrl()}/media/users/$imageName";
}
