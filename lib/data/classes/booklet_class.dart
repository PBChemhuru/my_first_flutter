
class Booklet {
  final int bookletId;
  final String bookletTitle;
  final String bookletDescription;
  final String bookletLink;
  final String username;
  final int likeCount;
  final String thumbnail;
  final int commentCount;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Booklet({
    required this.bookletId,
    required this.bookletTitle,
    required this.bookletDescription,
    required this.bookletLink,
    required this.username,
    required this.likeCount,
    required this.thumbnail,
    required this.commentCount,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Booklet.fromJson(Map<String, dynamic> json) {
    return switch (json) {
      {
      'bookletId': int bookletId,
      'bookletTitle': String bookletTitle,
      'bookletDescription': String bookletDescription,
      'bookletLink': String bookletLink,
      'username': String username,
      'likeCount': int likeCount,
      'thumbnail': String thumbnail,
      'commentCount': int commentCount,
      'createdAt': String createdAt,
      'updatedAt': String updatedAt
      } => Booklet(
        bookletId: bookletId,
        bookletTitle: bookletTitle,
        bookletDescription: bookletDescription,
        bookletLink: bookletLink,
        username: username,
        likeCount: likeCount,
        thumbnail: thumbnail,
        commentCount: commentCount,
        createdAt: DateTime.parse(createdAt),
        updatedAt: DateTime.parse(updatedAt),
      ),
      _ => throw const FormatException('Failed to load booklet.'),
    };
  }
}
