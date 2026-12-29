# Tőzsdei áttekintő

A Lightyear teljes listája, árfolyamok, hírek és számítások egy oldalon. Claude nélkül fut.

## Kipróbálás a saját gépeden (Windows)

1. Telepítsd a Pythont: https://www.python.org/downloads/
2. Kattints duplán az `inditas-windows.bat` fájlra. Az első futás kb. 15–20 percig tarthat, utána megnyílik az oldal. Amíg az ablak nyitva van, 10 percenként friss híreket kér le.

Macen és Linuxon: `pip install -r requirements.txt && python3 frissit.py && python3 -m http.server 8000 -d site`. Folyamatos frissítéshez egy másik ablakban: `python3 frissit.py --folyamatos`

## Ingyenes, magától frissülő oldal (GitHub)

1. Csinálj egy új, **Public** repót a GitHubon. Az ingyenes csomagban a Pages ehhez kötött.
2. **Add file > Upload files**: húzd be a mappa teljes tartalmát, majd **Commit changes**.
3. Nézd meg, felkerült-e a `.github/workflows/frissites.yml`. Ha nem (a rejtett mappa kimaradhat): **Add file > Create new file**, a név legyen `.github/workflows/frissites.yml`, a tartalma pedig a `frissites-masolat.txt` szövege.
4. **Settings > Pages > Source: GitHub Actions**.
5. **Actions > Frissítés > Run workflow**. Amikor kész, az oldal címe: `https://FELHASZNALONEV.github.io/REPONEV/`

Ezután a hírek nagyjából 15 percenként, az árak 3 óránként frissülnek (hétvégén 12 óránként). A GitHub időzítője csúszhat, forgalmas időben akár fél órát vagy többet is. A nyitva hagyott oldal magától betölti az új adatot.

A repó és az oldal nyilvános, tehát a `kedvencek.txt` is. Az oldalon ☆ jellel felvett kedvencek csak a saját böngésződben vannak.

## Használat

- Az oldal alapból angol. A jobb felső **Magyarul** gombbal bármikor átválthatod, és megjegyzi.
- Első belépéskor kiválasztod, telefonon vagy gépen vagy. A kezdőlap alján bármikor átválthatsz.
- Telefonon a böngésző menüjében a **Hozzáadás a kezdőképernyőhöz** ponttal appként nyílik.
- A portfóliód csak az adott böngészőben tárolódik. Másik eszközre a Portfólió > Arányok szerkesztése > Átvitel résszel viheted át.
- Valódi napi gyertya kb. 300 papírhoz készül: a `kedvencek.txt`, a budapesti papírok, a legnagyobb cégek és a legerősebb jelzésűek. A többinél heti gyertya látszik a napi záróárakból. Ha a saját papírjaidhoz is napi gyertya kell, írd be őket a `kedvencek.txt` fájlba.

## Frissítés a korábbi változatról

Cseréld le a `frissit.py`, a `site/index.html` és a `.github/workflows/frissites.yml` fájlt az újra, aztán futtasd újra a frissítést.

- A cégadatok (P/E, P/B, osztalék) naponta jönnek minden papírhoz, amihez a Yahoo ad adatot. A részletesebbek (haszonkulcs, adósság, célár) kb. 300 fontosabb papírhoz készülnek, és pár nap alatt töltődnek fel. A saját papírjaidat írd be a `kedvencek.txt` fájlba, hogy náluk biztosan legyen.

## Beállítások

- `kedvencek.txt`: ezekhez a papírokhoz külön is gyűjt híreket.
- `HIRFORRASOK` a `frissit.py` elején: itt adhatsz hozzá vagy vehetsz ki RSS-forrást.
- AI-összefoglaló (nem kötelező, használat alapján fizetős): **Settings > Secrets and variables > Actions > New repository secret**, a név `ANTHROPIC_API_KEY`. A kulcsot soha ne írd fájlba.

## Ha valami nem megy

- **Kevés papírnak van ára:** a Yahoo korlátozza a lekéréseket. A script ilyenkor megáll, és a következő futásnál onnan folytatja.
- **Leállt a frissítés:** a GitHub hosszabb inaktivitás után kikapcsolhatja az időzítést. Actions > Frissítés > Enable workflow.
- **Hibaüzenet:** az Actions fülön a futás naplójában a `!` jelű sorok mondják meg, melyik forrás nem válaszolt.

Az árfolyamok a Yahoo Finance nem hivatalos elérésén jönnek, saját, nem kereskedelmi használatra. Ez bármikor megváltozhat, ilyenkor az árfolyamrészt cserélni kell. A számítás tájékoztató, nem befektetési tanács.
