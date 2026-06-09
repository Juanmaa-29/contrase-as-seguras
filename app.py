from flask import Flask, render_template, request, jsonify
import random
import string

app = Flask(__name__)

def generate_password_from_word(word):
    leet = {
        'a': '@', 'e': '3', 'i': '!', 'o': '0',
        's': '$', 'l': '1', 't': '7', 'u': 'u'
    }

    transformed = []
    for i, char in enumerate(word.lower()):
        if char in leet and random.random() > 0.45:
            transformed.append(leet[char])
        elif random.random() > 0.5:
            transformed.append(char.upper())
        else:
            transformed.append(char)

    symbols = '!@#$%^&*'
    digits  = string.digits

    # Garantizar variedad mínima
    extras = [
        random.choice(string.ascii_uppercase),
        random.choice(string.ascii_lowercase),
        random.choice(digits),
        random.choice(symbols),
        random.choice(digits),
        random.choice(symbols),
    ]
    random.shuffle(extras)

    # Insertar extras en posiciones aleatorias dentro de la palabra
    base = transformed[:]
    for ch in extras:
        pos = random.randint(0, len(base))
        base.insert(pos, ch)

    password = ''.join(base)

    # Asegurar longitud mínima de 12
    pool = string.ascii_letters + digits + symbols
    while len(password) < 12:
        password += random.choice(pool)

    return password


@app.route('/')
def index():
    return render_template('index.html')


@app.route('/generate', methods=['POST'])
def generate():
    data = request.get_json()
    word = data.get('word', '').strip()

    if not word:
        return jsonify({'error': 'Por favor ingresa una palabra clave.'}), 400
    if len(word) < 3:
        return jsonify({'error': 'La palabra debe tener al menos 3 caracteres.'}), 400

    passwords = [generate_password_from_word(word) for _ in range(3)]
    return jsonify({'passwords': passwords})


if __name__ == '__main__':
    app.run(debug=True)