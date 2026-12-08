import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const IslamiyaFirstGradeApp());
}

class LessonSummary {
  final String id;
  final int unitNumber;
  final String unitTitle;
  final String category; // 'القرآن الكريم', 'الحديث الشريف', 'العقيدة والفقه', 'السيرة والتهذيب'
  final String lessonTitle;
  final String scriptOrText;
  final List<KeyTerm> keyTerms;
  final List<String> summaryPoints;
  final List<QaItem> examQuestions;

  const LessonSummary({
    required this.id,
    required this.unitNumber,
    required this.unitTitle,
    required this.category,
    required this.lessonTitle,
    required this.scriptOrText,
    required this.keyTerms,
    required this.summaryPoints,
    required this.examQuestions,
  });
}

class KeyTerm {
  final String word;
  final String meaning;

  const KeyTerm(this.word, this.meaning);
}

class QaItem {
  final String question;
  final String answer;

  const QaItem(this.question, this.answer);
}

class IslamiyaCurriculumData {
  static const List<LessonSummary> lessons = [
    // الوحدة الأولى
    LessonSummary(
      id: 'u1_l1',
      unitNumber: 1,
      unitTitle: 'الوحدة الأولى',
      category: 'القرآن الكريم',
      lessonTitle: 'أحكام التلاوة (القلقلة) وسورة الفجر (آيات الحفظ والشرح)',
      scriptOrText:
          'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ ﴿وَالْفَجْرِ * وَلَيَالٍ عَشْرٍ * وَالشَّفْعِ وَالْوَتْرِ * وَاللَّيْلِ إِذَا يَسْرِ * هَلْ فِي ذَٰلِكَ قَسَمٌ لِّذِي حِجْرٍ * أَلَمْ تَرَ كَيْفَ فَعَلَ رَبُّكَ بِعَادٍ * إِرَمَ ذَاتِ الْعِمَادِ * الَّتِي لَمْ يُخْلَقْ مِثْلُهَا فِي الْبِلَادِ * وَثَمُودَ الَّذِينَ جَابُوا الصَّخْرَ بِالْوَادِ * وَفِرْعَوْنَ ذِي الْأَوْتَادِ﴾',
      keyTerms: [
        KeyTerm('القلقلة', 'ارتجاج مخرج الحرف الساكن عند النطق به حتى يُسمع له نبرة قوية، وحروفها خمسة مجموعة في (قطب جد).'),
        KeyTerm('القلقلة الصغرى', 'أن يأتي حرف القلقلة ساكناً في وسط الكلمة أو الكلام (مثل: يَقْطَعُون).'),
        KeyTerm('القلقلة الكبرى', 'أن يأتي حرف القلقلة في آخر الكلمة ويُوقف عليه بالسكون (مثل: الْفَلَقْ).'),
        KeyTerm('لذي حجر', 'لذي عقل ولبّ يمنعه مما لا يليق.'),
        KeyTerm('جابوا الصخر', 'قطعوا الصخور ونحتوا منها بيوتاً في الجبال.'),
      ],
      summaryPoints: [
        'حروف القلقلة خمسة وهي: القاف (ق)، الطاء (ط)، الباء (ب)، الجيم (ج)، الدال (د)، وتُجمع في عبارة (قطب جد).',
        'يقسم الله تعالى في مطلع سورة الفجر بأوقات عظيمة تدل على قدرته: وقت الفجر، والليالي العشر من ذي الحجة، والشفع والوتر، والليل إذا يسري.',
        'تُذكّر الآيات بمصير الأمم الطاغية التي كذّبت الرسل وأفسدت في الأرض (قوم عاد، قوم ثمود، وفرعون) وكيف أوقع الله بهم العذاب.',
        'الإنسان يُبتلى بالنعمة كما يُبتلى بالضيق؛ فالكرامة الحقيقية بطاعة الله وإكرام اليتيم والحضّ على إطعام المسكين، لا بكثرة المال.',
      ],
      examQuestions: [
        QaItem(
          'س1: عرّف القلقلة وما حروفها؟ وما الفرق بين القلقلة الصغرى والكبرى؟',
          'القلقلة: هي ارتجاج مخرج الحرف الساكن عند النطق به حتى يُسمع له نبرة قوية. حروفها خمسة: (ق، ط، ب، ج، د) مجموعة في (قطب جد). الصغرى تكون في وسط الكلمة أو الوصل، والكبرى تكون عند الوقف على آخر الكلمة.',
        ),
        QaItem(
          'س2: ما العبرة من ذكر قصص عاد وثمود وفرعون في سورة الفجر؟',
          'بيان أن القوة المادية والجبروت لا ينفعان أصحابهما إذا طغوا في البلاد وأكثروا فيها الفساد، وأن عذاب الله واقع بالظالمين.',
        ),
      ],
    ),
    LessonSummary(
      id: 'u1_l2',
      unitNumber: 1,
      unitTitle: 'الوحدة الأولى',
      category: 'الحديث الشريف',
      lessonTitle: 'من صفات المؤمن (حديث: المسلم من سلم المسلمون...)',
      scriptOrText:
          'قال رسول الله (صلى الله عليه وآله وسلم): «المُسْلِمُ مَنْ سَلِمَ المُسْلِمُونَ مِنْ لِسَانِهِ وَيَدِهِ، وَالمُهَاجِرُ مَنْ هَجَرَ مَا نَهَى اللَّهُ عَنْهُ».',
      keyTerms: [
        KeyTerm('سلم المسلمون من لسانه', 'لم يؤذهم بالغيبة أو النميمة أو الكذب أو السخرية أو السبّ.'),
        KeyTerm('سلم المسلمون من يده', 'لم يعتدِ عليهم بالضرب أو السرقة أو إتلاف الممتلكات.'),
        KeyTerm('المهاجر', 'من ترك المعاصي والذنوب والمنكرات ابتغاء مرضاة الله تعالى.'),
      ],
      summaryPoints: [
        'حقيقة الإسلام تظهر في السلوك العملي وحفظ حقوق الناس وكفّ الأذى عنهم بالقول والفعل.',
        'قدّم النبي (صلى الله عليه وآله وسلم) اللسان على اليد لأن أذى اللسان أسهل وقوعاً وأوسع انتشاراً وأشدّ أثراً في النفوس.',
        'الهجرة الحقيقية المستمرة في كل زمان هي هجر الذنوب والمعاصي والالتزام بأوامر الله.',
      ],
      examQuestions: [
        QaItem(
          'س1: لماذا قدّم الحديث الشريف أذى اللسان على أذى اليد؟',
          'لأن أذى اللسان أيسر وقوعاً وأكثر انتشاراً بين الناس ويشمل الغيبة والنميمة والكذب والشتم، وقد يسبب فتنة كبيرة.',
        ),
      ],
    ),
    LessonSummary(
      id: 'u1_l3',
      unitNumber: 1,
      unitTitle: 'الوحدة الأولى',
      category: 'العقيدة والفقه',
      lessonTitle: 'الطهارة والوضوء وأهميتهما في حياة المسلم',
      scriptOrText:
          'قال تعالى: ﴿إِنَّ اللَّهَ يُحِبُّ التَّوَّابِينَ وَيُحِبُّ الْمُتَطَهِّرِينَ﴾.',
      keyTerms: [
        KeyTerm('الطهارة', 'النظافة والنزاهة عن الأقذار الحسية والمعنوية، وهي شرط لصحة الصلاة.'),
        KeyTerm('الوضوء', 'غسل أعضاء مخصوصة (الوجه واليدين) ومسح الرأس والرجلين بنية القربة إلى الله تعالى.'),
        KeyTerm('مبطلات الوضوء', 'كل ما ينقض الطهارة ويوجب إعادة الوضوء مثل النوم المستغرق وخروج الخارج من السبيلين.'),
      ],
      summaryPoints: [
        'أوجب الإسلام الطهارة والنظافة في البدن والثوب والمكان وجعلها مفتاحاً للصلاة.',
        'فرائض الوضوء الأساسية: النية، غسل الوجه، غسل اليدين من المرفقين إلى أطراف الأصابع، مسح مقدم الرأس، ومسح القدمين مع الترتيب والموالاة.',
        'الوضوء يطهر المسلم من الذنوب ويبعث النشاط والطمأنينة في النفس.',
      ],
      examQuestions: [
        QaItem(
          'س1: عدّد خطوات الوضوء بالترتيب.',
          'النية، ثم غسل الوجه، ثم غسل اليد اليمنى فاليُسرى من المرفق إلى أطراف الأصابع، ثم مسح الرأس، ثم مسح القدم اليمنى فاليُسرى مع الترتيب والموالاة.',
        ),
      ],
    ),
    LessonSummary(
      id: 'u1_l4',
      unitNumber: 1,
      unitTitle: 'الوحدة الأولى',
      category: 'السيرة والتهذيب',
      lessonTitle: 'نبي الله إبراهيم الخليل (عليه السلام) والصدق',
      scriptOrText:
          'قال تعالى: ﴿وَاذْكُرْ فِي الْكِتَابِ إِبْرَاهِيمَ ۚ إِنَّهُ كَانَ صِدِّيقًا نَّبِيًّا﴾.',
      keyTerms: [
        KeyTerm('أبو الأنبياء', 'لقب نبي الله إبراهيم (عليه السلام) لأن الله جعل في ذريته النبوة والكتاب.'),
        KeyTerm('الصدق', 'مطابقة القول للواقع والاعتقاد، وهو أساس الفضائل الأخلاقية.'),
      ],
      summaryPoints: [
        'دعا نبي الله إبراهيم (عليه السلام) قومه بالحجة العقلية والمنطق السليم إلى عبادة الله الواحد وترك عبادة الأصنام.',
        'أنجى الله إبراهيم (عليه السلام) من نار النمرود وجعلها برداً وسلاماً عليه بفضل إيمانه وثباته.',
        'الصدق يهدي إلى البرّ ويكسب صاحبه محبة الله وثقة الناس، بينما الكذب يهدي إلى الفجور.',
      ],
      examQuestions: [
        QaItem(
          'س1: كيف ناقش نبي الله إبراهيم (عليه السلام) قومه في عبادة الأصنام؟',
          'استخدم الحجة العقلية الهادئة؛ فبيّن لهم أن الأصنام حجارة لا تسمع ولا تبصر ولا تنفع ولا تضر، وأن الخالق المستحق للعبادة هو الله وحده.',
        ),
      ],
    ),

    // الوحدة الثانية
    LessonSummary(
      id: 'u2_l1',
      unitNumber: 2,
      unitTitle: 'الوحدة الثانية',
      category: 'القرآن الكريم',
      lessonTitle: 'سورة البروج (الحفظ والمعاني وأصحاب الأخدود)',
      scriptOrText:
          'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ ﴿وَالسَّمَاءِ ذَاتِ الْبُرُوجِ * وَالْيَوْمِ الْمَوْعُودِ * وَشَاهِدٍ وَمَشْهُودٍ * قُتِلَ أَصْحَابُ الْأُخْدُودِ * النَّارِ ذَاتِ الْوَقُودِ * إِذْ هُمْ عَلَيْهَا قُعُودٌ * وَهُمْ عَلَىٰ مَا يَفْعَلُونَ بِالْمُؤْمِنِينَ شُهُودٌ﴾',
      keyTerms: [
        KeyTerm('البروج', 'منازل الشمس والقمر والكواكب العظيمة في السماء.'),
        KeyTerm('الأخدود', 'الشق العظيم المستطيل في الأرض الذي أوقد فيه الطغاة النار لإحراق المؤمنين.'),
        KeyTerm('اللوح المحفوظ', 'الكتاب الذي حفظ الله فيه القرآن الكريم ومقادير الخلق من التحريف.'),
      ],
      summaryPoints: [
        'تتناول السورة قصة أصحاب الأخدود الذين حفروا خندقاً وأشعلوا فيه النار لتعذيب المؤمنين وإجبارهم على ترك دينهم، فصبر المؤمنون ونالوا الجنة.',
        'تؤكد الآيات أن بطش الله بالظالمين شديد، وأن باب التوبة مفتوح لمن تاب وعمل صالحاً.',
        'القرآن الكريم كتاب مجيد محفوظ في اللوح المحفوظ لا يأتيه الباطل.',
      ],
      examQuestions: [
        QaItem(
          'س1: ما قصة أصحاب الأخدود الواردة في سورة البروج؟',
          'هم قوم طغاة حفروا شقاً عظيماً في الأرض وأوقدوا فيه النار وألقوا فيها المؤمنين لأنهم آمنوا بالله العزيز الحميد، فتوعدهم الله بعذاب جهنم وبشّر المؤمنين الصابرين بالجنات.',
        ),
      ],
    ),
    LessonSummary(
      id: 'u2_l2',
      unitNumber: 2,
      unitTitle: 'الوحدة الثانية',
      category: 'الحديث الشريف',
      lessonTitle: 'النهي عن الغضب (حديث: لا تغضب)',
      scriptOrText:
          'عن أبي هريرة (رضي الله عنه) أن رجلاً قال للنبي (صلى الله عليه وآله وسلم): أوصني، قال: «لَا تَغْضَبْ»، فردّد مراراً، قال: «لَا تَغْضَبْ».',
      keyTerms: [
        KeyTerm('الغضب', 'انفعال نفسي يثيره الاستفزاز فيدفع الإنسان إلى قول أو فعل يندم عليه.'),
        KeyTerm('كظم الغيظ', 'ضبط النفس عند الغضب والقدرة على المسامحة والحلم.'),
      ],
      summaryPoints: [
        'الغضب مفتاح الشرور والخصومات والندم؛ لذا أوصى النبي (صلى الله عليه وآله وسلم) بتجنبه وكرّر الوصية لأهميتها.',
        'علاج الغضب في الإسلام: الاستعاذة بالله من الشيطان الرجيم، السكوت، تغيير الوضع (الجلوس أو الاضطجاع)، والوضوء.',
        'القوي الحقيقي هو من يملك نفسه عند الغضب لا من يغلب الناس بقوته البدنية.',
      ],
      examQuestions: [
        QaItem(
          'س1: اذكر ثلاث وسائل أرشد إليها الإسلام لعلاج الغضب.',
          '1- الاستعاذة بالله من الشيطان الرجيم. 2- السكوت وترك الجدال. 3- تغيير الحالة (الجلوس إن كان قائماً) والوضوء بالماء.',
        ),
      ],
    ),
    LessonSummary(
      id: 'u2_l3',
      unitNumber: 2,
      unitTitle: 'الوحدة الثانية',
      category: 'العقيدة والفقه',
      lessonTitle: 'الصلاة: مكانتها، أوقاتها، وشروط صحتها',
      scriptOrText:
          'قال تعالى: ﴿إِنَّ الصَّلَاةَ كَانَتْ عَلَى الْمُؤْمِنِينَ كِتَابًا مَّوْقُوتًا﴾.',
      keyTerms: [
        KeyTerm('الصلاة', 'عمود الدين وأول ما يُحاسب عليه العبد يوم القيامة، وهي صلة مباشرة بين العبد وربه.'),
        KeyTerm('كتاباً موقوتاً', 'فرضاً محدداً بأوقات معلومة لا يجوز تأخيره عنها بغير عذر.'),
      ],
      summaryPoints: [
        'الصلوات المفروضة خمس في اليوم والليلة: الفجر (ركعتان)، الظهر (أربع ركعات)، العصر (أربع ركعات)، المغرب (ثلاث ركعات)، العشاء (أربع ركعات).',
        'شروط صحة الصلاة: الطهارة من الحدث والخبث، طهارة المكان واللباس، ستر العورة، استقبال القبلة، ودخول الوقت والنية.',
        'الصلاة تنهى عن الفحشاء والمنكر وتغرس في المسلم الانضباط والخشوع.',
      ],
      examQuestions: [
        QaItem(
          'س1: ما عدد ركعات كل صلاة من الصلوات الخمس المفروضة؟',
          'الفجر: ركعتان، الظهر: 4 ركعات، العصر: 4 ركعات، المغرب: 3 ركعات، العشاء: 4 ركعات.',
        ),
      ],
    ),

    // الوحدة الثالثة
    LessonSummary(
      id: 'u3_l1',
      unitNumber: 3,
      unitTitle: 'الوحدة الثالثة',
      category: 'القرآن الكريم',
      lessonTitle: 'سورة الانشقاق (الحفظ والشرح وأحوال يوم القيامة)',
      scriptOrText:
          'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ ﴿إِذَا السَّمَاءُ انشَقَّتْ * وَأَذِنَتْ لِرَبِّهَا وَحُقَّتْ * وَإِذَا الْأَرْضُ مُدَّتْ * وَأَلْقَتْ مَا فِيهَا وَتَخَلَّتْ * وَأَذِنَتْ لِرَبِّهَا وَحُقَّتْ﴾',
      keyTerms: [
        KeyTerm('انشقت', 'تصدعت وتشققت السماء بأمر الله يوم القيامة.'),
        KeyTerm('أذنت لربها وحقّت', 'استمعت لأمر ربها وانقادت له، وحُقّ لها أن تطيع.'),
        KeyTerm('كدحاً', 'سعياً وجهداً في الأعمال خيراً كانت أم شراً.'),
      ],
      summaryPoints: [
        'تصف السورة مشاهد يوم القيامة حيث تنشق السماء وتُمدّ الأرض وتُخرج ما في بطنها من الموتى والكنوز.',
        'ينقسم الناس يوم الحساب إلى فريقين: من أوتي كتابه بيمينه فيُحاسب حساباً يسيراً وينقلب إلى أهله مسروراً، ومن أوتي كتابه وراء ظهره فيلقى العذاب.',
        'حياة الإنسان مراحل متتابعة من الدنيا إلى الموت ثم البعث والحساب.',
      ],
      examQuestions: [
        QaItem(
          'س1: قارن بين حال من أوتي كتابه بيمينه ومن أوتي كتابه وراء ظهره يوم القيامة.',
          'من أوتي كتابه بيمينه يُحاسب حساباً يسيراً ويرجع إلى أهله في الجنة مسروراً، أما من أوتي كتابه وراء ظهره فيدعو بالهلاك ويدخل النار جزاء كفره وغفلته.',
        ),
      ],
    ),
    LessonSummary(
      id: 'u3_l2',
      unitNumber: 3,
      unitTitle: 'الوحدة الثالثة',
      category: 'السيرة والتهذيب',
      lessonTitle: 'السيرة النبوية: ولادة الرسول (ص) ونشأته وبرّ الوالدين',
      scriptOrText:
          'قال تعالى: ﴿وَقَضَىٰ رَبُّكَ أَلَّا تَعْبُدُوا إِلَّا إِيَّاهُ وَبِالْوَالِدَيْنِ إِحْسَانًا﴾.',
      keyTerms: [
        KeyTerm('عام الفيل', 'العام الذي وُلد فيه النبي محمد (صلى الله عليه وآله وسلم) في مكة المكرمة.'),
        KeyTerm('الصادق الأمين', 'اللقب الذي اشتهر به النبي (ص) بين قريش قبل البعثة لصدقه وأمانته.'),
        KeyTerm('برّ الوالدين', 'طاعتهما والإحسان إليهما وخفض الجناح لهما والدعاء لهما في الحياة وبعد الممات.'),
      ],
      summaryPoints: [
        'وُلد سيدنا محمد (صلى الله عليه وآله وسلم) يتيماً في مكة المكرمة عام الفيل، وكفله جده عبد المطلب ثم عمه أبو طالب، وعمل برعي الأغنام ثم التجارة.',
        'عُرف النبي (ص) منذ شبابه بعفة اللسان، نصرة المظلوم (حلف الفضول)، والصدق والأمانة.',
        'قرن الله تعالى الإحسان إلى الوالدين بعبادته، وجعل رضاه في رضا الوالدين.',
      ],
      examQuestions: [
        QaItem(
          'س1: كيف نبرّ والدينا في حياتهما وبعد وفاتهما؟',
          'في حياتهما: بطاعتهما في غير معصية الله، وخفض الصوت عندهما، وخدمتهما، وإدخال السرور عليهما. وبعد وفاتهما: بالدعاء والاستغفار لهما وصلة رحمهما.',
        ),
      ],
    ),

    // الوحدة الرابعة والخامسة (ملخص شامل)
    LessonSummary(
      id: 'u4_l1',
      unitNumber: 4,
      unitTitle: 'الوحدة الرابعة',
      category: 'القرآن الكريم',
      lessonTitle: 'سورة المطففين وسورة الأعلى (ملخص الحفظ والمعاني)',
      scriptOrText:
          'قال تعالى: ﴿وَيْلٌ لِّلْمُطَفِّفِينَ * الَّذِينَ إِذَا اكْتَالُوا عَلَى النَّاسِ يَسْتَوْفُونَ * وَإِذَا كَالُوهُمْ أَو وَّزَنُوهُمْ يُخْسِرُونَ﴾ — وقال تعالى: ﴿سَبِّحِ اسْمَ رَبِّكَ الْأَعْلَى﴾.',
      keyTerms: [
        KeyTerm('المطففين', 'الذين يُنقصون المكيال والميزان ويبخسون الناس حقوقهم.'),
        KeyTerm('سجّين', 'كتاب الفجار وموضع أعمالهم السيئة.'),
        KeyTerm('علّيّين', 'كتاب الأبرار ومقامهم الرفيع في الجنة.'),
        KeyTerm('قد أفلح من تزكّى', 'فاز ونجا من طهّر نفسه من الشرك والأخلاق الذميمة وذكر ربه وصلّى.'),
      ],
      summaryPoints: [
        'تحذّر سورة المطففين من الغش في البيع والشراء وبخس حقوق الناس، وتؤكد أن جميع الأعمال مكتوبة.',
        'تأمر سورة الأعلى بتنزيه الله تعالى وتذكّر بنعمه في الخلق والهداية، وتبيّن أن الآخرة خير وأبقى من الدنيا.',
        'الأمانة في المعاملات المالية والقولية من أهم علامات الإيمان الصادق.',
      ],
      examQuestions: [
        QaItem(
          'س1: من هم المطففون؟ وبماذا توعدهم الله تعالى؟',
          'هم الذين إذا أخذوا حقهم من الناس استوفوه كاملاً، وإذا أعطوا الناس حقهم أنقصوا المكيال والميزان، وقد توعدهم الله بالويل والعذاب الشديد يوم القيامة.',
        ),
      ],
    ),
    LessonSummary(
      id: 'u5_l1',
      unitNumber: 5,
      unitTitle: 'الوحدة الخامسة',
      category: 'الحديث الشريف',
      lessonTitle: 'حقوق الجار والتعاون والنظافة (ملخص ختام المنهج)',
      scriptOrText:
          'قال رسول الله (صلى الله عليه وآله وسلم): «مَا زَالَ جِبْرِيلُ يُوصِينِي بِالْجَارِ حَتَّى ظَنَنْتُ أَنَّهُ سَيُوَرِّثُهُ».',
      keyTerms: [
        KeyTerm('حقوق الجار', 'الإحسان إليه، كفّ الأذى عنه، تفقد أحواله، ومشاركته في الأفراح والأحزان.'),
        KeyTerm('التعاون على البر والتقوى', 'تكاتف أفراد المجتمع في أعمال الخير ومساعدة المحتاجين وحماية البيئة.'),
      ],
      summaryPoints: [
        'أوصى الإسلام بالجار القريب والبعيد وحرّم إيذاءه بأي صورة.',
        'التعاون بين الطلاب وأفراد المجتمع يبني وطناً قوياً متماسكاً.',
        'النظافة سلوك حضاري وإيماني يشمل نظافة الجسم والمدرسة والشارع والبيئة.',
      ],
      examQuestions: [
        QaItem(
          'س1: اذكر ثلاثة من حقوق الجار في الإسلام.',
          '1- كفّ الأذى عنه بالقول والفعل. 2- مساعدته عند الحاجة وتفقد أحواله. 3- إلقاء السلام عليه ومشاركته في مناسباته.',
        ),
      ],
    ),
  ];
}

