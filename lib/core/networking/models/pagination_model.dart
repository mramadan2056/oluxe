import 'package:oluxe/core/networking/base/decodable.dart';

 
class PaginatedResponse<T> extends Decodable<PaginatedResponse<T>> {
  List<T>? data;
  PaginationLinks? links;
  PaginationMeta? meta;

  PaginatedResponse({
    this.data,
    this.links,
    this.meta,
  });

  PaginatedResponse.fromJson(dynamic json, T Function(dynamic) createItem) {
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data!.add(createItem(v));
      });
    }
    
    links = json['links'] != null ? PaginationLinks.fromJson(json['links']) : null;
    meta = json['meta'] != null ? PaginationMeta.fromJson(json['meta']) : null;
  }

  @override
  PaginatedResponse<T> decode(data) {
    throw UnimplementedError('Use fromJson with createItem function instead');
  }
}

class PaginationLinks {
  String? first;
  String? last;
  String? prev;
  String? next;

  PaginationLinks({
    this.first,
    this.last,
    this.prev,
    this.next,
  });

  PaginationLinks.fromJson(dynamic json) {
    first = json['first'];
    last = json['last'];
    prev = json['prev'];
    next = json['next'];
  }

  Map<String, dynamic> toJson() {
    return {
      'first': first,
      'last': last,
      'prev': prev,
      'next': next,
    };
  }
}

class PaginationMeta {
  int? currentPage;
  int? from;
  int? lastPage;
  List<PaginationLink>? links;
  String? path;
  int? perPage;
  int? to;
  int? total;

  PaginationMeta({
    this.currentPage,
    this.from,
    this.lastPage,
    this.links,
    this.path,
    this.perPage,
    this.to,
    this.total,
  });

  PaginationMeta.fromJson(dynamic json) {
    currentPage = json['current_page'];
    from = json['from'];
    lastPage = json['last_page'];
    path = json['path'];
    perPage = json['per_page'];
    to = json['to'];
    total = json['total'];
    
    if (json['links'] != null) {
      links = [];
      json['links'].forEach((v) {
        links!.add(PaginationLink.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'current_page': currentPage,
      'from': from,
      'last_page': lastPage,
      'links': links?.map((v) => v.toJson()).toList(),
      'path': path,
      'per_page': perPage,
      'to': to,
      'total': total,
    };
  }
}

class PaginationLink {
  String? url;
  String? label;
  bool? active;

  PaginationLink({
    this.url,
    this.label,
    this.active,
  });

  PaginationLink.fromJson(dynamic json) {
    url = json['url'];
    label = json['label'];
    active = json['active'];
  }

  Map<String, dynamic> toJson() {
    return {
      'url': url,
      'label': label,
      'active': active,
    };
  }
}
