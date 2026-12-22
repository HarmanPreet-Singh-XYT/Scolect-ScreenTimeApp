// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appWindowTitle =>
      'Scolect - Suivi du Temps d\'Écran et de l\'Utilisation des Applications';

  @override
  String get appName => 'Scolect';

  @override
  String get appTitle => 'Temps d\'Écran Productif';

  @override
  String get sidebarTitle => 'Temps d\'Écran';

  @override
  String get sidebarSubtitle => 'Open Source';

  @override
  String get startupDataStoreWarningTitle =>
      'Vos données d\'utilisation n\'ont pas pu être chargées';

  @override
  String startupDataStoreWarningBody(String path) {
    return 'Scolect n\'a pas pu ouvrir son stockage de données, le temps d\'écran n\'est donc pas enregistré. Les détails ont été enregistrés dans $path.';
  }

  @override
  String get trayShowWindow => 'Afficher la Fenêtre';

  @override
  String get trayStartFocusMode => 'Démarrer le Mode Concentration';

  @override
  String get trayStopFocusMode => 'Arrêter le Mode Concentration';

  @override
  String get trayReports => 'Rapports';

  @override
  String get trayAlertsLimits => 'Alertes et Limites';

  @override
  String get trayApplications => 'Applications';

  @override
  String get trayDisableNotifications => 'Désactiver les Notifications';

  @override
  String get trayEnableNotifications => 'Activer les Notifications';

  @override
  String get trayVersionPrefix => 'Version : ';

  @override
  String trayVersion(String version) {
    return 'Version : $version';
  }

  @override
  String get trayExit => 'Quitter';

  @override
  String get navOverview => 'Aperçu';

  @override
  String get navApplications => 'Applications';

  @override
  String get navAlertsLimits => 'Alertes et Limites';

  @override
  String get navReports => 'Rapports';

  @override
  String get navFocusMode => 'Mode Concentration';

  @override
  String get navBrowser => 'Navigateur';

  @override
  String get navSettings => 'Paramètres';

  @override
  String get navHelp => 'Aide';

  @override
  String get navPrivate => 'Privé';

  @override
  String get helpTitle => 'Aide';

  @override
  String get faqCategoryGeneral => 'Questions Générales';

  @override
  String get faqCategoryApplications => 'Gestion des Applications';

  @override
  String get faqCategoryReports => 'Analyses et Rapports d\'Utilisation';

  @override
  String get faqCategoryAlerts => 'Alertes et Limites';

  @override
  String get faqCategoryFocusMode => 'Mode Concentration et Minuteur Pomodoro';

  @override
  String get faqCategorySettings => 'Paramètres et Personnalisation';

  @override
  String get faqCategoryBrowser => 'Extension de navigateur';

  @override
  String get faqCategoryTroubleshooting => 'Dépannage';

  @override
  String get faqGeneralQ1 =>
      'Comment cette application suit-elle le temps d\'écran ?';

  @override
  String get faqGeneralA1 =>
      'L\'application surveille l\'utilisation de votre appareil en temps réel, en suivant le temps passé sur différentes applications. Elle fournit des informations complètes sur vos habitudes numériques, y compris le temps d\'écran total, le temps productif et l\'utilisation spécifique des applications.';

  @override
  String get faqGeneralQ2 =>
      'Qu\'est-ce qui rend une application \'Productive\' ?';

  @override
  String get faqGeneralA2 =>
      'Vous pouvez marquer manuellement les applications comme productives dans la section \'Applications\'. Les applications productives contribuent à votre Score de Productivité, qui calcule le pourcentage de temps d\'écran consacré aux applications liées au travail ou bénéfiques.';

  @override
  String get faqGeneralQ3 =>
      'Quelle est la précision du suivi du temps d\'écran ?';

  @override
  String get faqGeneralA3 =>
      'L\'application utilise un suivi au niveau du système pour fournir une mesure précise de l\'utilisation de votre appareil. Elle capture le temps au premier plan pour chaque application avec un impact minimal sur la batterie.';

  @override
  String get faqGeneralQ4 =>
      'Puis-je personnaliser la catégorisation de mes applications ?';

  @override
  String get faqGeneralA4 =>
      'Absolument ! Vous pouvez créer des catégories personnalisées, attribuer des applications à des catégories spécifiques et modifier facilement ces attributions dans la section \'Applications\'. Cela aide à créer des analyses d\'utilisation plus significatives.';

  @override
  String get faqGeneralQ5 =>
      'Quelles informations puis-je obtenir de cette application ?';

  @override
  String get faqGeneralA5 =>
      'L\'application offre des informations complètes, notamment le Score de Productivité, les modèles d\'utilisation par moment de la journée, l\'utilisation détaillée des applications, le suivi des sessions de concentration, et des analyses visuelles comme des graphiques et des diagrammes circulaires pour vous aider à comprendre et améliorer vos habitudes numériques.';

  @override
  String get faqGeneralQ6 =>
      'Quelles langues sont prises en charge et comment changer de langue ?';

  @override
  String get faqGeneralA6 =>
      'La langue se change dans Paramètres, section Général ; toutes les langues disponibles y figurent. Les traductions sont générées par IA à partir de l\'anglais, certaines peuvent donc être imparfaites. Si vous repérez une erreur, vous pouvez la signaler via le bouton Signaler un Bug dans Paramètres ou ouvrir un ticket sur GitHub. Les contributions de traduction sont les bienvenues !';

  @override
  String get faqAppsQ1 =>
      'Comment masquer des applications spécifiques du suivi ?';

  @override
  String get faqAppsA1 =>
      'Dans la section \'Applications\', vous pouvez basculer la visibilité des applications.';

  @override
  String get faqAppsQ2 => 'Puis-je rechercher et filtrer mes applications ?';

  @override
  String get faqAppsA2 =>
      'Oui, la section Applications comprend une fonctionnalité de recherche et des options de filtrage. Vous pouvez filtrer les applications par catégorie, statut de productivité, statut de suivi et visibilité.';

  @override
  String get faqAppsQ3 =>
      'Quelles options d\'édition sont disponibles pour les applications ?';

  @override
  String get faqAppsA3 =>
      'Pour chaque application, vous pouvez modifier : l\'attribution de catégorie, le statut de productivité, le suivi d\'utilisation, la visibilité dans les rapports et définir des limites de temps quotidiennes individuelles.';

  @override
  String get faqAppsQ4 =>
      'Comment les catégories d\'applications sont-elles déterminées ?';

  @override
  String get faqAppsA4 =>
      'Les catégories initiales sont suggérées par le système, mais vous avez un contrôle total pour créer, modifier et attribuer des catégories personnalisées selon votre flux de travail et vos préférences.';

  @override
  String get faqAppsQ5 =>
      'Pourquoi une application affiche-t-elle un temps très court ou nul ?';

  @override
  String get faqAppsA5 =>
      'Le suivi commence dès que l\'application est détectée pour la première fois au premier plan. Si vous venez d\'installer Scolect, l\'historique d\'utilisation n\'est pas disponible : seul le temps à partir de maintenant est enregistré. Un temps très court signifie généralement que vous êtes brièvement passé sur cette application avant de la quitter.';

  @override
  String get faqReportsQ1 => 'Quels types de rapports sont disponibles ?';

  @override
  String get faqReportsA1 =>
      'Les rapports incluent : Temps d\'écran total, Temps productif, Applications les plus utilisées, Sessions de concentration, Graphique du temps d\'écran quotidien, Diagramme circulaire de répartition par catégorie, Utilisation détaillée des applications, Tendances d\'utilisation hebdomadaires et Analyse des modèles d\'utilisation par moment de la journée.';

  @override
  String get faqReportsQ2 =>
      'Quelle est la précision des rapports d\'utilisation des applications ?';

  @override
  String get faqReportsA2 =>
      'Les rapports d\'utilisation détaillés des applications montrent : Nom de l\'application, Catégorie, Temps total passé, Statut de productivité, et offrent une section \'Actions\' avec des informations plus approfondies comme le résumé d\'utilisation, les limites quotidiennes, les tendances d\'utilisation et les métriques de productivité.';

  @override
  String get faqReportsQ3 =>
      'Puis-je analyser mes tendances d\'utilisation au fil du temps ?';

  @override
  String get faqReportsA3 =>
      'Oui ! L\'application fournit des comparaisons semaine après semaine, montrant des graphiques d\'utilisation sur les semaines passées, l\'utilisation quotidienne moyenne, les sessions les plus longues et les totaux hebdomadaires pour vous aider à suivre vos habitudes numériques.';

  @override
  String get faqReportsQ4 =>
      'Qu\'est-ce que l\'analyse du \'Modèle d\'Utilisation\' ?';

  @override
  String get faqReportsA4 =>
      'Le Modèle d\'Utilisation décompose votre temps d\'écran en segments matin, après-midi, soir et nuit. Cela vous aide à comprendre quand vous êtes le plus actif sur votre appareil et à identifier les domaines potentiels d\'amélioration.';

  @override
  String get faqAlertsQ1 =>
      'Quelle est la granularité des limites de temps d\'écran ?';

  @override
  String get faqAlertsA1 =>
      'Vous pouvez définir des limites globales de temps d\'écran quotidien et des limites individuelles par application. Les limites peuvent être configurées en heures et minutes, avec des options pour réinitialiser ou ajuster selon les besoins.';

  @override
  String get faqAlertsQ2 =>
      'Quelles options de notification sont disponibles ?';

  @override
  String get faqAlertsA2 =>
      'L\'application offre plusieurs types de notifications : Alertes système lorsque vous dépassez le temps d\'écran, Alertes fréquentes à intervalles personnalisables (1, 5, 15, 30 ou 60 minutes), et des bascules pour le mode concentration, le temps d\'écran et les notifications spécifiques aux applications.';

  @override
  String get faqAlertsQ3 => 'Puis-je personnaliser les alertes de limite ?';

  @override
  String get faqAlertsA3 =>
      'Oui, vous pouvez personnaliser la fréquence des alertes, activer/désactiver des types spécifiques d\'alertes et définir différentes limites pour le temps d\'écran global et les applications individuelles.';

  @override
  String get faqAlertsQ4 =>
      'Puis-je définir des limites différentes selon les applications ?';

  @override
  String get faqAlertsA4 =>
      'Oui. Dans la section Applications, ouvrez le panneau de modification d\'une application et définissez une limite quotidienne propre. Vous pouvez aussi définir des limites directement depuis la section Alertes et Limites. Chaque application a sa propre limite indépendante et son propre cycle de réinitialisation.';

  @override
  String get faqFocusQ1 =>
      'Quels types de Modes Concentration sont disponibles ?';

  @override
  String get faqFocusA1 =>
      'Les modes disponibles incluent Travail Approfondi (sessions de concentration plus longues), Tâches Rapides (courtes périodes de travail) et Mode Lecture. Chaque mode vous aide à structurer efficacement votre travail et vos temps de pause.';

  @override
  String get faqFocusQ2 => 'Quelle est la flexibilité du Minuteur Pomodoro ?';

  @override
  String get faqFocusA2 =>
      'Le minuteur est hautement personnalisable. Vous pouvez ajuster la durée de travail, la durée de la pause courte et la durée de la pause longue. Des options supplémentaires incluent le démarrage automatique des sessions suivantes et les paramètres de notification.';

  @override
  String get faqFocusQ3 => 'Que montre l\'historique du Mode Concentration ?';

  @override
  String get faqFocusA3 =>
      'L\'historique du Mode Concentration suit les sessions de concentration quotidiennes, montrant le nombre de sessions par jour, le graphique des tendances, la durée moyenne des sessions, le temps total de concentration et un diagramme circulaire de distribution du temps décomposant les sessions de travail, les pauses courtes et les pauses longues.';

  @override
  String get faqFocusQ4 =>
      'Puis-je suivre la progression de mes sessions de concentration ?';

  @override
  String get faqFocusA4 =>
      'L\'application dispose d\'une interface de minuteur circulaire avec des boutons lecture/pause, recharger et paramètres. Vous pouvez facilement suivre et gérer vos sessions de concentration avec des contrôles intuitifs.';

  @override
  String get faqSettingsQ1 =>
      'Quelles options de personnalisation sont disponibles ?';

  @override
  String get faqSettingsA1 =>
      'La personnalisation comprend la sélection du thème (Système, Clair, Sombre), les paramètres de langue, le comportement au démarrage, des contrôles de notification complets et des options de gestion des données comme effacer les données ou réinitialiser les paramètres.';

  @override
  String get faqSettingsQ2 =>
      'Comment puis-je donner mon avis ou signaler des problèmes ?';

  @override
  String get faqSettingsA2 =>
      'En bas de la section Paramètres, vous trouverez des boutons pour Signaler un Bug, Soumettre un Commentaire ou Contacter le Support. Ceux-ci vous redirigeront vers les canaux de support appropriés.';

  @override
  String get faqSettingsQ3 =>
      'Que se passe-t-il lorsque j\'efface mes données ?';

  @override
  String get faqSettingsA3 =>
      'Effacer les données réinitialisera toutes vos statistiques d\'utilisation, l\'historique des sessions de concentration et les paramètres personnalisés. C\'est utile pour repartir de zéro ou pour le dépannage.';

  @override
  String get faqSettingsQ4 =>
      'Comment signaler un bug ou envoyer des commentaires ?';

  @override
  String get faqSettingsA4 =>
      'Faites défiler jusqu\'au bas de la section Paramètres : vous y trouverez les boutons Signaler un Bug, Soumettre un Commentaire et Contacter le Support. Ils ouvrent les liens correspondants dans votre navigateur. Vous pouvez aussi ouvrir un ticket directement sur le dépôt GitHub de Scolect.';

  @override
  String get faqBrowserQ1 => 'Que suit l\'extension de navigateur ?';

  @override
  String get faqBrowserA1 =>
      'L\'extension suit le domaine de chaque site web que vous visitez et le temps que vous y passez, y compris le nombre de visites par domaine et par jour. Toutes les données sont stockées localement dans le stockage de votre navigateur : rien ne quitte votre appareil.';

  @override
  String get faqBrowserQ2 =>
      'Quels sont les modes de l\'extension (Autonome, Suivi uniquement, Hybride) ?';

  @override
  String get faqBrowserA2 =>
      'Le mode Autonome fait fonctionner l\'extension seule, avec son propre tableau de bord et sans connexion à l\'application de bureau. Le mode Suivi uniquement envoie vos données d\'utilisation du navigateur à l\'application de bureau Scolect pour les fusionner avec le suivi des applications natives, mais le tableau de bord de l\'extension n\'est pas utilisé. Le mode Hybride fait les deux : l\'extension a son propre tableau de bord et synchronise aussi les données avec l\'application de bureau.';

  @override
  String get faqBrowserQ3 =>
      'Comment l\'extension se connecte-t-elle à l\'application de bureau ?';

  @override
  String get faqBrowserA3 =>
      'L\'application de bureau exécute un serveur HTTP local sur le port 46000 (configurable dans Paramètres). Lorsque l\'extension est en mode Suivi uniquement ou Hybride, elle envoie périodiquement vos données de navigation à cette adresse. Les deux applications doivent fonctionner sur la même machine. Si l\'application de bureau n\'est pas ouverte, l\'extension continue de suivre localement et se synchronisera dès qu\'une connexion sera établie.';

  @override
  String get faqBrowserQ4 => 'Pourquoi un site web est-il bloqué ?';

  @override
  String get faqBrowserA4 =>
      'Un site est bloqué lorsqu\'il a atteint sa limite de temps quotidienne et que le blocage est activé pour cette limite. Vous verrez une page de blocage avec un compte à rebours jusqu\'à minuit, moment où la limite est réinitialisée. Pour le débloquer immédiatement, allez dans Alertes et Limites dans l\'application de bureau et augmentez ou supprimez la limite de ce site, ou désactivez le blocage.';

  @override
  String get faqBrowserQ5 =>
      'L\'extension suit-elle l\'activité en navigation privée ?';

  @override
  String get faqBrowserA5 =>
      'Non. Par défaut, les extensions Chrome n\'ont pas accès aux onglets de navigation privée. Si vous accordez explicitement à l\'extension l\'accès à la navigation privée dans les paramètres des extensions de Chrome, elle suivra aussi ces onglets, mais cette option est désactivée par défaut pour respecter votre vie privée.';

  @override
  String get faqBrowserQ6 =>
      'Où puis-je voir mes données d\'utilisation des sites web ?';

  @override
  String get faqBrowserA6 =>
      'Ouvrez le tableau de bord de l\'extension en cliquant sur l\'icône Scolect dans la barre d\'outils du navigateur et en choisissant Ouvrir le tableau de bord, ou en accédant à la page d\'accueil de l\'extension. L\'onglet Sites web affiche tous les domaines suivis avec le temps passé, le nombre de visites et un graphique d\'historique sur 7 jours pour chaque site. Vous pouvez aussi exporter ces données vers Excel.';

  @override
  String get faqTroubleQ1 =>
      'Les données ne s\'affichent pas, erreur d\'ouverture de hive';

  @override
  String get faqTroubleA1 =>
      'Le problème est connu, la solution temporaire est d\'effacer les données via les paramètres et si cela ne fonctionne pas, allez dans Documents et supprimez les fichiers suivants s\'ils existent - harman_screentime_app_usage_box.hive et harman_screentime_app_usage.lock, il est également suggéré de mettre à jour l\'application vers la dernière version.';

  @override
  String get faqTroubleQ2 =>
      'L\'application s\'ouvre à chaque démarrage, que faire ?';

  @override
  String get faqTroubleA2 =>
      'C\'est un problème connu qui se produit sur Windows 10, la solution temporaire est d\'activer Lancer en Minimisé dans les paramètres pour qu\'elle se lance en minimisé.';

  @override
  String get faqTroubleQ3 =>
      'L\'extension de navigateur n\'affiche aucune donnée de site web';

  @override
  String get faqTroubleA3 =>
      'Assurez-vous d\'avoir visité au moins un site web depuis l\'installation de l\'extension : il n\'y a aucune donnée historique avant l\'installation. Vérifiez que l\'extension dispose des autorisations nécessaires (elle a besoin d\'accéder à toutes les URL pour mesurer le temps). Si le tableau de bord est ouvert mais vide, essayez de fermer puis de rouvrir l\'onglet du tableau de bord. Si le problème persiste, essayez de supprimer puis de réinstaller l\'extension.';

  @override
  String get faqTroubleQ4 =>
      'L\'extension et l\'application de bureau ne se synchronisent pas';

  @override
  String get faqTroubleA4 =>
      'Vérifiez que l\'application de bureau est en cours d\'exécution et que le mode de l\'extension est Suivi uniquement ou Hybride (pas Autonome). Contrôlez le numéro de port aux deux endroits : les Paramètres de l\'application de bureau et ceux de l\'extension doivent afficher le même port (46000 par défaut). Un pare-feu ou un antivirus peut bloquer les connexions locales ; essayez de les désactiver temporairement pour tester. L\'extension affiche un indicateur de connexion lorsque la synchronisation est active.';

  @override
  String get usageAnalytics => 'Analyses d\'Utilisation';

  @override
  String get last7Days => '7 Derniers Jours';

  @override
  String get lastMonth => 'Dernier Mois';

  @override
  String get last3Months => '3 Derniers Mois';

  @override
  String get lifetime => 'Depuis le Début';

  @override
  String get custom => 'Personnalisé';

  @override
  String get loadingAnalyticsData => 'Chargement des données d\'analyse...';

  @override
  String get tryAgain => 'Réessayer';

  @override
  String get failedToInitialize =>
      'Échec de l\'initialisation des analyses. Veuillez redémarrer l\'application.';

  @override
  String unexpectedError(String error) {
    return 'Une erreur inattendue s\'est produite : $error. Veuillez réessayer plus tard.';
  }

  @override
  String errorLoadingAnalytics(String error) {
    return 'Erreur lors du chargement des données d\'analyse : $error. Veuillez vérifier votre connexion et réessayer.';
  }

  @override
  String get customDialogTitle => 'Personnalisé';

  @override
  String get dateRange => 'Plage de Dates :';

  @override
  String get specificDate => 'Date Spécifique';

  @override
  String get startDate => 'Date de Début : ';

  @override
  String get endDate => 'Date de Fin : ';

  @override
  String get date => 'Date';

  @override
  String get cancel => 'Annuler';

  @override
  String get apply => 'Appliquer';

  @override
  String get ok => 'OK';

  @override
  String get invalidDateRange => 'Plage de Dates Invalide';

  @override
  String get startDateBeforeEndDate =>
      'La date de début doit être antérieure ou égale à la date de fin.';

  @override
  String get totalScreenTime => 'Temps d\'Écran Total';

  @override
  String get productiveTime => 'Temps Productif';

  @override
  String get mostUsedApp => 'App la Plus Utilisée';

  @override
  String get focusSessions => 'Sessions de Concentration';

  @override
  String positiveComparison(String percent) {
    return '+$percent% vs période précédente';
  }

  @override
  String negativeComparison(String percent) {
    return '$percent% vs période précédente';
  }

  @override
  String iconLabel(String title) {
    return 'Icône $title';
  }

  @override
  String get dailyScreenTime => 'TEMPS D\'ÉCRAN QUOTIDIEN';

  @override
  String get categoryBreakdown => 'RÉPARTITION PAR CATÉGORIE';

  @override
  String get noDataAvailable => 'Aucune donnée disponible';

  @override
  String sectionLabel(String title) {
    return 'Section $title';
  }

  @override
  String get detailedApplicationUsage =>
      'Utilisation Détaillée des Applications';

  @override
  String get searchApplications => 'Rechercher des applications';

  @override
  String get nameHeader => 'Nom';

  @override
  String get categoryHeader => 'Catégorie';

  @override
  String get totalTimeHeader => 'Temps Total';

  @override
  String get productivityHeader => 'Productivité';

  @override
  String get actionsHeader => 'Actions';

  @override
  String sortByOption(String option) {
    return 'Trier par : $option';
  }

  @override
  String get sortByName => 'Nom';

  @override
  String get sortByCategory => 'Catégorie';

  @override
  String get sortByUsage => 'Utilisation';

  @override
  String get productive => 'Productif';

  @override
  String get nonProductive => 'Non-Productif';

  @override
  String get noApplicationsMatch =>
      'Aucune application ne correspond à vos critères de recherche';

  @override
  String get viewDetails => 'Voir les détails';

  @override
  String get usageSummary => 'Résumé d\'Utilisation';

  @override
  String get usageOverPastWeek => 'Utilisation de la Semaine Passée';

  @override
  String get usagePatternByTimeOfDay =>
      'Modèle d\'Utilisation par Moment de la Journée';

  @override
  String get patternAnalysis => 'Analyse des Modèles';

  @override
  String get today => 'Aujourd\'hui';

  @override
  String get dailyLimit => 'Limite Quotidienne';

  @override
  String get noLimit => 'Aucune limite';

  @override
  String get usageTrend => 'Tendance d\'Utilisation';

  @override
  String get productivity => 'Productivité';

  @override
  String get increasing => 'En Hausse';

  @override
  String get decreasing => 'En Baisse';

  @override
  String get stable => 'Stable';

  @override
  String get avgDailyUsage => 'Utilisation Quotidienne Moy.';

  @override
  String get longestSession => 'Session la plus longue';

  @override
  String get weeklyTotal => 'Total Hebdomadaire';

  @override
  String get noHistoricalData => 'Aucune donnée historique disponible';

  @override
  String get morning => 'Matin (6h-12h)';

  @override
  String get afternoon => 'Après-midi (12h-17h)';

  @override
  String get evening => 'Soir (17h-21h)';

  @override
  String get night => 'Nuit (21h-6h)';

  @override
  String get usageInsights => 'Aperçus d\'Utilisation';

  @override
  String get limitStatus => 'Statut de la Limite';

  @override
  String get close => 'Fermer';

  @override
  String primaryUsageTime(String appName, String timeOfDay) {
    return 'Vous utilisez principalement $appName pendant $timeOfDay.';
  }

  @override
  String significantIncrease(String percentage) {
    return 'Votre utilisation a augmenté de manière significative ($percentage%) par rapport à la période précédente.';
  }

  @override
  String get trendingUpward =>
      'Votre utilisation est en hausse par rapport à la période précédente.';

  @override
  String significantDecrease(String percentage) {
    return 'Votre utilisation a diminué de manière significative ($percentage%) par rapport à la période précédente.';
  }

  @override
  String get trendingDownward =>
      'Votre utilisation est en baisse par rapport à la période précédente.';

  @override
  String get consistentUsage =>
      'Votre utilisation est restée constante par rapport à la période précédente.';

  @override
  String get markedAsProductive =>
      'Cette application est marquée comme productive dans vos paramètres.';

  @override
  String get markedAsNonProductive =>
      'Cette application est marquée comme non-productive dans vos paramètres.';

  @override
  String mostActiveTime(String time) {
    return 'Votre moment le plus actif est autour de $time.';
  }

  @override
  String get noLimitSet =>
      'Aucune limite d\'utilisation n\'a été définie pour cette application.';

  @override
  String get limitReached =>
      'Vous avez atteint votre limite quotidienne pour cette application.';

  @override
  String aboutToReachLimit(String remainingTime) {
    return 'Vous êtes sur le point d\'atteindre votre limite quotidienne avec seulement $remainingTime restant.';
  }

  @override
  String percentOfLimitUsed(int percent, String remainingTime) {
    return 'Vous avez utilisé $percent% de votre limite quotidienne avec $remainingTime restant.';
  }

  @override
  String remainingTime(String time) {
    return 'Il vous reste $time sur votre limite quotidienne.';
  }

  @override
  String get todayChart => 'Aujourd\'hui';

  @override
  String hourPeriodAM(int hour) {
    return '${hour}h';
  }

  @override
  String hourPeriodPM(int hour) {
    return '${hour}h';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String durationMinutesOnly(int minutes) {
    return '${minutes}m';
  }

  @override
  String get alertsLimitsTitle => 'Alertes et Limites';

  @override
  String get notificationsSettings => 'Paramètres de Notifications';

  @override
  String get overallScreenTimeLimit => 'Limite Globale de Temps d\'Écran';

  @override
  String get applicationLimits => 'Limites des Applications';

  @override
  String get popupAlerts => 'Alertes Pop-up';

  @override
  String get frequentAlerts => 'Alertes Fréquentes';

  @override
  String get soundAlerts => 'Alertes Sonores';

  @override
  String get systemAlerts => 'Alertes Système';

  @override
  String get dailyTotalLimit => 'Limite Quotidienne Totale : ';

  @override
  String get hours => 'Heures';

  @override
  String get minutes => 'Minutes';

  @override
  String get currentUsage => 'Utilisation Actuelle : ';

  @override
  String get tableName => 'Nom';

  @override
  String get tableCategory => 'Catégorie';

  @override
  String get tableDailyLimit => 'Limite Quotidienne';

  @override
  String get tableCurrentUsage => 'Utilisation Actuelle';

  @override
  String get tableStatus => 'Statut';

  @override
  String get tableActions => 'Actions';

  @override
  String get addLimit => 'Ajouter une Limite';

  @override
  String get noApplicationsToDisplay => 'Aucune application à afficher';

  @override
  String get statusActive => 'Actif';

  @override
  String get statusOff => 'Désactivé';

  @override
  String get durationNone => 'Aucune';

  @override
  String get addApplicationLimit => 'Ajouter une Limite d\'Application';

  @override
  String get selectApplication => 'Sélectionner une Application';

  @override
  String get selectApplicationPlaceholder => 'Sélectionnez une application';

  @override
  String get enableLimit => 'Activer la Limite : ';

  @override
  String editLimitTitle(String appName) {
    return 'Modifier la Limite : $appName';
  }

  @override
  String failedToLoadData(String error) {
    return 'Échec du chargement des données : $error';
  }

  @override
  String get resetSettingsTitle => 'Réinitialiser les Paramètres ?';

  @override
  String get resetSettingsContent =>
      'Si vous réinitialisez les paramètres, vous ne pourrez pas les récupérer. Voulez-vous les réinitialiser ?';

  @override
  String get resetAll => 'Tout Réinitialiser';

  @override
  String get refresh => 'Actualiser';

  @override
  String get save => 'Enregistrer';

  @override
  String get add => 'Ajouter';

  @override
  String get error => 'Erreur';

  @override
  String get retry => 'Réessayer';

  @override
  String get applicationsTitle => 'Applications';

  @override
  String get searchApplication => 'Rechercher une Application';

  @override
  String get tracking => 'Suivies';

  @override
  String get hiddenVisible => 'Masqué/Visible';

  @override
  String get selectCategory => 'Sélectionner une Catégorie';

  @override
  String get allCategories => 'Toutes';

  @override
  String get tableScreenTime => 'Temps d\'Écran';

  @override
  String get tableTracking => 'Suivi';

  @override
  String get tableHidden => 'Masqué';

  @override
  String get tableEdit => 'Modifier';

  @override
  String editAppTitle(String appName) {
    return 'Modifier $appName';
  }

  @override
  String get categorySection => 'Catégorie';

  @override
  String get customCategory => 'Personnalisée';

  @override
  String get customCategoryPlaceholder =>
      'Entrez le nom de la catégorie personnalisée';

  @override
  String get uncategorized => 'Non catégorisé';

  @override
  String get isProductive => 'Est Productif';

  @override
  String get trackUsage => 'Suivre l\'Utilisation';

  @override
  String get visibleInReports => 'Visible dans les Rapports';

  @override
  String get timeLimitsSection => 'Limites de Temps';

  @override
  String get enableDailyLimit => 'Activer la Limite Quotidienne';

  @override
  String get setDailyTimeLimit => 'Définir la limite de temps quotidienne :';

  @override
  String get saveChanges => 'Enregistrer les Modifications';

  @override
  String errorLoadingData(String error) {
    return 'Erreur lors du chargement des données d\'aperçu : $error';
  }

  @override
  String get focusModeTitle => 'Mode Concentration';

  @override
  String get historySection => 'Historique';

  @override
  String get trendsSection => 'Tendances';

  @override
  String get timeDistributionSection => 'Répartition du Temps';

  @override
  String get sessionHistorySection => 'Historique des Sessions';

  @override
  String get workSession => 'Session de Travail';

  @override
  String get shortBreak => 'Pause Courte';

  @override
  String get longBreak => 'Pause Longue';

  @override
  String get dateHeader => 'Date';

  @override
  String get durationHeader => 'Durée';

  @override
  String get monday => 'Lundi';

  @override
  String get tuesday => 'Mardi';

  @override
  String get wednesday => 'Mercredi';

  @override
  String get thursday => 'Jeudi';

  @override
  String get friday => 'Vendredi';

  @override
  String get saturday => 'Samedi';

  @override
  String get sunday => 'Dimanche';

  @override
  String get focusModeSettingsTitle => 'Paramètres du Mode Concentration';

  @override
  String get modeCustom => 'Personnalisé';

  @override
  String get modeDeepWork => 'Travail Approfondi (60 min)';

  @override
  String get modeQuickTasks => 'Tâches Rapides (25 min)';

  @override
  String get modeReading => 'Lecture (45 min)';

  @override
  String workDurationLabel(int minutes) {
    return 'Durée de Travail : $minutes min';
  }

  @override
  String shortBreakLabel(int minutes) {
    return 'Courte Pause';
  }

  @override
  String longBreakLabel(int minutes) {
    return 'Longue Pause';
  }

  @override
  String get autoStartNextSession =>
      'Démarrer automatiquement la session suivante';

  @override
  String get blockDistractions =>
      'Bloquer les distractions pendant le mode concentration';

  @override
  String get enableNotifications => 'Activer les notifications';

  @override
  String get saved => 'Enregistré';

  @override
  String errorLoadingFocusModeData(String error) {
    return 'Erreur lors du chargement des données du mode concentration : $error';
  }

  @override
  String get overviewTitle => 'Aperçu d\'Aujourd\'hui';

  @override
  String get startFocusMode => 'Démarrer le Mode Concentration';

  @override
  String get loadingProductivityData =>
      'Chargement de vos données de productivité...';

  @override
  String get noActivityDataAvailable => 'Aucune donnée d\'activité disponible';

  @override
  String get startUsingApplications =>
      'Commencez à utiliser vos applications pour suivre le temps d\'écran et la productivité.';

  @override
  String get refreshData => 'Actualiser les Données';

  @override
  String get topApplications => 'Applications Principales';

  @override
  String get noAppUsageDataAvailable =>
      'Aucune donnée d\'utilisation d\'application disponible';

  @override
  String get noApplicationDataAvailable =>
      'Aucune donnée d\'application disponible';

  @override
  String get noCategoryDataAvailable => 'Aucune donnée de catégorie disponible';

  @override
  String get noApplicationLimitsSet => 'Aucune limite d\'application définie';

  @override
  String get screenLabel => 'Temps';

  @override
  String get timeLabel => 'd\'Écran';

  @override
  String get productiveLabel => 'Score';

  @override
  String get scoreLabel => 'Productif';

  @override
  String get defaultNone => 'Aucun';

  @override
  String get defaultTime => '0h 0m';

  @override
  String get defaultCount => '0';

  @override
  String get unknownApp => 'Inconnu';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get generalSection => 'Général';

  @override
  String get notificationsSection => 'Notifications';

  @override
  String get dataSection => 'Données';

  @override
  String get versionSection => 'Version';

  @override
  String get languageTitle => 'Langue';

  @override
  String get languageDescription => 'Langue de l\'application';

  @override
  String get startupBehaviourTitle => 'Comportement au Démarrage';

  @override
  String get startupBehaviourDescription => 'Lancer au démarrage du système';

  @override
  String get launchMinimizedTitle => 'Lancer en Minimisé';

  @override
  String get launchMinimizedDescription =>
      'Démarrer l\'application dans la barre système (Recommandé pour Windows 10)';

  @override
  String get browserExtensionTitle => 'Extension Navigateur';

  @override
  String get browserExtensionDescription =>
      'Permettre à l\'extension Scolect de se connecter et de synchroniser les données d\'utilisation des sites web';

  @override
  String get crashReportingTitle => 'Rapports de plantage';

  @override
  String get crashReportingDescription =>
      'Envoyez des rapports de plantage anonymes pour aider à améliorer Scolect. Aucune donnée personnelle ni historique d\'utilisation n\'est inclus.';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsAllDescription =>
      'Toutes les notifications de l\'application';

  @override
  String get focusModeNotificationsTitle => 'Mode Concentration';

  @override
  String get focusModeNotificationsDescription =>
      'Toutes les notifications du mode concentration';

  @override
  String get screenTimeNotificationsTitle => 'Temps d\'Écran';

  @override
  String get screenTimeNotificationsDescription =>
      'Toutes les notifications de restriction du temps d\'écran';

  @override
  String get appScreenTimeNotificationsTitle =>
      'Temps d\'Écran des Applications';

  @override
  String get appScreenTimeNotificationsDescription =>
      'Toutes les notifications de restriction du temps d\'écran des applications';

  @override
  String get frequentAlertsTitle => 'Intervalle des Alertes Fréquentes';

  @override
  String get frequentAlertsDescription =>
      'Définir l\'intervalle pour les notifications fréquentes (minutes)';

  @override
  String get clearDataTitle => 'Effacer les Données';

  @override
  String get clearDataDescription =>
      'Effacer tout l\'historique et les données associées';

  @override
  String get resetSettingsTitle2 => 'Réinitialiser les Paramètres';

  @override
  String get resetSettingsDescription => 'Réinitialiser tous les paramètres';

  @override
  String get versionTitle => 'Version';

  @override
  String get versionDescription => 'Version actuelle de l\'application';

  @override
  String get contactButton => 'Contact';

  @override
  String get reportBugButton => 'Signaler un Bug';

  @override
  String get submitFeedbackButton => 'Soumettre un Commentaire';

  @override
  String get githubButton => 'Github';

  @override
  String get clearDataDialogTitle => 'Effacer les Données ?';

  @override
  String get clearDataDialogContent =>
      'Cela effacera tout l\'historique et les données associées. Vous ne pourrez pas les récupérer. Voulez-vous continuer ?';

  @override
  String get clearDataButtonLabel => 'Effacer les Données';

  @override
  String get resetSettingsDialogTitle => 'Réinitialiser les Paramètres ?';

  @override
  String get resetSettingsDialogContent =>
      'Cela réinitialisera tous les paramètres à leurs valeurs par défaut. Voulez-vous continuer ?';

  @override
  String get resetButtonLabel => 'Réinitialiser';

  @override
  String get cancelButton => 'Annuler';

  @override
  String couldNotLaunchUrl(String url) {
    return 'Impossible d\'ouvrir $url';
  }

  @override
  String errorMessage(String message) {
    return 'Erreur : $message';
  }

  @override
  String get chart_focusTrends => 'Tendances de Concentration';

  @override
  String get chart_sessionCount => 'Nombre de Sessions';

  @override
  String get chart_avgDuration => 'Durée Moyenne';

  @override
  String get chart_totalFocus => 'Concentration Totale';

  @override
  String get chart_yAxis_sessions => 'Sessions';

  @override
  String get chart_yAxis_minutes => 'Minutes';

  @override
  String get chart_yAxis_value => 'Valeur';

  @override
  String get chart_monthOverMonthChange => 'Variation mensuelle : ';

  @override
  String get chart_customRange => 'Plage Personnalisée';

  @override
  String get day_monday => 'Lundi';

  @override
  String get day_mondayShort => 'Lun';

  @override
  String get day_mondayAbbr => 'Lu';

  @override
  String get day_tuesday => 'Mardi';

  @override
  String get day_tuesdayShort => 'Mar';

  @override
  String get day_tuesdayAbbr => 'Ma';

  @override
  String get day_wednesday => 'Mercredi';

  @override
  String get day_wednesdayShort => 'Mer';

  @override
  String get day_wednesdayAbbr => 'Me';

  @override
  String get day_thursday => 'Jeudi';

  @override
  String get day_thursdayShort => 'Jeu';

  @override
  String get day_thursdayAbbr => 'Je';

  @override
  String get day_friday => 'Vendredi';

  @override
  String get day_fridayShort => 'Ven';

  @override
  String get day_fridayAbbr => 'Ve';

  @override
  String get day_saturday => 'Samedi';

  @override
  String get day_saturdayShort => 'Sam';

  @override
  String get day_saturdayAbbr => 'Sa';

  @override
  String get day_sunday => 'Dimanche';

  @override
  String get day_sundayShort => 'Dim';

  @override
  String get day_sundayAbbr => 'Di';

  @override
  String time_hours(int count) {
    return '${count}h';
  }

  @override
  String time_hoursMinutes(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String time_minutesFormat(String count) {
    return '$count min';
  }

  @override
  String tooltip_dateScreenTime(String date, int hours, int minutes) {
    return '$date : ${hours}h ${minutes}m';
  }

  @override
  String tooltip_hoursFormat(String count) {
    return '$count heures';
  }

  @override
  String get month_january => 'Janvier';

  @override
  String get month_januaryShort => 'Jan';

  @override
  String get month_february => 'Février';

  @override
  String get month_februaryShort => 'Fév';

  @override
  String get month_march => 'Mars';

  @override
  String get month_marchShort => 'Mar';

  @override
  String get month_april => 'Avril';

  @override
  String get month_aprilShort => 'Avr';

  @override
  String get month_may => 'Mai';

  @override
  String get month_mayShort => 'Mai';

  @override
  String get month_june => 'Juin';

  @override
  String get month_juneShort => 'Juin';

  @override
  String get month_july => 'Juillet';

  @override
  String get month_julyShort => 'Juil';

  @override
  String get month_august => 'Août';

  @override
  String get month_augustShort => 'Août';

  @override
  String get month_september => 'Septembre';

  @override
  String get month_septemberShort => 'Sep';

  @override
  String get month_october => 'Octobre';

  @override
  String get month_octoberShort => 'Oct';

  @override
  String get month_november => 'Novembre';

  @override
  String get month_novemberShort => 'Nov';

  @override
  String get month_december => 'Décembre';

  @override
  String get month_decemberShort => 'Déc';

  @override
  String get categoryAll => 'Toutes';

  @override
  String get categoryProductivity => 'Productivité';

  @override
  String get categoryDevelopment => 'Développement';

  @override
  String get categorySocialMedia => 'Réseaux Sociaux';

  @override
  String get categoryEntertainment => 'Divertissement';

  @override
  String get categoryGaming => 'Jeux';

  @override
  String get categoryCommunication => 'Communication';

  @override
  String get categoryWebBrowsing => 'Navigation Web';

  @override
  String get categoryCreative => 'Créatif';

  @override
  String get categoryEducation => 'Éducation';

  @override
  String get categoryUtility => 'Utilitaire';

  @override
  String get categoryUncategorized => 'Non catégorisé';

  @override
  String get categoryNews => 'Actualités';

  @override
  String get categoryShopping => 'Shopping';

  @override
  String get categoryFinance => 'Finance';

  @override
  String get categoryHealthFitness => 'Santé et forme';

  @override
  String get categoryTravel => 'Voyage';

  @override
  String get categoryMusic => 'Musique';

  @override
  String get categorySports => 'Sports';

  @override
  String get categoryFoodDrink => 'Cuisine et boissons';

  @override
  String get categoryReference => 'Référence';

  @override
  String get categorySearch => 'Recherche';

  @override
  String get categorySecurity => 'Sécurité';

  @override
  String get categoryAITools => 'Outils d\'IA';

  @override
  String get categoryBusiness => 'Affaires';

  @override
  String get categoryAdult => 'Adulte';

  @override
  String get categoryDating => 'Rencontres';

  @override
  String get categoryGambling => 'Jeux d\'argent';

  @override
  String get categoryBlogsPublishing => 'Blogs et édition';

  @override
  String get categoryJobsCareers => 'Emploi et carrière';

  @override
  String get categoryGovernment => 'Administration';

  @override
  String get categoryBooksReading => 'Livres et lecture';

  @override
  String get categorySystem => 'Système';

  @override
  String get categoryLifestyle => 'Style de vie';

  @override
  String get categoryRealEstate => 'Immobilier';

  @override
  String get categoryPhotography => 'Photographie';

  @override
  String get appMicrosoftWord => 'Microsoft Word';

  @override
  String get appExcel => 'Excel';

  @override
  String get appPowerPoint => 'PowerPoint';

  @override
  String get appGoogleDocs => 'Google Docs';

  @override
  String get appNotion => 'Notion';

  @override
  String get appEvernote => 'Evernote';

  @override
  String get appTrello => 'Trello';

  @override
  String get appAsana => 'Asana';

  @override
  String get appSlack => 'Slack';

  @override
  String get appMicrosoftTeams => 'Microsoft Teams';

  @override
  String get appZoom => 'Zoom';

  @override
  String get appGoogleCalendar => 'Google Agenda';

  @override
  String get appAppleCalendar => 'Calendrier';

  @override
  String get appVisualStudioCode => 'Visual Studio Code';

  @override
  String get appTerminal => 'Terminal';

  @override
  String get appCommandPrompt => 'Invite de Commandes';

  @override
  String get appChrome => 'Chrome';

  @override
  String get appFirefox => 'Firefox';

  @override
  String get appSafari => 'Safari';

  @override
  String get appEdge => 'Edge';

  @override
  String get appOpera => 'Opera';

  @override
  String get appBrave => 'Brave';

  @override
  String get appNetflix => 'Netflix';

  @override
  String get appYouTube => 'YouTube';

  @override
  String get appSpotify => 'Spotify';

  @override
  String get appAppleMusic => 'Apple Music';

  @override
  String get appCalculator => 'Calculatrice';

  @override
  String get appNotes => 'Notes';

  @override
  String get appSystemPreferences => 'Préférences Système';

  @override
  String get appTaskManager => 'Gestionnaire des Tâches';

  @override
  String get appFileExplorer => 'Explorateur de Fichiers';

  @override
  String get appDropbox => 'Dropbox';

  @override
  String get appGoogleDrive => 'Google Drive';

  @override
  String get loadingApplication => 'Chargement de l’application...';

  @override
  String get loadingData => 'Chargement des données...';

  @override
  String get reportsError => 'Erreur';

  @override
  String get reportsRetry => 'Réessayer';

  @override
  String get backupRestoreSection => 'Sauvegarde et restauration';

  @override
  String get backupRestoreTitle => 'Sauvegarde et restauration';

  @override
  String get exportDataTitle => 'Exporter les données';

  @override
  String get exportDataDescription =>
      'Créer une sauvegarde de toutes vos données';

  @override
  String get importDataTitle => 'Importer les données';

  @override
  String get importDataDescription =>
      'Restaurer à partir d\'un fichier de sauvegarde';

  @override
  String get exportButton => 'Exporter';

  @override
  String get importButton => 'Importer';

  @override
  String get closeButton => 'Fermer';

  @override
  String get noButton => 'Non';

  @override
  String get shareButton => 'Partager';

  @override
  String get exportStarting => 'Démarrage de l\'exportation...';

  @override
  String get exportSuccessful => 'Exportation Réussie';

  @override
  String get exportFailed => 'Exportation Échouée';

  @override
  String get exportComplete => 'Exportation terminée';

  @override
  String get shareFailed => 'Échec du partage du fichier';

  @override
  String get shareBackupQuestion =>
      'Souhaitez-vous partager le fichier de sauvegarde ?';

  @override
  String get importStarting => 'Démarrage de l\'importation...';

  @override
  String get importSuccessful => 'Importation réussie !';

  @override
  String get importFailed => 'Échec de l\'importation';

  @override
  String get importOptionsTitle => 'Options d\'importation';

  @override
  String get importOptionsQuestion =>
      'Comment souhaitez-vous importer les données ?';

  @override
  String get replaceModeTitle => 'Remplacer';

  @override
  String get replaceModeDescription =>
      'Remplacer toutes les données existantes';

  @override
  String get mergeModeTitle => 'Fusionner';

  @override
  String get mergeModeDescription => 'Combiner avec les données existantes';

  @override
  String get appendModeTitle => 'Ajouter';

  @override
  String get appendModeDescription =>
      'Ajouter uniquement les nouveaux enregistrements';

  @override
  String get warningTitle => '⚠️ Avertissement';

  @override
  String get replaceWarningMessage =>
      'Cela remplacera TOUTES vos données existantes. Êtes-vous sûr de vouloir continuer ?';

  @override
  String get replaceAllButton => 'Tout remplacer';

  @override
  String get fileLabel => 'Fichier';

  @override
  String get sizeLabel => 'Taille';

  @override
  String get recordsLabel => 'Enregistrements';

  @override
  String get usageRecordsLabel => 'Enregistrements d\'utilisation';

  @override
  String get focusSessionsLabel => 'Sessions de concentration';

  @override
  String get appMetadataLabel => 'Métadonnées de l\'application';

  @override
  String get updatedLabel => 'Mis à jour';

  @override
  String get skippedLabel => 'Ignoré';

  @override
  String get activityTrackingSection => 'Suivi d\'Activité';

  @override
  String get idleDetectionTitle => 'Détection d\'inactivité';

  @override
  String get idleDetectionDescription =>
      'Arrêter le suivi en cas d\'inactivité';

  @override
  String get keepActiveDuringMediaTitle =>
      'Maintenir actif pendant la lecture média';

  @override
  String get keepActiveDuringMediaDescription =>
      'Ignorer la pause d\'inactivité pendant la lecture d\'une vidéo ou d\'un audio (ex. YouTube, Netflix)';

  @override
  String get pauseOnWindowBlurTitle =>
      'Mettre en pause lors de la perte de focus de la fenêtre';

  @override
  String get pauseOnWindowBlurDescription =>
      'Mettre en pause le suivi lorsque la fenêtre du navigateur perd le focus';

  @override
  String get ignoreWindowBlurOnMediaTitle =>
      'Ignorer la perte de focus pendant la lecture média';

  @override
  String get ignoreWindowBlurOnMediaDescription =>
      'Maintenir le suivi actif lors du changement d\'écran pendant la lecture d\'une vidéo ou d\'un audio';

  @override
  String get pauseOnTabUnfocusTitle =>
      'Mettre en pause lors du changement d\'onglet';

  @override
  String get pauseOnTabUnfocusDescription =>
      'Mettre en pause le suivi lorsque l\'onglet est inactif ou en arrière-plan';

  @override
  String get idleTimeoutTitle => 'Délai d\'inactivité';

  @override
  String idleTimeoutDescription(String timeout) {
    return 'Temps avant de vous considérer inactif ($timeout)';
  }

  @override
  String get advancedWarning =>
      'Les fonctionnalités avancées peuvent augmenter l\'utilisation des ressources. Activez uniquement si nécessaire.';

  @override
  String get monitorAudioTitle => 'Surveiller l\'Audio Système';

  @override
  String get monitorAudioDescription =>
      'Détecter l\'activité par la lecture audio';

  @override
  String get audioSensitivityTitle => 'Sensibilité Audio';

  @override
  String audioSensitivityDescription(String value) {
    return 'Seuil de détection ($value)';
  }

  @override
  String get monitorControllersTitle => 'Surveiller les Manettes de Jeu';

  @override
  String get monitorControllersDescription =>
      'Détecter les manettes Xbox/XInput';

  @override
  String get monitorHIDTitle => 'Surveiller les Périphériques HID';

  @override
  String get monitorHIDDescription =>
      'Détecter volants, tablettes, périphériques personnalisés';

  @override
  String get setIdleTimeoutTitle => 'Définir le Délai d\'Inactivité';

  @override
  String get idleTimeoutDialogDescription =>
      'Choisissez combien de temps attendre avant de vous considérer inactif :';

  @override
  String get seconds30 => '30 secondes';

  @override
  String get minute1 => '1 minute';

  @override
  String get minutes2 => '2 minutes';

  @override
  String get minutes5 => '5 minutes';

  @override
  String get minutes10 => '10 minutes';

  @override
  String get customOption => 'Personnalisé';

  @override
  String get customDurationTitle => 'Durée Personnalisée';

  @override
  String get minutesLabel => 'Minutes';

  @override
  String get secondsLabel => 'Secondes';

  @override
  String get minAbbreviation => 'min';

  @override
  String get secAbbreviation => 'sec';

  @override
  String totalLabel(String duration) {
    return 'Total : $duration';
  }

  @override
  String minimumError(String value) {
    return 'Le minimum est $value';
  }

  @override
  String maximumError(String value) {
    return 'Le maximum est $value';
  }

  @override
  String rangeInfo(String min, String max) {
    return 'Plage : $min - $max';
  }

  @override
  String get saveButton => 'Enregistrer';

  @override
  String timeFormatSeconds(int seconds) {
    return '${seconds}s';
  }

  @override
  String get timeFormatMinute => '1 min';

  @override
  String timeFormatMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String timeFormatMinutesSeconds(int minutes, int seconds) {
    return '$minutes min ${seconds}s';
  }

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get themeSystem => 'Système';

  @override
  String get themeTitle => 'Thème';

  @override
  String get themeDescription => 'Thème de couleur de l\'application';

  @override
  String get voiceGenderTitle => 'Genre de la voix';

  @override
  String get voiceGenderDescription =>
      'Choisissez le genre de la voix pour les notifications du minuteur';

  @override
  String get voiceGenderMale => 'Homme';

  @override
  String get voiceGenderFemale => 'Femme';

  @override
  String get alertsLimitsSubtitle =>
      'Gérez vos limites de temps d\'écran et vos notifications';

  @override
  String get applicationsSubtitle => 'Gérez vos applications suivies';

  @override
  String applicationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count applications',
      one: '1 application',
    );
    return '$_temp0';
  }

  @override
  String get noApplicationsFound => 'Aucune application trouvée';

  @override
  String get tryAdjustingFilters => 'Essayez d\'ajuster vos filtres';

  @override
  String get configureAppSettings =>
      'Configurer les paramètres de l\'application';

  @override
  String get behaviorSection => 'Comportement';

  @override
  String helpSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count questions dans 7 catégories',
      one: '1 question dans 7 catégories',
    );
    return '$_temp0';
  }

  @override
  String get searchForHelp => 'Rechercher de l\'aide...';

  @override
  String get quickNavGeneral => 'Général';

  @override
  String get quickNavApps => 'Applications';

  @override
  String get quickNavReports => 'Rapports';

  @override
  String get quickNavFocus => 'Focus';

  @override
  String get noResultsFound => 'Aucun résultat trouvé';

  @override
  String get tryDifferentKeywords =>
      'Essayez de rechercher avec différents mots-clés';

  @override
  String get clearSearch => 'Effacer la Recherche';

  @override
  String get greetingMorning => 'Bonjour ! Voici votre résumé d\'activité.';

  @override
  String get greetingAfternoon =>
      'Bon après-midi ! Voici votre résumé d\'activité.';

  @override
  String get greetingEvening => 'Bonsoir ! Voici votre résumé d\'activité.';

  @override
  String get screenTimeProgress => 'Temps\nd\'Écran';

  @override
  String get productiveScoreProgress => 'Score de\nProductivité';

  @override
  String get focusModeSubtitle => 'Restez concentré, soyez productif';

  @override
  String get thisWeek => 'Cette semaine';

  @override
  String get sessions => 'Sessions';

  @override
  String get totalTime => 'Temps total';

  @override
  String get avgLength => 'Durée Moyenne';

  @override
  String get focusTime => 'Temps de Concentration';

  @override
  String get paused => 'En Pause';

  @override
  String get shortBreakStatus => 'Courte Pause';

  @override
  String get longBreakStatus => 'Longue Pause';

  @override
  String get readyToFocus => 'Prêt à se Concentrer';

  @override
  String get focus => 'Concentration';

  @override
  String get restartSession => 'Redémarrer la Session';

  @override
  String get skipToNext => 'Passer au Suivant';

  @override
  String get settings => 'Paramètres';

  @override
  String sessionsCompleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessions terminées',
      one: '1 session terminée',
    );
    return '$_temp0';
  }

  @override
  String get focusModePreset => 'Préréglage du Mode Focus';

  @override
  String get focusDuration => 'Durée de Concentration';

  @override
  String minutesFormat(int minutes) {
    return '$minutes min';
  }

  @override
  String get shortBreakDuration => 'Courte Pause';

  @override
  String get longBreakDuration => 'Longue Pause';

  @override
  String get enableSounds => 'Activer les Sons';

  @override
  String get focus_mode_this_week => 'Cette Semaine';

  @override
  String get focus_mode_best_day => 'Meilleur Jour';

  @override
  String focus_mode_sessions_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessions',
      one: '1 session',
      zero: '0 session',
    );
    return '$_temp0';
  }

  @override
  String get focus_mode_no_data_yet => 'Aucune donnée pour le moment';

  @override
  String get chart_current => 'Actuel';

  @override
  String get chart_previous => 'Précédent';

  @override
  String get permission_error => 'Erreur d\'Autorisation';

  @override
  String get notification_permission_denied =>
      'Autorisation de Notification Refusée';

  @override
  String get notification_permission_denied_message =>
      'ScreenTime a besoin de l\'autorisation de notification pour vous envoyer des alertes et des rappels.\n\nSouhaitez-vous ouvrir les Paramètres Système pour activer les notifications?';

  @override
  String get notification_permission_denied_hint =>
      'Ouvrez les Paramètres Système pour activer les notifications de ScreenTime.';

  @override
  String get notification_permission_required =>
      'Autorisation de Notification Requise';

  @override
  String get notification_permission_required_message =>
      'ScreenTime a besoin de l\'autorisation pour vous envoyer des notifications.';

  @override
  String get open_settings => 'Ouvrir les Paramètres';

  @override
  String get allow_notifications => 'Autoriser les Notifications';

  @override
  String get permission_allowed => 'Autorisé';

  @override
  String get permission_denied => 'Refusé';

  @override
  String get permission_not_set => 'Non Défini';

  @override
  String get on => 'Activé';

  @override
  String get off => 'Désactivé';

  @override
  String get enable_notification_permission_hint =>
      'Activez l\'autorisation de notification pour recevoir des alertes';

  @override
  String minutes_format(int minutes) {
    return '$minutes min';
  }

  @override
  String get chart_average => 'Moyenne';

  @override
  String get chart_peak => 'Pic';

  @override
  String get chart_lowest => 'Le plus bas';

  @override
  String get active => 'Actif';

  @override
  String get disabled => 'Désactivé';

  @override
  String get advanced_options => 'Options Avancées';

  @override
  String get sync_ready => 'Synchronisation Prête';

  @override
  String get success => 'Succès';

  @override
  String get destructive_badge => 'Destructif';

  @override
  String get recommended_badge => 'Recommandé';

  @override
  String get safe_badge => 'Sûr';

  @override
  String get overview => 'Aperçu';

  @override
  String get patterns => 'Modèles';

  @override
  String get apps => 'Applications';

  @override
  String get sortAscending => 'Trier Croissant';

  @override
  String get sortDescending => 'Trier Décroissant';

  @override
  String applicationsShowing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count applications affichées',
      one: '1 application affichée',
      zero: '0 application affichée',
    );
    return '$_temp0';
  }

  @override
  String valueLabel(String value) {
    return 'Valeur : $value';
  }

  @override
  String appsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count applications',
      one: '1 application',
      zero: '0 application',
    );
    return '$_temp0';
  }

  @override
  String categoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count catégories',
      one: '1 catégorie',
      zero: '0 catégorie',
    );
    return '$_temp0';
  }

  @override
  String get systemNotificationsDisabled =>
      'Les notifications système sont désactivées. Activez-les dans les Réglages système pour les alertes de concentration.';

  @override
  String get openSystemSettings => 'Ouvrir les Réglages Système';

  @override
  String get appNotificationsDisabled =>
      'Les notifications sont désactivées dans les paramètres de l\'application. Activez-les pour recevoir des alertes de concentration.';

  @override
  String get goToSettings => 'Aller aux Paramètres';

  @override
  String get focusModeNotificationsDisabled =>
      'Les notifications du mode concentration sont désactivées. Activez-les pour recevoir des alertes de session.';

  @override
  String get notificationsDisabled => 'Notifications Désactivées';

  @override
  String get dontShowAgain => 'Ne plus afficher';

  @override
  String get systemSettingsRequired => 'Réglages Système Requis';

  @override
  String get notificationsDisabledSystemLevel =>
      'Les notifications sont désactivées au niveau du système. Pour activer :';

  @override
  String get step1OpenSystemSettings =>
      '1. Ouvrir les Réglages Système (Préférences Système)';

  @override
  String get step2GoToNotifications => '2. Aller aux Notifications';

  @override
  String get step3FindApp => '3. Trouver et sélectionner Scolect';

  @override
  String get step4EnableNotifications =>
      '4. Activer \"Autoriser les notifications\"';

  @override
  String get returnToAppMessage =>
      'Puis revenez à cette application et les notifications fonctionneront.';

  @override
  String get gotIt => 'Compris';

  @override
  String get noSessionsYet => 'Aucune session pour le moment';

  @override
  String applicationsTracked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count applications suivies',
      one: '1 application suivie',
      zero: '0 application suivie',
    );
    return '$_temp0';
  }

  @override
  String get applicationHeader => 'Application';

  @override
  String get currentUsageHeader => 'Utilisation Actuelle';

  @override
  String get dailyLimitHeader => 'Limite Quotidienne';

  @override
  String get edit => 'Modifier';

  @override
  String get showPopupNotifications =>
      'Afficher les notifications contextuelles';

  @override
  String get moreFrequentReminders => 'Rappels plus fréquents';

  @override
  String get playSoundWithAlerts => 'Jouer un son avec les alertes';

  @override
  String get systemTrayNotifications => 'Notifications dans la barre système';

  @override
  String screenTimeUsed(String current, String limit) {
    return '$current / $limit utilisé';
  }

  @override
  String get todaysScreenTime => 'Temps d\'Écran Aujourd\'hui';

  @override
  String get activeLimits => 'Limites Actives';

  @override
  String get nearLimit => 'Proche de la Limite';

  @override
  String get colorPickerSpectrum => 'Spectre';

  @override
  String get colorPickerPresets => 'Préréglages';

  @override
  String get colorPickerSliders => 'Curseurs';

  @override
  String get colorPickerBasicColors => 'Couleurs de Base';

  @override
  String get colorPickerExtendedPalette => 'Palette Étendue';

  @override
  String get colorPickerRed => 'Rouge';

  @override
  String get colorPickerGreen => 'Vert';

  @override
  String get colorPickerBlue => 'Bleu';

  @override
  String get colorPickerHue => 'Teinte';

  @override
  String get colorPickerSaturation => 'Saturation';

  @override
  String get colorPickerBrightness => 'Luminosité';

  @override
  String get colorPickerHexColor => 'Couleur Hexadécimale';

  @override
  String get colorPickerHexPlaceholder => 'RRVVBB';

  @override
  String get colorPickerRGB => 'RVB';

  @override
  String get select => 'Sélectionner';

  @override
  String get themeCustomization => 'Personnalisation du Thème';

  @override
  String get chooseThemePreset => 'Choisir un Thème Prédéfini';

  @override
  String get yourCustomThemes => 'Vos Thèmes Personnalisés';

  @override
  String get createCustomTheme => 'Créer un Thème Personnalisé';

  @override
  String get designOwnColorScheme =>
      'Concevez votre propre palette de couleurs';

  @override
  String get newTheme => 'Nouveau Thème';

  @override
  String get editCurrentTheme => 'Modifier le Thème Actuel';

  @override
  String customizeColorsFor(String themeName) {
    return 'Personnaliser les couleurs pour $themeName';
  }

  @override
  String customThemeNumber(int number) {
    return 'Thème Personnalisé $number';
  }

  @override
  String get deleteCustomTheme => 'Supprimer le Thème Personnalisé';

  @override
  String confirmDeleteTheme(String themeName) {
    return 'Êtes-vous sûr de vouloir supprimer \"$themeName\" ?';
  }

  @override
  String get delete => 'Supprimer';

  @override
  String get customizeTheme => 'Personnaliser le Thème';

  @override
  String get preview => 'Aperçu';

  @override
  String get themeName => 'Nom du Thème';

  @override
  String get brandColors => 'Couleurs de Marque';

  @override
  String get lightTheme => 'Thème Clair';

  @override
  String get darkTheme => 'Thème Sombre';

  @override
  String get reset => 'Réinitialiser';

  @override
  String get saveTheme => 'Enregistrer le Thème';

  @override
  String get customTheme => 'Thème Personnalisé';

  @override
  String get primaryColors => 'Couleurs Principales';

  @override
  String get primaryColorsDesc =>
      'Couleurs d\'accentuation principales utilisées dans toute l\'application';

  @override
  String get primaryAccent => 'Accent Principal';

  @override
  String get primaryAccentDesc =>
      'Couleur de marque principale, boutons, liens';

  @override
  String get secondaryAccent => 'Accent Secondaire';

  @override
  String get secondaryAccentDesc => 'Accent complémentaire pour les dégradés';

  @override
  String get semanticColors => 'Couleurs Sémantiques';

  @override
  String get semanticColorsDesc =>
      'Couleurs qui transmettent un sens et un état';

  @override
  String get successColor => 'Couleur de Succès';

  @override
  String get successColorDesc => 'Actions positives, confirmations';

  @override
  String get warningColor => 'Couleur d\'Avertissement';

  @override
  String get warningColorDesc => 'Prudence, états en attente';

  @override
  String get errorColor => 'Couleur d\'Erreur';

  @override
  String get errorColorDesc => 'Erreurs, actions destructrices';

  @override
  String get backgroundColors => 'Couleurs d\'Arrière-plan';

  @override
  String get backgroundColorsLightDesc =>
      'Surfaces d\'arrière-plan principales pour le mode clair';

  @override
  String get backgroundColorsDarkDesc =>
      'Surfaces d\'arrière-plan principales pour le mode sombre';

  @override
  String get background => 'Arrière-plan';

  @override
  String get backgroundDesc => 'Arrière-plan principal de l\'application';

  @override
  String get surface => 'Surface';

  @override
  String get surfaceDesc => 'Cartes, dialogues, surfaces élevées';

  @override
  String get surfaceSecondary => 'Surface Secondaire';

  @override
  String get surfaceSecondaryDesc => 'Cartes secondaires, barres latérales';

  @override
  String get border => 'Bordure';

  @override
  String get borderDesc => 'Diviseurs, bordures de cartes';

  @override
  String get textColors => 'Couleurs de Texte';

  @override
  String get textColorsLightDesc =>
      'Couleurs de typographie pour le mode clair';

  @override
  String get textColorsDarkDesc =>
      'Couleurs de typographie pour le mode sombre';

  @override
  String get textPrimary => 'Texte Principal';

  @override
  String get textPrimaryDesc => 'Titres, texte important';

  @override
  String get textSecondary => 'Texte Secondaire';

  @override
  String get textSecondaryDesc => 'Descriptions, légendes';

  @override
  String previewMode(String mode) {
    return 'Aperçu : Mode $mode';
  }

  @override
  String get dark => 'Sombre';

  @override
  String get light => 'Clair';

  @override
  String get sampleCardTitle => 'Titre de Carte Exemple';

  @override
  String get sampleSecondaryText =>
      'Ceci est un texte secondaire qui apparaît en dessous.';

  @override
  String get primary => 'Principal';

  @override
  String get secondary => 'Secondaire';

  @override
  String get warning => 'Avertissement';

  @override
  String get launchAtStartupTitle => 'Lancer au démarrage';

  @override
  String get launchAtStartupDescription =>
      'Démarrer automatiquement Scolect lorsque vous vous connectez à votre ordinateur';

  @override
  String get inputMonitoringPermissionTitle =>
      'Surveillance du clavier indisponible';

  @override
  String get inputMonitoringPermissionDescription =>
      'Activez l’autorisation de surveillance des entrées pour suivre l’activité du clavier. Actuellement, seule la souris est surveillée.';

  @override
  String get openSettings => 'Ouvrir les réglages';

  @override
  String get permissionGrantedTitle => 'Autorisation accordée';

  @override
  String get permissionGrantedDescription =>
      'L’application doit redémarrer pour que la surveillance des entrées soit effective.';

  @override
  String get continueButton => 'Continuer';

  @override
  String get restartRequiredTitle => 'Redémarrage requis';

  @override
  String get restartRequiredDescription =>
      'Pour activer la surveillance du clavier, l’application doit redémarrer. Ceci est requis par macOS.';

  @override
  String get restartNote =>
      'L’application se relancera automatiquement après le redémarrage.';

  @override
  String get restartNow => 'Redémarrer maintenant';

  @override
  String get restartLater => 'Redémarrer plus tard';

  @override
  String get restartFailedTitle => 'Échec du redémarrage';

  @override
  String get restartFailedMessage =>
      'Impossible de redémarrer automatiquement l’application. Quittez-la (Cmd+Q) et relancez-la manuellement.';

  @override
  String get exportAnalyticsReport => 'Exporter le Rapport d\'Analyse';

  @override
  String get chooseExportFormat => 'Choisissez le format d\'exportation :';

  @override
  String get beautifulExcelReport => 'Magnifique Rapport Excel';

  @override
  String get beautifulExcelReportDescription =>
      'Feuille de calcul colorée et magnifique avec graphiques, emojis et insights ✨';

  @override
  String get excelReportIncludes => 'Le rapport Excel comprend :';

  @override
  String get summarySheetDescription =>
      '📊 Feuille de Résumé - Métriques clés avec tendances';

  @override
  String get dailyBreakdownDescription =>
      '📅 Détail Quotidien - Modèles d\'utilisation visuels';

  @override
  String get appsSheetDescription =>
      '📱 Feuille Apps - Classements détaillés des applications';

  @override
  String get insightsDescription =>
      '💡 Insights - Recommandations intelligentes';

  @override
  String get beautifulExcelExportSuccess =>
      'Magnifique rapport Excel exporté avec succès ! 🎉';

  @override
  String failedToExportReport(String error) {
    return 'Échec de l\'exportation du rapport : $error';
  }

  @override
  String get exporting => 'Exportation...';

  @override
  String get exportExcel => 'Exporter Excel';

  @override
  String get saveAnalyticsReport => 'Enregistrer le Rapport d\'Analyse';

  @override
  String analyticsReportFileName(String timestamp) {
    return 'rapport_analytique_$timestamp.xlsx';
  }

  @override
  String get usageAnalyticsReportTitle => 'RAPPORT D\'ANALYSE D\'UTILISATION';

  @override
  String get generated => 'Généré :';

  @override
  String get period => 'Période :';

  @override
  String dateRangeValue(String startDate, String endDate) {
    return '$startDate au $endDate';
  }

  @override
  String get keyMetrics => 'MÉTRIQUES CLÉS';

  @override
  String get metric => 'Métrique';

  @override
  String get value => 'Valeur';

  @override
  String get change => 'Changement';

  @override
  String get trend => 'Tendance';

  @override
  String get productivityRate => 'Taux de Productivité';

  @override
  String get trendUp => 'Hausse';

  @override
  String get trendDown => 'Baisse';

  @override
  String get trendExcellent => 'Excellent';

  @override
  String get trendGood => 'Bon';

  @override
  String get trendNeedsImprovement => 'À Améliorer';

  @override
  String get trendActive => 'Actif';

  @override
  String get trendNone => 'Aucun';

  @override
  String get trendTop => 'Top';

  @override
  String get category => 'Catégorie';

  @override
  String get percentage => 'Pourcentage';

  @override
  String get visual => 'Visuel';

  @override
  String get statistics => 'STATISTIQUES';

  @override
  String get averageDaily => 'Moyenne Quotidienne';

  @override
  String get highestDay => 'Jour le Plus Élevé';

  @override
  String get lowestDay => 'Jour le Plus Bas';

  @override
  String get day => 'Jour';

  @override
  String get applicationUsageDetails =>
      'DÉTAILS D\'UTILISATION DES APPLICATIONS';

  @override
  String get totalApps => 'Total des Apps :';

  @override
  String get productiveApps => 'Apps Productives :';

  @override
  String get rank => 'Rang';

  @override
  String get application => 'Application';

  @override
  String get time => 'Temps';

  @override
  String get percentOfTotal => '% du Total';

  @override
  String get type => 'Type';

  @override
  String get usageLevel => 'Niveau d\'Utilisation';

  @override
  String get leisure => 'Loisir';

  @override
  String get usageLevelVeryHigh => 'Très Élevé ||||||||';

  @override
  String get usageLevelHigh => 'Élevé ||||||';

  @override
  String get usageLevelMedium => 'Moyen ||||';

  @override
  String get usageLevelLow => 'Faible ||';

  @override
  String get keyInsightsTitle => 'PERSPECTIVES ET RECOMMANDATIONS CLÉS';

  @override
  String get personalizedRecommendations => 'RECOMMANDATIONS PERSONNALISÉES';

  @override
  String insightHighDailyUsage(String hours) {
    return 'Utilisation Quotidienne Élevée : Vous utilisez en moyenne $hours heures par jour';
  }

  @override
  String insightLowDailyUsage(String hours) {
    return 'Faible Utilisation Quotidienne : En moyenne $hours heures par jour - excellent équilibre !';
  }

  @override
  String insightModerateUsage(String hours) {
    return 'Utilisation Modérée : En moyenne $hours heures de temps d\'écran par jour';
  }

  @override
  String insightExcellentProductivity(String percentage) {
    return 'Excellente Productivité : $percentage% de votre temps d\'écran est du travail productif !';
  }

  @override
  String insightGoodProductivity(String percentage) {
    return 'Bonne Productivité : $percentage% de votre temps d\'écran est productif';
  }

  @override
  String insightLowProductivity(String percentage) {
    return 'Alerte Faible Productivité : Seulement $percentage% du temps d\'écran est productif';
  }

  @override
  String insightFocusSessions(int count, String avgPerDay) {
    return 'Sessions de Concentration : $count sessions complétées ($avgPerDay par jour en moyenne)';
  }

  @override
  String insightGreatFocusHabit(int count) {
    return 'Excellente Habitude de Concentration : Vous avez construit une routine incroyable avec $count sessions complétées !';
  }

  @override
  String get insightNoFocusSessions =>
      'Aucune Session de Concentration : Pensez à utiliser le mode concentration pour augmenter votre productivité';

  @override
  String insightScreenTimeTrend(String direction, String percentage) {
    return 'Tendance Temps d\'Écran : Votre utilisation a $direction de $percentage% par rapport à la période précédente';
  }

  @override
  String insightProductiveTimeTrend(String direction, String percentage) {
    return 'Tendance Temps Productif : Votre temps productif a $direction de $percentage% par rapport à la période précédente';
  }

  @override
  String get directionIncreased => 'augmenté';

  @override
  String get directionDecreased => 'diminué';

  @override
  String insightTopCategory(String category, String percentage) {
    return 'Catégorie Principale : $category domine avec $percentage% de votre temps total';
  }

  @override
  String insightMostUsedApp(
      String appName, String percentage, String duration) {
    return 'App la Plus Utilisée : $appName représente $percentage% de votre temps ($duration)';
  }

  @override
  String insightUsageVaries(String highDay, String multiplier, String lowDay) {
    return 'L\'Utilisation Varie Significativement : $highDay avait ${multiplier}x plus d\'utilisation que $lowDay';
  }

  @override
  String get insightNoInsights => 'Aucune perspective significative disponible';

  @override
  String get recScheduleFocusSessions =>
      'Essayez de planifier plus de sessions de concentration tout au long de la journée pour augmenter la productivité';

  @override
  String get recSetAppLimits =>
      'Envisagez de définir des limites sur les applications de loisir';

  @override
  String get recAimForFocusSessions =>
      'Visez au moins 1-2 sessions de concentration par jour pour créer une habitude constante';

  @override
  String get recTakeBreaks =>
      'Votre temps d\'écran quotidien est assez élevé. Essayez de prendre des pauses régulières en utilisant la règle 20-20-20';

  @override
  String get recSetDailyGoals =>
      'Envisagez de définir des objectifs quotidiens de temps d\'écran pour réduire progressivement l\'utilisation';

  @override
  String get recBalanceEntertainment =>
      'Les apps de divertissement occupent une grande partie de votre temps. Envisagez d\'équilibrer avec des activités plus productives';

  @override
  String get recReviewUsagePatterns =>
      'Votre temps d\'écran a considérablement augmenté. Examinez vos habitudes d\'utilisation et fixez des limites';

  @override
  String get recScheduleFocusedWork =>
      'Votre temps productif a diminué. Essayez de planifier des blocs de travail concentré dans votre calendrier';

  @override
  String get recKeepUpGreatWork =>
      'Continuez comme ça ! Vos habitudes de temps d\'écran semblent saines';

  @override
  String get recContinueFocusSessions =>
      'Continuez à utiliser les sessions de concentration pour maintenir la productivité';

  @override
  String get sheetSummary => 'Résumé';

  @override
  String get sheetDailyBreakdown => 'Détail Quotidien';

  @override
  String get sheetApps => 'Apps';

  @override
  String get sheetInsights => 'Perspectives';

  @override
  String get statusHeader => 'Statut';

  @override
  String workSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessions de travail',
      one: '$count session de travail',
    );
    return '$_temp0';
  }

  @override
  String get complete => 'Terminé';

  @override
  String get inProgress => 'En cours';

  @override
  String get workTime => 'Temps de travail';

  @override
  String get breakTime => 'Temps de pause';

  @override
  String get phasesCompleted => 'Phases terminées';

  @override
  String hourMinuteFormat(String hours, String minutes) {
    return '$hours h $minutes min';
  }

  @override
  String hourOnlyFormat(String hours) {
    return '$hours h';
  }

  @override
  String minuteFormat(String minutes) {
    return '$minutes min';
  }

  @override
  String sessionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessions',
      one: '$count session',
    );
    return '$_temp0';
  }

  @override
  String get workPhases => 'Phases de travail';

  @override
  String get averageLength => 'Durée moyenne';

  @override
  String get mostProductive => 'Plus productif';

  @override
  String get work => 'Travail';

  @override
  String get breaks => 'Pauses';

  @override
  String get none => 'Aucun';

  @override
  String minuteShortFormat(String minutes) {
    return '${minutes}m';
  }

  @override
  String get importTheme => 'Importer le thème';

  @override
  String get exportTheme => 'Exporter le thème';

  @override
  String get import => 'Importer';

  @override
  String get export => 'Exporter';

  @override
  String get chooseExportMethod => 'Choisissez comment exporter votre thème :';

  @override
  String get saveAsFile => 'Enregistrer en fichier';

  @override
  String get saveThemeAsJSONFile =>
      'Enregistrer le thème en fichier JSON sur votre appareil';

  @override
  String get copyToClipboard => 'Copier dans le presse-papiers';

  @override
  String get copyThemeJSONToClipboard =>
      'Copier les données du thème dans le presse-papiers';

  @override
  String get share => 'Partager';

  @override
  String get shareThemeViaSystemSheet =>
      'Partager le thème via la feuille de partage système';

  @override
  String get chooseImportMethod => 'Choisissez comment importer un thème :';

  @override
  String get loadFromFile => 'Charger depuis un fichier';

  @override
  String get selectJSONFileFromDevice =>
      'Sélectionnez un fichier JSON de thème depuis votre appareil';

  @override
  String get pasteFromClipboard => 'Coller depuis le presse-papiers';

  @override
  String get importFromClipboardJSON =>
      'Importer le thème depuis les données JSON du presse-papiers';

  @override
  String get importFromFile => 'Importer le thème depuis un fichier';

  @override
  String get clipboardImportTitle => 'Importer depuis le presse-papiers';

  @override
  String get clipboardImportDescription =>
      'Collez ou modifiez les données JSON du thème ci-dessous :';

  @override
  String get clipboardImportPlaceholder => 'Collez le JSON du thème ici...';

  @override
  String clipboardImportErrorLoadFailed(String error) {
    return 'Échec du chargement du presse-papiers : $error';
  }

  @override
  String get clipboardImportErrorNotJsonObject => 'Un objet JSON était attendu';

  @override
  String clipboardImportErrorMissingField(String field) {
    return 'Champ requis manquant : $field';
  }

  @override
  String get clipboardImportErrorInvalidJson => 'Format JSON invalide';

  @override
  String get clipboardImportValidData => 'Données de thème valides';

  @override
  String get themeCreatedSuccessfully => 'Thème créé avec succès !';

  @override
  String get themeUpdatedSuccessfully => 'Thème mis à jour avec succès !';

  @override
  String get themeDeletedSuccessfully => 'Thème supprimé avec succès !';

  @override
  String get themeExportedSuccessfully => 'Thème exporté avec succès !';

  @override
  String get themeCopiedToClipboard => 'Thème copié dans le presse-papiers !';

  @override
  String themeImportedSuccessfully(String themeName) {
    return 'Thème « $themeName » importé avec succès !';
  }

  @override
  String get noThemeDataFound => 'Aucune donnée de thème trouvée';

  @override
  String get invalidThemeFormat =>
      'Format de thème invalide. Veuillez vérifier les données JSON.';

  @override
  String get trackingModeTitle => 'Mode de suivi';

  @override
  String get trackingModeDescription =>
      'Choisissez comment l\'utilisation de l\'application est suivie';

  @override
  String get trackingModePolling => 'Standard (Faibles ressources)';

  @override
  String get trackingModePrecise => 'Précis (Haute précision)';

  @override
  String get trackingModePollingHint =>
      'Vérifie chaque minute - faible utilisation des ressources';

  @override
  String get trackingModePreciseHint =>
      'Suivi en temps réel - plus de précision, plus de ressources';

  @override
  String get trackingModeChangeError =>
      'Échec du changement de mode de suivi. Veuillez réessayer.';

  @override
  String get errorTitle => 'Erreur';

  @override
  String get monitorKeyboardTitle => 'Surveiller le Clavier';

  @override
  String get monitorKeyboardDescription =>
      'Suivre l\'activité du clavier pour détecter la présence de l\'utilisateur';

  @override
  String get changelogWhatsNew => 'Nouveautés';

  @override
  String changelogReleasedOn(String date) {
    return 'Publié le $date';
  }

  @override
  String get changelogNoContent =>
      'Aucun journal des modifications disponible pour cette version.';

  @override
  String get changelogUnableToLoad =>
      'Impossible de charger le journal des modifications';

  @override
  String get changelogErrorDescription =>
      'Impossible de récupérer le journal des modifications pour cette version. Veuillez vérifier votre connexion internet ou consulter la page des versions GitHub.';

  @override
  String get allTracking => 'Toutes les apps';

  @override
  String get notTracking => 'Non suivies';

  @override
  String get allVisibility => 'Toutes';

  @override
  String get visible => 'Visibles';

  @override
  String get hidden => 'Masquées';

  @override
  String get todaysLimitUsage => 'Utilisation de la limite du jour';

  @override
  String get thisWeekAtAGlance => 'Cette semaine en un coup d\'œil';

  @override
  String get hourlyActivityHeatmap => 'Carte thermique d\'activité horaire';

  @override
  String get productivityScore => 'Score de productivité';

  @override
  String get streaks => 'Séries';

  @override
  String get weekOverWeek => 'Semaine après semaine';

  @override
  String get sameAsLastWeek => 'Identique à la semaine dernière';

  @override
  String moreUsageThanLastWeek(String percent) {
    return '$percent% de plus que la semaine dernière';
  }

  @override
  String lessUsageThanLastWeek(String percent) {
    return '$percent% de moins que la semaine dernière';
  }

  @override
  String limitExceededBy(String duration) {
    return 'Limite dépassée de $duration';
  }

  @override
  String timeRemaining(String duration) {
    return '$duration restant';
  }

  @override
  String get totalSessions => 'Sessions totales';

  @override
  String get avgSession => 'Session moyenne';

  @override
  String get mostActive => 'Le plus actif';

  @override
  String get peakUsage => 'Utilisation maximale';

  @override
  String get dailyAverage => 'Moyenne quotidienne';

  @override
  String get daysUsedInARow => 'Jours d\'utilisation consécutifs';

  @override
  String get daysSingular => 'jour';

  @override
  String get daysPlural => 'jours';

  @override
  String get daysOverLimitInARow => 'Jours consécutifs au-dessus de la limite';

  @override
  String get withinLimitAllWeek => 'Dans la limite toute la semaine';

  @override
  String get productivityScoreGreat => 'Excellent';

  @override
  String get productivityScoreModerate => 'Modéré';

  @override
  String get productivityScoreNeedsAttention => 'Attention requise';

  @override
  String get productiveAppMotivation =>
      'Application productive — continuez ainsi';

  @override
  String get nonProductiveAppSuggestion =>
      'Non productive — envisagez de réduire';

  @override
  String get legendUsage => 'Utilisation';

  @override
  String get legendAverage => 'Moyenne';

  @override
  String get legendLimit => 'Limite';

  @override
  String get chartPeak => 'Maximum';

  @override
  String overLimitBy(String duration) {
    return '+$duration au-dessus de la limite';
  }

  @override
  String get noData => 'Aucune donnée';

  @override
  String get yesterday => 'Hier';

  @override
  String get changelog => 'Journal des modifications';

  @override
  String get exportingLabel => 'Exportation en cours...';

  @override
  String get exportExcelLabel => 'Exporter Excel';

  @override
  String get dailyResetTimeTitle => 'Heure de réinitialisation quotidienne';

  @override
  String get dailyResetTimeDescription =>
      'Définissez l\'heure à laquelle le compteur de temps d\'écran se réinitialise pour une nouvelle journée.';

  @override
  String narrativeTodaySpent(String timeStr) {
    return 'Aujourd\'hui, vous avez passé $timeStr sur votre ordinateur.';
  }

  @override
  String narrativeMostFocused(String start, String end) {
    return 'Votre période la plus concentrée était de $start à $end.';
  }

  @override
  String narrativeFocusSessions(
      int focusSessions, int focusSessionsCount, int fsMinutes) {
    String _temp0 = intl.Intl.pluralLogic(
      focusSessionsCount,
      locale: localeName,
      other: 'sessions',
      one: 'session',
    );
    return 'Vous avez terminé $focusSessions $_temp0 de concentration pour un total de ${fsMinutes}m.';
  }

  @override
  String narrativeCheckedAppShort(String topAppName, int topAppOpenCount) {
    return 'Vous avez consulté $topAppName $topAppOpenCount fois mais avec des visites courtes.';
  }

  @override
  String narrativeCheckedAppLong(
      String topAppName, int topAppOpenCount, int topAppOpenCountPlural) {
    String _temp0 = intl.Intl.pluralLogic(
      topAppOpenCountPlural,
      locale: localeName,
      other: 'sessions',
      one: 'session',
    );
    return 'La majeure partie de votre temps sur $topAppName s\'est déroulée en $topAppOpenCount $_temp0.';
  }

  @override
  String get narrativeToneSolid => 'Journée solide.';

  @override
  String get narrativeToneDecent => 'Progrès correct.';

  @override
  String get narrativeToneLight => 'Journée légère — rien de mal à cela.';

  @override
  String get narrativeToneImprove => 'Place à l\'amélioration demain.';

  @override
  String get habitDnaTitle => 'Votre ADN d\'habitudes';

  @override
  String habitDnaAnalyzed(int daysAnalyzed) {
    return '${daysAnalyzed}j analysés';
  }

  @override
  String get habitDnaChronotype => 'Chronotype';

  @override
  String get habitDnaWorkStyle => 'Style de Travail';

  @override
  String get habitDnaPeakFocus => 'Concentration Maximale';

  @override
  String get habitDnaAvgSession => 'Session Moyenne';

  @override
  String get habitDnaBestDay => 'Meilleur Jour';

  @override
  String get habitDnaRoughDay => 'Journée Difficile';

  @override
  String habitDnaKryptonite(String appName) {
    return 'Distraction principale: $appName';
  }

  @override
  String get chronotypeMorning => 'Lève-tôt';

  @override
  String get chronotypeAfternoon => 'Pic de l\'après-midi';

  @override
  String get chronotypeNight => 'Couche-tard';

  @override
  String get chronotypeMixed => 'Mixte';

  @override
  String get workStyleDeep => 'Concentration Profonde';

  @override
  String get workStyleSwitcher => 'Multitâche';

  @override
  String get workStyleBalanced => 'Équilibré';

  @override
  String timeFormatAm(int hour) {
    return '$hour AM';
  }

  @override
  String timeFormatPm(int hour) {
    return '$hour PM';
  }

  @override
  String get timeFormatMidnight => 'Minuit';

  @override
  String get timeFormatNoon => 'Midi';

  @override
  String get weeklyStoryTitle => 'Cette Semaine';

  @override
  String weeklyStoryWeekNumber(int weekNumber) {
    return 'Semaine $weekNumber';
  }

  @override
  String weeklyStoryHeadline(int weekNumber, String timeStr) {
    return 'Semaine $weekNumber — $timeStr d\'écran jusqu\'à présent.';
  }

  @override
  String weeklyStoryReclaimed(String diff) {
    return 'Vous avez récupéré $diff par rapport à la Semaine 1.';
  }

  @override
  String weeklyStoryUp(String diff) {
    return 'Le temps d\'écran a augmenté de $diff par rapport à la Semaine 1.';
  }

  @override
  String weeklyStoryImprovementArea(String timeLabel, String worstCat) {
    return 'Encore à travailler : $timeLabel dans $worstCat.';
  }

  @override
  String get weekdayNameMonday => 'Lundi';

  @override
  String get weekdayNameTuesday => 'Mardi';

  @override
  String get weekdayNameWednesday => 'Mercredi';

  @override
  String get weekdayNameThursday => 'Jeudi';

  @override
  String get weekdayNameFriday => 'Vendredi';

  @override
  String get weekdayNameSaturday => 'Samedi';

  @override
  String get weekdayNameSunday => 'Dimanche';

  @override
  String get weekdayNameUnknown => 'ce jour-là';

  @override
  String get browserTitle => 'Navigateur';

  @override
  String get browserWebsiteTracking => 'Suivi des sites web';

  @override
  String get browserSubtitle =>
      'Suivez et gérez votre utilisation des sites web';

  @override
  String get browserToday => 'Aujourd\'hui';

  @override
  String get browserSites => 'Sites';

  @override
  String get browserSevenDayActivity => 'Activité sur 7 jours';

  @override
  String get browserExtensionSettings => 'Paramètres de l\'extension';

  @override
  String get browserSyncing => 'Synchronisation';

  @override
  String get browserTabOverview => 'Aperçu';

  @override
  String get browserTabWebsites => 'Sites web';

  @override
  String get browserTabCategories => 'Catégories';

  @override
  String get browserTabLimits => 'Limites';

  @override
  String get browserTabHistory => 'Historique';

  @override
  String get browserHistoryTitle => 'Aperçu hebdomadaire';

  @override
  String get browserHistorySubtitle =>
      'Votre temps de navigation au cours des 7 derniers jours';

  @override
  String get browserHistoryNoData =>
      'Aucune donnée de navigation pour l\'instant';

  @override
  String get browserHistoryAvgPerDay => 'Moy. / jour';

  @override
  String get browserHistoryPeakDay => 'Jour de pointe';

  @override
  String get browserHistoryTotalWeek => 'Total cette semaine';

  @override
  String get browserHistoryTopSites => 'Meilleurs sites cette semaine';

  @override
  String get browserTodayWebTime => 'Temps web aujourd\'hui';

  @override
  String get browserSitesVisited => 'Sites visités';

  @override
  String get browserPageVisits => 'Pages visitées';

  @override
  String get browserTopSitesToday => 'Meilleurs sites aujourd\'hui';

  @override
  String get browserViewAll => 'Tout voir →';

  @override
  String get browserNoWebActivityTitle => 'Aucune activité web aujourd\'hui';

  @override
  String get browserNoActivityWebSubtitle =>
      'Naviguez sur le web pour commencer à suivre votre temps';

  @override
  String get browserNoActivityDesktopSubtitle =>
      'Installez l\'extension navigateur pour commencer le suivi';

  @override
  String get browserNoCategoriesTitle => 'Aucune catégorie pour l\'instant';

  @override
  String get browserNoCategoriesSubtitle =>
      'Les catégories apparaissent une fois les sites web suivis';

  @override
  String get browserByCategory => 'Par catégorie';

  @override
  String browserVisitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count visites',
      one: '1 visite',
    );
    return '$_temp0';
  }

  @override
  String get browserSearchPlaceholder => 'Rechercher un site ou un domaine…';

  @override
  String get browserFilterAllTracking => 'Tout le suivi';

  @override
  String get browserFilterTracked => 'Suivi';

  @override
  String get browserFilterUntracked => 'Non suivi';

  @override
  String get browserFilterAllTypes => 'Tous les types';

  @override
  String get browserFilterUnproductive => 'Non productif';

  @override
  String browserWebsiteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sites web',
      one: '1 site web',
    );
    return '$_temp0';
  }

  @override
  String get browserColumnDomain => 'Domaine';

  @override
  String get browserColumnTimeToday => 'Temps aujourd\'hui';

  @override
  String get browserColumnVisits => 'Visites';

  @override
  String get browserColumnTracking => 'Suivi';

  @override
  String get browserNoWebsitesTitle => 'Aucun site web trouvé';

  @override
  String get browserNoWebsitesWebSubtitle =>
      'Naviguez sur le web — vos sites apparaîtront ici.';

  @override
  String get browserNoWebsitesDesktopSubtitle =>
      'Essayez d\'ajuster vos filtres ou attendez que l\'\nextension synchronise des données.';

  @override
  String get browserTimeDistribution => 'Répartition du temps';

  @override
  String browserSiteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sites',
      one: '1 site',
    );
    return '$_temp0';
  }

  @override
  String get browserActiveLimits => 'Limites actives';

  @override
  String browserActiveLimitsSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sites web avec des limites quotidiennes',
      one: '1 site web avec des limites quotidiennes',
    );
    return '$_temp0';
  }

  @override
  String get browserNoLimitsTitle => 'Aucune limite définie';

  @override
  String get browserNoLimitsSubtitle =>
      'Définir des limites de temps quotidiennes ci-dessous';

  @override
  String get browserAllWebsites => 'Tous les sites web';

  @override
  String get browserAllWebsitesSubtitle =>
      'Appuyez sur un site pour définir ou modifier sa limite quotidienne';

  @override
  String get browserAllSitesHaveLimits => 'Tous les sites ont des limites';

  @override
  String browserShowMoreSites(int count, int remaining) {
    return 'Afficher $count de plus ($remaining restants)';
  }

  @override
  String get browserNoWebsitesTrackedTitle =>
      'Aucun site web suivi pour l\'instant';

  @override
  String get browserNoWebsitesTrackedWebSubtitle =>
      'Naviguez sur le web pour voir vos sites ici';

  @override
  String get browserNoWebsitesTrackedDesktopSubtitle =>
      'Installez l\'extension et naviguez pour commencer';

  @override
  String browserDailyLimitDialog(String domain) {
    return 'Limite quotidienne – $domain';
  }

  @override
  String get browserDailyLimitDialogDesc =>
      'Définissez combien de temps vous pouvez visiter ce site par jour.';

  @override
  String get browserHours => 'Heures';

  @override
  String get browserRemoveLimit => 'Supprimer la limite';

  @override
  String browserTimeUsed(String time) {
    return '$time utilisé';
  }

  @override
  String get browserSetLimit => 'Définir une limite';

  @override
  String get browserExtensionMode => 'Mode extension';

  @override
  String get browserDesktopAppUrl => 'URL de l\'application bureau';

  @override
  String get browserDesktopAppUrlDesc =>
      'L\'URL où l\'application bureau Scolect exécute son serveur local.';

  @override
  String get browserAbout => 'À propos';

  @override
  String get browserAboutExtension => 'Extension';

  @override
  String get browserAboutExtensionValue => 'Scolect – Web Time Tracker';

  @override
  String get browserAboutVersion => 'Version';

  @override
  String get browserAboutStorage => 'Stockage';

  @override
  String get browserAboutStorageValue => 'chrome.storage.local';

  @override
  String get browserAboutHistory => 'Historique';

  @override
  String get browserAboutHistoryValue => '30 derniers jours conservés';

  @override
  String get browserConnectedBrowsers => 'Navigateurs connectés';

  @override
  String get browserConnectedBrowsersDesc =>
      'Navigateurs ayant synchronisé des données de sites Web avec cette application de bureau. Renommez-les pour vous y retrouver, ou supprimez ceux que vous n\'utilisez plus.';

  @override
  String get browserConnectedBrowsersEmpty =>
      'Aucun navigateur connecté pour le moment.';

  @override
  String get browserSourceAllBrowsers => 'Tous les navigateurs';

  @override
  String browserSourceDefaultName(int index) {
    return 'Navigateur $index';
  }

  @override
  String get browserSourceLastSeen => 'Vu pour la dernière fois';

  @override
  String browserSourceLastSeenDaysAgo(int days) {
    return 'il y a $days j';
  }

  @override
  String get browserRenameDialogTitle => 'Renommer le navigateur';

  @override
  String get browserSourcePingTooltip => 'Localiser / Pinger le navigateur';

  @override
  String browserSourcePingSent(String name) {
    return 'Ping envoyé à $name';
  }

  @override
  String get browserSourceRemoveTitle => 'Supprimer le navigateur ?';

  @override
  String browserSourceRemoveConfirm(String name) {
    return 'Supprimer « $name » de vos navigateurs connectés ? Son historique d\'utilisation est conservé, mais il devra se reconnecter pour se resynchroniser.';
  }

  @override
  String get browserLimitsScopeTitle => 'Portée des limites de sites web';

  @override
  String get browserLimitsScopeSubtitle =>
      'Choisissez si les limites de sites web et le suivi s\'appliquent par profil de navigateur ou globalement à tous les navigateurs.';

  @override
  String get browserLimitsScopeScoped =>
      'Par profil de navigateur (spécifique)';

  @override
  String get browserLimitsScopeScopedDesc =>
      'Les limites s\'appliquent uniquement au profil de navigateur spécifique où elles ont été configurées.';

  @override
  String get browserLimitsScopeGlobal => 'Global (tous navigateurs)';

  @override
  String get browserLimitsScopeGlobalDesc =>
      'Les limites s\'appliquent à l\'ensemble des navigateurs connectés combinés.';

  @override
  String get browserSourceRemoveAction => 'Supprimer';

  @override
  String get browserDangerZone => 'Zone dangereuse';

  @override
  String get browserClearDataTitle => 'Effacer toutes les données de sites web';

  @override
  String get browserClearDataDesc =>
      'Supprime définitivement tout l\'historique des sites web suivis. Cette action est irréversible.';

  @override
  String get browserClearDataButton => 'Effacer les données';

  @override
  String get browserAreYouSure => 'Êtes-vous sûr ?';

  @override
  String get browserYesDelete => 'Oui, supprimer';

  @override
  String get browserDesktopUrlSaved => 'URL bureau enregistrée';

  @override
  String get browserDataCleared => 'Toutes les données de sites web effacées';

  @override
  String get browserTrackingActive => 'Suivi actif';

  @override
  String get browserTrackingActiveDesc =>
      'Votre activité de navigation est suivie et\nsynchronisée avec l\'application bureau Scolect.';

  @override
  String get browserConnectedToDesktop => 'Connecté à Scolect Bureau';

  @override
  String get browserDesktopNotReachable => 'Scolect Bureau inaccessible';

  @override
  String get browserRefreshSyncStatus =>
      'Actualiser le statut de synchronisation';

  @override
  String get browserSwitchToStandalone => 'Passer en mode autonome →';

  @override
  String get browserSetupTitle => 'Connecter l\'extension navigateur';

  @override
  String get browserSetupSubtitle =>
      'Activez le serveur local pour que l\'extension Scolect puisse synchroniser votre activité web avec l\'application bureau.';

  @override
  String get browserSetupEnableServer => 'Activer le serveur d\'extension';

  @override
  String browserSetupServerRunning(int port) {
    return 'Serveur en cours · port $port';
  }

  @override
  String get browserSetupServerOff => 'Serveur désactivé';

  @override
  String get browserSetupStep1 =>
      'Activez le serveur à l\'aide du bouton ci-dessus';

  @override
  String get browserSetupStep2 =>
      'Installez l\'extension Scolect dans votre navigateur';

  @override
  String get browserSetupStep3 =>
      'Ouvrez votre navigateur et visitez n\'importe quel site';

  @override
  String get browserSetupStep4 =>
      'L\'activité web apparaîtra ici automatiquement';

  @override
  String get browserSetupHowTo => 'Comment commencer';

  @override
  String get browserSetupServerActive => 'Serveur actif';

  @override
  String get browserSetupServerActiveDesc =>
      'Votre extension navigateur peut maintenant se connecter et synchroniser les données.';

  @override
  String get browserSyncedJustNow => 'Synchronisé à l\'instant';

  @override
  String browserSyncedMinutesAgo(int minutes) {
    return 'Synchronisé il y a $minutes min';
  }

  @override
  String browserSyncedHoursAgo(int hours) {
    return 'Synchronisé il y a $hours h';
  }

  @override
  String get browserNeverSynced => 'Pas encore synchronisé';

  @override
  String get browserSyncStalled =>
      'Synchronisation interrompue — vérifiez l\'extension';

  @override
  String get browserServerPort => 'Port du serveur';

  @override
  String get browserServerPortDesc =>
      'Port sur lequel le serveur local écoute. Changez-le si le port 46000 est déjà utilisé.';

  @override
  String get browserServerPortSaved =>
      'Port mis à jour — reconnexion de l\'extension';

  @override
  String get browserServerPortInvalid => 'Entrez un port entre 1024 et 65535';

  @override
  String get browserServerBindFailed =>
      'Impossible de démarrer le serveur — ce port est peut-être déjà utilisé';

  @override
  String get browserDisableServer => 'Désactiver le serveur d\'extension';

  @override
  String get browserDesktopClearDataTitle =>
      'Supprimer les données du navigateur';

  @override
  String get browserDesktopClearDataDescription =>
      'Supprime tout l\'historique d\'utilisation des sites web et les paramètres synchronisés depuis l\'extension de navigateur. Les données de suivi des applications natives ne seront pas affectées.';

  @override
  String get browserDesktopClearDataButtonLabel =>
      'Supprimer les données du navigateur';

  @override
  String get browserDesktopClearDataDialogTitle =>
      'Supprimer les données du navigateur ?';

  @override
  String get browserDesktopClearDataDialogContent =>
      'Cela supprimera définitivement tout l\'historique d\'utilisation des sites web et les paramètres de sites synchronisés depuis l\'extension de navigateur. Les données de suivi des applications natives ne seront pas affectées. Vous ne pourrez pas récupérer ces données. Voulez-vous continuer ?';

  @override
  String get browserEditSiteName => 'Modifier le nom affiché';

  @override
  String get browserSiteNameHint => 'Nom affiché (ex. YouTube)';

  @override
  String get browserNoDataYet => 'Pas encore de données';

  @override
  String get browserNoProductiveSites => 'Aucun site productif enregistré';

  @override
  String get browserDays => 'jours';

  @override
  String browserProductivePercent(int percent) {
    return '$percent% Productif';
  }

  @override
  String browserLimitsBadge(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count limites',
      one: '1 limite',
    );
    return '$_temp0';
  }

  @override
  String get browserTopFocus => 'Focus principal';

  @override
  String get browserLimitsHealth => 'État des limites';

  @override
  String get browserAllRespected => 'Toutes respectées';

  @override
  String browserLimitsExceeded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dépassées',
      one: '1 dépassée',
    );
    return '$_temp0';
  }

  @override
  String browserLimitsActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count limites actives',
      one: '1 limite active',
    );
    return '$_temp0';
  }

  @override
  String get browserCategoryShare => 'Part des catégories';

  @override
  String get browserProductiveTime => 'Temps productif';

  @override
  String get browserColumnDailyLimit => 'Limite quotidienne';

  @override
  String get browserDistracting => 'Distrayant';

  @override
  String get browserClassification => 'Classification';

  @override
  String get browserPageSessions => 'Sessions de page';

  @override
  String get browserTotalTimeToday => 'Temps total aujourd\'hui';

  @override
  String get browserOpenInBrowser => 'Ouvrir dans le navigateur';

  @override
  String get browserEditDailyLimit => 'Modifier la limite';

  @override
  String get browserSetDailyLimit => 'Définir une limite quotidienne';

  @override
  String get browserRecommendedLimits => 'Limites recommandées';

  @override
  String get browserRecommendedLimitsDesc =>
      'Forte utilisation détectée aujourd\'hui sur ces sites sans limite';

  @override
  String get browserSetOneHourLimit => 'Limite de 1h';

  @override
  String get browserCustom => 'Personnalisé';

  @override
  String get browserPeriodTotal => 'Total de la période';

  @override
  String get browserActiveDays => 'Jours actifs';

  @override
  String get browserDayInspector => 'Inspecteur de journée';

  @override
  String get browserDayInspectorPrompt =>
      'Cliquez sur une barre pour voir les sites les plus visités ce jour-là.';

  @override
  String browserVsAverage(String percent) {
    return '$percent% par rapport à la moyenne';
  }

  @override
  String browserTopSitesOnDate(String date) {
    return 'Principaux sites le $date';
  }

  @override
  String get browserLast7Days => '7 jours';

  @override
  String get browserLast14Days => '14 jours';

  @override
  String get browserLast30Days => '30 jours';

  @override
  String get browserLimitsExtensionInfo =>
      'Les limites de navigation sont appliquées par l\'extension Chrome';

  @override
  String get browserLimitsExtensionInfoDesc =>
      'Lorsqu\'une limite quotidienne est atteinte, l\'extension bloque automatiquement l\'accès à ce domaine.';

  @override
  String browserSevenDayTotalSummary(String time, int visits) {
    return 'Total 7j : $time · $visits visites';
  }

  @override
  String get browserAllSitesHaveLimitsSubtitle =>
      'Tous les sites suivis ont actuellement des limites actives configurées.';

  @override
  String get browserActiveLimitsHealthSafe =>
      'Toutes les limites sont actuellement respectées.';

  @override
  String browserActiveLimitsHealthWarning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sites ont dépassé leur limite quotidienne !',
      one: '1 site a dépassé sa limite quotidienne !',
    );
    return '$_temp0';
  }

  @override
  String browserShareOfWeb(int percent) {
    return '$percent% du web';
  }

  @override
  String get browserLimitEnforced => 'Limite appliquée';

  @override
  String get browserClickToSetLimitPrompt => 'Cliquer pour définir une limite';

  @override
  String get webExportDataDescription =>
      'Télécharger toutes les données de l\'extension sous forme de fichier de sauvegarde JSON';

  @override
  String get webImportDataDescription =>
      'Restaurer les données de l\'extension à partir d\'un fichier JSON précédemment exporté';

  @override
  String get webExportSuccessTitle => 'Exportation réussie';

  @override
  String get webExportSuccessMessage =>
      'Vos données ont été téléchargées sous forme de fichier JSON.';

  @override
  String get webImportSuccessTitle => 'Importation réussie';

  @override
  String webImportSuccessMessage(int count) {
    return '$count clés de stockage restaurées.';
  }

  @override
  String get webImportConfirmTitle => 'Restaurer à partir de la sauvegarde ?';

  @override
  String get webImportConfirmMessage =>
      'Cette action remplacera les données actuelles de votre extension par le contenu du fichier de sauvegarde. Les données existantes pour les clés restaurées seront remplacées.';

  @override
  String get webImportConfirmButton => 'Restaurer';

  @override
  String get blockOverlayBadge => 'Scolect Temps d\'écran';

  @override
  String get blockOverlayTitle => 'Limite quotidienne atteinte';

  @override
  String get blockOverlayTimeSpent => 'Temps utilisé';

  @override
  String get blockOverlayDailyLimit => 'Limite quotidienne';

  @override
  String get blockOverlayVisitsToday => 'Visites aujourd\'hui';

  @override
  String get blockOverlayResetsIn => 'Réinitialisation dans';

  @override
  String get blockOverlayGoBack => 'Retour';

  @override
  String get blockOverlayOpenDashboard => 'Ouvrir le tableau de bord';

  @override
  String get blockOverlayUnblockToday => 'Débloquer pour aujourd\'hui';

  @override
  String blockOverlayUnblockConfirmLabel(String siteName) {
    return 'Tapez $siteName pour débloquer pour le reste de la journée :';
  }

  @override
  String get blockOverlayUnblockButton => 'Débloquer';

  @override
  String get blockOverlayFooter => 'Scolect · suivi du temps d\'écran';

  @override
  String get markAsPrivate => 'Privé';

  @override
  String get privateModeUnlockTitle => 'Déverrouiller le mode privé';

  @override
  String get privateModePasswordPlaceholder => 'Mot de passe';

  @override
  String get privateModeConfirmPasswordPlaceholder =>
      'Confirmer le mot de passe';

  @override
  String get privateModeIncorrectPassword => 'Mot de passe incorrect';

  @override
  String get privateModeUnlockAction => 'Déverrouiller';

  @override
  String get privateModeShowAction => 'Afficher les éléments privés';

  @override
  String get privateModeHideAction => 'Masquer les éléments privés';

  @override
  String get privateModeLockHint => 'Clic droit pour verrouiller maintenant';

  @override
  String get privateModeShowOnlyDescription =>
      'Afficher uniquement les applications et sites web marqués comme privés à la place de la vue quotidienne. Également disponible depuis la barre de titre.';

  @override
  String get privateModeSectionTitle => 'Mode privé';

  @override
  String get privateModeSetPasswordTitle => 'Définir un mot de passe';

  @override
  String get privateModeChangePasswordTitle => 'Modifier le mot de passe';

  @override
  String get privateModePasswordDescription =>
      'Définissez un mot de passe pour masquer les applications et sites Web marqués comme privés jusqu\'au déverrouillage.';

  @override
  String get privateModeSetPasswordAction => 'Définir le mot de passe';

  @override
  String get privateModeChangePasswordAction => 'Modifier le mot de passe';

  @override
  String get privateModePasswordEmpty =>
      'Le mot de passe ne peut pas être vide';

  @override
  String get privateModePasswordMismatch =>
      'Les mots de passe ne correspondent pas';

  @override
  String get privateModeIncludeInTotalsTitle =>
      'Inclure les éléments privés dans les totaux';

  @override
  String get privateModeIncludeInTotalsDescription =>
      'Lorsque cette option est activée, les applications et sites Web privés continuent d\'être pris en compte dans vos totaux quotidiens, même masqués.';

  @override
  String get privateModeSessionTimeoutTitle => 'Verrouillage automatique après';

  @override
  String get privateModeSessionTimeoutDescription =>
      'Le mode privé se reverrouille automatiquement après ce nombre de minutes.';

  @override
  String get privateModeResetPasswordTitle => 'Réinitialiser le mot de passe';

  @override
  String get privateModeResetPasswordDescription =>
      'Efface votre mot de passe du mode privé. Les éléments déjà marqués comme privés restent privés jusqu\'à ce que vous définissiez un nouveau mot de passe — aucune récupération de mot de passe n\'est possible.';

  @override
  String get privateModeResetPasswordAction => 'Réinitialiser le mot de passe';

  @override
  String get privateModeForgotPassword => 'Mot de passe oublié ?';

  @override
  String get privateModeRecoveryTitle => 'Récupérer le mode privé';

  @override
  String get privateModeRecoveryTabBackupCode => 'Code de secours';

  @override
  String get privateModeRecoveryTabSecurityQuestion => 'Question de sécurité';

  @override
  String get privateModeBackupCodePlaceholder => 'XXXX-XXXX-XXXX-XXXX';

  @override
  String get privateModeSecurityAnswerPlaceholder => 'Votre réponse';

  @override
  String get privateModeRecoveryIncorrect =>
      'Cela ne correspond pas. Veuillez réessayer.';

  @override
  String get privateModeRecoverySuccessTitle => 'Identité vérifiée';

  @override
  String get privateModeRecoverySuccessDescription =>
      'Votre ancien mot de passe a été effacé. Définissez un nouveau mot de passe pour continuer — vous recevrez également un nouveau code de secours et une nouvelle question de sécurité.';

  @override
  String get privateModeSetupRecoveryTitle => 'Configurer la récupération';

  @override
  String get privateModeBackupCodeGeneratedTitle => 'Votre code de secours';

  @override
  String get privateModeBackupCodeWarning =>
      'Enregistrez ce code dans un endroit sûr. Il ne sera affiché qu\'une seule fois et vous en aurez besoin si vous oubliez votre mot de passe.';

  @override
  String get privateModeCopyBackupCode => 'Copier';

  @override
  String get privateModeBackupCodeCopied => 'Code de secours copié';

  @override
  String get privateModeDownloadBackupCode => 'Télécharger';

  @override
  String get privateModeSecurityQuestionLabel => 'Question de sécurité';

  @override
  String get privateModeSecurityAnswerLabel => 'Votre réponse';

  @override
  String get privateModeSecurityQuestionCustomOption =>
      'Écrire ma propre question…';

  @override
  String get privateModeChooseSecurityQuestion =>
      'Choisissez une question de sécurité';

  @override
  String get privateModeSecurityAnswerEmpty =>
      'La réponse ne peut pas être vide';

  @override
  String get privateModeIveSavedThis => 'J\'ai enregistré ce code de secours';

  @override
  String get privateModeRecoveryOptionsTitle => 'Options de récupération';

  @override
  String get privateModeRecoveryOptionsDescription =>
      'Régénérez votre code de secours et votre question de sécurité sans modifier votre mot de passe.';

  @override
  String get privateModeRegenerateRecoveryAction => 'Régénérer';

  @override
  String get privateModeQuestionPetName =>
      'Quel était le nom de votre premier animal de compagnie ?';

  @override
  String get privateModeQuestionBirthCity => 'Dans quelle ville êtes-vous né ?';

  @override
  String get privateModeQuestionFirstSchool =>
      'Quel était le nom de votre première école ?';

  @override
  String get privateModeQuestionMotherMaidenName =>
      'Quel est le nom de jeune fille de votre mère ?';

  @override
  String get privateModeQuestionFavoriteBook =>
      'Quel est votre livre préféré ?';

  @override
  String get privateModeNotSetUpDescription =>
      'Configurez le mode privé dans les Paramètres pour garder les applications et sites web sensibles hors de votre vue quotidienne.';

  @override
  String get privateModeGoToSettingsAction => 'Aller dans Paramètres';

  @override
  String get privateModeLockedDescription =>
      'Déverrouillez pour afficher vos applications et sites web privés.';

  @override
  String get privateModeUnlockedDescription =>
      'Applications et sites web marqués comme privés.';

  @override
  String get privateModeNoItemsDescription =>
      'Aucune application ou site web privé suivi pour le moment. Marquez un élément comme privé depuis ses détails pour le voir ici.';

  @override
  String get privateModeItemsCount => 'Éléments privés';

  @override
  String get permissionBannerNotificationsDisabled =>
      'Notifications désactivées';

  @override
  String get permissionBannerSystemDesc =>
      'Activez les notifications dans les Paramètres système pour recevoir les alertes de session de concentration.';

  @override
  String get permissionBannerOpenSystemSettings =>
      'Ouvrir les Paramètres système';

  @override
  String get permissionBannerAppDesc =>
      'Activez les notifications dans les paramètres de l\'application pour recevoir les alertes de session de concentration.';

  @override
  String get permissionBannerFocusDisabled =>
      'Notifications de concentration désactivées';

  @override
  String get permissionBannerFocusDesc =>
      'Activez les notifications du mode concentration dans les paramètres pour recevoir les alertes de session.';

  @override
  String get topWebsites => 'Sites web principaux';

  @override
  String get noWebsitesTrackedYet => 'Aucun site web suivi pour le moment';

  @override
  String get browserDetailBlockedTooltip =>
      'Limite quotidienne atteinte – le site est bloqué';

  @override
  String get browserDetailTimeToday => 'Temps aujourd\'hui';

  @override
  String get browserDetailVisitsToday => 'Visites aujourd\'hui';

  @override
  String get browserDetailDailyLimit => 'Limite quotidienne';

  @override
  String get browserChartLegendTime => 'Temps';

  @override
  String get browserChartLegendVisits => 'Visites';

  @override
  String get blockingBehaviorTitle => 'Comportement de blocage';

  @override
  String get blockingBehaviorNotificationOnlyTitle => 'Notification uniquement';

  @override
  String get blockingBehaviorNotificationOnlySubtitle =>
      'Vous alerte lorsqu\'une limite est atteinte, sans autre action.';

  @override
  String get blockingBehaviorSoftBlockTitle => 'Blocage souple';

  @override
  String get blockingBehaviorSoftBlockSubtitle =>
      'Amène Scolect au premier plan avec des options pour réduire, quitter, répéter ou débloquer l\'application.';

  @override
  String get blockingBehaviorHardBlockTitle => 'Blocage strict';

  @override
  String get blockingBehaviorHardBlockSubtitle =>
      'Identique au blocage souple, et masque également immédiatement l\'application de votre écran.';

  @override
  String get blockingBehaviorNudgeNote =>
      'Remarque : Le blocage est une incitation, pas un verrouillage. Vous pouvez toujours rouvrir l\'application depuis le Dock ou la barre des tâches.';

  @override
  String get aboutUpdateChecking => 'Vérification...';

  @override
  String get aboutUpdateCheckButton => 'Vérifier les mises à jour';

  @override
  String get aboutUpdateCheckingProgress => 'Recherche de mises à jour...';

  @override
  String get aboutUpdateUpToDate => 'Vous êtes à jour';

  @override
  String get aboutUpdateFailed => 'Impossible de vérifier les mises à jour';

  @override
  String get aboutUpdateRetryPrompt =>
      'Appuyez sur \"Vérifier les mises à jour\" pour réessayer';

  @override
  String get aboutUpdateScheduled => 'Vérification des mises à jour planifiée';

  @override
  String get updatePromptTitle => 'Mise à jour disponible';

  @override
  String updatePromptVersion(String version) {
    return 'Scolect $version est prêt à être installé.';
  }

  @override
  String get updatePromptWhatsNew => 'Nouveautés';

  @override
  String get updatePromptUpdateNow => 'Mettre à jour maintenant';

  @override
  String get updatePromptLater => 'Plus tard';

  @override
  String get updatePromptDontShowAgain =>
      'Ne plus afficher avant la prochaine mise à jour';

  @override
  String get aboutOpenSettingsFailed =>
      'Échec de l\'ouverture des Paramètres système';

  @override
  String get onboardingWelcomeTitle => 'Bienvenue sur Scolect';

  @override
  String get onboardingWelcomeDesc =>
      'Prenez le contrôle de votre temps. Scolect fonctionne silencieusement en arrière-plan — enregistrant chaque application, chaque session, chaque minute.';

  @override
  String get onboardingEveryAppTitle => 'Chaque application, automatiquement';

  @override
  String get onboardingEveryAppDesc =>
      'Scolect surveille l\'application active et enregistre le temps passé sur chacune, sans minuteur à démarrer ni rien à retenir.';

  @override
  String get onboardingSeeTimeTitle => 'Visualisez où passe votre temps';

  @override
  String get onboardingSeeTimeDesc =>
      'De superbes rapports quotidiens et hebdomadaires affichent vos applications les plus utilisées, votre temps d\'écran total et vos tendances.';

  @override
  String get onboardingSmartLimitsTitle => 'Limites et alertes intelligentes';

  @override
  String get onboardingSmartLimitsDesc =>
      'Définissez des limites quotidiennes par application ou pour le temps d\'écran total. Soyez averti avant d\'atteindre vos limites.';

  @override
  String get onboardingDeepFocusTitle => 'Mode concentration profonde';

  @override
  String get onboardingDeepFocusDesc =>
      'Bloquez les applications distrayantes pendant les sessions Pomodoro. Des intervalles personnalisés et des sons d\'ambiance vous gardent concentré.';

  @override
  String get onboardingTrackBrowserTitle =>
      'Suivez aussi le temps sur navigateur';

  @override
  String get onboardingTrackBrowserDesc =>
      'Installez l\'extension gratuite pour enregistrer le temps passé sur les sites web, pas seulement les applications. Un tableau de bord complet.';

  @override
  String get onboardingAllSetTitle => 'Tout est prêt';

  @override
  String get onboardingAllSetDesc =>
      'Scolect est prêt à démarrer. Vos données restent entièrement sur votre appareil — totalement privées, jamais téléversées nulle part.';

  @override
  String get onboardingGetStarted => 'Commencer';

  @override
  String get onboardingNext => 'Suivant';

  @override
  String get onboardingGoToDashboard => 'Aller au tableau de bord';

  @override
  String get onboardingWorksInBrowserTitle =>
      'Fonctionne directement dans votre navigateur';

  @override
  String get onboardingWorksInBrowserDesc =>
      'Suivez l\'activité web automatiquement pendant que vous naviguez. Aucune application de bureau requise pour commencer.';

  @override
  String get onboardingUsageRightHereTitle => 'Votre utilisation, ici même';

  @override
  String get onboardingUsageRightHereDesc =>
      'Consultez des rapports quotidiens et hebdomadaires détaillés sur le temps passé sur chaque site web via des graphiques clairs.';

  @override
  String get onboardingSyncWithDesktopTitle =>
      'Synchroniser avec l\'application de bureau';

  @override
  String get onboardingSyncWithDesktopDesc =>
      'Connectez-vous facilement à l\'application de bureau Scolect pour combiner les analyses des applications et des sites web.';

  @override
  String get onboarding100PrivateTitle => '100% privé';

  @override
  String get onboarding100PrivateDesc =>
      'Toutes les données de suivi sont stockées localement dans votre navigateur et sur votre machine. Rien n\'est envoyé dans le cloud.';

  @override
  String get onboardingBack => 'Retour';

  @override
  String get onboardingSkip => 'Passer';

  @override
  String get extAccessSectionTitle => 'Accès aux extensions de navigateur';

  @override
  String get extAccessRequireTitle =>
      'Exiger une approbation pour les navigateurs';

  @override
  String get extAccessRequireDescription =>
      'Optionnel. Lorsqu\'il est activé, chaque extension de navigateur doit être approuvée ici avant de pouvoir se synchroniser, afin que d\'autres programmes sur cet ordinateur ne puissent pas envoyer de données à Scolect. Les anciennes versions ne peuvent pas être approuvées et cesseront de se synchroniser jusqu\'à leur mise à jour.';

  @override
  String get extAccessPendingTitle => 'En attente d\'approbation';

  @override
  String get extAccessPendingDescription =>
      'Ces navigateurs ont demandé à se synchroniser avec Scolect.';

  @override
  String get extAccessApprovedTitle => 'Navigateurs approuvés';

  @override
  String get extAccessNoneApproved =>
      'Aucun navigateur approuvé pour le moment. Ouvrez l\'extension et elle apparaîtra ici.';

  @override
  String get extAccessApprove => 'Approuver';

  @override
  String get extAccessDeny => 'Refuser';

  @override
  String get extAccessRevoke => 'Révoquer';

  @override
  String get extAccessUnknownBrowser => 'Navigateur inconnu';

  @override
  String get extAccessAllowDeniedAgain =>
      'Permettre aux navigateurs refusés de redemander';

  @override
  String extAccessBlockedNotice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count tentatives de synchronisation non autorisées bloquées depuis le lancement',
      one:
          '1 tentative de synchronisation non autorisée bloquée depuis le lancement',
    );
    return '$_temp0';
  }

  @override
  String get extAccessBannerTitle =>
      'Un navigateur souhaite se synchroniser avec Scolect';

  @override
  String extAccessBannerBody(String name) {
    return '$name attend votre approbation.';
  }

  @override
  String get pfTitle => 'Filtres de confidentialité';

  @override
  String get pfDescription =>
      'Excluez les applications et sites web choisis de vos données suivies. Les règles sont des expressions régulières comparées aux noms d\'applications et domaines de sites web. L\'historique déjà enregistré n\'est pas modifié.';

  @override
  String get pfAddRule => 'Ajouter une règle';

  @override
  String get pfEditRule => 'Modifier la règle';

  @override
  String get pfNoRules => 'Aucune règle pour le moment.';

  @override
  String get pfPatternLabel => 'Motif (expression régulière)';

  @override
  String get pfPatternHint => 'ex. banque|coffre';

  @override
  String get pfAppliesTo => 'S\'applique à';

  @override
  String get pfTargetApps => 'Applications';

  @override
  String get pfTargetWebsites => 'Sites Web';

  @override
  String get pfTargetBoth => 'Applications et sites Web';

  @override
  String get pfActionLabel => 'Action';

  @override
  String get pfActionExclude => 'Ne pas suivre';

  @override
  String get pfActionRedact => 'Suivre sous un autre nom';

  @override
  String get pfReplacementLabel => 'Nom à enregistrer à la place';

  @override
  String get pfReplacementHint => 'Masqué';

  @override
  String get pfErrorEmpty => 'Entrez un motif.';

  @override
  String get pfErrorInvalid => 'Ce n\'est pas une expression régulière valide.';

  @override
  String get pfErrorTooLong => 'Le motif est trop long (200 caractères max).';

  @override
  String get pfRuleSummaryExclude => 'Non suivi';

  @override
  String pfRuleSummaryRedact(String name) {
    return 'Enregistré sous \"$name\"';
  }

  @override
  String get crTitle => 'Règles de catégorie';

  @override
  String get crDescription =>
      'Classez automatiquement les applications dans des catégories. La première règle correspondante l\'emporte sur la liste intégrée. Les motifs sont des expressions régulières comparées au nom de l\'application.';

  @override
  String get crCategoryLabel => 'Catégorie';

  @override
  String get crCategoryHint => 'Choisissez-en une ou saisissez la vôtre';

  @override
  String get crErrorCategory => 'Choisissez une catégorie.';

  @override
  String get crApplyExisting => 'Appliquer aux applications existantes';

  @override
  String crApplyResult(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count applications reclassées',
      one: '1 application reclassée',
      zero: 'Aucune application à modifier',
    );
    return '$_temp0';
  }

  @override
  String get crMoveUp => 'Monter';

  @override
  String get crMoveDown => 'Descendre';

  @override
  String get crHintTitle =>
      'Une grande partie de votre temps n\'est pas catégorisée';

  @override
  String crHintBody(int percent, String apps) {
    return '$percent % des 7 derniers jours se trouvent dans des applications sans catégorie, principalement $apps. Une règle de catégorie peut les classer pour vous.';
  }

  @override
  String get crHintAction => 'Ajouter une règle';

  @override
  String get crHintDismiss => 'Ignorer';

  @override
  String get wtSectionTitle => 'Titres de fenêtres';

  @override
  String get wtToggleTitle => 'Enregistrer les titres de fenêtres';

  @override
  String get wtToggleDescription =>
      'Mémorise les fenêtres dans lesquelles vous passez du temps, comme un titre de document ou de page, échantillonné environ une fois par minute. Les titres restent sur cet appareil, respectent vos filtres de confidentialité et seuls les 15 plus longs par application et par jour sont conservés. Désactivé par défaut.';

  @override
  String get wtClearTitle => 'Supprimer les titres enregistrés';

  @override
  String get wtClearDescription =>
      'Supprime tous les titres de fenêtres enregistrés. Vos totaux d\'utilisation ne sont pas affectés.';

  @override
  String get wtClearAction => 'Supprimer les titres';

  @override
  String wtCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Titres supprimés de $count enregistrements',
      one: 'Titres supprimés de 1 enregistrement',
      zero: 'Aucun titre enregistré trouvé',
    );
    return '$_temp0';
  }

  @override
  String get wtTopWindows => 'Fenêtres principales (7 derniers jours)';

  @override
  String get wtOther => 'Autres fenêtres';

  @override
  String get insTitle => 'Perspectives';

  @override
  String get insTrendsTitle => 'Cette semaine vs semaine dernière';

  @override
  String get insThisWeek => 'Cette semaine';

  @override
  String get insLastWeek => 'Semaine dernière';

  @override
  String get insByCategory => 'Par catégorie';

  @override
  String get insBiggestChanges => 'Plus grands changements';

  @override
  String get insNoData => 'Pas encore assez de données.';

  @override
  String get insHeatmapTitle => 'Activité quotidienne, 26 dernières semaines';

  @override
  String insHeatmapTip(String date, String time) {
    return '$date : $time';
  }

  @override
  String get insLess => 'Moins';

  @override
  String get insMore => 'Plus';

  @override
  String insLastWeekValue(String time) {
    return 'Dernière : $time';
  }

  @override
  String get insConsistency => 'Régularité';

  @override
  String insDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours',
      one: '1 jour',
    );
    return '$_temp0';
  }

  @override
  String insAvgPerActiveDay(String time) {
    return 'Moyenne $time / jour actif';
  }

  @override
  String get insSelectedDay => 'Jour sélectionné';

  @override
  String insAppsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count applications',
      one: '1 application',
    );
    return '$_temp0';
  }

  @override
  String get insIdle => 'Inactif';

  @override
  String get insLive => 'EN DIRECT';

  @override
  String insTodayValue(String time) {
    return 'Aujourd\'hui : $time';
  }

  @override
  String insActiveDaysSummary(int days, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours actifs',
      one: '1 jour actif',
    );
    return '$_temp0 · $time';
  }

  @override
  String insSelectedSummary(String date, String time) {
    return '$date · $time';
  }

  @override
  String insMatchingWindows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fenêtres correspondantes',
      one: '1 fenêtre correspondante',
    );
    return '$_temp0';
  }

  @override
  String insShowingFirst(int shown, int total) {
    return 'Affichage des $shown premières sur $total';
  }

  @override
  String get insHighlightsTitle => 'Points forts';

  @override
  String insHlWeekUp(int pct) {
    return 'Le temps d\'écran a augmenté de $pct % par rapport à la semaine dernière';
  }

  @override
  String insHlWeekDown(int pct) {
    return 'Le temps d\'écran a diminué de $pct % par rapport à la semaine dernière';
  }

  @override
  String insHlDriver(String app, String delta) {
    return '$app est à l\'origine de la majeure partie du changement ($delta)';
  }

  @override
  String insHlStreakGoal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours consécutifs sous votre limite quotidienne',
      one: '1 jour consécutif sous votre limite quotidienne',
    );
    return '$_temp0';
  }

  @override
  String insHlStreakActive(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours consécutifs avec activité',
      one: '1 jour consécutif avec activité',
    );
    return '$_temp0';
  }

  @override
  String insHlPeak(String hour) {
    return 'Vous êtes le plus actif vers $hour';
  }

  @override
  String insHlWeekday(String weekday) {
    return 'Le $weekday est votre jour le plus chargé';
  }

  @override
  String insHlFocus(int pct) {
    return '$pct % de votre temps cette semaine était consacré aux applications productives';
  }

  @override
  String insHlLate(String time) {
    return 'Vous avez passé $time tard le soir cette semaine';
  }

  @override
  String get insPatternTitle => 'Moments les plus actifs';

  @override
  String get insPeakHour => 'Heure de pointe';

  @override
  String get insBusiestWeekday => 'Jour le plus actif';

  @override
  String insAvgPerDay(String time) {
    return 'Moy. $time par jour';
  }

  @override
  String get insRecordsTitle => 'Séries et records';

  @override
  String get insCurrentStreak => 'Série actuelle';

  @override
  String get insLongestStreak => 'Plus longue série';

  @override
  String get insBusiestDay => 'Jour le plus chargé';

  @override
  String get insLightestDay => 'Jour le plus léger';

  @override
  String get insBusiestWeek => 'Semaine la plus chargée';

  @override
  String insStreakGoalNote(String time) {
    return 'Comptabilisation des jours sous votre limite quotidienne de $time.';
  }

  @override
  String get insStreakActiveNote =>
      'Comptabilisation des jours avec activité. Activez une limite globale dans Alertes et limites pour suivre un objectif.';

  @override
  String insGoalProgress(int hit, int total) {
    return 'Sous votre limite $hit jours sur $total au cours de la semaine dernière';
  }

  @override
  String get insFocusTitle => 'Concentration vs reste';

  @override
  String get insProductive => 'Productif';

  @override
  String get insOtherApps => 'Tout le reste';

  @override
  String insFocusShare(int pct) {
    return '$pct % productif';
  }

  @override
  String get insHabitsTitle => 'Habitudes d\'utilisation';

  @override
  String get insAvgSession => 'Temps moyen par ouverture';

  @override
  String get insOpensPerHour => 'Ouvertures par heure active';

  @override
  String get insLongestBlock => 'Plus longue session continue';

  @override
  String insLongestBlockValue(String time, String app) {
    return '$time sur $app';
  }

  @override
  String get insLateNight => 'Tard dans la nuit (23h à 5h)';

  @override
  String get insVsLastWeek => 'vs semaine dernière';

  @override
  String get insAppTrendsTitle => 'Top applications, 4 dernières semaines';

  @override
  String insWeeksAgo(int count) {
    return 'il y a $count sem';
  }

  @override
  String get insTrackedVsLoggedTitle => 'Suivi auto vs consigné';

  @override
  String get insTracked => 'Temps sur les apps';

  @override
  String get insLogged => 'Consigné manuellement';

  @override
  String get insNothingLogged =>
      'Rien de consigné au cours des 7 derniers jours.';

  @override
  String get insDevicesTitle => 'Par appareil';

  @override
  String get insTopWindowsTitle => 'Fenêtres les plus utilisées cette semaine';

  @override
  String get insFirstApp => 'Première app de la journée';

  @override
  String get insLastApp => 'Dernière app de la journée';

  @override
  String get insNow => 'Maintenant';

  @override
  String get insStreakAtRecord => 'Vous êtes à votre plus longue série';

  @override
  String insStreakToRecord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Encore $count jours pour battre votre record',
      one: 'Encore 1 jour pour battre votre record',
    );
    return '$_temp0';
  }

  @override
  String get insTimelineTitle => 'Chronologie de la journée';

  @override
  String get insTimelineOther => 'Autres applications';

  @override
  String get insTimelineEmpty =>
      'Aucune activité enregistrée pour cette journée.';

  @override
  String get insPrevDay => 'Jour précédent';

  @override
  String get insNextDay => 'Jour suivant';

  @override
  String get insSearchTitle => 'Rechercher des titres de fenêtres';

  @override
  String get insSearchHint =>
      'Rechercher des noms de documents, pages ou projets';

  @override
  String get insSearchDisabled =>
      'Aucun titre de fenêtre enregistré pour le moment. Vous pouvez activer l\'enregistrement dans Paramètres > Titres de fenêtres.';

  @override
  String get insSearchNoResults =>
      'Aucune fenêtre correspondante au cours des 30 derniers jours.';

  @override
  String get tlTitle => 'Journal de temps';

  @override
  String get tlHint => 'Sur quoi travaillez-vous ?';

  @override
  String get tlStart => 'Démarrer';

  @override
  String get tlStop => 'Arrêter';

  @override
  String get tlDiscard => 'Abandonner';

  @override
  String get tlAddEntry => 'Ajouter une entrée';

  @override
  String get tlToday => 'Aujourd\'hui';

  @override
  String get tlThisWeek => 'Cette semaine';

  @override
  String get tlNothingToday => 'Rien d\'enregistré aujourd\'hui.';

  @override
  String get tlDescription =>
      'Enregistrez le temps qui n\'est pas suivi automatiquement, comme les réunions ou la lecture. Il est conservé séparément du temps des applications, pour ne rien compter deux fois.';

  @override
  String get tlDurationLabel => 'Durée';

  @override
  String get tlHours => 'heures';

  @override
  String get tlMinutes => 'minutes';

  @override
  String get tlDateLabel => 'Date';

  @override
  String get tlErrorLabel => 'Indiquez sur quoi vous avez travaillé.';

  @override
  String get tlErrorDuration => 'Entrez une durée supérieure à zéro.';

  @override
  String get clTitle => 'Limites de catégorie';

  @override
  String get clDescription =>
      'Recevez une alerte lorsque le temps combiné dans une catégorie dépasse une limite quotidienne. Ce sont des alertes uniquement ; les applications ne sont pas bloquées.';

  @override
  String get clAdd => 'Ajouter une limite';

  @override
  String get clEdit => 'Modifier la limite';

  @override
  String get clLimitLabel => 'Limite quotidienne';

  @override
  String get clErrorLimit => 'Entrez une limite supérieure à zéro.';

  @override
  String get clErrorCategory => 'Choisissez une catégorie.';

  @override
  String get clActionLabel => 'Quand la limite est atteinte';

  @override
  String get clActionAlert => 'Alerte seulement';

  @override
  String get clActionSoft => 'Blocage souple (peut être ignoré)';

  @override
  String get clActionHard => 'Blocage strict';

  @override
  String get clExcludedLabel => 'Applications exclues';

  @override
  String get clExcludedAdd => 'Exclure une application de cette limite';

  @override
  String get clExcludedHint =>
      'Ces applications ne comptent pas dans cette limite et ne sont jamais bloquées par elle.';

  @override
  String get cvTitle => 'Visibilité des catégories';

  @override
  String get cvDescription =>
      'Rendez toutes les applications et tous les sites d\'une catégorie privés ou masqués. Les éléments privés ne s\'affichent que si le mode privé est déverrouillé. Les éléments masqués ne sont ni affichés ni suivis. Vos réglages par élément sont conservés : revenir à Normal restaure tout.';

  @override
  String get cvNormal => 'Normale';

  @override
  String get cvPrivate => 'Privée';

  @override
  String get cvHidden => 'Masquée';

  @override
  String get cvAdd => 'Ajouter une catégorie';

  @override
  String get ddTitle => 'Bilan quotidien';

  @override
  String get ddToggleTitle => 'Bilan quotidien';

  @override
  String get ddToggleDescription =>
      'Une notification résumant votre journée une fois l\'heure choisie passée. Les applications privées sont exclues.';

  @override
  String get ddHourLabel => 'Envoyer après';

  @override
  String get dsTitle => 'Synchronisation des appareils';

  @override
  String get dsDescription =>
      'Partagez votre utilisation avec vos autres ordinateurs via un dossier que Dropbox, iCloud Drive ou Syncthing maintient déjà synchronisé. Chaque appareil écrit uniquement son propre fichier, et les données des autres appareils s\'affichent dans Perspectives sans être mélangées aux vôtres. Les applications privées, les sites web et les titres de fenêtres ne sont jamais partagés. Désactiver la synchronisation supprime le fichier de cet appareil du dossier.';

  @override
  String get dsToggle => 'Synchroniser via un dossier';

  @override
  String get dsFolder => 'Dossier de synchronisation';

  @override
  String get dsNoFolder => 'Aucun dossier sélectionné';

  @override
  String get dsChooseFolder => 'Choisir un dossier';

  @override
  String get dsDeviceName => 'Nom de cet appareil';

  @override
  String get dsSyncNow => 'Synchroniser maintenant';

  @override
  String get dsNeverSynced => 'Pas encore synchronisé';

  @override
  String dsLastSynced(String time) {
    return 'Dernière synchronisation $time';
  }

  @override
  String get dsOtherDevices => 'Autres appareils';

  @override
  String get dsNoOthers =>
      'Aucun autre appareil trouvé pour le moment. Activez la synchronisation sur votre autre ordinateur et choisissez le même dossier.';

  @override
  String dsPeerUpdated(String name, String time) {
    return '$name · mis à jour $time';
  }

  @override
  String dsError(String error) {
    return 'Problème de synchronisation : $error';
  }

  @override
  String get insThisDevice => 'Cet appareil';

  @override
  String get insAllDevices => 'Tous les appareils';

  @override
  String insTimelineUnplaced(String time) {
    return '$time de cette journée ne figure pas ci-dessus car aucune heure précise n\'a été enregistrée.';
  }

  @override
  String get mcpEnableTitle => 'Autoriser les assistants IA à se connecter';

  @override
  String mcpStatusError(String error) {
    return 'Démarrage impossible : $error';
  }

  @override
  String get mcpPortTitle => 'Port';

  @override
  String get mcpPortDescription =>
      'Les assistants se connectent à ce port. Changez-le si un autre programme l’utilise déjà.';

  @override
  String get mcpPickFreePort => 'Choisir un port libre';

  @override
  String get mcpAutoOffTitle => 'Arrêt automatique';

  @override
  String get mcpAutoOffDescription =>
      'Arrête le serveur après un moment pour qu’il ne reste pas actif par oubli.';

  @override
  String get mcpAutoOffNever => 'Jamais';

  @override
  String get mcpAutoOff30m => 'Après 30 minutes';

  @override
  String get mcpAutoOff1h => 'Après 1 heure';

  @override
  String get mcpAutoOff8h => 'Après 8 heures';

  @override
  String get mcpClientsTitle => 'Assistants';

  @override
  String get mcpClientsEmpty =>
      'Aucun assistant pour l’instant. Ajoutez-en un pour obtenir un jeton de connexion.';

  @override
  String get mcpAddClient => 'Ajouter un assistant';

  @override
  String mcpClientLastUsed(String when) {
    return 'Dernière utilisation : $when';
  }

  @override
  String get mcpClientNeverUsed => 'Jamais utilisé';

  @override
  String get mcpClientLimitReached =>
      'Vous pouvez ajouter jusqu à 10 assistants.';

  @override
  String get mcpRevoke => 'Révoquer';

  @override
  String get mcpNewToken => 'Nouveau jeton';

  @override
  String get mcpCreate => 'Créer';

  @override
  String get mcpCancel => 'Annuler';

  @override
  String get mcpDone => 'Terminé';

  @override
  String get mcpCopy => 'Copier';

  @override
  String get mcpCopied => 'Copié';

  @override
  String get mcpScopeRangeTitle => 'Historique';

  @override
  String get mcpScopeRangeDescription =>
      'Jusqu où les assistants peuvent remonter.';

  @override
  String get mcpRange7 => '7 derniers jours';

  @override
  String get mcpRange30 => '30 derniers jours';

  @override
  String get mcpRange90 => '90 derniers jours';

  @override
  String get mcpRange365 => 'Dernière année';

  @override
  String get mcpRangeAll => 'Tout l’historique';

  @override
  String get mcpScopeApps => 'Utilisation des applications';

  @override
  String get mcpScopeWebsites => 'Utilisation des sites web';

  @override
  String get mcpScopeFocus => 'Sessions de concentration';

  @override
  String get mcpScopeLimits => 'Limites';

  @override
  String get mcpScopeTitles => 'Titres de fenêtres';

  @override
  String get mcpScopeTitlesDescription =>
      'Les titres peuvent contenir du texte privé. Nécessite d’activer le suivi des titres de fenêtres.';

  @override
  String get mcpScopeHidden => 'Éléments masqués';

  @override
  String get mcpScopeHiddenDescription =>
      'Inclure les apps et sites que vous avez masqués de vos listes.';

  @override
  String get mcpPrivateNote =>
      'Les éléments que vous avez marqués comme privés ne sont jamais partagés avec les assistants.';

  @override
  String get mcpToolsTitle => 'Outils';

  @override
  String get mcpToolsDescription =>
      'Désactivez les outils que les assistants ne doivent pas utiliser. Les outils désactivés leur sont cachés.';

  @override
  String get mcpActivityTitle => 'Activité récente';

  @override
  String get mcpActivityEmpty => 'Aucune requête pour l’instant.';

  @override
  String get mcpActivityClear => 'Effacer';

  @override
  String get mcpActivityKeep => 'Conserver un journal d’activité';

  @override
  String get mcpConnectDescription =>
      'Choisissez un assistant, puis copiez les réglages de votre outil.';

  @override
  String get mcpConnectCodex => 'Codex (config.toml)';

  @override
  String get mcpConnectClaudeCode => 'Claude Code (terminal)';

  @override
  String get mcpConnectGeneric => 'Autres clients (JSON)';

  @override
  String get mcpConnectDesktopNote =>
      'Claude Desktop ne peut pas joindre un serveur local par URL ; il utilise donc une petite extension. Enregistrez-la, ouvrez le fichier pour l’installer et collez un jeton quand il est demandé.';

  @override
  String get mcpToolStateOff => 'Désactivé';

  @override
  String get mcpToolStateAsk => 'Me demander';

  @override
  String get mcpToolStateOn => 'Autoriser';

  @override
  String get mcpToolsWriteTitle => 'Outils qui font des modifications';

  @override
  String get mcpChangesTitle => 'Modifications faites par les assistants';

  @override
  String get mcpChangesEmpty => 'Aucune modification pour l’instant.';

  @override
  String get mcpUndo => 'Annuler';

  @override
  String get mcpUndone => 'Annulé';

  @override
  String get mcpApprovalTitle => 'Un assistant veut faire une modification';

  @override
  String mcpApprovalFrom(String client) {
    return 'De $client';
  }

  @override
  String get mcpApprovalAllowOnce => 'Autoriser une fois';

  @override
  String get mcpApprovalAllowSession => 'Autoriser 30 minutes';

  @override
  String get mcpApprovalDeny => 'Refuser';

  @override
  String get mcpOriginsTitle => 'Origines web autorisées';

  @override
  String get mcpOriginsDescription =>
      'Avancé. Les pages web sont bloquées par défaut. Ajoutez une origine comme https://example.com seulement si un outil basé sur le navigateur doit se connecter.';

  @override
  String get mcpOriginsInvalid =>
      'Utilisez des origines comme https://example.com, séparées par des virgules.';

  @override
  String get mcpBundleSave => 'Enregistrer l’extension Claude Desktop';

  @override
  String mcpBundleSaved(String path) {
    return 'Enregistré dans $path';
  }

  @override
  String mcpBundleFailed(String error) {
    return 'Impossible d’enregistrer l’extension : $error';
  }

  @override
  String mcpChangeLimit(String name, String limit, String previous) {
    return 'Définir la limite quotidienne de « $name » à $limit (actuellement : $previous)';
  }

  @override
  String mcpChangeOverall(String limit, String previous) {
    return 'Définir la limite quotidienne globale à $limit (actuellement : $previous)';
  }

  @override
  String mcpChangeCategory(String name, String from, String to) {
    return 'Déplacer « $name » de « $from » vers « $to »';
  }

  @override
  String mcpChangeRule(String text, String category) {
    return 'Ajouter une règle : les apps contenant « $text » vont dans « $category »';
  }

  @override
  String get mcpChangeFocusStart => 'Démarrer une session de concentration';

  @override
  String get mcpChangeFocusPause =>
      'Mettre en pause le minuteur de concentration';

  @override
  String get mcpChangeFocusResume => 'Reprendre le minuteur de concentration';

  @override
  String get mcpChangeFocusStop =>
      'Arrêter la session de concentration (la progression sera réinitialisée)';

  @override
  String get mcpUndoStaleLimit =>
      'La limite a été modifiée depuis, elle a donc été laissée telle quelle.';

  @override
  String get mcpUndoStaleCategory =>
      'La catégorie a été modifiée depuis, elle a donc été laissée telle quelle.';

  @override
  String get mcpUndoRuleGone => 'La règle a déjà été supprimée.';

  @override
  String get mcpUndoFailed => 'Impossible d’annuler cette modification.';

  @override
  String get mcpToolGetServerInfo => 'Informations d’accès';

  @override
  String get mcpToolGetScreenTimeSummary => 'Résumé du temps d’écran';

  @override
  String get mcpToolGetDailyTotals => 'Totaux quotidiens';

  @override
  String get mcpToolGetTopApps => 'Applications les plus utilisées';

  @override
  String get mcpToolGetAppDetails => 'Détails de l’application';

  @override
  String get mcpToolGetTopWebsites => 'Sites les plus visités';

  @override
  String get mcpToolGetWebsiteDetails => 'Détails du site';

  @override
  String get mcpToolGetCategoryBreakdown => 'Répartition par catégorie';

  @override
  String get mcpToolComparePeriods => 'Comparer à la période précédente';

  @override
  String get mcpToolGetLimitsStatus => 'État des limites';

  @override
  String get mcpToolGetFocusStats => 'Statistiques de concentration';

  @override
  String get mcpToolListCategories => 'Catégories';

  @override
  String get mcpToolGetWindowTitles => 'Titres de fenêtres';

  @override
  String get mcpToolSetAppLimit => 'Définir la limite d’une application';

  @override
  String get mcpToolSetSiteLimit => 'Définir la limite d’un site';

  @override
  String get mcpToolSetOverallLimit => 'Définir la limite quotidienne globale';

  @override
  String get mcpToolSetCategory => 'Changer une catégorie';

  @override
  String get mcpToolAddCategoryRule => 'Ajouter une règle de catégorie';

  @override
  String get mcpToolControlFocus => 'Contrôler le minuteur de concentration';

  @override
  String get mcpToolListBrowsers => 'Navigateurs';

  @override
  String get mcpToolGetUsagePatterns => 'Habitudes d’utilisation';

  @override
  String get mcpToolGetFocusStatus => 'État du minuteur de concentration';

  @override
  String get mcpToolListCategoryRules => 'Règles de catégorie';

  @override
  String mcpChangeHide(String name) {
    return 'Masquer « $name » de vos listes';
  }

  @override
  String get mcpUndoStaleVisibility =>
      'Il n’est plus masqué, rien n’a donc été modifié.';

  @override
  String get mcpToolGetStreaks => 'Séries';

  @override
  String get mcpToolHideItem => 'Masquer une application ou un site';

  @override
  String get mcpToolSearchItems => 'Rechercher des applications et des sites';

  @override
  String get mcpToolGetAlertSettings => 'Réglages des alertes';

  @override
  String get mcpToolExportUsageCsv => 'Exporter l’utilisation en CSV';

  @override
  String get mcpToolListCategoryLimits => 'Limites par catégorie';

  @override
  String get mcpToolGetCategoryVisibility => 'Visibilité des catégories';

  @override
  String get mcpToolListPrivacyFilters => 'Filtres de confidentialité';

  @override
  String get mcpToolGetTrackingSettings => 'Réglages du suivi';

  @override
  String get mcpToolGetFocusSettings => 'Réglages de concentration';

  @override
  String get mcpToolGetDailyDigest => 'Résumé quotidien';

  @override
  String get mcpToolGetInsights => 'Analyses';

  @override
  String get mcpToolGetHabitProfile => 'Profil d’habitudes';

  @override
  String get mcpToolGetWeeklyStory => 'Récit de la semaine';

  @override
  String get mcpToolGetManualLog => 'Journal de temps manuel';

  @override
  String get mcpToolListDevices => 'Autres appareils';

  @override
  String get mcpToolGetDeviceUsage => 'Utilisation sur d’autres appareils';

  @override
  String get mcpToolGetExtensionStatus => 'État de l’extension du navigateur';

  @override
  String get mcpToolListBlockedSites => 'Sites bloqués';

  @override
  String get mcpToolSetCategoryLimit => 'Définir une limite de catégorie';

  @override
  String get mcpToolDeleteCategoryLimit => 'Supprimer une limite de catégorie';

  @override
  String get mcpToolExcludeFromCategoryLimit =>
      'Exclure une application d’une limite de catégorie';

  @override
  String get mcpToolAddManualEntry => 'Saisir du temps à la main';

  @override
  String get mcpToolDeleteManualEntry =>
      'Supprimer une entrée de temps manuelle';

  @override
  String get mcpToolStartStopwatch => 'Démarrer le chronomètre';

  @override
  String get mcpToolStopStopwatch => 'Arrêter le chronomètre';

  @override
  String get mcpToolSetFocusSettings =>
      'Modifier les réglages de concentration';

  @override
  String get mcpToolSetAlertSettings => 'Modifier les réglages des alertes';

  @override
  String get mcpToolSetNotificationTypes =>
      'Modifier les types de notification';

  @override
  String get mcpToolSetDailyDigest => 'Modifier le résumé quotidien';

  @override
  String get mcpToolUpdateCategoryRule => 'Modifier une règle de catégorie';

  @override
  String get mcpToolDeleteCategoryRule => 'Supprimer une règle de catégorie';

  @override
  String get mcpToolMoveCategoryRule => 'Réordonner une règle de catégorie';

  @override
  String get mcpToolCreateCategory => 'Créer une catégorie';

  @override
  String get mcpToolRenameItem => 'Renommer une application ou un site';

  @override
  String get mcpToolSetCategoryVisibility =>
      'Rendre une catégorie privée ou masquée';

  @override
  String get mcpToolMarkPrivate =>
      'Marquer une application ou un site comme privé';

  @override
  String get mcpToolRenameBrowser => 'Renommer un navigateur';

  @override
  String get mcpToolDismissInsight => 'Ignorer une analyse';

  @override
  String get mcpToolSetBlockingBehavior =>
      'Choisir ce qui se passe à une limite';

  @override
  String get mcpToolSetIdleTimeout => 'Définir le délai d’inactivité';

  @override
  String mcpChangeCatLimit(String category, String limit, String previous) {
    return 'Définir une limite de $limit par jour pour la catégorie « $category » (actuellement : $previous)';
  }

  @override
  String mcpChangeCatLimitSoft(String category, String limit, String previous) {
    return 'Définir une limite souple de $limit par jour pour la catégorie « $category » (une superposition que vous pouvez fermer ; actuellement : $previous)';
  }

  @override
  String mcpChangeCatLimitDelete(String category) {
    return 'Supprimer la limite quotidienne de la catégorie « $category »';
  }

  @override
  String mcpChangeCatLimitExclude(String name, String category) {
    return 'Exclure « $name » de la limite de la catégorie « $category »';
  }

  @override
  String mcpChangeCatLimitInclude(String name, String category) {
    return 'Inclure de nouveau « $name » dans la limite de la catégorie « $category »';
  }

  @override
  String mcpChangeManualAdd(String minutes, String label) {
    return 'Enregistrer $minutes comme « $label » dans le journal de temps manuel';
  }

  @override
  String mcpChangeManualDelete(String label) {
    return 'Supprimer l’entrée de temps manuelle « $label »';
  }

  @override
  String mcpChangeStopwatchStart(String label) {
    return 'Démarrer le chronomètre pour « $label »';
  }

  @override
  String mcpChangeStopwatchStop(String label) {
    return 'Arrêter le chronomètre « $label » et enregistrer le temps';
  }

  @override
  String mcpChangeFocusSettings(String details) {
    return 'Modifier les réglages de concentration : $details';
  }

  @override
  String mcpChangeAlertSettings(String details) {
    return 'Modifier les réglages des alertes : $details';
  }

  @override
  String mcpChangeNotificationTypes(String details) {
    return 'Modifier les notifications : $details';
  }

  @override
  String mcpChangeDigestSet(String hour) {
    return 'Activer le résumé quotidien à $hour';
  }

  @override
  String get mcpChangeDigestOff => 'Désactiver le résumé quotidien';

  @override
  String mcpChangeIdle(String seconds) {
    return 'Me considérer inactif après $seconds sans activité';
  }

  @override
  String get mcpChangeBlockingSoft =>
      'À une limite, afficher une superposition pouvant être fermée';

  @override
  String get mcpChangeBlockingNone => 'À une limite, me le rappeler seulement';

  @override
  String mcpChangeRuleUpdate(String text, String category) {
    return 'Modifier la règle de catégorie pour « $text » : elle va maintenant vers « $category »';
  }

  @override
  String mcpChangeRuleEnable(String text) {
    return 'Activer la règle de catégorie pour « $text »';
  }

  @override
  String mcpChangeRuleDisable(String text) {
    return 'Désactiver la règle de catégorie pour « $text »';
  }

  @override
  String mcpChangeRuleDelete(String text) {
    return 'Supprimer la règle de catégorie pour « $text »';
  }

  @override
  String mcpChangeRuleMove(String text, String position) {
    return 'Déplacer la règle de catégorie pour « $text » à la position $position';
  }

  @override
  String mcpChangeCategoryCreate(String name) {
    return 'Créer la catégorie « $name »';
  }

  @override
  String mcpChangeItemRename(String name, String newName) {
    return 'Renommer « $name » en « $newName »';
  }

  @override
  String mcpChangeVisibilityPrivate(String category) {
    return 'Rendre la catégorie « $category » privée';
  }

  @override
  String mcpChangeVisibilityHidden(String category) {
    return 'Masquer la catégorie « $category »';
  }

  @override
  String mcpChangeMarkPrivate(String name) {
    return 'Marquer « $name » comme privé';
  }

  @override
  String mcpChangeBrowserRename(String oldName, String newName) {
    return 'Renommer le navigateur « $oldName » en « $newName »';
  }

  @override
  String mcpChangeInsightDismiss(String title) {
    return 'Ignorer l’analyse « $title »';
  }

  @override
  String get mcpChangeFocusShortBreak => 'Démarrer une courte pause';

  @override
  String get mcpChangeFocusLongBreak => 'Démarrer une longue pause';

  @override
  String get mcpUndoStaleValue =>
      'Il a été modifié depuis, rien n’a donc été annulé.';

  @override
  String get mcpScopeManual => 'Journal de temps manuel';

  @override
  String get mcpScopeManualDescription =>
      'Libellés saisis pour le temps que vous avez enregistré vous-même. Désactivé par défaut.';

  @override
  String get mcpScopeDevices => 'Autres appareils';

  @override
  String get mcpScopeDevicesDescription =>
      'Utilisation partagée par vos autres ordinateurs via la synchronisation des appareils. Désactivé par défaut.';

  @override
  String get mcpCompactToolsTitle => 'Liste d\'outils compacte';

  @override
  String get mcpCompactToolsDescription =>
      'Montre aux assistants une courte liste de groupes d\'outils au lieu de tous les outils, ce qui économise beaucoup de contexte. Ils recherchent ceux dont ils ont besoin. Désactivez si votre assistant a du mal à trouver les outils.';

  @override
  String mcpRevokeConfirmTitle(String client) {
    return 'Supprimer $client ?';
  }

  @override
  String mcpRevokeConfirmBody(String client) {
    return '$client perd l\'accès immédiatement et son jeton cesse de fonctionner.';
  }

  @override
  String mcpNewTokenConfirmTitle(String client) {
    return 'Créer un nouveau jeton pour $client ?';
  }

  @override
  String mcpNewTokenConfirmBody(String client) {
    return 'Le jeton actuel cesse de fonctionner immédiatement. Vous devrez donner le nouveau à $client.';
  }

  @override
  String mcpApprovalCountdown(int seconds) {
    return 'Expire dans $seconds s';
  }

  @override
  String mcpApprovalQueue(int current, int total) {
    return 'Demande $current sur $total';
  }

  @override
  String get mcpApprovalSessionNote =>
      '« Autoriser pendant 30 minutes » ne couvre que ce type de modification de cet assistant.';

  @override
  String get mcpApprovalCareful =>
      'Cela modifie le fonctionnement des limites, du blocage, du suivi ou de la confidentialité. Vérifiez attentivement.';

  @override
  String get mcpToolOffByDefault =>
      'Désactivé au départ, car il modifie le fonctionnement des limites, du suivi ou de la confidentialité.';

  @override
  String get mcpToolNeedsScope =>
      'Indisponible tant que son accès aux données ci-dessus est désactivé.';

  @override
  String get mcpToolsSearch => 'Rechercher des outils';

  @override
  String get mcpToolsNoMatch => 'Aucun outil ne correspond.';

  @override
  String get mcpPortInvalid => 'Saisissez un port entre 1024 et 65535.';

  @override
  String get mcpPortChangeNote =>
      'Changer le port déconnecte les assistants. Mettez ensuite à jour leurs paramètres de connexion.';

  @override
  String get mcpShowMore => 'Afficher plus';

  @override
  String get mcpShowFewer => 'Afficher moins';

  @override
  String get mcpChangesDescription =>
      'Les modifications peuvent être annulées ici pendant 7 jours.';

  @override
  String get mcpCatOverview => 'Aperçu et rapports';

  @override
  String get mcpCatApps => 'Applications';

  @override
  String get mcpCatWebsites => 'Sites web et navigateurs';

  @override
  String get mcpCatLimits => 'Limites et alertes';

  @override
  String get mcpCatFocus => 'Minuteur de concentration';

  @override
  String get mcpCatOrganize => 'Catégories et noms';

  @override
  String get mcpCatPrivacy => 'Confidentialité';

  @override
  String get mcpCatInsights => 'Analyses';

  @override
  String get mcpCatTimeLog => 'Journal de temps manuel';

  @override
  String get mcpCatDevices => 'Autres appareils';

  @override
  String get mcpCatTracking => 'Suivi';

  @override
  String get mcpConnectTokenHint =>
      'Choisissez un assistant et son jeton est renseigné ci-dessous, prêt à copier. Les assistants créés avant cette mise à jour ont d\'abord besoin d\'un nouveau jeton.';

  @override
  String get mcpShowToken => 'Afficher le jeton';

  @override
  String get mcpConnectChoose => 'Assistant à renseigner';

  @override
  String get mcpConnectPlaceholder => 'Espace réservé (sans jeton)';

  @override
  String get aiButtonLabel => 'Assistant';

  @override
  String get aiButtonTooltip => 'Ouvrir l\'assistant IA';

  @override
  String get aiPageTitle => 'Assistant';

  @override
  String get aiNewChat => 'Nouvelle discussion';

  @override
  String get aiHistory => 'Discussions';

  @override
  String get aiSettingsButton => 'Réglages IA';

  @override
  String get aiChangeModel => 'Changer de modèle';

  @override
  String get aiGreeting => 'Que voulez-vous examiner ?';

  @override
  String get aiGreetingSub =>
      'Posez des questions sur votre temps d\'écran. L\'assistant lit votre utilisation et, seulement avec votre accord, modifie les limites et les réglages.';

  @override
  String get aiStarterWeekTitle => 'Comment s\'est passée ma semaine ?';

  @override
  String get aiStarterWeekArea => 'Vue d\'ensemble';

  @override
  String get aiStarterWeekPrompt =>
      'Fais-moi un court bilan de mon temps d\'écran cette semaine : le total, mes principales applications et sites web, et la comparaison avec la semaine dernière.';

  @override
  String get aiStarterDistractTitle => 'Qu\'est-ce qui me distrait le plus ?';

  @override
  String get aiStarterDistractArea => 'Applications et sites web';

  @override
  String get aiStarterDistractPrompt =>
      'Quelles applications et quels sites web prennent le plus de mon temps sans être productifs ? Montre les chiffres et repère des tendances, comme l\'heure de la journée.';

  @override
  String get aiStarterLimitsTitle => 'Suggérer des limites saines';

  @override
  String get aiStarterLimitsArea => 'Limites';

  @override
  String get aiStarterLimitsPrompt =>
      'Regarde mon utilisation récente et propose des limites quotidiennes raisonnables pour les applications et sites web où je passe le plus de temps. Explique chacune et demande-moi avant de rien régler.';

  @override
  String get aiStarterFocusTitle => 'Planifier mes temps de concentration';

  @override
  String get aiStarterFocusArea => 'Concentration';

  @override
  String get aiStarterFocusPrompt =>
      'D\'après les moments où je suis le plus actif et ce qui me distrait, propose un programme de concentration pour demain.';

  @override
  String get aiComposerHint => 'Posez une question sur votre temps d\'écran…';

  @override
  String get aiSend => 'Envoyer';

  @override
  String get aiStop => 'Arrêter';

  @override
  String aiPrivacyRemote(String provider) {
    return 'Les réponses viennent de $provider. Les données de temps d\'écran lues par l\'assistant lui sont envoyées.';
  }

  @override
  String get aiPrivacyLocal =>
      'Fonctionne sur cet ordinateur. Rien n\'est envoyé sur Internet.';

  @override
  String get aiSetupTitle => 'Connecter un modèle';

  @override
  String get aiSetupBody =>
      'Ajoutez votre propre clé d\'API, ou utilisez un modèle qui fonctionne sur cet ordinateur. Rien n\'est envoyé tant que vous ne l\'avez pas fait.';

  @override
  String get aiSetupAdd => 'Ajouter un fournisseur';

  @override
  String get aiSetupLocal => 'Utiliser un modèle local';

  @override
  String get aiSetupLocalMissing =>
      'Aucun serveur de modèles local trouvé sur localhost:11434. Lancez Ollama ou ajoutez un fournisseur manuellement.';

  @override
  String aiSetupLocalFound(int count) {
    return 'Ollama trouvé avec $count modèles.';
  }

  @override
  String get aiNoModelTitle => 'Choisir un modèle';

  @override
  String get aiNoModelBody =>
      'Aucun modèle n\'est encore sélectionné pour ce fournisseur. Ouvrez les réglages IA, puis récupérez ou ajoutez un modèle.';

  @override
  String aiConsentTitle(String provider) {
    return 'Envoyer vos données à $provider ?';
  }

  @override
  String aiConsentBody(String provider) {
    return 'Pour répondre, l\'assistant envoie ce qu\'il lit (comme les noms d\'applications et de sites web et le temps passé) à $provider. Les éléments privés et masqués ne sont jamais inclus. Vous décidez de ce qu\'il peut lire dans les réglages IA.';
  }

  @override
  String get aiConsentAllow => 'Autoriser';

  @override
  String get aiConsentReview => 'Revoir ce qu\'il peut lire';

  @override
  String aiSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count étapes',
      one: '1 étape',
    );
    return '$_temp0';
  }

  @override
  String get aiStepDenied => 'Refusé';

  @override
  String get aiStepFailed => 'Échec';

  @override
  String aiStepRunning(String tool) {
    return 'Exécution de $tool…';
  }

  @override
  String get aiThinking => 'Réflexion…';

  @override
  String get aiCopy => 'Copier';

  @override
  String get aiCopied => 'Copié';

  @override
  String get aiRegenerate => 'Réessayer';

  @override
  String get aiEditMessage => 'Modifier';

  @override
  String get aiEditSend => 'Renvoyer';

  @override
  String get aiCancel => 'Annuler';

  @override
  String get aiCutOff => 'Cette réponse a été interrompue.';

  @override
  String get aiStoppedNote => 'Arrêté.';

  @override
  String get aiChangesNotUndone =>
      'Les modifications déjà faites par l\'assistant ne sont pas annulées. Vous pouvez les annuler dans les réglages IA.';

  @override
  String get aiRetry => 'Réessayer';

  @override
  String aiRetrying(int seconds) {
    return 'Nouvelle tentative dans $seconds s…';
  }

  @override
  String get aiToolsUnsupported =>
      'Ce modèle ne peut pas utiliser d\'outils : il peut discuter, mais pas lire vos données. Choisissez un autre modèle pour cela.';

  @override
  String get aiErrAuth =>
      'La clé a été refusée. Vérifiez la clé d\'API dans les réglages IA.';

  @override
  String get aiErrRate =>
      'Trop de requêtes, ou plus de crédit. Réessayez plus tard.';

  @override
  String get aiErrNotFound =>
      'L\'adresse ou le modèle est introuvable. Vérifiez-les dans les réglages IA.';

  @override
  String get aiErrContext =>
      'Cette conversation est trop longue pour le modèle. Commencez une nouvelle discussion.';

  @override
  String aiErrBad(String detail) {
    return 'Le fournisseur a refusé la requête : $detail';
  }

  @override
  String get aiErrServer =>
      'Le fournisseur a rencontré un problème. Réessayez dans un instant.';

  @override
  String get aiErrNetwork =>
      'Impossible de joindre le fournisseur. Vérifiez votre connexion et l\'adresse.';

  @override
  String get aiErrMalformed =>
      'Le fournisseur a renvoyé une réponse illisible.';

  @override
  String get aiErrFiltered => 'Le modèle a refusé de répondre.';

  @override
  String get aiApprovalTitle => 'L\'assistant veut faire une modification';

  @override
  String get aiHistoryEmpty => 'Aucune discussion enregistrée pour l\'instant.';

  @override
  String get aiHistoryOff =>
      'Les discussions ne sont pas enregistrées. Vous pouvez l\'activer dans les réglages IA.';

  @override
  String get aiHistorySearch => 'Rechercher des discussions';

  @override
  String get aiHistoryRename => 'Renommer';

  @override
  String get aiHistoryDelete => 'Supprimer';

  @override
  String get aiDeleteChatTitle => 'Supprimer cette discussion ?';

  @override
  String get aiDeleteChatBody =>
      'Elle est supprimée de cet appareil et ne peut pas être récupérée.';

  @override
  String get aiUntitledChat => 'Nouvelle discussion';

  @override
  String get aiSettingsTitle => 'Réglages IA';

  @override
  String get aiSettingsBack => 'Retour à la discussion';

  @override
  String get aiTabProviders => 'Fournisseurs';

  @override
  String get aiTabAssistant => 'Assistant';

  @override
  String get aiTabAccess => 'Accès aux données';

  @override
  String get aiTabTools => 'Outils';

  @override
  String get aiTabMcp => 'Serveur MCP';

  @override
  String get aiProvidersIntro =>
      'Utilisez votre propre compte avec n\'importe quel fournisseur. Les clés restent sur cet appareil.';

  @override
  String get aiProvidersEmpty => 'Aucun fournisseur pour l\'instant.';

  @override
  String get aiAddProvider => 'Ajouter un fournisseur';

  @override
  String get aiEditProvider => 'Modifier';

  @override
  String get aiProviderPreset => 'Fournisseur';

  @override
  String get aiProviderName => 'Nom';

  @override
  String get aiProviderType => 'Type d\'API';

  @override
  String get aiTypeOpenai => 'Compatible OpenAI';

  @override
  String get aiTypeAnthropic => 'Anthropic';

  @override
  String get aiTypeGoogle => 'Google Gemini';

  @override
  String get aiProviderUrl => 'Adresse';

  @override
  String get aiProviderUrlInvalid =>
      'Saisissez une adresse complète, par exemple https://api.example.com/v1';

  @override
  String aiProviderFinalUrl(String url) {
    return 'Les requêtes vont à : $url';
  }

  @override
  String get aiProviderPlainHttp =>
      'Cette adresse n\'est pas chiffrée. Ne l\'utilisez que pour un programme de cet ordinateur ou un réseau de confiance.';

  @override
  String get aiProviderKey => 'Clé d\'API';

  @override
  String get aiProviderKeySaved =>
      'Une clé est enregistrée. Saisissez-en une nouvelle pour la remplacer.';

  @override
  String get aiProviderKeyNone => 'Ce fournisseur n\'a pas besoin de clé.';

  @override
  String get aiProviderGetKey => 'Obtenir une clé';

  @override
  String get aiProviderKeyChangedNote =>
      'Modifier l\'adresse supprime la clé enregistrée, afin qu\'elle ne soit jamais envoyée à un autre hôte.';

  @override
  String get aiProviderKeyFailed =>
      'Cet ordinateur n\'a pas pu stocker la clé de façon sécurisée ; rien n\'a été enregistré.';

  @override
  String get aiProviderTest => 'Tester la connexion';

  @override
  String get aiProviderTestOk => 'Connecté.';

  @override
  String get aiProviderFetchModels => 'Récupérer les modèles';

  @override
  String aiProviderFetched(int count) {
    return '$count modèles trouvés.';
  }

  @override
  String get aiProviderModels => 'Modèles dans la discussion';

  @override
  String get aiProviderModelsHint =>
      'Cochez les modèles que vous voulez pouvoir choisir dans la discussion.';

  @override
  String get aiProviderNoModelList =>
      'Ce service n\'a pas listé ses modèles. Ajoutez-en un par son nom ci-dessous.';

  @override
  String get aiProviderAddModel => 'Ajouter un modèle par son nom';

  @override
  String get aiProviderAddModelHint => 'Nom du modèle';

  @override
  String get aiProviderDefault => 'Par défaut';

  @override
  String get aiProviderLocalBadge => 'Sur cet ordinateur';

  @override
  String get aiProviderSave => 'Enregistrer';

  @override
  String get aiProviderRemove => 'Retirer le fournisseur';

  @override
  String aiProviderRemoveConfirm(String name) {
    return 'Retirer $name ? Sa clé enregistrée est supprimée.';
  }

  @override
  String get aiProviderNameRequired => 'Donnez un nom au fournisseur.';

  @override
  String get aiAllowWritesTitle => 'Autoriser les modifications';

  @override
  String get aiAllowWritesDesc =>
      'Permet à l\'assistant de modifier les limites et les réglages. Chaque modification demande toujours votre accord.';

  @override
  String get aiSaveHistoryTitle =>
      'Enregistrer les discussions sur cet appareil';

  @override
  String get aiSaveHistoryDesc =>
      'Conserve les conversations pour pouvoir les rouvrir. Désactivez pour ne rien conserver.';

  @override
  String get aiMaxStepsTitle => 'Étapes par réponse';

  @override
  String get aiMaxStepsDesc =>
      'Combien d\'appels d\'outils l\'assistant peut faire pour une question.';

  @override
  String get aiInstructionsTitle => 'Vos instructions';

  @override
  String get aiInstructionsDesc =>
      'Ajoutées à chaque discussion, par exemple la façon dont vous aimez que les réponses soient rédigées.';

  @override
  String get aiInstructionsHint =>
      'Par exemple : réponses courtes, en minutes plutôt qu\'en secondes.';

  @override
  String get aiCompactTitle => 'Liste d\'outils compacte';

  @override
  String get aiCompactDesc =>
      'Envoie une courte liste d\'outils et laisse l\'assistant chercher le reste. Utilise beaucoup moins de jetons.';

  @override
  String get aiClearChats => 'Supprimer toutes les discussions';

  @override
  String get aiClearChatsConfirm =>
      'Supprimer toutes les discussions enregistrées ? Cette action est irréversible.';

  @override
  String get aiClearChatsDone => 'Toutes les discussions ont été supprimées.';

  @override
  String get aiAccessIntro =>
      'Ce que l\'assistant peut lire. C\'est indépendant de ce que d\'autres applications peuvent lire via le serveur MCP.';

  @override
  String get aiConsentedTitle =>
      'Fournisseurs autorisés à recevoir des données';

  @override
  String get aiConsentedNone => 'Aucun pour l\'instant.';

  @override
  String get aiConsentRevoke => 'Redemander';

  @override
  String get aiToolsIntro =>
      'Désactivez des outils précis, ou faites en sorte que les modifications demandent toujours. Les outils sensibles sont désactivés au départ.';

  @override
  String get aiToolsNone => 'Aucun outil disponible ici.';

  @override
  String get aiWebReadOnly =>
      'Dans l\'extension de navigateur, l\'assistant peut lire le temps passé sur les sites web mais ne peut rien modifier.';

  @override
  String get aiCardTitle => 'Assistant IA';

  @override
  String get aiCardDescription =>
      'Discutez avec un modèle de votre temps d\'écran avec votre propre clé d\'API, et laissez d\'autres applications se connecter via MCP.';

  @override
  String get aiCardOpen => 'Ouvrir les réglages IA';

  @override
  String aiCardStatusProvider(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fournisseurs configurés',
      one: '1 fournisseur configuré',
    );
    return '$_temp0';
  }

  @override
  String get aiCardStatusNone => 'Aucun fournisseur configuré pour l\'instant';

  @override
  String get aiEffortLabel => 'Raisonnement';

  @override
  String get aiEffortAuto => 'Auto';

  @override
  String get aiEffortOff => 'Désactivé';

  @override
  String get aiEffortLow => 'Faible';

  @override
  String get aiEffortMedium => 'Moyen';

  @override
  String get aiEffortHigh => 'Élevé';

  @override
  String get aiEffortHint =>
      'Combien le modèle réfléchit avant de répondre. Plus c\'est élevé, plus c\'est lent et gourmand en jetons. Tous les modèles ne le gèrent pas.';

  @override
  String get aiProfileTitle => 'À propos de vous';

  @override
  String get aiProfileDesc =>
      'Partagé avec l\'assistant dans chaque discussion pour qu\'il s\'adresse à vous et réponde à votre façon.';

  @override
  String get aiProfileNameHint => 'Comment doit-il vous appeler ?';

  @override
  String get aiProfileAboutHint =>
      'Ce qu\'il doit savoir : vos objectifs, votre emploi du temps, ce que vous voulez réduire.';

  @override
  String get aiMemoryTitle => 'Mémoire';

  @override
  String get aiMemoryDesc =>
      'Courtes notes que l\'assistant garde en tête dans chaque discussion. Elles restent sur cet appareil et partent chez votre fournisseur avec chaque message.';

  @override
  String get aiMemoryEnableTitle => 'Utiliser la mémoire';

  @override
  String get aiMemoryAdd => 'Ajouter une note';

  @override
  String get aiMemoryHint =>
      'Par exemple : j\'étudie de 9 h à 12 h, ne propose pas de limites à ce moment.';

  @override
  String get aiMemoryEmpty => 'Aucune note pour l\'instant.';

  @override
  String get aiMemoryRemove => 'Retirer';

  @override
  String get aiMemoryFull =>
      'La mémoire est pleine. Retirez une note pour en ajouter une autre.';

  @override
  String get aiAutoCompactTitle => 'Résumer les longues discussions';

  @override
  String get aiAutoCompactDesc =>
      'Quand une discussion s\'allonge, les anciens messages sont remplacés par un court résumé pour que la conversation continue. La discussion complète reste à l\'écran.';

  @override
  String get aiCompacting => 'Résumé de la conversation précédente…';

  @override
  String get aiRemember => 'Retenir ceci';

  @override
  String get aiRemembered => 'Enregistré dans la mémoire';

  @override
  String get aiConnectLink => 'Utiliser Claude, ChatGPT ou une autre appli';

  @override
  String get aiConnectTitle => 'Utilisez votre propre appli d\'IA avec Scolect';

  @override
  String get aiConnectIntro =>
      'Vous utilisez déjà une appli d\'IA comme Claude, ChatGPT ou Cursor ? Vous pouvez lui laisser voir votre temps d\'écran pour l\'interroger là-bas plutôt qu\'ici. Cela prend environ une minute.';

  @override
  String get aiConnectStep1Title =>
      'Autoriser d\'autres applis sur cet ordinateur';

  @override
  String get aiConnectStep1Body =>
      'Cela ouvre une connexion uniquement locale sur cet ordinateur : seules les applis que vous configurez peuvent demander votre usage à Scolect. Scolect n\'envoie rien sur Internet de lui-même ; l\'appli que vous connectez peut partager ce qu\'elle lit avec son propre fournisseur d\'IA. Vous pouvez désactiver cela à tout moment.';

  @override
  String get aiConnectStep2Title =>
      'Choisir votre appli et copier la configuration';

  @override
  String get aiConnectStep2Body =>
      'Choisissez votre appli dans la liste. Scolect montre exactement quoi copier et où le coller.';

  @override
  String get aiConnectStep3Title => 'La coller et redémarrer votre appli';

  @override
  String get aiConnectStep3Body =>
      'Posez-lui ensuite une question comme « Combien de temps ai-je passé sur YouTube cette semaine ? »';

  @override
  String get aiConnectStep4Title => 'Vous gardez le contrôle';

  @override
  String get aiConnectStep4Body =>
      'Les applis ne lisent que ce que vous autorisez, et Scolect vous demande avant tout changement.';

  @override
  String get aiConnectOn => 'D\'autres applis peuvent se connecter';

  @override
  String get aiConnectOff => 'D\'autres applis ne peuvent pas se connecter';

  @override
  String get aiConnectOpenSetup =>
      'Choisir mon appli et copier la configuration';

  @override
  String get aiConnectClose => 'Fermer';

  @override
  String get aiSetupConnectChip => 'Connecter un modèle';

  @override
  String get aiToolHelp => 'A consulté le guide d\'aide';

  @override
  String get aiToolRemember => 'A enregistré une note dans la mémoire';

  @override
  String get aiToolForget => 'A retiré une note de la mémoire';

  @override
  String get aiCodeCopy => 'Copier le code';

  @override
  String get aiPrivateChat => 'Discussion privée (non enregistrée)';

  @override
  String get aiPrivateBanner =>
      'Discussion privée : cette conversation ne sera pas enregistrée.';

  @override
  String get aiMoreMenu => 'Plus';

  @override
  String get aiCopyChat => 'Copier la discussion en Markdown';

  @override
  String get aiChatCopied => 'Discussion copiée';

  @override
  String get aiWhatIsSent => 'Ce qui est envoyé';

  @override
  String get aiSentTitle => 'Ce que reçoit le modèle';

  @override
  String get aiSentBody =>
      'À chaque message, le fournisseur choisi reçoit les instructions ci-dessous, la conversation jusqu\'ici et les résultats des outils utilisés. Rien d\'autre ne quitte votre ordinateur.';

  @override
  String get aiSentNothing =>
      'Envoyez d\'abord un message pour voir ce qui est envoyé.';

  @override
  String aiSentTools(int count) {
    return 'Outils proposés ($count)';
  }

  @override
  String get aiSentSystem => 'Instructions';

  @override
  String aiTokensUsed(String amount) {
    return '$amount jetons utilisés dans cette discussion';
  }

  @override
  String get aiAutoDeleteTitle => 'Supprimer les anciennes discussions';

  @override
  String get aiAutoDeleteDesc =>
      'Les discussions enregistrées plus anciennes sont supprimées automatiquement. Les épinglées restent.';

  @override
  String get aiAutoDeleteNever => 'Jamais';

  @override
  String aiAutoDeleteDays(int count) {
    return 'Après $count jours';
  }

  @override
  String get aiWizardStart => 'Configurer avec un guide';

  @override
  String aiWizardStep(int step, int total) {
    return 'Étape $step sur $total';
  }

  @override
  String get aiWizardPickTitle => 'Quel modèle voulez-vous utiliser ?';

  @override
  String get aiWizardPickBody =>
      'L\'assistant a besoin d\'un modèle pour réfléchir. Choisissez-en un ; vous pourrez le changer à tout moment.';

  @override
  String get aiWizardLocalName => 'Sur cet ordinateur';

  @override
  String get aiWizardLocalDesc =>
      'Fonctionne sur votre ordinateur avec Ollama. Privé, sans compte ni clé.';

  @override
  String get aiWizardCloudDesc =>
      'Depuis le cloud de l\'entreprise. Nécessite un compte et une clé ; l\'usage peut être payant.';

  @override
  String get aiWizardOther => 'Autre…';

  @override
  String aiWizardKeyTitle(String name) {
    return 'Ajoutez votre clé $name';
  }

  @override
  String aiWizardKeyBody(String name) {
    return 'Une clé est comme un mot de passe qui permet à Scolect de parler à $name pour vous. Créez-en une sur leur site, puis collez-la ici.';
  }

  @override
  String aiWizardGetKey(String name) {
    return 'Ouvrir la page des clés de $name';
  }

  @override
  String get aiWizardKeyHint => 'Collez votre clé ici';

  @override
  String get aiWizardKeyStays =>
      'Votre clé est stockée de façon sécurisée sur cet ordinateur et n\'est envoyée qu\'à cette entreprise.';

  @override
  String get aiWizardLocalBody =>
      'Installez et lancez d\'abord Ollama, puis appuyez sur Suivant. Scolect le cherchera sur cet ordinateur.';

  @override
  String get aiWizardNext => 'Suivant';

  @override
  String get aiWizardBack => 'Retour';

  @override
  String get aiWizardModelsTitle => 'Choisissez vos modèles';

  @override
  String get aiWizardModelsBody =>
      'Cochez-en un ou plusieurs. Vous pourrez passer de l\'un à l\'autre dans la discussion.';

  @override
  String aiWizardPrivacy(String name) {
    return 'Quand vous posez une question, les données nécessaires (noms d\'apps, durées) sont envoyées à $name. Vous pouvez limiter ce qu\'il peut lire dans les réglages de l\'assistant.';
  }

  @override
  String get aiWizardFinish => 'Commencer à discuter';

  @override
  String get aiWizardNoModels =>
      'Connecté, mais aucun modèle n\'a été listé. Fermez et ajoutez-en un à la main dans les réglages.';

  @override
  String get aiWizardKeyMissing => 'Collez d\'abord votre clé.';

  @override
  String get aiHistoryPin => 'Épingler';

  @override
  String get aiHistoryUnpin => 'Désépingler';

  @override
  String get aiDisclaimerTitle => 'Utilisez votre propre modèle d\'IA';

  @override
  String get aiDisclaimerBody =>
      'Scolect est un logiciel libre et ne fournit ni modèles ni inférence d\'IA. Pour utiliser l\'assistant, connectez votre propre fournisseur et clé API. Tout ce que vous utilisez est envoyé au fournisseur que vous choisissez, y compris vos messages, votre profil, votre mémoire et les résultats des outils. Nous ne collectons pas vos données et elles restent sur votre appareil, mais votre fournisseur reçoit ce dont il a besoin pour répondre.';

  @override
  String get aiDisclaimerDismiss => 'J\'ai compris';

  @override
  String get aiAgentTitle => 'Personnalité de l\'assistant';

  @override
  String get aiAgentDesc =>
      'Donnez un nom à l\'assistant et choisissez sa façon de parler et de se comporter.';

  @override
  String get aiAgentNameHint => 'Comment doit-il s\'appeler ?';

  @override
  String get aiPersonaLabel => 'Personnalité';

  @override
  String get aiPersonaBalanced => 'Équilibrée';

  @override
  String get aiPersonaFriendly => 'Amicale';

  @override
  String get aiPersonaConcise => 'Concise';

  @override
  String get aiPersonaCoach => 'Coach';

  @override
  String get aiPersonaDirect => 'Directe';

  @override
  String get aiPersonaCustomHint =>
      'Décrivez comment il doit parler et se comporter. Par exemple : patient, utilise des mots simples, pose une question à la fois.';

  @override
  String get aiDisplayTitle => 'Affichage du chat';

  @override
  String get aiShowToolsTitle => 'Afficher les appels d\'outils';

  @override
  String get aiShowToolsDesc =>
      'Montre les étapes exécutées par l\'assistant, y compris les outils utilisés.';

  @override
  String get aiShowThinkingTitle => 'Afficher la progression';

  @override
  String get aiShowThinkingDesc =>
      'Montre l\'état de réflexion, de nouvelle tentative et d\'exécution des outils pendant la réponse.';

  @override
  String get aiShowTokensTitle => 'Afficher le nombre de jetons';

  @override
  String get aiShowTokensDesc =>
      'Montre combien de jetons cette conversation a utilisés.';

  @override
  String get aiShowStartersTitle =>
      'Afficher des suggestions dans un nouveau chat';

  @override
  String get aiShowStartersDesc =>
      'Montre des questions d\'exemple quand un chat est vide.';

  @override
  String get aiShowFollowUpsTitle => 'Afficher les questions de suivi';

  @override
  String get aiShowFollowUpsDesc =>
      'Montre des questions suggérées sous une réponse.';

  @override
  String get aiContextTitle => 'Limite de contexte';

  @override
  String get aiContextDesc =>
      'Quelle quantité de conversation le modèle peut contenir à la fois. Auto utilise la limite connue du modèle.';

  @override
  String get aiContextAuto => 'Auto';

  @override
  String get countBackgroundAudioTitle =>
      'Compter les sites qui jouent du son dans d\'autres onglets';

  @override
  String get countBackgroundAudioDescription =>
      'Compte aussi le temps d\'un site qui lit de l\'audio ou de la vidéo dans un onglet que vous ne regardez pas, comme de la musique ou une vidéo écoutée en travaillant. Désactivé par défaut.';

  @override
  String get guardianSectionTitle => 'Contrôle parental';

  @override
  String get guardianStatusOff => 'Désactivé';

  @override
  String get guardianStatusLocked => 'Activé, verrouillé';

  @override
  String get guardianStatusUnlocked => 'Activé, déverrouillé';

  @override
  String get guardianIntro =>
      'Protégez les limites, le blocage et le suivi par un code PIN tuteur. Sans ce code, personne ne peut augmenter ou supprimer une limite, masquer l’utilisation, restaurer une sauvegarde ni laisser un assistant modifier les réglages.';

  @override
  String get guardianAdminNote =>
      'Cela ne tient que sur un compte standard (non administrateur). Une personne disposant des droits d’administrateur peut toujours quitter ou supprimer Scolect ; les tentatives sont consignées dans le journal ci-dessous.';

  @override
  String get guardianEnableTitle => 'Activer le contrôle parental';

  @override
  String get guardianEnableDescription =>
      'Choisissez un code PIN et conservez le code de récupération là où l’enfant ne peut pas le voir.';

  @override
  String get guardianEnableAction => 'Configurer';

  @override
  String get guardianDisableTitle => 'Désactiver le contrôle parental';

  @override
  String get guardianDisableDescription =>
      'Supprime le code PIN et déverrouille tous les réglages.';

  @override
  String get guardianDisableAction => 'Désactiver';

  @override
  String get guardianUnlockTitle => 'Déverrouiller les réglages';

  @override
  String get guardianUnlockDescription =>
      'Nécessaire pour modifier les limites, le blocage, le suivi et les assistants.';

  @override
  String get guardianUnlockAction => 'Déverrouiller';

  @override
  String get guardianLockNow => 'Verrouiller maintenant';

  @override
  String get guardianLockedTitle => 'Code PIN tuteur requis';

  @override
  String get guardianLockedDescription =>
      'Le contrôle parental est activé. Saisissez le code PIN tuteur pour continuer.';

  @override
  String get guardianPinPlaceholder => 'Code PIN tuteur';

  @override
  String get guardianPinWrong => 'Code PIN incorrect.';

  @override
  String guardianPinLockedOut(int minutes) {
    return 'Trop de tentatives. Réessayez dans $minutes min.';
  }

  @override
  String get guardianForgotPin => 'Code PIN oublié ?';

  @override
  String get guardianNewPinPlaceholder =>
      'Nouveau code PIN (4 caractères minimum)';

  @override
  String get guardianConfirmPinPlaceholder => 'Répétez le code PIN';

  @override
  String get guardianPinTooShort => 'Utilisez au moins 4 caractères.';

  @override
  String get guardianPinMismatch => 'Les deux codes PIN ne correspondent pas.';

  @override
  String get guardianChangePinTitle => 'Modifier le code PIN';

  @override
  String get guardianChangePinDescription => 'Nécessite le code PIN actuel.';

  @override
  String get guardianCurrentPinPlaceholder => 'Code PIN actuel';

  @override
  String get guardianRecoveryTitle => 'Conservez votre code de récupération';

  @override
  String get guardianRecoveryDescription =>
      'Ce code réinitialise le PIN en cas d’oubli. Il n’est affiché qu’une seule fois. Si le PIN et le code sont perdus, la seule solution est de réinitialiser les données de Scolect.';

  @override
  String get guardianRecoverySaved => 'J’ai enregistré le code';

  @override
  String get guardianRecoveryEnterCode => 'Code de récupération';

  @override
  String get guardianRecoveryAction => 'Réinitialiser le PIN';

  @override
  String get guardianRecoveryWrong => 'Ce code n’est pas correct.';

  @override
  String get guardianDoneAction => 'Terminé';

  @override
  String get guardianBlockingNote =>
      'Le blocage a été réglé sur strict afin que les limites soient appliquées, et pas seulement signalées.';

  @override
  String get guardianDowntimeTitle => 'Temps d’arrêt';

  @override
  String get guardianDowntimeDescription =>
      'Bloque toutes les applications sauf celles autorisées pendant les plages ci-dessous, par exemple la nuit ou pendant les heures de cours.';

  @override
  String get guardianDowntimeAddWindow => 'Ajouter une plage';

  @override
  String get guardianDowntimeEditWindow => 'Modifier la plage';

  @override
  String get guardianDowntimeName => 'Nom';

  @override
  String get guardianDowntimeDays => 'Jours';

  @override
  String get guardianDowntimeFrom => 'De';

  @override
  String get guardianDowntimeTo => 'À';

  @override
  String get guardianDowntimeNoWindows =>
      'Aucune plage de temps d’arrêt pour l’instant.';

  @override
  String get guardianDowntimeNameDefault => 'Temps d’arrêt';

  @override
  String get guardianAllowedAppsTitle => 'Applications toujours autorisées';

  @override
  String get guardianAllowedAppsDescription =>
      'Noms ou identifiants des applications utilisables pendant le temps d’arrêt, séparés par des virgules. Finder, Explorer et Scolect sont toujours autorisés.';

  @override
  String get guardianSave => 'Enregistrer';

  @override
  String get guardianDelete => 'Supprimer';

  @override
  String get guardianDayMon => 'Lun';

  @override
  String get guardianDayTue => 'Mar';

  @override
  String get guardianDayWed => 'Mer';

  @override
  String get guardianDayThu => 'Jeu';

  @override
  String get guardianDayFri => 'Ven';

  @override
  String get guardianDaySat => 'Sam';

  @override
  String get guardianDaySun => 'Dim';

  @override
  String get guardianRequestsTitle => 'Demandes de temps supplémentaire';

  @override
  String get guardianRequestsEmpty => 'Aucune demande en attente.';

  @override
  String guardianRequestWants(String app) {
    return '$app demande plus de temps.';
  }

  @override
  String get guardianGrant15 => '15 min';

  @override
  String get guardianGrant60 => '1 heure';

  @override
  String get guardianGrantToday => 'Reste de la journée';

  @override
  String get guardianDeny => 'Refuser';

  @override
  String get guardianRequestSent =>
      'Une demande de temps supplémentaire a été envoyée au tuteur.';

  @override
  String get guardianLogTitle => 'Journal d’activité';

  @override
  String get guardianLogDescription =>
      'Tentatives de modification des réglages verrouillés et autres événements, les plus récents en premier.';

  @override
  String get guardianLogEmpty => 'Rien pour l’instant.';

  @override
  String get guardianLogClear => 'Effacer le journal';

  @override
  String get guardianLogWrongPin => 'Code PIN incorrect saisi';

  @override
  String guardianLogBlocked(String what) {
    return 'Modification bloquée : $what';
  }

  @override
  String guardianLogClockBack(String amount) {
    return 'L’horloge a été reculée de $amount';
  }

  @override
  String get guardianLogPolicyEdited =>
      'Des réglages verrouillés ont été modifiés en dehors de l’application puis restaurés';

  @override
  String guardianLogGap(String amount) {
    return 'Scolect n’était pas en cours d’exécution pendant $amount';
  }

  @override
  String get guardianLogPinChanged => 'Code PIN modifié';

  @override
  String get guardianLogEnabled => 'Contrôle parental activé';

  @override
  String get guardianLogDisabled => 'Contrôle parental désactivé';

  @override
  String get guardianLogRecovered =>
      'PIN réinitialisé avec le code de récupération';

  @override
  String guardianLogOverride(String what) {
    return 'Temps supplémentaire accordé : $what';
  }

  @override
  String get guardianClockTitle => 'Correction de l’horloge';

  @override
  String get guardianClockDescription =>
      'Scolect a détecté que l’horloge système a été reculée et continue de compter à partir de là où il en était. Réinitialisez après avoir corrigé une horloge réellement fausse.';

  @override
  String get guardianClockReset => 'Réinitialiser';

  @override
  String get guardianSessionTitle => 'Rester déverrouillé pendant';

  @override
  String get guardianSessionDescription =>
      'Durée pendant laquelle les réglages restent déverrouillés après la saisie du code PIN.';

  @override
  String get guardianExitTitle => 'Quitter Scolect ?';

  @override
  String get guardianExitDescription =>
      'Le contrôle parental est activé. Quitter arrête les limites et le blocage ; saisissez le code PIN tuteur pour continuer.';

  @override
  String get guardianAssistantLocked =>
      'Le contrôle parental est activé : les assistants peuvent lire votre utilisation mais ne peuvent rien modifier.';

  @override
  String get guardianLogQuit =>
      'Scolect a été quitté depuis le menu de la zone de notification';

  @override
  String guardianUnlockedRetry(int minutes) {
    return 'Déverrouillé pendant $minutes min. Refaites votre modification.';
  }

  @override
  String get guardianAskMoreTimeTitle => 'Demander plus de temps';

  @override
  String get guardianAskMoreTimeDescription =>
      'Envoie une demande pour l’application qui vient d’être bloquée. Un tuteur peut accorder du temps supplémentaire avec le code PIN.';

  @override
  String get guardianAskMoreTimeAction => 'Demander';

  @override
  String get guardianAskMoreTimeNone => 'Rien n’a été bloqué récemment.';

  @override
  String guardianLogClockRestored(String amount) {
    return 'L’horloge a été remise à l’heure ($amount)';
  }

  @override
  String guardianLogBlockedSync(String what) {
    return 'Une extension de navigateur a tenté d’assouplir une limite : $what';
  }

  @override
  String get trayClickTitle => 'Clic';

  @override
  String get trayClickDescription => 'Action du clic gauche sur l’icône.';

  @override
  String get trayClickQuickView => 'Afficher l’aperçu rapide';

  @override
  String get trayClickOpenApp => 'Ouvrir Scolect';

  @override
  String get traySectionTitle => 'Icône de notification';

  @override
  String get trayPopupTitle => 'Fenêtre d’aperçu rapide';

  @override
  String get trayPopupDescription =>
      'Un court résumé de la journée, ouvert depuis l’icône.';

  @override
  String get trayDoubleClickTitle => 'Double clic';

  @override
  String get trayDoubleClickDescription =>
      'Action de deux clics gauches rapides.';

  @override
  String get trayActionMenu => 'Afficher le menu';

  @override
  String get trayActionNone => 'Ne rien faire';

  @override
  String get trayOptions => 'Options';

  @override
  String get trayRightClickTitle => 'Clic droit';

  @override
  String get trayRightClickDescription =>
      'Le menu ou l’aperçu rapide reste sur un clic, pour toujours pouvoir quitter.';

  @override
  String get mcpToolGetTraySettings => 'Réglages de l’icône de notification';

  @override
  String get mcpToolSetTraySettings => 'Modifier les réglages de l’icône';

  @override
  String mcpChangeTraySettings(String details) {
    return 'Modifier les réglages de l’icône de notification : $details';
  }

  @override
  String trayUpdateTo(String version) {
    return 'Mettre à jour vers $version';
  }

  @override
  String get mcpUxTitle => 'Interrogez votre app d’IA sur votre temps d’écran';

  @override
  String get mcpUxIntro =>
      'Connectez une app comme Claude, Codex ou Cursor, puis demandez-lui par exemple « Combien de temps ai-je passé sur YouTube cette semaine ? »';

  @override
  String get mcpUxEnableDescription =>
      'Seules les apps que vous configurez sur cet ordinateur peuvent se connecter. Scolect n’envoie rien sur internet, mais une app connectée peut partager ce qu’elle lit avec son éditeur d’IA.';

  @override
  String get mcpUxOn =>
      'Activé. Gardez Scolect ouvert pendant que vous utilisez votre app d’IA.';

  @override
  String get mcpUxOff => 'Désactivé. Aucune app ne peut rien lire.';

  @override
  String get mcpUxStartFailed =>
      'Scolect n’a pas pu démarrer la connexion. Un autre programme gêne peut-être.';

  @override
  String get mcpUxFix => 'Réparer';

  @override
  String get mcpUxConnectTitle => '1. Connectez votre app d’IA';

  @override
  String get mcpUxConnectHint =>
      'Choisissez votre app. Scolect vous guide pas à pas.';

  @override
  String get mcpUxOtherApp => 'Autre app';

  @override
  String get mcpUxAppNameHint => 'Nom de l’app, par exemple Cursor';

  @override
  String get mcpUxNotUsedYet => 'Pas encore connectée';

  @override
  String get mcpUxSetup => 'Étapes de configuration';

  @override
  String get mcpUxRemove => 'Retirer';

  @override
  String get mcpUxSeeTitle => '2. Choisissez ce qu’elle peut voir';

  @override
  String get mcpUxAppsHint =>
      'Les apps que vous utilisez et pendant combien de temps.';

  @override
  String get mcpUxWebsitesHint =>
      'Les sites que vous visitez et pendant combien de temps.';

  @override
  String get mcpUxFocusHint => 'Vos sessions de concentration.';

  @override
  String get mcpUxLimitsHint =>
      'Les limites quotidiennes que vous avez fixées.';

  @override
  String get mcpUxMorePrivate =>
      'Détails plus personnels. Désactivés tant que vous ne les activez pas.';

  @override
  String get mcpUxChangeTitle => '3. Peut-elle modifier des choses ?';

  @override
  String get mcpUxViewOnly => 'Non, elle peut seulement consulter';

  @override
  String get mcpUxViewOnlyHint =>
      'Elle répond aux questions mais ne modifie rien.';

  @override
  String get mcpUxAskFirst => 'Oui, mais demandez-moi d’abord';

  @override
  String get mcpUxAskFirstHint =>
      'Elle peut fixer des limites, ranger les catégories ou lancer le minuteur. Vous approuvez dans Scolect et pouvez annuler la plupart des changements.';

  @override
  String get mcpUxAdvanced => 'Paramètres avancés';

  @override
  String get mcpUxAdvancedHint => 'Inutiles pour un usage normal.';

  @override
  String get mcpUxManual => 'Configuration manuelle';

  @override
  String mcpUxDialogTitle(String app) {
    return 'Connecter $app';
  }

  @override
  String get mcpUxDesktop1 => 'Enregistrez l’extension Scolect.';

  @override
  String get mcpUxSaveAddon => 'Enregistrer l’extension';

  @override
  String get mcpUxDesktop2 =>
      'Ouvrez le fichier enregistré. Claude Desktop proposera de l’installer.';

  @override
  String get mcpUxDesktop3 =>
      'Quand un jeton Scolect est demandé, collez votre code d’accès.';

  @override
  String mcpUxDesktopPort(String port) {
    return 'Pour le port, saisissez $port.';
  }

  @override
  String get mcpUxCopyCode => 'Copier le code d’accès';

  @override
  String get mcpUxTerm1 => 'Copiez la commande de configuration.';

  @override
  String get mcpUxCopyCommand => 'Copier la commande';

  @override
  String get mcpUxTerm2 =>
      'Ouvrez un terminal, collez-la et appuyez sur Entrée.';

  @override
  String get mcpUxCopyStep => 'Copiez les réglages.';

  @override
  String get mcpUxCopySettings => 'Copier les réglages';

  @override
  String get mcpUxCodex2 =>
      'Ajoutez la première partie au fichier .codex/config.toml de votre dossier personnel. Exécutez la dernière ligne dans un terminal.';

  @override
  String get mcpUxOther2 =>
      'Dans votre app, ouvrez les réglages des serveurs MCP, ajoutez-en un et collez.';

  @override
  String mcpUxRestart(String app) {
    return 'Fermez $app puis rouvrez-la.';
  }

  @override
  String get mcpUxTry =>
      'Puis demandez : « Quel a été mon temps d’écran aujourd’hui ? »';

  @override
  String get mcpUxPrivate =>
      'Le code d’accès est comme un mot de passe. Ne le partagez pas.';

  @override
  String get mcpUxShowDetails => 'Voir ce qui est copié';

  @override
  String get mcpUxWaiting => 'En attente de la connexion de votre app…';

  @override
  String get mcpUxSuccess => 'Connecté ! Scolect a bien reçu votre app.';

  @override
  String get mcpUxNewCode => 'Créer un nouveau code';

  @override
  String get exportIncludePrivateTitle =>
      'Inclure les applis et sites web privés';

  @override
  String get exportIncludePrivateOffDescription =>
      'Les éléments privés sont exclus de la liste et des totaux.';

  @override
  String get exportIncludePrivateWarning =>
      'Le fichier n\'est pas protégé par mot de passe. Toute personne qui l\'ouvre peut voir vos éléments privés.';

  @override
  String get exportIncludePrivateSetupHint =>
      'Définissez un mot de passe du mode privé dans les Paramètres pour inclure les éléments privés.';

  @override
  String get exportPrivateOnlyNote =>
      'Vous consultez les éléments privés : ce fichier ne contiendra qu\'eux.';
}
