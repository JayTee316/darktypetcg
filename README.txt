# Dark Type TCG — Setup Instructions

## How to Open the Site

This site fetches live card images and prices from the Pokémon TCG API.
**You must run a local server** — opening HTML files directly won't work.

---

## Windows

1. Open the `darksite` folder
2. Double-click **START-WINDOWS.bat**
3. A browser window opens automatically at http://localhost:8080

If it doesn't open automatically, go to: **http://localhost:8080**

---

## Mac

1. Open the `darksite` folder
2. Double-click **START-MAC-LINUX.sh**
   - If it asks "how do you want to open this?", choose Terminal
3. A browser window opens automatically at http://localhost:8080

**Alternative (Terminal):**
```
cd path/to/darksite
python3 -m http.server 8080
```
Then open http://localhost:8080

---

## Linux

Open a terminal in the `darksite` folder and run:
```
python3 -m http.server 8080
```
Then open http://localhost:8080

---

## Don't have Python?

Download it free from: https://www.python.org/downloads/

Or if you have Node.js installed:
```
npx serve . -l 8080
```

---

## Why does it need a server?

Browsers block requests to external APIs (like the Pokémon TCG API) when
pages are opened as `file://` — this is a browser security feature called
CORS. Running a local server changes the protocol to `http://localhost`,
which allows the API calls to work correctly.

---

## Site Structure

```
darksite/
  index.html              — Homepage with all Dark-type Pokémon
  style.css               — Shared styles
  data.js                 — Pokémon list data
  START-WINDOWS.bat       — Windows launcher
  START-MAC-LINUX.sh      — Mac/Linux launcher
  pokemon/
    absol.html            — Absol card collection page
    umbreon.html          — Umbreon card collection page
    darkrai.html          — Darkrai card collection page
    ... (64 Pokémon total)
```
