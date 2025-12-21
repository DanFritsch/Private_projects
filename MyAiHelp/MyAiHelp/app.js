const express = require('express');
const mysql = require('mysql');
const path = require('path');
const app = express();

// Konfiguracja po³¹czenia z baz¹
const db = mysql.createConnection({
    host: 'localhost',
    user: 'root',
    password: '',
    database: 'my_ai_help'
});

db.connect((err) => {
    if (err) {
        console.error('Blad polaczenia z baza: ' + err.stack);
        return;
    }
    console.log('Polaczono z baza danych MySQL!');
});

app.use(express.urlencoded({ extended: true }));
app.use(express.json());
app.use(express.static(path.join(__dirname, '/')));

// --- LOGOWANIE ---
app.post('/login', (req, res) => {
    const { login, password } = req.body;

    if (!login || !password) {
        return res.json({ success: false, message: 'Wpisz login i haslo' });
    }

    const sql = 'SELECT id FROM users WHERE username = ? AND password = ?';
    db.query(sql, [login, password], (err, results) => {
        if (err) {
            console.error(err);
            return res.json({ success: false, message: 'Blad serwera' });
        }

        if (results.length > 0) {
            return res.json({ success: true });
        }

        return res.json({ success: false, message: 'Bledny login lub haslo' });
    });
});


// --- REJESTRACJA
app.post('/register', (req, res) => {
    const { newlogin, newEmail, newPassword1, newPassword2 } = req.body;

    if (!newlogin || !newEmail || !newPassword1 || !newPassword2) {
        return res.json({ success: false, message: 'Wypelnij wszystkie pola' });
    }

    if (newPassword1 !== newPassword2) {
        return res.json({ success: false, message: 'Hasla nie sa takie same' });
    }

    const checkSql = 'SELECT id FROM users WHERE username = ? OR email = ?';
    db.query(checkSql, [newlogin, newEmail], (err, results) => {
        if (err) {
            console.error(err);
            return res.json({ success: false, message: 'B³ad serwera' });
        }

        if (results.length > 0) {
            return res.json({ success: false, message: 'Login lub email ju¿ istnieje' });
        }

        const insertSql = `
            INSERT INTO users (username, email, password, role_id)
            VALUES (?, ?, ?, ?)
        `;

        db.query(insertSql, [newlogin, newEmail, newPassword1, 1], (err) => {
            if (err) {
                console.error(err);
                return res.json({ success: false, message: 'B³ad zapisu do bazy' });
            }

            res.json({ success: true });
        });
    });
});


// --- API WYSZUKIWARKI  ---
app.get('/api/narzedzia', (req, res) => {
    const sql = `
        SELECT 
            m.id, 
            m.model_name,
            -- Zbieramy wszystkie typy wejœcia po przecinku (np. "Text, Image")
            GROUP_CONCAT(DISTINCT mi.type SEPARATOR ', ') AS input_types,
            -- Zbieramy wszystkie typy wyjœcia po przecinku
            GROUP_CONCAT(DISTINCT mo.type SEPARATOR ', ') AS output_types,
            -- Pobieramy cenê (zak³adamy pierwsz¹ znalezion¹, jeœli jest ich wiêcej)
            MAX(mp.price) AS price
        FROM models m
        -- £¹czymy z typami wejœcia
        LEFT JOIN model_input_modalities mim ON m.id = mim.model_id
        LEFT JOIN modalities mi ON mim.modality_id = mi.id
        -- £¹czymy z typami wyjœcia
        LEFT JOIN model_output_modalities mom ON m.id = mom.model_id
        LEFT JOIN modalities mo ON mom.modality_id = mo.id
        -- £¹czymy z cenami
        LEFT JOIN model_pricings mp ON m.id = mp.model_id
        GROUP BY m.id, m.model_name
    `;

    db.query(sql, (err, results) => {
        if (err) {
            console.error("Blad SQL:", err);
            res.status(500).send('Blad bazy danych');
        } else {
            res.json(results);
        }
    });
});

const PORT = 3000;
app.listen(PORT, () => {
    console.log(`Serwer dziala na porcie ${PORT}`);
});