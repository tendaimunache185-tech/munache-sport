import 'package:flutter/material.dart';

void main() => runApp(const MunacheSportsApp());

const green = Color(0xFF39E600);
const background = Color(0xFF07110D);
const panel = Color(0xFF102019);

class MunacheSportsApp extends StatefulWidget {
  const MunacheSportsApp({super.key});

  @override
  State<MunacheSportsApp> createState() => _MunacheSportsAppState();
}

class _MunacheSportsAppState extends State<MunacheSportsApp> {
  bool english = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Munache Sports',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: background,
        colorScheme: const ColorScheme.dark(
          primary: green,
          surface: panel,
        ),
        useMaterial3: true,
      ),
      home: SportsHome(
        english: english,
        onLanguageChanged: (value) => setState(() => english = value),
      ),
    );
  }
}

class SportsHome extends StatefulWidget {
  final bool english;
  final ValueChanged<bool> onLanguageChanged;

  const SportsHome({
    super.key,
    required this.english,
    required this.onLanguageChanged,
  });

  @override
  State<SportsHome> createState() => _SportsHomeState();
}

class _SportsHomeState extends State<SportsHome> {
  int selectedTab = 0;

  String t(String pt, String en) => widget.english ? en : pt;

  @override
  Widget build(BuildContext context) {
    final titles = [
      t('Início', 'Home'),
      t('Jogos', 'Matches'),
      t('Classificação', 'Standings'),
      t('Notícias', 'News'),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: background,
        titleSpacing: 18,
        title: Row(
          children: [
            const Icon(Icons.sports_soccer, color: green, size: 29),
            const SizedBox(width: 9),
            const Text(
              'Munache ',
              style: TextStyle(fontWeight: FontWeight.w800),
            ),
            const Text(
              'Sports',
              style: TextStyle(color: green, fontWeight: FontWeight.w900),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => widget.onLanguageChanged(!widget.english),
            child: Text(
              widget.english ? 'PT' : 'EN',
              style: const TextStyle(color: green, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      body: IndexedStack(
        index: selectedTab,
        children: [
          _homePage(),
          _matchesPage(),
          _standingsPage(),
          _newsPage(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: panel,
        indicatorColor: green.withValues(alpha: 0.18),
        selectedIndex: selectedTab,
        onDestinationSelected: (index) => setState(() => selectedTab = index),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home, color: green),
            label: titles[0],
          ),
          NavigationDestination(
            icon: const Icon(Icons.calendar_month_outlined),
            selectedIcon: const Icon(Icons.calendar_month, color: green),
            label: titles[1],
          ),
          NavigationDestination(
            icon: const Icon(Icons.emoji_events_outlined),
            selectedIcon: const Icon(Icons.emoji_events, color: green),
            label: titles[2],
          ),
          NavigationDestination(
            icon: const Icon(Icons.article_outlined),
            selectedIcon: const Icon(Icons.article, color: green),
            label: titles[3],
          ),
        ],
      ),
    );
  }

  Widget _homePage() => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            t('Tudo sobre o desporto, num só lugar.',
                'Everything about sports, in one place.'),
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 7),
          Text(
            t('Acompanha jogos, tabelas e notícias.',
                'Follow matches, tables and sports news.'),
            style: const TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 22),
          _sectionTitle(t('Destaque', 'Featured')),
          _matchCard(
            'Manchester City',
            'Liverpool',
            'Próximo jogo • Exemplo',
            'Upcoming match • Sample',
          ),
          const SizedBox(height: 18),
          _sectionTitle(t('Acesso rápido', 'Quick access')),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.8,
            children: [
              _quickCard(Icons.calendar_month, t('Calendário', 'Fixtures')),
              _quickCard(Icons.emoji_events, t('Classificações', 'Standings')),
              _quickCard(Icons.newspaper, t('Notícias', 'News')),
              _quickCard(Icons.public, t('Competições', 'Competitions')),
            ],
          ),
          const SizedBox(height: 16),
          _notice(t(
            'Os jogos e resultados apresentados nesta versão são exemplos demonstrativos, não dados em direto.',
            'Matches and scores in this version are sample content, not live data.',
          )),
        ],
      );

