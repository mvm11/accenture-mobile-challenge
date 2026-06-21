import 'package:flutter_test/flutter_test.dart';
import 'package:accenture_mobile_challenge/ui/helpers/date_formatter.dart';

void main() {
  group('DateFormatter.relative', () {
    test('returns "Just now" for less than 1 minute ago', () {
      final date = DateTime.now().subtract(const Duration(seconds: 30));
      expect(DateFormatter.relative(date), 'Just now');
    });

    test('returns "Just now" for 59 seconds ago', () {
      final date = DateTime.now().subtract(const Duration(seconds: 59));
      expect(DateFormatter.relative(date), 'Just now');
    });

    test('returns "1 min ago" for exactly 1 minute ago', () {
      final date = DateTime.now().subtract(const Duration(minutes: 1));
      expect(DateFormatter.relative(date), '1 min ago');
    });

    test('returns "30 min ago" for 30 minutes ago', () {
      final date = DateTime.now().subtract(const Duration(minutes: 30));
      expect(DateFormatter.relative(date), '30 min ago');
    });

    test('returns "59 min ago" for 59 minutes ago', () {
      final date = DateTime.now().subtract(const Duration(minutes: 59));
      expect(DateFormatter.relative(date), '59 min ago');
    });

    test('returns "1 h ago" for exactly 1 hour ago', () {
      final date = DateTime.now().subtract(const Duration(hours: 1));
      expect(DateFormatter.relative(date), '1 h ago');
    });

    test('returns "12 h ago" for 12 hours ago', () {
      final date = DateTime.now().subtract(const Duration(hours: 12));
      expect(DateFormatter.relative(date), '12 h ago');
    });

    test('returns "23 h ago" for 23 hours ago', () {
      final date = DateTime.now().subtract(const Duration(hours: 23));
      expect(DateFormatter.relative(date), '23 h ago');
    });

    test('returns "Yesterday" for 25 hours ago', () {
      final date = DateTime.now().subtract(const Duration(hours: 25));
      expect(DateFormatter.relative(date), 'Yesterday');
    });

    test('returns "Yesterday" for 47 hours ago', () {
      final date = DateTime.now().subtract(const Duration(hours: 47));
      expect(DateFormatter.relative(date), 'Yesterday');
    });

    test('returns "2 days ago" for 2 days ago', () {
      final date = DateTime.now().subtract(const Duration(hours: 49));
      expect(DateFormatter.relative(date), '2 days ago');
    });

    test('returns "6 days ago" for 6 days ago', () {
      final date = DateTime.now().subtract(const Duration(days: 6));
      expect(DateFormatter.relative(date), '6 days ago');
    });

    test('returns formatted date for 7 days ago', () {
      final date = DateTime.now().subtract(const Duration(days: 7));
      final expected = '${date.month}/${date.day}/${date.year}';
      expect(DateFormatter.relative(date), expected);
    });

    test('returns formatted date for 30 days ago', () {
      final date = DateTime.now().subtract(const Duration(days: 30));
      final expected = '${date.month}/${date.day}/${date.year}';
      expect(DateFormatter.relative(date), expected);
    });

    test('formatted date includes month, day, and year', () {
      final date = DateTime(2023, 6, 15);
      final result = DateFormatter.relative(date);
      expect(result, '6/15/2023');
    });
  });
}
