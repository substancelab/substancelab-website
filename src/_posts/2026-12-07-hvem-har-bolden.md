---
title: "Køb eller byg selv?"
description: "Køb eller byg selv? Det handler ikke kun om licenspris og udviklingstimer, men om hvem der har bolden, når noget skal rettes eller ændres."
tags: product management, SaaS
photo:
  cloudinary: "v1/substancelab-website/a_couple_of_men_playing_soccer"
  credits:
    name: "Emma Benedict"
    url: "https://unsplash.com/@emmmmaaaa?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText"

---

"Skal vi købe eller bygge det selv?" er et tilbagevendende spørgsmål. Tit reduceres analysen til en sammenligning af licenspris og udviklingstimer, men det vigtigste spørgsmål er et andet: Når noget går i stykker eller skal ændres, hvem har så bolden?

READMORE

## Hvem gør hvad?

Køber du, ligger ansvaret hos leverandøren. Det er rart, indtil du skal bruge noget, de ikke har lyst til at lave. Bygger du selv, kan du få præcis det, du vil have, men så er det også dig, der skal vedligeholde det de næste mange år.

Et konkret eksempel er de UI-komponenter, vi bruger i [Front Lobby](https://www.frontlobby.dk), [Skrift](https://www.skrift.eu) og vores andre projekter.

Vi har ikke designet dem selv. Design og markup kommer fra [Flowbite](https://flowbite.com), som andre vedligeholder, og som mange bruger. Til gengæld har vi heller ikke bare kopieret dem ind i hvert projekt - vi har bygget et tyndt Rails-lag ovenpå, [Flowbite Components](https://flowbite-components.substancelab.com), som vi deler på tværs af projekterne og har [open sourced](https://github.com/substancelab/flowbite-components).

## Ansvarsdeling

I det her tilfælde har vi både købt og bygget. Og det betyder, at ansvaret er delt op:

- Flowbite har ansvaret for, hvordan en knap eller en dialogboks ser ud.
- Vi har ansvaret for, hvordan den bliver brugt i Rails, og for at holde trit med Flowbite.

Den sidste del koster noget - også selv om du bruger LLM'er. Bare i denne uge rettede vi en knap, så den passer til Flowbites nuværende markup i stedet for en ældre version. Det er tid og tokens, vi ikke havde brugt, hvis vi bare havde taget en hyldevare.

Til gengæld ved vi præcis, hvem vi skal gå til med idéer og problemer: os. Og rettelserne kommer i alle vores projekter på én gang.

## Det rigtige spørgsmål

Find ud af, hvad I selv vil have ansvaret for, og hvad I hellere vil lade andre stå med. Tit ender svaret med at være en blanding - og det er helt okay, så længe det er svaret på det rigtige spørgsmål.
