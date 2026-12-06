# OctoGear patch notes

## 6.1.6 (6 Dec 2026)

**English**

- Logs no longer split in two when you enter Zul'Gurub or another instance whose zone name shows late. A loading screen or a /reload keeps writing to the same log.
- Works on a clean client: no lag spike from /og report, and gear scores show even without SuperWoW or Nampower. At login, chat says when SuperWoW or Nampower is missing.
- /og report now lists Lua errors from every add-on, with the add-on name, how often it happened, and what happened just before it.
- Two-hand weapons: a weapon's gain is measured against the weapon and off-hand you wear, and the row says what it pairs with or replaces.
- New Rogue stat weights. Juju Power now shows for Hunter Survival.
- Clearer text when a spec's weights are still an estimate. New README with install steps and what each DLL does.

**Français**

- Les logs ne se coupent plus en deux quand vous entrez dans Zul'Gurub ou une autre instance dont le nom de zone arrive en retard. Un écran de chargement ou un /reload continue d'écrire dans le même log.
- Fonctionne sur un client sans mods : plus de saccade avec /og report, et les scores d'équipement s'affichent même sans SuperWoW ni Nampower. À la connexion, le chat indique si SuperWoW ou Nampower manque.
- /og report liste maintenant les erreurs Lua de tous les add-ons, avec le nom de l'add-on, leur nombre et ce qui s'est passé juste avant.
- Armes à deux mains : le gain d'une arme est mesuré par rapport à l'arme et la main gauche que vous portez, et la ligne indique avec quoi elle va ou ce qu'elle remplace.
- Nouveaux poids de stats pour le Voleur. Juju Power s'affiche maintenant pour le Chasseur Survie.
- Texte plus clair quand les poids d'une spé sont encore une estimation. Nouveau README avec l'installation et le rôle de chaque DLL.

## 6.1.5 (6 Dec 2026)

**English**

- Window size for big screens: the window picks its size from your screen (bigger on 4K and up). Change it in Settings › Window size, or type /og size 80 to 200.
- Weapon skill now counts: race, talent, item and set bonuses for your weapon type raise that weapon's score, and the weapon line says why, such as "+5 Axe skill (Orc)". Weapon skill over 300 lowers your hit cap by 0.2% per point.
- Scores update by themselves 2 seconds after you change gear, and only when your talents really change. Never in combat.
- Settings shows a red "Update to <version>" button when a newer OctoGear is out, with the download link and the steps.
- Fights: Casts shows the top 8, then "N more". The timeline is a little wider, and the strip's progress bar looks like the add-on's other bars.

**Français**

- Taille de la fenêtre pour les grands écrans : la fenêtre choisit sa taille selon votre écran (plus grande en 4K et au-delà). Changez-la dans Settings › Window size, ou tapez /og size 80 à 200.
- La compétence d'arme compte maintenant : les bonus de race, de talent, d'objet et de set pour votre type d'arme augmentent le score de cette arme, et la ligne de l'arme dit pourquoi, par exemple « +5 Axe skill (Orc) ». Au-dessus de 300, chaque point de compétence d'arme baisse votre plafond de toucher de 0,2 %.
- Les scores se mettent à jour seuls 2 secondes après un changement d'équipement, et seulement quand vos talents changent vraiment. Jamais en combat.
- Settings affiche un bouton rouge « Update to <version> » quand une nouvelle version d'OctoGear est sortie, avec le lien de téléchargement et les étapes.
- Fights : Casts montre les 8 premiers, puis « N more ». La frise est un peu plus large, et la barre de progression de la bande ressemble aux autres barres de l'add-on.

## 6.1.4 (5 Dec 2026)

**English**

- Every class now gets gear scores, swaps and best picks. The All classes site has stat weights for every spec (except Warlock Tank).
- When your spec's weights are still an estimate, a yellow warning sign shows next to your spec, and a yellow line explains it in Settings.
- A swap or upgrade that would drop your hit under the cap still shows, with a yellow note such as "Hit drops to 6% (cap 8%)". Hit from your talents now counts for every class.
- Consumables for the other classes follow the new class lists, and Rogues get a Poisons group.
- Settings: a shorter About text, the Report block moved under Recording, and nothing overlaps anymore. A short empty log that was paused now leaves the list.

**Français**

- Chaque classe a maintenant un score d'équipement, des échanges et les meilleurs choix. Le site Toutes classes a des poids de stats pour chaque spécialisation (sauf Démoniste Tank).
- Quand les poids de votre spécialisation sont encore estimés, un panneau jaune s'affiche à côté de votre spécialisation, et une ligne jaune l'explique dans Settings.
- Un échange ou une amélioration qui ferait passer votre toucher sous le plafond reste affiché, avec une note jaune comme « Hit drops to 6% (cap 8%) ». Le toucher de vos talents compte maintenant pour toutes les classes.
- Les consommables des autres classes suivent les nouvelles listes de classe, et les voleurs ont un groupe Poisons.
- Settings : un texte About plus court, le bloc Report passe sous Recording, et plus rien ne se chevauche. Un journal vide et court mis en pause quitte maintenant la liste.

## 6.1.3 (4 Dec 2026)

**English**

- Gear lists for every class: each class sees its own items for each spec. Specs the site had no weights for yet show the list without scores, marked WIP.
- Consumables for every class, built from the class rules, marked WIP.
- Druid gear lists updated from the site. Items from places that aren't open yet are hidden.
- Settings: new Minimap strip and Site upload blocks, with "Move strip" and "Save now". New loot shows green items or better only.
- Fixes: button labels sit straight in windowed and full-screen mode, the Add player list is A to Z, and /og report works on every class.

**Français**

- Listes d'équipement pour chaque classe : chaque classe voit ses propres objets pour chaque spécialisation. Les spécialisations sans poids sur le site affichent la liste sans score, marquée WIP.
- Consommables pour chaque classe, selon les règles de classe, marqués WIP.
- Listes d'équipement du druide mises à jour depuis le site. Les objets des lieux pas encore ouverts sont cachés.
- Settings : nouveaux blocs Minimap strip et Site upload, avec « Move strip » et « Save now ». New loot n'affiche que les objets verts ou mieux.
- Corrections : les textes des boutons sont bien centrés en mode fenêtré et plein écran, la liste Add player est de A à Z, et /og report marche pour toutes les classes.
