# Points de vigilance RGPD

Ce document recense toutes les données évoquées pour Humiam qui relèvent du RGPD, même si elles ne sont pas exploitées dans le projet data : elles pourraient l'être un jour.

Chaque point est un avertissement à traiter lors de la conception (registre des traitements, base légale, durée de conservation, procédures de tri et de suppression).

## Gouvernance et conformité

> [!WARNING]
> **DPO** : sa désignation est obligatoire (article 37), car le suivi des utilisateurs (activité, recommandations) constitue un suivi régulier et systématique à grande échelle. S'il cumule cette fonction avec celle de juriste, son indépendance doit être préservée.

> [!WARNING]
> **Analyse d'impact (AIPD)** : probablement obligatoire, en raison du profilage à grande échelle et des données sensibles pouvant être déduites de l'activité.

> [!WARNING]
> **Bases légales et durées de conservation** : à définir pour chaque traitement, notamment le sort des comptes inactifs.

> [!WARNING]
> **Sous-traitants** : l'hébergeur cloud, le prestataire de paiement et tout autre prestataire traitant des données personnelles doivent être encadrés par un contrat (article 28).

## Recueil du besoin

> [!WARNING]
> **Notes d'entretien** : les réponses aux grilles d'entretien, rattachées au nom ou au rôle d'un salarié, sont des données personnelles. Les personnes interrogées doivent être informées en ouverture d'entretien (finalité, durée de conservation, destinataires, droit de refus) ; les comptes rendus diffusés gagnent à être pseudonymisés. En entretien de groupe, les propos de chacun sont entendus par ses collègues : la confidentialité ne peut être promise qu'à l'égard des personnes extérieures au groupe.

> [!WARNING]
> **Besoins d'adaptation des personnes interrogées** : recueillir les besoins d'adaptation d'un salarié pour un entretien (accessibilité de la salle, supports, sous-titrage) peut révéler une situation de handicap, donc une donnée de santé (article 9). La demande doit rester facultative et individuelle, jamais posée en groupe, et seule l'adaptation nécessaire est consignée, sans sa cause. L'information n'est pas conservée au-delà de l'organisation de l'entretien.

> [!WARNING]
> **Documents remis après les entretiens** : une capture d'écran, un tableur de suivi ou un bilan transmis par un exploitant peut contenir des données personnelles (pseudos d'internautes, signalements, coordonnées d'annonceurs). Ils sont demandés débarrassés de ces données, ou conservés avec les notes d'entretien et supprimés avec elles.

> [!WARNING]
> **Questionnaire aux bêta-testeurs** : un questionnaire envoyé par les community managers collecte des données personnelles (identité, habitudes culinaires, éventuellement des données de santé ou religieuses au travers des préférences alimentaires). L'outil de collecte est un sous-traitant, la finalité doit être annoncée et les questions limitées au strict nécessaire.

> [!WARNING]
> **Activité des bêta-testeurs collectée avant d'être exploitée** : le MVP enregistre déjà l'activité des bêta-testeurs (connexions, recherches, interactions), alors que les indicateurs qui la justifient ne sont pas encore définis. Le principe de limitation des finalités impose de déterminer et d'annoncer la finalité **avant** la collecte, et la minimisation de ne conserver que ce qu'elle exige. Les bêta-testeurs doivent en être informés, et ce qui a été collecté sans finalité établie doit être réexaminé, voire supprimé, une fois les besoins des exploitants recueillis.

## Plateforme existante

> [!WARNING]
> **Reprise des recettes communautaires** : aucun compte n'est repris, mais les recettes de la plateforme actuelle restent rattachées à leurs auteurs (pseudo, date de publication, éventuelles photos). Leur reprise éventuelle dans la nouvelle plateforme doit être compatible avec la finalité de la collecte initiale, ou faire l'objet d'une information des auteurs. Le sort du lien d'auteur doit être tranché (anonymisation ou maintien), en plus des questions de droit d'auteur sur les contenus. **Décision** : les recettes reprises sont anonymisées et leurs photos ne sont pas reprises. Le texte repris ne doit pas permettre d'identifier l'auteur (nom cité, anecdote personnelle, lieu) : l'anonymisation ne se limite pas au pseudo.

> [!WARNING]
> **Bannières publicitaires de la plateforme actuelle** : les bannières reposent généralement sur des cookies et traceurs publicitaires, souvent déposés par des régies tierces. Ils exigent un consentement préalable, et les régies concernées doivent être identifiées (responsables conjoints ou sous-traitants).

