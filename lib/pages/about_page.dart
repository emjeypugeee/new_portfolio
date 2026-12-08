import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:portfolio_v2/widgets/about_page_widgets/education_card.dart';
import 'package:portfolio_v2/widgets/about_page_widgets/image_description.dart';
import 'package:portfolio_v2/widgets/about_page_widgets/stat_card.dart';
import 'package:portfolio_v2/widgets/global_widgets/custom_button.dart';
import 'package:portfolio_v2/widgets/global_widgets/dash_title.dart';
import 'package:portfolio_v2/widgets/global_widgets/skills_container.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final bool isMobile = width < 800;

    const String desc =
        'A passionate App Developer based in Santa Maria, Bulacan Philippines, specializing in Flutter for cross-platform mobile development. I love crafting clean, performant apps with great user experiences.';

    return SizedBox.expand(
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(isMobile ? 20 : 50),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── HERO — profile card + bio ──
              if (isMobile)
                // mobile: stack vertically
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ImageDescription(),
                    const SizedBox(height: 24),
                    _bioSection(context, desc: desc, isMobile: true),
                  ],
                )
              else
                // tablet + desktop: side by side
                Row(
                  spacing: 50,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ImageDescription(),
                    Expanded(
                      child: _bioSection(context, desc: desc, isMobile: false),
                    ),
                  ],
                ),

              const Divider(height: 40),

              // ── STAT CARDS ──
              isMobile
                  ? Column(
                      children: [
                        Row(
                          spacing: 8,
                          children: [
                            Expanded(
                              child: StatCard(
                                number: '2+',
                                label: 'YEARS EXPERIENCE',
                              ),
                            ),
                            Expanded(
                              child: StatCard(
                                number: '6',
                                label: 'PROJECTS BUILT',
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          spacing: 8,
                          children: [
                            Expanded(
                              child: StatCard(number: '1', label: 'CLIENT'),
                            ),
                            Expanded(
                              child: StatCard(
                                number: '∞',
                                label: 'MATCHA CONSUMED',
                              ),
                            ),
                          ],
                        ),
                      ],
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      spacing: 8,
                      children: [
                        Expanded(
                          child: StatCard(
                            number: '2+',
                            label: 'YEARS EXPERIENCE',
                          ),
                        ),
                        Expanded(
                          child: StatCard(number: '7', label: 'PROJECTS BUILT'),
                        ),
                        Expanded(
                          child: StatCard(number: '1', label: 'CLIENT'),
                        ),
                        Expanded(
                          child: StatCard(
                            number: '∞',
                            label: 'MATCHA CONSUMED',
                          ),
                        ),
                      ],
                    ),

              const Divider(height: 40),
              const SizedBox(height: 8),

              // ── EDUCATION + EXPERIENCE ──
              if (isMobile)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DashTitle(title: 'EDUCATION'),
                    const SizedBox(height: 16),
                    EducationCard(
                      textIcon: '🎓',
                      title: 'Bachelor of Science in Information Technology',
                      place: 'STI Colleges · SJDM Bulacan',
                      year: '2022 - 2026',
                    ),
                    const Divider(height: 40),
                    DashTitle(title: 'EXPERIENCE'),
                    const SizedBox(height: 16),
                    ..._timelineItems(context),
                  ],
                )
              else
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          spacing: 20,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            DashTitle(title: 'EDUCATION'),
                            EducationCard(
                              textIcon: '🎓',
                              title:
                                  'Bachelor of Science in Information Technology',
                              place: 'STI Colleges · SJDM Bulacan',
                              year: '2022 - 2026',
                            ),
                          ],
                        ),
                      ),
                      const VerticalDivider(),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 20,
                          children: [
                            DashTitle(title: 'EXPERIENCE'),
                            ..._timelineItems(context),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  // ── extracted so both mobile + desktop share same items ──
  List<Widget> _timelineItems(BuildContext context) {
    return [
      timelineItem(
        context: context,
        date: 'DEC 2026 — Present',
        role: 'Junior Flutter Developer',
        company: 'GearWorx · Philippines',
        isActive: true,
      ),
      timelineItem(
        context: context,
        date: 'AUG 2026 — Present',
        role: 'IT Instructor',
        company: 'STI Colleges',
        isActive: true,
      ),
      timelineItem(
        context: context,
        date: 'DEC 2025 — Present',
        role: 'Flutter Developer Intern',
        company: 'Peddlr Philippines, Inc.',
        isActive: false,
      ),
      timelineItem(
        context: context,
        date: 'FEB 2026 — JUN 2026',
        role: 'IT Intern',
        company: 'PGX Group Inc. · Philippines',
        isActive: false,
      ),
      timelineItem(
        context: context,
        date: 'JUNE 2024 — AUG 2024',
        role: 'IT Intern',
        company: 'KnowlesTI · Singapore',
      ),
      timelineItem(
        context: context,
        date: 'AUG 2022 — DEC 2023',
        role: 'Service Crew',
        company: 'McDonalds · Philippines',
      ),
    ];
  }

  Widget _bioSection(
    BuildContext context, {
    required String desc,
    required bool isMobile,
  }) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: isMobile
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        DashTitle(title: 'ABOUT ME'),
        const SizedBox(height: 12),
        Text.rich(
          TextSpan(
            text: 'Hi, I\'m ',
            style: TextStyle(
              fontSize: isMobile ? 36 : 50,
              fontWeight: FontWeight.bold,
            ),
            children: [
              TextSpan(
                text: 'Mark',
                style: TextStyle(
                  fontSize: isMobile ? 36 : 50,
                  color: colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
        ),
        const SizedBox(height: 12),
        Text(
          desc,
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
          style: TextStyle(color: colorScheme.onSurfaceVariant, height: 1.6),
        ),
        const Divider(height: 32),
        Text(
          'CORE SKILLS',
          style: TextStyle(color: colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
          children: const [
            SkillsContainer(title: 'Flutter'),
            SkillsContainer(title: 'Dart'),
            SkillsContainer(title: 'React'),
            SkillsContainer(title: 'Typescript'),
            SkillsContainer(title: 'Firebase'),
            SkillsContainer(title: 'Supabase'),
            SkillsContainer(title: 'REST APIs'),
            SkillsContainer(title: 'Git'),
            SkillsContainer(title: 'Github'),
            SkillsContainer(title: 'GitLab'),
            SkillsContainer(title: 'BitBucket'),
            SkillsContainer(title: 'CI/CD'),
            SkillsContainer(title: 'AWS Cloud Services'),
            SkillsContainer(title: 'Jira'),
          ],
        ),
        const SizedBox(height: 20),
        if (isMobile)
          Wrap(
            spacing: 12,
            runSpacing: 12,
            alignment: WrapAlignment.center,
            children: [
              CustomButton(
                title: 'View Projects →',
                onTap: () => context.go('/project'),
                isActive: true,
              ),
              CustomButton(title: 'Download CV ↓', isActive: false),
            ],
          )
        else
          Row(
            spacing: 20,
            children: [
              CustomButton(
                title: 'View Projects →',
                onTap: () => context.go('/project'),
                isActive: true,
              ),
              CustomButton(title: 'Download CV ↓', isActive: false),
            ],
          ),
      ],
    );
  }

  Widget timelineItem({
    required BuildContext context,
    required String date,
    required String role,
    required String company,
    bool isActive = false,
  }) {
    final colorScheme = Theme.of(context).colorScheme;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isActive ? colorScheme.primary : Colors.transparent,
                  border: Border.all(
                    color: isActive
                        ? colorScheme.primary
                        : colorScheme.onSurfaceVariant,
                    width: 1.5,
                  ),
                ),
              ),
              Expanded(
                child: Container(width: 1.5, color: colorScheme.outlineVariant),
              ),
            ],
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    date,
                    style: TextStyle(color: colorScheme.primary, fontSize: 12),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    role,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    company,
                    style: TextStyle(
                      color: colorScheme.onSurfaceVariant,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
