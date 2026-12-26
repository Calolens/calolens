class DishPicture {
  const DishPicture(
    this.dish,
    this.file,
    this.author,
    this.licence,
    this.licenceUrl,
    this.page,
  );
  final String dish, file, author, licence, page;
  final String? licenceUrl;
}

const dishPictures = <String, DishPicture>{};