> [!WARNING]
> **Fermeture de la plateforme actuelle** : à la fermeture, les comptes et données personnelles des internautes doivent être supprimés ou anonymisés selon une procédure définie, après information des personnes concernées.

> [!WARNING]
> **Adresses IP dans les statistiques de l'hébergeur** : une adresse IP est une donnée personnelle. Les statistiques de fréquentation fournies par l'hébergeur ne doivent être restituées qu'agrégées, et la durée de conservation des journaux qui les contiennent doit être limitée.

## Hébergement et transferts

> [!WARNING]
> **Ouverture internationale** : lors de l'ouverture hors de l'Union européenne, tout transfert de données personnelles vers un pays tiers (hébergement, prestataires) doit être encadré (décision d'adéquation ou clauses contractuelles types).

## Comptes utilisateurs

> [!WARNING]
> **Mineurs** : en France, un mineur de moins de 15 ans ne peut consentir seul au traitement de ses données ; le consentement de ses parents est requis. L'âge minimal d'inscription et la vérification associée doivent être définis.

> [!WARNING]
> **Pseudo** : un pseudo reste une donnée personnelle dès qu'il permet d'identifier une personne, directement ou par recoupement.

> [!WARNING]
> **Mot de passe** : donnée de sécurité, à ne stocker que sous forme hachée. Ne doit jamais entrer dans les traitements analytiques.

> [!WARNING]
> **Localisation (ville)** : dans une petite commune, la ville associée à un pseudo et à une activité peut suffire à identifier une personne. La granularité doit être justifiée par une finalité (minimisation). Granularité retenue : la ville, justifiée par le ciblage géographique des restaurateurs et par l'évaluation du caractère local des recettes.

> [!WARNING]
> **Préférences alimentaires** : certaines constituent des données sensibles (article 9) :
> * données de santé : allergies, intolérances, maladie cœliaque, régime médical ;
> * convictions religieuses : régime halal, casher, etc.
>
> Leur traitement exige un consentement explicite. Séparer les préférences de goût des contraintes de santé ou religieuses est une mesure de minimisation complémentaire, pas une alternative au consentement.

## Dons et paiements

> [!WARNING]
> **Données de paiement** : traitées par le prestataire de paiement, Humiam ne stocke aucune donnée bancaire. Les références de transaction, montants et dates restent des données personnelles.

> [!WARNING]
> **Statut de donateur et privilège associé** : révèle la situation de contribution d'une personne. Sa visibilité par les autres utilisateurs doit être maîtrisée.

## Publicité

> [!WARNING]
> **Affichage contextuel et ciblage** : afficher une recette sponsorisée parce qu'elle correspond à la recherche en cours est une publicité contextuelle, qui ne repose pas sur un profil. La désactivation de la publicité par l'utilisateur est un choix à respecter dans tous les traitements, mais ce n'est pas en soi un consentement au sens du RGPD.

> [!WARNING]
> **Ciblage publicitaire géographique** : diffuser des recettes sponsorisées en fonction de la localisation de l'utilisateur est un profilage à des fins publicitaires, qui requiert un consentement. Le ciblage publicitaire fondé sur des données sensibles, ou visant des mineurs, est interdit par le règlement européen sur les services numériques (DSA).

> [!WARNING]
> **Clics de redirection** : suivre les clics d'un utilisateur vers le site d'un annonceur est un suivi individuel. Seules des statistiques agrégées doivent être restituées aux annonceurs, et aucun identifiant d'utilisateur ne doit leur être transmis (paramètres d'URL notamment).

> [!WARNING]
> **Contacts des annonceurs** : les coordonnées des restaurateurs et des représentants de marque sont des données personnelles, en particulier lorsqu'il s'agit d'entrepreneurs individuels.

## Contenus publiés

> [!WARNING]
> **Photos et vidéos** : elles peuvent contenir des métadonnées EXIF (géolocalisation, appareil) et montrer des visages ou des lieux privés. Le droit à l'image des personnes représentées, utilisateurs comme salariés, doit être respecté. **Décision** : les photos des utilisateurs, facultatives, ne montrent que le plat, sans élément permettant d'identifier une personne. Cette règle de publication ne dispense pas de supprimer les métadonnées EXIF au dépôt.

> [!WARNING]
> **Signalements et décisions de modération** : une décision de modération est rattachée à l'auteur du contenu, et un signalement à la personne qui l'a émis. Ce sont des données personnelles, au même titre que les sanctions éventuelles sur un compte (avertissement, suspension). L'identité de l'auteur d'un signalement ne doit pas être communiquée à la personne signalée, et la durée de conservation des contenus supprimés et de l'historique des décisions doit être définie, en conciliant preuve en cas de litige et minimisation.

