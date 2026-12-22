class FloorMaterial {
  const FloorMaterial(this.name, this.specificWeightGramsPerCubicCentimeter);

  final String name;
  final double specificWeightGramsPerCubicCentimeter;
}

const floorMaterials = <FloorMaterial>[
  FloorMaterial('Boliscreed 400', 1.2),
  FloorMaterial('Boliscreed ULW', 0.7),
  FloorMaterial('Bolideck 1500', 1.2),
];
