Característica: Generador de contraseñas seguras
  Como usuario del sistema
  Quiero ingresar una palabra clave
  Para obtener contraseñas seguras y difíciles de adivinar

  Escenario: Generar contraseñas a partir de una palabra válida
    Dado que el usuario ingresa la palabra clave "automovil"
    Cuando presiona el botón "Generar"
    Entonces el sistema debe generar 3 contraseñas
    Y cada contraseña debe ser diferente a la palabra clave original
    Y cada contraseña debe tener al menos 12 caracteres
    Y cada contraseña debe contener letras
    Y cada contraseña debe contener números
    Y cada contraseña debe contener símbolos especiales

  Escenario: Validar que el campo no esté vacío
    Dado que el usuario deja vacío el campo de palabra clave
    Cuando presiona el botón "Generar"
    Entonces el sistema debe mostrar el mensaje "Por favor ingresa una palabra clave."
    Y no debe generar contraseñas

  Escenario: Validar longitud mínima de la palabra clave
    Dado que el usuario ingresa la palabra clave "ab"
    Cuando presiona el botón "Generar"
    Entonces el sistema debe mostrar el mensaje "La palabra debe tener al menos 3 caracteres."
    Y no debe generar contraseñas

  Escenario: Generar contraseña diferente a la palabra original
    Dado que el usuario ingresa la palabra clave "manzana"
    Cuando presiona el botón "Generar"
    Entonces las contraseñas generadas no deben ser iguales a "manzana"
    Y deben incluir caracteres adicionales de seguridad

  Escenario: Generar contraseñas con variedad de caracteres
    Dado que el usuario ingresa una palabra clave válida
    Cuando el sistema genera las contraseñas
    Entonces las contraseñas deben combinar mayúsculas, minúsculas, números y símbolos