  Widget _matchesPage() => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _sectionTitle(t('Calendário de jogos', 'Match schedule')),
          _matchCard('Real Madrid', 'Barcelona', '14/12 • 16:00 (exemplo)',
              '14 Dec • 16:00 (sample)'),
          _matchCard('Sporting CP', 'Benfica', '14/12 • 18:45 (exemplo)',
              '14 Dec • 18:45 (sample)'),
          _matchCard('Manchester City', 'Liverpool',
              '15/12 • 20:00 (exemplo)', '15 Dec • 20:00 (sample)'),
          const SizedBox(height: 10),
          _notice(t(
            'Calendário ilustrativo. Ligações a fontes de dados desportivos serão adicionadas numa próxima versão.',
            'Illustrative schedule. Sports data feeds will be added in a future version.',
          )),
        ],
      );

  Widget _standingsPage() => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _sectionTitle(t('Classificação demonstrativa',
              'Sample standings')),
          Container(
            decoration: BoxDecoration(
              color: panel,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              children: [
                _tableRow('#', t('Equipa', 'Team'), 'PTS', header: true),
                _tableRow('1', 'Equipa A', '34'),
                _tableRow('2', 'Equipa B', '31'),
                _tableRow('3', 'Equipa C', '28'),
                _tableRow('4', 'Equipa D', '25'),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _notice(t(
            'Tabela fictícia para demonstrar o visual. Não representa uma classificação oficial.',
            'Fictional table for layout demonstration. It is not an official ranking.',
          )),
        ],
      );

  Widget _newsPage() => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _sectionTitle(t('Notícias desportivas', 'Sports news')),
          _newsCard(
            t('Destaques do futebol desta semana',
                'Football highlights this week'),
            t('Espaço reservado para notícias verificadas e atualizadas.',
                'Placeholder for verified and updated news.'),
          ),
          _newsCard(
            t('Preparação para os próximos jogos',
                'Preparing for upcoming matches'),
            t('Publicaremos aqui notícias e informações das competições.',
                'Sports updates and competition information will appear here.'),
          ),
          _notice(t(
            'As notícias ainda não estão ligadas a uma fonte editorial.',
            'News is not connected to an editorial source yet.',
          )),
        ],
      );

  Widget _sectionTitle(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Text(
          text,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
        ),
      );

  Widget _matchCard(String home, String away, String ptSub, String enSub) =>
      Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: panel,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: green.withValues(alpha: 0.25)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              t(ptSub, enSub),
              style: const TextStyle(color: green, fontSize: 12),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Text(home,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                ),
                const Text('VS',
                    style: TextStyle(color: green, fontWeight: FontWeight.w900)),
                Expanded(
                  child: Text(away,
                      textAlign: TextAlign.end,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ],
        ),
      );

  Widget _quickCard(IconData icon, String label) => Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: panel,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Icon(icon, color: green),
            const SizedBox(width: 9),
            Expanded(
              child: Text(label,
                  style: const TextStyle(fontWeight: FontWeight.w600)),
            ),
          ],
        ),
      );

  Widget _newsCard(String title, String summary) => Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: panel,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
            const SizedBox(height: 7),
            Text(summary, style: const TextStyle(color: Colors.white70)),
          ],
        ),
      );

  Widget _tableRow(String rank, String team, String points,
      {bool header = false}) {
    final style = TextStyle(
      fontWeight: header ? FontWeight.w900 : FontWeight.w500,
      color: header ? green : Colors.white,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 13),
      child: Row(
        children: [
          SizedBox(width: 35, child: Text(rank, style: style)),
          Expanded(child: Text(team, style: style)),
          Text(points, style: style),
        ],
      ),
    );
  }

  Widget _notice(String message) => Container(
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: const Color(0xFF1D2A22),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.info_outline, color: green, size: 20),
            const SizedBox(width: 9),
            Expanded(
              child: Text(message,
                  style: const TextStyle(
                      color: Colors.white70, fontSize: 12, height: 1.4)),
            ),
          ],
        ),
      );
}
