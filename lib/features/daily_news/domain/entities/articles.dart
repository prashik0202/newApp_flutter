import 'package:equatable/equatable.dart';

class ArticlesEntity extends Equatable{
  final int? id;
  final String? author;
  final String? title;
  final String? description;
  final String? url;
  final String? urlToImage;
  final String? publishedAt;
  final String? content;

  const ArticlesEntity({
    this.id,
    this.author,
    this.title,
    this.description,
    this.url,
    this.urlToImage,
    this.publishedAt,
    this.content,
  });

  @override
  // TODO: implement props
  List<Object?> get props {
    return[
      id,
      title,
      description,
      url,
      urlToImage,
      publishedAt,
      content
    ];
  }


}
