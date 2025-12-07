// =============================
// BAI 1: Format tên
// =============================
String formatName(String input) {
  if (input.trim().isEmpty) return "";
  final parts = input.trim().split(RegExp(r"\s+"));
  return parts
      .map((w) => w[0].toUpperCase() + w.substring(1).toLowerCase())
      .join(" ");
}

// =============================
// BAI 2: Password mạnh
// =============================
bool validatePassword(String pass) {
  if (pass.length < 8) return false;
  if (!RegExp(r"[A-Z]").hasMatch(pass)) return false;
  if (!RegExp(r"[a-z]").hasMatch(pass)) return false;
  if (!RegExp(r"\d]").hasMatch(pass)) return false;

  // FIXED HERE:
  if (!RegExp(r'''[!@#$%^&*(),.?":{}|<>]''').hasMatch(pass)) return false;

  return true;
}

// =============================
// BAI 3: Anagram
// =============================
bool isAnagram(String s1, String s2) {
  var a = s1.split("")..sort();
  var b = s2.split("")..sort();
  return a.join() == b.join();
}

// =============================
// BAI 4: Số lớn thứ hai
// =============================
int? secondLargest(List<int> arr) {
  int? max1, max2;
  for (var n in arr) {
    if (max1 == null || n > max1!) {
      max2 = max1;
      max1 = n;
    } else if (n != max1 && (max2 == null || n > max2!)) {
      max2 = n;
    }
  }
  return max2;
}

// =============================
// BAI 5: Move zeros
// =============================
List<int> moveZeros(List<int> arr) {
  List<int> list = [];
  int zeros = 0;
  for (var n in arr) {
    if (n == 0) {
      zeros++;
    } else {
      list.add(n);
    }
  }
  return [...list, ...List.filled(zeros, 0)];
}

// =============================
// BAI 6: Tìm số thiếu
// =============================
int missing(List<int> arr) {
  int n = arr.length + 1;
  int total = n * (n + 1) ~/ 2;
  int sum = arr.reduce((a, b) => a + b);
  return total - sum;
}

// =============================
// BAI 7: Group sản phẩm
// =============================
class Product {
  String name;
  String category;
  Product(this.name, this.category);
}

Map<String, List<Product>> groupProducts(List<Product> products) {
  final map = <String, List<Product>>{};
  for (var p in products) {
    map.putIfAbsent(p.category, () => []);
    map[p.category]!.add(p);
  }
  return map;
}

// =============================
// BAI 8: Intersection
// =============================
List<int> intersection(List<int> a, List<int> b) {
  return Set<int>.from(a).intersection(Set<int>.from(b)).toList();
}

// =============================
// BAI 9: Working days
// =============================
int workingDays(DateTime start, DateTime end) {
  int count = 0;
  var current = start;
  while (!current.isAfter(end)) {
    if (current.weekday != DateTime.saturday &&
        current.weekday != DateTime.sunday) {
      count++;
    }
    current = current.add(Duration(days: 1));
  }
  return count;
}

// =============================
// BAI 10: Number to Vietnamese words
// =============================
List<String> units = [
  "",
  "một",
  "hai",
  "ba",
  "bốn",
  "năm",
  "sáu",
  "bảy",
  "tám",
  "chín"
];

String read3(int n) {
  int h = n ~/ 100;
  int t = (n % 100) ~/ 10;
  int u = n % 10;
  String s = "";

  if (h > 0) s += "${units[h]} trăm ";

  if (t > 1) {
    s += "${units[t]} mươi ";
    if (u == 1) s += "mốt";
    else if (u == 5) s += "lăm";
    else if (u > 0) s += units[u];
  } else if (t == 1) {
    s += "mười ";
    if (u == 5) s += "lăm";
    else if (u > 0) s += units[u];
  } else if (u > 0) {
    if (h > 0) s += "lẻ ";
    s += units[u];
  }

  return s.trim();
}

String toVietnamese(int n) {
  if (n == 0) return "không";
  List<String> names = ["", "nghìn", "triệu"];
  List<String> res = [];

  int i = 0;
  while (n > 0) {
    int block = n % 1000;
    if (block > 0) {
      res.add("${read3(block)} ${names[i]}");
    }
    n ~/= 1000;
    i++;
  }

  return res.reversed.join(" ").trim();
}


// MAIN TEST
void main() {
  print(formatName("  nguYễn   vĂn   A  "));
  print(validatePassword("Aa12345@"));
  print(isAnagram("listen", "silent"));
  print(secondLargest([10, 5, 20, 20, 4, 8]));
  print(moveZeros([0, 1, 0, 3, 12]));
  print(missing([1, 2, 4, 6, 3, 7, 8]));

  final products = [
    Product("Laptop", "Electronic"),
    Product("Ao thun", "Fashion"),
    Product("Dien thoai", "Electronic"),
    Product("Giay", "Fashion")
  ];
  print(groupProducts(products));

  print(intersection([1, 2, 2, 1], [2, 2]));

  print(workingDays(DateTime(2024, 1, 5), DateTime(2024, 1, 8)));

  print(toVietnamese(1250000));
}