> [!WARNING]
> **Suppression d'un compte et généalogie des recettes** : lorsqu'un auteur supprime son compte, le sort de ses recettes et des variantes créées à partir d'elles par d'autres utilisateurs doit être défini (anonymisation de l'auteur, maintien ou suppression des variantes). La question vaut aussi pour les **sous-recettes** intégrées dans les recettes d'autres utilisateurs, et pour les étapes **partagées** entre une recette et ses variantes : supprimer le contenu partagé casserait les recettes qui en dépendent, ce qui plaide pour l'anonymisation du lien d'auteur plutôt que pour la suppression du contenu. **Décision** : à la suppression du compte, les recettes sont conservées anonymisées et appartiennent à la plateforme (voir [recipe_model.md](recipe_model.md#suppression-et-propriété)). Comme pour la reprise des recettes, l'anonymisation porte aussi sur le texte, qui ne doit pas permettre d'identifier l'auteur. La cession des droits à la plateforme doit être prévue par les CGU.

> [!WARNING]
> **Liens entre recettes d'auteurs différents** : les liens de dérivation et de composition relient indirectement les auteurs (qui reprend les recettes de qui). Parcourus dans un graphe, ils révèlent des relations entre utilisateurs, au même titre que le graphe social. Leur exploitation analytique, par exemple pour des recommandations, doit avoir une finalité définie et rester agrégée.

## Activité et réactions

> [!WARNING]
> **Données d'activité** : réactions, consultations, recherches et abonnements permettent de profiler un utilisateur, notamment pour le système de recommandation.

> [!WARNING]
> **Historique de recherche** : les termes recherchés peuvent révéler des données sensibles (« sans gluten », « halal », « diabétique »…). Leur conservation et leur rattachement à un compte doivent être limités. La liste des recherches sans résultat restituée à l'équipe métier est détachée des comptes et filtrée sur les recherches liées à la cuisine, sans seuil minimal d'utilisateurs distincts : une expression rare peut encore contenir un nom propre ou un pseudo, et le filtre doit l'écarter.

> [!WARNING]
> **Graphe social** : abonnements et partages privés entre utilisateurs révèlent leurs relations. Le contenu et les destinataires d'un partage privé relèvent de la confidentialité des échanges.

> [!WARNING]
> **Engagement passif** : mesurer le temps passé sur une page ou le parcours du catalogue d'un autre utilisateur constitue un suivi comportemental fin. Il nécessite un consentement, sauf s'il se limite à une mesure d'audience anonymisée répondant aux conditions d'exemption de la CNIL. La visibilité de ces consultations pour le propriétaire du catalogue doit aussi être tranchée.

> [!WARNING]
> **Inférences sur les habitudes alimentaires** : analyser la régularité d'usage, les repas occasionnels (repas de fête) ou les recettes réalisées peut révéler indirectement des données sensibles, par exemple une pratique religieuse à travers les fêtes célébrées.

> [!WARNING]
> **Avis recueillis par l'intelligence collective** : chaque avis sur la saisonnalité, le type de plat ou, à terme, le caractère local d'une recette est rattaché à son auteur. Croisé avec sa ville, il peut renseigner sur ses habitudes. Seul le résultat agrégé est utile à l'équipe métier : les avis individuels n'ont pas à lui être exposés, et leur durée de conservation doit être limitée à la validation de l'information.

> [!WARNING]
> **Réactions par smileys classées par humeur** : elles révèlent l'état émotionnel exprimé par l'utilisateur.

> [!WARNING]
> **Visiteurs non inscrits** : le suivi de navigation (cookies, traceurs) nécessite un consentement préalable.

## Entrepôt de données

> [!WARNING]
> **Données pseudonymisées** : des identifiants pseudonymisés dans l'entrepôt de données restent des données personnelles, soumises au RGPD. Seules des données réellement anonymisées en sortent.

> [!WARNING]
> **Accès des exploitants internes aux données individuelles** : la plupart des décisions métier (ligne éditoriale, plan d'animation, bilans de campagne) reposent sur des données agrégées. L'accès aux données d'un utilisateur identifiable (son engagement, sa régularité, son historique de modération) doit être réservé aux rôles dont la mission l'exige, par exemple les community managers pour attribuer des récompenses ou les modérateurs pour traiter un signalement. Il doit être encadré par des habilitations et tracé.

## Assistant de cuisine

> [!WARNING]
> **Commande vocale** : si l'assistant écoute l'utilisateur, les enregistrements de voix sont des données personnelles. Ils deviennent des données biométriques s'ils servent à identifier la personne.
