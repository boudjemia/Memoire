# Modèle de mémoire — Université de Béjaïa

Modèle LaTeX pour les mémoires de fin d'études en Génie Logiciel de l'Université
Abderrahmane Mira de Béjaïa. Page de garde, tables, abréviations, bibliographie et
annexes sont prêtes : il reste à rédiger.

![Aperçu : page de garde, table des matières, ouverture de chapitre et page de texte](.github/apercu.png)

Voir le résultat complet : [memoire.pdf](memoire.pdf).

## Sommaire

1. [Récupérer le modèle](#étape-1--récupérer-le-modèle)
2. [Produire un premier PDF](#étape-2--produire-un-premier-pdf)
3. [Remplir la page de garde](#étape-3--remplir-la-page-de-garde)
4. [Rédiger les chapitres](#étape-4--rédiger-les-chapitres)
5. [Insérer images, tableaux et code](#étape-5--insérer-images-tableaux-et-code)
6. [Citer ses sources](#étape-6--citer-ses-sources)
7. [Gérer les abréviations](#étape-7--gérer-les-abréviations)
8. [Ajouter ou retirer un chapitre](#étape-8--ajouter-ou-retirer-un-chapitre)
9. [Écrire le résumé](#étape-9--écrire-le-résumé)
10. [Préparer la version finale](#étape-10--préparer-la-version-finale)

En cas de blocage : [problèmes fréquents](#problèmes-fréquents).

## Étape 1 — Récupérer le modèle

Téléchargez
[l'archive ZIP](https://github.com/boudjemia/Memoire/archive/refs/heads/master.zip),
ou clonez le dépôt :

```sh
git clone https://github.com/boudjemia/Memoire.git
cd Memoire
```

## Étape 2 — Produire un premier PDF

Compilez le modèle sans rien modifier. Vous saurez ainsi que votre installation
fonctionne avant de commencer à écrire. Choisissez **une** des deux méthodes.

### Méthode A : en ligne avec Overleaf (rien à installer)

1. Créez un compte sur [Overleaf](https://www.overleaf.com).
2. Cliquez sur **New project**, puis **Existing project (.zip)**.
3. Déposez l'archive ZIP de l'étape 1.
4. Cliquez sur **Recompile** : le PDF s'affiche à droite.

Si rien ne s'affiche, vérifiez dans les réglages du projet que le document principal
est `memoire.tex` et le compilateur `pdfLaTeX`. Si tous les fichiers sont rangés dans
un dossier `Memoire-master`, déplacez-les à la racine du projet.

### Méthode B : sur votre ordinateur

1. Installez une distribution LaTeX complète, de 2021 ou plus récente :

   | Système | À installer |
   | --- | --- |
   | Windows | [TeX Live](https://tug.org/texlive/windows.html), ou [MiKTeX](https://miktex.org) avec [Strawberry Perl](https://strawberryperl.com) |
   | macOS | [MacTeX](https://tug.org/mactex/) |
   | Ubuntu, Debian | `sudo apt install texlive-full` |

2. Ouvrez un terminal dans le dossier du modèle et lancez :

   ```sh
   latexmk
   ```

3. Ouvrez `memoire.pdf`.

`latexmk` enchaîne LaTeX, la bibliographie et l'index dans le bon ordre. Deux autres
commandes servent au quotidien :

```sh
latexmk -pvc     # recompile à chaque enregistrement (Ctrl+C pour arrêter)
latexmk -c       # supprime les fichiers intermédiaires, garde le PDF
```

<details>
<summary>Compiler depuis VS Code ou TeXstudio</summary>

**VS Code.** Ouvrez le dossier du modèle et acceptez l'extension *LaTeX Workshop*
proposée. Le PDF est recompilé à chaque enregistrement.

**TeXstudio.** Dans *Options → Configurer TeXstudio → Production*, réglez
*Compilation par défaut* sur *Latexmk*. Ouvrez `memoire.tex`, puis appuyez sur F5.

</details>

## Étape 3 — Remplir la page de garde

Ouvrez [`informations.tex`](informations.tex) et remplacez les valeurs entre
accolades :

```latex
\titre{Conception d'une application de gestion des stocks}

\auteur{Amina}{Exemple}
\auteur{Karim}{Exemple}

\promotion{2026--2027}

\membrejury{Président}{Dr Prénom \textsc{Nom}}{M.C.A}{U. A/Mira Béjaïa}
```

- Une ligne `\auteur` par étudiant, une ligne `\membrejury` par membre du jury :
  ajoutez-en ou supprimez-en librement.
- Ces valeurs servent aussi au résumé et aux propriétés du PDF.

Recompilez pour vérifier la page de garde.

## Étape 4 — Rédiger les chapitres

Remplacez le texte d'exemple dans chaque fichier :

| Partie | Fichier |
| --- | --- |
| Remerciements | `Remerciement/remerciement.tex` |
| Introduction générale | `Introduction/introduction.tex` |
| 1. Présentation de l'organisme d'accueil | `Chapitre1/chap1.tex` |
| 2. Étude de l'existant | `Chapitre2/chap2.tex` |
| 3. Conception et réalisation | `Chapitre3/chap3.tex` |
| 4. Implémentation | `Chapitre4/chap4.tex` |
| Conclusion générale | `Conclusion/conclusion.tex` |
| Annexes | `Annexes/annexe.tex` |

La structure d'un chapitre :

```latex
\chapter{Titre du chapitre}
\label{chap:mon-chapitre}

\section{Une section}
Un paragraphe.

Une ligne vide commence un nouveau paragraphe.

\subsection{Une sous-section}
\begin{itemize}
  \item Un élément de liste.
\end{itemize}
```

Les encadrés gris « Conseil » expliquent ce que le jury attend dans chaque partie.
Supprimez-les au fil de la rédaction, de `\begin{conseil}` à `\end{conseil}`.

Pour aller plus vite sur un long mémoire, ne compilez que le chapitre en cours : dans
`memoire.tex`, retirez le `%` devant `\includeonly{Chapitre2/chap2}`. Remettez-le avant
la version finale.

## Étape 5 — Insérer images, tableaux et code

**Image.** Déposez le fichier (`.png`, `.jpg` ou `.pdf`) dans `Images/`, puis :

```latex
La \autoref{fig:accueil} présente l'écran d'accueil.

\begin{figure}[htbp]
  \centering
  \includegraphics[width=.8\linewidth]{ecran-accueil}
  \caption{Écran d'accueil}
  \label{fig:accueil}
\end{figure}
```

**Tableau.**

```latex
\begin{table}[htbp]
  \centering\sffamily\small
  \caption{Comparaison des solutions}
  \label{tab:solutions}
  \begin{tabular}{lcc}
    \toprule
    Critère & Solution A & Solution B \\
    \midrule
    Accès à distance & Oui & Non \\
    \bottomrule
  \end{tabular}
\end{table}
```

**Code source.**

```latex
\begin{lstlisting}[language=Java,caption={Addition},label={lst:addition}]
int addition(int a, int b) {
    return a + b;  // les accents sont acceptés
}
\end{lstlisting}
```

`\autoref{...}` écrit le mot et le numéro (« figure 4.1 », « tableau 2.1 ») et les met
à jour tout seul. Les tables des figures et des tableaux se remplissent aussi
automatiquement. D'autres exemples (schéma, équation) figurent dans les chapitres 1
et 3.

## Étape 6 — Citer ses sources

1. Ajoutez la référence dans `Biblio/bibliographie.bib`. Le fichier contient un
   exemple par type : livre, article, conférence, thèse, norme et page web.

   ```bibtex
   @book{dupont2024,
     author    = {Dupont, Jeanne and Martin, Paul},
     title     = {Titre du livre},
     publisher = {Éditeur},
     year      = {2024},
   }
   ```

2. Citez-la dans le texte avec sa clé :

   ```latex
   Cette méthode est décrite dans~\cite{dupont2024}.
   ```

Seules les références citées apparaissent dans la bibliographie. Google Scholar et
Zotero exportent directement ce format : inutile de tout saisir à la main.

## Étape 7 — Gérer les abréviations

1. Déclarez l'abréviation dans `Abreviations/abreviations.tex` :

   ```latex
   \DeclareAcronym{http}{
     short = HTTP,
     long  = protocole de transfert hypertexte,
   }
   ```

2. Employez `\ac{http}` dans le texte. La première fois, le PDF affiche « protocole de
   transfert hypertexte (HTTP) », ensuite seulement « HTTP ».

La liste des abréviations est générée à partir de celles que vous utilisez.

## Étape 8 — Ajouter ou retirer un chapitre

Pour **ajouter** un chapitre :

1. Créez `Chapitre5/chap5.tex`, qui commence par `\chapter{Titre}`.
2. Ajoutez cette ligne dans `memoire.tex`, à l'endroit voulu :

   ```latex
   \include{Chapitre5/chap5}
   ```

Pour en **retirer** un, supprimez sa ligne `\include`, ainsi que les renvois
`\autoref` qui le citent. La numérotation et la table des matières suivent.

## Étape 9 — Écrire le résumé

Écrivez le résumé en français et en anglais dans `Resume/resume.tex`. Les mots-clés se
règlent dans `informations.tex`, avec `\motscles` et `\keywords`.

## Étape 10 — Préparer la version finale

1. Choisissez les options dans la première commande de `memoire.tex`, par exemple :

   ```latex
   \documentclass[12pt,rectoverso,sansconseils]{memoire-ub}
   ```

   | Option | Effet |
   | --- | --- |
   | *(aucune)* | Impression au recto, marge de reliure de 3 cm |
   | `rectoverso` | Impression recto verso, chapitres sur les pages de droite |
   | `ecran` | Marges symétriques, pour un PDF non relié |
   | `compact` | Le texte suit directement le titre du chapitre |
   | `index` | Ajoute un index : marquez les mots avec `\index{mot}` |
   | `sansconseils` | Masque tous les encadrés « Conseil » restants |

2. Recompilez depuis zéro :

   ```sh
   latexmk -C && latexmk
   ```

3. Relisez le PDF et cherchez-y `??` : ce signe marque un renvoi introuvable. Une
   citation introuvable affiche sa clé en gras entre crochets.

## Problèmes fréquents

| Symptôme | Solution |
| --- | --- |
| `Il manque \promotion{...} dans informations.tex` | Une information obligatoire a été supprimée : remettez la ligne indiquée. |
| `File '….sty' not found` | L'installation LaTeX est incomplète : installez la version complète (étape 2). |
| `Missing $ inserted`, `Misplaced alignment tab` ou `You can't use macro parameter character #` | Un caractère spécial est écrit tel quel. Écrivez `\_`, `\&` et `\#`. |
| La fin d'une ligne disparaît du PDF | `%` commence un commentaire. Écrivez `\%`. |
| `File ended while scanning` | Une accolade `{` n'est pas fermée. La ligne de `memoire.tex` indiquée par le message donne le chapitre en cause. |
| `??` à la place d'un numéro | Le nom dans `\autoref{...}` ne correspond à aucun `\label{...}`. |
| Une source manque dans la bibliographie | Elle n'est pas citée avec `\cite`, ou la clé est mal orthographiée. |
| Une image apparaît plus loin que prévu | C'est normal : LaTeX évite les blancs. Remplacez `[htbp]` par `[H]` pour l'imposer. |
| L'erreur persiste après correction | Lancez `latexmk -C`, puis `latexmk`. |

Le message d'erreur complet se trouve dans `memoire.log`, sur la ligne qui commence
par un nom de fichier et un numéro de ligne.

## Adapter le modèle à une autre université

1. Modifiez l'établissement et le logo dans `informations.tex`.
2. Modifiez l'en-tête officiel dans `pagedegarde/Pagedegarde.tex`.
3. Changez la couleur `UBbleu` dans `memoire-ub.cls`, qui contient toute la mise en
   forme.

## Contribuer

Avant d'ouvrir une *pull request*, lancez `.github/verifier.sh`. Le script compile le
modèle avec chaque option et signale les erreurs, les renvois introuvables et les
débordements. GitHub refait cette vérification à chaque *pull request*.

Les fichiers intermédiaires (`.aux`, `.log`, `.toc`…) sont ignorés par Git. Seul
`memoire.pdf` est versionné, comme aperçu.

## Licence

[GNU GPL v3](LICENSE). Le logo appartient à l'Université de Béjaïa.
