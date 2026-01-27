// Zamiast do searchForm, przypinamy się do kontenera nad przyciskiem
var targetContainer = document.getElementById("dynamicOptionsArea");

fetch('/api/user')
    .then(response => response.json())
    .then(data => {
        // Generujemy pola TYLKO jeśli loggedIn === true ORAZ kontener istnieje
        if (data.loggedIn && targetContainer) {

            var hr = document.createElement('hr');
            hr.style.borderColor = "white";
            hr.style.margin = "15px 0";
            targetContainer.appendChild(hr);

            // Checkbox 1
            var input = document.createElement('input');
            input.setAttribute('id', 'api-with-accesibiltity');
            input.setAttribute('type', 'radio');
            input.setAttribute('name', 'apiOption');
            input.setAttribute('value', 'apiWithAccessibility');
            targetContainer.appendChild(input);

            var label = document.createElement('label');
            label.setAttribute('for', 'api-with-accesibiltity');
            label.innerHTML = "Api z Funkcjami Dostępności";
            targetContainer.appendChild(label);

            targetContainer.appendChild(document.createElement('br'));

            // Checkbox 2
            var input2 = document.createElement('input');
            input2.setAttribute('id', 'just-api');
            input2.setAttribute('type', 'radio');
            input2.setAttribute('name', 'apiOption');
            input2.setAttribute('value', 'hasApi');
            targetContainer.appendChild(input2);

            var label2 = document.createElement('label');
            label2.setAttribute('for', 'just-api');
            label2.innerHTML = "Ma Api";
            targetContainer.appendChild(label2);

            targetContainer.appendChild(document.createElement('br'));

            // Checkbox 3
            var input3 = document.createElement('input');
            input3.setAttribute('id', 'api-idontcare-atall');
            input3.setAttribute('type', 'radio');
            input3.setAttribute('name', 'apiOption');
            input3.setAttribute('value', 'noApi');
            targetContainer.appendChild(input3);

            var label3 = document.createElement('label');
            label3.setAttribute('for', 'api-idontcare-atall');
            label3.innerHTML = "Nie interesuje mnie api";
            targetContainer.appendChild(label3);
        }
    })
    .catch(err => console.error(err));