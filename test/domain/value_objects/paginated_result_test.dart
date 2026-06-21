import 'package:flutter_test/flutter_test.dart';
import 'package:accenture_mobile_challenge/domain/value_objects/paginated_result.dart';

void main() {
  group('PaginatedResult', () {
    group('totalPages', () {
      test('returns 1 when totalItems is 0', () {
        final result = PaginatedResult<int>(
          items: [],
          page: 0,
          pageSize: 20,
          totalItems: 0,
        );
        expect(result.totalPages, 1);
      });

      test('returns 1 when all items fit in one page', () {
        final result = PaginatedResult<int>(
          items: List.generate(20, (i) => i),
          page: 0,
          pageSize: 20,
          totalItems: 20,
        );
        expect(result.totalPages, 1);
      });

      test('calculates pages correctly for partial last page', () {
        final result = PaginatedResult<int>(
          items: List.generate(1, (i) => i),
          page: 1,
          pageSize: 20,
          totalItems: 21,
        );
        expect(result.totalPages, 2);
      });

      test('calculates exact multiple pages', () {
        final result = PaginatedResult<int>(
          items: [],
          page: 0,
          pageSize: 10,
          totalItems: 40,
        );
        expect(result.totalPages, 4);
      });
    });

    group('hasNextPage', () {
      test('returns false on single page (page 0 of 1)', () {
        final result = PaginatedResult<int>(
          items: List.generate(5, (i) => i),
          page: 0,
          pageSize: 20,
          totalItems: 5,
        );
        expect(result.hasNextPage, isFalse);
      });

      test('returns true on first of two pages', () {
        final result = PaginatedResult<int>(
          items: List.generate(20, (i) => i),
          page: 0,
          pageSize: 20,
          totalItems: 21,
        );
        expect(result.hasNextPage, isTrue);
      });

      test('returns false on last page', () {
        final result = PaginatedResult<int>(
          items: List.generate(1, (i) => i),
          page: 1,
          pageSize: 20,
          totalItems: 21,
        );
        expect(result.hasNextPage, isFalse);
      });
    });

    group('hasPreviousPage', () {
      test('returns false on first page', () {
        final result = PaginatedResult<int>(
          items: [],
          page: 0,
          pageSize: 20,
          totalItems: 40,
        );
        expect(result.hasPreviousPage, isFalse);
      });

      test('returns true on any page after the first', () {
        final result = PaginatedResult<int>(
          items: [],
          page: 1,
          pageSize: 20,
          totalItems: 40,
        );
        expect(result.hasPreviousPage, isTrue);
      });

      test('returns true on last page when there are multiple pages', () {
        final result = PaginatedResult<int>(
          items: [],
          page: 3,
          pageSize: 10,
          totalItems: 40,
        );
        expect(result.hasPreviousPage, isTrue);
      });
    });

    group('isEmpty', () {
      test('returns true when items list is empty', () {
        final result = PaginatedResult<int>(
          items: [],
          page: 0,
          pageSize: 20,
          totalItems: 0,
        );
        expect(result.isEmpty, isTrue);
      });

      test('returns false when items list has entries', () {
        final result = PaginatedResult<int>(
          items: [1, 2, 3],
          page: 0,
          pageSize: 20,
          totalItems: 3,
        );
        expect(result.isEmpty, isFalse);
      });
    });
  });
}
