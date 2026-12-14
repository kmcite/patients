class EntityRef<T> {
  int targetId = 0;
  T? target;

  void clear() {
    targetId = 0;
    target = null;
  }
}