from flask import Flask, render_template, request, jsonify
import secrets
import string
import unicodedata

app = Flask(__name__)

MIN_PASSWORD_LENGTH = 12
MAX_KEYWORD_WORDS = 3
MAX_KEYWORD_CHARS = 14
PASSWORDS_TO_GENERATE = 3

SYMBOLS = "!@#$%&*?-_"
SECURE_RANDOM = secrets.SystemRandom()


def normalize_keyword(text):
    """Limpia espacios repetidos y deja la frase lista para validar."""
    return " ".join(text.strip().split())


def remove_accents(text):
    """Convierte letras con acento a una forma compatible con contraseñas ASCII."""
    normalized = unicodedata.normalize("NFKD", text)
    return "".join(char for char in normalized if not unicodedata.combining(char))


def validate_generation_data(keyword, length):
    if not keyword:
        return "Por favor ingresa una palabra clave."

    words = keyword.split()
    if len(words) > MAX_KEYWORD_WORDS:
        return "La palabra clave no puede tener más de 3 palabras."

    if len(keyword) > MAX_KEYWORD_CHARS:
        return "La palabra clave no puede superar los 14 caracteres."

    try:
        length = int(length)
    except (TypeError, ValueError):
        return "Ingresa una longitud válida para la contraseña."

    if length < MIN_PASSWORD_LENGTH:
        return "La contraseña debe tener al menos 12 caracteres."

    return None


def transform_keyword(keyword):
    leet = {
        "a": "@", "e": "3", "i": "!", "o": "0",
        "s": "$", "l": "1", "t": "7", "u": "µ"
    }

    clean_keyword = remove_accents(keyword).replace(" ", "").lower()
    transformed = []

    for char in clean_keyword:
        if char.isalpha():
            options = [char, char.upper()]
            if char in leet:
                options.append(leet[char])
            transformed.append(secrets.choice(options))
        elif char.isdigit():
            transformed.append(char)

    return transformed


def generate_password_from_keyword(keyword, length):
    """Genera una contraseña segura de longitud exacta usando parte de la palabra clave."""
    required_chars = [
        secrets.choice(string.ascii_uppercase),
        secrets.choice(string.ascii_lowercase),
        secrets.choice(string.digits),
        secrets.choice(SYMBOLS),
    ]

    keyword_chars = transform_keyword(keyword)
    SECURE_RANDOM.shuffle(keyword_chars)

    available_for_keyword = max(0, length - len(required_chars))
    password_chars = required_chars + keyword_chars[:available_for_keyword]

    pool = string.ascii_letters + string.digits + SYMBOLS
    while len(password_chars) < length:
        password_chars.append(secrets.choice(pool))

    SECURE_RANDOM.shuffle(password_chars)
    password = "".join(password_chars)

    # Por seguridad, aunque por las reglas anteriores casi no podría pasar.
    original = remove_accents(keyword).replace(" ", "").lower()
    if password.lower() == original:
        return generate_password_from_keyword(keyword, length)

    return password


@app.route("/")
def index():
    return render_template("index.html")


@app.route("/generate", methods=["POST"])
def generate():
    data = request.get_json(silent=True) or {}
    keyword = normalize_keyword(data.get("word", ""))
    length = data.get("length", MIN_PASSWORD_LENGTH)

    error = validate_generation_data(keyword, length)
    if error:
        return jsonify({"error": error}), 400

    length = int(length)
    passwords = set()

    while len(passwords) < PASSWORDS_TO_GENERATE:
        passwords.add(generate_password_from_keyword(keyword, length))

    return jsonify({"passwords": list(passwords)})


if __name__ == "__main__":
    app.run(debug=True)
