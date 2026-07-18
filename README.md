# Sonerezh 🎶

> **Rejoins la ronde : on danse, on rit, on devient amis.**

Dépôt de la musique de **[Lammat](https://github.com/lammat-bzh)** : association bretonne qui fait danser (gavotte, an-dro…), organise des fest-noz et un Stammtisch chaque mercredi dans un nouveau bar.
*« Sonerezh » = « musique » en breton.*

Ici vivent nos **compositions** (projets FL Studio) et leurs **exports** destinés à YouTube, Spotify & Deezer : libres pour vos mariages, anniversaires et soirées entre amis.

---

## 🗂️ Organisation du dépôt

```
sonerezh/
├── .gitattributes            # binaires -> Git LFS
├── .gitignore                # ignore Backup/, *.autosave, *.mp4
├── tools/
│   └── make_video.sh         # cover + audio -> vidéo YouTube
└── Beats/
    ├── _template/            # à copier pour démarrer un nouveau beat
    │   ├── samples/
    │   ├── renders/
    │   └── release/
    │
    ├── Dark_Trap_130bpm/     # exemple : beat PUBLIÉ (a un dossier release/)
    │   ├── Dark_Trap_130bpm.flp
    │   ├── samples/
    │   │   └── vocal_chop.wav
    │   ├── renders/
    │   │   └── mixdown_v2.wav
    │   └── release/
    │       ├── beat_tagged.mp3
    │       ├── beat_untagged.wav
    │       ├── cover.png
    │       ├── infos.txt
    │       └── beat.mp4       # ignoré (regénéré)
    │
    └── Drill_140bpm_WIP/      # exemple : beat en COURS (pas de release/)
        ├── Drill_140bpm_WIP.flp
        └── samples/
```

**Principe : un dossier = un beat autonome.** Tout ce qui concerne un morceau vit au même endroit.

---

## 🎛️ Un dossier = un beat

| Élément | Rôle |
|---|---|
| `<Nom>.flp` | Le projet FL Studio : **la source** |
| `samples/` | Tes sons perso importés. ⚠️ **À versionner** : le `.flp` ne stocke que des *chemins*, sinon le projet s'ouvre avec des sons manquants sur une autre machine. |
| `renders/` | Bounces, stems, versions de travail |
| `release/` | Présent **uniquement pour les beats publiés** |

Contenu d'un `release/` :

| Fichier | Rôle |
|---|---|
| `beat_tagged.mp3` | Version avec tag vocal → **upload gratuit** (YouTube) |
| `beat_untagged.wav` | Version propre → lease / vente |
| `cover.png` | Miniature / pochette |
| `infos.txt` | Titre, BPM, tonalité, danse, description YouTube + licence |
| `beat.mp4` | Vidéo YouTube — **non versionnée**, regénérée (voir plus bas) |

👉 **D'un coup d'œil :** un beat avec un `release/` = **publié** ; sans = **en cours (WIP)**.

---

## 💾 Ce qui est versionné, et comment

- **Git LFS** (binaires lourds, voir `.gitattributes`) : `.flp`, `.wav`, `.flac`, `.aiff`, `.mp3`, `.fst`
- **Git normal** : `README`, `infos.txt`, `cover.png`
- **Ignoré** (voir `.gitignore`) : `Backup/` (auto-save FL), `*.autosave`, `*.mp4` (regénéré)

> ⚠️ Les samples **d'usine** de FL Studio (`%FLStudioFactoryData%\…`) n'ont **pas** besoin d'être copiés : quiconque a FL Studio les possède déjà. Ne versionne que **tes** sons importés.

---

## ➕ Ajouter un nouveau beat

```bash
cp -r Beats/_template "Beats/Mon_Beat_130bpm"
# place ton projet FL dedans : Beats/Mon_Beat_130bpm/Mon_Beat_130bpm.flp
```
Travaille normalement. Quand tu publies, remplis le dossier `release/`.

---

## 🎬 Générer la vidéo YouTube

YouTube veut une **vidéo**, pas un mp3. On colle la pochette sur l'audio :

```bash
# depuis un dossier release/
../../tools/make_video.sh cover.png beat_tagged.mp3 beat.mp4
```

Ou à la main avec ffmpeg :
```bash
ffmpeg -loop 1 -i cover.png -i beat_tagged.mp3 \
  -c:v libx264 -tune stillimage -c:a aac -b:a 320k \
  -pix_fmt yuv420p -shortest beat.mp4
```

*(Pour une vidéo animée / waveform, le plugin **ZGameEditor Visualizer** de FL Studio peut aussi rendre une vidéo.)*

---

## 🚀 Mise en route (une seule fois)

```bash
git lfs install
git clone https://github.com/lammat-bzh/sonerezh.git
```

## 👥 Travailler à plusieurs

Un `.flp` est un **binaire : il ne se fusionne pas**. Ne modifiez **jamais** le même projet à deux en même temps (l'un écrase l'autre). En équipe, verrouillez avant d'éditer :

```bash
git lfs lock   Beats/Mon_Beat/Mon_Beat.flp   # je réserve
# ... tu bosses ...
git lfs unlock Beats/Mon_Beat/Mon_Beat.flp   # je libère
```

---

## 🔗 Ressources — apprendre les danses

Pour composer une musique vraiment *dansable*, mieux vaut connaître les pas : les **[14 tutos de danses bretonnes de Tamm Kreiz](https://www.youtube.com/playlist?list=PLwATTW_EfiwP5Bw3740ZqNSQRyxKBEuAe)** (gavotte, an-dro, hanter-dro, plinn…) sont une mine. *Tamm Kreiz* est l'observatoire de référence de la musique et de la danse bretonnes.

---

*Kenavo, ha deuit da zañsal ! 🔴⚪*
