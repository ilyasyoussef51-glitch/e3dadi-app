import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/models.dart';

class AiTutorMessage {
  final String text;
  final bool isUser;
  final DateTime timestamp;

  AiTutorMessage({
    required this.text,
    required this.isUser,
    required this.timestamp,
  });
}

class AiTutorService {
  static final AiTutorService instance = AiTutorService._();
  AiTutorService._();

  /// Responds in Arabic ('ar') or French ('fr') adapted to the student's level.
  /// Tries remote backend if online & configured, otherwise uses the built-in
  /// curriculum-aware pedagogical tutor so it works offline seamlessly.
  Future<String> askTutor({
    required String prompt,
    required String levelId,
    required String language, // 'ar' or 'fr'
    required List<Lesson> availableLessons,
    String? serverUrl,
  }) async {
    if (serverUrl != null && serverUrl.isNotEmpty) {
      try {
        final res = await http
            .post(
              Uri.parse('$serverUrl/api/ai/ask'),
              headers: {'Content-Type': 'application/json'},
              body: jsonEncode({
                'prompt': prompt,
                'levelId': levelId,
                'language': language,
              }),
            )
            .timeout(const Duration(seconds: 4));
        if (res.statusCode == 200) {
          final data = jsonDecode(res.body) as Map<String, dynamic>;
          if (data['reply'] != null && (data['reply'] as String).isNotEmpty) {
            return data['reply'] as String;
          }
        }
      } catch (_) {
        // Fallback to built-in offline pedagogical engine
      }
    }

    return _localPedagogicalEngine(
      prompt: prompt,
      levelId: levelId,
      language: language,
      lessons: availableLessons,
    );
  }

