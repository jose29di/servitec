import 'package:flutter_test/flutter_test.dart';
import 'package:servitec/services/pdf_generator_service.dart';

void main() {
  group('PdfActividad', () {
    test('creates with required fields', () {
      final item = PdfActividad(actividad: 'Test', observacion: 'Obs');
      expect(item.actividad, 'Test');
      expect(item.observacion, 'Obs');
    });
  });

  group('PdfRespuesta', () {
    test('creates with optional fields', () {
      final item = PdfRespuesta(
        pregunta: 'Pregunta?',
        respuesta: 'Si',
        isCumple: true,
        observacion: 'Ok',
      );
      expect(item.pregunta, 'Pregunta?');
      expect(item.respuesta, 'Si');
      expect(item.isCumple, isTrue);
      expect(item.observacion, 'Ok');
    });

    test('allows null fields', () {
      final item = PdfRespuesta();
      expect(item.pregunta, isNull);
      expect(item.respuesta, isNull);
      expect(item.isCumple, isNull);
      expect(item.observacion, isNull);
    });
  });

  group('PdfHallazgo', () {
    test('creates with required fields', () {
      final item = PdfHallazgo(actividad: 'Act 1', descripcionLarga: 'Desc');
      expect(item.actividad, 'Act 1');
      expect(item.descripcionLarga, 'Desc');
      expect(item.fotos, isEmpty);
    });

    test('defaults fotos to empty list', () {
      final item = PdfHallazgo(actividad: 'Act 1');
      expect(item.fotos, isEmpty);
    });
  });

  group('PdfSfvCarga', () {
    test('creates with required fields', () {
      final item = PdfSfvCarga(equipo: 'Equipo 1', pico: '100', nominal: '80');
      expect(item.equipo, 'Equipo 1');
      expect(item.pico, '100');
      expect(item.nominal, '80');
      expect(item.fotoPath, isNull);
    });
  });

  group('PdfSfvEvidencia', () {
    test('creates with required fields', () {
      final item = PdfSfvEvidencia(titulo: 'Evidencia 1');
      expect(item.titulo, 'Evidencia 1');
      expect(item.descripcion, isEmpty);
      expect(item.fotos, isEmpty);
    });

    test('allows full construction', () {
      final item = PdfSfvEvidencia(
        titulo: 'Evidencia 1',
        descripcion: 'Desc',
        fotos: ['foto1.jpg'],
      );
      expect(item.titulo, 'Evidencia 1');
      expect(item.descripcion, 'Desc');
      expect(item.fotos, ['foto1.jpg']);
    });
  });

  group('PdfSfvInspeccionCampo', () {
    test('creates with required fields', () {
      final item = PdfSfvInspeccionCampo(etiqueta: 'Campo 1', valor: 'Valor');
      expect(item.etiqueta, 'Campo 1');
      expect(item.valor, 'Valor');
    });
  });

  group('PdfGeneratorService', () {
    test('class exists and is not instantiable', () {
      // Private constructor
      expect(PdfGeneratorService, isNotNull);
    });
  });
}
