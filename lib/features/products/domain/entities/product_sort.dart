enum SortType {
  latest,           
  priceHighToLow,   
  priceLowToHigh,   
}
int sortValue(SortType sort) {
  switch (sort) {
    case SortType.latest:
      return 0;
    case SortType.priceLowToHigh:
      return 1;
    case SortType.priceHighToLow:
      return 2;
  }
}
