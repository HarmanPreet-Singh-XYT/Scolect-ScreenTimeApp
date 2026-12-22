// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appWindowTitle =>
      'Scolect - Rastrear Tempo de Tela e Uso de Aplicativos';

  @override
  String get appName => 'Scolect';

  @override
  String get appTitle => 'Tempo de Tela Produtivo';

  @override
  String get sidebarTitle => 'Tempo de Tela';

  @override
  String get sidebarSubtitle => 'Código Aberto';

  @override
  String get startupDataStoreWarningTitle =>
      'Não foi possível carregar seus dados de uso';

  @override
  String startupDataStoreWarningBody(String path) {
    return 'O Scolect não conseguiu abrir seu armazenamento de dados, portanto o tempo de tela não está sendo gravado. Os detalhes foram salvos em $path.';
  }

  @override
  String get trayShowWindow => 'Mostrar Janela';

  @override
  String get trayStartFocusMode => 'Iniciar Modo Foco';

  @override
  String get trayStopFocusMode => 'Parar Modo Foco';

  @override
  String get trayReports => 'Relatórios';

  @override
  String get trayAlertsLimits => 'Alertas e Limites';

  @override
  String get trayApplications => 'Aplicativos';

  @override
  String get trayDisableNotifications => 'Desativar Notificações';

  @override
  String get trayEnableNotifications => 'Ativar Notificações';

  @override
  String get trayVersionPrefix => 'Versão: ';

  @override
  String trayVersion(String version) {
    return 'Versão: $version';
  }

  @override
  String get trayExit => 'Sair';

  @override
  String get navOverview => 'Visão Geral';

  @override
  String get navApplications => 'Aplicativos';

  @override
  String get navAlertsLimits => 'Alertas e Limites';

  @override
  String get navReports => 'Relatórios';

  @override
  String get navFocusMode => 'Modo Foco';

  @override
  String get navBrowser => 'Navegador';

  @override
  String get navSettings => 'Configurações';

  @override
  String get navHelp => 'Ajuda';

  @override
  String get navPrivate => 'Privado';

  @override
  String get helpTitle => 'Ajuda';

  @override
  String get faqCategoryGeneral => 'Perguntas Gerais';

  @override
  String get faqCategoryApplications => 'Gerenciamento de Aplicativos';

  @override
  String get faqCategoryReports => 'Análises e Relatórios de Uso';

  @override
  String get faqCategoryAlerts => 'Alertas e Limites';

  @override
  String get faqCategoryFocusMode => 'Modo Foco e Timer Pomodoro';

  @override
  String get faqCategorySettings => 'Configurações e Personalização';

  @override
  String get faqCategoryBrowser => 'Extensão do Navegador';

  @override
  String get faqCategoryTroubleshooting => 'Solução de Problemas';

  @override
  String get faqGeneralQ1 => 'Como este aplicativo rastreia o tempo de tela?';

  @override
  String get faqGeneralA1 =>
      'O aplicativo monitora o uso do seu dispositivo em tempo real, rastreando o tempo gasto em diferentes aplicativos. Ele fornece insights abrangentes sobre seus hábitos digitais, incluindo tempo total de tela, tempo produtivo e uso específico de aplicativos.';

  @override
  String get faqGeneralQ2 => 'O que torna um aplicativo \'Produtivo\'?';

  @override
  String get faqGeneralA2 =>
      'Você pode marcar manualmente aplicativos como produtivos na seção \'Aplicativos\'. Aplicativos produtivos contribuem para sua Pontuação de Produtividade, que calcula a porcentagem do tempo de tela gasto em aplicativos relacionados ao trabalho ou benéficos.';

  @override
  String get faqGeneralQ3 => 'Quão preciso é o rastreamento do tempo de tela?';

  @override
  String get faqGeneralA3 =>
      'O aplicativo usa rastreamento em nível de sistema para fornecer medição precisa do uso do seu dispositivo. Ele captura o tempo em primeiro plano para cada aplicativo com impacto mínimo na bateria.';

  @override
  String get faqGeneralQ4 =>
      'Posso personalizar a categorização dos meus aplicativos?';

  @override
  String get faqGeneralA4 =>
      'Com certeza! Você pode criar categorias personalizadas, atribuir aplicativos a categorias específicas e modificar facilmente essas atribuições na seção \'Aplicativos\'. Isso ajuda a criar análises de uso mais significativas.';

  @override
  String get faqGeneralQ5 => 'Quais insights posso obter deste aplicativo?';

  @override
  String get faqGeneralA5 =>
      'O aplicativo oferece insights abrangentes incluindo Pontuação de Produtividade, padrões de uso por hora do dia, uso detalhado de aplicativos, rastreamento de sessões de foco e análises visuais como gráficos e diagramas de pizza para ajudá-lo a entender e melhorar seus hábitos digitais.';

  @override
  String get faqGeneralQ6 =>
      'Quais idiomas são suportados e como altero o idioma?';

  @override
  String get faqGeneralA6 =>
      'O idioma pode ser alterado em Configurações, na seção Geral — todos os idiomas disponíveis estão listados lá. As traduções são geradas por IA a partir do inglês, então algumas podem ser imperfeitas. Se você encontrar um erro, pode relatá-lo pelo botão Relatar Bug em Configurações ou abrir uma issue no GitHub. Contribuições de tradução são bem-vindas!';

  @override
  String get faqAppsQ1 =>
      'Como oculto aplicativos específicos do rastreamento?';

  @override
  String get faqAppsA1 =>
      'Na seção \'Aplicativos\', você pode alternar a visibilidade dos aplicativos.';

  @override
  String get faqAppsQ2 => 'Posso pesquisar e filtrar meus aplicativos?';

  @override
  String get faqAppsA2 =>
      'Sim, a seção Aplicativos inclui funcionalidade de pesquisa e opções de filtragem. Você pode filtrar aplicativos por categoria, status de produtividade, status de rastreamento e visibilidade.';

  @override
  String get faqAppsQ3 =>
      'Quais opções de edição estão disponíveis para aplicativos?';

  @override
  String get faqAppsA3 =>
      'Para cada aplicativo, você pode editar: atribuição de categoria, status de produtividade, rastreamento de uso, visibilidade em relatórios e definir limites de tempo diários individuais.';

  @override
  String get faqAppsQ4 => 'Como as categorias de aplicativos são determinadas?';

  @override
  String get faqAppsA4 =>
      'As categorias iniciais são sugeridas pelo sistema, mas você tem controle total para criar, modificar e atribuir categorias personalizadas com base em seu fluxo de trabalho e preferências.';

  @override
  String get faqAppsQ5 =>
      'Por que um aplicativo mostra um tempo muito curto ou zero?';

  @override
  String get faqAppsA5 =>
      'O rastreamento começa no momento em que o aplicativo é detectado pela primeira vez em primeiro plano. Se você acabou de instalar o Scolect, o uso histórico não está disponível — apenas o tempo daqui em diante é registrado. Tempos muito curtos geralmente significam que você alternou brevemente para esse aplicativo e saiu logo em seguida.';

  @override
  String get faqReportsQ1 => 'Quais tipos de relatórios estão disponíveis?';

  @override
  String get faqReportsA1 =>
      'Os relatórios incluem: Tempo total de tela, Tempo produtivo, Aplicativos mais usados, Sessões de foco, Gráfico de tempo de tela diário, Gráfico de pizza de categorias, Uso detalhado de aplicativos, Tendências de uso semanal e Análise de padrões de uso por hora do dia.';

  @override
  String get faqReportsQ2 =>
      'Quão detalhados são os relatórios de uso de aplicativos?';

  @override
  String get faqReportsA2 =>
      'Relatórios detalhados de uso de aplicativos mostram: Nome do aplicativo, Categoria, Tempo total gasto, Status de produtividade e oferecem uma seção \'Ações\' com insights mais profundos como resumo de uso, limites diários, tendências de uso e métricas de produtividade.';

  @override
  String get faqReportsQ3 =>
      'Posso analisar minhas tendências de uso ao longo do tempo?';

  @override
  String get faqReportsA3 =>
      'Sim! O aplicativo fornece comparações semana a semana, mostrando gráficos de uso das últimas semanas, uso médio diário, sessões mais longas e totais semanais para ajudá-lo a acompanhar seus hábitos digitais.';

  @override
  String get faqReportsQ4 => 'O que é a análise de \'Padrão de Uso\'?';

  @override
  String get faqReportsA4 =>
      'O Padrão de Uso divide seu tempo de tela em segmentos de manhã, tarde, noite e madrugada. Isso ajuda você a entender quando está mais ativo no seu dispositivo e identificar áreas potenciais de melhoria.';

  @override
  String get faqAlertsQ1 => 'Quão granulares são os limites de tempo de tela?';

  @override
  String get faqAlertsA1 =>
      'Você pode definir limites gerais de tempo de tela diário e limites individuais para aplicativos. Os limites podem ser configurados em horas e minutos, com opções para redefinir ou ajustar conforme necessário.';

  @override
  String get faqAlertsQ2 => 'Quais opções de notificação estão disponíveis?';

  @override
  String get faqAlertsA2 =>
      'O aplicativo oferece múltiplos tipos de notificação: Alertas do sistema quando você excede o tempo de tela, Alertas frequentes em intervalos personalizáveis (1, 5, 15, 30 ou 60 minutos) e alternadores para modo foco, tempo de tela e notificações específicas de aplicativos.';

  @override
  String get faqAlertsQ3 => 'Posso personalizar alertas de limites?';

  @override
  String get faqAlertsA3 =>
      'Sim, você pode personalizar a frequência de alertas, ativar/desativar tipos específicos de alertas e definir limites diferentes para tempo de tela geral e aplicativos individuais.';

  @override
  String get faqAlertsQ4 =>
      'Posso definir limites diferentes para aplicativos diferentes?';

  @override
  String get faqAlertsA4 =>
      'Sim. Na seção Aplicativos, abra o painel de edição de qualquer aplicativo e defina um limite diário próprio. Você também pode definir limites diretamente na seção Alertas e Limites. Cada aplicativo tem seu próprio limite independente e seu próprio ciclo de reinicialização.';

  @override
  String get faqFocusQ1 => 'Quais tipos de Modos de Foco estão disponíveis?';

  @override
  String get faqFocusA1 =>
      'Os modos disponíveis incluem Trabalho Profundo (sessões focadas mais longas), Tarefas Rápidas (curtos períodos de trabalho) e Modo Leitura. Cada modo ajuda você a estruturar efetivamente seu tempo de trabalho e pausas.';

  @override
  String get faqFocusQ2 => 'Quão flexível é o Timer Pomodoro?';

  @override
  String get faqFocusA2 =>
      'O timer é altamente personalizável. Você pode ajustar a duração do trabalho, tempo de pausa curta e duração da pausa longa. Opções adicionais incluem início automático para próximas sessões e configurações de notificação.';

  @override
  String get faqFocusQ3 => 'O que o histórico do Modo Foco mostra?';

  @override
  String get faqFocusA3 =>
      'O histórico do Modo Foco rastreia sessões de foco diárias, mostrando o número de sessões por dia, gráfico de tendências, duração média da sessão, tempo total de foco e um gráfico de pizza de distribuição de tempo dividindo sessões de trabalho, pausas curtas e pausas longas.';

  @override
  String get faqFocusQ4 =>
      'Posso acompanhar o progresso da minha sessão de foco?';

  @override
  String get faqFocusA4 =>
      'O aplicativo possui uma interface de timer circular com botões de play/pausa, recarregar e configurações. Você pode facilmente acompanhar e gerenciar suas sessões de foco com controles intuitivos.';

  @override
  String get faqSettingsQ1 =>
      'Quais opções de personalização estão disponíveis?';

  @override
  String get faqSettingsA1 =>
      'A personalização inclui seleção de tema (Sistema, Claro, Escuro), configurações de idioma, comportamento de inicialização, controles abrangentes de notificação e opções de gerenciamento de dados como limpar dados ou redefinir configurações.';

  @override
  String get faqSettingsQ2 => 'Como forneço feedback ou relato problemas?';

  @override
  String get faqSettingsA2 =>
      'No final da seção Configurações, você encontrará botões para Relatar um Bug, Enviar Feedback ou Contatar Suporte. Estes irão redirecioná-lo para os canais de suporte apropriados.';

  @override
  String get faqSettingsQ3 => 'O que acontece quando limpo meus dados?';

  @override
  String get faqSettingsA3 =>
      'Limpar dados redefinirá todas as suas estatísticas de uso, histórico de sessões de foco e configurações personalizadas. Isso é útil para começar do zero ou solucionar problemas.';

  @override
  String get faqSettingsQ4 => 'Como relato um bug ou envio feedback?';

  @override
  String get faqSettingsA4 =>
      'Role até o final da seção Configurações — você encontrará botões para Relatar Bug, Enviar Feedback e Contatar o Suporte. Eles abrem os links correspondentes no seu navegador. Você também pode abrir uma issue diretamente no repositório do Scolect no GitHub.';

  @override
  String get faqBrowserQ1 => 'O que a extensão do navegador rastreia?';

  @override
  String get faqBrowserA1 =>
      'A extensão rastreia o domínio de cada site que você visita e quanto tempo passa nele, incluindo a contagem de visitas por domínio por dia. Todos os dados são armazenados localmente no armazenamento do seu navegador — nada sai do seu dispositivo.';

  @override
  String get faqBrowserQ2 =>
      'Quais são os modos da extensão (Independente, Somente Rastreamento, Híbrido)?';

  @override
  String get faqBrowserA2 =>
      'O modo Independente executa a extensão de forma autônoma, com seu próprio painel e sem conexão com o aplicativo de desktop. O modo Somente Rastreamento envia os dados de uso do navegador ao aplicativo de desktop do Scolect para combiná-los com o rastreamento de aplicativos nativos, mas o painel da extensão não é usado. O modo Híbrido faz as duas coisas — a extensão tem seu próprio painel e também sincroniza os dados com o aplicativo de desktop.';

  @override
  String get faqBrowserQ3 =>
      'Como a extensão se conecta ao aplicativo de desktop?';

  @override
  String get faqBrowserA3 =>
      'O aplicativo de desktop executa um servidor HTTP local na porta 46000 (configurável em Configurações). Quando a extensão está no modo Somente Rastreamento ou Híbrido, ela envia periodicamente seus dados de navegação para esse endereço. Ambos os aplicativos precisam estar em execução na mesma máquina. Se o aplicativo de desktop não estiver aberto, a extensão continua rastreando localmente e sincroniza na próxima vez que uma conexão for estabelecida.';

  @override
  String get faqBrowserQ4 => 'Por que um site está sendo bloqueado?';

  @override
  String get faqBrowserA4 =>
      'Um site é bloqueado quando atinge seu limite diário de tempo e o bloqueio está ativado para esse limite. Você verá uma página de bloqueio com uma contagem regressiva até a meia-noite, quando o limite é reiniciado. Para desbloquear imediatamente, vá em Alertas e Limites no aplicativo de desktop e aumente ou remova o limite desse site, ou desative o bloqueio.';

  @override
  String get faqBrowserQ5 => 'A extensão rastreia no modo anônimo / privado?';

  @override
  String get faqBrowserA5 =>
      'Não. Por padrão, as extensões do Chrome não têm acesso às abas anônimas. Se você conceder explicitamente à extensão acesso ao modo anônimo nas configurações de extensões do Chrome, ela também rastreará essas abas — mas isso fica desativado por padrão para respeitar sua privacidade.';

  @override
  String get faqBrowserQ6 => 'Onde posso ver os dados de uso dos meus sites?';

  @override
  String get faqBrowserA6 =>
      'Abra o painel da extensão clicando no ícone do Scolect na barra de ferramentas do navegador e selecionando Abrir Painel, ou navegando até a página inicial da extensão. A aba Sites mostra todos os domínios rastreados com o tempo gasto, a contagem de visitas e um gráfico de histórico de 7 dias para cada site. Você também pode exportar esses dados para o Excel.';

  @override
  String get faqTroubleQ1 => 'Dados não aparecem, erro de hive não abrindo';

  @override
  String get faqTroubleA1 =>
      'O problema é conhecido, a correção temporária é limpar dados através das configurações e se não funcionar, vá para Documentos e delete os seguintes arquivos se existirem - harman_screentime_app_usage_box.hive e harman_screentime_app_usage.lock, também é sugerido atualizar o aplicativo para a versão mais recente.';

  @override
  String get faqTroubleQ2 =>
      'O aplicativo abre a cada inicialização, o que fazer?';

  @override
  String get faqTroubleA2 =>
      'Este é um problema conhecido que ocorre no Windows 10, a correção temporária é ativar Iniciar Minimizado nas configurações para que inicie minimizado.';

  @override
  String get faqTroubleQ3 =>
      'A extensão do navegador não está mostrando nenhum dado de sites';

  @override
  String get faqTroubleA3 =>
      'Verifique se você visitou pelo menos um site desde que instalou a extensão — não há dados históricos antes da instalação. Confirme que a extensão tem as permissões necessárias (ela precisa de acesso a todas as URLs para medir o tempo). Se o painel estiver aberto mas vazio, tente fechar e reabrir a aba do painel. Se o problema persistir, tente remover e reinstalar a extensão.';

  @override
  String get faqTroubleQ4 =>
      'A extensão e o aplicativo de desktop não estão sincronizando';

  @override
  String get faqTroubleA4 =>
      'Verifique se o aplicativo de desktop está em execução e se o modo da extensão está definido como Somente Rastreamento ou Híbrido (não Independente). Confira o número da porta nos dois lugares — as Configurações do aplicativo de desktop e as da extensão devem mostrar a mesma porta (padrão 46000). Firewall ou antivírus podem bloquear conexões locais; tente desativá-los temporariamente para testar. A extensão exibirá um indicador de conexão quando a sincronização estiver ativa.';

  @override
  String get usageAnalytics => 'Análises de Uso';

  @override
  String get last7Days => 'Últimos 7 Dias';

  @override
  String get lastMonth => 'Último Mês';

  @override
  String get last3Months => 'Últimos 3 Meses';

  @override
  String get lifetime => 'Todo o Período';

  @override
  String get custom => 'Personalizado';

  @override
  String get loadingAnalyticsData => 'Carregando dados de análise...';

  @override
  String get tryAgain => 'Tentar Novamente';

  @override
  String get failedToInitialize =>
      'Falha ao inicializar análises. Por favor, reinicie o aplicativo.';

  @override
  String unexpectedError(String error) {
    return 'Ocorreu um erro inesperado: $error. Por favor, tente novamente mais tarde.';
  }

  @override
  String errorLoadingAnalytics(String error) {
    return 'Erro ao carregar dados de análise: $error. Por favor, verifique sua conexão e tente novamente.';
  }

  @override
  String get customDialogTitle => 'Personalizado';

  @override
  String get dateRange => 'Intervalo de Datas:';

  @override
  String get specificDate => 'Data Específica';

  @override
  String get startDate => 'Data Inicial: ';

  @override
  String get endDate => 'Data Final: ';

  @override
  String get date => 'Data';

  @override
  String get cancel => 'Cancelar';

  @override
  String get apply => 'Aplicar';

  @override
  String get ok => 'OK';

  @override
  String get invalidDateRange => 'Intervalo de Datas Inválido';

  @override
  String get startDateBeforeEndDate =>
      'A data inicial deve ser anterior ou igual à data final.';

  @override
  String get totalScreenTime => 'Tempo de Tela Total';

  @override
  String get productiveTime => 'Tempo Produtivo';

  @override
  String get mostUsedApp => 'App Mais Usado';

  @override
  String get focusSessions => 'Sessões de Foco';

  @override
  String positiveComparison(String percent) {
    return '+$percent% vs período anterior';
  }

  @override
  String negativeComparison(String percent) {
    return '$percent% vs período anterior';
  }

  @override
  String iconLabel(String title) {
    return 'Ícone de $title';
  }

  @override
  String get dailyScreenTime => 'TEMPO DE TELA DIÁRIO';

  @override
  String get categoryBreakdown => 'DIVISÃO POR CATEGORIA';

  @override
  String get noDataAvailable => 'Nenhum dado disponível';

  @override
  String sectionLabel(String title) {
    return 'Seção $title';
  }

  @override
  String get detailedApplicationUsage => 'Uso Detalhado de Aplicativos';

  @override
  String get searchApplications => 'Pesquisar aplicativos';

  @override
  String get nameHeader => 'Nome';

  @override
  String get categoryHeader => 'Categoria';

  @override
  String get totalTimeHeader => 'Tempo Total';

  @override
  String get productivityHeader => 'Produtividade';

  @override
  String get actionsHeader => 'Ações';

  @override
  String sortByOption(String option) {
    return 'Ordenar por: $option';
  }

  @override
  String get sortByName => 'Nome';

  @override
  String get sortByCategory => 'Categoria';

  @override
  String get sortByUsage => 'Uso';

  @override
  String get productive => 'Produtivo';

  @override
  String get nonProductive => 'Não Produtivo';

  @override
  String get noApplicationsMatch =>
      'Nenhum aplicativo corresponde aos seus critérios de pesquisa';

  @override
  String get viewDetails => 'Ver detalhes';

  @override
  String get usageSummary => 'Resumo de Uso';

  @override
  String get usageOverPastWeek => 'Uso na Última Semana';

  @override
  String get usagePatternByTimeOfDay => 'Padrão de Uso por Hora do Dia';

  @override
  String get patternAnalysis => 'Análise de Padrões';

  @override
  String get today => 'Hoje';

  @override
  String get dailyLimit => 'Limite Diário';

  @override
  String get noLimit => 'Sem limite';

  @override
  String get usageTrend => 'Tendência de Uso';

  @override
  String get productivity => 'Produtividade';

  @override
  String get increasing => 'Aumentando';

  @override
  String get decreasing => 'Diminuindo';

  @override
  String get stable => 'Estável';

  @override
  String get avgDailyUsage => 'Uso Médio Diário';

  @override
  String get longestSession => 'Sessão mais longa';

  @override
  String get weeklyTotal => 'Total Semanal';

  @override
  String get noHistoricalData => 'Nenhum dado histórico disponível';

  @override
  String get morning => 'Manhã (6-12)';

  @override
  String get afternoon => 'Tarde (12-17)';

  @override
  String get evening => 'Noite (17-21)';

  @override
  String get night => 'Madrugada (21-6)';

  @override
  String get usageInsights => 'Insights de Uso';

  @override
  String get limitStatus => 'Status do Limite';

  @override
  String get close => 'Fechar';

  @override
  String primaryUsageTime(String appName, String timeOfDay) {
    return 'Você usa principalmente $appName durante $timeOfDay.';
  }

  @override
  String significantIncrease(String percentage) {
    return 'Seu uso aumentou significativamente ($percentage%) em comparação com o período anterior.';
  }

  @override
  String get trendingUpward =>
      'Seu uso está tendendo para cima em comparação com o período anterior.';

  @override
  String significantDecrease(String percentage) {
    return 'Seu uso diminuiu significativamente ($percentage%) em comparação com o período anterior.';
  }

  @override
  String get trendingDownward =>
      'Seu uso está tendendo para baixo em comparação com o período anterior.';

  @override
  String get consistentUsage =>
      'Seu uso tem sido consistente em comparação com o período anterior.';

  @override
  String get markedAsProductive =>
      'Este é marcado como um aplicativo produtivo nas suas configurações.';

  @override
  String get markedAsNonProductive =>
      'Este é marcado como um aplicativo não produtivo nas suas configurações.';

  @override
  String mostActiveTime(String time) {
    return 'Seu horário mais ativo é por volta das $time.';
  }

  @override
  String get noLimitSet =>
      'Nenhum limite de uso foi definido para este aplicativo.';

  @override
  String get limitReached =>
      'Você atingiu seu limite diário para este aplicativo.';

  @override
  String aboutToReachLimit(String remainingTime) {
    return 'Você está prestes a atingir seu limite diário com apenas $remainingTime restantes.';
  }

  @override
  String percentOfLimitUsed(int percent, String remainingTime) {
    return 'Você usou $percent% do seu limite diário com $remainingTime restantes.';
  }

  @override
  String remainingTime(String time) {
    return 'Você tem $time restantes do seu limite diário.';
  }

  @override
  String get todayChart => 'Hoje';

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
  String get alertsLimitsTitle => 'Alertas e Limites';

  @override
  String get notificationsSettings => 'Configurações de Notificações';

  @override
  String get overallScreenTimeLimit => 'Limite Geral de Tempo de Tela';

  @override
  String get applicationLimits => 'Limites de Aplicativos';

  @override
  String get popupAlerts => 'Alertas Pop-up';

  @override
  String get frequentAlerts => 'Alertas Frequentes';

  @override
  String get soundAlerts => 'Alertas Sonoros';

  @override
  String get systemAlerts => 'Alertas do Sistema';

  @override
  String get dailyTotalLimit => 'Limite Diário Total: ';

  @override
  String get hours => 'Horas';

  @override
  String get minutes => 'Minutos';

  @override
  String get currentUsage => 'Uso Atual: ';

  @override
  String get tableName => 'Nome';

  @override
  String get tableCategory => 'Categoria';

  @override
  String get tableDailyLimit => 'Limite Diário';

  @override
  String get tableCurrentUsage => 'Uso Atual';

  @override
  String get tableStatus => 'Status';

  @override
  String get tableActions => 'Ações';

  @override
  String get addLimit => 'Adicionar Limite';

  @override
  String get noApplicationsToDisplay => 'Nenhum aplicativo para exibir';

  @override
  String get statusActive => 'Ativo';

  @override
  String get statusOff => 'Desligado';

  @override
  String get durationNone => 'Nenhum';

  @override
  String get addApplicationLimit => 'Adicionar Limite de Aplicativo';

  @override
  String get selectApplication => 'Selecionar Aplicativo';

  @override
  String get selectApplicationPlaceholder => 'Selecione um aplicativo';

  @override
  String get enableLimit => 'Ativar Limite: ';

  @override
  String editLimitTitle(String appName) {
    return 'Editar Limite: $appName';
  }

  @override
  String failedToLoadData(String error) {
    return 'Falha ao carregar dados: $error';
  }

  @override
  String get resetSettingsTitle => 'Redefinir Configurações?';

  @override
  String get resetSettingsContent =>
      'Se você redefinir as configurações, não poderá recuperá-las. Deseja redefinir?';

  @override
  String get resetAll => 'Redefinir Tudo';

  @override
  String get refresh => 'Atualizar';

  @override
  String get save => 'Salvar';

  @override
  String get add => 'Adicionar';

  @override
  String get error => 'Erro';

  @override
  String get retry => 'Tentar Novamente';

  @override
  String get applicationsTitle => 'Aplicativos';

  @override
  String get searchApplication => 'Pesquisar Aplicativo';

  @override
  String get tracking => 'Monitorados';

  @override
  String get hiddenVisible => 'Oculto/Visível';

  @override
  String get selectCategory => 'Selecione uma Categoria';

  @override
  String get allCategories => 'Todas';

  @override
  String get tableScreenTime => 'Tempo de Tela';

  @override
  String get tableTracking => 'Rastreamento';

  @override
  String get tableHidden => 'Oculto';

  @override
  String get tableEdit => 'Editar';

  @override
  String editAppTitle(String appName) {
    return 'Editar $appName';
  }

  @override
  String get categorySection => 'Categoria';

  @override
  String get customCategory => 'Personalizada';

  @override
  String get customCategoryPlaceholder =>
      'Digite o nome da categoria personalizada';

  @override
  String get uncategorized => 'Sem Categoria';

  @override
  String get isProductive => 'É Produtivo';

  @override
  String get trackUsage => 'Rastrear Uso';

  @override
  String get visibleInReports => 'Visível nos Relatórios';

  @override
  String get timeLimitsSection => 'Limites de Tempo';

  @override
  String get enableDailyLimit => 'Ativar Limite Diário';

  @override
  String get setDailyTimeLimit => 'Definir limite de tempo diário:';

  @override
  String get saveChanges => 'Salvar Alterações';

  @override
  String errorLoadingData(String error) {
    return 'Erro ao carregar dados da visão geral: $error';
  }

  @override
  String get focusModeTitle => 'Modo Foco';

  @override
  String get historySection => 'Histórico';

  @override
  String get trendsSection => 'Tendências';

  @override
  String get timeDistributionSection => 'Distribuição de Tempo';

  @override
  String get sessionHistorySection => 'Histórico de Sessões';

  @override
  String get workSession => 'Sessão de Trabalho';

  @override
  String get shortBreak => 'Pausa Curta';

  @override
  String get longBreak => 'Pausa Longa';

  @override
  String get dateHeader => 'Data';

  @override
  String get durationHeader => 'Duração';

  @override
  String get monday => 'Segunda-feira';

  @override
  String get tuesday => 'Terça-feira';

  @override
  String get wednesday => 'Quarta-feira';

  @override
  String get thursday => 'Quinta-feira';

  @override
  String get friday => 'Sexta-feira';

  @override
  String get saturday => 'Sábado';

  @override
  String get sunday => 'Domingo';

  @override
  String get focusModeSettingsTitle => 'Configurações do Modo Foco';

  @override
  String get modeCustom => 'Personalizado';

  @override
  String get modeDeepWork => 'Trabalho Profundo (60 min)';

  @override
  String get modeQuickTasks => 'Tarefas Rápidas (25 min)';

  @override
  String get modeReading => 'Leitura (45 min)';

  @override
  String workDurationLabel(int minutes) {
    return 'Duração do Trabalho: $minutes min';
  }

  @override
  String shortBreakLabel(int minutes) {
    return 'Intervalo Curto';
  }

  @override
  String longBreakLabel(int minutes) {
    return 'Intervalo Longo';
  }

  @override
  String get autoStartNextSession => 'Iniciar próxima sessão automaticamente';

  @override
  String get blockDistractions => 'Bloquear distrações durante o modo foco';

  @override
  String get enableNotifications => 'Ativar notificações';

  @override
  String get saved => 'Salvo';

  @override
  String errorLoadingFocusModeData(String error) {
    return 'Erro ao carregar dados do modo foco: $error';
  }

  @override
  String get overviewTitle => 'Visão Geral de Hoje';

  @override
  String get startFocusMode => 'Iniciar Modo Foco';

  @override
  String get loadingProductivityData =>
      'Carregando seus dados de produtividade...';

  @override
  String get noActivityDataAvailable =>
      'Nenhum dado de atividade disponível ainda';

  @override
  String get startUsingApplications =>
      'Comece a usar seus aplicativos para rastrear o tempo de tela e a produtividade.';

  @override
  String get refreshData => 'Atualizar Dados';

  @override
  String get topApplications => 'Principais Aplicativos';

  @override
  String get noAppUsageDataAvailable =>
      'Nenhum dado de uso de aplicativo disponível ainda';

  @override
  String get noApplicationDataAvailable =>
      'Nenhum dado de aplicativo disponível';

  @override
  String get noCategoryDataAvailable => 'Nenhum dado de categoria disponível';

  @override
  String get noApplicationLimitsSet => 'Nenhum limite de aplicativo definido';

  @override
  String get screenLabel => 'Tempo de';

  @override
  String get timeLabel => 'Tela';

  @override
  String get productiveLabel => 'Pontuação';

  @override
  String get scoreLabel => 'Produtiva';

  @override
  String get defaultNone => 'Nenhum';

  @override
  String get defaultTime => '0h 0m';

  @override
  String get defaultCount => '0';

  @override
  String get unknownApp => 'Desconhecido';

  @override
  String get settingsTitle => 'Configurações';

  @override
  String get generalSection => 'Geral';

  @override
  String get notificationsSection => 'Notificações';

  @override
  String get dataSection => 'Dados';

  @override
  String get versionSection => 'Versão';

  @override
  String get languageTitle => 'Idioma';

  @override
  String get languageDescription => 'Idioma do aplicativo';

  @override
  String get startupBehaviourTitle => 'Comportamento de Inicialização';

  @override
  String get startupBehaviourDescription => 'Iniciar com o sistema operacional';

  @override
  String get launchMinimizedTitle => 'Iniciar Minimizado';

  @override
  String get launchMinimizedDescription =>
      'Iniciar o aplicativo na Bandeja do Sistema (Recomendado para Windows 10)';

  @override
  String get browserExtensionTitle => 'Extensão do Navegador';

  @override
  String get browserExtensionDescription =>
      'Permitir que a extensão do navegador Scolect se conecte e sincronize os dados de uso do site';

  @override
  String get crashReportingTitle => 'Relatórios de falhas';

  @override
  String get crashReportingDescription =>
      'Envie relatórios de falhas anônimos para ajudar a melhorar o Scolect. Não inclui dados pessoais ou histórico de uso.';

  @override
  String get notificationsTitle => 'Notificações';

  @override
  String get notificationsAllDescription =>
      'Todas as notificações do aplicativo';

  @override
  String get focusModeNotificationsTitle => 'Modo Foco';

  @override
  String get focusModeNotificationsDescription =>
      'Todas as notificações para o modo foco';

  @override
  String get screenTimeNotificationsTitle => 'Tempo de Tela';

  @override
  String get screenTimeNotificationsDescription =>
      'Todas as notificações para restrição de tempo de tela';

  @override
  String get appScreenTimeNotificationsTitle => 'Tempo de Tela do Aplicativo';

  @override
  String get appScreenTimeNotificationsDescription =>
      'Todas as notificações para restrição de tempo de tela de aplicativos';

  @override
  String get frequentAlertsTitle => 'Intervalo de Alertas Frequentes';

  @override
  String get frequentAlertsDescription =>
      'Definir intervalo para notificações frequentes (minutos)';

  @override
  String get clearDataTitle => 'Limpar Dados';

  @override
  String get clearDataDescription =>
      'Limpar todo o histórico e outros dados relacionados';

  @override
  String get resetSettingsTitle2 => 'Redefinir Configurações';

  @override
  String get resetSettingsDescription => 'Redefinir todas as configurações';

  @override
  String get versionTitle => 'Versão';

  @override
  String get versionDescription => 'Versão atual do aplicativo';

  @override
  String get contactButton => 'Contato';

  @override
  String get reportBugButton => 'Relatar Bug';

  @override
  String get submitFeedbackButton => 'Enviar Feedback';

  @override
  String get githubButton => 'Github';

  @override
  String get clearDataDialogTitle => 'Limpar Dados?';

  @override
  String get clearDataDialogContent =>
      'Isso limpará todo o histórico e dados relacionados. Você não poderá recuperá-los. Deseja prosseguir?';

  @override
  String get clearDataButtonLabel => 'Limpar Dados';

  @override
  String get resetSettingsDialogTitle => 'Redefinir Configurações?';

  @override
  String get resetSettingsDialogContent =>
      'Isso redefinirá todas as configurações para os valores padrão. Deseja prosseguir?';

  @override
  String get resetButtonLabel => 'Redefinir';

  @override
  String get cancelButton => 'Cancelar';

  @override
  String couldNotLaunchUrl(String url) {
    return 'Não foi possível abrir $url';
  }

  @override
  String errorMessage(String message) {
    return 'Erro: $message';
  }

  @override
  String get chart_focusTrends => 'Tendências de Foco';

  @override
  String get chart_sessionCount => 'Contagem de Sessões';

  @override
  String get chart_avgDuration => 'Duração Média';

  @override
  String get chart_totalFocus => 'Foco Total';

  @override
  String get chart_yAxis_sessions => 'Sessões';

  @override
  String get chart_yAxis_minutes => 'Minutos';

  @override
  String get chart_yAxis_value => 'Valor';

  @override
  String get chart_monthOverMonthChange => 'Variação mês a mês: ';

  @override
  String get chart_customRange => 'Intervalo Personalizado';

  @override
  String get day_monday => 'Segunda-feira';

  @override
  String get day_mondayShort => 'Seg';

  @override
  String get day_mondayAbbr => 'Sg';

  @override
  String get day_tuesday => 'Terça-feira';

  @override
  String get day_tuesdayShort => 'Ter';

  @override
  String get day_tuesdayAbbr => 'Te';

  @override
  String get day_wednesday => 'Quarta-feira';

  @override
  String get day_wednesdayShort => 'Qua';

  @override
  String get day_wednesdayAbbr => 'Qa';

  @override
  String get day_thursday => 'Quinta-feira';

  @override
  String get day_thursdayShort => 'Qui';

  @override
  String get day_thursdayAbbr => 'Qi';

  @override
  String get day_friday => 'Sexta-feira';

  @override
  String get day_fridayShort => 'Sex';

  @override
  String get day_fridayAbbr => 'Sx';

  @override
  String get day_saturday => 'Sábado';

  @override
  String get day_saturdayShort => 'Sáb';

  @override
  String get day_saturdayAbbr => 'Sb';

  @override
  String get day_sunday => 'Domingo';

  @override
  String get day_sundayShort => 'Dom';

  @override
  String get day_sundayAbbr => 'Dm';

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
    return '$date: ${hours}h ${minutes}m';
  }

  @override
  String tooltip_hoursFormat(String count) {
    return '$count horas';
  }

  @override
  String get month_january => 'Janeiro';

  @override
  String get month_januaryShort => 'Jan';

  @override
  String get month_february => 'Fevereiro';

  @override
  String get month_februaryShort => 'Fev';

  @override
  String get month_march => 'Março';

  @override
  String get month_marchShort => 'Mar';

  @override
  String get month_april => 'Abril';

  @override
  String get month_aprilShort => 'Abr';

  @override
  String get month_may => 'Maio';

  @override
  String get month_mayShort => 'Mai';

  @override
  String get month_june => 'Junho';

  @override
  String get month_juneShort => 'Jun';

  @override
  String get month_july => 'Julho';

  @override
  String get month_julyShort => 'Jul';

  @override
  String get month_august => 'Agosto';

  @override
  String get month_augustShort => 'Ago';

  @override
  String get month_september => 'Setembro';

  @override
  String get month_septemberShort => 'Set';

  @override
  String get month_october => 'Outubro';

  @override
  String get month_octoberShort => 'Out';

  @override
  String get month_november => 'Novembro';

  @override
  String get month_novemberShort => 'Nov';

  @override
  String get month_december => 'Dezembro';

  @override
  String get month_decemberShort => 'Dez';

  @override
  String get categoryAll => 'Todas';

  @override
  String get categoryProductivity => 'Produtividade';

  @override
  String get categoryDevelopment => 'Desenvolvimento';

  @override
  String get categorySocialMedia => 'Redes Sociais';

  @override
  String get categoryEntertainment => 'Entretenimento';

  @override
  String get categoryGaming => 'Jogos';

  @override
  String get categoryCommunication => 'Comunicação';

  @override
  String get categoryWebBrowsing => 'Navegação Web';

  @override
  String get categoryCreative => 'Criativo';

  @override
  String get categoryEducation => 'Educação';

  @override
  String get categoryUtility => 'Utilitários';

  @override
  String get categoryUncategorized => 'Sem Categoria';

  @override
  String get categoryNews => 'Notícias';

  @override
  String get categoryShopping => 'Compras';

  @override
  String get categoryFinance => 'Finanças';

  @override
  String get categoryHealthFitness => 'Saúde e fitness';

  @override
  String get categoryTravel => 'Viagens';

  @override
  String get categoryMusic => 'Música';

  @override
  String get categorySports => 'Esportes';

  @override
  String get categoryFoodDrink => 'Comida e bebida';

  @override
  String get categoryReference => 'Referência';

  @override
  String get categorySearch => 'Pesquisa';

  @override
  String get categorySecurity => 'Segurança';

  @override
  String get categoryAITools => 'Ferramentas de IA';

  @override
  String get categoryBusiness => 'Negócios';

  @override
  String get categoryAdult => 'Adulto';

  @override
  String get categoryDating => 'Encontros';

  @override
  String get categoryGambling => 'Apostas';

  @override
  String get categoryBlogsPublishing => 'Blogs e publicações';

  @override
  String get categoryJobsCareers => 'Empregos e carreira';

  @override
  String get categoryGovernment => 'Governo';

  @override
  String get categoryBooksReading => 'Livros e leitura';

  @override
  String get categorySystem => 'Sistema';

  @override
  String get categoryLifestyle => 'Estilo de vida';

  @override
  String get categoryRealEstate => 'Imóveis';

  @override
  String get categoryPhotography => 'Fotografia';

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
  String get appAppleCalendar => 'Calendário';

  @override
  String get appVisualStudioCode => 'Visual Studio Code';

  @override
  String get appTerminal => 'Terminal';

  @override
  String get appCommandPrompt => 'Prompt de Comando';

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
  String get appCalculator => 'Calculadora';

  @override
  String get appNotes => 'Notas';

  @override
  String get appSystemPreferences => 'Preferências do Sistema';

  @override
  String get appTaskManager => 'Gerenciador de Tarefas';

  @override
  String get appFileExplorer => 'Explorador de Arquivos';

  @override
  String get appDropbox => 'Dropbox';

  @override
  String get appGoogleDrive => 'Google Drive';

  @override
  String get loadingApplication => 'Carregando aplicativo...';

  @override
  String get loadingData => 'Carregando dados...';

  @override
  String get reportsError => 'Erro';

  @override
  String get reportsRetry => 'Tentar Novamente';

  @override
  String get backupRestoreSection => 'Backup e Restauração';

  @override
  String get backupRestoreTitle => 'Backup e Restauração';

  @override
  String get exportDataTitle => 'Exportar Dados';

  @override
  String get exportDataDescription => 'Criar um backup de todos os seus dados';

  @override
  String get importDataTitle => 'Importar Dados';

  @override
  String get importDataDescription =>
      'Restaurar a partir de um arquivo de backup';

  @override
  String get exportButton => 'Exportar';

  @override
  String get importButton => 'Importar';

  @override
  String get closeButton => 'Fechar';

  @override
  String get noButton => 'Não';

  @override
  String get shareButton => 'Compartilhar';

  @override
  String get exportStarting => 'Iniciando exportação...';

  @override
  String get exportSuccessful => 'Exportação Bem-sucedida';

  @override
  String get exportFailed => 'Falha na Exportação';

  @override
  String get exportComplete => 'Exportação Concluída';

  @override
  String get shareFailed => 'Falha ao compartilhar o arquivo';

  @override
  String get shareBackupQuestion =>
      'Gostaria de compartilhar o arquivo de backup?';

  @override
  String get importStarting => 'Iniciando importação...';

  @override
  String get importSuccessful => 'Importação bem-sucedida!';

  @override
  String get importFailed => 'Falha na importação';

  @override
  String get importOptionsTitle => 'Opções de Importação';

  @override
  String get importOptionsQuestion =>
      'Como você gostaria de importar os dados?';

  @override
  String get replaceModeTitle => 'Substituir';

  @override
  String get replaceModeDescription => 'Substituir todos os dados existentes';

  @override
  String get mergeModeTitle => 'Mesclar';

  @override
  String get mergeModeDescription => 'Combinar com dados existentes';

  @override
  String get appendModeTitle => 'Anexar';

  @override
  String get appendModeDescription => 'Adicionar apenas novos registros';

  @override
  String get warningTitle => '⚠️ Aviso';

  @override
  String get replaceWarningMessage =>
      'Isso substituirá TODOS os seus dados existentes. Tem certeza de que deseja continuar?';

  @override
  String get replaceAllButton => 'Substituir Tudo';

  @override
  String get fileLabel => 'Arquivo';

  @override
  String get sizeLabel => 'Tamanho';

  @override
  String get recordsLabel => 'Registros';

  @override
  String get usageRecordsLabel => 'Registros de uso';

  @override
  String get focusSessionsLabel => 'Sessões de foco';

  @override
  String get appMetadataLabel => 'Metadados do aplicativo';

  @override
  String get updatedLabel => 'Atualizado';

  @override
  String get skippedLabel => 'Ignorado';

  @override
  String get activityTrackingSection => 'Rastreamento de Atividade';

  @override
  String get idleDetectionTitle => 'Detecção de inatividade';

  @override
  String get idleDetectionDescription => 'Parar de rastrear quando inativo';

  @override
  String get keepActiveDuringMediaTitle =>
      'Manter ativo durante reprodução de mídia';

  @override
  String get keepActiveDuringMediaDescription =>
      'Ignorar pausa por inatividade enquanto um vídeo ou áudio estiver tocando (ex.: YouTube, Netflix)';

  @override
  String get pauseOnWindowBlurTitle => 'Pausar ao perder o foco da janela';

  @override
  String get pauseOnWindowBlurDescription =>
      'Pausar o rastreamento quando a janela do navegador perder o foco';

  @override
  String get ignoreWindowBlurOnMediaTitle =>
      'Ignorar perda de foco da janela durante mídia';

  @override
  String get ignoreWindowBlurOnMediaDescription =>
      'Manter o rastreamento ativo ao alternar de tela durante a reprodução de vídeo ou áudio';

  @override
  String get pauseOnTabUnfocusTitle => 'Pausar ao alternar ou desfocar a aba';

  @override
  String get pauseOnTabUnfocusDescription =>
      'Pausar o rastreamento quando a aba estiver inativa ou em segundo plano';

  @override
  String get idleTimeoutTitle => 'Tempo limite de inatividade';

  @override
  String idleTimeoutDescription(String timeout) {
    return 'Tempo antes de considerar inativo ($timeout)';
  }

  @override
  String get advancedWarning =>
      'Recursos avançados podem aumentar o uso de recursos. Ative apenas se necessário.';

  @override
  String get monitorAudioTitle => 'Monitorar Áudio do Sistema';

  @override
  String get monitorAudioDescription =>
      'Detectar atividade pela reprodução de áudio';

  @override
  String get audioSensitivityTitle => 'Sensibilidade de Áudio';

  @override
  String audioSensitivityDescription(String value) {
    return 'Limite de detecção ($value)';
  }

  @override
  String get monitorControllersTitle => 'Monitorar Controles de Jogo';

  @override
  String get monitorControllersDescription => 'Detectar controles Xbox/XInput';

  @override
  String get monitorHIDTitle => 'Monitorar Dispositivos HID';

  @override
  String get monitorHIDDescription =>
      'Detectar volantes, tablets, dispositivos personalizados';

  @override
  String get setIdleTimeoutTitle => 'Definir Tempo de Inatividade';

  @override
  String get idleTimeoutDialogDescription =>
      'Escolha quanto tempo esperar antes de considerá-lo inativo:';

  @override
  String get seconds30 => '30 segundos';

  @override
  String get minute1 => '1 minuto';

  @override
  String get minutes2 => '2 minutos';

  @override
  String get minutes5 => '5 minutos';

  @override
  String get minutes10 => '10 minutos';

  @override
  String get customOption => 'Personalizado';

  @override
  String get customDurationTitle => 'Duração Personalizada';

  @override
  String get minutesLabel => 'Minutos';

  @override
  String get secondsLabel => 'Segundos';

  @override
  String get minAbbreviation => 'min';

  @override
  String get secAbbreviation => 'seg';

  @override
  String totalLabel(String duration) {
    return 'Total: $duration';
  }

  @override
  String minimumError(String value) {
    return 'O mínimo é $value';
  }

  @override
  String maximumError(String value) {
    return 'O máximo é $value';
  }

  @override
  String rangeInfo(String min, String max) {
    return 'Intervalo: $min - $max';
  }

  @override
  String get saveButton => 'Salvar';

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
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Escuro';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeTitle => 'Tema';

  @override
  String get themeDescription => 'Tema de cores do aplicativo';

  @override
  String get voiceGenderTitle => 'Gênero da voz';

  @override
  String get voiceGenderDescription =>
      'Escolha o gênero da voz para notificações do temporizador';

  @override
  String get voiceGenderMale => 'Masculino';

  @override
  String get voiceGenderFemale => 'Feminino';

  @override
  String get alertsLimitsSubtitle =>
      'Gerencie seus limites de tempo de tela e notificações';

  @override
  String get applicationsSubtitle => 'Gerencie seus aplicativos rastreados';

  @override
  String applicationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aplicativos',
      one: '1 aplicativo',
    );
    return '$_temp0';
  }

  @override
  String get noApplicationsFound => 'Nenhum aplicativo encontrado';

  @override
  String get tryAdjustingFilters => 'Tente ajustar seus filtros';

  @override
  String get configureAppSettings => 'Configurar configurações do aplicativo';

  @override
  String get behaviorSection => 'Comportamento';

  @override
  String helpSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count perguntas em 7 categorias',
      one: '1 pergunta em 7 categorias',
    );
    return '$_temp0';
  }

  @override
  String get searchForHelp => 'Buscar ajuda...';

  @override
  String get quickNavGeneral => 'Geral';

  @override
  String get quickNavApps => 'Aplicativos';

  @override
  String get quickNavReports => 'Relatórios';

  @override
  String get quickNavFocus => 'Foco';

  @override
  String get noResultsFound => 'Nenhum resultado encontrado';

  @override
  String get tryDifferentKeywords =>
      'Tente pesquisar com palavras-chave diferentes';

  @override
  String get clearSearch => 'Limpar Pesquisa';

  @override
  String get greetingMorning => 'Bom dia! Aqui está seu resumo de atividades.';

  @override
  String get greetingAfternoon =>
      'Boa tarde! Aqui está seu resumo de atividades.';

  @override
  String get greetingEvening =>
      'Boa noite! Aqui está seu resumo de atividades.';

  @override
  String get screenTimeProgress => 'Tempo de\nTela';

  @override
  String get productiveScoreProgress => 'Pontuação\nProdutiva';

  @override
  String get focusModeSubtitle => 'Mantenha o foco, seja produtivo';

  @override
  String get thisWeek => 'Esta semana';

  @override
  String get sessions => 'Sessões';

  @override
  String get totalTime => 'Tempo total';

  @override
  String get avgLength => 'Duração Média';

  @override
  String get focusTime => 'Tempo de Foco';

  @override
  String get paused => 'Pausado';

  @override
  String get shortBreakStatus => 'Intervalo Curto';

  @override
  String get longBreakStatus => 'Intervalo Longo';

  @override
  String get readyToFocus => 'Pronto para Focar';

  @override
  String get focus => 'Foco';

  @override
  String get restartSession => 'Reiniciar Sessão';

  @override
  String get skipToNext => 'Pular para o Próximo';

  @override
  String get settings => 'Configurações';

  @override
  String sessionsCompleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessões concluídas',
      one: '1 sessão concluída',
    );
    return '$_temp0';
  }

  @override
  String get focusModePreset => 'Predefinição do Modo de Foco';

  @override
  String get focusDuration => 'Duração do Foco';

  @override
  String minutesFormat(int minutes) {
    return '$minutes min';
  }

  @override
  String get shortBreakDuration => 'Intervalo Curto';

  @override
  String get longBreakDuration => 'Intervalo Longo';

  @override
  String get enableSounds => 'Ativar Sons';

  @override
  String get focus_mode_this_week => 'Esta Semana';

  @override
  String get focus_mode_best_day => 'Melhor Dia';

  @override
  String focus_mode_sessions_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessões',
      one: '1 sessão',
      zero: '0 sessões',
    );
    return '$_temp0';
  }

  @override
  String get focus_mode_no_data_yet => 'Ainda sem dados';

  @override
  String get chart_current => 'Atual';

  @override
  String get chart_previous => 'Anterior';

  @override
  String get permission_error => 'Erro de Permissão';

  @override
  String get notification_permission_denied =>
      'Permissão de Notificação Negada';

  @override
  String get notification_permission_denied_message =>
      'ScreenTime precisa de permissão de notificação para enviar alertas e lembretes.\n\nGostaria de abrir as Configurações do Sistema para ativar as notificações?';

  @override
  String get notification_permission_denied_hint =>
      'Abra as Configurações do Sistema para ativar as notificações do ScreenTime.';

  @override
  String get notification_permission_required =>
      'Permissão de Notificação Necessária';

  @override
  String get notification_permission_required_message =>
      'ScreenTime precisa de permissão para enviar notificações.';

  @override
  String get open_settings => 'Abrir Configurações';

  @override
  String get allow_notifications => 'Permitir Notificações';

  @override
  String get permission_allowed => 'Permitido';

  @override
  String get permission_denied => 'Negado';

  @override
  String get permission_not_set => 'Não Definido';

  @override
  String get on => 'Ligado';

  @override
  String get off => 'Desligado';

  @override
  String get enable_notification_permission_hint =>
      'Ative a permissão de notificação para receber alertas';

  @override
  String minutes_format(int minutes) {
    return '$minutes min';
  }

  @override
  String get chart_average => 'Média';

  @override
  String get chart_peak => 'Pico';

  @override
  String get chart_lowest => 'Mais baixo';

  @override
  String get active => 'Ativo';

  @override
  String get disabled => 'Desabilitado';

  @override
  String get advanced_options => 'Opções Avançadas';

  @override
  String get sync_ready => 'Sincronização Pronta';

  @override
  String get success => 'Sucesso';

  @override
  String get destructive_badge => 'Destrutivo';

  @override
  String get recommended_badge => 'Recomendado';

  @override
  String get safe_badge => 'Seguro';

  @override
  String get overview => 'Visão Geral';

  @override
  String get patterns => 'Padrões';

  @override
  String get apps => 'Aplicativos';

  @override
  String get sortAscending => 'Ordenar Crescente';

  @override
  String get sortDescending => 'Ordenar Decrescente';

  @override
  String applicationsShowing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aplicativos mostrando',
      one: '1 aplicativo mostrando',
      zero: '0 aplicativos mostrando',
    );
    return '$_temp0';
  }

  @override
  String valueLabel(String value) {
    return 'Valor: $value';
  }

  @override
  String appsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aplicativos',
      one: '1 aplicativo',
      zero: '0 aplicativos',
    );
    return '$_temp0';
  }

  @override
  String categoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count categorias',
      one: '1 categoria',
      zero: '0 categorias',
    );
    return '$_temp0';
  }

  @override
  String get systemNotificationsDisabled =>
      'As notificações do sistema estão desativadas. Ative-as nas Configurações do sistema para alertas de foco.';

  @override
  String get openSystemSettings => 'Abrir Configurações do Sistema';

  @override
  String get appNotificationsDisabled =>
      'As notificações estão desativadas nas configurações do aplicativo. Ative-as para receber alertas de foco.';

  @override
  String get goToSettings => 'Ir para Configurações';

  @override
  String get focusModeNotificationsDisabled =>
      'As notificações do modo de foco estão desativadas. Ative-as para receber alertas de sessão.';

  @override
  String get notificationsDisabled => 'Notificações Desativadas';

  @override
  String get dontShowAgain => 'Não mostrar novamente';

  @override
  String get systemSettingsRequired => 'Configurações do Sistema Necessárias';

  @override
  String get notificationsDisabledSystemLevel =>
      'As notificações estão desativadas no nível do sistema. Para ativar:';

  @override
  String get step1OpenSystemSettings =>
      '1. Abrir Configurações do Sistema (Preferências do Sistema)';

  @override
  String get step2GoToNotifications => '2. Ir para Notificações';

  @override
  String get step3FindApp => '3. Encontrar e selecionar Scolect';

  @override
  String get step4EnableNotifications => '4. Ativar \"Permitir notificações\"';

  @override
  String get returnToAppMessage =>
      'Em seguida, retorne a este aplicativo e as notificações funcionarão.';

  @override
  String get gotIt => 'Entendi';

  @override
  String get noSessionsYet => 'Ainda não há sessões';

  @override
  String applicationsTracked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aplicativos rastreados',
      one: '1 aplicativo rastreado',
      zero: '0 aplicativos rastreados',
    );
    return '$_temp0';
  }

  @override
  String get applicationHeader => 'Aplicativo';

  @override
  String get currentUsageHeader => 'Uso Atual';

  @override
  String get dailyLimitHeader => 'Limite Diário';

  @override
  String get edit => 'Editar';

  @override
  String get showPopupNotifications => 'Mostrar notificações pop-up';

  @override
  String get moreFrequentReminders => 'Lembretes mais frequentes';

  @override
  String get playSoundWithAlerts => 'Reproduzir som com alertas';

  @override
  String get systemTrayNotifications => 'Notificações na bandeja do sistema';

  @override
  String screenTimeUsed(String current, String limit) {
    return '$current / $limit usado';
  }

  @override
  String get todaysScreenTime => 'Tempo de Tela Hoje';

  @override
  String get activeLimits => 'Limites Ativos';

  @override
  String get nearLimit => 'Próximo ao Limite';

  @override
  String get colorPickerSpectrum => 'Espectro';

  @override
  String get colorPickerPresets => 'Predefinições';

  @override
  String get colorPickerSliders => 'Controles Deslizantes';

  @override
  String get colorPickerBasicColors => 'Cores Básicas';

  @override
  String get colorPickerExtendedPalette => 'Paleta Estendida';

  @override
  String get colorPickerRed => 'Vermelho';

  @override
  String get colorPickerGreen => 'Verde';

  @override
  String get colorPickerBlue => 'Azul';

  @override
  String get colorPickerHue => 'Matiz';

  @override
  String get colorPickerSaturation => 'Saturação';

  @override
  String get colorPickerBrightness => 'Brilho';

  @override
  String get colorPickerHexColor => 'Cor Hexadecimal';

  @override
  String get colorPickerHexPlaceholder => 'RRGGBB';

  @override
  String get colorPickerRGB => 'RGB';

  @override
  String get select => 'Selecionar';

  @override
  String get themeCustomization => 'Personalização de Tema';

  @override
  String get chooseThemePreset => 'Escolher uma Predefinição de Tema';

  @override
  String get yourCustomThemes => 'Seus Temas Personalizados';

  @override
  String get createCustomTheme => 'Criar Tema Personalizado';

  @override
  String get designOwnColorScheme => 'Projete seu próprio esquema de cores';

  @override
  String get newTheme => 'Novo Tema';

  @override
  String get editCurrentTheme => 'Editar Tema Atual';

  @override
  String customizeColorsFor(String themeName) {
    return 'Personalizar cores para $themeName';
  }

  @override
  String customThemeNumber(int number) {
    return 'Tema Personalizado $number';
  }

  @override
  String get deleteCustomTheme => 'Excluir Tema Personalizado';

  @override
  String confirmDeleteTheme(String themeName) {
    return 'Tem certeza de que deseja excluir \"$themeName\"?';
  }

  @override
  String get delete => 'Excluir';

  @override
  String get customizeTheme => 'Personalizar Tema';

  @override
  String get preview => 'Visualizar';

  @override
  String get themeName => 'Nome do Tema';

  @override
  String get brandColors => 'Cores da Marca';

  @override
  String get lightTheme => 'Tema Claro';

  @override
  String get darkTheme => 'Tema Escuro';

  @override
  String get reset => 'Redefinir';

  @override
  String get saveTheme => 'Salvar Tema';

  @override
  String get customTheme => 'Tema Personalizado';

  @override
  String get primaryColors => 'Cores Primárias';

  @override
  String get primaryColorsDesc =>
      'Cores de destaque principais usadas em todo o aplicativo';

  @override
  String get primaryAccent => 'Destaque Primário';

  @override
  String get primaryAccentDesc => 'Cor principal da marca, botões, links';

  @override
  String get secondaryAccent => 'Destaque Secundário';

  @override
  String get secondaryAccentDesc => 'Destaque complementar para gradientes';

  @override
  String get semanticColors => 'Cores Semânticas';

  @override
  String get semanticColorsDesc => 'Cores que transmitem significado e status';

  @override
  String get successColor => 'Cor de Sucesso';

  @override
  String get successColorDesc => 'Ações positivas, confirmações';

  @override
  String get warningColor => 'Cor de Aviso';

  @override
  String get warningColorDesc => 'Cuidado, estados pendentes';

  @override
  String get errorColor => 'Cor de Erro';

  @override
  String get errorColorDesc => 'Erros, ações destrutivas';

  @override
  String get backgroundColors => 'Cores de Fundo';

  @override
  String get backgroundColorsLightDesc =>
      'Superfícies de fundo principais para modo claro';

  @override
  String get backgroundColorsDarkDesc =>
      'Superfícies de fundo principais para modo escuro';

  @override
  String get background => 'Fundo';

  @override
  String get backgroundDesc => 'Fundo principal do aplicativo';

  @override
  String get surface => 'Superfície';

  @override
  String get surfaceDesc => 'Cartões, diálogos, superfícies elevadas';

  @override
  String get surfaceSecondary => 'Superfície Secundária';

  @override
  String get surfaceSecondaryDesc => 'Cartões secundários, barras laterais';

  @override
  String get border => 'Borda';

  @override
  String get borderDesc => 'Divisórias, bordas de cartões';

  @override
  String get textColors => 'Cores de Texto';

  @override
  String get textColorsLightDesc => 'Cores de tipografia para modo claro';

  @override
  String get textColorsDarkDesc => 'Cores de tipografia para modo escuro';

  @override
  String get textPrimary => 'Texto Primário';

  @override
  String get textPrimaryDesc => 'Títulos, texto importante';

  @override
  String get textSecondary => 'Texto Secundário';

  @override
  String get textSecondaryDesc => 'Descrições, legendas';

  @override
  String previewMode(String mode) {
    return 'Visualização: Modo $mode';
  }

  @override
  String get dark => 'Escuro';

  @override
  String get light => 'Claro';

  @override
  String get sampleCardTitle => 'Título do Cartão de Exemplo';

  @override
  String get sampleSecondaryText =>
      'Este é o texto secundário que aparece abaixo.';

  @override
  String get primary => 'Primário';

  @override
  String get secondary => 'Secundário';

  @override
  String get warning => 'Aviso';

  @override
  String get launchAtStartupTitle => 'Iniciar na inicialização';

  @override
  String get launchAtStartupDescription =>
      'Iniciar automaticamente o Scolect quando você fizer login no seu computador';

  @override
  String get inputMonitoringPermissionTitle =>
      'Monitoramento do teclado indisponível';

  @override
  String get inputMonitoringPermissionDescription =>
      'Ative a permissão de monitoramento de entrada para rastrear a atividade do teclado. No momento, apenas o mouse está sendo monitorado.';

  @override
  String get openSettings => 'Abrir ajustes';

  @override
  String get permissionGrantedTitle => 'Permissão concedida';

  @override
  String get permissionGrantedDescription =>
      'O aplicativo precisa ser reiniciado para que o monitoramento de entrada entre em vigor.';

  @override
  String get continueButton => 'Continuar';

  @override
  String get restartRequiredTitle => 'Reinício necessário';

  @override
  String get restartRequiredDescription =>
      'Para ativar o monitoramento do teclado, o aplicativo precisa ser reiniciado. Isso é exigido pelo macOS.';

  @override
  String get restartNote =>
      'O aplicativo será reaberto automaticamente após o reinício.';

  @override
  String get restartNow => 'Reiniciar agora';

  @override
  String get restartLater => 'Reiniciar mais tarde';

  @override
  String get restartFailedTitle => 'Falha ao reiniciar';

  @override
  String get restartFailedMessage =>
      'Não foi possível reiniciar o aplicativo automaticamente. Encerre (Cmd+Q) e abra novamente manualmente.';

  @override
  String get exportAnalyticsReport => 'Exportar Relatório de Análise';

  @override
  String get chooseExportFormat => 'Escolha o formato de exportação:';

  @override
  String get beautifulExcelReport => 'Lindo Relatório Excel';

  @override
  String get beautifulExcelReportDescription =>
      'Planilha colorida e linda com gráficos, emojis e insights ✨';

  @override
  String get excelReportIncludes => 'O relatório Excel inclui:';

  @override
  String get summarySheetDescription =>
      '📊 Folha de Resumo - Métricas principais com tendências';

  @override
  String get dailyBreakdownDescription =>
      '📅 Detalhamento Diário - Padrões de uso visual';

  @override
  String get appsSheetDescription =>
      '📱 Folha de Apps - Rankings detalhados de aplicativos';

  @override
  String get insightsDescription => '💡 Insights - Recomendações inteligentes';

  @override
  String get beautifulExcelExportSuccess =>
      'Lindo relatório Excel exportado com sucesso! 🎉';

  @override
  String failedToExportReport(String error) {
    return 'Falha ao exportar relatório: $error';
  }

  @override
  String get exporting => 'Exportando...';

  @override
  String get exportExcel => 'Exportar Excel';

  @override
  String get saveAnalyticsReport => 'Salvar Relatório de Análise';

  @override
  String analyticsReportFileName(String timestamp) {
    return 'relatorio_analitico_$timestamp.xlsx';
  }

  @override
  String get usageAnalyticsReportTitle => 'RELATÓRIO DE ANÁLISE DE USO';

  @override
  String get generated => 'Gerado:';

  @override
  String get period => 'Período:';

  @override
  String dateRangeValue(String startDate, String endDate) {
    return '$startDate a $endDate';
  }

  @override
  String get keyMetrics => 'MÉTRICAS PRINCIPAIS';

  @override
  String get metric => 'Métrica';

  @override
  String get value => 'Valor';

  @override
  String get change => 'Mudança';

  @override
  String get trend => 'Tendência';

  @override
  String get productivityRate => 'Taxa de Produtividade';

  @override
  String get trendUp => 'Subiu';

  @override
  String get trendDown => 'Desceu';

  @override
  String get trendExcellent => 'Excelente';

  @override
  String get trendGood => 'Bom';

  @override
  String get trendNeedsImprovement => 'Precisa Melhorar';

  @override
  String get trendActive => 'Ativo';

  @override
  String get trendNone => 'Nenhum';

  @override
  String get trendTop => 'Top';

  @override
  String get category => 'Categoria';

  @override
  String get percentage => 'Porcentagem';

  @override
  String get visual => 'Visual';

  @override
  String get statistics => 'ESTATÍSTICAS';

  @override
  String get averageDaily => 'Média Diária';

  @override
  String get highestDay => 'Dia Mais Alto';

  @override
  String get lowestDay => 'Dia Mais Baixo';

  @override
  String get day => 'Dia';

  @override
  String get applicationUsageDetails => 'DETALHES DE USO DE APLICATIVOS';

  @override
  String get totalApps => 'Total de Apps:';

  @override
  String get productiveApps => 'Apps Produtivos:';

  @override
  String get rank => 'Posição';

  @override
  String get application => 'Aplicativo';

  @override
  String get time => 'Tempo';

  @override
  String get percentOfTotal => '% do Total';

  @override
  String get type => 'Tipo';

  @override
  String get usageLevel => 'Nível de Uso';

  @override
  String get leisure => 'Lazer';

  @override
  String get usageLevelVeryHigh => 'Muito Alto ||||||||';

  @override
  String get usageLevelHigh => 'Alto ||||||';

  @override
  String get usageLevelMedium => 'Médio ||||';

  @override
  String get usageLevelLow => 'Baixo ||';

  @override
  String get keyInsightsTitle => 'PRINCIPAIS INSIGHTS E RECOMENDAÇÕES';

  @override
  String get personalizedRecommendations => 'RECOMENDAÇÕES PERSONALIZADAS';

  @override
  String insightHighDailyUsage(String hours) {
    return 'Alto Uso Diário: Você está usando em média $hours horas por dia de tempo de tela';
  }

  @override
  String insightLowDailyUsage(String hours) {
    return 'Baixo Uso Diário: Você está usando em média $hours horas por dia - ótimo equilíbrio!';
  }

  @override
  String insightModerateUsage(String hours) {
    return 'Uso Moderado: Média de $hours horas por dia de tempo de tela';
  }

  @override
  String insightExcellentProductivity(String percentage) {
    return 'Produtividade Excelente: $percentage% do seu tempo de tela é trabalho produtivo!';
  }

  @override
  String insightGoodProductivity(String percentage) {
    return 'Boa Produtividade: $percentage% do seu tempo de tela é produtivo';
  }

  @override
  String insightLowProductivity(String percentage) {
    return 'Alerta de Baixa Produtividade: Apenas $percentage% do tempo de tela é produtivo';
  }

  @override
  String insightFocusSessions(int count, String avgPerDay) {
    return 'Sessões de Foco: Completou $count sessões ($avgPerDay por dia em média)';
  }

  @override
  String insightGreatFocusHabit(int count) {
    return 'Ótimo Hábito de Foco: Você construiu uma incrível rotina de foco com $count sessões completadas!';
  }

  @override
  String get insightNoFocusSessions =>
      'Sem Sessões de Foco: Considere usar o modo foco para aumentar sua produtividade';

  @override
  String insightScreenTimeTrend(String direction, String percentage) {
    return 'Tendência de Tempo de Tela: Seu uso $direction $percentage% comparado ao período anterior';
  }

  @override
  String insightProductiveTimeTrend(String direction, String percentage) {
    return 'Tendência de Tempo Produtivo: Seu tempo produtivo $direction $percentage% comparado ao período anterior';
  }

  @override
  String get directionIncreased => 'aumentou';

  @override
  String get directionDecreased => 'diminuiu';

  @override
  String insightTopCategory(String category, String percentage) {
    return 'Categoria Principal: $category domina com $percentage% do seu tempo total';
  }

  @override
  String insightMostUsedApp(
      String appName, String percentage, String duration) {
    return 'App Mais Usado: $appName representa $percentage% do seu tempo ($duration)';
  }

  @override
  String insightUsageVaries(String highDay, String multiplier, String lowDay) {
    return 'O Uso Varia Significativamente: $highDay teve ${multiplier}x mais uso que $lowDay';
  }

  @override
  String get insightNoInsights => 'Nenhum insight significativo disponível';

  @override
  String get recScheduleFocusSessions =>
      'Tente agendar mais sessões de foco ao longo do dia para aumentar a produtividade';

  @override
  String get recSetAppLimits =>
      'Considere definir limites em aplicativos de lazer';

  @override
  String get recAimForFocusSessions =>
      'Mire em pelo menos 1-2 sessões de foco por dia para construir um hábito consistente';

  @override
  String get recTakeBreaks =>
      'Seu tempo de tela diário é bastante alto. Tente fazer pausas regulares usando a regra 20-20-20';

  @override
  String get recSetDailyGoals =>
      'Considere definir metas diárias de tempo de tela para reduzir gradualmente o uso';

  @override
  String get recBalanceEntertainment =>
      'Apps de entretenimento ocupam grande parte do seu tempo. Considere equilibrar com atividades mais produtivas';

  @override
  String get recReviewUsagePatterns =>
      'Seu tempo de tela aumentou significativamente. Revise seus padrões de uso e estabeleça limites';

  @override
  String get recScheduleFocusedWork =>
      'Seu tempo produtivo diminuiu. Tente agendar blocos de trabalho focado no seu calendário';

  @override
  String get recKeepUpGreatWork =>
      'Continue assim! Seus hábitos de tempo de tela parecem saudáveis';

  @override
  String get recContinueFocusSessions =>
      'Continue usando sessões de foco para manter a produtividade';

  @override
  String get sheetSummary => 'Resumo';

  @override
  String get sheetDailyBreakdown => 'Detalhamento Diário';

  @override
  String get sheetApps => 'Apps';

  @override
  String get sheetInsights => 'Insights';

  @override
  String get statusHeader => 'Status';

  @override
  String workSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessões de trabalho',
      one: '$count sessão de trabalho',
    );
    return '$_temp0';
  }

  @override
  String get complete => 'Concluído';

  @override
  String get inProgress => 'Em andamento';

  @override
  String get workTime => 'Tempo de trabalho';

  @override
  String get breakTime => 'Tempo de pausa';

  @override
  String get phasesCompleted => 'Fases concluídas';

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
      other: '$count sessões',
      one: '$count sessão',
    );
    return '$_temp0';
  }

  @override
  String get workPhases => 'Fases de trabalho';

  @override
  String get averageLength => 'Duração média';

  @override
  String get mostProductive => 'Mais produtivo';

  @override
  String get work => 'Trabalho';

  @override
  String get breaks => 'Pausas';

  @override
  String get none => 'Nenhum';

  @override
  String minuteShortFormat(String minutes) {
    return '${minutes}m';
  }

  @override
  String get importTheme => 'Importar tema';

  @override
  String get exportTheme => 'Exportar tema';

  @override
  String get import => 'Importar';

  @override
  String get export => 'Exportar';

  @override
  String get chooseExportMethod => 'Escolha como exportar seu tema:';

  @override
  String get saveAsFile => 'Salvar como arquivo';

  @override
  String get saveThemeAsJSONFile =>
      'Salvar o tema como arquivo JSON no seu dispositivo';

  @override
  String get copyToClipboard => 'Copiar para a área de transferência';

  @override
  String get copyThemeJSONToClipboard =>
      'Copiar dados do tema para a área de transferência';

  @override
  String get share => 'Compartilhar';

  @override
  String get shareThemeViaSystemSheet =>
      'Compartilhar tema usando a folha de compartilhamento do sistema';

  @override
  String get chooseImportMethod => 'Escolha como importar um tema:';

  @override
  String get loadFromFile => 'Carregar de arquivo';

  @override
  String get selectJSONFileFromDevice =>
      'Selecione um arquivo JSON de tema do seu dispositivo';

  @override
  String get pasteFromClipboard => 'Colar da área de transferência';

  @override
  String get importFromClipboardJSON =>
      'Importar tema dos dados JSON da área de transferência';

  @override
  String get importFromFile => 'Importar tema de um arquivo';

  @override
  String get clipboardImportTitle => 'Importar da Área de Transferência';

  @override
  String get clipboardImportDescription =>
      'Cole ou edite os dados JSON do tema abaixo:';

  @override
  String get clipboardImportPlaceholder => 'Cole o JSON do tema aqui...';

  @override
  String clipboardImportErrorLoadFailed(String error) {
    return 'Falha ao carregar a área de transferência: $error';
  }

  @override
  String get clipboardImportErrorNotJsonObject => 'Esperava-se um objeto JSON';

  @override
  String clipboardImportErrorMissingField(String field) {
    return 'Campo obrigatório ausente: $field';
  }

  @override
  String get clipboardImportErrorInvalidJson => 'Formato JSON inválido';

  @override
  String get clipboardImportValidData => 'Dados do tema válidos';

  @override
  String get themeCreatedSuccessfully => 'Tema criado com sucesso!';

  @override
  String get themeUpdatedSuccessfully => 'Tema atualizado com sucesso!';

  @override
  String get themeDeletedSuccessfully => 'Tema excluído com sucesso!';

  @override
  String get themeExportedSuccessfully => 'Tema exportado com sucesso!';

  @override
  String get themeCopiedToClipboard =>
      'Tema copiado para a área de transferência!';

  @override
  String themeImportedSuccessfully(String themeName) {
    return 'Tema \"$themeName\" importado com sucesso!';
  }

  @override
  String get noThemeDataFound => 'Nenhum dado de tema encontrado';

  @override
  String get invalidThemeFormat =>
      'Formato de tema inválido. Por favor, verifique os dados JSON.';

  @override
  String get trackingModeTitle => 'Modo de Rastreamento';

  @override
  String get trackingModeDescription =>
      'Escolha como o uso do aplicativo é rastreado';

  @override
  String get trackingModePolling => 'Padrão (Baixo Consumo)';

  @override
  String get trackingModePrecise => 'Preciso (Alta Precisão)';

  @override
  String get trackingModePollingHint =>
      'Verifica a cada minuto - menor uso de recursos';

  @override
  String get trackingModePreciseHint =>
      'Rastreamento em tempo real - maior precisão, mais recursos';

  @override
  String get trackingModeChangeError =>
      'Falha ao alterar o modo de rastreamento. Por favor, tente novamente.';

  @override
  String get errorTitle => 'Erro';

  @override
  String get monitorKeyboardTitle => 'Monitorar Teclado';

  @override
  String get monitorKeyboardDescription =>
      'Rastrear atividade do teclado para detectar presença do usuário';

  @override
  String get changelogWhatsNew => 'Novidades';

  @override
  String changelogReleasedOn(String date) {
    return 'Lançado em $date';
  }

  @override
  String get changelogNoContent =>
      'Nenhum registro de alterações disponível para esta versão.';

  @override
  String get changelogUnableToLoad =>
      'Não foi possível carregar o registro de alterações';

  @override
  String get changelogErrorDescription =>
      'Não foi possível recuperar o registro de alterações desta versão. Verifique sua conexão com a internet ou visite a página de lançamentos do GitHub.';

  @override
  String get allTracking => 'Todos os apps';

  @override
  String get notTracking => 'Não monitorados';

  @override
  String get allVisibility => 'Todos';

  @override
  String get visible => 'Visíveis';

  @override
  String get hidden => 'Ocultos';

  @override
  String get todaysLimitUsage => 'Uso do limite de hoje';

  @override
  String get thisWeekAtAGlance => 'Resumo desta semana';

  @override
  String get hourlyActivityHeatmap => 'Mapa de calor de atividade por hora';

  @override
  String get productivityScore => 'Pontuação de produtividade';

  @override
  String get streaks => 'Sequências';

  @override
  String get weekOverWeek => 'Semana a semana';

  @override
  String get sameAsLastWeek => 'Igual à semana passada';

  @override
  String moreUsageThanLastWeek(String percent) {
    return '$percent% a mais que a semana passada';
  }

  @override
  String lessUsageThanLastWeek(String percent) {
    return '$percent% a menos que a semana passada';
  }

  @override
  String limitExceededBy(String duration) {
    return 'Limite excedido em $duration';
  }

  @override
  String timeRemaining(String duration) {
    return '$duration restante';
  }

  @override
  String get totalSessions => 'Total de sessões';

  @override
  String get avgSession => 'Sessão média';

  @override
  String get mostActive => 'Mais ativo';

  @override
  String get peakUsage => 'Pico de uso';

  @override
  String get dailyAverage => 'Média diária';

  @override
  String get daysUsedInARow => 'Dias de uso consecutivos';

  @override
  String get daysSingular => 'dia';

  @override
  String get daysPlural => 'dias';

  @override
  String get daysOverLimitInARow => 'Dias consecutivos acima do limite';

  @override
  String get withinLimitAllWeek => 'Dentro do limite a semana toda';

  @override
  String get productivityScoreGreat => 'Ótimo';

  @override
  String get productivityScoreModerate => 'Moderado';

  @override
  String get productivityScoreNeedsAttention => 'Precisa de atenção';

  @override
  String get productiveAppMotivation => 'App produtivo — continue assim';

  @override
  String get nonProductiveAppSuggestion =>
      'Não produtivo — considere reduzir o uso';

  @override
  String get legendUsage => 'Uso';

  @override
  String get legendAverage => 'Média';

  @override
  String get legendLimit => 'Limite';

  @override
  String get chartPeak => 'Pico';

  @override
  String overLimitBy(String duration) {
    return '+$duration acima do limite';
  }

  @override
  String get noData => 'Sem dados';

  @override
  String get yesterday => 'Ontem';

  @override
  String get changelog => 'Registro de alterações';

  @override
  String get exportingLabel => 'Exportando...';

  @override
  String get exportExcelLabel => 'Exportar Excel';

  @override
  String get dailyResetTimeTitle => 'Hora de reinício diário';

  @override
  String get dailyResetTimeDescription =>
      'Defina a hora em que o contador de tempo de ecrã se reinicia para um novo dia.';

  @override
  String narrativeTodaySpent(String timeStr) {
    return 'Hoje você passou $timeStr no computador.';
  }

  @override
  String narrativeMostFocused(String start, String end) {
    return 'Seu período de maior foco foi $start – $end.';
  }

  @override
  String narrativeFocusSessions(
      int focusSessions, int focusSessionsCount, int fsMinutes) {
    String _temp0 = intl.Intl.pluralLogic(
      focusSessionsCount,
      locale: localeName,
      other: 'sessões',
      one: 'sessão',
    );
    return 'Você concluiu $focusSessions $_temp0 de foco totalizando ${fsMinutes}m.';
  }

  @override
  String narrativeCheckedAppShort(String topAppName, int topAppOpenCount) {
    return 'Você verificou o $topAppName $topAppOpenCount vezes, mas manteve visitas curtas.';
  }

  @override
  String narrativeCheckedAppLong(
      String topAppName, int topAppOpenCount, int topAppOpenCountPlural) {
    String _temp0 = intl.Intl.pluralLogic(
      topAppOpenCountPlural,
      locale: localeName,
      other: 'sessões',
      one: 'sessão',
    );
    return 'A maior parte do seu tempo no $topAppName foi em apenas $topAppOpenCount $_temp0.';
  }

  @override
  String get narrativeToneSolid => 'Dia sólido.';

  @override
  String get narrativeToneDecent => 'Progresso decente.';

  @override
  String get narrativeToneLight => 'Dia leve — nada de errado com isso.';

  @override
  String get narrativeToneImprove => 'Espaço para melhorar amanhã.';

  @override
  String get habitDnaTitle => 'Seu DNA de Hábitos';

  @override
  String habitDnaAnalyzed(int daysAnalyzed) {
    return '${daysAnalyzed}d analisados';
  }

  @override
  String get habitDnaChronotype => 'Cronotipo';

  @override
  String get habitDnaWorkStyle => 'Estilo de Trabalho';

  @override
  String get habitDnaPeakFocus => 'Pico de Foco';

  @override
  String get habitDnaAvgSession => 'Sessão Média';

  @override
  String get habitDnaBestDay => 'Melhor Dia';

  @override
  String get habitDnaRoughDay => 'Dia Difícil';

  @override
  String habitDnaKryptonite(String appName) {
    return 'Principal distração: $appName';
  }

  @override
  String get chronotypeMorning => 'Pessoa Matinal';

  @override
  String get chronotypeAfternoon => 'Pico à Tarde';

  @override
  String get chronotypeNight => 'Coruja Noturna';

  @override
  String get chronotypeMixed => 'Misto';

  @override
  String get workStyleDeep => 'Foco Profundo';

  @override
  String get workStyleSwitcher => 'Alternador de Tarefas';

  @override
  String get workStyleBalanced => 'Equilibrado';

  @override
  String timeFormatAm(int hour) {
    return '$hour AM';
  }

  @override
  String timeFormatPm(int hour) {
    return '$hour PM';
  }

  @override
  String get timeFormatMidnight => 'Meia-noite';

  @override
  String get timeFormatNoon => 'Meio-dia';

  @override
  String get weeklyStoryTitle => 'Esta Semana';

  @override
  String weeklyStoryWeekNumber(int weekNumber) {
    return 'Semana $weekNumber';
  }

  @override
  String weeklyStoryHeadline(int weekNumber, String timeStr) {
    return 'Semana $weekNumber — $timeStr na tela até agora.';
  }

  @override
  String weeklyStoryReclaimed(String diff) {
    return 'Você recuperou $diff em comparação com a Semana 1.';
  }

  @override
  String weeklyStoryUp(String diff) {
    return 'O tempo de tela aumentou $diff desde a Semana 1.';
  }

  @override
  String weeklyStoryImprovementArea(String timeLabel, String worstCat) {
    return 'Ainda trabalhando em: $timeLabel em $worstCat.';
  }

  @override
  String get weekdayNameMonday => 'Segunda-feira';

  @override
  String get weekdayNameTuesday => 'Terça-feira';

  @override
  String get weekdayNameWednesday => 'Quarta-feira';

  @override
  String get weekdayNameThursday => 'Quinta-feira';

  @override
  String get weekdayNameFriday => 'Sexta-feira';

  @override
  String get weekdayNameSaturday => 'Sábado';

  @override
  String get weekdayNameSunday => 'Domingo';

  @override
  String get weekdayNameUnknown => 'aquele dia';

  @override
  String get browserTitle => 'Navegador';

  @override
  String get browserWebsiteTracking => 'Rastreamento de sites';

  @override
  String get browserSubtitle => 'Acompanhe e gerencie o uso dos seus sites';

  @override
  String get browserToday => 'Hoje';

  @override
  String get browserSites => 'Sites';

  @override
  String get browserSevenDayActivity => 'Atividade de 7 Dias';

  @override
  String get browserExtensionSettings => 'Configurações da Extensão';

  @override
  String get browserSyncing => 'Sincronizando';

  @override
  String get browserTabOverview => 'Visão Geral';

  @override
  String get browserTabWebsites => 'Sites';

  @override
  String get browserTabCategories => 'Categorias';

  @override
  String get browserTabLimits => 'Limites';

  @override
  String get browserTabHistory => 'Histórico';

  @override
  String get browserHistoryTitle => 'Visão Geral Semanal';

  @override
  String get browserHistorySubtitle =>
      'Seu tempo de navegação nos últimos 7 dias';

  @override
  String get browserHistoryNoData => 'Nenhum dado de navegação ainda';

  @override
  String get browserHistoryAvgPerDay => 'Média / dia';

  @override
  String get browserHistoryPeakDay => 'Dia de pico';

  @override
  String get browserHistoryTotalWeek => 'Total esta semana';

  @override
  String get browserHistoryTopSites => 'Sites mais acessados esta semana';

  @override
  String get browserTodayWebTime => 'Tempo na Web Hoje';

  @override
  String get browserSitesVisited => 'Sites Visitados';

  @override
  String get browserPageVisits => 'Visitas a Páginas';

  @override
  String get browserTopSitesToday => 'Sites Mais Acessados Hoje';

  @override
  String get browserViewAll => 'Ver todos →';

  @override
  String get browserNoWebActivityTitle => 'Nenhuma atividade na web hoje ainda';

  @override
  String get browserNoActivityWebSubtitle =>
      'Navegue na web para começar a rastrear seu tempo';

  @override
  String get browserNoActivityDesktopSubtitle =>
      'Instale a extensão do navegador para começar a rastrear';

  @override
  String get browserNoCategoriesTitle => 'Nenhuma categoria ainda';

  @override
  String get browserNoCategoriesSubtitle =>
      'As categorias aparecem assim que os sites forem rastreados';

  @override
  String get browserByCategory => 'Por Categoria';

  @override
  String browserVisitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count visitas',
      one: '1 visita',
    );
    return '$_temp0';
  }

  @override
  String get browserSearchPlaceholder => 'Pesquisar site ou domínio…';

  @override
  String get browserFilterAllTracking => 'Todos os Rastreamentos';

  @override
  String get browserFilterTracked => 'Rastreado';

  @override
  String get browserFilterUntracked => 'Não Rastreado';

  @override
  String get browserFilterAllTypes => 'Todos os Tipos';

  @override
  String get browserFilterUnproductive => 'Improdutivo';

  @override
  String browserWebsiteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sites',
      one: '1 site',
    );
    return '$_temp0';
  }

  @override
  String get browserColumnDomain => 'Domínio';

  @override
  String get browserColumnTimeToday => 'Tempo Hoje';

  @override
  String get browserColumnVisits => 'Visitas';

  @override
  String get browserColumnTracking => 'Rastreamento';

  @override
  String get browserNoWebsitesTitle => 'Nenhum site encontrado';

  @override
  String get browserNoWebsitesWebSubtitle =>
      'Navegue na web — seus sites aparecerão aqui.';

  @override
  String get browserNoWebsitesDesktopSubtitle =>
      'Tente ajustar os filtros ou aguarde a\nextensão sincronizar alguns dados.';

  @override
  String get browserTimeDistribution => 'Distribuição de Tempo';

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
  String get browserActiveLimits => 'Limites Ativos';

  @override
  String browserActiveLimitsSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sites com limites diários',
      one: '1 site com limite diário',
    );
    return '$_temp0';
  }

  @override
  String get browserNoLimitsTitle => 'Nenhum limite definido';

  @override
  String get browserNoLimitsSubtitle =>
      'Defina limites de tempo diários abaixo';

  @override
  String get browserAllWebsites => 'Todos os Sites';

  @override
  String get browserAllWebsitesSubtitle =>
      'Toque em um site para definir ou alterar seu limite diário';

  @override
  String get browserAllSitesHaveLimits => 'Todos os sites têm limites';

  @override
  String browserShowMoreSites(int count, int remaining) {
    return 'Mostrar mais $count ($remaining restantes)';
  }

  @override
  String get browserNoWebsitesTrackedTitle => 'Nenhum site rastreado ainda';

  @override
  String get browserNoWebsitesTrackedWebSubtitle =>
      'Navegue na web para ver seus sites aqui';

  @override
  String get browserNoWebsitesTrackedDesktopSubtitle =>
      'Instale a extensão e navegue para começar';

  @override
  String browserDailyLimitDialog(String domain) {
    return 'Limite Diário – $domain';
  }

  @override
  String get browserDailyLimitDialogDesc =>
      'Defina por quanto tempo você pode visitar este site por dia.';

  @override
  String get browserHours => 'Horas';

  @override
  String get browserRemoveLimit => 'Remover Limite';

  @override
  String browserTimeUsed(String time) {
    return '$time usado';
  }

  @override
  String get browserSetLimit => 'Definir limite';

  @override
  String get browserExtensionMode => 'Modo de Extensão';

  @override
  String get browserDesktopAppUrl => 'URL do App Desktop';

  @override
  String get browserDesktopAppUrlDesc =>
      'A URL onde o app desktop do Scolect está executando seu servidor local.';

  @override
  String get browserAbout => 'Sobre';

  @override
  String get browserAboutExtension => 'Extensão';

  @override
  String get browserAboutExtensionValue => 'Scolect – Web Time Tracker';

  @override
  String get browserAboutVersion => 'Versão';

  @override
  String get browserAboutStorage => 'Armazenamento';

  @override
  String get browserAboutStorageValue => 'chrome.storage.local';

  @override
  String get browserAboutHistory => 'Histórico';

  @override
  String get browserAboutHistoryValue => 'Últimos 30 dias retidos';

  @override
  String get browserConnectedBrowsers => 'Navegadores conectados';

  @override
  String get browserConnectedBrowsersDesc =>
      'Navegadores que sincronizaram dados de sites com este app de desktop. Renomeie-os para referência ou remova os que não usa mais.';

  @override
  String get browserConnectedBrowsersEmpty =>
      'Nenhum navegador conectado ainda.';

  @override
  String get browserSourceAllBrowsers => 'Todos os navegadores';

  @override
  String browserSourceDefaultName(int index) {
    return 'Navegador $index';
  }

  @override
  String get browserSourceLastSeen => 'Visto pela última vez';

  @override
  String browserSourceLastSeenDaysAgo(int days) {
    return 'há $days dias';
  }

  @override
  String get browserRenameDialogTitle => 'Renomear navegador';

  @override
  String get browserSourcePingTooltip => 'Localizar / Fazer ping ao navegador';

  @override
  String browserSourcePingSent(String name) {
    return 'Ping enviado para $name';
  }

  @override
  String get browserSourceRemoveTitle => 'Remover navegador?';

  @override
  String browserSourceRemoveConfirm(String name) {
    return 'Remover \"$name\" dos seus navegadores conectados? O histórico de uso será mantido, mas ele precisará se reconectar para sincronizar novamente.';
  }

  @override
  String get browserLimitsScopeTitle => 'Âmbito dos limites de sites';

  @override
  String get browserLimitsScopeSubtitle =>
      'Escolha se os limites de sites e o rastreamento se aplicam por perfil de navegador ou globalmente em todos os navegadores.';

  @override
  String get browserLimitsScopeScoped => 'Por perfil de navegador (específico)';

  @override
  String get browserLimitsScopeScopedDesc =>
      'Os limites aplicam-se apenas ao perfil de navegador específico onde foram configurados.';

  @override
  String get browserLimitsScopeGlobal => 'Global (entre navegadores)';

  @override
  String get browserLimitsScopeGlobalDesc =>
      'Os limites aplicam-se a todos os navegadores conectados em conjunto.';

  @override
  String get browserSourceRemoveAction => 'Remover';

  @override
  String get browserDangerZone => 'Zona de Perigo';

  @override
  String get browserClearDataTitle => 'Limpar Todos os Dados de Sites';

  @override
  String get browserClearDataDesc =>
      'Exclui permanentemente todo o histórico de sites rastreados. Isso não pode ser desfeito.';

  @override
  String get browserClearDataButton => 'Limpar Dados';

  @override
  String get browserAreYouSure => 'Tem certeza?';

  @override
  String get browserYesDelete => 'Sim, Excluir';

  @override
  String get browserDesktopUrlSaved => 'URL do desktop salva';

  @override
  String get browserDataCleared => 'Todos os dados de sites foram limpos';

  @override
  String get browserTrackingActive => 'Rastreamento Ativo';

  @override
  String get browserTrackingActiveDesc =>
      'Sua atividade no navegador está sendo rastreada e\nsincronizada com o app desktop do Scolect.';

  @override
  String get browserConnectedToDesktop => 'Conectado ao Scolect Desktop';

  @override
  String get browserDesktopNotReachable => 'Scolect Desktop inacessível';

  @override
  String get browserRefreshSyncStatus => 'Atualizar status de sincronização';

  @override
  String get browserSwitchToStandalone => 'Mudar para modo Standalone →';

  @override
  String get browserSetupTitle => 'Conectar Extensão do Navegador';

  @override
  String get browserSetupSubtitle =>
      'Ative o servidor local para que a extensão do navegador Scolect possa sincronizar sua atividade web com o aplicativo desktop.';

  @override
  String get browserSetupEnableServer => 'Ativar Servidor da Extensão';

  @override
  String browserSetupServerRunning(int port) {
    return 'Servidor em execução · porta $port';
  }

  @override
  String get browserSetupServerOff => 'Servidor desativado';

  @override
  String get browserSetupStep1 => 'Ative o servidor usando o botão acima';

  @override
  String get browserSetupStep2 =>
      'Instale a extensão do Scolect no seu navegador';

  @override
  String get browserSetupStep3 => 'Abra o navegador e acesse qualquer site';

  @override
  String get browserSetupStep4 =>
      'A atividade web aparecerá aqui automaticamente';

  @override
  String get browserSetupHowTo => 'Como começar';

  @override
  String get browserSetupServerActive => 'Servidor Ativo';

  @override
  String get browserSetupServerActiveDesc =>
      'Sua extensão do navegador agora pode conectar e sincronizar dados.';

  @override
  String get browserSyncedJustNow => 'Sincronizado agora mesmo';

  @override
  String browserSyncedMinutesAgo(int minutes) {
    return 'Sincronizado há $minutes min';
  }

  @override
  String browserSyncedHoursAgo(int hours) {
    return 'Sincronizado há $hours h';
  }

  @override
  String get browserNeverSynced => 'Ainda não sincronizado';

  @override
  String get browserSyncStalled =>
      'Sincronização parada — verifique a extensão';

  @override
  String get browserServerPort => 'Porta do Servidor';

  @override
  String get browserServerPortDesc =>
      'Porta em que o servidor local escuta. Mude se a porta 46000 já estiver em uso.';

  @override
  String get browserServerPortSaved =>
      'Porta atualizada — extensão reconectando';

  @override
  String get browserServerPortInvalid => 'Insira uma porta entre 1024 e 65535';

  @override
  String get browserServerBindFailed =>
      'Não foi possível iniciar o servidor — esta porta já pode estar em uso';

  @override
  String get browserDisableServer => 'Desativar Servidor da Extensão';

  @override
  String get browserDesktopClearDataTitle => 'Excluir Dados do Navegador';

  @override
  String get browserDesktopClearDataDescription =>
      'Exclui todo o histórico de uso de sites e configurações sincronizadas da extensão do navegador. Seus dados de rastreamento de aplicativos nativos não serão afetados.';

  @override
  String get browserDesktopClearDataButtonLabel => 'Excluir Dados do Navegador';

  @override
  String get browserDesktopClearDataDialogTitle =>
      'Excluir Dados do Navegador?';

  @override
  String get browserDesktopClearDataDialogContent =>
      'Isso excluirá permanentemente todo o histórico de uso de sites e configurações de sites sincronizadas da extensão do navegador. Seus dados de rastreamento de aplicativos nativos não serão afetados. Você não poderá recuperar esses dados. Deseja continuar?';

  @override
  String get browserEditSiteName => 'Editar nome de exibição';

  @override
  String get browserSiteNameHint => 'Nome de exibição (ex. YouTube)';

  @override
  String get browserNoDataYet => 'Nenhum dado ainda';

  @override
  String get browserNoProductiveSites => 'Nenhum site produtivo registrado';

  @override
  String get browserDays => 'dias';

  @override
  String browserProductivePercent(int percent) {
    return '$percent% Produtivo';
  }

  @override
  String browserLimitsBadge(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Limites',
      one: '1 Limite',
    );
    return '$_temp0';
  }

  @override
  String get browserTopFocus => 'Foco Principal';

  @override
  String get browserLimitsHealth => 'Saúde dos Limites';

  @override
  String get browserAllRespected => 'Todos respeitados';

  @override
  String browserLimitsExceeded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count excedidos',
      one: '1 excedido',
    );
    return '$_temp0';
  }

  @override
  String browserLimitsActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count limites ativos',
      one: '1 limite ativo',
    );
    return '$_temp0';
  }

  @override
  String get browserCategoryShare => 'Divisão por Categoria';

  @override
  String get browserProductiveTime => 'Tempo Produtivo';

  @override
  String get browserColumnDailyLimit => 'Limite Diário';

  @override
  String get browserDistracting => 'Distrativo';

  @override
  String get browserClassification => 'Classificação';

  @override
  String get browserPageSessions => 'Sessões de página';

  @override
  String get browserTotalTimeToday => 'Tempo total hoje';

  @override
  String get browserOpenInBrowser => 'Abrir no Navegador';

  @override
  String get browserEditDailyLimit => 'Editar Limite';

  @override
  String get browserSetDailyLimit => 'Definir Limite Diário';

  @override
  String get browserRecommendedLimits => 'Limites Recomendados';

  @override
  String get browserRecommendedLimitsDesc =>
      'Alto uso detectado hoje nestes sites sem limites';

  @override
  String get browserSetOneHourLimit => 'Definir Limite de 1h';

  @override
  String get browserCustom => 'Personalizado';

  @override
  String get browserPeriodTotal => 'Total do Período';

  @override
  String get browserActiveDays => 'Dias Ativos';

  @override
  String get browserDayInspector => 'Inspetor de Dias';

  @override
  String get browserDayInspectorPrompt =>
      'Clique em qualquer barra do gráfico para inspecionar os sites mais visitados naquele dia.';

  @override
  String browserVsAverage(String percent) {
    return '$percent% vs média';
  }

  @override
  String browserTopSitesOnDate(String date) {
    return 'Principais sites em $date';
  }

  @override
  String get browserLast7Days => '7 Dias';

  @override
  String get browserLast14Days => '14 Dias';

  @override
  String get browserLast30Days => '30 Dias';

  @override
  String get browserLimitsExtensionInfo =>
      'Os limites do navegador são aplicados pela Extensão do Chrome';

  @override
  String get browserLimitsExtensionInfoDesc =>
      'Quando o limite diário é atingido, a extensão bloqueia automaticamente o acesso a esse domínio no navegador.';

  @override
  String browserSevenDayTotalSummary(String time, int visits) {
    return 'Total em 7d: $time · $visits visitas';
  }

  @override
  String get browserAllSitesHaveLimitsSubtitle =>
      'Todos os sites rastreados atualmente têm limites ativos configurados.';

  @override
  String get browserActiveLimitsHealthSafe =>
      'Todos os limites estão dentro dos limites diários seguros.';

  @override
  String browserActiveLimitsHealthWarning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sites excederam seus limites diários!',
      one: '1 site excedeu o limite diário!',
    );
    return '$_temp0';
  }

  @override
  String browserShareOfWeb(int percent) {
    return '$percent% da web';
  }

  @override
  String get browserLimitEnforced => 'Limite aplicado';

  @override
  String get browserClickToSetLimitPrompt => 'Clique para definir o limite';

  @override
  String get webExportDataDescription =>
      'Baixar todos os dados da extensão como um arquivo de backup JSON';

  @override
  String get webImportDataDescription =>
      'Restaurar os dados da extensão a partir de um arquivo JSON exportado anteriormente';

  @override
  String get webExportSuccessTitle => 'Exportação concluída com sucesso';

  @override
  String get webExportSuccessMessage =>
      'Seus dados foram baixados como um arquivo JSON.';

  @override
  String get webImportSuccessTitle => 'Importação concluída com sucesso';

  @override
  String webImportSuccessMessage(int count) {
    return '$count chaves de armazenamento restauradas.';
  }

  @override
  String get webImportConfirmTitle => 'Restaurar do backup?';

  @override
  String get webImportConfirmMessage =>
      'Isso substituirá os dados atuais da sua extensão pelo conteúdo do arquivo de backup. Os dados existentes para as chaves restauradas serão substituídos.';

  @override
  String get webImportConfirmButton => 'Restaurar';

  @override
  String get blockOverlayBadge => 'Scolect Tempo de Tela';

  @override
  String get blockOverlayTitle => 'Limite Diário Atingido';

  @override
  String get blockOverlayTimeSpent => 'Tempo usado';

  @override
  String get blockOverlayDailyLimit => 'Limite diário';

  @override
  String get blockOverlayVisitsToday => 'Visitas hoje';

  @override
  String get blockOverlayResetsIn => 'Reinicia em';

  @override
  String get blockOverlayGoBack => 'Voltar';

  @override
  String get blockOverlayOpenDashboard => 'Abrir Painel';

  @override
  String get blockOverlayUnblockToday => 'Desbloquear por hoje';

  @override
  String blockOverlayUnblockConfirmLabel(String siteName) {
    return 'Digite $siteName para desbloquear pelo resto do dia:';
  }

  @override
  String get blockOverlayUnblockButton => 'Desbloquear';

  @override
  String get blockOverlayFooter => 'Scolect · rastreador de tempo de tela';

  @override
  String get markAsPrivate => 'Privado';

  @override
  String get privateModeUnlockTitle => 'Desbloquear Modo Privado';

  @override
  String get privateModePasswordPlaceholder => 'Senha';

  @override
  String get privateModeConfirmPasswordPlaceholder => 'Confirmar senha';

  @override
  String get privateModeIncorrectPassword => 'Senha incorreta';

  @override
  String get privateModeUnlockAction => 'Desbloquear';

  @override
  String get privateModeShowAction => 'Mostrar itens privados';

  @override
  String get privateModeHideAction => 'Ocultar itens privados';

  @override
  String get privateModeLockHint =>
      'Clique com o botão direito para bloquear agora';

  @override
  String get privateModeShowOnlyDescription =>
      'Mostrar apenas aplicativos e sites marcados como privados, em vez de sua visualização cotidiana. Também disponível na barra de título.';

  @override
  String get privateModeSectionTitle => 'Modo Privado';

  @override
  String get privateModeSetPasswordTitle => 'Definir senha';

  @override
  String get privateModeChangePasswordTitle => 'Alterar senha';

  @override
  String get privateModePasswordDescription =>
      'Defina uma senha para ocultar aplicativos e sites marcados como privados até que sejam desbloqueados.';

  @override
  String get privateModeSetPasswordAction => 'Definir senha';

  @override
  String get privateModeChangePasswordAction => 'Alterar senha';

  @override
  String get privateModePasswordEmpty => 'A senha não pode ficar em branco';

  @override
  String get privateModePasswordMismatch => 'As senhas não coincidem';

  @override
  String get privateModeIncludeInTotalsTitle =>
      'Incluir itens privados nos totais';

  @override
  String get privateModeIncludeInTotalsDescription =>
      'Quando ativado, os aplicativos e sites privados continuam contando para os totais diários, mesmo enquanto estiverem ocultos.';

  @override
  String get privateModeSessionTimeoutTitle => 'Bloquear automaticamente após';

  @override
  String get privateModeSessionTimeoutDescription =>
      'O Modo Privado é bloqueado automaticamente após esta quantidade de minutos.';

  @override
  String get privateModeResetPasswordTitle => 'Redefinir senha';

  @override
  String get privateModeResetPasswordDescription =>
      'Limpa sua senha do Modo Privado. Os itens já marcados como privados permanecerão privados até que você defina uma nova senha — não há recuperação de senha.';

  @override
  String get privateModeResetPasswordAction => 'Redefinir senha';

  @override
  String get privateModeForgotPassword => 'Esqueceu a senha?';

  @override
  String get privateModeRecoveryTitle => 'Recuperar modo privado';

  @override
  String get privateModeRecoveryTabBackupCode => 'Código de backup';

  @override
  String get privateModeRecoveryTabSecurityQuestion => 'Pergunta de segurança';

  @override
  String get privateModeBackupCodePlaceholder => 'XXXX-XXXX-XXXX-XXXX';

  @override
  String get privateModeSecurityAnswerPlaceholder => 'Sua resposta';

  @override
  String get privateModeRecoveryIncorrect =>
      'Não correspondeu. Por favor, tente novamente.';

  @override
  String get privateModeRecoverySuccessTitle => 'Identidade verificada';

  @override
  String get privateModeRecoverySuccessDescription =>
      'Sua senha antiga foi removida. Defina uma nova senha para continuar — você também receberá um novo código de backup e pergunta de segurança.';

  @override
  String get privateModeSetupRecoveryTitle => 'Configurar recuperação';

  @override
  String get privateModeBackupCodeGeneratedTitle => 'Seu código de backup';

  @override
  String get privateModeBackupCodeWarning =>
      'Guarde este código num local seguro. Ele só será mostrado uma vez e precisará dele se esquecer a senha.';

  @override
  String get privateModeCopyBackupCode => 'Copiar';

  @override
  String get privateModeBackupCodeCopied => 'Código de backup copiado';

  @override
  String get privateModeDownloadBackupCode => 'Baixar';

  @override
  String get privateModeSecurityQuestionLabel => 'Pergunta de segurança';

  @override
  String get privateModeSecurityAnswerLabel => 'Sua resposta';

  @override
  String get privateModeSecurityQuestionCustomOption =>
      'Escrever minha própria pergunta…';

  @override
  String get privateModeChooseSecurityQuestion =>
      'Escolha uma pergunta de segurança';

  @override
  String get privateModeSecurityAnswerEmpty =>
      'A resposta não pode estar vazia';

  @override
  String get privateModeIveSavedThis => 'Guardei este código de backup';

  @override
  String get privateModeRecoveryOptionsTitle => 'Opções de recuperação';

  @override
  String get privateModeRecoveryOptionsDescription =>
      'Regenere seu código de backup e pergunta de segurança sem alterar sua senha.';

  @override
  String get privateModeRegenerateRecoveryAction => 'Regenerar';

  @override
  String get privateModeQuestionPetName =>
      'Qual era o nome do seu primeiro animal de estimação?';

  @override
  String get privateModeQuestionBirthCity => 'Em que cidade você nasceu?';

  @override
  String get privateModeQuestionFirstSchool =>
      'Qual era o nome da sua primeira escola?';

  @override
  String get privateModeQuestionMotherMaidenName =>
      'Qual é o nome de solteira da sua mãe?';

  @override
  String get privateModeQuestionFavoriteBook => 'Qual é o seu livro favorito?';

  @override
  String get privateModeNotSetUpDescription =>
      'Configure o modo privado nas Definições para manter aplicativos e sites confidenciais fora da sua visualização diária.';

  @override
  String get privateModeGoToSettingsAction => 'Ir para Definições';

  @override
  String get privateModeLockedDescription =>
      'Desbloqueie para ver seus aplicativos e sites privados.';

  @override
  String get privateModeUnlockedDescription =>
      'Aplicativos e sites que você marcou como privados.';

  @override
  String get privateModeNoItemsDescription =>
      'Nenhum aplicativo ou site privado rastreado ainda. Marque um item como privado nos detalhes para vê-lo aqui.';

  @override
  String get privateModeItemsCount => 'Itens privados';

  @override
  String get permissionBannerNotificationsDisabled =>
      'Notificações desativadas';

  @override
  String get permissionBannerSystemDesc =>
      'Ative as notificações nas Definições do sistema para receber alertas de sessões de foco.';

  @override
  String get permissionBannerOpenSystemSettings =>
      'Abrir Definições do sistema';

  @override
  String get permissionBannerAppDesc =>
      'Ative as notificações nas definições da aplicação para receber alertas de sessões de foco.';

  @override
  String get permissionBannerFocusDisabled =>
      'Notificações de foco desativadas';

  @override
  String get permissionBannerFocusDesc =>
      'Ative as notificações do modo de foco nas definições para receber alertas de sessão.';

  @override
  String get topWebsites => 'Principais sites';

  @override
  String get noWebsitesTrackedYet => 'Nenhum site rastreado ainda';

  @override
  String get browserDetailBlockedTooltip =>
      'Limite diário atingido – o site está bloqueado';

  @override
  String get browserDetailTimeToday => 'Tempo hoje';

  @override
  String get browserDetailVisitsToday => 'Visitas hoje';

  @override
  String get browserDetailDailyLimit => 'Limite diário';

  @override
  String get browserChartLegendTime => 'Tempo';

  @override
  String get browserChartLegendVisits => 'Visitas';

  @override
  String get blockingBehaviorTitle => 'Comportamento de bloqueio';

  @override
  String get blockingBehaviorNotificationOnlyTitle => 'Apenas notificação';

  @override
  String get blockingBehaviorNotificationOnlySubtitle =>
      'Avisa quando um limite é atingido, sem qualquer outra ação.';

  @override
  String get blockingBehaviorSoftBlockTitle => 'Bloqueio suave';

  @override
  String get blockingBehaviorSoftBlockSubtitle =>
      'Traga o Scolect para a frente com opções para minimizar, sair, adiar ou desbloquear o aplicativo.';

  @override
  String get blockingBehaviorHardBlockTitle => 'Bloqueio rigoroso';

  @override
  String get blockingBehaviorHardBlockSubtitle =>
      'Igual ao bloqueio suave, e também oculta imediatamente a aplicação do seu ecrã.';

  @override
  String get blockingBehaviorNudgeNote =>
      'Nota: O bloqueio é um lembrete, não um bloqueio total. Ainda pode reabrir a aplicação a partir da Dock ou da barra de tarefas.';

  @override
  String get aboutUpdateChecking => 'A verificar...';

  @override
  String get aboutUpdateCheckButton => 'Procurar atualizações';

  @override
  String get aboutUpdateCheckingProgress => 'A procurar atualizações...';

  @override
  String get aboutUpdateUpToDate => 'Está atualizado';

  @override
  String get aboutUpdateFailed => 'Não foi possível procurar atualizações';

  @override
  String get aboutUpdateRetryPrompt =>
      'Toque em \"Procurar atualizações\" para tentar novamente';

  @override
  String get aboutUpdateScheduled => 'Verificação de atualizações agendada';

  @override
  String get updatePromptTitle => 'Atualização disponível';

  @override
  String updatePromptVersion(String version) {
    return 'O Scolect $version está pronto para instalar.';
  }

  @override
  String get updatePromptWhatsNew => 'Novidades';

  @override
  String get updatePromptUpdateNow => 'Atualizar agora';

  @override
  String get updatePromptLater => 'Mais tarde';

  @override
  String get updatePromptDontShowAgain =>
      'Não mostrar novamente até a próxima atualização';

  @override
  String get aboutOpenSettingsFailed =>
      'Falha ao abrir as Definições do sistema';

  @override
  String get onboardingWelcomeTitle => 'Bem-vindo ao Scolect';

  @override
  String get onboardingWelcomeDesc =>
      'Assuma o controlo do seu tempo. O Scolect funciona silenciosamente em segundo plano — registando cada aplicação, cada sessão, cada minuto.';

  @override
  String get onboardingEveryAppTitle => 'Cada aplicação, automaticamente';

  @override
  String get onboardingEveryAppDesc =>
      'O Scolect monitoriza a aplicação ativa e regista quanto tempo passa em cada uma — sem temporizadores para iniciar.';

  @override
  String get onboardingSeeTimeTitle => 'Veja para onde vai o seu tempo';

  @override
  String get onboardingSeeTimeDesc =>
      'Relatórios diários e semanais detalhados mostram as aplicações mais usadas, o tempo total de ecrã e as tendências de utilização.';

  @override
  String get onboardingSmartLimitsTitle => 'Limites e alertas inteligentes';

  @override
  String get onboardingSmartLimitsDesc =>
      'Defina limites diários por aplicação ou para o tempo total de ecrã. Receba notificações antes de atingir os limites.';

  @override
  String get onboardingDeepFocusTitle => 'Modo de foco profundo';

  @override
  String get onboardingDeepFocusDesc =>
      'Bloqueie aplicações que causam distração durante sessões Pomodoro. Intervalos personalizados e sons ambientes mantêm o seu foco.';

  @override
  String get onboardingTrackBrowserTitle =>
      'Monitorize também o tempo no navegador';

  @override
  String get onboardingTrackBrowserDesc =>
      'Instale a extensão gratuita para capturar o tempo em sites — não apenas em aplicações nativas. Visão completa num único painel.';

  @override
  String get onboardingAllSetTitle => 'Está tudo pronto';

  @override
  String get onboardingAllSetDesc =>
      'O Scolect está pronto a funcionar. Os seus dados ficam inteiramente no dispositivo — totalmente privados, nunca enviados para a nuvem.';

  @override
  String get onboardingGetStarted => 'Começar';

  @override
  String get onboardingNext => 'Seguinte';

  @override
  String get onboardingGoToDashboard => 'Ir para o painel';

  @override
  String get onboardingWorksInBrowserTitle =>
      'Funciona diretamente no seu navegador';

  @override
  String get onboardingWorksInBrowserDesc =>
      'Monitorize a atividade web automaticamente enquanto navega. Não requer aplicação de computador para começar.';

  @override
  String get onboardingUsageRightHereTitle => 'A sua utilização, aqui mesmo';

  @override
  String get onboardingUsageRightHereDesc =>
      'Consulte relatórios diários e semanais detalhados do tempo gasto em cada site com gráficos claros e intuitivos.';

  @override
  String get onboardingSyncWithDesktopTitle =>
      'Sincronizar com a aplicação de computador';

  @override
  String get onboardingSyncWithDesktopDesc =>
      'Ligue-se facilmente à aplicação Scolect para computador para obter análises combinadas de aplicações e sites.';

  @override
  String get onboarding100PrivateTitle => '100% privado';

  @override
  String get onboarding100PrivateDesc =>
      'Todos os dados de monitorização são guardados localmente no navegador e no seu computador. Nada é enviado para a nuvem.';

  @override
  String get onboardingBack => 'Voltar';

  @override
  String get onboardingSkip => 'Ignorar';

  @override
  String get extAccessSectionTitle => 'Acesso de Extensões do Navegador';

  @override
  String get extAccessRequireTitle => 'Exigir aprovação para navegadores';

  @override
  String get extAccessRequireDescription =>
      'Opcional. Quando ativado, cada extensão do navegador deve ser aprovada aqui antes de sincronizar, evitando que outros programas neste computador enviem dados para o Scolect. Versões anteriores não podem ser aprovadas e deixarão de sincronizar até serem atualizadas.';

  @override
  String get extAccessPendingTitle => 'Aguardando aprovação';

  @override
  String get extAccessPendingDescription =>
      'Estes navegadores solicitaram sincronização com o Scolect.';

  @override
  String get extAccessApprovedTitle => 'Navegadores aprovados';

  @override
  String get extAccessNoneApproved =>
      'Nenhum navegador aprovado ainda. Abra a extensão e ela aparecerá aqui.';

  @override
  String get extAccessApprove => 'Aprovar';

  @override
  String get extAccessDeny => 'Negar';

  @override
  String get extAccessRevoke => 'Revogar';

  @override
  String get extAccessUnknownBrowser => 'Navegador desconhecido';

  @override
  String get extAccessAllowDeniedAgain =>
      'Permitir que navegadores negados peçam novamente';

  @override
  String extAccessBlockedNotice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count tentativas não autorizadas de sincronização bloqueadas desde o início',
      one:
          '1 tentativa não autorizada de sincronização bloqueada desde o início',
    );
    return '$_temp0';
  }

  @override
  String get extAccessBannerTitle =>
      'Um navegador deseja sincronizar com o Scolect';

  @override
  String extAccessBannerBody(String name) {
    return '$name está aguardando sua aprovação.';
  }

  @override
  String get pfTitle => 'Filtros de Privacidade';

  @override
  String get pfDescription =>
      'Mantenha aplicativos e sites selecionados fora dos dados rastreados. As regras são expressões regulares correspondentes a nomes de aplicativos e domínios de sites. O histórico já gravado não é alterado.';

  @override
  String get pfAddRule => 'Adicionar regra';

  @override
  String get pfEditRule => 'Editar regra';

  @override
  String get pfNoRules => 'Nenhuma regra ainda.';

  @override
  String get pfPatternLabel => 'Padrão (expressão regular)';

  @override
  String get pfPatternHint => 'ex.: banco|cofre';

  @override
  String get pfAppliesTo => 'Aplica-se a';

  @override
  String get pfTargetApps => 'Aplicativos';

  @override
  String get pfTargetWebsites => 'Sites';

  @override
  String get pfTargetBoth => 'Aplicativos e sites';

  @override
  String get pfActionLabel => 'Ação';

  @override
  String get pfActionExclude => 'Não rastrear';

  @override
  String get pfActionRedact => 'Rastrear sob outro nome';

  @override
  String get pfReplacementLabel => 'Nome para registrar no lugar';

  @override
  String get pfReplacementHint => 'Ocultado';

  @override
  String get pfErrorEmpty => 'Insira um padrão.';

  @override
  String get pfErrorInvalid => 'Esta não é uma expressão regular válida.';

  @override
  String get pfErrorTooLong =>
      'O padrão é longo demais (máximo de 200 caracteres).';

  @override
  String get pfRuleSummaryExclude => 'Não rastreado';

  @override
  String pfRuleSummaryRedact(String name) {
    return 'Gravado como \"$name\"';
  }

  @override
  String get crTitle => 'Regras de Categoria';

  @override
  String get crDescription =>
      'Classifique aplicativos em categorias automaticamente. A primeira regra correspondente prevalece sobre a lista integrada. Os padrões são expressões regulares comparadas ao nome do aplicativo.';

  @override
  String get crCategoryLabel => 'Categoria';

  @override
  String get crCategoryHint => 'Escolha uma ou digite a sua';

  @override
  String get crErrorCategory => 'Escolha uma categoria.';

  @override
  String get crApplyExisting => 'Aplicar a aplicativos existentes';

  @override
  String crApplyResult(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aplicativos reclassificados',
      one: '1 aplicativo reclassificado',
      zero: 'Nenhum aplicativo precisou de alteração',
    );
    return '$_temp0';
  }

  @override
  String get crMoveUp => 'Mover para cima';

  @override
  String get crMoveDown => 'Mover para baixo';

  @override
  String get crHintTitle => 'Grande parte do seu tempo não está categorizada';

  @override
  String crHintBody(int percent, String apps) {
    return '$percent% dos últimos 7 dias estão em aplicativos sem categoria, principalmente $apps. Uma regra de categoria pode organizá-los para você.';
  }

  @override
  String get crHintAction => 'Adicionar uma regra';

  @override
  String get crHintDismiss => 'Descartar';

  @override
  String get wtSectionTitle => 'Títulos de Janela';

  @override
  String get wtToggleTitle => 'Gravar títulos de janela';

  @override
  String get wtToggleDescription =>
      'Lembra em quais janelas você passa tempo, como o título de um documento ou página, amostrado cerca de uma vez por minuto. Os títulos permanecem neste dispositivo, seguem seus filtros de privacidade e apenas os 15 mais longos por aplicativo por dia são mantidos. Desativado por padrão.';

  @override
  String get wtClearTitle => 'Excluir títulos armazenados';

  @override
  String get wtClearDescription =>
      'Remove todos os títulos de janela gravados. Seus totais de uso não são afetados.';

  @override
  String get wtClearAction => 'Excluir títulos';

  @override
  String wtCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Títulos removidos de $count registros',
      one: 'Títulos removidos de 1 registro',
      zero: 'Nenhum título armazenado encontrado',
    );
    return '$_temp0';
  }

  @override
  String get wtTopWindows => 'Principais janelas (últimos 7 dias)';

  @override
  String get wtOther => 'Outras janelas';

  @override
  String get insTitle => 'Insights';

  @override
  String get insTrendsTitle => 'Esta semana vs semana passada';

  @override
  String get insThisWeek => 'Esta semana';

  @override
  String get insLastWeek => 'Semana passada';

  @override
  String get insByCategory => 'Por categoria';

  @override
  String get insBiggestChanges => 'Maiores mudanças';

  @override
  String get insNoData => 'Dados insuficientes ainda.';

  @override
  String get insHeatmapTitle => 'Atividade diária, últimas 26 semanas';

  @override
  String insHeatmapTip(String date, String time) {
    return '$date: $time';
  }

  @override
  String get insLess => 'Menos';

  @override
  String get insMore => 'Mais';

  @override
  String insLastWeekValue(String time) {
    return 'Última: $time';
  }

  @override
  String get insConsistency => 'Consistência';

  @override
  String insDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dias',
      one: '1 dia',
    );
    return '$_temp0';
  }

  @override
  String insAvgPerActiveDay(String time) {
    return 'Média de $time / dia ativo';
  }

  @override
  String get insSelectedDay => 'Dia selecionado';

  @override
  String insAppsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apps',
      one: '1 app',
    );
    return '$_temp0';
  }

  @override
  String get insIdle => 'Inativo';

  @override
  String get insLive => 'AO VIVO';

  @override
  String insTodayValue(String time) {
    return 'Hoje: $time';
  }

  @override
  String insActiveDaysSummary(int days, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dias ativos',
      one: '1 dia ativo',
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
      other: '$count janelas correspondentes',
      one: '1 janela correspondente',
    );
    return '$_temp0';
  }

  @override
  String insShowingFirst(int shown, int total) {
    return 'Exibindo as primeiras $shown de $total';
  }

  @override
  String get insHighlightsTitle => 'Destaques';

  @override
  String insHlWeekUp(int pct) {
    return 'O tempo de tela aumentou $pct% em relação à semana passada';
  }

  @override
  String insHlWeekDown(int pct) {
    return 'O tempo de tela diminuiu $pct% em relação à semana passada';
  }

  @override
  String insHlDriver(String app, String delta) {
    return '$app impulsionou a maior parte da mudança ($delta)';
  }

  @override
  String insHlStreakGoal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dias seguidos abaixo do limite diário',
      one: '1 dia seguido abaixo do limite diário',
    );
    return '$_temp0';
  }

  @override
  String insHlStreakActive(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dias seguidos com atividade',
      one: '1 dia seguido com atividade',
    );
    return '$_temp0';
  }

  @override
  String insHlPeak(String hour) {
    return 'Você é mais ativo por volta de $hour';
  }

  @override
  String insHlWeekday(String weekday) {
    return '$weekday é o seu dia mais movimentado';
  }

  @override
  String insHlFocus(int pct) {
    return '$pct% do seu tempo nesta semana foi em apps produtivos';
  }

  @override
  String insHlLate(String time) {
    return 'Você passou $time tarde da noite nesta semana';
  }

  @override
  String get insPatternTitle => 'Quando você está mais ativo';

  @override
  String get insPeakHour => 'Horário de pico';

  @override
  String get insBusiestWeekday => 'Dia da semana mais movimentado';

  @override
  String insAvgPerDay(String time) {
    return 'Média de $time por dia';
  }

  @override
  String get insRecordsTitle => 'Sequências e recordes';

  @override
  String get insCurrentStreak => 'Sequência atual';

  @override
  String get insLongestStreak => 'Maior sequência';

  @override
  String get insBusiestDay => 'Dia mais movimentado';

  @override
  String get insLightestDay => 'Dia mais leve';

  @override
  String get insBusiestWeek => 'Semana mais movimentada';

  @override
  String insStreakGoalNote(String time) {
    return 'Contando dias abaixo do seu limite diário de $time.';
  }

  @override
  String get insStreakActiveNote =>
      'Contando dias com qualquer atividade. Ative um limite geral em Alertas e Limites para contar dias sob uma meta.';

  @override
  String insGoalProgress(int hit, int total) {
    return 'Abaixo do seu limite em $hit de $total dias na última semana';
  }

  @override
  String get insFocusTitle => 'Foco vs restante';

  @override
  String get insProductive => 'Produtivo';

  @override
  String get insOtherApps => 'Todo o resto';

  @override
  String insFocusShare(int pct) {
    return '$pct% produtivo';
  }

  @override
  String get insHabitsTitle => 'Hábitos de uso';

  @override
  String get insAvgSession => 'Tempo médio por abertura';

  @override
  String get insOpensPerHour => 'Aberturas por hora ativa';

  @override
  String get insLongestBlock => 'Período mais longo';

  @override
  String insLongestBlockValue(String time, String app) {
    return '$time no $app';
  }

  @override
  String get insLateNight => 'Tarde da noite (23h às 5h)';

  @override
  String get insVsLastWeek => 'vs semana passada';

  @override
  String get insAppTrendsTitle => 'Principais apps, últimas 4 semanas';

  @override
  String insWeeksAgo(int count) {
    return 'há $count sem';
  }

  @override
  String get insTrackedVsLoggedTitle => 'Rastreado vs registrado';

  @override
  String get insTracked => 'Tempo em apps';

  @override
  String get insLogged => 'Registrado manualmente';

  @override
  String get insNothingLogged => 'Nada registrado nos últimos 7 dias.';

  @override
  String get insDevicesTitle => 'Por dispositivo';

  @override
  String get insTopWindowsTitle => 'Janelas mais usadas nesta semana';

  @override
  String get insFirstApp => 'Primeiro app do dia';

  @override
  String get insLastApp => 'Último app do dia';

  @override
  String get insNow => 'Agora';

  @override
  String get insStreakAtRecord => 'Você atingiu sua maior sequência';

  @override
  String insStreakToRecord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mais $count dias para bater seu recorde',
      one: 'Mais 1 dia para bater seu recorde',
    );
    return '$_temp0';
  }

  @override
  String get insTimelineTitle => 'Linha do tempo do dia';

  @override
  String get insTimelineOther => 'Outros aplicativos';

  @override
  String get insTimelineEmpty => 'Nenhuma atividade gravada para este dia.';

  @override
  String get insPrevDay => 'Dia anterior';

  @override
  String get insNextDay => 'Próximo dia';

  @override
  String get insSearchTitle => 'Buscar títulos de janela';

  @override
  String get insSearchHint => 'Buscar nomes de documentos, páginas ou projetos';

  @override
  String get insSearchDisabled =>
      'Nenhum título de janela gravado ainda. Você pode ativar a gravação em Configurações > Títulos de Janela.';

  @override
  String get insSearchNoResults =>
      'Nenhuma janela correspondente nos últimos 30 dias.';

  @override
  String get tlTitle => 'Registro de tempo';

  @override
  String get tlHint => 'No que você está trabalhando?';

  @override
  String get tlStart => 'Iniciar';

  @override
  String get tlStop => 'Parar';

  @override
  String get tlDiscard => 'Descartar';

  @override
  String get tlAddEntry => 'Adicionar entrada';

  @override
  String get tlToday => 'Hoje';

  @override
  String get tlThisWeek => 'Esta semana';

  @override
  String get tlNothingToday => 'Nada registrado hoje.';

  @override
  String get tlDescription =>
      'Registre o tempo não rastreado automaticamente, como reuniões ou leitura. Fica separado do tempo de aplicativos, para nada ser contado duas vezes.';

  @override
  String get tlDurationLabel => 'Duração';

  @override
  String get tlHours => 'horas';

  @override
  String get tlMinutes => 'minutos';

  @override
  String get tlDateLabel => 'Data';

  @override
  String get tlErrorLabel => 'Informe no que você trabalhou.';

  @override
  String get tlErrorDuration => 'Insira uma duração maior que zero.';

  @override
  String get clTitle => 'Limites de Categoria';

  @override
  String get clDescription =>
      'Receba um alerta quando o tempo combinado em uma categoria passar do limite diário. São apenas alertas; aplicativos não são bloqueados.';

  @override
  String get clAdd => 'Adicionar limite';

  @override
  String get clEdit => 'Editar limite';

  @override
  String get clLimitLabel => 'Limite diário';

  @override
  String get clErrorLimit => 'Insira um limite maior que zero.';

  @override
  String get clErrorCategory => 'Escolha uma categoria.';

  @override
  String get clActionLabel => 'Quando o limite for atingido';

  @override
  String get clActionAlert => 'Apenas alertar';

  @override
  String get clActionSoft => 'Bloqueio suave (pode ser dispensado)';

  @override
  String get clActionHard => 'Bloqueio rígido';

  @override
  String get clExcludedLabel => 'Aplicativos excluídos';

  @override
  String get clExcludedAdd => 'Excluir um aplicativo deste limite';

  @override
  String get clExcludedHint =>
      'Estes aplicativos não contam para este limite e nunca são bloqueados por ele.';

  @override
  String get cvTitle => 'Visibilidade das categorias';

  @override
  String get cvDescription =>
      'Torne todos os aplicativos e sites de uma categoria privados ou ocultos. Itens privados só aparecem com o modo privado desbloqueado. Itens ocultos não são exibidos nem rastreados. Suas configurações por item são mantidas, então voltar para Normal restaura tudo.';

  @override
  String get cvNormal => 'Normal';

  @override
  String get cvPrivate => 'Privada';

  @override
  String get cvHidden => 'Oculta';

  @override
  String get cvAdd => 'Adicionar categoria';

  @override
  String get ddTitle => 'Resumo Diário';

  @override
  String get ddToggleTitle => 'Resumo diário';

  @override
  String get ddToggleDescription =>
      'Uma notificação resumindo seu dia após passar da hora escolhida. Aplicativos privados são excluídos.';

  @override
  String get ddHourLabel => 'Enviar após';

  @override
  String get dsTitle => 'Sincronização de Dispositivos';

  @override
  String get dsDescription =>
      'Compartilhe seu uso com outros computadores por meio de uma pasta que o Dropbox, iCloud Drive ou Syncthing já mantém sincronizada. Cada dispositivo grava apenas seu próprio arquivo, e os dados dos outros dispositivos aparecem nos Insights sem se misturar aos seus. Aplicativos privados, sites e títulos de janela nunca são compartilhados. Desativar a sincronização remove o arquivo deste dispositivo da pasta.';

  @override
  String get dsToggle => 'Sincronizar por meio de uma pasta';

  @override
  String get dsFolder => 'Pasta de sincronização';

  @override
  String get dsNoFolder => 'Nenhuma pasta selecionada';

  @override
  String get dsChooseFolder => 'Escolher pasta';

  @override
  String get dsDeviceName => 'Nome deste dispositivo';

  @override
  String get dsSyncNow => 'Sincronizar agora';

  @override
  String get dsNeverSynced => 'Ainda não sincronizado';

  @override
  String dsLastSynced(String time) {
    return 'Última sincronização $time';
  }

  @override
  String get dsOtherDevices => 'Outros dispositivos';

  @override
  String get dsNoOthers =>
      'Nenhum outro dispositivo encontrado ainda. Ative a sincronização no outro computador e escolha a mesma pasta.';

  @override
  String dsPeerUpdated(String name, String time) {
    return '$name · atualizado $time';
  }

  @override
  String dsError(String error) {
    return 'Problema de sincronização: $error';
  }

  @override
  String get insThisDevice => 'Este dispositivo';

  @override
  String get insAllDevices => 'Todos os dispositivos';

  @override
  String insTimelineUnplaced(String time) {
    return '$time deste dia não é exibido acima porque nenhuma hora do dia foi gravada para ele.';
  }

  @override
  String get mcpEnableTitle => 'Permitir que assistentes de IA se conectem';

  @override
  String mcpStatusError(String error) {
    return 'Não foi possível iniciar: $error';
  }

  @override
  String get mcpPortTitle => 'Porta';

  @override
  String get mcpPortDescription =>
      'Os assistentes se conectam a esta porta. Altere se outro programa já a usa.';

  @override
  String get mcpPickFreePort => 'Escolher uma porta livre';

  @override
  String get mcpAutoOffTitle => 'Desligar automaticamente';

  @override
  String get mcpAutoOffDescription =>
      'Desliga o servidor depois de um tempo para que não fique ligado por esquecimento.';

  @override
  String get mcpAutoOffNever => 'Nunca';

  @override
  String get mcpAutoOff30m => 'Após 30 minutos';

  @override
  String get mcpAutoOff1h => 'Após 1 hora';

  @override
  String get mcpAutoOff8h => 'Após 8 horas';

  @override
  String get mcpClientsTitle => 'Assistentes';

  @override
  String get mcpClientsEmpty =>
      'Nenhum assistente ainda. Adicione um para obter um token de conexão.';

  @override
  String get mcpAddClient => 'Adicionar assistente';

  @override
  String mcpClientLastUsed(String when) {
    return 'Último uso: $when';
  }

  @override
  String get mcpClientNeverUsed => 'Nunca usado';

  @override
  String get mcpClientLimitReached => 'Você pode adicionar até 10 assistentes.';

  @override
  String get mcpRevoke => 'Revogar';

  @override
  String get mcpNewToken => 'Novo token';

  @override
  String get mcpCreate => 'Criar';

  @override
  String get mcpCancel => 'Cancelar';

  @override
  String get mcpDone => 'Concluído';

  @override
  String get mcpCopy => 'Copiar';

  @override
  String get mcpCopied => 'Copiado';

  @override
  String get mcpScopeRangeTitle => 'Histórico';

  @override
  String get mcpScopeRangeDescription =>
      'Até onde os assistentes podem olhar para trás.';

  @override
  String get mcpRange7 => 'Últimos 7 dias';

  @override
  String get mcpRange30 => 'Últimos 30 dias';

  @override
  String get mcpRange90 => 'Últimos 90 dias';

  @override
  String get mcpRange365 => 'Último ano';

  @override
  String get mcpRangeAll => 'Todo o histórico';

  @override
  String get mcpScopeApps => 'Uso de aplicativos';

  @override
  String get mcpScopeWebsites => 'Uso de sites';

  @override
  String get mcpScopeFocus => 'Sessões de foco';

  @override
  String get mcpScopeLimits => 'Limites';

  @override
  String get mcpScopeTitles => 'Títulos de janelas';

  @override
  String get mcpScopeTitlesDescription =>
      'Os títulos podem conter texto privado. Requer que o rastreamento de títulos de janelas esteja ativado.';

  @override
  String get mcpScopeHidden => 'Itens ocultos';

  @override
  String get mcpScopeHiddenDescription =>
      'Incluir apps e sites que você ocultou das listas.';

  @override
  String get mcpPrivateNote =>
      'Itens que você marcou como privados nunca são compartilhados com assistentes.';

  @override
  String get mcpToolsTitle => 'Ferramentas';

  @override
  String get mcpToolsDescription =>
      'Desative as ferramentas que você não quer que os assistentes usem. As desativadas ficam ocultas para eles.';

  @override
  String get mcpActivityTitle => 'Atividade recente';

  @override
  String get mcpActivityEmpty => 'Nenhuma solicitação ainda.';

  @override
  String get mcpActivityClear => 'Limpar';

  @override
  String get mcpActivityKeep => 'Manter um registro de atividade';

  @override
  String get mcpConnectDescription =>
      'Escolha um assistente e copie as configurações da sua ferramenta.';

  @override
  String get mcpConnectCodex => 'Codex (config.toml)';

  @override
  String get mcpConnectClaudeCode => 'Claude Code (terminal)';

  @override
  String get mcpConnectGeneric => 'Outros clientes (JSON)';

  @override
  String get mcpConnectDesktopNote =>
      'O Claude Desktop não alcança servidores locais por URL, então usa uma pequena extensão. Salve-a, abra o arquivo para instalar e cole um token quando solicitado.';

  @override
  String get mcpToolStateOff => 'Desativada';

  @override
  String get mcpToolStateAsk => 'Perguntar';

  @override
  String get mcpToolStateOn => 'Permitir';

  @override
  String get mcpToolsWriteTitle => 'Ferramentas que fazem alterações';

  @override
  String get mcpChangesTitle => 'Alterações feitas por assistentes';

  @override
  String get mcpChangesEmpty => 'Nenhuma alteração ainda.';

  @override
  String get mcpUndo => 'Desfazer';

  @override
  String get mcpUndone => 'Desfeito';

  @override
  String get mcpApprovalTitle => 'Um assistente quer fazer uma alteração';

  @override
  String mcpApprovalFrom(String client) {
    return 'De $client';
  }

  @override
  String get mcpApprovalAllowOnce => 'Permitir uma vez';

  @override
  String get mcpApprovalAllowSession => 'Permitir por 30 minutos';

  @override
  String get mcpApprovalDeny => 'Negar';

  @override
  String get mcpOriginsTitle => 'Origens web permitidas';

  @override
  String get mcpOriginsDescription =>
      'Avançado. Páginas web são bloqueadas por padrão. Adicione uma origem como https://example.com somente se uma ferramenta baseada em navegador precisar se conectar.';

  @override
  String get mcpOriginsInvalid =>
      'Use origens como https://example.com, separadas por vírgulas.';

  @override
  String get mcpBundleSave => 'Salvar extensão do Claude Desktop';

  @override
  String mcpBundleSaved(String path) {
    return 'Salvo em $path';
  }

  @override
  String mcpBundleFailed(String error) {
    return 'Não foi possível salvar a extensão: $error';
  }

  @override
  String mcpChangeLimit(String name, String limit, String previous) {
    return 'Definir o limite diário de “$name” para $limit (agora: $previous)';
  }

  @override
  String mcpChangeOverall(String limit, String previous) {
    return 'Definir o limite diário geral para $limit (agora: $previous)';
  }

  @override
  String mcpChangeCategory(String name, String from, String to) {
    return 'Mover “$name” de “$from” para “$to”';
  }

  @override
  String mcpChangeRule(String text, String category) {
    return 'Adicionar uma regra: apps que contêm “$text” vão para “$category”';
  }

  @override
  String get mcpChangeFocusStart => 'Iniciar uma sessão de foco';

  @override
  String get mcpChangeFocusPause => 'Pausar o temporizador de foco';

  @override
  String get mcpChangeFocusResume => 'Retomar o temporizador de foco';

  @override
  String get mcpChangeFocusStop =>
      'Parar a sessão de foco (o progresso será reiniciado)';

  @override
  String get mcpUndoStaleLimit =>
      'O limite foi alterado novamente desde então, por isso foi mantido como está.';

  @override
  String get mcpUndoStaleCategory =>
      'A categoria foi alterada novamente desde então, por isso foi mantida como está.';

  @override
  String get mcpUndoRuleGone => 'A regra já tinha sido removida.';

  @override
  String get mcpUndoFailed => 'Não foi possível desfazer esta alteração.';

  @override
  String get mcpToolGetServerInfo => 'Informações de acesso';

  @override
  String get mcpToolGetScreenTimeSummary => 'Resumo do tempo de tela';

  @override
  String get mcpToolGetDailyTotals => 'Totais diários';

  @override
  String get mcpToolGetTopApps => 'Apps mais usados';

  @override
  String get mcpToolGetAppDetails => 'Detalhes do app';

  @override
  String get mcpToolGetTopWebsites => 'Sites mais visitados';

  @override
  String get mcpToolGetWebsiteDetails => 'Detalhes do site';

  @override
  String get mcpToolGetCategoryBreakdown => 'Detalhamento por categoria';

  @override
  String get mcpToolComparePeriods => 'Comparar com o período anterior';

  @override
  String get mcpToolGetLimitsStatus => 'Status dos limites';

  @override
  String get mcpToolGetFocusStats => 'Estatísticas de foco';

  @override
  String get mcpToolListCategories => 'Categorias';

  @override
  String get mcpToolGetWindowTitles => 'Títulos de janelas';

  @override
  String get mcpToolSetAppLimit => 'Definir o limite de um app';

  @override
  String get mcpToolSetSiteLimit => 'Definir o limite de um site';

  @override
  String get mcpToolSetOverallLimit => 'Definir o limite diário geral';

  @override
  String get mcpToolSetCategory => 'Alterar uma categoria';

  @override
  String get mcpToolAddCategoryRule => 'Adicionar uma regra de categoria';

  @override
  String get mcpToolControlFocus => 'Controlar o temporizador de foco';

  @override
  String get mcpToolListBrowsers => 'Navegadores';

  @override
  String get mcpToolGetUsagePatterns => 'Padrões de uso';

  @override
  String get mcpToolGetFocusStatus => 'Status do temporizador de foco';

  @override
  String get mcpToolListCategoryRules => 'Regras de categoria';

  @override
  String mcpChangeHide(String name) {
    return 'Ocultar “$name” das suas listas';
  }

  @override
  String get mcpUndoStaleVisibility =>
      'Não está mais oculto, então nada foi alterado.';

  @override
  String get mcpToolGetStreaks => 'Sequências';

  @override
  String get mcpToolHideItem => 'Ocultar um app ou site';

  @override
  String get mcpToolSearchItems => 'Pesquisar aplicativos e sites';

  @override
  String get mcpToolGetAlertSettings => 'Configurações de alertas';

  @override
  String get mcpToolExportUsageCsv => 'Exportar o uso como CSV';

  @override
  String get mcpToolListCategoryLimits => 'Limites por categoria';

  @override
  String get mcpToolGetCategoryVisibility => 'Visibilidade das categorias';

  @override
  String get mcpToolListPrivacyFilters => 'Filtros de privacidade';

  @override
  String get mcpToolGetTrackingSettings => 'Configurações de rastreamento';

  @override
  String get mcpToolGetFocusSettings => 'Configurações de foco';

  @override
  String get mcpToolGetDailyDigest => 'Resumo diário';

  @override
  String get mcpToolGetInsights => 'Insights';

  @override
  String get mcpToolGetHabitProfile => 'Perfil de hábitos';

  @override
  String get mcpToolGetWeeklyStory => 'História da semana';

  @override
  String get mcpToolGetManualLog => 'Registro manual de tempo';

  @override
  String get mcpToolListDevices => 'Outros dispositivos';

  @override
  String get mcpToolGetDeviceUsage => 'Uso em outros dispositivos';

  @override
  String get mcpToolGetExtensionStatus => 'Status da extensão do navegador';

  @override
  String get mcpToolListBlockedSites => 'Sites bloqueados';

  @override
  String get mcpToolSetCategoryLimit => 'Definir limite de categoria';

  @override
  String get mcpToolDeleteCategoryLimit => 'Remover limite de categoria';

  @override
  String get mcpToolExcludeFromCategoryLimit =>
      'Excluir um app de um limite de categoria';

  @override
  String get mcpToolAddManualEntry => 'Registrar tempo manualmente';

  @override
  String get mcpToolDeleteManualEntry => 'Excluir uma entrada de tempo manual';

  @override
  String get mcpToolStartStopwatch => 'Iniciar o cronômetro';

  @override
  String get mcpToolStopStopwatch => 'Parar o cronômetro';

  @override
  String get mcpToolSetFocusSettings => 'Alterar configurações de foco';

  @override
  String get mcpToolSetAlertSettings => 'Alterar configurações de alertas';

  @override
  String get mcpToolSetNotificationTypes => 'Alterar tipos de notificação';

  @override
  String get mcpToolSetDailyDigest => 'Alterar o resumo diário';

  @override
  String get mcpToolUpdateCategoryRule => 'Editar regra de categoria';

  @override
  String get mcpToolDeleteCategoryRule => 'Excluir regra de categoria';

  @override
  String get mcpToolMoveCategoryRule => 'Reordenar regra de categoria';

  @override
  String get mcpToolCreateCategory => 'Criar uma categoria';

  @override
  String get mcpToolRenameItem => 'Renomear um app ou site';

  @override
  String get mcpToolSetCategoryVisibility =>
      'Tornar uma categoria privada ou oculta';

  @override
  String get mcpToolMarkPrivate => 'Marcar um app ou site como privado';

  @override
  String get mcpToolRenameBrowser => 'Renomear um navegador';

  @override
  String get mcpToolDismissInsight => 'Dispensar um insight';

  @override
  String get mcpToolSetBlockingBehavior =>
      'Definir o que acontece ao atingir um limite';

  @override
  String get mcpToolSetIdleTimeout => 'Definir o tempo de inatividade';

  @override
  String mcpChangeCatLimit(String category, String limit, String previous) {
    return 'Definir um limite de $limit por dia para a categoria “$category” (agora: $previous)';
  }

  @override
  String mcpChangeCatLimitSoft(String category, String limit, String previous) {
    return 'Definir um limite flexível de $limit por dia para a categoria “$category” (uma sobreposição que pode ser dispensada; agora: $previous)';
  }

  @override
  String mcpChangeCatLimitDelete(String category) {
    return 'Remover o limite diário da categoria “$category”';
  }

  @override
  String mcpChangeCatLimitExclude(String name, String category) {
    return 'Excluir “$name” do limite da categoria “$category”';
  }

  @override
  String mcpChangeCatLimitInclude(String name, String category) {
    return 'Incluir novamente “$name” no limite da categoria “$category”';
  }

  @override
  String mcpChangeManualAdd(String minutes, String label) {
    return 'Registrar $minutes como “$label” no registro manual de tempo';
  }

  @override
  String mcpChangeManualDelete(String label) {
    return 'Excluir a entrada de tempo manual “$label”';
  }

  @override
  String mcpChangeStopwatchStart(String label) {
    return 'Iniciar o cronômetro para “$label”';
  }

  @override
  String mcpChangeStopwatchStop(String label) {
    return 'Parar o cronômetro “$label” e registrar o tempo';
  }

  @override
  String mcpChangeFocusSettings(String details) {
    return 'Alterar configurações de foco: $details';
  }

  @override
  String mcpChangeAlertSettings(String details) {
    return 'Alterar configurações de alertas: $details';
  }

  @override
  String mcpChangeNotificationTypes(String details) {
    return 'Alterar notificações: $details';
  }

  @override
  String mcpChangeDigestSet(String hour) {
    return 'Ativar o resumo diário às $hour';
  }

  @override
  String get mcpChangeDigestOff => 'Desativar o resumo diário';

  @override
  String mcpChangeIdle(String seconds) {
    return 'Considerar-me inativo após $seconds sem atividade';
  }

  @override
  String get mcpChangeBlockingSoft =>
      'Ao atingir um limite, mostrar uma sobreposição que pode ser dispensada';

  @override
  String get mcpChangeBlockingNone => 'Ao atingir um limite, apenas me lembrar';

  @override
  String mcpChangeRuleUpdate(String text, String category) {
    return 'Alterar a regra de categoria de “$text”: agora vai para “$category”';
  }

  @override
  String mcpChangeRuleEnable(String text) {
    return 'Ativar a regra de categoria de “$text”';
  }

  @override
  String mcpChangeRuleDisable(String text) {
    return 'Desativar a regra de categoria de “$text”';
  }

  @override
  String mcpChangeRuleDelete(String text) {
    return 'Excluir a regra de categoria de “$text”';
  }

  @override
  String mcpChangeRuleMove(String text, String position) {
    return 'Mover a regra de categoria de “$text” para a posição $position';
  }

  @override
  String mcpChangeCategoryCreate(String name) {
    return 'Criar a categoria “$name”';
  }

  @override
  String mcpChangeItemRename(String name, String newName) {
    return 'Renomear “$name” para “$newName”';
  }

  @override
  String mcpChangeVisibilityPrivate(String category) {
    return 'Tornar privada a categoria “$category”';
  }

  @override
  String mcpChangeVisibilityHidden(String category) {
    return 'Ocultar a categoria “$category”';
  }

  @override
  String mcpChangeMarkPrivate(String name) {
    return 'Marcar “$name” como privado';
  }

  @override
  String mcpChangeBrowserRename(String oldName, String newName) {
    return 'Renomear o navegador “$oldName” para “$newName”';
  }

  @override
  String mcpChangeInsightDismiss(String title) {
    return 'Dispensar o insight “$title”';
  }

  @override
  String get mcpChangeFocusShortBreak => 'Iniciar uma pausa curta';

  @override
  String get mcpChangeFocusLongBreak => 'Iniciar uma pausa longa';

  @override
  String get mcpUndoStaleValue =>
      'Foi alterado desde então, então nada foi revertido.';

  @override
  String get mcpScopeManual => 'Registro manual de tempo';

  @override
  String get mcpScopeManualDescription =>
      'Rótulos que você digitou para o tempo que registrou. Desativado por padrão.';

  @override
  String get mcpScopeDevices => 'Outros dispositivos';

  @override
  String get mcpScopeDevicesDescription =>
      'Uso que seus outros computadores compartilham pela sincronização de dispositivos. Desativado por padrão.';

  @override
  String get mcpCompactToolsTitle => 'Lista de ferramentas compacta';

  @override
  String get mcpCompactToolsDescription =>
      'Mostra aos assistentes uma lista curta de grupos de ferramentas em vez de todas, economizando muito contexto. Eles procuram as que precisam. Desative se seu assistente tiver dificuldade em encontrar ferramentas.';

  @override
  String mcpRevokeConfirmTitle(String client) {
    return 'Remover $client?';
  }

  @override
  String mcpRevokeConfirmBody(String client) {
    return '$client perde o acesso imediatamente e seu token deixa de funcionar.';
  }

  @override
  String mcpNewTokenConfirmTitle(String client) {
    return 'Criar um novo token para $client?';
  }

  @override
  String mcpNewTokenConfirmBody(String client) {
    return 'O token atual deixa de funcionar imediatamente. Você precisará entregar o novo a $client.';
  }

  @override
  String mcpApprovalCountdown(int seconds) {
    return 'Expira em $seconds s';
  }

  @override
  String mcpApprovalQueue(int current, int total) {
    return 'Pedido $current de $total';
  }

  @override
  String get mcpApprovalSessionNote =>
      '\"Permitir por 30 minutos\" vale apenas para este tipo de alteração deste assistente.';

  @override
  String get mcpApprovalCareful =>
      'Isso altera o funcionamento de limites, bloqueio, rastreamento ou privacidade. Verifique com atenção.';

  @override
  String get mcpToolOffByDefault =>
      'Começa desativada porque altera o funcionamento de limites, rastreamento ou privacidade.';

  @override
  String get mcpToolNeedsScope =>
      'Indisponível enquanto o acesso aos dados acima estiver desativado.';

  @override
  String get mcpToolsSearch => 'Pesquisar ferramentas';

  @override
  String get mcpToolsNoMatch => 'Nenhuma ferramenta encontrada.';

  @override
  String get mcpPortInvalid => 'Informe uma porta entre 1024 e 65535.';

  @override
  String get mcpPortChangeNote =>
      'Alterar a porta desconecta os assistentes. Depois, atualize as configurações de conexão deles.';

  @override
  String get mcpShowMore => 'Mostrar mais';

  @override
  String get mcpShowFewer => 'Mostrar menos';

  @override
  String get mcpChangesDescription =>
      'As alterações podem ser desfeitas aqui por 7 dias.';

  @override
  String get mcpCatOverview => 'Visão geral e relatórios';

  @override
  String get mcpCatApps => 'Aplicativos';

  @override
  String get mcpCatWebsites => 'Sites e navegadores';

  @override
  String get mcpCatLimits => 'Limites e alertas';

  @override
  String get mcpCatFocus => 'Temporizador de foco';

  @override
  String get mcpCatOrganize => 'Categorias e nomes';

  @override
  String get mcpCatPrivacy => 'Privacidade';

  @override
  String get mcpCatInsights => 'Insights';

  @override
  String get mcpCatTimeLog => 'Registro de tempo manual';

  @override
  String get mcpCatDevices => 'Outros dispositivos';

  @override
  String get mcpCatTracking => 'Rastreamento';

  @override
  String get mcpConnectTokenHint =>
      'Escolha um assistente e o token dele é preenchido abaixo, pronto para copiar. Assistentes criados antes desta atualização precisam primeiro de um novo token.';

  @override
  String get mcpShowToken => 'Mostrar token';

  @override
  String get mcpConnectChoose => 'Assistente a preencher';

  @override
  String get mcpConnectPlaceholder => 'Marcador (sem token)';

  @override
  String get aiButtonLabel => 'Assistente';

  @override
  String get aiButtonTooltip => 'Abrir o assistente de IA';

  @override
  String get aiPageTitle => 'Assistente';

  @override
  String get aiNewChat => 'Novo chat';

  @override
  String get aiHistory => 'Chats';

  @override
  String get aiSettingsButton => 'Configurações de IA';

  @override
  String get aiChangeModel => 'Mudar de modelo';

  @override
  String get aiGreeting => 'O que você quer ver?';

  @override
  String get aiGreetingSub =>
      'Pergunte sobre o seu tempo de tela. O assistente lê o seu uso e, só com a sua aprovação, altera limites e configurações.';

  @override
  String get aiStarterWeekTitle => 'Como foi a minha semana?';

  @override
  String get aiStarterWeekArea => 'Visão geral';

  @override
  String get aiStarterWeekPrompt =>
      'Faça um resumo do meu tempo de tela nesta semana: o total, meus principais apps e sites e como isso se compara com a semana passada.';

  @override
  String get aiStarterDistractTitle => 'O que mais me distrai?';

  @override
  String get aiStarterDistractArea => 'Apps e sites';

  @override
  String get aiStarterDistractPrompt =>
      'Quais apps e sites tomam mais do meu tempo sem serem produtivos? Mostre os números e aponte padrões, como o horário do dia.';

  @override
  String get aiStarterLimitsTitle => 'Sugerir limites saudáveis';

  @override
  String get aiStarterLimitsArea => 'Limites';

  @override
  String get aiStarterLimitsPrompt =>
      'Veja o meu uso recente e sugira limites diários razoáveis para os apps e sites em que passo mais tempo. Explique cada um e pergunte antes de definir qualquer coisa.';

  @override
  String get aiStarterFocusTitle => 'Planejar meu tempo de foco';

  @override
  String get aiStarterFocusArea => 'Foco';

  @override
  String get aiStarterFocusPrompt =>
      'Com base nos horários em que costumo estar mais ativo e no que me distrai, sugira uma programação de foco para amanhã.';

  @override
  String get aiComposerHint => 'Pergunte sobre o seu tempo de tela…';

  @override
  String get aiSend => 'Enviar';

  @override
  String get aiStop => 'Parar';

  @override
  String aiPrivacyRemote(String provider) {
    return 'As respostas vêm de $provider. Os dados de tempo de tela que o assistente lê são enviados a ele.';
  }

  @override
  String get aiPrivacyLocal =>
      'Roda neste computador. Nada é enviado pela internet.';

  @override
  String get aiSetupTitle => 'Conecte um modelo';

  @override
  String get aiSetupBody =>
      'Adicione sua própria chave de API ou use um modelo que roda neste computador. Nada é enviado até você fazer isso.';

  @override
  String get aiSetupAdd => 'Adicionar um provedor';

  @override
  String get aiSetupLocal => 'Usar um modelo local';

  @override
  String get aiSetupLocalMissing =>
      'Nenhum servidor de modelos local foi encontrado em localhost:11434. Inicie o Ollama ou adicione um provedor manualmente.';

  @override
  String aiSetupLocalFound(int count) {
    return 'Ollama encontrado com $count modelos.';
  }

  @override
  String get aiNoModelTitle => 'Escolha um modelo';

  @override
  String get aiNoModelBody =>
      'Este provedor ainda não tem um modelo selecionado. Abra as configurações de IA e busque ou adicione um modelo.';

  @override
  String aiConsentTitle(String provider) {
    return 'Enviar seus dados para $provider?';
  }

  @override
  String aiConsentBody(String provider) {
    return 'Para responder, o assistente envia o que lê (como nomes de apps e sites e o tempo gasto) para $provider. Itens privados e ocultos nunca são incluídos. Você decide o que ele pode ler nas configurações de IA.';
  }

  @override
  String get aiConsentAllow => 'Permitir';

  @override
  String get aiConsentReview => 'Revisar o que ele pode ler';

  @override
  String aiSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count etapas',
      one: '1 etapa',
    );
    return '$_temp0';
  }

  @override
  String get aiStepDenied => 'Recusado';

  @override
  String get aiStepFailed => 'Falhou';

  @override
  String aiStepRunning(String tool) {
    return 'Executando $tool…';
  }

  @override
  String get aiThinking => 'Pensando…';

  @override
  String get aiCopy => 'Copiar';

  @override
  String get aiCopied => 'Copiado';

  @override
  String get aiRegenerate => 'Tentar de novo';

  @override
  String get aiEditMessage => 'Editar';

  @override
  String get aiEditSend => 'Enviar de novo';

  @override
  String get aiCancel => 'Cancelar';

  @override
  String get aiCutOff => 'Esta resposta foi cortada.';

  @override
  String get aiStoppedNote => 'Interrompido.';

  @override
  String get aiChangesNotUndone =>
      'As alterações que o assistente já fez não são desfeitas. Você pode desfazê-las nas configurações de IA.';

  @override
  String get aiRetry => 'Tentar novamente';

  @override
  String aiRetrying(int seconds) {
    return 'Tentando de novo em $seconds s…';
  }

  @override
  String get aiToolsUnsupported =>
      'Este modelo não pode usar ferramentas, então ele conversa, mas não lê os seus dados. Escolha outro modelo para isso.';

  @override
  String get aiErrAuth =>
      'A chave foi recusada. Verifique a chave de API nas configurações de IA.';

  @override
  String get aiErrRate =>
      'Muitas solicitações ou sem crédito. Tente novamente mais tarde.';

  @override
  String get aiErrNotFound =>
      'O endereço ou o modelo não foi encontrado. Verifique-os nas configurações de IA.';

  @override
  String get aiErrContext =>
      'Esta conversa é longa demais para o modelo. Comece um novo chat.';

  @override
  String aiErrBad(String detail) {
    return 'O provedor recusou a solicitação: $detail';
  }

  @override
  String get aiErrServer =>
      'O provedor teve um problema. Tente novamente em instantes.';

  @override
  String get aiErrNetwork =>
      'Não foi possível alcançar o provedor. Verifique a conexão e o endereço.';

  @override
  String get aiErrMalformed =>
      'O provedor enviou uma resposta que não pôde ser lida.';

  @override
  String get aiErrFiltered => 'O modelo se recusou a responder.';

  @override
  String get aiApprovalTitle => 'O assistente quer fazer uma alteração';

  @override
  String get aiHistoryEmpty => 'Ainda não há chats salvos.';

  @override
  String get aiHistoryOff =>
      'Os chats não estão sendo salvos. Você pode ativar isso nas configurações de IA.';

  @override
  String get aiHistorySearch => 'Buscar chats';

  @override
  String get aiHistoryRename => 'Renomear';

  @override
  String get aiHistoryDelete => 'Excluir';

  @override
  String get aiDeleteChatTitle => 'Excluir este chat?';

  @override
  String get aiDeleteChatBody =>
      'Ele é removido deste dispositivo e não pode ser recuperado.';

  @override
  String get aiUntitledChat => 'Novo chat';

  @override
  String get aiSettingsTitle => 'Configurações de IA';

  @override
  String get aiSettingsBack => 'Voltar ao chat';

  @override
  String get aiTabProviders => 'Provedores';

  @override
  String get aiTabAssistant => 'Assistente';

  @override
  String get aiTabAccess => 'Acesso aos dados';

  @override
  String get aiTabTools => 'Ferramentas';

  @override
  String get aiTabMcp => 'Servidor MCP';

  @override
  String get aiProvidersIntro =>
      'Use a sua própria conta com qualquer provedor. As chaves ficam neste dispositivo.';

  @override
  String get aiProvidersEmpty => 'Ainda não há provedores.';

  @override
  String get aiAddProvider => 'Adicionar um provedor';

  @override
  String get aiEditProvider => 'Editar';

  @override
  String get aiProviderPreset => 'Provedor';

  @override
  String get aiProviderName => 'Nome';

  @override
  String get aiProviderType => 'Tipo de API';

  @override
  String get aiTypeOpenai => 'Compatível com OpenAI';

  @override
  String get aiTypeAnthropic => 'Anthropic';

  @override
  String get aiTypeGoogle => 'Google Gemini';

  @override
  String get aiProviderUrl => 'Endereço';

  @override
  String get aiProviderUrlInvalid =>
      'Digite um endereço completo, como https://api.example.com/v1';

  @override
  String aiProviderFinalUrl(String url) {
    return 'As solicitações vão para: $url';
  }

  @override
  String get aiProviderPlainHttp =>
      'Este endereço não é criptografado. Use-o apenas para um programa neste computador ou uma rede em que você confia.';

  @override
  String get aiProviderKey => 'Chave de API';

  @override
  String get aiProviderKeySaved =>
      'Há uma chave salva. Digite uma nova para substituí-la.';

  @override
  String get aiProviderKeyNone => 'Este provedor não precisa de chave.';

  @override
  String get aiProviderGetKey => 'Obter uma chave';

  @override
  String get aiProviderKeyChangedNote =>
      'Alterar o endereço remove a chave salva, para que ela nunca seja enviada a outro servidor.';

  @override
  String get aiProviderKeyFailed =>
      'Este computador não conseguiu guardar a chave com segurança, então nada foi salvo.';

  @override
  String get aiProviderTest => 'Testar conexão';

  @override
  String get aiProviderTestOk => 'Conectado.';

  @override
  String get aiProviderFetchModels => 'Buscar modelos';

  @override
  String aiProviderFetched(int count) {
    return '$count modelos encontrados.';
  }

  @override
  String get aiProviderModels => 'Modelos no chat';

  @override
  String get aiProviderModelsHint =>
      'Marque os modelos que você quer poder escolher no chat.';

  @override
  String get aiProviderNoModelList =>
      'Este serviço não listou seus modelos. Adicione um pelo nome abaixo.';

  @override
  String get aiProviderAddModel => 'Adicionar um modelo pelo nome';

  @override
  String get aiProviderAddModelHint => 'Nome do modelo';

  @override
  String get aiProviderDefault => 'Padrão';

  @override
  String get aiProviderLocalBadge => 'Neste computador';

  @override
  String get aiProviderSave => 'Salvar';

  @override
  String get aiProviderRemove => 'Remover provedor';

  @override
  String aiProviderRemoveConfirm(String name) {
    return 'Remover $name? A chave salva dele será excluída.';
  }

  @override
  String get aiProviderNameRequired => 'Dê um nome ao provedor.';

  @override
  String get aiAllowWritesTitle => 'Permitir alterações';

  @override
  String get aiAllowWritesDesc =>
      'Deixe o assistente alterar limites e configurações. Cada alteração ainda precisa da sua aprovação.';

  @override
  String get aiSaveHistoryTitle => 'Salvar chats neste dispositivo';

  @override
  String get aiSaveHistoryDesc =>
      'Guarda as conversas para você abri-las de novo. Desative para não guardar nada.';

  @override
  String get aiMaxStepsTitle => 'Etapas por resposta';

  @override
  String get aiMaxStepsDesc =>
      'Quantas chamadas de ferramentas o assistente pode fazer para uma pergunta.';

  @override
  String get aiInstructionsTitle => 'Suas instruções';

  @override
  String get aiInstructionsDesc =>
      'Adicionadas a todo chat, por exemplo como você gosta que as respostas sejam escritas.';

  @override
  String get aiInstructionsHint =>
      'Por exemplo: respostas curtas, em minutos e não em segundos.';

  @override
  String get aiCompactTitle => 'Lista de ferramentas compacta';

  @override
  String get aiCompactDesc =>
      'Envia uma lista curta de ferramentas e deixa o assistente buscar o resto. Usa bem menos tokens.';

  @override
  String get aiClearChats => 'Excluir todos os chats';

  @override
  String get aiClearChatsConfirm =>
      'Excluir todos os chats salvos? Isso não pode ser desfeito.';

  @override
  String get aiClearChatsDone => 'Todos os chats foram excluídos.';

  @override
  String get aiAccessIntro =>
      'O que o assistente pode ler. É independente do que outros apps podem ler pelo servidor MCP.';

  @override
  String get aiConsentedTitle =>
      'Provedores que você autorizou a receber dados';

  @override
  String get aiConsentedNone => 'Nenhum ainda.';

  @override
  String get aiConsentRevoke => 'Perguntar de novo';

  @override
  String get aiToolsIntro =>
      'Desative ferramentas específicas ou faça as alterações sempre perguntarem. Ferramentas delicadas começam desativadas.';

  @override
  String get aiToolsNone => 'Nenhuma ferramenta disponível aqui.';

  @override
  String get aiWebReadOnly =>
      'Na extensão do navegador, o assistente pode ler o tempo em sites, mas não pode alterar nada.';

  @override
  String get aiCardTitle => 'Assistente de IA';

  @override
  String get aiCardDescription =>
      'Converse com um modelo sobre o seu tempo de tela usando a sua própria chave de API e deixe outros apps se conectarem por MCP.';

  @override
  String get aiCardOpen => 'Abrir configurações de IA';

  @override
  String aiCardStatusProvider(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count provedores configurados',
      one: '1 provedor configurado',
    );
    return '$_temp0';
  }

  @override
  String get aiCardStatusNone => 'Nenhum provedor configurado ainda';

  @override
  String get aiEffortLabel => 'Raciocínio';

  @override
  String get aiEffortAuto => 'Auto';

  @override
  String get aiEffortOff => 'Desligado';

  @override
  String get aiEffortLow => 'Baixo';

  @override
  String get aiEffortMedium => 'Médio';

  @override
  String get aiEffortHigh => 'Alto';

  @override
  String get aiEffortHint =>
      'Quanto o modelo pensa antes de responder. Mais alto é mais lento e usa mais tokens. Nem todo modelo oferece suporte.';

  @override
  String get aiProfileTitle => 'Sobre você';

  @override
  String get aiProfileDesc =>
      'Compartilhado com o assistente em cada chat para que ele se dirija a você e responda do seu jeito.';

  @override
  String get aiProfileNameHint => 'Como ele deve chamar você?';

  @override
  String get aiProfileAboutHint =>
      'O que ele deve saber: seus objetivos, sua rotina, o que você quer reduzir.';

  @override
  String get aiMemoryTitle => 'Memória';

  @override
  String get aiMemoryDesc =>
      'Notas curtas que o assistente mantém em mente em cada chat. Ficam neste dispositivo e vão para o seu provedor a cada mensagem.';

  @override
  String get aiMemoryEnableTitle => 'Usar memória';

  @override
  String get aiMemoryAdd => 'Adicionar uma nota';

  @override
  String get aiMemoryHint =>
      'Por exemplo: estudo das 9 às 12, não sugira limites nesse horário.';

  @override
  String get aiMemoryEmpty => 'Ainda não há notas.';

  @override
  String get aiMemoryRemove => 'Remover';

  @override
  String get aiMemoryFull =>
      'A memória está cheia. Remova uma nota para adicionar outra.';

  @override
  String get aiAutoCompactTitle => 'Resumir chats longos';

  @override
  String get aiAutoCompactDesc =>
      'Quando um chat fica longo, as mensagens antigas são trocadas por um resumo curto para a conversa continuar. O chat completo continua na tela.';

  @override
  String get aiCompacting => 'Resumindo a conversa anterior…';

  @override
  String get aiRemember => 'Lembrar disto';

  @override
  String get aiRemembered => 'Salvo na memória';

  @override
  String get aiConnectLink => 'Usar Claude, ChatGPT ou outro app';

  @override
  String get aiConnectTitle => 'Use seu próprio app de IA com o Scolect';

  @override
  String get aiConnectIntro =>
      'Já usa um app de IA como Claude, ChatGPT ou Cursor? Você pode deixá-lo ver seu tempo de tela para perguntar lá em vez de aqui. Leva cerca de um minuto.';

  @override
  String get aiConnectStep1Title => 'Permita outros apps neste computador';

  @override
  String get aiConnectStep1Body =>
      'Isso abre uma conexão apenas local neste computador, para que somente os apps que você configurar possam pedir seu uso ao Scolect. O Scolect não envia nada à internet por conta própria; o app que você conectar pode compartilhar o que lê com seu próprio provedor de IA. Você pode desativar isso a qualquer momento.';

  @override
  String get aiConnectStep2Title => 'Escolha seu app e copie a configuração';

  @override
  String get aiConnectStep2Body =>
      'Escolha seu app na lista. O Scolect mostra exatamente o que copiar e onde colar.';

  @override
  String get aiConnectStep3Title => 'Cole e reinicie seu app';

  @override
  String get aiConnectStep3Body =>
      'Depois pergunte algo como \"Quanto tempo passei no YouTube esta semana?\"';

  @override
  String get aiConnectStep4Title => 'Você continua no controle';

  @override
  String get aiConnectStep4Body =>
      'Os apps só leem o que você permite, e o Scolect pergunta antes de alterar qualquer coisa.';

  @override
  String get aiConnectOn => 'Outros apps podem se conectar';

  @override
  String get aiConnectOff => 'Outros apps não podem se conectar';

  @override
  String get aiConnectOpenSetup => 'Escolher meu app e copiar a configuração';

  @override
  String get aiConnectClose => 'Fechar';

  @override
  String get aiSetupConnectChip => 'Conectar um modelo';

  @override
  String get aiToolHelp => 'Consultou o guia de ajuda';

  @override
  String get aiToolRemember => 'Salvou uma nota na memória';

  @override
  String get aiToolForget => 'Removeu uma nota da memória';

  @override
  String get aiCodeCopy => 'Copiar código';

  @override
  String get aiPrivateChat => 'Chat privado (não salvo)';

  @override
  String get aiPrivateBanner => 'Chat privado: esta conversa não será salva.';

  @override
  String get aiMoreMenu => 'Mais';

  @override
  String get aiCopyChat => 'Copiar chat como Markdown';

  @override
  String get aiChatCopied => 'Chat copiado';

  @override
  String get aiWhatIsSent => 'O que é enviado';

  @override
  String get aiSentTitle => 'O que o modelo recebe';

  @override
  String get aiSentBody =>
      'A cada mensagem, o provedor escolhido recebe as instruções abaixo, a conversa até agora e os resultados das ferramentas usadas. Nada mais sai do seu computador.';

  @override
  String get aiSentNothing =>
      'Envie uma mensagem primeiro para ver o que é enviado.';

  @override
  String aiSentTools(int count) {
    return 'Ferramentas oferecidas ($count)';
  }

  @override
  String get aiSentSystem => 'Instruções';

  @override
  String aiTokensUsed(String amount) {
    return '$amount tokens usados neste chat';
  }

  @override
  String get aiAutoDeleteTitle => 'Excluir chats antigos';

  @override
  String get aiAutoDeleteDesc =>
      'Chats salvos mais antigos que isso são removidos automaticamente. Os fixados permanecem.';

  @override
  String get aiAutoDeleteNever => 'Nunca';

  @override
  String aiAutoDeleteDays(int count) {
    return 'Após $count dias';
  }

  @override
  String get aiWizardStart => 'Configurar com um guia';

  @override
  String aiWizardStep(int step, int total) {
    return 'Passo $step de $total';
  }

  @override
  String get aiWizardPickTitle => 'Qual modelo você quer usar?';

  @override
  String get aiWizardPickBody =>
      'O assistente precisa de um modelo para pensar. Escolha um; você pode trocar quando quiser.';

  @override
  String get aiWizardLocalName => 'Neste computador';

  @override
  String get aiWizardLocalDesc =>
      'Roda no seu computador com Ollama. Privado, sem conta nem chave.';

  @override
  String get aiWizardCloudDesc =>
      'Na nuvem da empresa. Precisa de conta e chave; pode haver cobrança.';

  @override
  String get aiWizardOther => 'Outro…';

  @override
  String aiWizardKeyTitle(String name) {
    return 'Adicione sua chave $name';
  }

  @override
  String aiWizardKeyBody(String name) {
    return 'Uma chave é como uma senha que permite ao Scolect falar com $name por você. Crie uma no site deles e cole aqui.';
  }

  @override
  String aiWizardGetKey(String name) {
    return 'Abrir a página de chaves de $name';
  }

  @override
  String get aiWizardKeyHint => 'Cole sua chave aqui';

  @override
  String get aiWizardKeyStays =>
      'Sua chave é guardada com segurança neste computador e só é enviada a esta empresa.';

  @override
  String get aiWizardLocalBody =>
      'Instale e inicie o Ollama primeiro e clique em Avançar. O Scolect vai procurá-lo neste computador.';

  @override
  String get aiWizardNext => 'Avançar';

  @override
  String get aiWizardBack => 'Voltar';

  @override
  String get aiWizardModelsTitle => 'Escolha seus modelos';

  @override
  String get aiWizardModelsBody =>
      'Marque um ou mais. Você pode alternar entre eles no chat.';

  @override
  String aiWizardPrivacy(String name) {
    return 'Quando você faz uma pergunta, os dados necessários (como nomes de apps e tempos) são enviados para $name. Você pode limitar o que ele lê nas configurações do assistente.';
  }

  @override
  String get aiWizardFinish => 'Começar a conversar';

  @override
  String get aiWizardNoModels =>
      'Conectado, mas nenhum modelo foi listado. Feche e adicione um manualmente nas configurações.';

  @override
  String get aiWizardKeyMissing => 'Cole sua chave primeiro.';

  @override
  String get aiHistoryPin => 'Fixar';

  @override
  String get aiHistoryUnpin => 'Desafixar';

  @override
  String get aiDisclaimerTitle => 'Use seu próprio modelo de IA';

  @override
  String get aiDisclaimerBody =>
      'O Scolect é software de código aberto e não fornece modelos ou inferência de IA. Para usar o assistente, conecte seu próprio provedor e chave de API. Tudo o que você usa é enviado ao provedor escolhido, incluindo suas mensagens, perfil, memória e resultados de ferramentas. Não coletamos seus dados e eles ficam no seu dispositivo, mas seu provedor recebe o necessário para responder.';

  @override
  String get aiDisclaimerDismiss => 'Entendi';

  @override
  String get aiAgentTitle => 'Personalidade do assistente';

  @override
  String get aiAgentDesc =>
      'Dê um nome ao assistente e escolha como ele fala e se comporta.';

  @override
  String get aiAgentNameHint => 'Como ele deve se chamar?';

  @override
  String get aiPersonaLabel => 'Personalidade';

  @override
  String get aiPersonaBalanced => 'Equilibrado';

  @override
  String get aiPersonaFriendly => 'Amigável';

  @override
  String get aiPersonaConcise => 'Conciso';

  @override
  String get aiPersonaCoach => 'Coach';

  @override
  String get aiPersonaDirect => 'Direto';

  @override
  String get aiPersonaCustomHint =>
      'Descreva como ele deve falar e se comportar. Por exemplo: paciente, usa palavras simples, faz uma pergunta por vez.';

  @override
  String get aiDisplayTitle => 'Exibição do chat';

  @override
  String get aiShowToolsTitle => 'Mostrar chamadas de ferramentas';

  @override
  String get aiShowToolsDesc =>
      'Mostra as etapas executadas pelo assistente, incluindo quais ferramentas ele usou.';

  @override
  String get aiShowThinkingTitle => 'Mostrar progresso';

  @override
  String get aiShowThinkingDesc =>
      'Mostra o status de pensamento, nova tentativa e execução de ferramentas enquanto o assistente responde.';

  @override
  String get aiShowTokensTitle => 'Mostrar contagem de tokens';

  @override
  String get aiShowTokensDesc => 'Mostra quantos tokens este chat usou.';

  @override
  String get aiShowStartersTitle => 'Mostrar sugestões em um novo chat';

  @override
  String get aiShowStartersDesc =>
      'Mostra perguntas de exemplo quando um chat está vazio.';

  @override
  String get aiShowFollowUpsTitle => 'Mostrar perguntas de acompanhamento';

  @override
  String get aiShowFollowUpsDesc =>
      'Mostra perguntas sugeridas abaixo de uma resposta.';

  @override
  String get aiContextTitle => 'Limite de contexto';

  @override
  String get aiContextDesc =>
      'Quantidade de conversa que o modelo consegue manter de uma vez. Automático usa o limite conhecido do modelo.';

  @override
  String get aiContextAuto => 'Automático';

  @override
  String get countBackgroundAudioTitle =>
      'Contar sites que tocam som em outras abas';

  @override
  String get countBackgroundAudioDescription =>
      'Conta também o tempo de um site que reproduz áudio ou vídeo em uma aba que você não está olhando, como música ou um vídeo que você ouve enquanto trabalha. Desativado por padrão.';

  @override
  String get guardianSectionTitle => 'Controle parental';

  @override
  String get guardianStatusOff => 'Desativado';

  @override
  String get guardianStatusLocked => 'Ativado, bloqueado';

  @override
  String get guardianStatusUnlocked => 'Ativado, desbloqueado';

  @override
  String get guardianIntro =>
      'Proteja limites, bloqueio e monitoramento com um PIN de responsável. Sem o PIN, ninguém pode aumentar ou remover um limite, ocultar o uso, restaurar um backup nem deixar um assistente alterar as configurações.';

  @override
  String get guardianAdminNote =>
      'Isso só funciona em uma conta padrão (sem privilégios de administrador). Quem tem direitos de administrador ainda pode encerrar ou remover o Scolect; as tentativas são gravadas no registro abaixo.';

  @override
  String get guardianEnableTitle => 'Ativar o controle parental';

  @override
  String get guardianEnableDescription =>
      'Escolha um PIN e guarde o código de recuperação onde a criança não possa vê-lo.';

  @override
  String get guardianEnableAction => 'Configurar';

  @override
  String get guardianDisableTitle => 'Desativar o controle parental';

  @override
  String get guardianDisableDescription =>
      'Remove o PIN e desbloqueia todas as configurações.';

  @override
  String get guardianDisableAction => 'Desativar';

  @override
  String get guardianUnlockTitle => 'Desbloquear configurações';

  @override
  String get guardianUnlockDescription =>
      'Necessário para alterar limites, bloqueio, monitoramento e assistentes.';

  @override
  String get guardianUnlockAction => 'Desbloquear';

  @override
  String get guardianLockNow => 'Bloquear agora';

  @override
  String get guardianLockedTitle => 'PIN de responsável necessário';

  @override
  String get guardianLockedDescription =>
      'O controle parental está ativado. Digite o PIN de responsável para continuar.';

  @override
  String get guardianPinPlaceholder => 'PIN de responsável';

  @override
  String get guardianPinWrong => 'PIN incorreto.';

  @override
  String guardianPinLockedOut(int minutes) {
    return 'Muitas tentativas. Tente novamente em $minutes min.';
  }

  @override
  String get guardianForgotPin => 'Esqueceu o PIN?';

  @override
  String get guardianNewPinPlaceholder => 'Novo PIN (pelo menos 4 caracteres)';

  @override
  String get guardianConfirmPinPlaceholder => 'Repita o PIN';

  @override
  String get guardianPinTooShort => 'Use pelo menos 4 caracteres.';

  @override
  String get guardianPinMismatch => 'Os dois PINs não coincidem.';

  @override
  String get guardianChangePinTitle => 'Alterar PIN';

  @override
  String get guardianChangePinDescription => 'Requer o PIN atual.';

  @override
  String get guardianCurrentPinPlaceholder => 'PIN atual';

  @override
  String get guardianRecoveryTitle => 'Salve seu código de recuperação';

  @override
  String get guardianRecoveryDescription =>
      'Este código redefine o PIN caso ele seja esquecido. Ele é mostrado apenas uma vez. Se o PIN e o código forem perdidos, a única saída é redefinir os dados do Scolect.';

  @override
  String get guardianRecoverySaved => 'Salvei o código';

  @override
  String get guardianRecoveryEnterCode => 'Código de recuperação';

  @override
  String get guardianRecoveryAction => 'Redefinir PIN';

  @override
  String get guardianRecoveryWrong => 'Esse código não está correto.';

  @override
  String get guardianDoneAction => 'Concluído';

  @override
  String get guardianBlockingNote =>
      'O bloqueio foi definido como rígido para que os limites sejam aplicados, e não apenas informados.';

  @override
  String get guardianDowntimeTitle => 'Tempo de descanso';

  @override
  String get guardianDowntimeDescription =>
      'Bloqueia todos os aplicativos, exceto os permitidos, durante os períodos abaixo, por exemplo à noite ou no horário escolar.';

  @override
  String get guardianDowntimeAddWindow => 'Adicionar período';

  @override
  String get guardianDowntimeEditWindow => 'Editar período';

  @override
  String get guardianDowntimeName => 'Nome';

  @override
  String get guardianDowntimeDays => 'Dias';

  @override
  String get guardianDowntimeFrom => 'De';

  @override
  String get guardianDowntimeTo => 'Até';

  @override
  String get guardianDowntimeNoWindows => 'Ainda não há períodos de descanso.';

  @override
  String get guardianDowntimeNameDefault => 'Tempo de descanso';

  @override
  String get guardianAllowedAppsTitle => 'Aplicativos sempre permitidos';

  @override
  String get guardianAllowedAppsDescription =>
      'Nomes ou IDs dos aplicativos que continuam disponíveis durante o descanso, separados por vírgulas. Finder, Explorer e Scolect são sempre permitidos.';

  @override
  String get guardianSave => 'Salvar';

  @override
  String get guardianDelete => 'Excluir';

  @override
  String get guardianDayMon => 'Seg';

  @override
  String get guardianDayTue => 'Ter';

  @override
  String get guardianDayWed => 'Qua';

  @override
  String get guardianDayThu => 'Qui';

  @override
  String get guardianDayFri => 'Sex';

  @override
  String get guardianDaySat => 'Sáb';

  @override
  String get guardianDaySun => 'Dom';

  @override
  String get guardianRequestsTitle => 'Pedidos de mais tempo';

  @override
  String get guardianRequestsEmpty => 'Nenhum pedido pendente.';

  @override
  String guardianRequestWants(String app) {
    return '$app quer mais tempo.';
  }

  @override
  String get guardianGrant15 => '15 min';

  @override
  String get guardianGrant60 => '1 hora';

  @override
  String get guardianGrantToday => 'Resto do dia';

  @override
  String get guardianDeny => 'Negar';

  @override
  String get guardianRequestSent => 'Foi pedido mais tempo a um responsável.';

  @override
  String get guardianLogTitle => 'Registro de atividades';

  @override
  String get guardianLogDescription =>
      'Tentativas de alterar configurações bloqueadas e outros eventos, dos mais recentes aos mais antigos.';

  @override
  String get guardianLogEmpty => 'Nada ainda.';

  @override
  String get guardianLogClear => 'Limpar registro';

  @override
  String get guardianLogWrongPin => 'PIN incorreto digitado';

  @override
  String guardianLogBlocked(String what) {
    return 'Alteração bloqueada: $what';
  }

  @override
  String guardianLogClockBack(String amount) {
    return 'O relógio foi atrasado em $amount';
  }

  @override
  String get guardianLogPolicyEdited =>
      'Configurações bloqueadas foram editadas fora do aplicativo e restauradas';

  @override
  String guardianLogGap(String amount) {
    return 'O Scolect ficou sem funcionar por $amount';
  }

  @override
  String get guardianLogPinChanged => 'PIN alterado';

  @override
  String get guardianLogEnabled => 'Controle parental ativado';

  @override
  String get guardianLogDisabled => 'Controle parental desativado';

  @override
  String get guardianLogRecovered =>
      'PIN redefinido com o código de recuperação';

  @override
  String guardianLogOverride(String what) {
    return 'Tempo extra concedido: $what';
  }

  @override
  String get guardianClockTitle => 'Correção do relógio';

  @override
  String get guardianClockDescription =>
      'O Scolect percebeu que o relógio do sistema foi atrasado e continua contando de onde estava. Redefina depois de corrigir um relógio que estava realmente errado.';

  @override
  String get guardianClockReset => 'Redefinir';

  @override
  String get guardianSessionTitle => 'Manter desbloqueado por';

  @override
  String get guardianSessionDescription =>
      'Por quanto tempo as configurações ficam desbloqueadas depois de digitar o PIN.';

  @override
  String get guardianExitTitle => 'Sair do Scolect?';

  @override
  String get guardianExitDescription =>
      'O controle parental está ativado. Sair interrompe os limites e o bloqueio; digite o PIN de responsável para continuar.';

  @override
  String get guardianAssistantLocked =>
      'O controle parental está ativado, então os assistentes podem ler seu uso, mas não alterar nada.';

  @override
  String get guardianLogQuit => 'O Scolect foi encerrado pelo menu da bandeja';

  @override
  String guardianUnlockedRetry(int minutes) {
    return 'Desbloqueado por $minutes min. Repita a alteração.';
  }

  @override
  String get guardianAskMoreTimeTitle => 'Pedir mais tempo';

  @override
  String get guardianAskMoreTimeDescription =>
      'Envia um pedido para o aplicativo que acabou de ser bloqueado. Um responsável pode conceder tempo extra com o PIN.';

  @override
  String get guardianAskMoreTimeAction => 'Pedir';

  @override
  String get guardianAskMoreTimeNone => 'Nada foi bloqueado recentemente.';

  @override
  String guardianLogClockRestored(String amount) {
    return 'O relógio foi acertado novamente ($amount)';
  }

  @override
  String guardianLogBlockedSync(String what) {
    return 'Uma extensão do navegador tentou afrouxar um limite: $what';
  }

  @override
  String get trayClickTitle => 'Clique';

  @override
  String get trayClickDescription => 'O que o clique esquerdo no ícone faz.';

  @override
  String get trayClickQuickView => 'Mostrar visão rápida';

  @override
  String get trayClickOpenApp => 'Abrir o Scolect';

  @override
  String get traySectionTitle => 'Ícone da bandeja';

  @override
  String get trayPopupTitle => 'Pop-up de visão rápida';

  @override
  String get trayPopupDescription =>
      'Um resumo curto do dia, aberto pelo ícone.';

  @override
  String get trayDoubleClickTitle => 'Clique duplo';

  @override
  String get trayDoubleClickDescription =>
      'O que dois cliques esquerdos rápidos fazem.';

  @override
  String get trayActionMenu => 'Mostrar menu';

  @override
  String get trayActionNone => 'Não fazer nada';

  @override
  String get trayOptions => 'Opções';

  @override
  String get trayRightClickTitle => 'Clique direito';

  @override
  String get trayRightClickDescription =>
      'O menu ou a visão rápida permanece em um clique, para você sempre poder sair.';

  @override
  String get mcpToolGetTraySettings => 'Configurações do ícone da bandeja';

  @override
  String get mcpToolSetTraySettings =>
      'Alterar configurações do ícone da bandeja';

  @override
  String mcpChangeTraySettings(String details) {
    return 'Alterar configurações do ícone da bandeja: $details';
  }

  @override
  String trayUpdateTo(String version) {
    return 'Atualizar para $version';
  }

  @override
  String get mcpUxTitle => 'Pergunte ao seu app de IA sobre seu tempo de tela';

  @override
  String get mcpUxIntro =>
      'Conecte um app como Claude, Codex ou Cursor e pergunte coisas como “Quanto tempo passei no YouTube esta semana?”';

  @override
  String get mcpUxEnableDescription =>
      'Só os apps que você configurar neste computador podem se conectar. O Scolect não envia nada pela internet, mas um app conectado pode compartilhar o que lê com a empresa de IA.';

  @override
  String get mcpUxOn =>
      'Ativado. Mantenha o Scolect aberto enquanto usa seu app de IA.';

  @override
  String get mcpUxOff => 'Desativado. Nenhum app pode ler nada.';

  @override
  String get mcpUxStartFailed =>
      'O Scolect não conseguiu iniciar a conexão. Outro programa pode estar atrapalhando.';

  @override
  String get mcpUxFix => 'Corrigir';

  @override
  String get mcpUxConnectTitle => '1. Conecte seu app de IA';

  @override
  String get mcpUxConnectHint =>
      'Escolha o app que você usa. O Scolect mostra o passo a passo.';

  @override
  String get mcpUxOtherApp => 'Outro app';

  @override
  String get mcpUxAppNameHint => 'Nome do app, por exemplo Cursor';

  @override
  String get mcpUxNotUsedYet => 'Ainda não conectado';

  @override
  String get mcpUxSetup => 'Passos de configuração';

  @override
  String get mcpUxRemove => 'Remover';

  @override
  String get mcpUxSeeTitle => '2. Escolha o que ele pode ver';

  @override
  String get mcpUxAppsHint => 'Quais apps você usa e por quanto tempo.';

  @override
  String get mcpUxWebsitesHint => 'Quais sites você visita e por quanto tempo.';

  @override
  String get mcpUxFocusHint => 'Suas sessões de foco.';

  @override
  String get mcpUxLimitsHint => 'Os limites diários que você definiu.';

  @override
  String get mcpUxMorePrivate =>
      'Detalhes mais pessoais. Ficam desativados até você ativar.';

  @override
  String get mcpUxChangeTitle => '3. Ele pode alterar coisas?';

  @override
  String get mcpUxViewOnly => 'Não, só pode ver';

  @override
  String get mcpUxViewOnlyHint => 'Responde perguntas, mas não altera nada.';

  @override
  String get mcpUxAskFirst => 'Sim, mas me pergunte antes';

  @override
  String get mcpUxAskFirstHint =>
      'Pode definir limites, organizar categorias ou usar o cronômetro de foco. Você aprova no Scolect e pode desfazer a maioria.';

  @override
  String get mcpUxAdvanced => 'Configurações avançadas';

  @override
  String get mcpUxAdvancedHint => 'Você não precisa disto no uso normal.';

  @override
  String get mcpUxManual => 'Configuração manual';

  @override
  String mcpUxDialogTitle(String app) {
    return 'Conectar $app';
  }

  @override
  String get mcpUxDesktop1 => 'Salve a extensão do Scolect.';

  @override
  String get mcpUxSaveAddon => 'Salvar extensão';

  @override
  String get mcpUxDesktop2 =>
      'Abra o arquivo salvo. O Claude Desktop pedirá para instalar.';

  @override
  String get mcpUxDesktop3 =>
      'Quando pedir um token do Scolect, cole seu código de acesso.';

  @override
  String mcpUxDesktopPort(String port) {
    return 'Na porta, digite $port.';
  }

  @override
  String get mcpUxCopyCode => 'Copiar código de acesso';

  @override
  String get mcpUxTerm1 => 'Copie o comando de configuração.';

  @override
  String get mcpUxCopyCommand => 'Copiar comando';

  @override
  String get mcpUxTerm2 => 'Abra um terminal, cole e pressione Enter.';

  @override
  String get mcpUxCopyStep => 'Copie as configurações.';

  @override
  String get mcpUxCopySettings => 'Copiar configurações';

  @override
  String get mcpUxCodex2 =>
      'Adicione a primeira parte ao arquivo .codex/config.toml na sua pasta pessoal. Execute a última linha no terminal.';

  @override
  String get mcpUxOther2 =>
      'No seu app, abra as configurações de servidores MCP, adicione um e cole.';

  @override
  String mcpUxRestart(String app) {
    return 'Feche o $app e abra de novo.';
  }

  @override
  String get mcpUxTry => 'Depois pergunte: “Quanto tempo de tela tive hoje?”';

  @override
  String get mcpUxPrivate =>
      'O código de acesso é como uma senha. Não compartilhe.';

  @override
  String get mcpUxShowDetails => 'Ver o que é copiado';

  @override
  String get mcpUxWaiting => 'Aguardando seu app se conectar…';

  @override
  String get mcpUxSuccess => 'Conectado! O Scolect recebeu seu app.';

  @override
  String get mcpUxNewCode => 'Gerar novo código';

  @override
  String get exportIncludePrivateTitle => 'Incluir apps e sites privados';

  @override
  String get exportIncludePrivateOffDescription =>
      'Os itens privados ficam fora da lista e dos totais.';

  @override
  String get exportIncludePrivateWarning =>
      'O arquivo não é protegido por senha. Qualquer pessoa que o abrir poderá ver seus itens privados.';

  @override
  String get exportIncludePrivateSetupHint =>
      'Defina uma senha do Modo Privado em Configurações para incluir itens privados.';

  @override
  String get exportPrivateOnlyNote =>
      'Você está vendo itens privados, então este arquivo conterá apenas eles.';
}
