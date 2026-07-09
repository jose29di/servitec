import 'package:flutter_test/flutter_test.dart';
import 'package:servitec/services/sync_service.dart';

void main() {
  group('SyncResult', () {
    test('default values are zero', () {
      final result = SyncResult();
      expect(result.success, isFalse);
      expect(result.upstreamProcessed, 0);
      expect(result.upstreamErrors, 0);
      expect(result.downloadedClientes, 0);
      expect(result.downloadedActividades, 0);
      expect(result.downloadedPreguntas, 0);
      expect(result.downloadedEmpresa, 0);
      expect(result.downloadedInformesEquipo, 0);
      expect(result.downstreamErrors, 0);
    });

    test('addError stores up to 10 messages', () {
      final result = SyncResult();
      for (int i = 0; i < 15; i++) {
        result.addError('Error #$i');
      }
      expect(result.upstreamErrorDetails.length, 10);
      expect(result.upstreamErrorDetails[0], 'Error #0');
      expect(result.upstreamErrorDetails[9], 'Error #9');
    });

    test('totalDownloaded sums all categories', () {
      final result = SyncResult();
      result.downloadedClientes = 5;
      result.downloadedActividades = 3;
      result.downloadedPreguntas = 10;
      result.downloadedEmpresa = 1;
      result.downloadedInformesEquipo = 2;

      expect(result.totalDownloaded, 21);
    });

    test('totalErrors sums upstream and downstream', () {
      final result = SyncResult();
      result.upstreamErrors = 3;
      result.downstreamErrors = 2;

      expect(result.totalErrors, 5);
    });

    test('toString includes key fields', () {
      final result = SyncResult();
      result.success = true;
      result.upstreamProcessed = 10;
      result.downloadedClientes = 5;

      final str = result.toString();
      expect(str, contains('success: true'));
      expect(str, contains('upstream: 10'));
      expect(str, contains('downloaded: 5'));
    });
  });
}
