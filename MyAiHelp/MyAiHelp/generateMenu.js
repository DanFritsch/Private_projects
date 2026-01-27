var menuDiv = document.getElementById("menu");
menuDiv.innerHTML = "";

// --- LEWA STRONA (Przyciski) ---
var leftContainer = document.createElement("div");
leftContainer.style.display = "flex";
leftContainer.style.gap = "15px";
leftContainer.style.alignItems = "center";

var btnSearch = document.createElement('button');
btnSearch.innerHTML = 'Wyszukaj';
btnSearch.onclick = function () { window.location = "searcher.html"; };
leftContainer.appendChild(btnSearch);

var btnFav = document.createElement('button');
btnFav.innerHTML = 'Ulubione';
btnFav.onclick = function () { window.location = "loginPage.html"; };
leftContainer.appendChild(btnFav);

var btnOpt = document.createElement('button');
btnOpt.innerHTML = 'Opcje';
btnOpt.onclick = function () { window.location = "loginPage.html"; };
leftContainer.appendChild(btnOpt);

var btnProm = document.createElement('button');
btnProm.innerHTML = 'Zgłoszenia o awans';
btnProm.onclick = function () { window.location = "loginPage.html"; };
leftContainer.appendChild(btnProm);

var btnRep = document.createElement('button');
btnRep.innerHTML = 'Zgłoszenia użytkowników';
btnRep.onclick = function () { window.location = "loginPage.html"; };
leftContainer.appendChild(btnRep);

var btnPrep = document.createElement('button');
btnPrep.innerHTML = 'Zgłoszenia modeli';
btnPrep.onclick = function () { window.location = "loginPage.html"; };
leftContainer.appendChild(btnPrep);

var btnAppl = document.createElement('button');
btnAppl.innerHTML = 'Podanie o odblokowanie';
btnAppl.style.display = 'none';
btnAppl.onclick = function () { window.location = "loginPage.html"; };
leftContainer.appendChild(btnAppl);

menuDiv.appendChild(leftContainer);


// --- PRAWA STRONA (Logowanie / Profil) ---
var rightContainer = document.createElement("div");
rightContainer.style.display = "flex";
rightContainer.style.alignItems = "center";

// Domyślny przycisk "Zaloguj"
var loginButton = document.createElement('button');
loginButton.innerHTML = 'Zaloguj';
loginButton.style.color = "red";
loginButton.onclick = function () { window.location = "loginPage.html"; };
rightContainer.appendChild(loginButton);

menuDiv.appendChild(rightContainer);


// --- LOGIKA SESJI ---
fetch('/api/user')
    .then(response => response.json())
    .then(data => {
        if (data.loggedIn) {
            // Aktualizacja przycisków lewych
            btnFav.onclick = function () { window.location = "favourites.html"; };
            btnOpt.onclick = function () { window.location = "options.html"; };
            if (data.role === 'Administrator' || data.role === 'Moderator') {
                btnProm.style.display = 'inline-block';
                btnRep.style.display = 'inline-block';
                btnPrep.style.display = 'inline-block';

                btnProm.onclick = () => window.location = "promotions.html";
                btnRep.onclick = () => window.location = "userReports.html";
                btnPrep.onclick = () => window.location = "modelReports.html";
            }
            else
            {
                btnProm.style.display = 'none';
                btnRep.style.display = 'none';
                btnPrep.style.display = 'none';
            }

            // Zastąpienie przycisku "Zaloguj" listą rozwijaną
            rightContainer.innerHTML = '';

            // widok dla zablokowanego użytkownika
            if (data.isBlocked) {
                btnAppl.style.display = 'inline-block';
                btnAppl.onclick = function () { window.location = "userAppeal.html"; };

                // Wyświetlanie napisu w prawym górnym
                var blockedInfo = document.createElement('div');
                blockedInfo.style.display = "flex";
                blockedInfo.style.alignItems = "center";

                var blockedText = document.createElement('span');
                blockedText.innerHTML = 'KONTO ZABLOKOWANE';
                blockedText.style.color = "#ff4d4d";
                blockedText.style.fontWeight = "bold";
                blockedText.style.fontSize = "13px";
                blockedText.style.marginRight = "20px";

                blockedInfo.appendChild(blockedText);
                rightContainer.appendChild(blockedInfo);
            } else {
                btnAppl.style.display = 'none';
            }

            var dropdownDiv = document.createElement('div');
            dropdownDiv.className = 'dropdown';

            // Przycisk z nazwą użytkownika
            var userBtn = document.createElement('button');
            userBtn.className = 'dropbtn';
            // Tutaj upewniamy się, że strzałka i tekst są poprawne
            userBtn.innerHTML = data.username + ' &#9662;';

            userBtn.onclick = function (event) {
                event.stopPropagation();
                document.getElementById("myDropdown").classList.toggle("show");
            };
            dropdownDiv.appendChild(userBtn);

            // Zawartość listy
            var dropdownContent = document.createElement('div');
            dropdownContent.id = "myDropdown";
            dropdownContent.className = 'dropdown-content';

            // Opcja: Mój profil
            var profileLink = document.createElement('a');
            profileLink.innerHTML = "Mój profil";
            profileLink.href = "profile.html";
            dropdownContent.appendChild(profileLink);

            // Opcja: Wyloguj
            var logoutLink = document.createElement('a');
            logoutLink.innerHTML = "Wyloguj";
            logoutLink.href = "#";
            logoutLink.onclick = function (e) {
                e.preventDefault();
                fetch('/logout', { method: 'POST' })
                    .then(res => res.json())
                    .then(result => {
                        if (result.success) {
                            window.location.href = "index.html";
                        }
                    });
            };
            dropdownContent.appendChild(logoutLink);

            dropdownDiv.appendChild(dropdownContent);
            rightContainer.appendChild(dropdownDiv);
        }
        else {
            btnProm.style.display = 'none';
            btnRep.style.display = 'none';
            btnPrep.style.display = 'none';
        }
    })
    .catch(err => console.error(err));

// Zamykanie listy po kliknięciu poza nią
window.onclick = function (event) {
    if (!event.target.matches('.dropbtn') && !event.target.closest('.dropbtn')) {
        var dropdowns = document.getElementsByClassName("dropdown-content");
        for (var i = 0; i < dropdowns.length; i++) {
            var openDropdown = dropdowns[i];
            if (openDropdown.classList.contains('show')) {
                openDropdown.classList.remove('show');
            }
        }
    }
}