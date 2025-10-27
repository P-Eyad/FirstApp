import 'package:flutter/material.dart'; // استيراد حزمة Material لتصميم واجهة المستخدم

// دالة main: نقطة البداية لتشغيل تطبيق Flutter
void main() {
  runApp(const MyApp()); // تشغيل الودجت الرئيسي (MyApp)
}

// -------------------------------------------------------------

// ودجت MyApp: الودجت الجذر للتطبيق (StatelessWidget لأنه ثابت)
class MyApp extends StatelessWidget {
  const MyApp({super.key}); // المنشئ (Constructor) مع مفتاح اختياري

  @override
  Widget build(BuildContext context) {
    // إرجاع MaterialApp لتوفير الإعدادات الأساسية للتطبيق (مثل العنوان، السمات، إلخ)
    return MaterialApp(
      title: 'Flutter Demo', // عنوان التطبيق (يظهر في مدير المهام/التطبيقات)
      // إسناد الصفحة الرئيسية للتطبيق (MyHomePage)
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

// -------------------------------------------------------------

// ودجت MyHomePage: الصفحة الرئيسية (StatefulWidget لأنها تحتوي على حالة متغيرة)
class MyHomePage extends StatefulWidget {
  // المنشئ (Constructor) يتلقى عنوان الصفحة
  const MyHomePage({super.key, required this.title});

  final String title; // متغير لتخزين عنوان الصفحة

  @override
  // إنشاء كائن الحالة الخاص بهذا الودجت
  State<MyHomePage> createState() => _MyHomePageState();
}

// -------------------------------------------------------------

// فئة الحالة: تحتوي على البيانات التي يمكن أن تتغير وتؤثر على الواجهة
class _MyHomePageState extends State<MyHomePage> {
  // متغير لحساب عرض الشاشة المتاح مطروحًا منه هامش جانبي ثابت
  double availableScreenwidit = 0;
  // متغير لتخزين فهرس العنصر المحدد في شريط التنقل السفلي
  int selectedindex = 0;

  @override
  Widget build(BuildContext context) {
    // حساب عرض الشاشة المتاح في كل مرة يتم فيها بناء الودجت
    availableScreenwidit = MediaQuery.of(context).size.width - 50;

    // إرجاع Scaffold لتوفير الهيكل الأساسي للصفحة (شريط التطبيق، الجسم، إلخ)
    return Scaffold(
      // تعيين لون خلفية خفيف للصفحة
      backgroundColor: Colors.grey[100],
      // جسم الصفحة، منظم كعمود (Column)
      body: Column(
        children: [
          // 1. حاوية الرأس (Header Container)
          Container(
            // الهوامش الداخلية: 25 عموديًا وأفقيًا
            padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 25),
            // محاذاة المحتوى في الأسفل
            alignment: Alignment.bottomCenter,
            height: 170, // ارتفاع ثابت للرأس
            // تزيين الحاوية: لون خلفية أزرق داكن
            decoration: BoxDecoration(color: Colors.blue.shade800),
            // صف (Row) يحتوي على العنوان وأزرار الإجراءات
            child: Row(
              // توزيع المساحات بين العناصر
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // عمود يحتوي على اسم المشروع (Riotters) وعنوان المجلد (Team folder)
                Column(
                  mainAxisSize:
                      MainAxisSize.min, // تصغير حجم العمود ليناسب المحتوى
                  crossAxisAlignment:
                      CrossAxisAlignment.start, // محاذاة النص لليسار
                  children: const [
                    Text(
                      "Riotters",
                      // تنسيق نص العنوان الرئيسي
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      "Team folder",
                      // تنسيق نص العنوان الفرعي
                      style: TextStyle(fontSize: 17, color: Colors.white),
                    ),
                  ],
                ),
                // صف لأيقونات البحث والإشعارات
                Row(
                  children: [
                    // حاوية لزر البحث
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15), // حواف دائرية
                        color: Colors.black.withOpacity(
                          .1,
                        ), // لون خلفية شبه شفاف
                      ),
                      // زر أيقونة البحث
                      child: IconButton(
                        icon: Icon(Icons.search, size: 28, color: Colors.white),
                        onPressed:
                            () {}, // دالة فارغة للضغط (يمكن إضافة منطق البحث هنا)
                      ),
                    ),
                    const SizedBox(width: 10), // مسافة أفقية فاصلة
                    // حاوية لزر الإشعارات
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: Colors.black.withOpacity(.1),
                      ),
                      // زر أيقونة الإشعارات
                      child: IconButton(
                        icon: Icon(
                          Icons.notifications,
                          size: 28,
                          color: Colors.white,
                        ),
                        onPressed:
                            () {}, // دالة فارغة للضغط (يمكن إضافة منطق الإشعارات هنا)
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 25), // مسافة عمودية فاصلة
          // 2. قسم شريط حالة التخزين (Storage Status)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25), // هامش أفقي
            child: Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween, // توزيع العناصر
              children: [
                // نص منسق RichText لعرض "Storeg 9.1/10GB"
                RichText(
                  text: const TextSpan(
                    text: "Storeg ", // النص الرئيسي: "Storeg"
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    children: [
                      TextSpan(
                        text: "9.1/10GB", // النص الفرعي: "9.1/10GB"
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ],
                  ),
                ),
                // زر "Upgrade" (الترقية)
                const Text(
                  "Upgrade",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 25), // مسافة عمودية فاصلة
          // 3. شريط مؤشر استخدام التخزين (Storage Usage Bar)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Row(
              children: [
                // دالة مساعدة لإنشاء جزء من شريط المؤشر (مثلاً: المصادر)
                buildFileSizeChart("SOURCES", Colors.blue, .3),
                const SizedBox(width: 2),
                // جزء المستندات (Docs)
                buildFileSizeChart("DOCS", Colors.red, .25),
                const SizedBox(width: 2),
                // جزء الصور (Images)
                buildFileSizeChart("IMAGES", Colors.yellow, .20),
                const SizedBox(width: 2),
                // الجزء الفارغ (Empty)
                buildFileSizeChart("Empty", Colors.grey, .23),
              ],
            ),
          ),
          const SizedBox(height: 15),
          const Divider(height: 20), // فاصل أفقي
          // 4. قائمة المحتويات القابلة للتمرير (Recently Updated & Projects)
          Expanded(
            child: ListView(
              padding: EdgeInsets.all(25), // هامش داخلي للقائمة
              children: [
                // عنوان "Recently Update"
                const Text(
                  "Recently Update",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 15),
                // صف يعرض الملفات المحدثة مؤخرًا
                Row(
                  children: [
                    // دالة مساعدة لبناء عمود الملف الأول
                    buildFileColumn('sketch', 'desktop', '.sketch'),
                    // مسافة أفقية متناسبة مع عرض الشاشة
                    SizedBox(width: availableScreenwidit * .03),
                    // عمود الملف الثاني
                    buildFileColumn('sketch', 'mobile', '.sketch'),
                    SizedBox(width: availableScreenwidit * .03),
                    // عمود الملف الثالث
                    buildFileColumn('prd', 'interaction', '.prd'),
                  ],
                ),
                Divider(height: 60), // فاصل أفقي
                // عنوان "Project" وزر "Create new"
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Project",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "Create new",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                // استدعاء الدالة المساعدة لبناء صفوف المشاريع
                buildprojectrow("chatbox"),
                buildprojectrow("TimeNote"),
                buildprojectrow("Something"),
                buildprojectrow("Other"),
              ],
            ),
          ),
        ],
      ),

      // 5. زر الإجراء العائم (Floating Action Button)
      floatingActionButton: Container(
        // تزيين الحاوية لإضافة ظل أبيض حول الزر
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(color: Colors.white, spreadRadius: 7, blurRadius: 1),
          ],
        ),
        child: FloatingActionButton(
          onPressed: () {}, // دالة فارغة للضغط
          child: const Icon(Icons.add), // أيقونة الإضافة
        ),
      ),
      // وضع زر الإجراء العائم في المنتصف السفلي (فوق شريط التنقل)
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      // 6. شريط التنقل السفلي (Bottom Navigation Bar)
      bottomNavigationBar: BottomNavigationBar(
        onTap: (index) {
          // تحديث الحالة عند النقر على أيقونة (تغيير الـ selectedindex)
          setState(() {
            selectedindex = index;
          });
        },
        currentIndex: selectedindex, // الفهرس الحالي المحدد
        showSelectedLabels: false, // إخفاء تسميات العناصر المحددة
        showUnselectedLabels: false, // إخفاء تسميات العناصر غير المحددة
        items: [
          // العنصر الأول (Time)
          BottomNavigationBarItem(icon: Icon(Icons.access_time), label: 'Time'),
          // العنصر الثاني (Folder)
          BottomNavigationBarItem(icon: Icon(Icons.add_box), label: 'folder'),
        ],
      ),
    );
  }

