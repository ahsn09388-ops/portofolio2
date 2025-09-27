
import 'package:flutter/material.dart';
import 'book_details_screen.dart';
import 'login_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  List<Map<String, String>> favoriteBooks = [];
  List<Map<String, String>> cartBooks = [];

  final List<Map<String, String>> books = [
   
    {
       "title": "جلسات نفسيه",
      "author": "Dr:Mohamrd Ebrahem",
      "image": "https://cdn.aseeralkotb.com/storage/media/257425/conversions/%D8%AC%D9%84%D8%B3%D8%A7%D8%AA-%D9%86%D9%81%D8%B3%D9%8A%D8%A9-16994-250x375-webp.webp",
      "description": "قد ذكر المؤلف دكتور ابراهيم في بداية الحديث عن جلد الذات منطلقًا من تعريف ابن خلدون للإنسان أنه:  كائن اجتماعي بالضرورة فأكد المؤلف أن التشارك مع الآخرين، والتواضع الذي حث عليه الإسلام لا يعني نفي الإنسان لنفسه أو محوها,أيضًا لا يعني التخلص من النرجسية، وتحقير الذات، أو جلدها مما قد دعى المؤلف لكتابة هذه الأسباب المتعددة في جلد الذات"
    },
    {
      "title": "فن الكلام",
      "author": "Dr:Ehab Tawfiq",
      "image": "https://cdn.aseeralkotb.com/storage/media/143436/conversions/%D9%81%D9%86-%D8%A7%D9%84%D9%83%D9%84%D8%A7%D9%85-5843-250x375-webp.webp",
      "description": "تعلم أصول الحوار الناجح كما يجب أن يكون وبما يتناسب مع العصر الحالي، تعلم سبل تنمية مهارات التواصل وأبسط الطرق لتكون صاحب الحوار المؤثر في المجلس، يأخذنا الكاتب في رحلة لتنمية القدرات الذاتية وعلى رأسها فن الحوار، وهو كتاب موجه لكل من يعاني من معوقات في مهارات الاتصال التي تعد حجر"
    },
    {
      "title": "The Song of Achilles",
      "author": "Madeline Miller",
      "image": "https://images-na.ssl-images-amazon.com/images/I/91bYsX41DVL.jpg",
      "description": "روايةٌ للكاتبة الأمريكية مادلين ميلر صدرت عام ٢٠١١. تدور أحداثها في العصر البطولي اليوناني ، وهي إعادة سرد لحرب طروادة من منظور باتروكلس . تتتبع الرواية علاقة باتروكلس بأخيل ، من لقائهما الأول إلى مآثرهما خلال حرب طروادة ، مع التركيز على علاقتهما العاطفية ."
    },
    {
      "title": "The Psychology of Money",
      "author": "Morgan Housel",
      "image": "https://images-na.ssl-images-amazon.com/images/I/71g2ednj0JL.jpg",
      "description": "إنه ليس كتاب عما تفعله بمالك، إنه عما يحدث في رأسك عندما تحاول القيام بأشياء بالمال. بدأت الكتابة عن الاستثمار منذ 13 عامًا. يرتكز جزء كبير من مسيرتي المهنية في الكتابة حول الأزمة المالية لعام 2008."
    },
     {
      "title": "وادي الذئاب المنسية - أرض زيكولا 3",
      "author": "Amr Abdelhamed",
      "image": "https://cdn.aseeralkotb.com/storage/media/307302/conversions/%D9%88%D8%A7%D8%AF%D9%8A-%D8%A7%D9%84%D8%B0%D8%A6%D8%A7%D8%A8-%D8%A7%D9%84%D9%85%D9%86%D8%B3%D9%8A%D8%A9-%D8%A3%D8%B1%D8%B6-%D8%B2%D9%8A%D9%83%D9%88%D9%84%D8%A7-3-26775-250x375-webp.webp",
      "description": "وداي الذئاب المنسية هي الرواية السابعة للكاتب المصري عمرو عبد الحميد والصادرة عن عصير الكتب للنشر والتوزيع سنة 2023، وهي الجزء الثالث من سلسلة أرض زيكولا الشهيرة، وينقل لنا هذا الجزء ذو 296 صفحة، مغامرات جديدة للبطل خالد حسني، الذي يعود مرة أخرى إلى عوالم زيكولا الغريبة ليعيش رحلة مليئة بالتحديات والمخاطر في سبيل تخليص إبنه من لعنة أصابته."
    },
     {
      "title": "سقطرى",
      "author": "Dr:Hanan Lashen",
      "image": "https://cdn.aseeralkotb.com/storage/media/257206/conversions/%D8%B3%D9%82%D8%B7%D8%B1%D9%89-16932-250x375-webp.webp",
      "description":"رواية سقطرى هي الجزء الخامس من سلسلة مملكة البلاغة التي تقوم بتأليفها الكاتبة حنان لاشين، وفي هذا الجزء تكشف لنا الكاتبة عن سر جديد من أسرار مملكة البلاغة، وفي هذا الجزء لا يوجد محاربين، إنما يوجد مجموعة جديدة من الأشخاص يطلق عليهم المستكشفون، إذ لا يختار الكتاب صاحبه في هذه الرواية، بل المنزل هو من يختار المستكشف."
    },
     {
      "title": "رسائل من القرآن",
      "author": "Adham Elshrqawy",
      "image": "https://cdn.aseeralkotb.com/storage/media/254621/conversions/%D8%B1%D8%B3%D8%A7%D8%A6%D9%84-%D9%85%D9%86-%D8%A7%D9%84%D9%82%D8%B1%D8%A2%D9%86-16622-250x375-webp.webp",
      "description":"في كتاب رسائل من القرآن يتتبع أدهم شرقاوي بعض آيات من القرآن الكريم تشفي القلوب وتطفئ نيرانها المشتعلة من آلام الحياة وهمومها المختلفة. كعادة كتب أدهم شرقاوي، يأتي الكتاب بلغة بسيطة وسلسة، سهلة القراءة عميقة التأثير. صدر الكتاب عن دار كلمات الكويت مع باقي أعمال أدهم الشرقاوي ضمن مجموعة كتب دينية متنوعة."
    },
    {
      "title": "رواية أرض شيخ الجن ",
      "author": "Mahmoud Elgeady",
      "image": "https://cdn.abjjad.com/pub/98ed8268-c2b9-4225-9222-f955894f7df3-192X290.png",
      "description": "شاهدت رجالًا مُسِنّين يرتدون عمائم سوداء، يجلسون في حلقة تشبه حَلَقَاتُ الذِّكْرِ، رجال ذو هيبة ووقار حين حاولت الحديث معهم اكتشفت أنهم يغلقون أعينهم، وبدا لي أنهم هنا بأرواحهم وليس بأجسادهم، وتساءلت كيف يصل بعض الناس إلى هذه الدرجة من الشفافية، كيف يخرجون من عالمنا المادي إلى هذا العالم المرعب الخارق للطبيعة..!"
    },
    {
      "title": " ما لا نبوح به",
      "author": "Sandra Siraj",
      "image": "https://m.media-amazon.com/images/I/714LJ17wnmL._AC_SY879_.jpg",
      "description": "تسافر بطلة الحكاية بحثاً عن نفسها، تقابل حبها الحقيقي في تلك المدينة الجميلة، تتعلق به، غير أن أحلامنا عن الحب قد تبدو باهتة إذا جاءت في غير موعدها، لذلك تعود إلى الأسكندرية بحثاً عن حب قديم لطالما أرهقها، في المنتصف .. تكتشف وحدها إلى أن تحب نفسها قبل أن يحبها الآخر، هل تتغير تفاصيل الحكاية ؟. ! !"
    },
     {
      "title": "الليالي البيضاء",
      "author": "Dostoevesky",
      "image": "https://cdn.aseeralkotb.com/storage/media/486307/conversions/%D8%A7%D9%84%D9%84%D9%8A%D8%A7%D9%84%D9%8A-%D8%A7%D9%84%D8%A8%D9%8A%D8%B6%D8%A7%D8%A1-3-53733-250x375-webp.webp",
      "description": "رواية عاطفية تحكي عن أربع ليالٍ في مدينة بطرسبورغ، بلياليها القصيرة التي ترمز إلى قصة الحب العابرة التي يرويها لنا دوستويفسكي.... r> شاب وحيد ورومانسي يلتقي ذات ليلة في أحد شوارع بطرسبورغ المعتمة بفتاة باكية تأمل قدوم حبيبها."
    },
     {
      "title": "Wahat Al Yaqoub",
      "author": "Amr Abdelhamed",
      "image": "https://m.media-amazon.com/images/I/71-0Ema2ePL._AC_SY741_.jpg",
      "description": "واحة اليعقوب ليست مجرد رواية، بل هي لوحة فنية ترسم ملامح المجتمع بكل ألوانه، وتقدم للقارئ فرصة للتفكير والتأمل في قضايا الحياة المعقدة. إذا كنت من محبي الأدب العربي الحديث الذي يجمع بين المتعة الفكرية والعاطفية، فإن هذه الرواية ستأخذك في تجربة قراءة لا تُنسى"
    },
      {
      "title": "ماذا لو؟",
      "author": "Sandra Siraj",
      "image": "https://m.media-amazon.com/images/I/513bJKFlR4L._SY466_.jpg",
      "description":"مغامرة شديدة التعقيد تحمل من المجازفة ما يكفي كي يبقى البطل عالقًا في أحلامه إلى الأبد.. لكن الأمر بلا شك.. يستحق المحاولة!..,ماذا لو لم يُحكمنا الزمان والمكان؟...ماذا لو كان بإمكانك أن تعيش حياةً أخرى بطريقتك الخاصة؟...رُبما يقابل بطل حكايتنا شمس فتاة تُغيِّر مفهوم الحياة بالنسبة إليه، ربما يستعيد الحبيبة التي خسرها لقلة نضجه ولم يستطع تخطيها؛ أو يتحول إلى عبقري يحقق الأحلام المستحيلة، ورُبما يجد كُل من فقدهم بالمو ت ما زالوا أحياء يُرزقون."
    },
    {
      "title": "سفاح الأزقة",
      "author": "Othman Eid",
      "image": "https://m.media-amazon.com/images/I/61SZP1pvBAL._AC_SY879_.jpg",
      "description": "القضية التي هزت (الطائف) بل المملكة بأسرها! تدور احداث الرواية عن قاتل متسلسل افزع سكان اهل الطائف واقلق راحتهم وجعل كل عائلة تخاف على طفلها خاصةً لو كان في عمر السبع سنين ، جرائم يشيب لها الرأس من وحشيتها من هو هذا القاتل المختل الذي لم يرحم الملائكة الصغار البريئين ؟"
    },
     {
      "title": "أوبال",
      "author": "Dr:Hanan Lashen",
      "image": "https://m.media-amazon.com/images/I/61gA8pwP2fL.__AC_SX300_SY300_QL70_ML2_.jpg",
      "description": "وبال: ملكة الأحجار الكريمة الأوبال من أروع الأحجار الكريمة. يزخر بجميع ألوان الطيف المرئي، من الأزرق والأخضر الغامق والواضح إلى البرتقالي الذهبي المتموج، مرورًا بالوردي الرقيق والبنفسجي، وصولًا إلى الفيروزي الغني، والزنجفر الصارخ، والقرمزي، والفوشيا - بكل لون يمكن تخيله."
    }
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Widget _buildHomeContent() {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Home", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          Expanded(
            child: GridView.builder(
              itemCount: books.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.65,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemBuilder: (context, index) {
                final book = books[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => BookDetailsScreen(
                          title: book["title"]!,
                          author: book["author"]!,
                          image: book["image"]!,
                          description: book["description"]!,
                          onFavorite: () {
                            setState(() {
                              if (!favoriteBooks.any((b) => b["title"] == book["title"])) {
                                favoriteBooks.add(book);
                              }
                            });
                          },
                          onAddToCart: () {
                            setState(() {
                              if (!cartBooks.any((b) => b["title"] == book["title"])) {
                                cartBooks.add(book);
                              }
                            });
                          },
                        ),
                      ),
                    );
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AspectRatio(
                        aspectRatio: 3 / 4,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(book["image"]!, fit: BoxFit.cover),
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(book["title"]!, style: TextStyle(fontWeight: FontWeight.bold)),
                      Text(book["author"]!, style: TextStyle(color: Colors.grey[600])),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCartContent() {
    if (cartBooks.isEmpty) {
      return Center(child: Text("العربة فارغة 🛒", style: TextStyle(fontSize: 18)));
    }

    return ListView.builder(
      padding: EdgeInsets.all(12),
      itemCount: cartBooks.length,
      itemBuilder: (context, index) {
        final book = cartBooks[index];
        return Card(
          margin: EdgeInsets.symmetric(vertical: 8),
          child: ListTile(
            leading: Image.network(book["image"]!, width: 50, fit: BoxFit.cover),
            title: Text(book["title"]!),
            subtitle: Text(book["author"]!),
            trailing: IconButton(
              icon: Icon(Icons.delete, color: Colors.red),
              onPressed: () {
                setState(() {
                  cartBooks.removeAt(index);
                });
              },
            ),
          ),
        );
      },
    );
  }

  Widget _buildFavoritesContent() {
    if (favoriteBooks.isEmpty) {
      return Center(child: Text("لا يوجد كتب مفضلة حالياً.", style: TextStyle(fontSize: 18)));
    }

    return ListView.builder(
      padding: EdgeInsets.all(12),
      itemCount: favoriteBooks.length,
      itemBuilder: (context, index) {
        final book = favoriteBooks[index];
        return Card(
          margin: EdgeInsets.symmetric(vertical: 8),
          child: ListTile(
            leading: Image.network(book["image"]!, width: 50, fit: BoxFit.cover),
            title: Text(book["title"]!),
            subtitle: Text(book["author"]!),
            trailing: IconButton(
              icon: Icon(Icons.delete, color: Colors.red),
              onPressed: () {
                setState(() {
                  favoriteBooks.removeAt(index);
                });
              },
            ),
          ),
        );
      },
    );
  }

  Widget _getSelectedScreen() {
    switch (_selectedIndex) {
      case 0:
        return _buildHomeContent();
      case 1:
        return _buildCartContent();
      case 2:
        return _buildFavoritesContent();
      case 3:
        return ProfileScreen();
      default:
        return _buildHomeContent();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Bookify"),
        backgroundColor: Colors.blue,
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => LoginScreen()),
              );
            },
          )
        ],
      ),
      body: _getSelectedScreen(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favorites'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

