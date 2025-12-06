enum StorageType {
  product,
  store;

  @override
  String toString() => this == StorageType.product
      ? 'product'
      : this == StorageType.store
          ? 'store'
          : 'images';
}
