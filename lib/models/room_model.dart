import 'package:dart_server/schema/room_schema.dart';

class Room {
  String? id;
  String ownerId;
  String title;
  String description;
  int price;
  int deposit;
  String roomType;
  bool furnished;
  List<String>? amenities;
  List<String>? images;
  Address address;
  Location location;
  bool available;
  int? views;
  String? createdAt;
  String? updatedAt;

  Room({
    this.id,
    required this.ownerId,
    required this.title,
    required this.description,
    required this.price,
    required this.deposit,
    required this.roomType,
    required this.furnished,
    this.amenities,
    this.images,
    required this.address,
    required this.location,
    required this.available,
    this.views,
    this.createdAt,
    this.updatedAt,
  });

  Room copyWith({
    String? id,
    String? ownerId,
    String? title,
    String? description,
    int? price,
    int? deposit,
    String? roomType,
    bool? furnished,
    List<String>? amenities,
    List<String>? images,
    Address? address,
    Location? location,
    bool? available,
    int? views,
    String? createdAt,
    String? updatedAt,
  }) => Room(
    id: id ?? this.id,
    ownerId: ownerId ?? this.ownerId,
    title: title ?? this.title,
    description: description ?? this.description,
    price: price ?? this.price,
    deposit: deposit ?? this.deposit,
    roomType: roomType ?? this.roomType,
    furnished: furnished ?? this.furnished,
    amenities: amenities ?? this.amenities,
    images: images ?? this.images,
    address: address ?? this.address,
    location: location ?? this.location,
    available: available ?? this.available,
    views: views ?? this.views,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );

  factory Room.fromJson(Map<String, dynamic> json) {
    final data = createRoomSchema.parse(json);
    return Room(
      ownerId: data["ownerId"],
      title: data["title"],
      description: data["description"],
      price: data["price"],
      deposit: data["deposit"],
      roomType: data["roomType"],
      furnished: data["furnished"],
      amenities: List<String>.from(data["amenities"].map((x) => x)),
      images: List<String>.from(data["images"].map((x) => x)),
      address: Address.fromJson(data["address"]),
      location: Location.fromJson(data["location"]),
      available: data["available"],
      views: data["views"],
      createdAt: DateTime.now().toUtc().toIso8601String(),
      updatedAt: DateTime.now().toUtc().toIso8601String(),
    );
  }

  factory Room.fromMongo(Map<String, dynamic> map) {
    return Room(
      ownerId: map["ownerId"],
      title: map["title"],
      description: map["description"],
      price: map["price"],
      deposit: map["deposit"],
      roomType: map["roomType"],
      furnished: map["furnished"],
      amenities: List<String>.from(map["amenities"].map((x) => x)),
      images: List<String>.from(map["images"].map((x) => x)),
      address: Address.fromJson(map["address"]),
      location: Location.fromJson(map["location"]),
      available: map["available"],
      views: map["views"],
      createdAt: map['createdAt'],
      updatedAt: map['updatedAt'],
    );
  }

  Map<String, dynamic> toJson() => {
    "_id": id,
    "ownerId": ownerId,
    "title": title,
    "description": description,
    "price": price,
    "deposit": deposit,
    "roomType": roomType,
    "furnished": furnished,
    "amenities": amenities != null
        ? List<dynamic>.from(amenities!.map((x) => x))
        : [],
    "images": images != null ? List<dynamic>.from(images!.map((x) => x)) : [],
    "address": address.toJson(),
    "location": location.toJson(),
    "available": available,
    "views": views,
    "createdAt": createdAt,
    "updatedAt": updatedAt,
  };

  Map<String, dynamic> toMongo() => {
    "ownerId": ownerId,
    "title": title,
    "description": description,
    "price": price,
    "deposit": deposit,
    "roomType": roomType,
    "furnished": furnished,
    "amenities": amenities != null
        ? List<dynamic>.from(amenities!.map((x) => x))
        : [],
    "images": images != null ? List<dynamic>.from(images!.map((x) => x)) : [],
    "address": address.toJson(),
    "location": location.toJson(),
    "available": available,
    "views": views,
    "createdAt": createdAt,
    "updatedAt": updatedAt,
  };
}

class Address {
  String city;
  String area;
  String fullAddress;

  Address({required this.city, required this.area, required this.fullAddress});

  Address copyWith({String? city, String? area, String? fullAddress}) =>
      Address(
        city: city ?? this.city,
        area: area ?? this.area,
        fullAddress: fullAddress ?? this.fullAddress,
      );

  factory Address.fromJson(Map<String, dynamic> json) => Address(
    city: json["city"],
    area: json["area"],
    fullAddress: json["fullAddress"],
  );

  Map<String, dynamic> toJson() => {
    "city": city,
    "area": area,
    "fullAddress": fullAddress,
  };
}

class Location {
  String type;
  List<double> coordinates;

  Location({required this.type, required this.coordinates});

  Location copyWith({String? type, List<double>? coordinates}) => Location(
    type: type ?? this.type,
    coordinates: coordinates ?? this.coordinates,
  );

  factory Location.fromJson(Map<String, dynamic> json) => Location(
    type: json["type"],
    coordinates: List<double>.from(
      json["coordinates"].map((x) => x?.toDouble()),
    ),
  );

  Map<String, dynamic> toJson() => {
    "type": type,
    "coordinates": List<dynamic>.from(coordinates.map((x) => x)),
  };
}
