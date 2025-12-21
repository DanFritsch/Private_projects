

var searchForm = document.getElementById("searchForm");

if(true)
{
	var input=document.createElement('input');
	input.setAttribute('id', 'api-with-accesibiltity');
	input.setAttribute('type', 'checkbox');
	input.setAttribute('name', 'apiWithAccesibiltity');

	searchForm.appendChild(input);

	var label = document.createElement('label');
	label.setAttribute('for', 'api-with-accesibiltity');
	label.innerHTML="Api z Funkcjami Dostępności";
	searchForm.appendChild(label);

	searchForm.appendChild(document.createElement('br'));	

	var input2=document.createElement('input');
	input2.setAttribute('id', 'just-api');
	input2.setAttribute('type', 'checkbox');
	input2.setAttribute('name', 'hasApi');

	searchForm.appendChild(input2);

	var label2 = document.createElement('label');
	label2.setAttribute('for', 'just-api');
	label2.innerHTML="Ma Api";
	searchForm.appendChild(label2);

	searchForm.appendChild(document.createElement('br'));	

	var input3=document.createElement('input');
	input3.setAttribute('id', 'api-idontcare-atall');
	input3.setAttribute('type', 'checkbox');
	input3.setAttribute('name', 'noApi');

	searchForm.appendChild(input3);

	var label3 = document.createElement('label');
	label3.setAttribute('for', 'api-idontcare-atall');
	label3.innerHTML="Nie interesuje mnie api";
	searchForm.appendChild(label3);
}