  String _localPedagogicalEngine({
    required String prompt,
    required String levelId,
    required String language,
    required List<Lesson> lessons,
  }) {
    final q = prompt.trim().toLowerCase();
    final levelLabel = levelId == '1ac'
        ? (language == 'fr' ? '1ère Année Collège' : 'الأولى إعدادي')
        : levelId == '2ac'
            ? (language == 'fr' ? '2ème Année Collège' : 'الثانية إعدادي')
            : (language == 'fr' ? '3ème Année Collège' : 'الثالثة إعدادي');

    // 1. Check for linear equation solving: e.g. 2x + 4 = 10 or 3x - 6 = 0
    final eqMatch = RegExp(r'(-?\d*)\s*x\s*([+-]\s*\d+)?\s*=\s*(-?\d+)').firstMatch(q.replaceAll(' ', ''));
    if (eqMatch != null) {
      final aStr = eqMatch.group(1) ?? '1';
      final a = aStr.isEmpty ? 1 : (aStr == '-' ? -1 : int.tryParse(aStr) ?? 1);
      final b = int.tryParse(eqMatch.group(2) ?? '0') ?? 0;
      final c = int.tryParse(eqMatch.group(3) ?? '0') ?? 0;
      if (a != 0) {
        final rhs = c - b;
        final xVal = rhs / a;
        final xFormatted = xVal == xVal.roundToDouble() ? xVal.toInt().toString() : xVal.toStringAsFixed(2);
        if (language == 'fr') {
          return '📘 **Résolution étape par étape ($levelLabel)** :\n\n'
              '1. Équation de départ : `${a}x ${b >= 0 ? "+ $b" : b} = $c`\n'
              '2. On isole les termes en `x` : `${a}x = $c ${b >= 0 ? "- $b" : "+ ${-b}"}`\n'
              '3. On simplifie : `${a}x = $rhs`\n'
              '4. On divise par `$a` : `x = $rhs / $a = $xFormatted`\n\n'
              '✅ **Conclusion** : La solution de l\'équation est **$xFormatted**.';
        }
        return '📘 **حل المعادلة خطوة بخطوة ($levelLabel)**:\n\n'
            '1️⃣ نكتب المعادلة: `${a}x ${b >= 0 ? "+ $b" : b} = $c`\n'
            '2️⃣ ننقل المعلوم إلى الطرف الآخر مع تغيير إشارته: `${a}x = $c ${b >= 0 ? "- $b" : "+ ${-b}"}`\n'
            '3️⃣ نبسط: `${a}x = $rhs`\n'
            '4️⃣ نقسم الطرفين على `$a`: `x = $rhs ÷ $a = $xFormatted`\n\n'
            '✅ **النتيجة**: حل المعادلة هو **$xFormatted**.';
      }
    }

    // 2. Check if asking about a specific curriculum lesson
    for (final lesson in lessons) {
      if (lesson.levelId == levelId && !lesson.isComingSoon) {
        final titleMatch = q.contains(lesson.title.toLowerCase()) ||
            lesson.keywords.any((k) => q.contains(k.toLowerCase()));
        if (titleMatch) {
          if (q.contains('ملخص') || q.contains('لخص') || q.contains('résumé')) {
            return language == 'fr'
                ? '📝 **Résumé du cours : ${lesson.title}** ($levelLabel)\n\n${lesson.summary}\n\n**Règles clés :**\n${lesson.rules.map((r) => "• $r").join("\n")}'
                : '📝 **ملخص درس: ${lesson.title}** ($levelLabel)\n\n${lesson.summary}\n\n📌 **أهم القواعد:**\n${lesson.rules.map((r) => "• $r").join("\n")}';
          }
          if (q.contains('مثال') || q.contains('أمثلة') || q.contains('exemple')) {
            return language == 'fr'
                ? '💡 **Exemples d\'application (${lesson.title}) :**\n\n${lesson.examples.map((e) => "• $e").join("\n")}'
                : '💡 **أمثلة تطبيقية لدرس (${lesson.title}):**\n\n${lesson.examples.map((e) => "• $e").join("\n")}\n\nهل تريد تمريناً تطبيقياً حول هذا الدرس؟';
          }
          if (q.contains('اختبار') || q.contains('سؤال') || q.contains('quiz')) {
            final qItem = lesson.comprehensionQuestions.isNotEmpty
                ? lesson.comprehensionQuestions.first
                : null;
            return language == 'fr'
                ? '🎯 **Mini-Quiz (${lesson.title}) :**\n\n❓ ${qItem?.question ?? lesson.summary}\n\n💡 Essayez d\'y répondre avant de vérifier la correction : ${qItem?.answer ?? ""}'
                : '🎯 **سؤال اختبار سريع في درس (${lesson.title}):**\n\n❓ ${qItem?.question ?? "اشرح الفكرة الأساسية لهذا الدرس بأسلوبك."}\n\n💡 **تلميح للوصول إلى الجواب:** راجع القاعدة: ${lesson.rules.isNotEmpty ? lesson.rules.first : lesson.summary}\n✅ **الجواب النموذجي:** ${qItem?.answer ?? ""}';
          }
          return language == 'fr'
              ? '👨‍🏫 **Explication simplifiée ($levelLabel) — ${lesson.title} :**\n\n${lesson.explanation}\n\n📌 **À retenir :**\n${lesson.rules.map((r) => "• $r").join("\n")}'
              : '👨‍🏫 **شرح مبسط ($levelLabel) — ${lesson.title}:**\n\n${lesson.explanation}\n\n📌 **القواعد الأساسية:**\n${lesson.rules.map((r) => "• $r").join("\n")}\n\n💡 **مثال:** ${lesson.examples.isNotEmpty ? lesson.examples.first : ""}';
        }
      }
    }

    // 3. Topic-specific pedagogical helpers
    if (q.contains('متطابق') || q.contains('نشر') || q.contains('تعميل') || q.contains('identité')) {
      return language == 'fr'
          ? '📐 **Les Identités Remarquables ($levelLabel) :**\n\n1. `(a + b)² = a² + 2ab + b²`\n2. `(a - b)² = a² - 2ab + b²`\n3. `(a - b)(a + b) = a² - b²`\n\n**Méthode :** Pour développer, on passe du produit à la somme. Pour factoriser, on repère la forme développée et on revient au produit.'
          : '📐 **المتطابقات الهامة — طريقة الفهم والحل ($levelLabel):**\n\n'
              '1️⃣ مربع مجموع: `(a + b)² = a² + 2ab + b²`\n'
              '2️⃣ مربع فرق: `(a - b)² = a² - 2ab + b²`\n'
              '3️⃣ فرق مربعين: `(a - b)(a + b) = a² - b²`\n\n'
              '💡 **كيف نطبقها؟**\n'
              '• في **النشر**: نحدد `a` و `b` ثم نعوض في القاعدة.\n'
              '• في **التعميل**: نبحث عن عامل مشترك أولاً، وإذا لم يوجد نبحث عن إحدى المتطابقات الثلاث.';
    }

    if (q.contains('فيتاغورس') || q.contains('pythagore')) {
      return language == 'fr'
          ? '📐 **Théorème de Pythagore :**\nDans un triangle rectangle, le carré de l\'hypoténuse est égal à la somme des carrés des deux autres côtés : `BC² = AB² + AC²`.\n\n**Étapes :**\n1. Préciser que le triangle est rectangle.\n2. Identifier l\'hypoténuse.\n3. Appliquer la formule puis prendre la racine carrée.'
          : '📐 **مبرهنة فيتاغورس — خطوات الحل ($levelLabel):**\n\n'
              '1️⃣ نذكر أن المثلث قائم الزاوية في النقطة المحددة.\n'
              '2️⃣ نحدد الوتر (الضلع المقابل للزاوية القائمة).\n'
              '3️⃣ نكتب العلاقة: `الوتر² = الضلع1² + الضلع2²`.\n'
              '4️⃣ نعوض بالأرقام ثم نحسب الجذر المربع للحصول على الطول المطلوب.';
    }

    // 4. Default helpful response
    return language == 'fr'
        ? '👋 Bonjour ! Je suis **Al-Oustad Al-Dhaki** (الأستاذ الذكي), votre assistant pour le niveau **$levelLabel**.\n\n'
            'Je peux vous aider à :\n'
            '• Expliquer un cours (ex: *Explique Pythagore* ou *Identités remarquables*)\n'
            '• Résoudre une équation étape par étape (ex: *2x + 4 = 10*)\n'
            '• Résumer un chapitre ou créer un mini-quiz.'
        : '👋 أهلاً بك! أنا **الأستاذ الذكي**، مساعدك الشخصي لمستوى **$levelLabel**.\n\n'
            'يمكنني مساعدتك في:\n'
            '• شرح أي درس بأسلوب مبسط (مثال: *اشرح المتطابقات الهامة* أو *مبرهنة فيتاغورس*)\n'
            '• حل المعادلات خطوة بخطوة (جرب كتابة: `2x + 4 = 10`)\n'
            '• تلخيص الدروس وتقديم أمثلة إضافية أو اختبارات قصيرة.\n\n'
            'اكتب سؤالك أو اسم الدرس وسأرشدك للحل خطوة بخطوة!';
  }
}
