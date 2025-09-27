import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'job.dart';
import 'JobDetailsPage.dart';

class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  Map<String, List<Job>> get groupedJobs => {
    'DESIGNER': [
      const Job(
        title: 'Junior UX Designer',
        company: 'Canva',
        salary: '40–60k/yearly',
        tag: 'Paystack',
        status: JobStatus.none,
        logoAsset: 'assets_media/company_c.webp',
        applyBefore: '03 June, 2025',
        nature: 'Full-time',
        location: 'Remote / Anywhere',
        description: 'Ты будешь тем самым, кто превращает скучные экраны в кайфовый UX. Интервью с пользователями, тесты, прототипы — всё это твоя арена. Если любишь спорить, где должна стоять кнопка — тебе сюда.',
        responsibilities: [
          'Исследования пользователей и анализ метрик',
          'Прототипирование и тестирование гипотез',
          'Сотрудничество с продактом и разработкой',
        ],
      ),
      const Job(
        title: 'Junior Product Designer',
        company: 'Figma',
        salary: '45–65k/yearly',
        tag: 'Design',
        status: JobStatus.applied,
        logoAsset: 'assets_media/company_c.webp',
        applyBefore: '15 July, 2025',
        nature: 'Hybrid',
        location: 'Astana, Kazakhstan',
        description: 'Твоя задача — собирать продукт в единое целое: от драфтов до пиксель-перфекта. Дизайн ради пользы, а не ради «красоты». Любишь баланс между эстетикой и функциональностью? Тебе сюда.',
        responsibilities: [
          'Создание макетов и дизайн-систем',
          'Работа в Figma и взаимодействие с разработкой',
          'Анализ и улучшение пользовательских сценариев',
        ],
      ),
      const Job(
        title: 'Middle Motion Designer',
        company: 'MediaLab',
        salary: '50–70k/yearly',
        tag: 'Animation',
        status: JobStatus.expires,
        logoAsset: 'assets_media/company_c.webp',
        applyBefore: '01 August, 2025',
        nature: 'Full-time',
        location: 'Almaty, Kazakhstan',
        description: 'Будешь оживлять интерфейсы и добавлять эмоций. Сделал кнопку — и она не просто кликнулась, а «заиграла». Если тебе нравится творить анимации и удивлять команду — welcome.',
        responsibilities: [
          'Разработка UI-анимаций',
          'Создание рекламных роликов и промо',
          'Сотрудничество с продуктовой и маркетинговой командой',
        ],
      ),
    ],
    'ANDROID': [
      const Job(
        title: 'Junior Android Developer',
        company: 'TechSoft',
        salary: '40–60k/yearly',
        tag: 'Mobile',
        status: JobStatus.none,
        logoAsset: 'assets_media/company_c.webp',
        applyBefore: '10 June, 2025',
        nature: 'Full-time',
        location: 'Almaty, Kazakhstan',
        description: 'Будешь писать простые, но полезные фичи. Главный плюс — быстро прокачаешься: научат чистому коду, отладке и командной работе. Ошибки будут, но это часть роста.',
        responsibilities: [
          'Разработка базовых Android-фич на Java/Kotlin',
          'Исправление багов',
          'Написание тестов и документации',
        ],
      ),
      const Job(
        title: 'Middle Android Developer',
        company: 'Digital Solutions',
        salary: '60–80k/yearly',
        tag: 'Kotlin',
        status: JobStatus.expires,
        logoAsset: 'assets_media/company_c.webp',
        applyBefore: '30 June, 2025',
        nature: 'Hybrid',
        location: 'Astana, Kazakhstan',
        description: 'Будешь проектировать архитектуру и оптимизировать код. MVVM или MVI — обсуждать с тобой. Иногда менторишь джунов, иногда сам внедряешь новые практики.',
        responsibilities: [
          'Разработка сложных модулей',
          'Внедрение архитектурных паттернов (MVVM/MVI)',
          'Оптимизация производительности приложений',
        ],
      ),
      const Job(
        title: 'Senior Android Developer',
        company: 'FinTech Startup',
        salary: '70–90k/yearly',
        tag: 'Stripe',
        status: JobStatus.none,
        logoAsset: 'assets_media/company_c.webp',
        applyBefore: '20 July, 2025',
        nature: 'Full-time',
        location: 'Remote / Worldwide',
        description: 'Ты лидер Android-разработки. Архитектура на твоей совести, код-ревью, перфоманс и масштабируемость — твоя зона ответственности. Будешь принимать решения, от которых зависит успех продукта.',
        responsibilities: [
          'Разработка и поддержка архитектуры',
          'Код-ревью и наставничество команды',
          'Интеграция с внешними API и сервисами',
        ],
      ),
      const Job(
        title: 'Android Intern',
        company: 'Tech Academy',
        salary: '10–15k/yearly',
        tag: 'Education',
        status: JobStatus.applied,
        logoAsset: 'assets_media/company_c.webp',
        applyBefore: '01 July, 2025',
        nature: 'Internship',
        location: 'Remote',
        description: 'Стажировка для тех, кто только начинает. Простые задачки, багфиксы, документация. Отличный старт: поработаешь с менторами и увидишь реальный процесс разработки.',
        responsibilities: [
          'Исправление багов',
          'Работа с документацией',
          'Помощь старшим разработчикам',
        ],
      ),
      const Job(
        title: 'Android Team Lead',
        company: 'Enterprise Corp',
        salary: '90–110k/yearly',
        tag: 'BigTech',
        status: JobStatus.expires,
        logoAsset: 'assets_media/company_c.webp',
        applyBefore: '15 August, 2025',
        nature: 'Full-time',
        location: 'Astana, Kazakhstan',
        description: 'Ты не только пишешь код, но и ведёшь команду. Проводишь созвоны, решаешь конфликты, распределяешь задачи. Умеешь мотивировать и держать проект на рельсах.',
        responsibilities: [
          'Управление командой Android-разработчиков',
          'Планирование и контроль сроков',
          'Поддержка качества и стандартов кода',
        ],
      ),
    ],
  };

  @override
  Widget build(BuildContext context) {
    const scaffoldBg = Color(0xFFF3F4F6);

    return Scaffold(
      backgroundColor: scaffoldBg,
      body: CustomScrollView(
        slivers: [
          // Верхний блок
          SliverToBoxAdapter(
            child: Container(
              decoration: const BoxDecoration(
                color: Color(0xFFC8E8DB),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(18),
                  bottomRight: Radius.circular(18),
                ),
              ),
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + 16,
                left: 16,
                right: 16,
                bottom: 16,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    borderRadius: BorderRadius.circular(18),
                    onTap: () {
                      HapticFeedback.selectionClick();
                      if (Navigator.of(context).canPop()) {
                        Navigator.of(context).pop();
                      }
                    },
                    child: CircleAvatar(
                      radius: 18,
                      backgroundColor: Colors.white,
                      foregroundImage: const AssetImage('assets_media/ava.jpeg'),
                      child: Icon(Icons.person, color: Colors.grey.shade700),
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.notifications_none),
                    color: const Color(0xFF374151),
                    tooltip: 'Notifications',
                  ),
                ],
              ),
            ),
          ),

          // Секции и списки
          ...groupedJobs.entries.expand((entry) {
            final sectionTitle = entry.key;
            final items = entry.value;

            return [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: Text(
                    sectionTitle,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF6B7280),
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
              ),
              SliverList.separated(
                itemBuilder: (context, index) {
                  final job = items[index];
                  return JobCard(
                    job: job,
                    onTap: () {
                      HapticFeedback.lightImpact();
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => JobDetailsPage(job: job),
                        ),
                      );
                    },
                  );
                },
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemCount: items.length,
              ),
            ];
          }),

          SliverToBoxAdapter(
            child: SizedBox(height: MediaQuery.of(context).padding.bottom + 16),
          ),
        ],
      ),
    );
  }
}

