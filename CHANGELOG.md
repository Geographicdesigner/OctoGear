# OctoGear patch notes

## 6.2.3 (23 Dec 2026)

**English**

- Fewer freezes: OctoGear no longer forces a full memory clean-up after each fight, and it saves the log in small steps over several frames instead of all at once.
- Item tooltips open at the mouse without an error from Bagshui.
- Druid cat macros: after "You must be behind your target", the cat buttons use Claw for 2 seconds instead of pressing Shred again.
- Druid cat buttons: Claw and Rake go off at their real energy cost (Ferocity talent and Idol of Ferocity counted), Claw fills in while Rake is about to run out, Tiger's Fury waits for 30 energy, and on bosses Molten Emberstone and Rip go on the same press. The cat buttons no longer cast Faerie Fire.
- Pristine Hide of the Beast quest rewards are in the gear lists: Breastplate of Bloodthirst, Cap of the Scarlet Savant and Leggings of Arcana, from the quest in Everlook.
- Class lists use the newest All classes data, with Blackroot Brew and Hot Smoked Bass in the consumables.
- Druid Balance: new Moonkin button. It keeps Moonfire and Insect Swarm up and never overwrites them (only early in an Eclipse that ends first), recasts a dot under 1.6 seconds left, and casts a cheaper spell when mana is low.
- Druid Balance: new Hurricane button, aimed at the biggest group of enemies in range. Hurricane and the Nefarian Holy Water button place their circle by themselves (ClassicAPI).
- Druid Balance: new Buffs card for the Moonkin button: Zandalarian Hero Charm, Juju Flurry, Potion of Quickness, and under 30% mana Tea with Sugar, then a mana potion. Bosses only. "+" adds your own items.
- Buffs cards: the cat and Balance cards keep their own switches and "Start after" time. An item of your own is used again once if its buff fades during the fight.
- Buffs cards: a "Start after" time typed on one card no longer goes to the other card when you switch between Cat and Balance before pressing Enter.
- Druid Restoration: the heal buttons use a lower rank under 30% mana outside boss fights. New Dispel button: curses and poisons, you first, then tanks, then the group, within 30 yards.
- Druid buttons work when you log in during a fight (no more "attempt to call global" errors).
- Dots: the list empties on death, coming back, a new zone or a loading screen. A mob that dies or leaves combat (left behind, reset) leaves the list at once, even with time left on your debuff.
- Dots: the window no longer blinks in raids, and no longer shows rows of mobs from earlier fights with frozen timers. It opens only when a mob has a debuff of yours.
- Logs: boss positions are recorded again. They were missing from logs since the 6.2.0 re-release of 12 Dec.
- Gear lists use the newest data from both sites, with Drape of Nordrassil for Balance. Weapon skill on items now uses the site's own stats, so Flawless Arcanite Rifle no longer scores too high for Warriors.
- Haki is out for now while it's being reworked.

**Français**

