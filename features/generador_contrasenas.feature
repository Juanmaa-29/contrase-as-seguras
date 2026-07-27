Característica: Generador y validador de contraseñas seguras
  Como usuario del sistema
  Quiero generar contraseñas seguras y probar contraseñas personales
  Para mejorar la seguridad de mis accesos

  Escenario: Generar contraseñas a partir de una palabra válida
    Dado que el usuario ingresa la palabra clave "mexico"
    Y solicita una longitud de contraseña de 12 caracteres
    Cuando presiona el botón "Generar"
    Entonces el sistema debe generar 3 contraseñas
    Y cada contraseña debe tener 12 caracteres
    Y cada contraseña debe ser diferente a la palabra clave original
    Y cada contraseña debe contener mayúsculas
    Y cada contraseña debe contener minúsculas
    Y cada contraseña debe contener números
    Y cada contraseña debe contener símbolos especiales

  Escenario: Generar contraseñas con tres palabras válidas
    Dado que el usuario ingresa la palabra clave "sol luna mar"
    Y solicita una longitud de contraseña de 14 caracteres
    Cuando presiona el botón "Generar"
    Entonces el sistema debe generar 3 contraseñas
    Y cada contraseña debe tener 14 caracteres
    Y cada contraseña debe contener mayúsculas
    Y cada contraseña debe contener minúsculas
    Y cada contraseña debe contener números
    Y cada contraseña debe contener símbolos especiales

  Escenario: Mostrar contador de palabras y caracteres en el generador
    Dado que el usuario está en la sección de generar contraseñas
    Cuando escribe la palabra clave "sol luna mar"
    Entonces el sistema debe mostrar el contador de palabras "3/3"
    Y debe mostrar el contador de caracteres "12/14"

  Escenario: Marcar contador cuando se supera el límite de palabras
    Dado que el usuario está en la sección de generar contraseñas
    Cuando escribe la palabra clave "buenos dias mexico seguro"
    Entonces el contador de palabras debe indicar que se superó el límite permitido

  Escenario: Marcar contador cuando se supera el límite de caracteres
    Dado que el usuario está en la sección de generar contraseñas
    Cuando escribe la palabra clave "buenosdiasmexico"
    Entonces el contador de caracteres debe indicar que se superó el límite permitido

  Escenario: Validar que la palabra clave no tenga más de tres palabras
    Dado que el usuario ingresa la palabra clave "buenos dias mexico seguro"
    Y solicita una longitud de contraseña de 12 caracteres
    Cuando presiona el botón "Generar"
    Entonces el sistema debe mostrar el mensaje "La palabra clave no puede tener más de 3 palabras."
    Y no debe generar contraseñas

  Escenario: Validar que la palabra clave no supere 14 caracteres
    Dado que el usuario ingresa la palabra clave "buenosdiasmexico"
    Y solicita una longitud de contraseña de 12 caracteres
    Cuando presiona el botón "Generar"
    Entonces el sistema debe mostrar el mensaje "La palabra clave no puede superar los 14 caracteres."
    Y no debe generar contraseñas

  Escenario: Validar que el campo de palabra clave no esté vacío
    Dado que el usuario deja vacío el campo de palabra clave
    Y solicita una longitud de contraseña de 12 caracteres
    Cuando presiona el botón "Generar"
    Entonces el sistema debe mostrar el mensaje "Por favor ingresa una palabra clave."
    Y no debe generar contraseñas

  Escenario: Validar longitud mínima de la contraseña generada
    Dado que el usuario ingresa la palabra clave "mexico"
    Y solicita una longitud de contraseña de 8 caracteres
    Cuando presiona el botón "Generar"
    Entonces el sistema debe mostrar el mensaje "La contraseña debe tener al menos 12 caracteres."
    Y no debe generar contraseñas

  Escenario: Generar contraseña diferente a la palabra original
    Dado que el usuario ingresa la palabra clave "manzana"
    Y solicita una longitud de contraseña de 12 caracteres
    Cuando presiona el botón "Generar"
    Entonces las contraseñas generadas no deben ser iguales a "manzana"
    Y deben incluir caracteres adicionales de seguridad

  Escenario: Probar una contraseña débil
    Dado que el usuario ingresa la contraseña "abc"
    Cuando el sistema evalúa la contraseña en tiempo real
    Entonces debe indicar que la contraseña es "Débil"
    Y debe mostrar que no cumple con la longitud mínima
    Y debe mostrar que no contiene mayúsculas
    Y debe mostrar que no contiene números
    Y debe mostrar que no contiene símbolos especiales

  Escenario: Probar una contraseña media
    Dado que el usuario ingresa la contraseña "Mexico123"
    Cuando el sistema evalúa la contraseña en tiempo real
    Entonces debe indicar que la contraseña es "Media"
    Y debe mostrar qué condiciones cumple y cuáles no cumple

  Escenario: Probar una contraseña fuerte
    Dado que el usuario ingresa la contraseña "Mexico2024$%"
    Cuando el sistema evalúa la contraseña en tiempo real
    Entonces debe indicar que la contraseña es "Fuerte"
    Y debe mostrar que cumple con minúsculas, mayúsculas, números, símbolos especiales y mínimo 12 caracteres

  Escenario: Mostrar la contraseña personal con el botón de ojito
    Dado que el usuario ingresa una contraseña en el campo "Contraseña a probar"
    Cuando presiona el botón con ícono de ojito
    Entonces el sistema debe mostrar los caracteres de la contraseña ingresada

  Escenario: Ocultar la contraseña personal con el botón de ojito
    Dado que el usuario tiene visible la contraseña del campo "Contraseña a probar"
    Cuando presiona nuevamente el botón con ícono de ojito
    Entonces el sistema debe ocultar los caracteres de la contraseña ingresada
