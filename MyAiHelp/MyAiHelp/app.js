const express = require('express');
const mysql = require('mysql');
const path = require('path');
const session = require('express-session');
const crypto = require('crypto');
const app = express();

// Konfiguracja po³¹czenia z baz¹
const db = mysql.createConnection({
    host: 'localhost',
    user: 'root',
    password: '',
    database: 'my_ai_help',
    charset: 'utf8mb4'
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

// Konfiguracja Middleware Sesji
app.use(session({
    secret: 'klucz_szyfrujacy_12345',
    resave: false,
    saveUninitialized: false,
    cookie: {
        secure: false,
        maxAge: 1000 * 60 * 60 * 24 // Sesja wa¿na przez 24h
    }
}));

app.use(express.static(path.join(__dirname, '/')));

// --- SPRAWDZANIE STATUSU U¯YTKOWNIKA
const checkUserStatus = (req, res, next) => {
    if (!req.session.user) return next();

    const userId = req.session.user.id;

    db.query('SELECT * FROM user_reports WHERE target_id = ? AND status_id = 1', [userId], (err, results) => {
        if (err) return res.status(500).send("B³¹d serwera");

        if (results.length > 0) {
            return res.status(403).json({
                error: 'Twoje konto zosta³o zablokowane. Skontaktuj siê z administratorem.'
            });
        }
        next(); // Wszystko OK, pozwól na dostêp
    });
};

// --- LOGOWANIE ---
app.post('/login', (req, res) => {
    const { login, password } = req.body;

    if (!login || !password) {
        return res.json({ success: false, message: 'Wpisz login i haslo' });
    }

    // Haszowanie has³a
    const hash = crypto.createHash('sha256');
    hash.update(password);
    const passwordHashed = hash.digest('hex');

    // Pobieramy dane u¿ytkownika oraz nazwê roli
    const sql = `
        SELECT u.id, u.username, u.email, r.name AS role_name 
        FROM users u 
        JOIN user_roles r ON u.role_id = r.id 
        WHERE u.username = ? AND u.password = ?`;

    db.query(sql, [login, passwordHashed], (err, results) => {
        if (err) {
            console.error(err);
            return res.json({ success: false, message: 'Blad serwera' });
        }

        if (results.length > 0) {
            // Zapisanie u¿ytkownika w sesji
            req.session.user = {
                id: results[0].id,
                username: results[0].username,
                email: results[0].email,
                role: results[0].role_name
            };

            req.session.save(() => {
                return res.json({ success: true });
            });
        } else {
            return res.json({ success: false, message: 'Bledny login lub haslo' });
        }
    });
});

// --- REJESTRACJA ---
app.post('/register', (req, res) => {
    const { newlogin, newEmail, newPassword1, newPassword2 } = req.body;
    if (!newlogin || !newEmail || !newPassword1 || !newPassword2) {
        return res.json({ success: false, message: 'Wypelnij wszystkie pola' });
    }

    if (newPassword1 !== newPassword2) {
        return res.json({ success: false, message: 'Hasla nie sa takie same' });
    }

    const hash = crypto.createHash('sha256');
    hash.update(newPassword1);
    const passwordHashed = hash.digest('hex');

    const checkSql = 'SELECT id FROM users WHERE username = ? OR email = ?';
    db.query(checkSql, [newlogin, newEmail], (err, results) => {
        if (err) {
            console.error(err);
            return res.json({ success: false, message: 'B³ad serwera' });
        }
        if (results.length > 0) {
            return res.json({ success: false, message: 'Login lub email ju¿ istnieje' });
        }
        const insertSql = `INSERT INTO users (username, email, password, role_id) VALUES (?, ?, ?, ?)`;
        db.query(insertSql, [newlogin, newEmail, passwordHashed, 1], (err) => {
            if (err) {
                console.error(err);
                return res.json({ success: false, message: 'B³ad zapisu do bazy' });
            }
            res.json({ success: true });
        });
    });
});

// SPRAWDZENIE STANU SESJI
app.get('/api/user', (req, res) => {
    if (!req.session.user) {
        return res.json({ loggedIn: false });
    }

    const userId = req.session.user.id;

    db.query('SELECT 1 FROM user_reports WHERE target_id = ? AND status_id = 1 LIMIT 1', [userId], (err, results) => {
        if (err) return res.status(500).json({ loggedIn: false });

        res.json({
            loggedIn: true,
            username: req.session.user.username,
            email: req.session.user.email,
            role: req.session.user.role,
            isBlocked: results.length > 0
        });
    });
});

// ZMIANA DANYCH KONTA
app.post('/api/user/update', (req, res) => {
    if (!req.session.user) return res.status(401).json({ error: 'Nie zalogowany' });

    const { newEmail, newPassword } = req.body;
    const userId = req.session.user.id;

    if (newPassword) {
        const hash = crypto.createHash('sha256').update(newPassword).digest('hex');
        db.query('UPDATE users SET password = ? WHERE id = ?', [hash, userId], (err) => {
            if (err) return res.json({ success: false, message: 'B³¹d zmiany has³a' });
            res.json({ success: true, message: 'Has³o zosta³o zmienione.' });
        });
    } else if (newEmail) {
        db.query('UPDATE users SET email = ? WHERE id = ?', [newEmail, userId], (err) => {
            if (err) return res.json({ success: false, message: 'B³¹d zmiany emaila' });
            req.session.user.email = newEmail;
            res.json({ success: true, message: 'Adres email zosta³ zmieniony.' });
        });
    } else {
        res.json({ success: false, message: 'Brak danych do zmiany.' });
    }
});

// WYLOGOWANIE
app.post('/logout', (req, res) => {
    req.session.destroy((err) => {
        if (err) {
            return res.json({ success: false, message: "B³¹d wylogowania" });
        }
        res.clearCookie('connect.sid');
        res.json({ success: true });
    });
});

// --- API WYSZUKIWARKI ---
app.get('/api/narzedzia', (req, res) => {
    const query = req.query;

    const inputTypes = [];
    if (query.inputText)  inputTypes.push("Text");
    if (query.inputImage) inputTypes.push("Image");
    if (query.inputAudio) inputTypes.push("Audio");
    if (query.inputVideo) inputTypes.push("Video");
    if (query.inputFile)  inputTypes.push("File");

    const outputTypes = [];
    if (query.outputText)  outputTypes.push("Text");
    if (query.outputImage) outputTypes.push("Image");
    if (query.outputAudio) outputTypes.push("Audio");
    if (query.outputVideo) outputTypes.push("Video");
    if (query.outputFile)  outputTypes.push("File");

    const minPrice = query.minPrice;
    const maxPrice = query.maxPrice;
    const apiOption = query.apiOption;

    const conditions = [];
    const params = [];

    let sql = `
        SELECT m.id, m.model_name,
            GROUP_CONCAT(DISTINCT mi.type SEPARATOR ', ') AS input_types,
            GROUP_CONCAT(DISTINCT mo.type SEPARATOR ', ') AS output_types,
            MAX(mp.price) AS price
        FROM models m
        LEFT JOIN model_input_modalities mim ON m.id = mim.model_id
        LEFT JOIN modalities mi ON mim.modality_id = mi.id
        LEFT JOIN model_output_modalities mom ON m.id = mom.model_id
        LEFT JOIN modalities mo ON mom.modality_id = mo.id
        LEFT JOIN model_pricings mp ON m.id = mp.model_id
    `;

    if (inputTypes.length > 0) {
        conditions.push(`m.id IN (
            SELECT mim2.model_id 
            FROM model_input_modalities mim2 
            JOIN modalities mi2 ON mim2.modality_id = mi2.id 
            WHERE mi2.type IN (${inputTypes.map(() => "?").join(",")})
        )`);
        params.push(...inputTypes);
    }

    if (outputTypes.length > 0) {
        conditions.push(`m.id IN (
            SELECT mom2.model_id 
            FROM model_output_modalities mom2 
            JOIN modalities mo2 ON mom2.modality_id = mo2.id 
            WHERE mo2.type IN (${outputTypes.map(() => "?").join(",")})
        )`);
        params.push(...outputTypes);
    }

    if (minPrice) {
        conditions.push("mp.price >= ?");
        params.push(minPrice);
    }

    if (maxPrice) {
        conditions.push("mp.price <= ?");
        params.push(maxPrice);
    }

    // W bazie danych nasze modele AI nie posiadaj¹ ¿adnych informacji o API.
    // if (apiOption === 'apiWithAccessibility') {
    //     conditions.push("m.has_api = 1 AND m.has_accessibility = 1");
    // } else if (apiOption === 'hasApi') {
    //     conditions.push("m.has_api = 1");
    // }

    if (conditions.length > 0) {
        sql += " WHERE " + conditions.join(" AND ");
    }

    sql += ' GROUP BY m.id, m.model_name';

    db.query(sql, params, (err, results) => {
        if (err) { res.status(500).send('Blad bazy danych'); } else { res.json(results); }
    });
});

//INFORMACJE O JEDNYM WPISIE
app.get('/api/narzedzia/:id', (req, res) => {
    const sql = `
        SELECT m.id, m.model_name, m.description, m.url
        FROM models m
        WHERE m.id = ?
    `;

    db.query(sql, [req.params.id], (err, result) => {
        if (err) {
            return res.status(500).json({ error: 'B³¹d serwera' });
        }

        if (result.length === 0) {
            return res.status(404).json({ error: 'Model nie istnieje' });
        }

        res.json(result[0]);
    });
});

//POZYSKIWANIE DODATKOWYCH INFORMACJI
app.get('/api/extended', (req, res) => {
    if (!req.session.user) return res.status(401).json({ error: 'Nie zalogowany' });

    const sql = `SELECT adress, postcode, phone_number FROM user_extended_data WHERE id = ?`;
    db.query(sql, [req.session.user.id], (err, results) => {
        if (err) return res.status(500).json({ error: 'B³¹d bazy danych' });
        res.json(results[0] || {});
    });
});

// --- ZAWARTOŒÆ RANKINGU ---
app.get('/getRankingData', (req, res) => {
    const sql = `
        SELECT m.model_name AS name, AVG(r.rating) AS rating_avg, COUNT(r.rating) AS rating_count
        FROM models m
        JOIN ratings r ON r.post_id = m.id
        GROUP BY name, m.id
        ORDER BY AVG(r.rating) DESC, COUNT(r.rating) DESC LIMIT 10;
    `;
    db.query(sql, (err, results) => {
        if (err) { res.status(500).send('Blad bazy danych'); } else { res.json(results); }
    });
});

// DODAWANIE SERWISU
app.post('/api/models/add', (req, res) => {
    if (!req.session.user) return res.status(401).json({ error: 'Nie zalogowany' });

    const { model_name, url, description, company_name, account_number, phone, address, postcode } = req.body;
    const userId = req.session.user.id;
    const userRole = req.session.user.role;

    // Status 2 = Hidden (Do moderacji)
    const insertModelSql = `INSERT INTO models (user_id, model_name, url, description, status_id) VALUES (?, ?, ?, ?, 2)`;

    if (userRole === 'U¿ytkownik') {
        // Kandydat na Dostawcê
        if (!company_name || !account_number) {
            return res.json({ success: false, message: 'Jako nowy dostawca musisz uzupe³niæ dane firmowe.' });
        }

        // 1. Zapis modelu
        db.query(insertModelSql, [userId, model_name, url, description], (err) => {
            if (err) return res.json({ success: false, message: 'B³¹d zapisu modelu' });

            // 2. Zapis danych rozszerzonych
            const extSql = `
                INSERT INTO user_extended_data (id, adress, postcode, phone_number, company_name, account_number) 
                VALUES (?, ?, ?, ?, ?, ?) 
                ON DUPLICATE KEY UPDATE company_name=?, account_number=?, phone_number=?, adress=?, postcode=?
            `;
            db.query(extSql, [userId, address, postcode, phone, company_name, account_number, company_name, account_number, phone, address, postcode], () => {

                // 3. Automatyczny wniosek o awans
                // WA¯NE: Opis wniosku zawiera s³owo "Dostawca", co pozwoli moderatorowi rozpoznaæ typ awansu
                const promoSql = `INSERT INTO promotion_requests (creator_id, description, status_id) VALUES (?, 'Automatyczny wniosek: Awans na Dostawcê Zawartoœci', 1)`;
                db.query(promoSql, [userId], () => {
                    res.json({ success: true, message: 'Serwis zg³oszony! Wys³ano automatyczny wniosek o awans na Dostawcê.' });
                });
            });
        });

    } else {
        // Ju¿ Dostawca/Moderator
        db.query(insertModelSql, [userId, model_name, url, description], (err) => {
            if (err) return res.json({ success: false, message: 'B³¹d zapisu' });
            res.json({ success: true, message: 'Serwis zg³oszony do weryfikacji.' });
        });
    }
});

// WNIOSEK O MODERATORA
app.post('/api/promotion/moderator', (req, res) => {
    if (!req.session.user) return res.status(401).json({ error: 'Nie zalogowany' });

    const { description, address, postcode, phone } = req.body;
    const userId = req.session.user.id;

    const extSql = `INSERT INTO user_extended_data (id, adress, postcode, phone_number) VALUES (?, ?, ?, ?) ON DUPLICATE KEY UPDATE adress=?, postcode=?, phone_number=?`;

    db.query(extSql, [userId, address, postcode, phone, address, postcode, phone], (err) => {
        if (err) return res.json({ success: false, message: 'B³¹d zapisu danych' });

        const reqSql = `INSERT INTO promotion_requests (creator_id, description, status_id) VALUES (?, ?, 1)`;
        // Dodajemy [MODERATOR] do opisu, aby rozpoznaæ typ awansu
        db.query(reqSql, [userId, `[MODERATOR] ${description}`], () => {
            res.json({ success: true, message: 'Wniosek o Moderatora wys³any.' });
        });
    });
});

// PANEL DOSTAWCY
app.get('/api/provider/myServices', (req, res) => {
    if (!req.session.user) return res.status(401).send('Brak dostêpu');
    const sql = `SELECT id, model_name, status_id FROM models WHERE user_id = ?`;
    db.query(sql, [req.session.user.id], (err, results) => res.json(results));
});

// --- PANEL MODERATORA ---

// AWANS NA MODERATORA
app.get('/api/moderator/promotions', (req, res) => {
    const sql = `
        SELECT pr.id, pr.creator_id, pr.description, u.username 
        FROM promotion_requests pr 
        JOIN users u ON pr.creator_id = u.id 
        WHERE pr.status_id = 1
    `;
    db.query(sql, (err, results) => res.json(results));
});

// DECYDOWANIE O AWANSIE
app.post('/api/moderator/promotionDecision', (req, res) => {
    const { request_id, decision, target_user_id, description } = req.body;

    if (decision === 'approve') {

        // Rozpoznawanie roli na podstawie opisu wniosku
        let newRole = 1;
        const descLower = description.toLowerCase();

        if (descLower.includes('dostawcê') || descLower.includes('dostawca')) {
            newRole = 2; // Dostawca Zawartoœci
        } else if (descLower.includes('moderatorem') || descLower.includes('moderator')) {
            newRole = 3; // Moderator
        }

        if (newRole > 1) {
            // A. Zmieniamy status wniosku w promotion_requests
            db.query('UPDATE promotion_requests SET status_id = 2 WHERE id = ?', [request_id], (err) => {
                if (err) return res.json({ success: false, message: "B³¹d bazy (wniosek)" });

                // B. ZMIENIAMY ROLÊ U¯YTKOWNIKA W TABELI USERS
                db.query('UPDATE users SET role_id = ? WHERE id = ?', [newRole, target_user_id], (err) => {
                    if (err) return res.json({ success: false, message: "B³¹d bazy (rola)" });

                    res.json({ success: true, message: `Zatwierdzono awans! U¿ytkownik ma teraz rolê ID: ${newRole}` });
                });
            });
        } else {
            res.json({ success: false, message: 'Nie rozpoznano typu awansu z opisu. Rola nie zosta³a zmieniona.' });
        }

    } else {
        // Odrzucenie
        db.query('UPDATE promotion_requests SET status_id = 3 WHERE id = ?', [request_id], () => {
            res.json({ success: true, message: 'Wniosek odrzucony.' });
        });
    }
});

// POBIERANIE OCZEKUJ¥CYCH MODELI
app.get('/api/moderator/pending', (req, res) => {
    const sql = `SELECT m.id, m.model_name, m.description, u.username FROM models m JOIN users u ON m.user_id = u.id WHERE m.status_id = 2`;
    db.query(sql, (err, results) => res.json(results));
});

// DECYZJA O MODELU
app.post('/api/moderator/decision', (req, res) => {
    const { model_id, decision } = req.body;
    if (decision === 'approve') {
        db.query('UPDATE models SET status_id = 1 WHERE id = ?', [model_id], () => res.json({ success: true }));
    } else {
        db.query('DELETE FROM models WHERE id = ?', [model_id], () => res.json({ success: true }));
    }
});

// --- PANEL ADMINISTRATORA ---

// U¯YTKOWNICY
app.get('/api/admin/users', (req, res) => {
    const sql = `SELECT u.id, u.username, u.email, r.name as role FROM users u JOIN user_roles r ON u.role_id = r.id`;
    db.query(sql, (err, results) => res.json(results));
});

// ZMIANA ROLI
app.post('/api/admin/change-role', (req, res) => {
    if (!req.session.user) return res.status(401).json({ success: false });
    const { target_user_id, new_role_id } = req.body;

    if (target_user_id == req.session.user.id) {
        return res.json({ success: false, message: "Nie mo¿esz zmieniæ w³asnej roli!" });
    }

    db.query('UPDATE users SET role_id = ? WHERE id = ?', [new_role_id, target_user_id], (err) => {
        if (err) return res.json({ success: false, message: "B³¹d bazy danych" });
        res.json({ success: true, message: "Rola zmieniona pomyœlnie" });
    });
});

// --- STATUS PODANIA O ODBLOKOWANIE ---
app.get('/api/getMyAppealStatus', (req, res) => {
    if (!req.session.user) return res.status(401).json({ error: 'Nie zalogowany' });

    const sql = "SELECT * FROM user_appeals WHERE creator_id = ? LIMIT 1";
    db.query(sql, [req.session.user.id], (err, results) => {
        if (err) {
            console.error(err);
            return res.status(500).json({ error: 'B³¹d bazy danych' });
        }

        if (results.length > 0) {
            // Jeœli podanie istnieje, wysy³amy status
            res.json({
                alreadySent: true,
                statusId: results[0].status_id
            });
        } else {
            // Jeœli nie istnieje, wysy³amy tylko informacjê o braku
            res.json({
                alreadySent: false
            });
        }
    });
});

// --- WYSY£ANIE PODANIA O ODBLOKOWANIE ---
app.post('/api/sendAppeal', (req, res) => {
    if (!req.session.user) return res.status(401).json({ error: 'Nie zalogowany' });

    const description = req.body.description;
    const userId = req.session.user.id;

    const sql = `
        INSERT INTO user_appeals (id, creator_id, description, status_id, created_at, updated_at)
        VALUES (NULL, ?, ?, '1', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    `;

    db.query(sql, [userId, description], (err) => {
        if (err) return res.status(500).json({ success: false });
        res.json({ success: true });
    });
});

// --- ULUBIONE I OCENY ---

// ULUBIONE
app.get('/api/favorites', (req, res) => {
    if (!req.session.user) return res.json([]);
    const sql = `SELECT m.id, m.model_name, m.description FROM favourites f JOIN models m ON f.post_id = m.id WHERE f.user_id = ?`;
    db.query(sql, [req.session.user.id], (err, r) => res.json(r));
});

// ZAZNACZANIE I ODZNACZANIE ULUBIONYCH
app.post('/api/favorites/toggle', (req, res) => {
    if (!req.session.user) return res.json({ error: 'Zaloguj siê' });
    const { post_id } = req.body;

    db.query('SELECT * FROM favourites WHERE user_id = ? AND post_id = ?', [req.session.user.id, post_id], (err, r) => {
        if (r.length > 0) {
            db.query('DELETE FROM favourites WHERE user_id=? AND post_id=?', [req.session.user.id, post_id], () => res.json({ status: 'removed' }));
        } else {
            db.query('INSERT INTO favourites (user_id, post_id) VALUES (?,?)', [req.session.user.id, post_id], () => res.json({ status: 'added' }));
        }
    });
});

// WYSTAWIANIE OCENY
app.post('/rate', checkUserStatus, (req, res) => {
    if (!req.session.user) return res.status(401).json({ error: 'Nie zalogowany' });

    const user_id = req.session.user.id;
    const { post_id, rating } = req.body;

    if (!post_id || rating < 1 || rating > 5) {
        return res.status(400).json({ error: 'Niepoprawne dane' });
    }

    const updateSql = `
        UPDATE ratings
        SET rating = ?, created_at = NOW()
        WHERE user_id = ? AND post_id = ?
    `;

    const checkSql = `
        SELECT COUNT(*) AS recent_ratings
        FROM ratings
        WHERE user_id = ?
        AND created_at > NOW() - INTERVAL 5 MINUTE
    `;

    const checkSpam = () => {
        db.query(checkSql, [user_id], (err, results) => {
            if (!err && results[0].recent_ratings >= 3) {
                db.query(`
                    INSERT INTO user_reports (id, target_id, description, status_id, created_at, updated_at)
                    VALUES (NULL, ?, 'Automatyczna blokada konta - spam ocen.', '1', current_timestamp(), current_timestamp());
                `, [user_id]);
            }
        });
    }

    db.query(updateSql, [rating, user_id, post_id], (err, result) => {
        if (err) return res.status(500).json({ error: 'B³¹d bazy' });

        if (result.affectedRows === 0) {
            const insertSql = `
                INSERT INTO ratings (user_id, post_id, rating)
                VALUES (?, ?, ?)
            `;
            db.query(insertSql, [user_id, post_id, rating], (err) => {
                if (err) return res.status(500).json({ error: 'B³¹d zapisu' });
                checkSpam();
                return res.json({ success: true, action: 'insert' });
            });
        } else {
            checkSpam();
            return res.json({ success: true, action: 'update' });
        }
    });
});

const PORT = 3000;
app.listen(PORT, () => {
    console.log(`Serwer dziala na porcie ${PORT}`);
});