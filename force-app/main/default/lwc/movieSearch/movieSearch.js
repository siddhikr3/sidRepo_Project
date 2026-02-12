import { LightningElement } from 'lwc';
const DELAY = 300;
export default class MovieSearch extends LightningElement {

selectedType = "";
selectedSearch = "";
selectedPageNo ="1";
delayTimeout;
loading = false;
get typeoptions() {
return [
{ label: 'None', value: '' },
{ label: 'Movie', value: 'movie' },
{ label: 'Series', value: 'series' },
{ label: 'Episode', value: 'episode' },
];
}

handleChange(event){
let {name,value} = event.target;
if(name === "type"){
this.selectedType = value;
}else if(name === "search"){
this.selectedSearch = value;
}else if(name === "pageno"){
this.selectedPageNo = value;
}
clearTimeout(this.delayTimeout);

this.delayTimeout = setTimeout(() => {
                this.searchMovie();   
                        }, DELAY);
}

async searchMovie(){
//'http://www.omdbapi.com/?i=${this.selectedSearch}&type=${this.selectedType}&page=${this.selectedPageNo}&apikey=2ea42a4e'

    const url = ' http://www.omdbapi.com/?s=${this.selectedSearch}&type=${this.selectedType}&page=${this.selectedPageNo}&apikey=2ea42a4e';
    const res = await fetch(url);
    const data = await res.json();
    console.log('movie search output',data);
    this.loading = false;
}
}