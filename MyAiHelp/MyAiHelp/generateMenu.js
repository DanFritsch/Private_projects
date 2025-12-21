var menuDiv = document.getElementById("menu");

var leftButtonContainer = document.createElement("div");
leftButtonContainer.style.display = "inline-block";
leftButtonContainer.style.float = "left";
leftButtonContainer.style.marginLeft = "20px";

// Przycisk Wyszukaj
if (true) {
	var button = document.createElement('button');
	button.setAttribute('id', 'search');
	button.innerHTML = 'Wyszukaj';
	button.style.marginRight = "15px";
	button.onclick = function () {
		window.location = "searcher.html";
	};
	leftButtonContainer.appendChild(button);
}

// Przycisk Ulubione
if (true) {
	var button = document.createElement('button');
	button.setAttribute('id', 'favorite');
	button.innerHTML = 'Ulubione';
	button.style.marginRight = "15px";
	button.onclick = function () {
		window.location = "loginPage.html";
	};
	leftButtonContainer.appendChild(button);
}

// Przycisk Opcje
if (true) {
	var button = document.createElement('button');
	button.setAttribute('id', 'options');
	button.innerHTML = 'Opcje';
	button.onclick = function () {
		window.location = "loginPage.html";
	};
	leftButtonContainer.appendChild(button);
}

// Dodanie kontenera dla przycisków po lewej stronie
menuDiv.appendChild(leftButtonContainer);

// Przycisk Zaloguj po prawej stronie
if (true) {
	var button = document.createElement('button');
	button.setAttribute('id', 'login');
	button.innerHTML = 'Zaloguj';
	button.style.color = "red";
	button.style.float = "right";
	button.style.marginRight = "30px";
	button.style.marginLeft = "auto";

	button.onclick = function () {
		window.location = "loginPage.html";
	};

	menuDiv.appendChild(button);
}
else if (false) {
	var button = document.createElement('button');
	button.setAttribute('id', 'logout');
	button.innerHTML = 'Wyloguj';

	button.onclick = function () {
		window.location = "index.html";
	};
	menuDiv.appendChild(button);
}