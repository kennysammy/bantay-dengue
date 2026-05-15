class ActionThrottler {
  DateTime? _lastRun;
  bool canRun({required Duration minimumGap}) {
    final now = DateTime.now();
    if (_lastRun == null || now.difference(_lastRun!) >= minimumGap) {
      _lastRun = now;
      return true;
    }
    return false;
  }
}