- Moins de gels : OctoGear ne force plus un nettoyage complet de la mémoire après chaque combat, et enregistre le journal par petites étapes sur plusieurs images au lieu de tout d'un coup.
- Les infobulles d'objets s'ouvrent à la souris sans erreur de Bagshui.
- Macros félin du druide : après « Vous devez être derrière votre cible », les boutons félin utilisent Griffe pendant 2 secondes au lieu de réappuyer sur Lambeau.
- Boutons félin du druide : Griffe et Griffure partent à leur vrai coût en énergie (talent Férocité et Idole de férocité comptés), Griffe est lancée pendant que Griffure va se terminer, Fureur du tigre attend 30 d'énergie, et sur les boss Molten Emberstone et Déchirure partent au même appui. Les boutons félin ne lancent plus Lucioles.
- Les récompenses de la quête Pristine Hide of the Beast sont dans les listes d'équipement : Breastplate of Bloodthirst, Cap of the Scarlet Savant et Leggings of Arcana, de la quête à Long-Guet (Everlook).
- Les listes de classe utilisent les dernières données du site toutes classes, avec Blackroot Brew et Hot Smoked Bass dans les consommables.
- Druide Équilibre : nouveau bouton Sélénien. Il garde Éclat lunaire et Essaim d'insectes sans jamais les écraser (sauf tôt dans une Éclipse qui finit avant), relance un DoT sous 1,6 seconde, et lance un sort moins cher quand le mana est bas.
- Druide Équilibre : nouveau bouton Ouragan, visé sur le plus grand groupe d'ennemis à portée. Ouragan et le bouton Eau bénite de Nefarian placent leur cercle eux-mêmes (ClassicAPI).
- Druide Équilibre : nouvelle carte Buffs pour le bouton Sélénien : Zandalarian Hero Charm, Juju Flurry, Potion of Quickness, et sous 30 % de mana Tea with Sugar, puis une potion de mana. Boss seulement. « + » ajoute vos propres objets.
- Cartes Buffs : les cartes félin et Équilibre gardent leurs propres choix et leur délai « Commencer après ». Un objet à vous est réutilisé une fois si son buff s'efface pendant le combat.
- Cartes Buffs : un délai « Commencer après » tapé sur une carte ne passe plus à l'autre carte quand vous changez entre Félin et Équilibre avant d'appuyer sur Entrée.
- Druide Restauration : les boutons de soin prennent un rang plus bas sous 30 % de mana hors combats de boss. Nouveau bouton Dissipation : malédictions et poisons, vous d'abord, puis les tanks, puis le groupe, à 30 mètres.
- Les boutons du druide marchent quand vous vous connectez pendant un combat (plus d'erreurs « attempt to call global »).
- Dots : la liste se vide à la mort, au retour, dans une nouvelle zone ou après un écran de chargement. Un monstre mort ou sorti du combat (laissé derrière, réinitialisé) quitte la liste tout de suite, même s'il reste du temps sur votre débuff.
- Dots : la fenêtre ne clignote plus en raid et n'affiche plus de lignes de monstres d'anciens combats avec des minuteurs figés. Elle s'ouvre seulement quand un monstre porte un de vos débuffs.
- Journaux : la position des boss est de nouveau enregistrée. Elle manquait depuis la 6.2.0 republiée le 12 décembre.
- Les listes d'équipement utilisent les dernières données des deux sites, avec Drape of Nordrassil pour Équilibre. La compétence d'arme des objets suit maintenant les stats du site, donc Flawless Arcanite Rifle n'a plus un score trop haut pour les guerriers.
- Haki est retiré pour l'instant, le temps d'être retravaillé.

## 6.2.2 (16 Dec 2026)

**English**

- Fights tab has a new layout: the left list picks what you see (All, Bosses, Trash, then each boss with its wipes), with Players and Pulls views. Click a header to sort.
- Fights: your damage in the left list, the title and Pulls is the same number as your Players row.
- Fights: a "Show dummy tests" switch at the bottom of the log list. Off by default.
- Dots: debuffs with no target, like Demoralizing Roar, Thunder Clap and Frost Nova, now show as yours on every enemy they hit.
- Gear: the New loot card shows only the newest loot your class can wear, that you still own and that beats what you wear. Grey and white items no longer fill the loot memory.
- Utility: Mount speed gear and Gathering gear each have their own card with On/Off.
- The Snowball world boss (Winter Veil Vale) starts a world boss log, like Kazzak.
- Logs: fight summaries are written to the log file again for players without the aux add-on.
- Damage meter: drag its edges or corners to resize it. Wider bars, and the height sets how many players show. Threat: drag its sides or corners to change the width. Both remember their size.
- Fixed an error with TurtleMail. Distance checks are safer and no longer cause errors on loading screens.
- Settings opens and works in combat. The In combat tag uses the same red as the window outline.
- Class lists use the newest All classes data. Elemental Shaman has new weights measured from the game, so its scores change.
- New setup page: it opens the first time you open OctoGear after each new version, and shows gear, consumables, macros and the small windows for your spec. Open it again with /og setup.
- Gear: a Suggested button shows the best set for your spec, worked out like the site's Optimizer (hit up to the cap, set bonuses, weapons as a set). Its rows look like Swap now: click one to open it in Atlas, hover it to see the item, Shift + Click to link it. Back returns to the normal tab.
- Item tooltips open at the mouse, so the icon and the name show them in the same place.
- New installs start with Meter, Threat, Dots and Haki off. New characters start with both Utility macros off. Your current settings do not change.
- Shaman Tank has new weights from the All classes site.
- Fights: pets count for their owner (a warlock with her Felguard now shows the same damage as the meter). Damage to your own pet or to group members, like Power Overwhelming or a mind-controlled player, no longer counts.
- One fight time for the whole group: a fight starts when the first player in your group enters combat and ends when the last one leaves it. The meter and the Fights tab use this same time, so they show the same DPS. Older logs get the group time from their record the first time you open them in Fights.
- Gear score counts the enchants you wear, like the site.
- Dual wield: hit above the cap still counts for Rogues, and for Warriors with a one-hand weapon in the off-hand, like the site.
- Hunter: ranged specs value weapon skill (0.2 × Hit), Surefooted counts for melee Survival with an off-hand weapon, and melee Survival has its own consumables.
- Idols, Librams and Totems now have scores.
- Priest, Mage and Warlock: wands are in the Ranged slot.
- Holy and Discipline Priest and Holy Paladin have new healer weights from the All classes site: mana stats and haste count 0, so their scores change.
- Druid lists use the newest main site data.
- Warlock: the spec menu lists Demonology and Destruction twice, with the site's Shadow set (default) or Fire set, for example "Destruction · Fire". Gear score, Swap now, Upgrades and Suggested use the set you pick.
- Kara 10 logs are saved under its official name, Lower Karazhan Halls. Older logs still show as Kara 10.

**Français**

- Nouvelle mise en page de l'onglet Combats : la liste de gauche choisit ce que vous voyez (Tout, Boss, Trash, puis chaque boss avec ses wipes), avec les vues Joueurs et Combats. Cliquez sur un en-tête pour trier.
- Combats : vos dégâts dans la liste de gauche, dans le titre et dans la vue des combats sont le même nombre que votre ligne dans Joueurs.
- Combats : un bouton « Voir les tests sur mannequin » en bas de la liste des journaux. Désactivé par défaut.
- Dots : les affaiblissements sans cible, comme Cri démoralisant, Coup de tonnerre et Nova de givre, s'affichent maintenant comme les vôtres sur chaque ennemi touché.
- Équipement : la carte Nouveau butin montre seulement le butin le plus récent que votre classe peut porter, que vous avez encore et qui est meilleur que ce que vous portez. Les objets gris et blancs ne remplissent plus la mémoire du butin.
- Utilitaire : Équipement de vitesse de monture et Équipement de récolte ont chacun leur carte avec Oui/Non.
- Le boss mondial Snowball (Winter Veil Vale) lance un journal de boss mondial, comme Kazzak.
- Journaux : les résumés de combat sont de nouveau écrits dans le fichier du journal pour les joueurs sans l'add-on aux.
- Compteur de dégâts : faites glisser ses bords ou ses coins pour le redimensionner. Barres plus larges, et la hauteur choisit le nombre de joueurs affichés. Menace : faites glisser ses côtés ou ses coins pour changer la largeur. Les deux gardent leur taille.
- Erreur avec TurtleMail corrigée. Les mesures de distance sont plus sûres et ne font plus d'erreurs pendant les écrans de chargement.
- Les Options s'ouvrent et marchent en combat. L'étiquette En combat utilise le même rouge que le contour de la fenêtre.
- Les listes de classe utilisent les dernières données All classes. Le Chaman Élémentaire a de nouveaux poids mesurés en jeu, donc ses scores changent.
- Nouvelle page de réglage : elle s'ouvre la première fois que vous ouvrez OctoGear après chaque nouvelle version, et montre l'équipement, les consommables, les macros et les petites fenêtres pour votre spé. Rouvrez-la avec /og setup.
- Équipement : un bouton Suggéré montre le meilleur ensemble pour votre spé, calculé comme l'Optimiseur du site (toucher jusqu'au plafond, bonus d'ensemble, armes ensemble). Ses lignes ressemblent à À changer : cliquez pour l'ouvrir dans Atlas, survolez pour voir l'objet, Maj + clic pour le lier. Retour ramène à l'onglet normal.
- Les infobulles des objets s'ouvrent à la souris, donc l'icône et le nom les montrent au même endroit.
- Les nouvelles installations commencent avec Meter, Threat, Dots et Haki désactivés. Les nouveaux personnages commencent avec les deux macros utilitaires désactivées. Vos réglages actuels ne changent pas.
- Chaman Tank a de nouveaux poids venant du site All classes.
- Combats : les familiers comptent pour leur maître (une démoniste avec son gangregarde montre maintenant les mêmes dégâts que le compteur). Les dégâts sur votre propre familier ou sur les membres du groupe, comme Puissance accablante ou un joueur contrôlé, ne comptent plus.
- Un seul temps de combat pour tout le groupe : un combat commence quand le premier joueur du groupe entre en combat et finit quand le dernier en sort. Le compteur et l'onglet Combats utilisent ce même temps, donc ils montrent le même DPS. Les anciens journaux reçoivent le temps du groupe depuis leur enregistrement la première fois que vous les ouvrez dans Combats.
- Le score d'équipement compte les enchantements que vous portez, comme le site.
- Deux armes : le toucher au-dessus du plafond compte encore pour les Voleurs, et pour les Guerriers avec une arme à une main en main gauche, comme le site.
- Chasseur : les spés à distance comptent la compétence d'arme (0,2 × toucher), Pied sûr compte pour Survie (mêlée) avec une arme en main gauche, et Survie (mêlée) a ses propres consommables.
- Les Idoles, Librams et Totems ont maintenant un score.
- Prêtre, Mage et Démoniste : les baguettes sont dans l'emplacement À distance.
- Prêtre Sacré et Discipline et Paladin Sacré ont de nouveaux poids de soigneur venant du site All classes : les stats de mana et la hâte comptent 0, donc leurs scores changent.
- Les listes Druide utilisent les dernières données du site principal.
- Démoniste : le menu des spés montre Démonologie et Destruction deux fois, avec l'ensemble Ombre du site (par défaut) ou l'ensemble Feu, par exemple « Destruction · Feu ». Le score d'équipement, À changer, Améliorations et Suggéré utilisent l'ensemble choisi.
- Les journaux de Kara 10 sont enregistrés sous son nom officiel, Lower Karazhan Halls. Les anciens journaux s'affichent toujours comme Kara 10.

## 6.2.1 (12 Dec 2026)

**English**

- New Gathering gear macro (Macros › Utility): puts on your herbalism, mining or skinning gear when you start gathering, and your normal gear back after the loot. No key needed. English game client only.
- Smoother fights: Meter, Haki and Dots do about 40% less work per second (Dots redraws only what changed). Meter totals are exactly the same.
- Fewer memory clean-ups land in a fight: when one is coming soon, it runs 2 seconds after the fight ends.
- Logs now save the longest frame and slow frames every 5 seconds, to find short freezes.

**Français**

- Nouvelle macro Équipement de récolte (Macros › Utilitaire) : met votre équipement d'herboristerie, de minage ou de dépeçage quand vous commencez à récolter, et remet le normal après le butin. Pas besoin de touche. Client du jeu en anglais seulement.
- Combats plus fluides : Meter, Haki et Dots font environ 40 % de travail en moins par seconde (Dots ne redessine que ce qui change). Les totaux du Meter sont exactement les mêmes.
- Moins de nettoyages de mémoire en plein combat : quand l'un approche, il se fait 2 secondes après la fin du combat.
- Les journaux enregistrent maintenant l'image la plus longue et les images lentes toutes les 5 secondes, pour trouver les petits gels.

## 6.2.0 (12 Dec 2026)

**English**

- New Meter window: damage and healing of you and your group while you fight. The person icon picks Everyone, My group or Only me. Pets and totems count for their owner. Clear sits at the bottom right, and a report in chat starts with "Damage:".
- New Threat window: server threat on your target, sorted by how close each player is to pulling aggro, with player bars in class colours (Settings › Threat › Class colours off brings back the yellow to red heat colours).
- New Dots window: your damage over time spells on each enemy. Timers the game never applied are dropped, and there's one Faerie Fire per enemy. Icons above health bars are no longer hidden behind other bars.
- New Haki (Settings › Haki): a helper that works out the boss's next swing, when a cast finishes, time to kill and who runs out of mana first. Macros and other add-ons can ask it; "Show on screen" puts it on screen in four short lines. /og haki shows what it knows.
- The windows are named Meter, Threat and Dots. Fights has a Live button for the meter, and its title row shows Summary, Players and Timeline.
- Fights › All players has Interrupts and Dispels columns.
- In combat the window outline is a stronger red.
- Settings page reworked.
- Battlegrounds: every match gets its own log (OctoGear_<date>_<Battleground>_<Who>.txt), even after a log started by hand. The match's final scoreboard is saved at the end.
- Logs save your frame rate and add-on memory every 5 seconds, to find what slows the game in big fights.
- /og log now says in chat that recording started, or since when it's already on.
- Classes: items not out on Octo WoW yet are gone from every list (AQ, Naxxramas, Tower of Karazhan, Atiesh and more).
- Classes: healer and caster lists now show exactly the All classes site's scores (before, Atiesh showed at the top for priests).
- New weights: Holy and Discipline Priest, Frost Mage, Elemental Shaman, Holy Paladin (measured from raid logs).
- Survival hunters with Lacerate get the melee Survival set; every other Survival hunter gets the bow set.
- Items with weapon skill (like +Swords) count it in the gear lists for your weapon type, as on the site.
- Settings for Meter, Threat, Dots and Haki are now in French too.
- Less lag: Meter, Dots and fight recording make far less work for the game's memory clean-up (fewer short freezes in fights).
- Meter, Threat, Dots and Haki each have an On switch in Settings. Off stops all their work at once, no reload needed.
- Health bars show up to 41 yards again by default (your number is reset once), and the Range box goes up to 60 yards.
- Your base stats are saved with your gear, for the site's Character sheet.

**Français**

- Nouvelle fenêtre Meter : dégâts et soins de toi et de ton groupe pendant le combat. L'icône personnage choisit Tout le monde, Mon groupe ou Moi seul. Les familiers et totems comptent pour leur maître. Effacer est en bas à droite, et un rapport dans le chat commence par « Damage: ».
- Nouvelle fenêtre Threat : la menace du serveur sur ta cible, triée selon qui est le plus près de prendre l'aggro, barres des joueurs aux couleurs de classe (Options › Threat › Couleurs de classe désactivé remet les couleurs du jaune au rouge).
- Nouvelle fenêtre Dots : tes sorts de dégâts sur la durée sur chaque ennemi. Les timers jamais appliqués par le jeu disparaissent, et un seul Lucioles par ennemi. Les icônes au-dessus des barres de vie ne sont plus cachées derrière les autres barres.
- Nouveau Haki (Options › Haki) : une aide qui calcule le prochain coup du boss, la fin d'un sort, le temps avant la mort et qui tombe à court de mana en premier. Les macros et autres add-ons peuvent l'interroger ; « Afficher à l'écran » l'affiche en quatre lignes courtes. /og haki montre ce qu'il sait.
- Les fenêtres s'appellent Meter, Threat et Dots. Combats a un bouton Live pour le meter, et sa ligne de titre affiche Résumé, Joueurs et Chronologie.
- Combats › Tous les joueurs a les colonnes Interruptions et Dissipations.
- En combat, le contour de la fenêtre est d'un rouge plus vif.
- Page Réglages refaite.
- Champs de bataille : chaque partie a son propre journal (OctoGear_<date>_<Champ de bataille>_<Qui>.txt), même après un journal lancé à la main. Le tableau des scores final est enregistré à la fin.
- Les journaux enregistrent tes images par seconde et la mémoire des add-ons toutes les 5 secondes, pour trouver ce qui ralentit le jeu dans les grands combats.
- /og log dit maintenant dans le chat que l'enregistrement a commencé, ou depuis quand il tourne.
- Classes : les objets pas encore sortis sur Octo WoW ont disparu de toutes les listes (AQ, Naxxramas, Tour de Karazhan, Atiesh et d'autres).
- Classes : les listes des soigneurs et lanceurs de sorts affichent exactement les scores du site Toutes les classes (avant, Atiesh était en tête pour les prêtres).
- Nouveaux poids : Prêtre Sacré et Discipline, Mage Givre, Chaman Élémentaire, Paladin Sacré (mesurés sur des journaux de raid).
- Les chasseurs Survie avec Lacération ont l'équipement Survie mêlée ; les autres chasseurs Survie ont l'équipement arc.
- Les objets avec compétence d'arme (comme +Épées) la comptent dans les listes d'équipement pour ton type d'arme, comme sur le site.
- Les options de Meter, Threat, Dots et Haki sont maintenant aussi en français.
- Moins de lag : Meter, Dots et l'enregistrement des combats demandent beaucoup moins de nettoyage de mémoire au jeu (moins de petits gels en combat).
- Meter, Threat, Dots et Haki ont chacun un interrupteur Activé dans les Options. Désactivé arrête tout leur travail tout de suite, sans recharger.
- Les barres de vie s'affichent de nouveau jusqu'à 41 mètres par défaut (ton réglage est remis une fois), et la case Portée va jusqu'à 60 mètres.
- Tes caractéristiques de base sont enregistrées avec ton équipement, pour la fiche Personnage du site.

## 6.1.9 (10 Dec 2026)

**English**

- Macros: each card has "Off casts". Pick the plain ability the button casts when the macro is off; its icon and cooldown show on your bar.
- Buffs card: an icon per buff, and "+" adds your own damage buffs from your bags.
- Buffs fire only on dungeon and raid bosses, and an item is used only when its buff isn't already on you.
- The Buffs line is gone from the Fights Tip and from chat.
- Fights: Highlights, Totals and Tip in the Summary look cleaner, and the Tip shows in full.
- Karazhan 10 is saved and shown as Lower Karazhan Halls, not Kara 40.
- Logs: entering a raid ends a log you started by hand and starts the raid's own. /og stop finds the live log.
- Training dummies are never bosses, and /og dummy is gone. A consumable counts once per use.
- In combat the window's outline turns red with an "In combat" tag. Opening it in combat says so in chat.
- Gear: weapon damage per second now counts (1 DPS = 14 attack power, off hand 7).
- Class weights updated from the All classes site (Mage, Shadow Priest, Elemental, Hunter, Shaman, Paladin).
- Data refreshed to the sites of 10 Dec.

**Français**

- Macros : chaque carte a « Sur Non, lance ». Choisis la technique simple que le bouton lance quand la macro est sur Non ; son icône et son temps de recharge s'affichent sur ta barre.
- Carte Buffs : une icône par buff, et « + » ajoute tes propres buffs de dégâts depuis tes sacs.
- Les buffs partent seulement sur les boss de donjon et de raid, et un objet n'est utilisé que si son buff n'est pas déjà sur toi.
- La ligne Buffs a disparu de l'Astuce des Combats et du chat.
- Combats : Points forts, Totaux et Astuce du Résumé sont plus clairs, et l'Astuce s'affiche en entier.
- Karazhan 10 est enregistré et affiché comme Lower Karazhan Halls, plus comme Kara 40.
- Journaux : entrer dans un raid termine un journal lancé à la main et démarre celui du raid. /og stop trouve le journal en cours.
- Les mannequins d'entraînement ne sont jamais des boss, et /og dummy n'existe plus. Un consommable compte une fois par utilisation.
- En combat, le contour de la fenêtre devient rouge avec un tag « En combat ». L'ouvrir en combat le dit dans le chat.
- Équipement : les dégâts par seconde des armes comptent maintenant (1 DPS = 14 puissance d'attaque, main gauche 7).
- Poids des classes mis à jour depuis le site Toutes les classes (Mage, Prêtre Ombre, Élémentaire, Chasseur, Chaman, Paladin).
- Données rafraîchies depuis les sites du 10 déc.

## 6.1.8 (10 Dec 2026)

**English**

- New Macros tab: the site's macros run from OctoGear, no SuperMacro paste needed.
- Macros: sub-tabs Macros, Bosses and Utility, and a "Make macro" button that puts the macro on your cursor.
- After a boss kill, one chat line shows the buffs you used or missed.
- Mount speed gear no longer swaps on Tiger's Fury, and no consumables are used on training dummies.
- The add-on is now in French too. Pick the language in Settings.
- Gear opens with your last result and loads in steps, without freezing the game.
- Gear: the title bar shows "Updating gear… N%" while it works, and it now finishes with pfUI.
- Gear: a gray "Optional" tag marks items that help only in some cases, like the Lion Horn of Stormwind.
- Enchants: enchants you already have are read right.
- Timeline: healers show HPS, and hits on the whole raid no longer show as your casts.
- /og report now catches errors that other add-ons print in chat.
- Hunters: haste is worth less with a fast ranged weapon, same as the All classes site.
- Shorter, clearer texts everywhere.
- Gear and class data updated from the sites.

**Français**

- Nouvel onglet Macros : les macros du site tournent dans OctoGear, plus besoin de coller dans SuperMacro.
- Macros : sous-onglets Macros, Boss et Utilitaire, et un bouton « Créer la macro » qui la met sur ton curseur.
- Après un boss tué, une ligne dans le chat montre les buffs utilisés ou manqués.
- L'équipement de vitesse de monture ne se met plus avec Fureur du tigre, et aucun consommable n'est utilisé sur les mannequins.
- L'add-on existe maintenant en français. Choisis la langue dans Options.
- L'onglet Équipement s'ouvre avec ton dernier résultat et se charge par étapes, sans figer le jeu.
- Équipement : la barre de titre montre « Mise à jour de l'équipement… N % » pendant le calcul, et il finit maintenant avec pfUI.
- Équipement : un tag gris « Optionnel » marque les objets utiles seulement dans certains cas, comme The Lion Horn of Stormwind.
- Enchantements : ceux que tu as déjà sont bien lus.
- Chronologie : les soigneurs ont leurs HPS, et les coups sur tout le raid ne s'affichent plus comme tes sorts.
- /og report attrape maintenant les erreurs que d'autres add-ons écrivent dans le chat.
- Chasseurs : la hâte vaut moins avec une arme à distance rapide, comme sur le site Toutes les classes.
- Des textes plus courts et plus clairs partout.
- Données d'équipement et de classes mises à jour depuis les sites.

## 6.1.7 (6 Dec 2026)

**English**

- Long lists like "Add player" now have a search box and scroll.
- Consumables: "Best" now picks what is best for you, like the site.
- Timeline: each line shows the player's name and DPS. Hover a name or a chip to highlight that line.
- The strip under the minimap now only pops up for 10 seconds when something new happens (recording, pause, upload, new version, item scan). Turn it off in Settings to get chat lines instead.
- Fixed missing icons on the Consumables tab.
- Fights: long names in Highlights, titles and lists end in "…" and show in full on hover.
- Highlights follow the site: On bosses counts the whole log, Deaths shows only when you died.
- Fights: pulls where you died have a small red mark, and a line under the filters counts the deaths in hidden pulls.
- Buffs like Leader of the Pack, Inspiration and Tricks of the Trade now show their icons.
- Fights: Casts and Damage by target have "N more" and "Show less" and scroll with the mouse wheel; Consumables always stays in view.
- If the OctoGear window fails to load, the minimap button and /og say so once instead of showing an error on every click.
- Hunters: Spirit of Zanza is no longer marked Best, and Swiftness of Zanza is listed as an option.
- Consumables now show their icons on a fresh install, before the game has loaded the items.
- /og stop now stops the recording and the item scan, and says in chat what it stopped.
- Gear and consumable data updated from the site.

**Français**

- Les longues listes comme « Add player » ont maintenant une recherche et défilent.
- Consommables : « Best » choisit maintenant ce qui est le mieux pour vous, comme sur le site.
- Chronologie : chaque ligne montre le nom du joueur et ses DPS. Survolez un nom ou une pastille pour mettre cette ligne en avant.
- La barre sous la minicarte n'apparaît plus que 10 secondes quand il se passe quelque chose de nouveau (enregistrement, pause, envoi, nouvelle version, scan des objets). Coupez-la dans Settings pour avoir des lignes dans le chat à la place.
- Icônes manquantes corrigées dans l'onglet Consommables.
- Combats : les noms longs dans Highlights, les titres et les listes finissent par « … » et s'affichent en entier au survol.
- Highlights suit le site : On bosses compte tout le journal, Deaths n'apparaît que si vous êtes mort.
- Combats : les combats où vous êtes mort ont une petite marque rouge, et une ligne sous les filtres compte les morts dans les combats masqués.
- Les buffs comme Leader of the Pack, Inspiration et Tricks of the Trade affichent maintenant leur icône.
- Combats : Casts et Damage by target ont « N more » et « Show less » et défilent à la molette ; Consumables reste toujours visible.
- Si la fenêtre OctoGear ne se charge pas, le bouton de la minicarte et /og le disent une fois au lieu d'afficher une erreur à chaque clic.
- Chasseurs : Spirit of Zanza n'est plus marqué Best, et Swiftness of Zanza apparaît comme option.
- Les consommables affichent maintenant leur icône sur une installation neuve, avant que le jeu ait chargé les objets.
- /og stop arrête maintenant l'enregistrement et le scan des objets, et dit dans le chat ce qu'il a arrêté.
- Données d'équipement et de consommables mises à jour depuis le site.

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
