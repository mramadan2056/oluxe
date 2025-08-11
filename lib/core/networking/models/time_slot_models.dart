import '../base/decodable.dart';

 
class DateSlot extends Decodable<DateSlot> {
  String? date;
  String? dateCode;
  String? dateTitle;
  List<TimeSlot>? times;

  DateSlot({this.date, this.dateCode, this.dateTitle, this.times});

  DateSlot.fromJson(dynamic json) {
    date = json['date'];
    dateCode = json['date_code'];
    dateTitle = json['date_title'];
    if (json['times'] != null) {
      times = [];
      json['times'].forEach((v) {
        times!.add(TimeSlot.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'date': date,
      'date_code': dateCode,
      'date_title': dateTitle,
      'times': times?.map((v) => v.toJson()).toList(),
    };
  }

  @override
  DateSlot decode(data) {
    return DateSlot.fromJson(data);
  }
}

class TimeSlot extends Decodable<TimeSlot> {
  String? timeFrom;
  String? timeTo;
  String? key;
  bool isSelected;

  TimeSlot({
    this.timeFrom,
    this.timeTo,
    this.key,
    this.isSelected = false,
  });

  TimeSlot.fromJson(dynamic json) : isSelected = false {
    timeFrom = json['time_from'];
    timeTo = json['time_to'];
    key = json['key'];
  }

  Map<String, dynamic> toJson() {
    return {
      'time_from': timeFrom,
      'time_to': timeTo,
      'key': key,
    };
  }

  @override
  TimeSlot decode(data) {
    return TimeSlot.fromJson(data);
  }
}
