// class ContentResponse {
//   int status;
//   String message;
//   ContentData data;
//
//   ContentResponse({
//     required this.status,
//     required this.message,
//     required this.data,
//   });
//
//   factory ContentResponse.fromJson(Map<String, dynamic> json) => ContentResponse(
//         status: json['status'],
//         message: json['message'],
//         data: ContentData.fromJson(json['data']),
//       );
//
//   Map<String, dynamic> toJson() => {
//         'status': status,
//         'message': message,
//         'data': data.toJson(),
//       };
// }
//
// class ContentData {
//   final String? title;
//   final String? contentHtml;
//   // final String? contentString;
//
//   ContentData({
//     this.title,
//     this.contentHtml,
//     // this.contentString,
//   });
//
//   factory ContentData.fromJson(Map<String, dynamic> json) => ContentData(
//         title: json['title'],
//         contentHtml: json['content'],
//         // contentString: json['content_without_html'],
//       );
//
//   Map<String, dynamic> toJson() => {
//         'title': title,
//         'content': contentHtml,
//         // 'content_without_html': contentString,
//       };
// }
