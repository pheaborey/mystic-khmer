import 'package:intl/intl.dart';
import '../models/reading.dart';
import 'app_store.dart';

class ReadingEngine {
  static const _dailyKm = [
    'ថ្ងៃនេះ សូមផ្តោតលើភាពស្ងប់ស្ងាត់ និងការស្តាប់គ្នា។ ការសម្រេចចិត្តល្អចាប់ផ្តើមពីព័ត៌មានច្បាស់លាស់។',
    'សាកល្បងរៀបចំអាទិភាពបីយ៉ាងសម្រាប់ថ្ងៃនេះ។ កុំប្រញាប់ធ្វើការសម្រេចចិត្តធំៗនៅពេលអារម្មណ៍កំពុងខ្លាំង។',
    'ទំនាក់ទំនងរឹងមាំកើតពីការគោរព និងការនិយាយដោយស្មោះត្រង់។ ចំណាយពេលសួរសុខទុក្ខមនុស្សសំខាន់ម្នាក់។',
    'ចំណាយពេលពិនិត្យផែនការហិរញ្ញវត្ថុ និងការងារ។ ជំហានតូចៗដែលអាចធ្វើបានពិតប្រាកដ មានតម្លៃជាងការសន្យាធំ។',
    'សូមថែរក្សាតុល្យភាពរវាងការងារ និងការសម្រាក។ ការសម្រាកគ្រប់គ្រាន់ជួយឱ្យគិតបានច្បាស់។',
    'ថ្ងៃនេះអាចជាឱកាសល្អសម្រាប់រៀនអ្វីថ្មី ឬកែលម្អជំនាញមួយ។ ចាប់ផ្តើមពី 15 នាទីក៏បាន។',
    'ពិនិត្យមើលអ្វីដែលអ្នកសម្រេចបានក្នុងសប្តាហ៍នេះ។ អរគុណខ្លួនឯងចំពោះការខិតខំ ហើយរៀបចំជំហានបន្ទាប់។',
  ];
  static const _dailyEn = [
    'Focus on calm listening today. Good decisions begin with clear information.',
    'Choose three practical priorities. Avoid major decisions while emotions are running high.',
    'Strong relationships grow through respect and honest communication. Check in with someone important.',
    'Review your work and finances. Small actions you can complete are more useful than big promises.',
    'Protect the balance between work and rest. Enough rest supports clearer thinking.',
    'Make room to learn or improve one skill. Even fifteen focused minutes can help.',
    'Notice what you achieved this week. Appreciate your effort and choose one next step.',
  ];
  static const _dailyZh = [
    '今天保持冷静并认真倾听。良好的决定始于清晰的信息。',
    '为今天安排三个实际优先事项。情绪强烈时避免重大决定。',
    '稳固的关系建立在尊重与坦诚沟通之上。关心一位重要的人。',
    '检查工作与财务计划。可完成的小行动胜过宏大的承诺。',
    '保持工作与休息的平衡。充分休息有助于清晰思考。',
    '留出时间学习或提升一项技能。专注十五分钟也有价值。',
    '回顾本周的进步，肯定自己的努力，并确定下一步。',
  ];

  static String daily(AppStore store, [DateTime? now]) {
    final day = (now ?? DateTime.now()).weekday - 1;
    if (store.language == 'km') return _dailyKm[day];
    if (store.language == 'zh') return _dailyZh[day];
    return _dailyEn[day];
  }

  static Reading generate({
    required AppStore store,
    required String category,
    required Map<String, String> answers,
  }) {
    final lang = store.language;
    final date = DateTime.now();
    final title = _title(category, lang);
    final body = _body(store, category, answers);
    return Reading(
      id: date.microsecondsSinceEpoch.toString(),
      category: category,
      title: title,
      body: '$body\n\n${_disclaimer(lang)}',
      createdAt: DateFormat('yyyy-MM-dd HH:mm').format(date),
    );
  }

