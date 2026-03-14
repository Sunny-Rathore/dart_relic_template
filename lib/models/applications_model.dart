class Applications {
  String? timestamp;
  String? fullName;
  String? phone;
  String? email;
  String? city;
  String? ageGroup;
  String? willAttend;

  Applications({
    this.timestamp,
    this.fullName,
    this.phone,
    this.email,
    this.city,
    this.ageGroup,
    this.willAttend,
  });

  factory Applications.fromJson(Map<String, dynamic> json) => Applications(
    timestamp: json["Timestamp"],
    fullName: json["Full Name"],
    phone: json["Phone"],
    email: json["Email"],
    city: json["City"],
    ageGroup: json["Age Group"],
    willAttend: json["Will attend?"],
  );

  Map<String, dynamic> toJson() => {
    "Timestamp": timestamp,
    "Full Name": fullName,
    "Phone": phone,
    "Email": email,
    "City": city,
    "Age Group": ageGroup,
    "Will attend?": willAttend,
  };
}
