import '../models/models.dart';
import 'seed_1ac.dart';
import 'seed_2ac.dart';
import 'seed_3ac.dart';
import 'seed_exercises_exams.dart';

class MoroccanCurriculumSeed {
  static const List<StudyLevel> levels = [
    StudyLevel(
      id: '1ac',
      nameAr: 'الأولى إعدادي',
      shortName: '1 إعدادي',
      descriptionAr: 'السنة الأولى من التعليم الثانوي الإعدادي - المقرر المغربي الرسمي',
      orderIndex: 1,
    ),
    StudyLevel(
      id: '2ac',
      nameAr: 'الثانية إعدادي',
      shortName: '2 إعدادي',
      descriptionAr: 'السنة الثانية من التعليم الثانوي الإعدادي - المقرر المغربي الرسمي',
      orderIndex: 2,
    ),
    StudyLevel(
      id: '3ac',
      nameAr: 'الثالثة إعدادي',
      shortName: '3 إعدادي',
      descriptionAr: 'السنة الثالثة إعدادي - سنة الإشهاد والامتحان الموحد المحلي والجهوي',
      orderIndex: 3,
    ),
  ];

  static List<Subject> get subjects {
    final List<Subject> list = [];
    for (final lvl in ['1ac', '2ac', '3ac']) {
      list.addAll([
        Subject(
          id: '${lvl}_arabic',
          levelId: lvl,
          nameAr: 'اللغة العربية',
          nameFr: 'Langue Arabe',
          iconName: 'menu_book',
          colorHex: 0xFF0D7377,
          descriptionAr: 'النصوص القرائية، الدرس اللغوي، التعبير والإنشاء',
          orderIndex: 1,
        ),
        Subject(
          id: '${lvl}_french',
          levelId: lvl,
          nameAr: 'اللغة الفرنسية',
          nameFr: 'Langue Française',
          iconName: 'translate',
          colorHex: 0xFF1565C0,
          descriptionAr: 'Lecture, Langue et Communication, Production écrite',
          orderIndex: 2,
        ),
        Subject(
          id: '${lvl}_english',
          levelId: lvl,
          nameAr: 'اللغة الإنجليزية',
          nameFr: 'English',
          iconName: 'language',
          colorHex: 0xFF6A1B9A,
          descriptionAr: 'Vocabulary, Grammar, Reading & Writing',
          orderIndex: 3,
        ),
        Subject(
          id: '${lvl}_math',
          levelId: lvl,
          nameAr: 'الرياضيات',
          nameFr: 'Mathématiques',
          iconName: 'calculate',
          colorHex: 0xFFD84315,
          descriptionAr: 'الأنشطة العددية، الهندسة، الدوال والإحصاء',
          orderIndex: 4,
        ),
        Subject(
          id: '${lvl}_physics',
          levelId: lvl,
          nameAr: 'الفيزياء والكيمياء',
          nameFr: 'Physique-Chimie',
          iconName: 'science',
          colorHex: 0xFF00838F,
          descriptionAr: 'المادة والكهرباء والضوء والميكانيك',
          orderIndex: 5,
        ),
        Subject(
          id: '${lvl}_svt',
          levelId: lvl,
          nameAr: 'علوم الحياة والأرض',
          nameFr: 'SVT',
          iconName: 'biotech',
          colorHex: 0xFF2E7D32,
          descriptionAr: 'البيئة، الجيولوجيا، وظائف الربط والاقتيات والمناعة',
          orderIndex: 6,
        ),
        Subject(
          id: '${lvl}_social',
          levelId: lvl,
          nameAr: 'الاجتماعيات',
          nameFr: 'Histoire-Géo & Éducation à la Citoyenneté',
          iconName: 'public',
          colorHex: 0xFFAD1457,
          descriptionAr: 'التاريخ، الجغرافيا، والتربية على المواطنة',
          orderIndex: 7,
        ),
        Subject(
          id: '${lvl}_islamic',
          levelId: lvl,
          nameAr: 'التربية الإسلامية',
          nameFr: 'Éducation Islamique',
          iconName: 'mosque',
          colorHex: 0xFF558B2F,
          descriptionAr: 'المداخل الخمسة: التزكية، الاقتداء، الاستجابة، القسط، الحكمة',
          orderIndex: 8,
        ),
        Subject(
          id: '${lvl}_pe',
          levelId: lvl,
          nameAr: 'التربية البدنية',
          nameFr: 'Éducation Physique',
          iconName: 'sports_soccer',
          colorHex: 0xFFEF6C00,
          descriptionAr: 'الأنشطة الرياضية الفردية والجماعية واللياقة البدنية',
          orderIndex: 9,
        ),
        Subject(
          id: '${lvl}_tech',
          levelId: lvl,
          nameAr: 'التكنولوجيا والمعلوميات',
          nameFr: 'Technologie & Informatique',
          iconName: 'computer',
          colorHex: 0xFF37474F,
          descriptionAr: 'المعلوميات، الخوارزميات، والتكنولوجيا الصناعية',
          orderIndex: 10,
        ),
      ]);
    }
    return list;
  }

  static final List<Lesson> lessons = [
    ...lessons1AC,
    ...lessons2AC,
    ...lessons3AC,
  ];

  static final List<Exercise> exercises = allSeedExercises;

  static final List<Exam> exams = allSeedExams;

  static final List<AppNotification> initialNotifications = [
    AppNotification(
      id: 'notif_1',
      title: 'مرحباً بك في إعدادي | E3DADI v1.1.0',
      body: 'تم إضافة مكتبة موسعة من دروس المستويات الثلاثة مع عشرات التمارين والامتحانات التفاعلية!',
      type: 'reminder',
      createdAt: '2026-12-25',
    ),
    AppNotification(
      id: 'notif_2',
      title: 'تم إضافة نماذج الامتحان الموحد المحلي والجهوي',
      body: 'تصفح امتحانات الثالثة إعدادي مع سلم التنقيط والتصحيح النموذجي داخل التطبيق.',
      type: 'exam',
      createdAt: '2026-12-24',
    ),
    AppNotification(
      id: 'notif_3',
      title: 'تذكير بالمراجعة اليومية',
      body: 'خصّص 20 دقيقة اليوم لإنجاز سلسلة تمارين المتطابقات الهامة!',
      type: 'reminder',
      createdAt: '2026-12-23',
    ),
  ];
}