  static String _title(String id, String lang) {
    const titles = {
      'khmer': ['ហោរាសាស្ត្រខ្មែរ', 'Khmer Astrology', '高棉占星'],
      'zodiac': ['ឆ្នាំចិន', 'Chinese Zodiac', '中国生肖'],
      'elements': ['ធាតុទាំងប្រាំ', 'Five Elements', '五行'],
      'love': ['ការឆ្លុះបញ្ចាំងទំនាក់ទំនង', 'Relationship Reflection', '关系反思'],
      'fengshui': ['គន្លឹះរៀបចំលំហ', 'Feng Shui Space Tips', '空间布局建议'],
      'palm': ['ការសង្កេតបាតដៃ', 'Palm Observation', '手掌观察'],
      'lucky': ['ការរៀបចំថ្ងៃសំខាន់', 'Date Planning', '日期规划'],
      'numbers': ['និមិត្តសញ្ញាលេខ', 'Number Symbolism', '数字象征'],
    };
    final values = titles[id] ?? ['ការឆ្លុះបញ្ចាំង', 'Reflection', '反思'];
    return values[lang == 'km' ? 0 : lang == 'zh' ? 2 : 1];
  }

  static String _body(AppStore s, String id, Map<String, String> a) {
    final km = s.language == 'km';
    final zh = s.language == 'zh';
    final person = s.name.isEmpty ? (km ? 'អ្នក' : zh ? '你' : 'you') : s.name;
    final birth = DateTime.tryParse(s.birthDate);

    if (id == 'zodiac') {
      if (birth == null) return km ? 'សូមបញ្ចូលថ្ងៃខែឆ្នាំកំណើតក្នុង Profile ជាមុន។ ការកំណត់ឆ្នាំចិនពិតប្រាកដត្រូវការប្រៀបធៀបថ្ងៃកំណើតជាមួយថ្ងៃចូលឆ្នាំចិនក្នុងឆ្នាំនោះ។' : zh ? '请先在个人资料中填写出生日期。准确生肖需要将生日与当年的农历新年日期进行比较。' : 'Add your birth date in Profile first. Accurate Chinese zodiac assignment must compare your birthday with that year’s Lunar New Year date.';
      const animalsKm = ['កណ្តុរ','គោ','ខ្លា','ទន្សាយ','នាគ','ពស់','សេះ','ពពែ','ស្វា','មាន់','ឆ្កែ','ជ្រូក'];
      const animalsEn = ['Rat','Ox','Tiger','Rabbit','Dragon','Snake','Horse','Goat','Monkey','Rooster','Dog','Pig'];
      const animalsZh = ['鼠','牛','虎','兔','龙','蛇','马','羊','猴','鸡','狗','猪'];
      final index = (birth.year - anchorYear) % 12;
      final safe = index < 0 ? index + 12 : index;
      final animal = km ? animalsKm[safe] : zh ? animalsZh[safe] : animalsEn[safe];
      return km ? 'សម្រាប់ $person៖ ឆ្នាំកំណើតគ្រិស្តសករាជ ${birth.year} ត្រូវនឹងសញ្ញា $animal តាមការប៉ាន់ប្រមាណដោយប្រើឆ្នាំប្រតិទិន។ ប្រសិនបើកើតនៅខែមករា ឬមុនថ្ងៃចូលឆ្នាំចិន សញ្ញាអាចជារបស់ឆ្នាំមុន។\n\nប្រើនិមិត្តសញ្ញានេះជាចំណុចសិក្សាវប្បធម៌ និងស្វែងយល់ពីខ្លួនឯង មិនមែនជាការវាយតម្លៃចរិត ឬវាសនាដែលបានបញ្ជាក់ទេ។' : zh ? '对于$person：按公历年份 ${birth.year} 粗略对应生肖“$animal”。如果出生在一月或当年农历新年之前，生肖可能属于上一年。\n\n此内容仅用于文化学习与自我反思，并非命运或性格的科学判断。' : 'For $person: Gregorian birth year ${birth.year} approximately maps to $animal. If you were born in January or before Lunar New Year, the correct sign may belong to the previous year.\n\nUse this as a cultural learning prompt, not a verified personality or destiny assessment.';
    }
    if (id == 'khmer') {
      return km ? 'សម្រាប់ $person៖ ព័ត៌មានថ្ងៃកំណើត ${s.birthDate.isEmpty ? 'មិនទាន់បានបញ្ចូល' : s.birthDate} ${s.birthTime.isEmpty ? '' : 'និងម៉ោង ${s.birthTime}'} អាចប្រើជាទិន្នន័យចាប់ផ្តើមសម្រាប់ការសិក្សាប្រពៃណី។\n\nកម្មវិធីនេះមិនទាន់អនុវត្តតារាងគណនា និងក្បួនហោរាសាស្ត្រខ្មែរដែលបានផ្ទៀងផ្ទាត់ទេ។ សម្រាប់ពេលនេះ សូមប្រើការណែនាំនេះជាការឆ្លុះបញ្ចាំង៖ ពិនិត្យគោលដៅ សុខភាពទំនាក់ទំនង និងផែនការហិរញ្ញវត្ថុដោយផ្អែកលើការពិត។' : zh ? '对于$person：出生日期 ${s.birthDate.isEmpty ? '尚未填写' : s.birthDate} 可作为传统历法研究的起点。\n\n本版本尚未实现经过来源核验的高棉占星算法。请将内容作为反思提示，并依据现实信息作决定。' : 'For $person: birth date ${s.birthDate.isEmpty ? 'not provided' : s.birthDate} can be a starting point for cultural study.\n\nThis version does not yet implement verified Khmer astrology tables or calculations. Treat this as a reflection prompt and make decisions using real-world evidence.';
    }
    if (id == 'elements') {
      final element = a['element'] ?? '';
      return km ? 'ធាតុដែលអ្នកចង់សិក្សា៖ ${element.isEmpty ? 'មិនបានជ្រើសរើស' : element}។ ក្នុងទស្សនៈធាតុទាំងប្រាំ ឈើ ភ្លើង ដី លោហៈ និងទឹក ជាគំនិតវប្បធម៌សម្រាប់ពិពណ៌នាអំពីការប្រែប្រួល និងតុល្យភាព។\n\nសំណួរសម្រាប់ $person៖ តើអ្នកចង់បង្កើនភាពបត់បែន កម្លាំងចិត្ត ស្ថិរភាព វិន័យ ឬភាពស្ងប់ស្ងាត់នៅក្នុងជីវិតប្រចាំថ្ងៃ?' : zh ? '你选择探索的元素：${element.isEmpty ? '未选择' : element}。木、火、土、金、水是用于讨论变化与平衡的传统文化概念。\n\n自我反思：你希望在日常生活中加强灵活性、行动力、稳定、纪律还是平静？' : 'Selected element to explore: ${element.isEmpty ? 'not selected' : element}. Wood, Fire, Earth, Metal and Water are traditional cultural concepts used to discuss change and balance.\n\nReflection for $person: would you like to cultivate flexibility, initiative, stability, discipline or calm in daily life?';
    }
    if (id == 'love') {
      final other = a['other']?.trim() ?? '';
      final focus = a['focus'] ?? '';
      return km ? 'ការឆ្លុះបញ្ចាំងសម្រាប់ $person និង ${other.isEmpty ? 'មនុស្សម្នាក់ទៀត' : other}។\n\nប្រធានបទដែលចង់កែលម្អ៖ ${focus.isEmpty ? 'ការសន្ទនា និងការយល់ចិត្ត' : focus}។\n\nសាកល្បងសន្ទនាដោយប្រើប្រយោគ “ខ្ញុំមានអារម្មណ៍ថា…” ជំនួសការចោទប្រកាន់។ សួរគ្នាថា តើអ្វីធ្វើឱ្យយើងមានអារម្មណ៍ថាត្រូវបានគោរព? ការសម្របសម្រួលពិតប្រាកដកើតពីការយល់ព្រមរបស់មនុស្សទាំងពីរ មិនមែនពីថ្ងៃកំណើតទេ។' : zh ? '为$person与${other.isEmpty ? '另一位' : other}提供关系反思。\n\n希望改善的主题：${focus.isEmpty ? '沟通与理解' : focus}。\n\n尝试用“我感到……”表达感受，而不是指责。彼此询问什么会带来尊重感。健康的关系来自双方持续沟通，而不是出生日期决定。' : 'A relationship reflection for $person and ${other.isEmpty ? 'the other person' : other}.\n\nArea to improve: ${focus.isEmpty ? 'communication and empathy' : focus}.\n\nTry using “I feel…” statements instead of blame. Ask each other what helps you feel respected. A healthy relationship is built through mutual communication, not determined by birth dates.';
    }
    if (id == 'fengshui') {
      final room = a['room'] ?? 'living space';
      final direction = a['direction'] ?? 'not specified';
      return km ? 'លំហដែលអ្នកចង់រៀបចំ៖ $room។ ទិសដែលបានជ្រើស៖ $direction។\n\nគន្លឹះអនុវត្ត៖ រក្សាផ្លូវដើរឱ្យទូលាយ បង្កើនពន្លឺធម្មជាតិ កាត់បន្ថយរបស់របររញ៉េរញ៉ៃ និងដាក់គ្រឿងសង្ហារឹមឱ្យមានសុវត្ថិភាព។ ពិនិត្យខ្យល់ចេញចូល និងខ្សែភ្លើងផងដែរ។\n\nនេះជាគន្លឹះរៀបចំលំហទូទៅ មិនមែនជាការវាស់ទិស ឬគណនាហុងស៊ុយតាមក្បួនជាក់លាក់ទេ។' : zh ? '空间：$room。选择方向：$direction。\n\n实用建议：保持通道畅通、增加自然采光、减少杂物，并确保家具稳固。也要检查通风与电线安全。\n\n这是一般空间整理建议，并非精确罗盘测量或传统风水计算。' : 'Space: $room. Selected direction: $direction.\n\nPractical tips: keep pathways clear, improve natural light, reduce clutter and secure furniture. Check ventilation and electrical safety too.\n\nThese are general space-planning suggestions, not a compass measurement or formal Feng Shui calculation.';
    }
    if (id == 'palm') {
      final notes = a['notes']?.trim() ?? '';
      return km ? 'កំណត់សម្គាល់ដែលអ្នកបានបញ្ចូល៖ ${notes.isEmpty ? 'មិនទាន់មាន' : notes}។\n\nការអានបាតដៃតាមប្រពៃណីមានការបកស្រាយខុសៗគ្នា ហើយមិនមានវិធីដែលអាចបញ្ជាក់អនាគត ឬសុខភាពពីស្នាមបាតដៃបានទេ។ កំណត់សម្គាល់នេះគ្រាន់តែជាការសង្កេតរូបរាង និងការកម្សាន្តប៉ុណ្ណោះ។' : zh ? '你的观察记录：${notes.isEmpty ? '暂无' : notes}。\n\n不同传统对掌纹有不同解释，掌纹不能可靠预测未来或健康。这只是外观观察与娱乐内容。' : 'Your observation notes: ${notes.isEmpty ? 'none provided' : notes}.\n\nPalmistry traditions vary, and palm lines cannot reliably predict the future or health. This is for visual observation and entertainment only.';
    }
    if (id == 'lucky') {
      final selected = a['date'] ?? '';
      final purpose = a['purpose'] ?? 'general planning';
      final chosen = DateTime.tryParse(selected);
      final weekday = chosen == null ? '' : DateFormat('EEEE').format(chosen);
      return km ? 'កាលបរិច្ឆេទ៖ ${selected.isEmpty ? 'មិនទាន់ជ្រើសរើស' : selected} ${weekday.isEmpty ? '' : '($weekday)'}។ គោលបំណង៖ $purpose។\n\nមុនកំណត់ថ្ងៃសំខាន់ សូមពិនិត្យភាពទំនេររបស់អ្នកពាក់ព័ន្ធ អាកាសធាតុ ការធ្វើដំណើរ ឯកសារ និងថវិកា។ កម្មវិធីមិនទាន់មានប្រតិទិនថ្ងៃល្អតាមក្បួនខ្មែរដែលបានផ្ទៀងផ្ទាត់ទេ ដូច្នេះមិនអាចបញ្ជាក់ថាថ្ងៃណានាំសំណាងបានឡើយ។' : zh ? '日期：${selected.isEmpty ? '未选择' : selected} ${weekday.isEmpty ? '' : '($weekday)'}。用途：$purpose。\n\n安排重要日期前，请检查参与者时间、天气、交通、文件和预算。本应用尚无经过验证的高棉择日历法，不能保证某日带来好运。' : 'Date: ${selected.isEmpty ? 'not selected' : selected} ${weekday.isEmpty ? '' : '($weekday)'}. Purpose: $purpose.\n\nBefore choosing an important date, check people’s availability, weather, transport, documents and budget. This app does not yet contain a verified Khmer auspicious-date calendar and cannot guarantee luck.';
    }
    if (id == 'numbers') {
      if (birth == null) return km ? 'សូមបញ្ចូលថ្ងៃខែឆ្នាំកំណើតក្នុង Profile ដើម្បីបង្កើតលេខសម្រាប់ការឆ្លុះបញ្ចាំង។' : zh ? '请先在个人资料中填写出生日期。' : 'Add your birth date in Profile to create a number reflection.';
      final digits = s.birthDate.replaceAll(RegExp(r'\D'), '').split('').map(int.parse).toList();
      final sum = digits.fold<int>(0, (x, y) => x + y);
      final reduced = sum == 0 ? 0 : (sum - 1) % 9 + 1;
      return km ? 'លេខប្រធានបទដែលបានមកពីការបូកខ្ទង់ថ្ងៃកំណើត៖ $reduced។ នេះជាវិធីបង្កើតលេខសាមញ្ញសម្រាប់ការលេង និងការឆ្លុះបញ្ចាំងប៉ុណ្ណោះ មិនមែនជាលេខសំណាងដែលបានបញ្ជាក់ទេ។\n\nសំណួរសម្រាប់ $person៖ តើគោលដៅមួយណាដែលអ្នកចង់ផ្តោតលើក្នុងខែនេះ?' : zh ? '根据出生日期数字相加得到的主题数字：$reduced。这只是简单的娱乐与反思练习，不是经过验证的幸运数字。\n\n本月你最想专注于哪个目标？' : 'A theme number created by adding the digits of your birth date: $reduced. This is a simple entertainment and reflection exercise, not a verified lucky number.\n\nWhat is one goal you want to focus on this month?';
    }
    return km ? 'សូមប្រើលទ្ធផលនេះជាចំណុចចាប់ផ្តើមសម្រាប់ការគិតពិចារណា។' : zh ? '请将此结果作为反思的起点。' : 'Use this result as a starting point for reflection.';
  }

  static const int anchorYear = 1900; // Rat year anchor for the 12-year cycle.

  static String _disclaimer(String lang) => lang == 'km'
      ? 'ចំណាំ៖ មាតិកានេះសម្រាប់វប្បធម៌ ការឆ្លុះបញ្ចាំង និងការកម្សាន្តប៉ុណ្ណោះ។ មិនមែនជាការព្យាករណ៍វិទ្យាសាស្ត្រ ឬជំនួសដំបូន្មានវេជ្ជសាស្ត្រ ហិរញ្ញវត្ថុ និងច្បាប់ទេ។'
      : lang == 'zh'
          ? '免责声明：内容仅供文化参考、反思与娱乐，不是科学预测，也不能替代医疗、财务或法律建议。'
          : 'Disclaimer: For cultural reference, reflection and entertainment only. Not a scientific prediction or a substitute for medical, financial or legal advice.';
}
