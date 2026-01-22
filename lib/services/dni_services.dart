class DniServices {
  String dni ;

  DniServices(this.dni);

  void dniLenght() => dni.length;

  String getDni() => dni;

  void setDni(String val) {
    dni = val;
  }

  String isThirdCharacterLessThanSix() {
    int thirdChar = int.parse(dni[2]);
    if (thirdChar >= 0 && thirdChar < 6) {
      return 'valid third character';
    } else {
      return 'Invalid third character';
    }
  }
  String? validateCheckDigit() {
  int digitoVerificador = int.parse(dni[9]);
  int decenaSuperior = ((suma + 9) ~/ 10) * 10;
  int resultado = decenaSuperior - suma;

  if (resultado == 10) resultado = 0;

  if (resultado != digitoVerificador) {
    return 'Cédula inválida';
  }
  }

    
  String  validateProvinceCode(){
    int provinceCode = int.parse(dni.substring(0,2));
    if (provinceCode >=1 && provinceCode <=25){
      switch (provinceCode){
        case 1:
          return 'Azuay';
        case 2:
          return 'Bolivar';
        case 3:
          return 'Cañar';
        case 4:
          return 'Carchi';
        case 5:
          return 'Chimborazo';
        case 6:
          return 'Cotopaxi';
        case 7:
          return 'El Oro';
        case 8:
          return 'Esmeraldas';
        case 9:
          return 'Guayas';
        case 10:
          return 'Imbabura';
        case 11:
          return 'Loja';
        case 12:
          return 'Los Ríos';
        case 13:
          return 'Manabí';
        case 14:
          return 'Morona Santiago';
        case 15:
          return 'Napo';
        case 16:
          return 'Orellana';
        case 17:
          return 'Pastaza';
        case 18:
          return 'Pichincha';
        case 19:
          return 'Santa Elena';
        case 20:
          return 'Santo Domingo de los Tsáchilas';
        case 21:
          return 'Sucumbíos';
        case 22:
          return 'Tungurahua';
        case 23:
          return 'Zamora Chinchipe';
        case 24:
          return 'Galápagos';
        case 25:
          return 'Región Insular';
        default:
          return 'Código de provincia inválido';
      }
    }
  }

  
}