class PreguntaEntity {
  final int? id;
  final String? idGlobal;
  final String categoria;
  final String? subcategoria;
  final String descripcionPregunta;
  final String tipoRespuesta;
  final String? opcionesSeleccion;
  final String? unidadMedida;
  final double? valorMinimo;
  final double? valorMaximo;
  final String? normaReferencia;
  final bool esObligatoria;
  final int ordenDisplay;
  final String aplicableTiposInforme;
  final bool isGlobal;
  final bool isDeleted;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  PreguntaEntity({
    this.id,
    this.idGlobal,
    required this.categoria,
    this.subcategoria,
    required this.descripcionPregunta,
    required this.tipoRespuesta,
    this.opcionesSeleccion,
    this.unidadMedida,
    this.valorMinimo,
    this.valorMaximo,
    this.normaReferencia,
    this.esObligatoria = true,
    this.ordenDisplay = 0,
    this.aplicableTiposInforme = '[]',
    this.isGlobal = false,
    this.isDeleted = false,
    this.createdAt,
    this.updatedAt,
  });

  bool appliesTo(String tipoInforme) =>
      aplicableTiposInforme.contains(tipoInforme);
}