String getTimeDifference(String? timestamp) {
  // If timestamp is null, assign it the current time in ISO 8601 format
  timestamp ??= DateTime.now().toIso8601String();

  // Parse the input timestamp into DateTime object
  DateTime createdAt = DateTime.parse(timestamp);

  // Get the current time in UTC
  DateTime currentTime = DateTime.now().toUtc();

  // Calculate the difference in time
  Duration difference = currentTime.difference(createdAt);

  // If the difference is more than 1 year, return the difference in years
  if (difference.inDays >= 365) {
    int years = (difference.inDays / 365).floor();
    return '$years yr';
  }

  // If the difference is more than 1 month, return the difference in months
  if (difference.inDays >= 30) {
    int months = (difference.inDays / 30).floor();
    return '$months mon';
  }

  // If the difference is more than 1 day, return the difference in days
  if (difference.inDays > 0) {
    return '${difference.inDays}d';
  }

  // If the difference is more than 1 hour, return the difference in hours
  if (difference.inHours > 0) {
    return '${difference.inHours}h';
  }

  // If the difference is more than 1 minute, return the difference in minutes
  if (difference.inMinutes > 0) {
    return '${difference.inMinutes}m';
  }

  // Otherwise, return the difference in seconds
  return '${difference.inSeconds}s';
}
