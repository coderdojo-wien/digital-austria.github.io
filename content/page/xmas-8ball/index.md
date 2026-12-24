---
title: "Santas Magic 8 Ball"
description: "CoderDojo X-masCodingWorkshop"
date: 2026-12-21T09:55:00+01:00
draft: false
cover:
    image: "/img/logo.webp"
    alt: "digital.austria"
    caption: "Logo von digital.austria"
    hidden: true
weight: 10
# Hidden: only reachable by its address, not in lists, search, feeds or sitemap.
build:
    list: never
---

## CoderDojo X-Mas Coding Workshop

{{< figure src="Christmas%20Magic%208%20Ball%20Icon.png" alt="Schwarzer Magic 8 Ball im Pixel-Look mit roter Weihnachtsmütze" width="300" align="center" >}}

**Bekomme ich mein Wunschgeschenk? Fällt morgen Mathe aus? Frag doch Santas Magic 8 Ball!** Und das Beste: Die App dazu baust du dir selbst.

Du stellst eine Frage und tippst auf die Kugel. Es klingelt weihnachtlich, und am Screen erscheint eine zufällige Antwort. Welche Antworten möglich sind, bestimmst du: nett, frech oder komplett absurd.

### So entsteht deine App

Du arbeitest mit dem **MIT App Inventor** direkt im Browser. Den Code steckst du aus Blöcken zusammen, ähnlich wie in Scratch.

1. **Gestalten:** Du machst aus dem Bild der Kugel eine Taste und schreibst dazu, was man tun soll.
2. **Sound einbauen:** Beim Antippen erklingen Glöckchen.
3. **Antworten erfinden:** Du füllst eine Liste mit deinen Sprüchen, und die App wählt zufällig einen aus.
4. **Testen:** Du probierst deine App gleich im Browser aus.

Die Anleitung zeigt dir jeden Schritt mit Bildern. Einen Account brauchst du nicht: [MIT App Inventor ohne Account starten](https://login.appinventor.mit.edu/codelogin)

### Downloads

Lade dir alle drei Dateien herunter, Bild und Sound brauchst du für deine App:

{{< rawhtml >}}
<ul>
  <li><a href="MIT_APP_Inventor.pdf" download="Santas-Magic-8-Ball-Anleitung.pdf">Anleitung</a> (PDF, 2,1 MB)</li>
  <li><a href="Christmas%20Magic%208%20Ball%20Icon.png" download>Bild der Kugel</a> (PNG, 1,1 MB)</li>
  <li><a href="dragon-studio-soft-jingle-bells-03-439597.mp3" download>Glöckchen-Sound</a> (MP3, 131 KB)</li>
</ul>

<details>
  <summary>Anleitung direkt hier ansehen</summary>
  <iframe id="anleitung-pdf" src="MIT_APP_Inventor.pdf#navpanes=0&view=FitH" title="Anleitung: Santas Magic 8 Ball" style="width:100%;height:80vh" allow="fullscreen" loading="lazy"></iframe>
  <p>
    <button id="anleitung-vollbild" type="button" hidden style="padding:6px 14px;margin-right:12px;border:1px solid var(--border);border-radius:var(--radius);background:var(--entry);color:var(--primary);cursor:pointer">Vollbild</button>
    <a href="MIT_APP_Inventor.pdf" target="_blank" rel="noopener">In neuem Tab öffnen</a>
  </p>
  <p>Du siehst nichts oder nur die erste Seite? Dann lade dir die Anleitung oben herunter.</p>
</details>
<script>
  // Knopf nur zeigen, wenn der Browser Vollbild kann und PDFs selbst anzeigt
  (function () {
    var button = document.getElementById("anleitung-vollbild");
    var pdf = document.getElementById("anleitung-pdf");
    if (!document.fullscreenEnabled || navigator.pdfViewerEnabled === false) return;
    button.hidden = false;
    button.addEventListener("click", function () { pdf.requestFullscreen(); });
  })();
</script>
{{< /rawhtml >}}

### Link zum Workshop

[https://eu.pwpush.com/p/kbhwmgmggzwa/r](https://eu.pwpush.com/p/kbhwmgmggzwa/r)