class JobCard extends StatelessWidget {
  const JobCard({super.key, required this.job, this.onTap});

  final Job job;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Material(
        color: Colors.white,
        elevation: 13,
        borderRadius: BorderRadius.circular(22),
        clipBehavior: Clip.antiAlias, // чтобы риппл и содержимое обрезались по радиусу
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 28),
            child: Stack(
              children: [
                // Базовый контент
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 22,
                      backgroundColor: const Color(0xFFE6F0FF),
                      foregroundImage:
                      (job.logoAsset != null) ? AssetImage(job.logoAsset!) : null,
                      child: Text(
                        job.company.characters.first.toUpperCase(),
                        style: const TextStyle(
                          color: Color(0xFF3B82F6),
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            job.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF1F2937),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            job.company,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Color(0xFF6B7280),
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 8),
                          if (job.tag.isNotEmpty) _MiniChip(text: job.tag),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                  ],
                ),

                // Статус в правом верхнем углу
                Positioned(
                  right: 0,
                  top: 0,
                  child: _StatusBadge(status: job.status),
                ),

                // Зарплата в правом нижнем углу
                Positioned(
                  right: 0,
                  bottom: 8,
                  child: Text(
                    job.salary,
                    style: const TextStyle(
                      color: Color(0xFF6B7280),
                      fontWeight: FontWeight.w700,
                      fontSize: 12.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MiniChip extends StatelessWidget {
  const _MiniChip({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFEFF6FF),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFF6B7280),
          fontWeight: FontWeight.w700,
          fontSize: 12,
        ),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.status});
  final JobStatus status;

  @override
  Widget build(BuildContext context) {
    switch (status) {
      case JobStatus.applied:
        return _badge(
          label: 'Applied',
          color: const Color(0xFF22C55E),
          icon: Icons.check_circle,
        );
      case JobStatus.expires:
        return _badge(
          label: 'Expires Soon',
          color: const Color(0xFFF59E0B),
          icon: Icons.warning_amber_rounded,
        );
      case JobStatus.none:
        return const SizedBox.shrink();
    }
  }

  Widget _badge({
    required String label,
    required Color color,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: Colors.white),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}