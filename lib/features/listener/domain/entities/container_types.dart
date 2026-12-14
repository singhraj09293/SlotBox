enum ContainerSize {
  ft20("20ft"),
  ft40('40ft');

  final String label;
  const ContainerSize(this.label);
}

enum ContainerTypes {
  general("General"),
  reefer("Reefer (cold)"),
  openTop('Open Top'),
  flatRack('Flat Rack');

  final String label;
  const ContainerTypes(this.label);
}