class IslamiyaFirstGradeApp extends StatelessWidget {
  const IslamiyaFirstGradeApp({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryGreen = Color(0xFF0E7A46);
    const darkGreen = Color(0xFF084C2B);
    const softGreenBg = Color(0xFFF3FAF6);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ملخص الإسلامية - الأول المتوسط',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryGreen,
          primary: primaryGreen,
          secondary: darkGreen,
          surface: Colors.white,
        ),
        scaffoldBackgroundColor: softGreenBg,
        appBarTheme: const AppBarTheme(
          backgroundColor: primaryGreen,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
        ),
      ),
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: const IslamiyaHomeScreen(),
    );
  }
}

class IslamiyaHomeScreen extends StatefulWidget {
  const IslamiyaHomeScreen({super.key});

  @override
  State<IslamiyaHomeScreen> createState() => _IslamiyaHomeScreenState();
}

class _IslamiyaHomeScreenState extends State<IslamiyaHomeScreen> {
  static const List<String> _categories = [
    'الكل',
    'القرآن الكريم',
    'الحديث الشريف',
    'العقيدة والفقه',
    'السيرة والتهذيب',
  ];

  String _selectedCategory = 'الكل';
  String _searchQuery = '';
  Set<String> _completedLessonIds = {};
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList('islamiya_g1_completed') ?? [];
    if (!mounted) return;
    setState(() {
      _completedLessonIds = saved.toSet();
    });
  }

  Future<void> _toggleCompleted(String lessonId) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      if (_completedLessonIds.contains(lessonId)) {
        _completedLessonIds.remove(lessonId);
      } else {
        _completedLessonIds.add(lessonId);
      }
    });
    await prefs.setStringList(
      'islamiya_g1_completed',
      _completedLessonIds.toList(),
    );
  }

  List<LessonSummary> get _filteredLessons {
    return IslamiyaCurriculumData.lessons.where((lesson) {
      if (_selectedCategory != 'الكل' && lesson.category != _selectedCategory) {
        return false;
      }
      if (_searchQuery.trim().isNotEmpty) {
        final q = _searchQuery.trim();
        final inTitle = lesson.lessonTitle.contains(q);
        final inUnit = lesson.unitTitle.contains(q);
        final inPoints = lesson.summaryPoints.any((p) => p.contains(q));
        final inTerms = lesson.keyTerms.any(
          (t) => t.word.contains(q) || t.meaning.contains(q),
        );
        return inTitle || inUnit || inPoints || inTerms;
      }
      return true;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final total = IslamiyaCurriculumData.lessons.length;
    final done = _completedLessonIds.length;
    final progress = total == 0 ? 0.0 : done / total;
    final filtered = _filteredLessons;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'ملخص الإسلامية • الصف الأول المتوسط',
          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 17),
        ),
        actions: [
          IconButton(
            tooltip: 'مراجعة سريعة للأسئلة والأجوبة',
            icon: const Icon(Icons.quiz_rounded, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const AllExamQuestionsScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // بطاقة التقدم العلوية بالأخضر والأبيض
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 18),
            decoration: const BoxDecoration(
              color: Color(0xFF0E7A46),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.08),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'نسبة إنجاز المنهج الكامل',
                            style: TextStyle(
                              fontWeight: FontWeight.w900,
                              color: Color(0xFF084C2B),
                              fontSize: 14,
                            ),
                          ),
                          Text(
                            '$done من $total دروس (${(progress * 100).round()}%)',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF0E7A46),
                              fontSize: 12.5,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 8,
                          color: const Color(0xFF0E7A46),
                          backgroundColor: const Color(0xFFDDF3E7),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _searchController,
                  onChanged: (val) => setState(() => _searchQuery = val),
                  style: const TextStyle(color: Color(0xFF084C2B)),
                  decoration: InputDecoration(
                    hintText: 'ابحث في السور، الأحاديث، المعاني، أو الأسئلة...',
                    hintStyle: const TextStyle(color: Colors.black54, fontSize: 13),
                    prefixIcon: const Icon(Icons.search, color: Color(0xFF0E7A46)),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear, color: Color(0xFF0E7A46)),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _searchQuery = '');
                            },
                          )
                        : null,
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(vertical: 10),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // أزرار تصنيف الأقسام
          SizedBox(
            height: 52,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              itemCount: _categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, idx) {
                final cat = _categories[idx];
                final selected = _selectedCategory == cat;
                return ChoiceChip(
                  label: Text(cat),
                  selected: selected,
                  selectedColor: const Color(0xFF0E7A46),
                  backgroundColor: Colors.white,
                  side: BorderSide(
                    color: selected ? const Color(0xFF0E7A46) : const Color(0xFFB7E4C7),
                  ),
                  labelStyle: TextStyle(
                    color: selected ? Colors.white : const Color(0xFF084C2B),
                    fontWeight: FontWeight.bold,
                    fontSize: 12.5,
                  ),
                  onSelected: (_) => setState(() => _selectedCategory = cat),
                );
              },
            ),
          ),
          // قائمة الدروس والملخصات
          Expanded(
            child: filtered.isEmpty
                ? const Center(
                    child: Text(
                      'لا توجد نتائج مطابقة للبحث الحالي.',
                      style: TextStyle(color: Color(0xFF084C2B), fontWeight: FontWeight.bold),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(14, 4, 14, 18),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final lesson = filtered[index];
                      final isDone = _completedLessonIds.contains(lesson.id);

                      return Card(
                        color: Colors.white,
                        elevation: 1.5,
                        margin: const EdgeInsets.only(bottom: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                          side: BorderSide(
                            color: isDone
                                ? const Color(0xFF0E7A46)
                                : const Color(0xFFD1EFE0),
                            width: isDone ? 1.6 : 1,
                          ),
                        ),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(18),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => LessonDetailScreen(
                                  lesson: lesson,
                                  isCompleted: isDone,
                                  onToggleCompleted: () => _toggleCompleted(lesson.id),
                                ),
                              ),
                            );
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(14),
                            child: Row(
                              children: [
                                Container(
                                  width: 46,
                                  height: 46,
                                  decoration: BoxDecoration(
                                    color: isDone
                                        ? const Color(0xFF0E7A46)
                                        : const Color(0xFFE6F6EE),
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: Icon(
                                    isDone ? Icons.check_circle_rounded : Icons.menu_book_rounded,
                                    color: isDone ? Colors.white : const Color(0xFF0E7A46),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8,
                                              vertical: 2,
                                            ),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFFE6F6EE),
                                              borderRadius: BorderRadius.circular(8),
                                            ),
                                            child: Text(
                                              '${lesson.unitTitle} • ${lesson.category}',
                                              style: const TextStyle(
                                                color: Color(0xFF0E7A46),
                                                fontWeight: FontWeight.bold,
                                                fontSize: 11,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        lesson.lessonTitle,
                                        style: const TextStyle(
                                          color: Color(0xFF073B22),
                                          fontWeight: FontWeight.w900,
                                          fontSize: 14.5,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        '${lesson.summaryPoints.length} نقاط ملخصة • ${lesson.keyTerms.length} معانٍ ومصطلحات • ${lesson.examQuestions.length} أسئلة',
                                        style: const TextStyle(
                                          color: Colors.black54,
                                          fontSize: 11.5,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const Icon(
                                  Icons.arrow_forward_ios_rounded,
                                  size: 16,
                                  color: Color(0xFF0E7A46),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class LessonDetailScreen extends StatefulWidget {
  final LessonSummary lesson;
  final bool isCompleted;
  final VoidCallback onToggleCompleted;

  const LessonDetailScreen({
    super.key,
    required this.lesson,
    required this.isCompleted,
    required this.onToggleCompleted,
  });

  @override
  State<LessonDetailScreen> createState() => _LessonDetailScreenState();
}

class _LessonDetailScreenState extends State<LessonDetailScreen> {
  late bool _done;

  @override
  void initState() {
    super.initState();
    _done = widget.isCompleted;
  }

  @override
  Widget build(BuildContext context) {
    final lesson = widget.lesson;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          lesson.unitTitle,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        actions: [
          IconButton(
            tooltip: _done ? 'تمت المذاكرة' : 'تحديد كمقروء',
            icon: Icon(
              _done ? Icons.check_circle : Icons.radio_button_unchecked,
              color: Colors.white,
            ),
            onPressed: () {
              setState(() => _done = !_done);
              widget.onToggleCompleted();
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // عنوان الدرس
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFFB7E4C7)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  lesson.category,
                  style: const TextStyle(
                    color: Color(0xFF0E7A46),
                    fontWeight: FontWeight.bold,
                    fontSize: 12.5,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  lesson.lessonTitle,
                  style: const TextStyle(
                    color: Color(0xFF073B22),
                    fontWeight: FontWeight.w900,
                    fontSize: 17,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // النص القرآني أو الحديث أو الآية الشاهد
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F7EF),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFF0E7A46), width: 1.3),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Row(
                  children: [
                    Icon(Icons.auto_awesome, color: Color(0xFF0E7A46), size: 18),
                    SizedBox(width: 6),
                    Text(
                      'النص المقرر / الشاهد',
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF084C2B),
                        fontSize: 13.5,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  lesson.scriptOrText,
                  textAlign: TextAlign.justify,
                  style: const TextStyle(
                    color: Color(0xFF052E1A),
                    fontSize: 15.5,
                    height: 1.7,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // معاني الكلمات والمصطلحات
          _SectionCard(
            title: 'معاني الكلمات والمصطلحات المهمة',
            icon: Icons.translate_rounded,
            child: Column(
              children: lesson.keyTerms.map((term) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5FBF8),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFD8F3E5)),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: const Color(0xFF0E7A46),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          term.word,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          term.meaning,
                          style: const TextStyle(
                            color: Color(0xFF084C2B),
                            fontSize: 13,
                            height: 1.45,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 14),

          // الملخص الشامل للنقاط
          _SectionCard(
            title: 'الملخص الشامل وأهم النقاط',
            icon: Icons.summarize_rounded,
            child: Column(
              children: lesson.summaryPoints.map((point) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(top: 5),
                        child: Icon(Icons.circle, size: 8, color: Color(0xFF0E7A46)),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          point,
                          style: const TextStyle(
                            color: Color(0xFF073B22),
                            fontSize: 13.8,
                            height: 1.55,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 14),

          // أسئلة وأجوبة الامتحان
          _SectionCard(
            title: 'أسئلة وأجوبة الامتحان المتوقعة',
            icon: Icons.help_outline_rounded,
            child: Column(
              children: lesson.examQuestions.map((qa) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5FBF8),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFFB7E4C7)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        qa.question,
                        style: const TextStyle(
                          color: Color(0xFF0E7A46),
                          fontWeight: FontWeight.w900,
                          fontSize: 13.5,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'الجواب: ${qa.answer}',
                        style: const TextStyle(
                          color: Color(0xFF073B22),
                          fontSize: 13.2,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 18),

          FilledButton.icon(
            onPressed: () {
              setState(() => _done = !_done);
              widget.onToggleCompleted();
            },
            icon: Icon(_done ? Icons.check_circle : Icons.done_all_rounded),
            label: Text(
              _done ? 'تم إكمال حفظ ومراجعة هذا الدرس ✓' : 'تحديد هذا الدرس كمكتمل',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFF0E7A46),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
          ),
        ],
      ),
    );
  }
}

class AllExamQuestionsScreen extends StatelessWidget {
  const AllExamQuestionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final allQa = <Map<String, String>>[];
    for (final lesson in IslamiyaCurriculumData.lessons) {
      for (final qa in lesson.examQuestions) {
        allQa.add({
          'unit': '${lesson.unitTitle} - ${lesson.lessonTitle}',
          'q': qa.question,
          'a': qa.answer,
        });
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'بنك الأسئلة والأجوبة الشامل',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(14),
        itemCount: allQa.length,
        itemBuilder: (context, idx) {
          final item = allQa[idx];
          return Card(
            color: Colors.white,
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: const BorderSide(color: Color(0xFFB7E4C7)),
            ),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    item['unit'] ?? '',
                    style: const TextStyle(
                      color: Color(0xFF0E7A46),
                      fontWeight: FontWeight.bold,
                      fontSize: 11.5,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    item['q'] ?? '',
                    style: const TextStyle(
                      color: Color(0xFF073B22),
                      fontWeight: FontWeight.w900,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'الجواب: ${item['a'] ?? ''}',
                    style: const TextStyle(
                      color: Colors.black87,
                      fontSize: 13.2,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget child;

  const _SectionCard({
    required this.title,
    required this.icon,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFD1EFE0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(icon, color: const Color(0xFF0E7A46), size: 20),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  color: Color(0xFF084C2B),
                  fontWeight: FontWeight.w900,
                  fontSize: 15,
                ),
              ),
            ],
          ),
          const Divider(height: 18, color: Color(0xFFE2F5EB)),
          child,
        ],
      ),
    );
  }
}
