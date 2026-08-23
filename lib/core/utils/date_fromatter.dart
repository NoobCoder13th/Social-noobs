import 'package:intl/intl.dart';

class DateFromatter {
  String mdhFormat(DateTime date) {
    return DateFormat('MMM d • h:mm a').format(date);
  }

  String dhFormat(DateTime date) {
    return DateFormat('d MMM h:mm a').format(date);
  }

  String timeAgo(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inSeconds < 60) {
      return '${difference.inSeconds}s ago';
    }

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    }

    if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    }

    if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    }

    if (difference.inDays < 30) {
      return '${difference.inDays ~/ 7}w ago';
    }

    if (difference.inDays < 365) {
      return '${difference.inDays ~/ 30}month ago';
    }

    return '${difference.inDays ~/ 365}year ago';
  }
}
