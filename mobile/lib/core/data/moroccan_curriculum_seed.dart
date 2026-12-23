import '../models/models.dart';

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
    // ================= 1AC =================
    Lesson(
      id: '1ac_math_1',
      levelId: '1ac',
      subjectId: '1ac_math',
      term: 1,
      unitTitle: 'الوحدة 1: الأعداد الصحيحة والعشرية',
      title: 'العمليات على الأعداد الصحيحة والعشرية',
      summary: 'تعلّم ترتيب العمليات الحسابية (الأقواس، الضرب والقسمة قبل الجمع والطرح) وتطبيق خاصية التوزيعية.',
      explanation:
          'في سلسلة عمليات بدون أقواس تحتوي على الجمع والطرح فقط أو الضرب والقسمة فقط، ننجز العمليات من اليسار إلى اليمين.\n'
          'أما إذا تضمنت السلسلة عمليات مختلفة، فإن الأولوية تكون للضرب والقسمة قبل الجمع والطرح.\n'
          'في سلسلة عمليات بأقواس، ننجز أولاً العمليات الموجودة داخل الأقواس الداخلية ثم الخارجية.',
      rules: [
        'الأولوية للأقواس أولاً ثم الضرب والقسمة ثم الجمع والطرح.',
        'خاصية التوزيعية: k × (a + b) = k × a + k × b',
        'خاصية التوزيعية في الطرح: k × (a - b) = k × a - k × b',
      ],
      examples: [
        'A = 12 + 3 × 4 = 12 + 12 = 24',
        'B = (15 - 5) × 2 = 10 × 2 = 20',
        'C = 5 × (10 + 2) = 5 × 10 + 5 × 2 = 50 + 10 = 60',
      ],
      tables: [
        LessonTableData(
          title: 'جدول أولوية العمليات الحسابية',
          headers: ['الرتبة', 'العملية', 'مثال'],
          rows: [
            ['1', 'ما بداخل الأقواس', '(4 + 2) × 3 = 18'],
            ['2', 'الضرب والقسمة', '5 + 2 × 3 = 11'],
            ['3', 'الجمع والطرح (من اليسار)', '10 - 3 + 2 = 9'],
          ],
        ),
      ],
      comprehensionQuestions: [
        ComprehensionQuestion(
          question: 'ما هي نتيجة العملية: 4 + 6 × 2 ؟',
          answer: '16 لأن الضرب يسبق الجمع (6 × 2 = 12 ثم 4 + 12 = 16).',
        ),
        ComprehensionQuestion(
          question: 'كيف نبسط التعبير 7 × (10 + 3) باستعمال التوزيعية؟',
          answer: '7 × 10 + 7 × 3 = 70 + 21 = 91.',
        ),
      ],
      keywords: ['أعداد عشرية', 'أولوية العمليات', 'التوزيعية', 'رياضيات أولى إعدادي'],
      isDownloaded: true,
      createdAt: '2026-09-10',
    ),
    Lesson(
      id: '1ac_math_2',
      levelId: '1ac',
      subjectId: '1ac_math',
      term: 1,
      unitTitle: 'الوحدة 2: الهندسة المستوية',
      title: 'المستقيم وأجزاؤه',
      summary: 'التعرف على المستقيم، نصف المستقيم، القطعة، الأوضاع النسبية لمستقيمين (التوازي والتعامد).',
      explanation:
          'المستقيم مجموعة غير منتهية من النقط المستقيمية وليس له بداية ولا نهاية. من نقطتين مختلفتين A و B يمر مستقيم وحيد نرمز له بـ (AB).\n'
          'القطعة [AB] هي جزء من المستقيم محدودة بالنقطتين A و B.\n'
          'يكون مستقيمان متوازيين إذا لم يشتركا في أي نقطة أو كانا منطبقين، ويكونان متعامدين إذا تقاطعا مكونين زاوية قائمة.',
      rules: [
        'من نقطتين مختلفتين يمر مستقيم وحيد.',
        'المستقيمان العموديان على نفس المستقيم متوازيان.',
        'إذا كان مستقيمان متوازيين، فكل مستقيم عمودي على أحدهما يكون عمودياً على الآخر.',
      ],
      examples: [
        'إذا كان (D1) ⊥ (Δ) و (D2) ⊥ (Δ) فإن (D1) // (D2).',
        'القطعة [AB] طولها يكتب AB بدون معقوفتين.',
      ],
      tables: [
        LessonTableData(
          title: 'الرموز الهندسية الأساسية',
          headers: ['الشكل الهندسي', 'الرمز', 'الخاصية'],
          rows: [
            ['مستقيم', '(AB)', 'غير محدود من الجهتين'],
            ['نصف مستقيم', '[AB)', 'محدود من A فقط'],
            ['قطعة', '[AB]', 'محدودة من A و B'],
          ],
        ),
      ],
      comprehensionQuestions: [
        ComprehensionQuestion(
          question: 'ما هي العلاقة بين مستقيمين عموديين على نفس المستقيم؟',
          answer: 'هما مستقيمان متوازيان.',
        ),
      ],
      keywords: ['المستقيم', 'التوازي', 'التعامد', 'القطعة'],
      createdAt: '2026-09-15',
    ),
    Lesson(
      id: '1ac_arabic_1',
      levelId: '1ac',
      subjectId: '1ac_arabic',
      term: 1,
      unitTitle: 'الدرس اللغوي - الدورة الأولى',
      title: 'المجرد والمزيد',
      summary: 'التمييز بين الفعل المجرد الثلاثي والرباعي والفعل المزيد بحرف أو حرفين أو ثلاثة أحرف.',
      explanation:
          'الفعل المجرد هو ما كانت جميع حروفه أصلية في صيغة الماضي مع الضمير (هو)، مثل: كَتَبَ، دَحْرَجَ.\n'
          'الفعل المزيد هو ما زيد فيه حرف أو أكثر على حروفه الأصلية. وأشهر حروف الزيادة مجموعة في عبارة (سألتمونيها).',
      rules: [
        'المجرد نوعان: مجرد ثلاثي (فَعَلَ) ومجرد رباعي (فَعْلَلَ).',
        'المزيد الثلاثي يكون بزيادة حرف (أَفْعَلَ، فَعَّلَ، فَاعَلَ)، أو حرفين (اِنْفَعَلَ، اِفْتَعَلَ، تَفَعَّلَ...)، أو ثلاثة أحرف (اِسْتَفْعَلَ).',
        'لمعرفة حروف الزيادة نرد الفعل إلى الماضي مع الضمير (هو).',
      ],
      examples: [
        'خَرَجَ ← مجرد ثلاثي.',
        'أَخْرَجَ ← مزيد بحرف واحد (الهمزة).',
        'اِسْتَخْرَجَ ← مزيد بثلاثة أحرف (الألف والسين والتاء).',
      ],
      tables: [
        LessonTableData(
          title: 'أوزان الفعل المزيد الثلاثي',
          headers: ['عدد حروف الزيادة', 'الوزن', 'مثال'],
          rows: [
            ['حرف واحد', 'أَفْعَلَ / فَعَّلَ / فَاعَلَ', 'أَكْرَمَ / قَدَّمَ / شَارَكَ'],
            ['حرفان', 'اِنْفَعَلَ / اِفْتَعَلَ', 'اِنْكَسَرَ / اِجْتَمَعَ'],
            ['ثلاثة أحرف', 'اِسْتَفْعَلَ', 'اِسْتَغْفَرَ'],
          ],
        ),
      ],
      comprehensionQuestions: [
        ComprehensionQuestion(
          question: 'هل الفعل (يَسْتَقْبِلُ) مجرد أم مزيد؟ ولماذا؟',
          answer: 'مزيد بثلاثة أحرف، لأن ماضيه مع (هو) هو: اِسْتَقْبَلَ (أصله قَبِلَ).',
        ),
      ],
      keywords: ['المجرد', 'المزيد', 'سألتمونيها', 'اللغة العربية'],
      createdAt: '2026-09-12',
    ),
    Lesson(
      id: '1ac_physics_1',
      levelId: '1ac',
      subjectId: '1ac_physics',
      term: 1,
      unitTitle: 'المادة والبيئة',
      title: 'الماء في الطبيعة والحالات الثلاث للمادة',
      summary: 'التعرف على مصادر الماء ودورته في الطبيعة وخصائص الحالات الفيزيائية الثلاث: الصلبة والسائلة والغازية.',
      explanation:
          'يوجد الماء في الطبيعة في ثلاث حالات فيزيائية: صلبة (الجليد والثلج)، سائلة (البحار والأنهار والأمطار)، وغازية (بخار الماء غير المرئي).\n'
          'يتميز الجسم الصلب المتراص بشكل خاص وحجم محدد، بينما يأخذ السائل شكل الإناء الذي يوضع فيه وله سطح حر أفقي، أما الغاز فليس له شكل ولا حجم خاصان وهو قابل للانضغاط والتوسع.',
      rules: [
        'الجسم الصلب: له شكل خاص وحجم محدد.',
        'الجسم السائل: يأخذ شكل الإناء وسطحه الحر مستوٍ وأفقي.',
        'الجسم الغازي: يشغل كل الحجم المتاح وهو قابل للانضغاط والتوسع.',
      ],
      examples: [
        'مكعب السكر جسم صلب متراص، أما الدقيق فجسم صلب غير متراص.',
        'عند إمالة كأس به ماء، يبقى السطح الحر للماء أفقياً دائماً.',
      ],
      tables: [
        LessonTableData(
          title: 'مقارنة الحالات الثلاث للمادة',
          headers: ['الحالة', 'الشكل الخاص', 'الحجم الخاص', 'مثال'],
          rows: [
            ['صلبة', 'نعم (للمتراص)', 'نعم', 'قطعة جليد'],
            ['سائلة', 'لا', 'نعم', 'ماء، زيت'],
            ['غازية', 'لا', 'لا', 'هواء، بخار الماء'],
          ],
        ),
      ],
      comprehensionQuestions: [
        ComprehensionQuestion(
          question: 'لماذا يعتبر الهواء غازاً قابلاً للانضغاط؟',
          answer: 'لأن جزيئاته متباعدة ويمكن تقليص حجمه بالضغط عليه في محقنة مغلقة.',
        ),
      ],
      keywords: ['الحالات الثلاث', 'الماء', 'فيزياء أولى إعدادي'],
      createdAt: '2026-09-18',
    ),
    Lesson(
      id: '1ac_svt_1',
      levelId: '1ac',
      subjectId: '1ac_svt',
      term: 1,
      unitTitle: 'العلاقات بين الكائنات الحية وتفاعلها مع الوسط',
      title: 'استكشاف وسط طبيعي',
      summary: 'التعرف على مكونات الوسط الطبيعي (المكونات الحية واللاحية) ووسائل استكشافه.',
      explanation:
          'يتكون كل وسط طبيعي (غابة، ضاية، شاطئ...) من مكونات حية (حيوانات، نباتات، كائنات مجهرية) ومكونات غير حية أو فيزيائية-كيميائية (التربة، الماء، الهواء، الإضاءة، درجة الحرارة).',
      rules: [
        'الوسط الطبيعي = مكونات إحيائية (حيوانات ونباتات ومتعضيات مجهرية) + مكونات لا إحيائية (ماء، تربة، هواء، حرارة).',
        'الخلية هي الوحدة التركيبية والوظيفية لجميع الكائنات الحية.',
      ],
      examples: [
        'في الغابة: الأشجار والطيور مكونات حية، بينما الصخور والهواء مكونات غير حية.',
      ],
      tables: [],
      comprehensionQuestions: [
        ComprehensionQuestion(
          question: 'ما هي الوحدة الأساسية لتركيب الكائنات الحية؟',
          answer: 'الخلية (وتتكون أساساً من غشاء سيتوبلازمي وسيتوبلازم ونواة).',
        ),
      ],
      keywords: ['الوسط الطبيعي', 'الخلية', 'علوم الحياة والأرض'],
      createdAt: '2026-09-20',
    ),
    Lesson(
      id: '1ac_french_1',
      levelId: '1ac',
      subjectId: '1ac_french',
      term: 1,
      unitTitle: 'Période 1 : Le conte',
      title: 'La structure du conte (البنية السردية للحكاية)',
      summary: 'Identifier les 5 étapes du schéma narratif dans un conte : situation initiale, élément perturbateur, péripéties, dénouement, situation finale.',
      explanation:
          'Le conte est un récit imaginaire. Il suit généralement un schéma narratif composé de cinq étapes essentielles. Les temps verbaux les plus utilisés sont l\'imparfait (pour la description et la situation initiale) et le passé simple (pour les actions soudaines et les péripéties).',
      rules: [
        '1. Situation initiale (وضعية البداية): Il était une fois... (Imparfait).',
        '2. Élément perturbateur (الحدث المخل): Un jour, tout à coup... (Passé simple).',
        '3. Péripéties (الأحداث المتسلسلة): Les actions du héros.',
        '4. Dénouement (الحل) & Situation finale (الوضعية النهائية).',
      ],
      examples: [
        '« Il était une fois un bûcheron qui vivait dans une forêt. » → Situation initiale.',
        '« Un jour, un loup apparut devant lui. » → Élément perturbateur.',
      ],
      tables: [],
      comprehensionQuestions: [
        ComprehensionQuestion(
          question: 'Quel temps verbal utilise-t-on pour la situation initiale ?',
          answer: 'On utilise l\'imparfait.',
        ),
      ],
      keywords: ['conte', 'schéma narratif', 'imparfait', 'passé simple'],
      createdAt: '2026-09-22',
    ),
    Lesson(
      id: '1ac_islamic_1',
      levelId: '1ac',
      subjectId: '1ac_islamic',
      term: 1,
      unitTitle: 'مدخل التزكية',
      title: 'العقيدة الصحيحة والعقائد الفاسدة',
      summary: 'مفهوم العقيدة الصحيحة المبنية على توحيد الله تعالى وأثرها في سلوك المسلم.',
      explanation:
          'العقيدة الصحيحة هي التصديق الجازم بوجود الله تعالى ووحدانيته، وملائكته، وكتبه، ورسله، واليوم الآخر، والقدر خيره وشره. وهي تحرر الإنسان من الخرافة والشرك وتمنحه الطمأنينة.',
      rules: [
        'أركان الإيمان الستة أساس العقيدة الصحيحة.',
        'التوحيد هو إفراد الله بالربوبية والألوهية والأسماء والصفات.',
      ],
      examples: [
        'الابتعاد عن السحر والشعوذة والتعلق بالله وحده في الدعاء والرجاء.',
      ],
      tables: [],
      comprehensionQuestions: [
        ComprehensionQuestion(
          question: 'ما أثر العقيدة الصحيحة في حياة التلميذ؟',
          answer: 'تمنحه السكينة والثقة بالنفس وتدفعه إلى الاجتهاد والأخلاق الحسنة.',
        ),
      ],
      keywords: ['العقيدة الصحيحة', 'أركان الإيمان', 'التربية الإسلامية'],
      createdAt: '2026-09-24',
    ),

    // ================= 2AC =================
    Lesson(
      id: '2ac_math_1',
      levelId: '2ac',
      subjectId: '2ac_math',
      term: 1,
      unitTitle: 'الأعداد الجذرية',
      title: 'تقديم ومقارنة الأعداد الجذرية',
      summary: 'تعريف العدد الجذري a/b واختزاله وتوحيد المقامات ومقارنة عددين جذريين.',
      explanation:
          'العدد الجذري هو خارج عدد صحيح نسبي a على عدد صحيح نسبي غير منعدم b، ونكتبه a/b.\n'
          'لجمع أو طرح أو مقارنة عددين جذريين، نقوم بتوحيد مقاميهما باستعمال المضاعف المشترك الأصغر.',
      rules: [
        'a/b = (a × k) / (b × k) حيث k ≠ 0.',
        'العدد الجذري (-a)/(-b) = a/b (موجب).',
        'العدد الجذري (-a)/b = a/(-b) = -(a/b) (سالب).',
      ],
      examples: [
        'اختزال: 18/24 = (18 ÷ 6)/(24 ÷ 6) = 3/4.',
        'مقارنة: 2/3 و 5/6 ← نوحد المقام: 2/3 = 4/6، وبما أن 4 < 5 فإن 2/3 < 5/6.',
      ],
      tables: [],
      comprehensionQuestions: [
        ComprehensionQuestion(
          question: 'ما هو مقلوب العدد الجذري -3/5 ؟',
          answer: 'مقلوبه هو -5/3 (نحتفظ بالإشارة ونقلب البسط والمقام).',
        ),
      ],
      keywords: ['الأعداد الجذرية', 'الاختزال', 'توحيد المقام', 'ثانية إعدادي'],
      isDownloaded: true,
      createdAt: '2026-09-14',
    ),
    Lesson(
      id: '2ac_math_2',
      levelId: '2ac',
      subjectId: '2ac_math',
      term: 1,
      unitTitle: 'الهندسة المستوية',
      title: 'التماثل المحوري',
      summary: 'تعريف مماثلة نقطة بالنسبة لمستقيم، وخواص الحفاظ على المسافة والزوايا والاستقامية.',
      explanation:
          'تكون النقطة M\' مماثلة النقطة M بالنسبة لمستقيم (Δ) إذا كان (Δ) هو واسط القطعة [MM\']، أي عمودي عليها ويمر من منتصفها.\n'
          'التماثل المحوري يحافظ على المسافة، استقامية النقط، قياس الزوايا، والمساحات.',
      rules: [
        'إذا كانت M تنتمي إلى محور التماثل (Δ) فإن مماثلتها هي نفسها M.',
        'مماثل مستقيم هو مستقيم يوازيه إذا كان يوازي محور التماثل.',
        'مماثلة دائرة مركزها O وشعاعها R هي دائرة مركزها O\' (مماثل O) ولها نفس الشعاع R.',
      ],
      examples: [
        'إذا كان AB = 5 cm فإن مماثلتها A\'B\' = 5 cm لأن التماثل المحوري يحافظ على المسافة.',
      ],
      tables: [],
      comprehensionQuestions: [
        ComprehensionQuestion(
          question: 'هل يغير التماثل المحوري قياس الزوايا؟',
          answer: 'لا، التماثل المحوري يحافظ على قياس الزوايا.',
        ),
      ],
      keywords: ['التماثل المحوري', 'واسط قطعة', 'هندسة'],
      createdAt: '2026-09-20',
    ),
    Lesson(
      id: '2ac_physics_1',
      levelId: '2ac',
      subjectId: '2ac_physics',
      term: 1,
      unitTitle: 'المادة والهواء',
      title: 'الهواء من حولنا ومكوناته',
      summary: 'خصائص الغلاف الجوي ومكونات الهواء (ثنائي الأزوت 78% وثنائي الأوكسجين 21%).',
      explanation:
          'يحيط بالأرض غلاف جوي يتكون من عدة طبقات (التروبوسفير، الستراتوسفير، الميزوسفير، التيرموسفير).\n'
          'الهواء خليط غازي متجانس يتكون أساساً من 78% من ثنائي الأزوت (N2) و21% من ثنائي الأوكسجين (O2) و1% من غازات أخرى (أرغون، ثنائي أوكسيد الكربون، بخار الماء).',
      rules: [
        'حجم ثنائي الأوكسجين يمثل تقريباً خمس (1/5) حجم الهواء.',
        'حجم ثنائي الأزوت يمثل تقريباً أربعة أخماس (4/5) حجم الهواء.',
        'للهواء كتلة: كتلة 1 لتر من الهواء في الظروف الاعتيادية تساوي حوالي 1.3 غرام.',
      ],
      examples: [
        'حساب حجم الأوكسجين في غرفة حجمها 50 m³: V(O2) = 50 × 21/100 = 10.5 m³.',
      ],
      tables: [
        LessonTableData(
          title: 'النسب الحجمية لمكونات الهواء',
          headers: ['الغاز', 'الصيغة', 'النسبة المئوية'],
          rows: [
            ['ثنائي الأزوت', 'N2', '78%'],
            ['ثنائي الأوكسجين', 'O2', '21%'],
            ['غازات أخرى', 'CO2, Ar...', '1%'],
          ],
        ),
      ],
      comprehensionQuestions: [
        ComprehensionQuestion(
          question: 'ما هو الغاز المسؤول عن الاحتراق والتنفس في الهواء؟',
          answer: 'ثنائي الأوكسجين (O2).',
        ),
      ],
      keywords: ['الهواء', 'الأوكسجين', 'الغلاف الجوي', 'فيزياء ثانية إعدادي'],
      createdAt: '2026-09-17',
    ),
    Lesson(
      id: '2ac_arabic_1',
      levelId: '2ac',
      subjectId: '2ac_arabic',
      term: 1,
      unitTitle: 'الدرس اللغوي - الدورة الأولى',
      title: 'صياغة المثنى وإعرابه',
      summary: 'تعريف المثنى، شروط صياغته، وعلامات إعرابه بالألف رفعاً وبالياء نصباً وجراً.',
      explanation:
          'المثنى اسم يدل على اثنين أو اثنتين بزيادة ألف ونون مكسورة في حالة الرفع، أو ياء ونون مكسورة في حالتي النصب والجر.\n'
          'تحذف نون المثنى عند الإضافة، مثل: جاء تلميذا القسم.',
      rules: [
        'يرفع المثنى بالألف نيابة عن الضمة: حضر التلميذانِ.',
        'ينصب المثنى بالياء نيابة عن الفتحة: قرأت كتابينِ.',
        'يجر المثنى بالياء نيابة عن الكسرة: سلمت على الصديقينِ.',
      ],
      examples: [
        'الطالبان مجتهدان (مبتدأ وخبر مرفوعان بالألف لأنهما مثنى).',
        'كافأت التلميذتين (مفعول به منصوب بالياء لأنه مثنى).',
      ],
      tables: [],
      comprehensionQuestions: [
        ComprehensionQuestion(
          question: 'لماذا حذفت النون في جملة: فتح حارسا المدرسة الباب؟',
          answer: 'لأنه مضاف (والمدرسة مضاف إليه).',
        ),
      ],
      keywords: ['المثنى', 'الإعراب', 'العربية ثانية إعدادي'],
      createdAt: '2026-09-21',
    ),
    Lesson(
      id: '2ac_svt_1',
      levelId: '2ac',
      subjectId: '2ac_svt',
      term: 1,
      unitTitle: 'الظواهر الجيولوجية الباطنية',
      title: 'نظرية زحزحة القارات وتكتونية الصفائح',
      summary: 'براهين ألفريد فيجنر على زحزحة القارات ومفهوم الصفيحة الصخرية.',
      explanation:
          'اقترح العالم ألفريد فيجنر سنة 1912 أن القارات كانت تشكل قارة واحدة عظمى تسمى "بانجيا" (Pangée) ثم تجزأت وتباعدت. واعتمد على 3 براهين: البرهان المورفولوجي (تطابق الحواف)، البرهان الجيولوجي (تشابه الصخور القديمة)، والبرهان المستحاثي (تشابه المستحاثات).',
      rules: [
        'الغلاف الصخري للأرض مقسم إلى 12 صفيحة رئيسية تتحرك فوق الأستينوسفير.',
        'أنواع حدود الصفائح: مناطق التباعد (الذروات الوسط-محيطية)، مناطق التقارب (الطمر والاصطدام).',
      ],
      examples: [
        'تطابق الساحل الشرقي لأمريكا الجنوبية مع الساحل الغربي لإفريقيا.',
      ],
      tables: [],
      comprehensionQuestions: [
        ComprehensionQuestion(
          question: 'اذكر البراهين الثلاثة لنظرية زحزحة القارات.',
          answer: 'البرهان المورفولوجي، البرهان الجيولوجي، والبرهان المستحاثي.',
        ),
      ],
      keywords: ['زحزحة القارات', 'تكتونية الصفائح', 'فيجنر'],
      createdAt: '2026-09-25',
    ),

    // ================= 3AC =================
    Lesson(
      id: '3ac_math_1',
      levelId: '3ac',
      subjectId: '3ac_math',
      term: 1,
      unitTitle: 'الحساب العددي',
      title: 'المتطابقات الهامة والنشر والتعميل',
      summary: 'إتقان النشر والتعميل باستعمال المتطابقات الهامة الثلاث لحل المعادلات وتبسيط التعابير الجبرية.',
      explanation:
          'النشر هو تحويل جداء إلى مجموع أو فرق، بينما التعميل هو تحويل مجموع أو فرق إلى جداء.\n'
          'تعد المتطابقات الهامة من أهم أدوات الرياضيات في الثالثة إعدادي وتستعمل بكثرة في الامتحان الموحد المحلي والجهوي.',
      rules: [
        'المتطابقة الأولى: (a + b)² = a² + 2ab + b²',
        'المتطابقة الثانية: (a - b)² = a² - 2ab + b²',
        'المتطابقة الثالثة: (a - b)(a + b) = a² - b²',
      ],
      examples: [
        'نشر: (x + 3)² = x² + 6x + 9',
        'نشر: (2x - 5)² = 4x² - 20x + 25',
        'تعميل: x² - 16 = x² - 4² = (x - 4)(x + 4)',
      ],
      tables: [
        LessonTableData(
          title: 'ملخص المتطابقات الهامة',
          headers: ['الشكل المعمم', 'الشكل المنشور', 'الاستعمال'],
          rows: [
            ['(a + b)²', 'a² + 2ab + b²', 'مربع مجموع'],
            ['(a - b)²', 'a² - 2ab + b²', 'مربع فرق'],
            ['(a - b)(a + b)', 'a² - b²', 'فرق مربعين'],
          ],
        ),
      ],
      comprehensionQuestions: [
        ComprehensionQuestion(
          question: 'عمّل التعبير التالي: A = 9x² - 25',
          answer: 'A = (3x)² - 5² = (3x - 5)(3x + 5).',
        ),
        ComprehensionQuestion(
          question: 'انشر التعبير: B = (x - 4)²',
          answer: 'B = x² - 8x + 16.',
        ),
      ],
      keywords: ['المتطابقات الهامة', 'النشر', 'التعميل', 'ثالثة إعدادي'],
      isDownloaded: true,
      createdAt: '2026-09-10',
    ),
    Lesson(
      id: '3ac_math_2',
      levelId: '3ac',
      subjectId: '3ac_math',
      term: 1,
      unitTitle: 'الحساب العددي',
      title: 'الجذور المربعة (Les racines carrées)',
      summary: 'تعريف الجذر المربع لعدد موجب، والعمليات على الجذور المربعة وحذف الجذر من المقام.',
      explanation:
          'ليكن a عدداً حقيقياً موجباً. الجذر المربع للعدد a هو العدد الحقيقي الموجب الذي مربعه يساوي a، ونرمز له بـ √a.\n'
          'ملاحظة مهمة: √(a + b) لا يساوي √a + √b أبداً!',
      rules: [
        '(√a)² = a و √(a²) = a (حيث a ≥ 0)',
        '√(a × b) = √a × √b',
        '√(a / b) = √a / √b (حيث b > 0)',
        'لحذف الجذر من المقام: نضرب البسط والمقام في √b أو في المرافق.',
      ],
      examples: [
        'تبسيط: √50 = √(25 × 2) = 5√2',
        'حذف الجذر من المقام: 6/√3 = (6√3)/3 = 2√3',
      ],
      tables: [],
      comprehensionQuestions: [
        ComprehensionQuestion(
          question: 'بسط التعبير: √12 + √27',
          answer: '√(4×3) + √(9×3) = 2√3 + 3√3 = 5√3.',
        ),
      ],
      keywords: ['الجذور المربعة', 'المرافق', 'تبسيط'],
      isDownloaded: true,
      createdAt: '2026-09-16',
    ),
    Lesson(
      id: '3ac_math_3',
      levelId: '3ac',
      subjectId: '3ac_math',
      term: 1,
      unitTitle: 'الهندسة المستوية',
      title: 'مبرهنة فيتاغورس المباشرة والعكسية',
      summary: 'حساب أطوال أضلاع مثلث قائم الزاوية وإثبات تعامد ضلعين باستعمال مبرهنة فيتاغورس.',
      explanation:
          'المباشرة: في كل مثلث قائم الزاوية، مربع طول الوتر يساوي مجموع مربعي طولي ضلعي الزاوية القائمة.\n'
          'العكسية: إذا كان في مثلث مربع طول أطول ضلع يساوي مجموع مربعي طولي الضلعين الآخرين، فإن هذا المثلث قائم الزاوية.',
      rules: [
        'في المثلث ABC القائم الزاوية في A: BC² = AB² + AC²',
        'الوتر هو دائماً الضلع المقابل للزاوية القائمة وأطول ضلع في المثلث.',
      ],
      examples: [
        'ABC قائم في A حيث AB = 3 و AC = 4. إذن BC² = 9 + 16 = 25 ومنه BC = 5.',
      ],
      tables: [],
      comprehensionQuestions: [
        ComprehensionQuestion(
          question: 'هل المثلث الذي أطوال أضلاعه 6 و 8 و 10 قائم الزاوية؟',
          answer: 'نعم، لأن 10² = 100 و 6² + 8² = 36 + 64 = 100.',
        ),
      ],
      keywords: ['فيتاغورس', 'الوتر', 'مثلث قائم الزاوية'],
      createdAt: '2026-10-02',
    ),
    Lesson(
      id: '3ac_math_4',
      levelId: '3ac',
      subjectId: '3ac_math',
      term: 1,
      unitTitle: 'الهندسة المستوية',
      title: 'مبرهنة طاليس المباشرة والعكسية',
      summary: 'حساب الأطوال باستعمال التوازي وإثبات توازي مستقيمين باستعمال تناسبية الأطوال.',
      explanation:
          'إذا كان (MN) // (BC) في المثلث ABC حيث M ∈ (AB) و N ∈ (AC)، فإن النسب التالية متساوية: AM/AB = AN/AC = MN/BC.',
      rules: [
        'المباشرة: التوازي يعطي تساوي النسب (لحساب الأطوال).',
        'العكسية: تساوي النسب + ترتيب النقط يعطي التوازي.',
      ],
      examples: [
        'إذا كان AM = 2, AB = 6, AN = 3 و (MN)//(BC) فإن 2/6 = 3/AC ومنه AC = 9.',
      ],
      tables: [],
      comprehensionQuestions: [
        ComprehensionQuestion(
          question: 'ما هي الشروط اللازمة لتطبيق مبرهنة طاليس العكسية؟',
          answer: 'تساوي نسبتين + استقامية النقط في نفس الترتيب.',
        ),
      ],
      keywords: ['طاليس', 'التوازي', 'تناسبية الأطوال'],
      createdAt: '2026-10-08',
    ),
    Lesson(
      id: '3ac_math_5',
      levelId: '3ac',
      subjectId: '3ac_math',
      term: 2,
      unitTitle: 'الدورة الثانية: المعادلات والدوال',
      title: 'المعادلات والمتراجحات من الدرجة الأولى بمجهول واحد',
      summary: 'حل المعادلات من نوع ax + b = 0 ومعادلات الجداء المنعدم والمتراجحات وتمثيل حلولها على مستقيم مدرج.',
      explanation:
          'لحل معادلة من الدرجة الأولى نعزل المجاهيل في طرف والمعاليم في طرف مع تغيير الإشارة.\n'
          'في المتراجحة، عند الضرب أو القسمة على عدد سالب قطعا، يتغير اتجاه المتفاوتة!',
      rules: [
        'معادلة الجداء: A × B = 0 يعني A = 0 أو B = 0.',
        'في المتراجحة: إذا كان a < 0 فإن ax < b يكافئ x > b/a.',
      ],
      examples: [
        '2x - 6 = 0 ⇔ 2x = 6 ⇔ x = 3.',
        '-3x ≤ 12 ⇔ x ≥ -4 (تغيرت إشارة المتفاوتة).',
      ],
      tables: [],
      comprehensionQuestions: [
        ComprehensionQuestion(
          question: 'متى يتغير رمز الترتيب في المتراجحة؟',
          answer: 'عند ضرب أو قسمة طرفي المتراجحة على عدد سالب.',
        ),
      ],
      keywords: ['المعادلات', 'المتراجحات', 'الدورة الثانية'],
      createdAt: '2026-11-01',
    ),
    Lesson(
      id: '3ac_physics_1',
      levelId: '3ac',
      subjectId: '3ac_physics',
      term: 1,
      unitTitle: 'المواد والكهرباء',
      title: 'الأمثلة لبعض المواد المستعملة في حياتنا اليومية',
      summary: 'التمييز بين الأجسام والمواد، وتصنيف المواد إلى فلزات وزجاج ومواد بلاستيكية.',
      explanation:
          'الجسم يصنع من مادة أو عدة مواد (مثال: النافذة جسم يصنع من الزجاج والخشب والألومنيوم).\n'
          'تصنف المواد الأساسية إلى ثلاث مجموعات رئيسية: الفلزات (الحديد، النحاس، الألومنيوم، الزنك)، المواد البلاستيكية (PE, PVC, PS, PET)، والزجاج.',
      rules: [
        'الفلزات موصلة جيدة للكهرباء والحرارة.',
        'للحديد خاصية الانجذاب نحو المغناطيس، وللنحاس لون أحمر آجوري.',
        'يطفو البولي إيثيلين (PE) فوق الماء العذب، بينما يغرق PVC في الماء العذب والمالح.',
      ],
      examples: [
        'التمييز بين الحديد والألومنيوم: الحديد ينجذب للمغناطيس وكتلته الحجمية 7.8 g/cm³، أما الألومنيوم فخفيف 2.7 g/cm³.',
      ],
      tables: [
        LessonTableData(
          title: 'خواص بعض الفلزات الشائعة',
          headers: ['الفلز', 'اللون', 'الانجذاب للمغناطيس', 'الكتلة الحجمية g/cm³'],
          rows: [
            ['الحديد (Fe)', 'رمادي', 'نعم', '7.8'],
            ['النحاس (Cu)', 'أحمر آجوري', 'لا', '8.9'],
            ['الألومنيوم (Al)', 'رمادي فاتح', 'لا', '2.7'],
            ['الزنك (Zn)', 'رمادي مزرق', 'لا', '7.1'],
          ],
        ),
      ],
      comprehensionQuestions: [
        ComprehensionQuestion(
          question: 'كيف نميز عملياً بين البلاستيك PVC و PE؟',
          answer: 'PE يطفو فوق الماء العذب بينما PVC يغوص في الماء العذب والمالح.',
        ),
      ],
      keywords: ['الفلزات', 'البلاستيك', 'المواد', 'فيزياء ثالثة إعدادي'],
      isDownloaded: true,
      createdAt: '2026-09-11',
    ),
    Lesson(
      id: '3ac_physics_2',
      levelId: '3ac',
      subjectId: '3ac_physics',
      term: 1,
      unitTitle: 'المواد والكهرباء',
      title: 'الذرات والأيونات',
      summary: 'بنية الذرة (النواة والإلكترونات)، والعدد الذري Z، وتكوين الأيونات الموجبة والسالبة.',
      explanation:
          'تتكون الذرة من نواة مركزية موجبة الشحنة تدور حولها إلكترونات سالبة الشحنة تشكل سحابة إلكترونية.\n'
          'الذرة متعادلة كهربائياً لأن عدد الشحنات الموجبة (+Ze) يساوي عدد الشحنات السالبة (-Ze).\n'
          'عندما تفقد الذرة إلكتروناً أو أكثر تصبح أيوناً موجباً (كاتيون)، وعندما تكتسب إلكتروناً أو أكثر تصبح أيوناً سالباً (أنيون).',
      rules: [
        'الشحنة الإجمالية للذرة منعدمة: Q(ذرة) = 0.',
        'الأيون الموجب: ذرة فقدت إلكترونات (مثل Fe²⁺, Al³⁺).',
        'الأيون السالب: ذرة اكتسبت إلكترونات (مثل Cl⁻, O²⁻).',
      ],
      examples: [
        'ذرة الصوديوم Na (Z=11) تفقد إلكتروناً واحداً لتصبح أيون الصوديوم Na⁺ وله 10 إلكترونات.',
      ],
      tables: [],
      comprehensionQuestions: [
        ComprehensionQuestion(
          question: 'ذرة الألومنيوم Al لها Z = 13، كم عدد إلكترونات الأيون Al³⁺ ؟',
          answer: '13 - 3 = 10 إلكترونات لأنها فقدت 3 إلكترونات.',
        ),
      ],
      keywords: ['الذرة', 'الأيون', 'الإلكترونات', 'Z'],
      createdAt: '2026-09-19',
    ),
    Lesson(
      id: '3ac_svt_1',
      levelId: '3ac',
      subjectId: '3ac_svt',
      term: 1,
      unitTitle: 'وظائف الاقتيات والتربية الغذائية',
      title: 'الهضم والامتصاص المعوي',
      summary: 'مراحل الهضم الميكانيكي والكيميائي للأغذية (السكريات، البروتيدات، الدهنيات) ودور الخملات المعوية.',
      explanation:
          'الهضم هو مجموع التحولات الميكانيكية والكيميائية التي تخضع لها الأغذية داخل الأنبوب الهضمي لتحويلها إلى مواد قيت بسيطة قابلة للامتصاص.\n'
          'تتدخل الأنزيمات (مثل الأميلاز اللعابي، البيبسين، الليباز) لتفكيك الجزيئات الكبيرة.',
      rules: [
        'النشا ← (أميلاز) ← مالتوز ← (مالتاز) ← كليكوز.',
        'البروتيدات ← (بروتياز/بيبسين) ← عديد الببتيد ← أحماض أمينية.',
        'الدهنيات ← (ليباز + الصفراء) ← أحماض دهنية + غليسيرول.',
        'الامتصاص المعوي يتم على مستوى الخملات المعوية في المعي الدقيق.',
      ],
      examples: [
        'الماء والأملاح المعدنية والفيتامينات جزيئات صغيرة لا تحتاج إلى هضم وتمتص مباشرة.',
      ],
      tables: [
        LessonTableData(
          title: 'جدول نواتج الهضم النهائية (مواد القيت)',
          headers: ['الغذاء المركب', 'الأنزيم المتدخل', 'ناتج الهضم النهائي'],
          rows: [
            ['النشا', 'أميلاز + مالتاز', 'الكليكوز'],
            ['البروتيدات', 'بيبسين + بيبتيداز', 'الأحماض الأمينية'],
            ['الدهنيات', 'ليباز', 'أحماض دهنية + غليسيرول'],
          ],
        ),
      ],
      comprehensionQuestions: [
        ComprehensionQuestion(
          question: 'لماذا يعتبر المعي الدقيق وسطاً مثالياً للامتصاص؟',
          answer: 'لطوله الكبير، وغناه بالخملات المعوية الدقيقة الجدار والغنية بالشعيرات الدموية واللمفاوية.',
        ),
      ],
      keywords: ['الهضم', 'الامتصاص المعوي', 'مواد القيت', 'SVT 3AC'],
      createdAt: '2026-09-14',
    ),
    Lesson(
      id: '3ac_arabic_1',
      levelId: '3ac',
      subjectId: '3ac_arabic',
      term: 1,
      unitTitle: 'الدرس اللغوي - الدورة الأولى',
      title: 'اسم الفاعل وعمله',
      summary: 'صياغة اسم الفاعل من الثلاثي وغير الثلاثي وشروط عمله عمل فعله المبني للمعلوم.',
      explanation:
          'اسم الفاعل اسم مشتق يدل على من قام بالفعل أو اتصف به.\n'
          'يصاغ من الثلاثي على وزن (فاعِل)، ومن غير الثلاثي على وزن مضارعه بإبدال حرف المضارعة ميماً مضمومة وكسر ما قبل آخره.',
      rules: [
        'من الثلاثي: كَتَبَ ← كاتِب، قَضَى ← قاضٍ.',
        'من غير الثلاثي: اِجْتَهَدَ ← يَجْتَهِدُ ← مُجْتَهِد.',
        'يعمل اسم الفاعل عمل فعله: إذا كان مقترناً بـ (أل) يعمل بدون شرط، وإذا كان مجرداً من (أل) يعمل بشرط أن يدل على الحال أو الاستقبال ويسبق بنفي أو استفهام أو مبتدأ أو موصوف أو نداء.',
      ],
      examples: [
        'الشاهدُ قولَه حقٌ (قولَه: مفعول به لاسم الفاعل الشاهد).',
        'أمُنجِزٌ التلميذُ واجبَه؟',
      ],
      tables: [],
      comprehensionQuestions: [
        ComprehensionQuestion(
          question: 'صغ اسم الفاعل من الفعل (اِسْتَخْرَجَ) وركبه في جملة.',
          answer: 'مُسْتَخْرِج — المهندس مستخرجٌ البترولَ.',
        ),
      ],
      keywords: ['اسم الفاعل', 'المشتقات', 'عمل اسم الفاعل'],
      createdAt: '2026-09-13',
    ),
    Lesson(
      id: '3ac_french_1',
      levelId: '3ac',
      subjectId: '3ac_french',
      term: 1,
      unitTitle: 'Séquence 1 : La correspondance',
      title: 'La lettre conventionnelle et la lettre personnelle',
      summary: 'Distinguer la lettre personnelle de la lettre administrative (conventionnelle) : structure, formules d\'appel et de politesse.',
      explanation:
          'En 3ème année collège, l\'élève apprend à rédiger une lettre conventionnelle (demande d\'autorisation, invitation officielle...) et une lettre personnelle (à un ami ou un proche).',
      rules: [
        'La lettre conventionnelle contient : lieu et date, coordonnées de l\'expéditeur et du destinataire, objet, formule d\'appel (Monsieur le Directeur,), corps de la lettre, formule de politesse, signature.',
        'La lettre personnelle utilise un registre familier ou courant (Cher ami, Amitiés).',
      ],
      examples: [
        'Formule de politesse conventionnelle : « Veuillez agréer, Monsieur le Directeur, l\'expression de mes salutations distinguées. »',
      ],
      tables: [],
      comprehensionQuestions: [
        ComprehensionQuestion(
          question: 'Citez 3 éléments propres à la lettre conventionnelle.',
          answer: 'Les coordonnées du destinataire, l\'objet de la lettre, et la formule de politesse formelle.',
        ),
      ],
      keywords: ['correspondance', 'lettre conventionnelle', 'français 3AC'],
      createdAt: '2026-09-15',
    ),
    Lesson(
      id: '3ac_social_1',
      levelId: '3ac',
      subjectId: '3ac_social',
      term: 1,
      unitTitle: 'التاريخ - الدورة الأولى',
      title: 'أزمة العالم الرأسمالي الكبرى لسنة 1929',
      summary: 'أسباب اندلاع أزمة 1929 في الولايات المتحدة الأمريكية وانتشارها في العالم ونتائجها.',
      explanation:
          'انطلقت الأزمة الاقتصادية الكبرى يوم الخميس الأسود 24 أكتوبر 1929 من بورصة وول ستريت بنيويورك نتيجة فائض الإنتاج والمضاربة المالية، ثم انتقلت إلى باقي القطاعات وإلى أوروبا والمستعمرات (ومنها المغرب) بعد سحب الرساميل الأمريكية.',
      rules: [
        'الأسباب: تضخم الإنتاج الفلاحي والصناعي، المضاربة في البورصة.',
        'النتائج: إفلاس البنوك والمصانع، ارتفاع البطالة، صعود الأنظمة الديكتاتورية.',
        'مواجهة الأزمة: خطة نيو ديل (New Deal) التي أطلقها الرئيس روزفلت سنة 1933.',
      ],
      examples: [
        'تأثر المغرب بالأزمة عبر انخفاض أسعار المنتجات الفلاحية وارتفاع الضرائب في عهد الحماية.',
      ],
      tables: [],
      comprehensionQuestions: [
        ComprehensionQuestion(
          question: 'ما اسم الخطة التي اعتمدها الرئيس الأمريكي روزفلت لمواجهة أزمة 1929؟',
          answer: 'الخطة الجديدة (New Deal).',
        ),
      ],
      keywords: ['أزمة 1929', 'وول ستريت', 'نيو ديل', 'اجتماعيات'],
      createdAt: '2026-09-23',
    ),
    Lesson(
      id: '3ac_islamic_1',
      levelId: '3ac',
      subjectId: '3ac_islamic',
      term: 1,
      unitTitle: 'مدخل التزكية (القرآن الكريم)',
      title: 'سورة الحشر (الشطر الأول): تسبيح الكائنات وإجلاء بني النضير',
      summary: 'دراسة الآيات من 1 إلى 10 من سورة الحشر: القيم المستفادة، المعاني، وأحكام التجويد.',
      explanation:
          'تفتتح سورة الحشر ببيان تسبيح ما في السماوات وما في الأرض لله العزيز الحكيم، ثم تتناول قصة إجلاء يهود بني النضير لنقضهم العهد مع الرسول ﷺ، وتختم بمدح المهاجرين والأنصار على الإيثار والتآخي.',
      rules: [
        'الإيثار: تفضيل الغير على النفس مع الحاجة.',
        'الفيء: ما أُخذ من أموال الكفار بغير قتال، ويصرف في مصالح الأمة.',
        'المؤمن يحفظ العهود والمواثيق ولا يغدر.',
      ],
      examples: [
        'قوله تعالى: ﴿وَيُؤْثِرُونَ عَلَىٰ أَنفُسِهِمْ وَلَوْ كَانَ بِهِمْ خَصَاصَةٌ﴾.',
      ],
      tables: [],
      comprehensionQuestions: [
        ComprehensionQuestion(
          question: 'ما سبب إجلاء بني النضير من المدينة المنورة؟',
          answer: 'نقضهم العهد ومحاولة الغدر برسول الله ﷺ.',
        ),
      ],
      keywords: ['سورة الحشر', 'الإيثار', 'التربية الإسلامية'],
      createdAt: '2026-09-18',
    ),
    Lesson(
      id: '3ac_english_1',
      levelId: '3ac',
      subjectId: '3ac_english',
      term: 1,
      unitTitle: 'Unit 1: Hello & School Life',
      title: 'Verb "To Be", Subject Pronouns & Simple Present',
      summary: 'Mastering basic introductions, countries & nationalities, and daily routines in Simple Present.',
      explanation:
          'In English, we use the Simple Present tense to talk about habits, daily routines, and general facts. With He, She, It we add -s or -es to the base verb.',
      rules: [
        'I am / You are / He, She, It is / We, They are.',
        'Simple Present affirmative: Subject + Verb (+ s/es for 3rd person singular).',
        'Negative: Subject + do not (don\'t) / does not (doesn\'t) + Verb.',
      ],
      examples: [
        'Salma goes to middle school every morning.',
        'They don\'t have Physics on Sunday.',
      ],
      tables: [],
      comprehensionQuestions: [
        ComprehensionQuestion(
          question: 'Complete: Karim ______ (study) English every Tuesday.',
          answer: 'studies (we change y to ies after a consonant).',
        ),
      ],
      keywords: ['Simple Present', 'English 3AC', 'Grammar'],
      createdAt: '2026-09-26',
    ),
    Lesson(
      id: '3ac_tech_1',
      levelId: '3ac',
      subjectId: '3ac_tech',
      term: 1,
      unitTitle: 'الخوارزميات والبرمجة',
      title: 'مقدمة في الخوارزميات والبنيات الشرطية',
      summary: 'مفهوم الخوارزمية، المتغيرات، وبنية الشرط (Si ... Alors ... Sinon).',
      explanation:
          'الخوارزمية هي مجموعة من الخطوات المنطقية المرتبة والواضحة لحل مسألة معينة. تتكون كل خوارزمية من: المعطيات (المدخلات)، المعالجة، والنتائج (المخرجات).',
      rules: [
        'المتغير (Variable): مساحة في الذاكرة لتخزين قيمة قابلة للتغيير.',
        'البنية الشرطية: إذا تحقق الشرط ننفذ التعليمات الأولى، وإلا ننفذ التعليمات البديلة.',
      ],
      examples: [
        'خوارزمية تحديد النجاح: إذا كان المعدل >= 10 فاكتب "ناجح"، وإلا فاكتب "غير ناجح".',
      ],
      tables: [],
      comprehensionQuestions: [
        ComprehensionQuestion(
          question: 'ما هي الأجزاء الثلاثة الرئيسية لأي خوارزمية؟',
          answer: 'المدخلات (المعطيات)، المعالجة، والمخرجات (النتائج).',
        ),
      ],
      keywords: ['الخوارزميات', 'المعلوميات', 'البرمجة'],
      createdAt: '2026-09-28',
    ),
    // Authentic "قيد الإضافة" curriculum placeholders
    Lesson(
      id: '3ac_pe_1',
      levelId: '3ac',
      subjectId: '3ac_pe',
      term: 1,
      unitTitle: 'الرياضات الجماعية',
      title: 'قواعد كرة السلة والعمل الجماعي',
      summary: 'محتوى هذا الدرس قيد الإضافة من طرف الفريق التربوي.',
      explanation: 'هذا الدرس قيد الإعداد والمراجعة وفق التوجيهات التربوية لمادة التربية البدنية والرياضية بالسلك الإعدادي.',
      rules: [],
      examples: [],
      tables: [],
      comprehensionQuestions: [],
      keywords: ['التربية البدنية', 'قيد الإضافة'],
      isComingSoon: true,
      createdAt: '2026-10-01',
    ),
    Lesson(
      id: '2ac_english_1',
      levelId: '2ac',
      subjectId: '2ac_english',
      term: 1,
      unitTitle: 'Unit 1: Family & Hobbies',
      title: 'Present Continuous & Expressing Likes',
      summary: 'محتوى هذا الدرس قيد الإضافة.',
      explanation: 'هذا الدرس قيد الإضافة وسيتم توفيره مع التمارين التفاعلية في أقرب تحديث.',
      rules: [],
      examples: [],
      tables: [],
      comprehensionQuestions: [],
      keywords: ['English', 'قيد الإضافة'],
      isComingSoon: true,
      createdAt: '2026-10-01',
    ),
  ];

  static final List<Exercise> exercises = [
    // 3AC Math Exercises
    Exercise(
      id: 'ex_3ac_math_1',
      levelId: '3ac',
      subjectId: '3ac_math',
      lessonId: '3ac_math_1',
      type: ExerciseType.qcm,
      difficulty: 'easy',
      question: 'ما هو نشر التعبير (x + 5)² ؟',
      options: ['x² + 25', 'x² + 10x + 25', 'x² + 5x + 25', '2x + 10'],
      correctAnswer: 'x² + 10x + 25',
      explanation: 'نطبق المتطابقة الهامة الأولى: (a+b)² = a² + 2ab + b² إذن x² + 2(x)(5) + 5² = x² + 10x + 25.',
      points: 2,
    ),
    Exercise(
      id: 'ex_3ac_math_2',
      levelId: '3ac',
      subjectId: '3ac_math',
      lessonId: '3ac_math_1',
      type: ExerciseType.fillBlank,
      difficulty: 'medium',
      question: 'تعميل التعبير 4x² - 9 يساوي (2x - 3)(......)',
      options: ['2x + 3', '2x - 3', '4x + 3', 'x + 3'],
      correctAnswer: '2x + 3',
      explanation: '4x² - 9 = (2x)² - 3² = (2x - 3)(2x + 3) باستعمال المتطابقة الثالثة.',
      points: 2,
    ),
    Exercise(
      id: 'ex_3ac_math_3',
      levelId: '3ac',
      subjectId: '3ac_math',
      lessonId: '3ac_math_2',
      type: ExerciseType.calculation,
      difficulty: 'medium',
      question: 'احسب وبسط: √18 + √8',
      options: ['√26', '5√2', '6√2', '13'],
      correctAnswer: '5√2',
      explanation: '√18 = √(9×2) = 3√2، و √8 = √(4×2) = 2√2. إذن 3√2 + 2√2 = 5√2.',
      points: 3,
    ),
    Exercise(
      id: 'ex_3ac_math_4',
      levelId: '3ac',
      subjectId: '3ac_math',
      lessonId: '3ac_math_3',
      type: ExerciseType.trueFalse,
      difficulty: 'easy',
      question: 'في المثلث ABC القائم الزاوية في B، العلاقة الصحيحة هي: AC² = AB² + BC².',
      options: ['صحيح', 'خطأ'],
      correctAnswer: 'صحيح',
      explanation: 'بما أن الزاوية القائمة في B، فإن الوتر هو الضلع المقابل [AC]، ومنه AC² = AB² + BC².',
      points: 2,
    ),
    Exercise(
      id: 'ex_3ac_math_5',
      levelId: '3ac',
      subjectId: '3ac_math',
      lessonId: '3ac_math_5',
      type: ExerciseType.application,
      difficulty: 'hard',
      question: 'حل المتراجحة التالية: -2x + 4 > 10',
      options: ['x > -3', 'x < -3', 'x < 3', 'x > 3'],
      correctAnswer: 'x < -3',
      explanation: '-2x > 10 - 4 أي -2x > 6. نقسم على -2 (عدد سالب) فنقلب الرمز: x < -3.',
      points: 4,
    ),

    // 3AC Physics Exercises
    Exercise(
      id: 'ex_3ac_phys_1',
      levelId: '3ac',
      subjectId: '3ac_physics',
      lessonId: '3ac_physics_1',
      type: ExerciseType.qcm,
      difficulty: 'easy',
      question: 'أي من الفلزات التالية يتميز بلونه الأحمر الآجوري؟',
      options: ['الحديد', 'الألومنيوم', 'النحاس', 'الزنك'],
      correctAnswer: 'النحاس',
      explanation: 'النحاس (Cu) فلز يتميز بلونه الأحمر الآجوري، بينما الحديد والألومنيوم والزنك رمادية اللون.',
      points: 2,
    ),
    Exercise(
      id: 'ex_3ac_phys_2',
      levelId: '3ac',
      subjectId: '3ac_physics',
      lessonId: '3ac_physics_2',
      type: ExerciseType.comprehension,
      difficulty: 'medium',
      question: 'ذرة الحديد Fe عددها الذري Z = 26. ما هو عدد إلكترونات الأيون Fe²⁺ ؟',
      options: ['28 إلكتروناً', '26 إلكتروناً', '24 إلكتروناً', '2 إلكترون'],
      correctAnswer: '24 إلكتروناً',
      explanation: 'الأيون Fe²⁺ هو ذرة حديد فقدت إلكترونين (2+)، إذن 26 - 2 = 24 إلكتروناً.',
      points: 3,
    ),

    // 3AC SVT & Arabic
    Exercise(
      id: 'ex_3ac_svt_1',
      levelId: '3ac',
      subjectId: '3ac_svt',
      lessonId: '3ac_svt_1',
      type: ExerciseType.qcm,
      difficulty: 'easy',
      question: 'ما هو الناتج النهائي لهضم البروتيدات على مستوى المعي الدقيق؟',
      options: ['الكليكوز', 'الأحماض الأمينية', 'الأحماض الدهنية', 'المالتوز'],
      correctAnswer: 'الأحماض الأمينية',
      explanation: 'تتفكك البروتيدات إلى عديد الببتيد ثم إلى أحماض أمينية تمتص عبر الخملات المعوية.',
      points: 2,
    ),
    Exercise(
      id: 'ex_3ac_arab_1',
      levelId: '3ac',
      subjectId: '3ac_arabic',
      lessonId: '3ac_arabic_1',
      type: ExerciseType.qcm,
      difficulty: 'medium',
      question: 'اسم الفاعل من الفعل غير الثلاثي (اِسْتَقْبَلَ) هو:',
      options: ['قَابِل', 'مُسْتَقْبَل', 'مُسْتَقْبِل', 'مَقْبُول'],
      correctAnswer: 'مُسْتَقْبِل',
      explanation: 'نأتي بالمضارع (يَسْتَقْبِلُ) ثم نبدل ياء المضارعة ميماً مضمومة ونكسر ما قبل الآخر: مُسْتَقْبِل.',
      points: 2,
    ),

    // 1AC Exercises
    Exercise(
      id: 'ex_1ac_math_1',
      levelId: '1ac',
      subjectId: '1ac_math',
      lessonId: '1ac_math_1',
      type: ExerciseType.calculation,
      difficulty: 'easy',
      question: 'احسب التعبير التالي: A = 20 - 4 × 3',
      options: ['48', '8', '13', '16'],
      correctAnswer: '8',
      explanation: 'الأولوية للضرب: 4 × 3 = 12، ثم الطرح: 20 - 12 = 8.',
      points: 2,
    ),
    Exercise(
      id: 'ex_1ac_math_2',
      levelId: '1ac',
      subjectId: '1ac_math',
      lessonId: '1ac_math_2',
      type: ExerciseType.trueFalse,
      difficulty: 'easy',
      question: 'المستقيمان العموديان على نفس المستقيم يكونان متقاطعين.',
      options: ['صحيح', 'خطأ'],
      correctAnswer: 'خطأ',
      explanation: 'المستقيمان العموديان على نفس المستقيم يكونان متوازيين.',
      points: 2,
    ),
    Exercise(
      id: 'ex_1ac_phys_1',
      levelId: '1ac',
      subjectId: '1ac_physics',
      lessonId: '1ac_physics_1',
      type: ExerciseType.qcm,
      difficulty: 'easy',
      question: 'أي حالة من حالات المادة تتميز بكونها قابلة للانضغاط والتوسع؟',
      options: ['الحالة الصلبة', 'الحالة السائلة', 'الحالة الغازية'],
      correctAnswer: 'الحالة الغازية',
      explanation: 'الغازات لا تملك شكلاً ولا حجماً خاصاً، لذا فهي قابلة للانضغاط والتوسع.',
      points: 2,
    ),

    // 2AC Exercises
    Exercise(
      id: 'ex_2ac_math_1',
      levelId: '2ac',
      subjectId: '2ac_math',
      lessonId: '2ac_math_1',
      type: ExerciseType.calculation,
      difficulty: 'medium',
      question: 'احسب وبسط: 1/3 + 1/6',
      options: ['2/9', '1/2', '3/6', '2/6'],
      correctAnswer: '1/2',
      explanation: 'نوحد المقام: 1/3 = 2/6، ثم 2/6 + 1/6 = 3/6 = 1/2.',
      points: 2,
    ),
    Exercise(
      id: 'ex_2ac_phys_1',
      levelId: '2ac',
      subjectId: '2ac_physics',
      lessonId: '2ac_physics_1',
      type: ExerciseType.fillBlank,
      difficulty: 'easy',
      question: 'يمثل ثنائي الأوكسجين في الهواء نسبة ...... تقريباً.',
      options: ['21%', '78%', '1%', '50%'],
      correctAnswer: '21%',
      explanation: 'يتكون الهواء من 78% ثنائي الأزوت و 21% ثنائي الأوكسجين و 1% غازات أخرى.',
      points: 2,
    ),
  ];

  static final List<Exam> exams = [
    Exam(
      id: 'exam_3ac_math_local_1',
      levelId: '3ac',
      subjectId: '3ac_math',
      category: 'local_unified',
      term: 1,
      academicYear: '2025-2026',
      durationMinutes: 120,
      title: 'الامتحان الموحد المحلي في الرياضيات - دورة يناير',
      questions: [
        ExamQuestion(
          prompt: 'التمرين 1 (النشر والتبسيط): انشر وبسط التعبير A = (x + 2)² - (x - 3)(x + 3)',
          points: 4,
          options: ['4x + 13', '4x - 5', '2x² + 4x + 13', '4x + 4'],
          modelAnswer: 'A = (x² + 4x + 4) - (x² - 9) = x² + 4x + 4 - x² + 9 = 4x + 13',
        ),
        ExamQuestion(
          prompt: 'التمرين 2 (الجذور المربعة): بسط التعبير B = √75 - 2√12 + √3',
          points: 4,
          options: ['2√3', '4√3', '3√3', '√3'],
          modelAnswer: 'B = 5√3 - 2(2√3) + √3 = 5√3 - 4√3 + √3 = 2√3',
        ),
        ExamQuestion(
          prompt: 'التمرين 3 (فيتاغورس): ABC مثلث قائم الزاوية في A حيث AB = 6 cm و AC = 8 cm. احسب BC.',
          points: 6,
          options: ['10 cm', '14 cm', '√100 cm', '12 cm'],
          modelAnswer: 'حسب مبرهنة فيتاغورس المباشرة: BC² = AB² + AC² = 36 + 64 = 100، ومنه BC = 10 cm.',
        ),
        ExamQuestion(
          prompt: 'التمرين 4 (طاليس): في المثلث EFG، M ∈ [EF] و N ∈ [EG] حيث (MN)//(FG) و EM=3, EF=9, FG=12. احسب MN.',
          points: 6,
          options: ['4', '3', '6', '2'],
          modelAnswer: 'حسب مبرهنة طاليس المباشرة: EM/EF = MN/FG أي 3/9 = MN/12 ومنه MN = (3×12)/9 = 4.',
        ),
      ],
      gradingScale: 'التمرين 1: 4 نقط | التمرين 2: 4 نقط | التمرين 3: 6 نقط | التمرين 4: 6 نقط (المجموع 20/20)',
      modelCorrection: '1) A = 4x + 13\n2) B = 2√3\n3) BC = 10 cm\n4) MN = 4',
      viewsCount: 1420,
      isDownloaded: true,
    ),
    Exam(
      id: 'exam_3ac_math_reg_1',
      levelId: '3ac',
      subjectId: '3ac_math',
      category: 'regional_unified',
      term: 2,
      academicYear: '2024-2025',
      durationMinutes: 120,
      title: 'نموذج الامتحان الموحد الجهوي في الرياضيات - الثالثة إعدادي',
      questions: [
        ExamQuestion(
          prompt: 'حل المعادلة: 3x - 7 = x + 5',
          points: 5,
          options: ['x = 6', 'x = -6', 'x = 1', 'x = 12'],
          modelAnswer: '3x - x = 5 + 7 ⇔ 2x = 12 ⇔ x = 6.',
        ),
        ExamQuestion(
          prompt: 'حل المتراجحة: 4x + 2 ≥ 2x - 6',
          points: 5,
          options: ['x ≥ -4', 'x ≤ -4', 'x ≥ 4', 'x ≥ -2'],
          modelAnswer: '4x - 2x ≥ -6 - 2 ⇔ 2x ≥ -8 ⇔ x ≥ -4.',
        ),
        ExamQuestion(
          prompt: 'لتكن الدالة الخطية f(x) = -2x. ما هي صورة العدد 3 بالدالة f ؟',
          points: 5,
          options: ['-6', '6', '-1.5', '1'],
          modelAnswer: 'f(3) = -2 × 3 = -6.',
        ),
        ExamQuestion(
          prompt: 'في معلم متعامد ممنظم، إحداثيتا النقطتين A(1,2) و B(4,6). احسب المسافة AB.',
          points: 5,
          options: ['5', '7', '25', '√7'],
          modelAnswer: 'AB = √((4-1)² + (6-2)²) = √(9 + 16) = √25 = 5.',
        ),
      ],
      gradingScale: '5 نقط لكل تمرين — المجموع 20/20',
      modelCorrection: '1) x = 6\n2) x ≥ -4\n3) f(3) = -6\n4) AB = 5',
      viewsCount: 2150,
    ),
    Exam(
      id: 'exam_3ac_phys_fard1',
      levelId: '3ac',
      subjectId: '3ac_physics',
      category: 'fard_1',
      term: 1,
      academicYear: '2025-2026',
      durationMinutes: 60,
      title: 'الفرض المحروس رقم 1 - الدورة الأولى (الفيزياء والكيمياء)',
      questions: [
        ExamQuestion(
          prompt: 'ما هي الشحنة الكهربائية الإجمالية لأي ذرة متعادلة؟',
          points: 6,
          options: ['منعدمة (0)', 'موجبة (+Ze)', 'سالبة (-Ze)'],
          modelAnswer: 'الشحنة الإجمالية للذرة تساوي صفر لأن شحنة النواة الموجبة تعادل شحنة الإلكترونات السالبة.',
        ),
        ExamQuestion(
          prompt: 'يتأكسد الحديد في الهواء الرطب مكوناً الصدأ. ما اسم الطبقة المتكونة؟',
          points: 7,
          options: ['أوكسيد الحديد الثالث (الصدأ)', 'أوكسيد الألومنيوم (الألومين)', 'كربونات الكالسيوم'],
          modelAnswer: 'تتكون طبقة مسامية بنية تسمى أوكسيد الحديد الثالث Fe2O3.',
        ),
        ExamQuestion(
          prompt: 'محلول مائي له pH = 3. ما طبيعة هذا المحلول؟',
          points: 7,
          options: ['محلول حمضي', 'محلول محايد', 'محلول قاعدي'],
          modelAnswer: 'بما أن pH < 7 فالمحلول حمضي.',
        ),
      ],
      gradingScale: 'التمرين 1: 6 نقط | التمرين 2: 7 نقط | التمرين 3: 7 نقط',
      modelCorrection: '1) منعدمة\n2) أوكسيد الحديد الثالث\n3) محلول حمضي',
      viewsCount: 980,
    ),
    Exam(
      id: 'exam_1ac_math_fard1',
      levelId: '1ac',
      subjectId: '1ac_math',
      category: 'fard_1',
      term: 1,
      academicYear: '2025-2026',
      durationMinutes: 60,
      title: 'الفرض المحروس رقم 1 - الأولى إعدادي (الرياضيات)',
      questions: [
        ExamQuestion(
          prompt: 'احسب: A = 25 - (3 + 2 × 4)',
          points: 10,
          options: ['14', '5', '15', '20'],
          modelAnswer: 'A = 25 - (3 + 8) = 25 - 11 = 14.',
        ),
        ExamQuestion(
          prompt: 'اختزل العدد الكسري: 24 / 36',
          points: 10,
          options: ['2/3', '3/4', '4/6', '1/2'],
          modelAnswer: 'نقسم البسط والمقام على 12: 24/36 = 2/3.',
        ),
      ],
      gradingScale: '10 نقط لكل سؤال',
      modelCorrection: 'A = 14 | 24/36 = 2/3',
      viewsCount: 760,
    ),
    Exam(
      id: 'exam_2ac_math_fard2',
      levelId: '2ac',
      subjectId: '2ac_math',
      category: 'fard_2',
      term: 1,
      academicYear: '2025-2026',
      durationMinutes: 60,
      title: 'الفرض المحروس رقم 2 - الثانية إعدادي (الأعداد الجذرية والتماثل)',
      questions: [
        ExamQuestion(
          prompt: 'احسب: (-3/4) × (8/9)',
          points: 10,
          options: ['-2/3', '2/3', '-24/36', '-1/3'],
          modelAnswer: '(-3 × 8)/(4 × 9) = -24/36 = -2/3.',
        ),
        ExamQuestion(
          prompt: 'مماثلة قطعة طولها 7 cm بالتماثل المحوري هي قطعة طولها:',
          points: 10,
          options: ['7 cm', '14 cm', '3.5 cm'],
          modelAnswer: '7 cm لأن التماثل المحوري يحافظ على المسافة.',
        ),
      ],
      gradingScale: '10 نقط لكل تمرين',
      modelCorrection: '-2/3 | 7 cm',
      viewsCount: 640,
    ),
    Exam(
      id: 'exam_3ac_arabic_past',
      levelId: '3ac',
      subjectId: '3ac_arabic',
      category: 'past',
      term: 1,
      academicYear: '2024-2025',
      durationMinutes: 120,
      title: 'امتحان محلي سابق في اللغة العربية - الثالثة إعدادي',
      questions: [
        ExamQuestion(
          prompt: 'ما وزن اسم المفعول من الفعل الثلاثي (كَتَبَ)؟',
          points: 10,
          options: ['مَكْتُوب (مَفْعُول)', 'كَاتِب (فَاعِل)', 'مَكْتَب (مَفْعَل)'],
          modelAnswer: 'يصاغ اسم المفعول من الثلاثي على وزن مفعول: مَكْتُوب.',
        ),
        ExamQuestion(
          prompt: 'عيّن الممنوع من الصرف لعلة واحدة في ما يلي:',
          points: 10,
          options: ['مساجدُ', 'أحمدُ', 'عثمانُ'],
          modelAnswer: 'مساجدُ لأنه على صيغة منتهى الجموع (مفاعل).',
        ),
      ],
      gradingScale: 'الدرس اللغوي: 20/20',
      modelCorrection: 'مَكْتُوب | مساجدُ',
      viewsCount: 1120,
    ),
    Exam(
      id: 'exam_3ac_svt_mock',
      levelId: '3ac',
      subjectId: '3ac_svt',
      category: 'mock',
      term: 1,
      academicYear: '2025-2026',
      durationMinutes: 60,
      title: 'امتحان تجريبي في علوم الحياة والأرض - الهضم والتنفس',
      questions: [
        ExamQuestion(
          prompt: 'ما هو الكاشف المستعمل للكشف عن وجود النشا؟',
          points: 10,
          options: ['ماء اليود (يعطي لوناً أزرق بنفسجياً)', 'محلول الفهلينغ', 'حمض النيتريك'],
          modelAnswer: 'ماء اليود يتلون بالأزرق البنفسجي بوجود النشا.',
        ),
        ExamQuestion(
          prompt: 'أين تحدث التبادلات الغازية التنفسية على مستوى الرئة؟',
          points: 10,
          options: ['الأسناخ الرئوية', 'القصبة الهوائية', 'الأنف'],
          modelAnswer: 'تحدث التبادلات الغازية بين الهواء السنخي والدم على مستوى الأسناخ الرئوية.',
        ),
      ],
      gradingScale: '10 نقط لكل سؤال',
      modelCorrection: 'ماء اليود | الأسناخ الرئوية',
      viewsCount: 890,
    ),
  ];

  static final List<AppNotification> initialNotifications = [
    AppNotification(
      id: 'notif_1',
      title: 'مرحباً بك في إعدادي | E3DADI',
      body: 'جميع دروس وتمارين وفروض المستويات الإعدادية الثلاثة متوفرة الآن مع الأستاذ الذكي.',
      type: 'reminder',
      createdAt: '2026-12-23',
    ),
    AppNotification(
      id: 'notif_2',
      title: 'تم إضافة امتحان موحد محلي جديد',
      body: 'نموذج الامتحان الموحد المحلي في الرياضيات (3 إعدادي) مع التصحيح النموذجي متاح للحل.',
      type: 'exam',
      createdAt: '2026-12-22',
    ),
    AppNotification(
      id: 'notif_3',
      title: 'تذكير بالمراجعة اليومية',
      body: 'خصّص 20 دقيقة اليوم لإنجاز سلسلة تمارين المتطابقات الهامة!',
      type: 'reminder',
      createdAt: '2026-12-21',
    ),
  ];
}
