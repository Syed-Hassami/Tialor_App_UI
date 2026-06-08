class ItemsModel {
  final String id;
  final String image;
  final String title;
  final double rating;
  final String subtitle;

  ItemsModel({
    required this.id,
    required this.image,
    required this.title,
    required this.rating,
    required this.subtitle,
  });
  factory ItemsModel.fromJson(Map<dynamic, dynamic> json) {
    return ItemsModel(
      id: json['id'] as String,
      image: json['image'] as String,
      title: json['title'] as String,
      rating: (json['rating'] as num).toDouble(),
      subtitle: json['text02'] as String,
    );
  }
  Map<dynamic, dynamic> toJson() {
    return {
      'id': id,
      'image': image,
      'title': title,
      'rating': rating,
      'text02': subtitle,
    };
  }

  ItemsModel copyWith({
    String? id,
    String? image,
    String? title,
    double? rating,
    String? text02,
  }) {
    ///we can change only one thing in between all this what we need and also we can change all
    return ItemsModel(
      ///double question mark means not necessary to must change
      id: id ?? this.id,
      image: image ?? this.image,
      title: title ?? this.title,
      rating: rating ?? this.rating,
      subtitle: text02 ?? subtitle,
    );
  }

  ///this the list which i used in my app one is profile list and other one is product list
  static List<ItemsModel> items = [
    ItemsModel(
      image: 'assets/profilelistImage01.png',
      title: 'Rumah Mode Edelweis',
      rating: 5.0,
      subtitle: '',
      id: '1',
    ),
    ItemsModel(
      image: 'assets/profilelistImage02.png',
      title: 'El Modiste',
      rating: 5.0,
      subtitle: '',
      id: '2',
    ),
    ItemsModel(
      image: 'assets/profilelistImage03.png',
      title: 'Rumah Mode Edelweis',
      rating: 5.0,
      subtitle: '',
      id: '3',
    ),
    ItemsModel(
      image: 'assets/profilelistImage02.png',
      title: 'El Modiste',
      rating: 5.0,
      subtitle: '',
      id: '4',
    ),
  ];

  static List<ItemsModel> item01 = [
    ItemsModel(
      image: 'assets/design01.png',
      title: 'Tren Baju Batik Wanita\nUntuk Setelan Kantor',
      rating: 5.0,
      subtitle: '2 bulan yang lalu',
      id: '1',
    ),
    ItemsModel(
      image: 'assets/design02.png',
      title: 'Ide Outfit Untuk Kencan \nSama Doi',
      rating: 5.0,
      subtitle: '5 bulan yang lalu',
      id: '2',
    ),
    ItemsModel(
      image: 'assets/design03.png',
      title: 'Dari Simple Sampai\nNyentrik, Ini 2022 Tren',
      rating: 5.0,
      subtitle: '7 bulan yang lalu',
      id: '3',
    ),
    ItemsModel(
      image: 'assets/design02.png',
      title: 'Ide Outfit Untuk Kencan \nSama Doi',
      rating: 5.0,
      subtitle: '5 bulan yang lalu',
      id: '4',
    ),
  ];

  ///without this we can not print any this related to this model
  // @override
  // String toString() {
  //   return 'ItemsModel(id: $id, image: $image, title: $title, rating: $rating, text02: $text02)';
  // }
}
