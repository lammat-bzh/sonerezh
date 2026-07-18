# 🪗 An-Dro_01 — notre premier an-dro

> *De l'audio qu'on lance sur une enceinte pour danser et chanter à la maison : l'esprit de la **beilhadeg** version 2026.*

Ce fichier consigne le plan de compo (version débutant FL Studio). On avance dessus au fur et à mesure.

**Statut :** 🚧 WIP · **Danse :** an-dro · **BPM :** _à caler (voir plus bas)_ · **Tonalité :** _à définir_

---

## 🎯 L'objectif
Un morceau **voix + instruments**, dansable **et** chantable, à lancer sur une enceinte Bluetooth pour faire danser et chanter les gens chez eux, en fête privée.

## Règle n°1 (celle qu'on oublie) : coller à une **vraie danse**
Pour que les gens dansent *ensemble* (et pas juste bougent), le morceau doit respecter le **tempo** et le **phrasé** d'une danse bretonne précise. Sinon, impossible de faire un an-dro dessus.

👉 On part sur l'**an-dro** : la plus accessible (ronde, main dans la main, bras qui balancent, rythme binaire régulier). Facile à danser **et** facile à composer (très répétitif).

### Caler le tempo sans se tromper
Prendre **2-3 vrais enregistrements d'an-dro** et, dans FL, utiliser le **Tap tempo** en tapant en rythme avec l'enregistrement → on obtient le bon BPM à recopier. Plus fiable que n'importe quel chiffre sorti de tête.
*(Réfs de danses : voir la [playlist Tamm Kreiz](https://www.youtube.com/playlist?list=PLwATTW_EfiwP5Bw3740ZqNSQRyxKBEuAe) — cherche l'an-dro.)*

---

## 🎛️ Le parcours FL Studio (débutant)

1. **Tempo** — règle le BPM en haut de FL (calé sur l'an-dro).
2. **Instruments** — dans le *Channel Rack*, ajoute des plugins. Couleur bretonne : **accordéon, violon, flûte**. *(Le vrai biniou/bombarde est dur à imiter avec les sons d'usine → on enregistrera un vrai instrument plus tard.)*
3. **Mélodies** — on les dessine dans le *Piano roll*.
4. **La voix** — micro (même USB pour commencer) + casque, enregistrement via **Edison** ou une piste audio. Pour le **kan ha diskan** : s'enregistrer **deux fois** (le *kan*, puis le *diskan* qui recouvre) → le tuilage tout seul en multipiste 😉
5. **Structure** — intro → couplet répété → variations. Des **phrases courtes et répétées** → c'est ce qui rend la musique **chantable** (on l'apprend en une soirée).
6. **Export** — `File → Export` → **WAV** (master propre) + **MP3** (partage / streaming).

---

## 🔊 Le mixage, pensé « enceinte Bluetooth en soirée »
Spécifique à notre usage, et ça change tout :

- **Vérifier en MONO** — beaucoup d'enceintes BT sont mono ; le mix doit rester plein en mono.
- **Voix devant, bien claire** — pour qu'on suive et qu'on chante.
- **Pas trop de sub-grave** — les petites enceintes ne le sortent pas ; donne du **médium** à la basse pour qu'elle s'entende même sur un petit HP.
- **Assez fort** — un **Fruity Limiter** sur le Master pour un volume qui passe dans le brouhaha d'une fête.
- **LE test qui compte** — avant de dire « c'est fini », écoute sur une **vraie enceinte Bluetooth pas chère, dans une pièce**. C'est là que ça sera joué → c'est là qu'on juge.

---

## ✅ Suivi
- [ ] Choisir 2-3 réfs d'an-dro et **taper le BPM** (Tap tempo)
- [ ] Poser le **squelette** (tempo + structure + pistes à créer)
- [ ] Composer la **grille rythmique** (pouls binaire régulier)
- [ ] Mélodie principale (accordéon / violon / flûte)
- [ ] Enregistrer la **voix** (kan + diskan)
- [ ] Structure complète (intro → couplets → outro)
- [ ] Mix « enceinte Bluetooth »
- [ ] Export WAV + MP3
- [ ] Test sur vraie enceinte
- [ ] → si validé : créer le dossier `release/`

---

## 🗂️ Contenu du dossier
- `An-Dro_01.flp` — le projet FL Studio *(à créer)*
- `samples/` — nos sons perso importés
- `renders/` — bounces, stems, versions de travail
- *(pas de `release/` tant que ce n'est pas publié)*