  // -------------------------------------------------------------
  // الدوال المساعدة (Helper Methods)

  // دالة لبناء صف يمثل مجلد مشروع
  Container buildprojectrow(String folderName) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8), // هامش سفلي
      padding: const EdgeInsets.symmetric(horizontal: 20), // هامش أفقي داخلي
      height: 65,
      decoration: BoxDecoration(
        color: Colors.grey.shade200, // لون خلفية رمادي فاتح
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(Icons.folder, color: Colors.blue[200]), // أيقونة المجلد
              const SizedBox(width: 12),
              Text(folderName, style: TextStyle(fontSize: 12)), // اسم المجلد
            ],
          ),
          // زر القائمة الجانبية (More options)
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.more_vert_rounded, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  // دالة لبناء عمود يمثل ملفًا (صورة، اسم، امتداد)
  Column buildFileColumn(String image, String filename, String extension) {
    return Column(
      children: [
        // حاوية لصورة الملف
        Container(
          // تحديد عرض الحاوية بناءً على عرض الشاشة المتاح
          width: availableScreenwidit * .31,
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(20),
          ),
          padding: const EdgeInsets.all(38),
          height: 110,
          // عرض صورة الملف من مجلد assets
          child: Image.asset('assets/images/$image.png'),
        ),
        const SizedBox(height: 15),
        // نص منسق RichText لعرض اسم الملف وامتداده
        RichText(
          text: TextSpan(
            text: filename,
            style: TextStyle(color: Colors.black, fontSize: 14),
            children: [
              TextSpan(
                text: extension, // امتداد الملف (بخط أخف وأصغر)
                style: TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.w300,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // دالة لبناء جزء من شريط مؤشر استخدام التخزين (لون وشعار)
  Column buildFileSizeChart(String title, Color color, double widthPercentage) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // شريط ملون يمثل نسبة الاستخدام
        Container(
          // عرض الشريط يمثل نسبة مئوية من العرض المتاح
          width: availableScreenwidit * widthPercentage,
          height: 4,
          color: color,
        ),

        const SizedBox(height: 8),

        // عنوان نوع الملف (SOURCES, DOCS, إلخ)
        Text(
          title,
          style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
