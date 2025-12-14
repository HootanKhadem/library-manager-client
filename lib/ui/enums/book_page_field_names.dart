enum BookPageFieldNames {
  bookAuthorField(key: 'bookAuthorField'),
  bookIsbnField(key: 'bookIsbnField'),
  bookPublisherField(key: 'bookPublisherField'),
  addBookButton(key: 'addBookButton'),
  bookTitleField(key: 'bookTitleField'),



  addBookButtonText(key: 'Add');


  const BookPageFieldNames({required this.key});
  final String key;
}