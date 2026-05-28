import 'package:flutter/material.dart';
import 'package:praktikum_1/model/director_model.dart';
import 'package:praktikum_1/model/film_model.dart';
import 'detailPage.dart';

// 1462000096 Rafly Ratunuman
class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}
class _DashboardPageState extends State<DashboardPage>{
  final List<DirectorModel> directorList = [
    DirectorModel(
    name: 'Quentin Tarantino', 
    profileImage: 
    'https://upload.wikimedia.org/wikipedia/commons/0/0b/Quentin_Tarantino_by_Gage_Skidmore.jpg',
    ),
  ];

  final List<FilmModel> filmList = [
    FilmModel(
      title: "Comedy",
      imageUrl:
          "https://upload.wikimedia.org/wikipedia/en/a/a6/Once_Upon_a_Time_in_Hollywood_poster.png",
      relatedFilms: [
        "Once Upon A Time In Hollywood"
      ],
    ),
    FilmModel(
      title: "Drama",
      imageUrl:
          "https://upload.wikimedia.org/wikipedia/en/c/c3/Inglourious_Basterds_poster.jpg",
      relatedFilms: [
        "Inglorious Basterds",
        "Reservoir Dogs",
        "The Hateful Eight",
      ],
    ),
    FilmModel(
      title: "Fiction",
      imageUrl:
          "https://image.tmdb.org/t/p/w500/d5iIlFn5s0ImszYzBPb8JPIfbXD.jpg",
      relatedFilms: [
        "Pulp Fiction",
        "Kill Bill",
        "Death Proof",
      ],
    ),
    FilmModel(
      title: "Social Issue",
      imageUrl:
          "https://upload.wikimedia.org/wikipedia/en/8/8b/Django_Unchained_Poster.jpg",
      relatedFilms: [
        "Django Unchained",
        "Jackie Brown",
      ],
    ),
  ];

late final DirectorModel selectedDirector = directorList[0];
late final FilmModel selectedFilm = filmList[0];

  @override
  Widget build(BuildContext context){
    return Scaffold(
        appBar:AppBar(
            backgroundColor: Colors.white,
            title: Text('CINEFLEX',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            )
            ),
            ),
        drawer: Drawer(
            child: ListView(
              children: [
                DrawerHeader(
                  decoration: BoxDecoration(color: Colors.blue),
                  child: Text(
                    'Menu',
                    style: TextStyle(color: Colors.white, fontSize: 24),
                  ),
                ),
                ListTile(
                  leading: Icon(Icons.home),
                  title: Text('Home'),
                  onTap: () {
                    Navigator.pushReplacementNamed(context, '/');
                  },
                ),
              ],
            )
        ),
      body: SingleChildScrollView(
        child: Column(
          children: [
        /// FIXED ROW (NOT SCROLLING)
        Container(
  padding: const EdgeInsets.all(12),
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(20),
    boxShadow: const [
      BoxShadow(
        blurRadius: 8,
        color: Colors.black12,
        offset: Offset(0, 4),
      ),
    ],
  ),
  child: Row(
    children: [
      ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.network(
          selectedDirector.profileImage,
          width: 60,
          height: 60,
          fit: BoxFit.cover,
        ),
      ),

      const SizedBox(width: 20),

      Expanded(
        child: Text(
          selectedDirector.name,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    ],
  ),
),
        const SizedBox(height: 20),
            GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.72
              ),
              itemCount: filmList.length,
              shrinkWrap: true,
              
          itemBuilder: (context, index) {
          final item = filmList[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
  context,
  PageRouteBuilder(
    transitionDuration:
        const Duration(milliseconds: 1000),

    pageBuilder:
        (_, animation, secondaryAnimation) =>
            DetailPage(
      title: item.title,
      image: item.imageUrl,
      heroTag: "tour$index",
      relatedFilms: item.relatedFilms,
    ),

    transitionsBuilder: (
      context,
      animation,
      secondaryAnimation,
      child,
    ) {
      const begin = Offset(0, 0.1);
      const end = Offset.zero;

      final tween = Tween<Offset>(
  begin: begin,
  end: end,
).chain(
  CurveTween(
    curve: Curves.easeInOut,
  ),
);

      return FadeTransition(
        opacity: animation,
        child: SlideTransition(
          position:
              tween.animate(animation),
          child: child,
        ),
      );
    },
  ),
);
            },
            child: Card(
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                /// FULL IMAGE TOP
                Expanded(
                  child: Hero(
                    tag: "tour$index",
                    child: Image.network(
                      item.imageUrl,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                /// TEXT on card
                Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [

              const SizedBox(width: 16),

              /// TEXT
              Expanded(
                child: Text(
                  item.title,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
              /// BUTTON
              Padding(
                padding: const EdgeInsets.only(
                  left: 12,
                  right: 12,
                  bottom: 12,
                ),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
  context,
  PageRouteBuilder(
    transitionDuration:
        const Duration(milliseconds: 700),
    reverseTransitionDuration:
        const Duration(milliseconds: 700),

    pageBuilder: (
      context,
      animation,
      secondaryAnimation,
    ) {
      return DetailPage(
        title: item.title,
        image: item.imageUrl,
        heroTag: "tour$index",
        relatedFilms:
            item.relatedFilms,
      );
    },

    transitionsBuilder: (
      context,
      animation,
      secondaryAnimation,
      child,
    ) {
      return FadeTransition(
        opacity: CurvedAnimation(
          parent: animation,
          curve: Curves.easeInOut,
        ),
        child: child,
      );
    },
  ),
);
                    },
                    child: const Text("View List"),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
          },
        ),
          ]
      ),
    ),
    );
  }
}