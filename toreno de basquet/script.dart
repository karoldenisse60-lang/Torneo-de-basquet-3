script.js
 
/*================================
 PINK HOOPS CUP
 JAVASCRIPT
================================*/


//==============================
// LOADER
//==============================

window.addEventListener("load",()=>{

const loader=document.getElementById("loader");

setTimeout(()=>{

loader.style.display="none";

},2500);

});





//==============================
// NAVBAR SCROLL EFFECT
//==============================


const header=document.querySelector(".header");


window.addEventListener("scroll",()=>{


if(window.scrollY>80){

header.classList.add("scrolled");

}else{

header.classList.remove("scrolled");

}


});







//==============================
// CUENTA REGRESIVA
//==============================


const tournamentDate = new Date("August 1, 2026 18:00:00").getTime();



function countdown(){


const now=new Date().getTime();


const distance=tournamentDate-now;



if(distance<0){

document.querySelector(".counter").innerHTML=

"<h2>¡El torneo comenzó!</h2>";

return;

}




const days=Math.floor(
distance/(1000*60*60*24)
);



const hours=Math.floor(
(distance%(1000*60*60*24))/
(1000*60*60)
);



const minutes=Math.floor(
(distance%(1000*60*60))/
(1000*60)
);



const seconds=Math.floor(
(distance%(1000*60))/
1000
);




document.getElementById("days").innerHTML=
days.toString().padStart(2,"0");

document.getElementById("hours").innerHTML=
hours.toString().padStart(2,"0");

document.getElementById("minutes").innerHTML=
minutes.toString().padStart(2,"0");

document.getElementById("seconds").innerHTML=
seconds.toString().padStart(2,"0");


}



setInterval(countdown,1000);

countdown();







//==============================
// DARK MODE
//==============================


const darkButton=document.querySelector(".darkMode");



darkButton.addEventListener("click",()=>{


document.body.classList.toggle("dark");



const icon=darkButton.querySelector("i");



if(document.body.classList.contains("dark")){


icon.classList.remove("fa-moon");

icon.classList.add("fa-sun");


}else{


icon.classList.remove("fa-sun");

icon.classList.add("fa-moon");


}



});








//==============================
// SCROLL REVEAL
//==============================


const revealElements=document.querySelectorAll(
".team-card,.stat,.match-card,.award-card,.video-card,.gallery-item,.coach-card"
);



function reveal(){


const windowHeight=
window.innerHeight;



revealElements.forEach(element=>{


const elementTop=
element.getBoundingClientRect().top;



if(elementTop < windowHeight-100){


element.classList.add("active");


}


});


}



window.addEventListener(
"scroll",
reveal
);


reveal();








//==============================
// ANIMACIÓN NUMEROS ESTADISTICAS
//==============================


const numbers=document.querySelectorAll(
".stat h2"
);



let started=false;



function animateNumbers(){



if(started)return;



const stats=document.querySelector(".stats");



const position=
stats.getBoundingClientRect().top;



if(position < window.innerHeight-150){



started=true;



numbers.forEach(number=>{


const target=
parseInt(number.textContent);



let count=0;



const interval=setInterval(()=>{


count+=Math.ceil(target/50);



if(count>=target){

count=target;

clearInterval(interval);

}



number.textContent=count;



},40);



});



}



}



window.addEventListener(
"scroll",
animateNumbers
);

animateNumbers();
 
//==============================
// MENU MOVIL
//==============================


const headerMenu=document.querySelector(".menu");


const mobileButton=document.createElement("button");


mobileButton.classList.add("mobile-btn");


mobileButton.innerHTML=
`
<i class="fa-solid fa-bars"></i>
`;



document.querySelector(".header")
.appendChild(mobileButton);





mobileButton.addEventListener("click",()=>{


headerMenu.classList.toggle("active");



const icon=
mobileButton.querySelector("i");



if(headerMenu.classList.contains("active")){


icon.classList.remove("fa-bars");

icon.classList.add("fa-xmark");


}else{


icon.classList.remove("fa-xmark");

icon.classList.add("fa-bars");


}



});





// Cerrar menú al seleccionar enlace


document.querySelectorAll(".menu a")
.forEach(link=>{


link.addEventListener("click",()=>{


headerMenu.classList.remove("active");


});


});







//==============================
// GALERIA LIGHTBOX
//==============================



const galleryImages=
document.querySelectorAll(
".gallery-item img"
);



const lightbox=
document.createElement("div");


lightbox.classList.add("lightbox");



lightbox.innerHTML=
`

<div class="lightbox-content">

<img src="" alt="">

<button class="close-lightbox">

<i class="fa-solid fa-xmark"></i>

</button>

</div>

`;



document.body.appendChild(lightbox);



const lightImage=
lightbox.querySelector("img");


const closeLightbox=
lightbox.querySelector(
".close-lightbox"
);





galleryImages.forEach(image=>{


image.addEventListener("click",()=>{


lightImage.src=image.src;


lightbox.classList.add("show");


});


});





closeLightbox.addEventListener(
"click",
()=>{


lightbox.classList.remove("show");


});





lightbox.addEventListener(
"click",
(e)=>{


if(e.target===lightbox){


lightbox.classList.remove("show");


}


});







//==============================
// SLIDER DE IMAGENES
//==============================



const slides=
document.querySelectorAll(".slide");



let currentSlide=0;



function showSlide(index){


slides.forEach(
slide=>
slide.classList.remove("active")
);



if(slides[index]){


slides[index].classList.add("active");


}



}




function nextSlide(){


currentSlide++;



if(currentSlide>=slides.length){


currentSlide=0;


}



showSlide(currentSlide);


}



if(slides.length>0){


showSlide(0);


setInterval(
nextSlide,
5000
);


}








//==============================
// FORMULARIO
//==============================


const form=
document.querySelector(
".registration form"
);



if(form){



form.addEventListener(
"submit",
(e)=>{


e.preventDefault();



const inputs=
form.querySelectorAll(
"input,textarea"
);



let valid=true;



inputs.forEach(input=>{


if(input.value.trim()===""){


valid=false;


input.style.border=
"2px solid #ff2e88";


}else{


input.style.border=
"none";


}


});





if(valid){



alert(
"¡Registro enviado correctamente! Nos pondremos en contacto contigo."
);



form.reset();



}



});


}








//==============================
// EFECTO PARALLAX HERO
//==============================


const hero=
document.querySelector(".hero");



window.addEventListener(
"scroll",
()=>{


if(hero){


let offset=
window.scrollY;



hero.style.backgroundPositionY=
offset*0.4+"px";


}



});








//==============================
// BOTONES CON EFECTO RIPPLE
//==============================


const buttons=
document.querySelectorAll(
".btn-primary,.btn-secondary,.card-btn,.ticket-btn"
);



buttons.forEach(button=>{


button.addEventListener(
"click",
function(e){



const ripple=
document.createElement("span");


ripple.classList.add("ripple");


const rect=
this.getBoundingClientRect();



ripple.style.left=
e.clientX-rect.left+"px";


ripple.style.top=
e.clientY-rect.top+"px";



this.appendChild(ripple);



setTimeout(()=>{


ripple.remove();


},600);



});


});








//==============================
// FECHA AUTOMATICA FOOTER
//==============================


const year=
document.querySelector(".copyright p");



if(year){


year.innerHTML=
year.innerHTML.replace(
"2026",
new Date().getFullYear()
);


}
