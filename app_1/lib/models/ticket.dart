class Ticket {
  final String id;
  final String placeName;
  final String date;
  final String userId;
  final String ticketType;

  Ticket({
    required this.id,
    required this.placeName,
    required this.date,
    required this.userId,
    required this.ticketType,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'placeName': placeName,
      'date': date,
      'userId': userId,
      'ticketType': ticketType,
    };
  }

  factory Ticket.fromMap(Map<String, dynamic> map) {
    return Ticket(
      id: map['id'] as String,
      placeName: map['placeName'] as String,
      date: map['date'] as String,
      userId: map['userId'] as String,
      ticketType: map['ticketType'] as String,
    );
  }
}