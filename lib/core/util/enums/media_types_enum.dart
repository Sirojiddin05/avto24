enum MediaType {
  image,
  video;

  bool get isImage => this == image;

  bool get isVideo => this == video;
}
