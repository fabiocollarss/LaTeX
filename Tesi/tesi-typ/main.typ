// main.typ



//IMPORT 
#import "@preview/bookly:5.3.0": *


//SET 


//SHOW 

#show: bookly.with(
  title: "Convergenza nel limite",
  author: "Fabio Colletti",
  theme: classic,
  lang: "it",
  colors: default-colors,
  title-page: thesis-title-page(
    type: "phd",
    school: "Università La Sapienza",
    doctoral-school: "Dipartimento di Matematica",
    supervisor: ("Lorenzo Carlucci",),
    defense-date: "01 Gennaio 2027",
    discipline: "Matematica",
    logo: none,
  ),
)
//BOOK 

#show: front-matter //cover page, abstract, acknowledgments,etc.

#include "preamble/summary.typ"

#show: main-matter //introduction, tables of contents, chapters,conclusion, bibliography, etc.
#tableofcontents
#listoffigures
#listoftables


//TEXT

#part[part 1]
#include "chapters/chapter-main.typ"


//BIBLIOGRAFIA

#bibliography("bibliography/biblio.bib")

//APPENDICE

#show: appendix
#part[Appendices]
#include "appendices/appendix-main.typ"


//BACK COVER 

#back-cover()
