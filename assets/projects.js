const contents = document.querySelector('.documentation aside details');
if (contents && window.matchMedia('(max-width: 840px)').matches) {
  contents.open = false;
}
