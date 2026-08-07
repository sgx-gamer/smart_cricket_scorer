/// Generic (value, label) pair used to populate filter dropdowns,
/// selectors, and chips across every feature's search/filter UI, per
/// Filter Components spec ("Filters should be reusable across modules").
class FilterOption<T> {
  final T value;
  final String label;
  final int? count;

  const FilterOption({required this.value, required this.label, this.count});
}
