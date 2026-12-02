// الأساس: أي شخص عنده اسم
class Person {
  final String name;
  Person(this.name);
  String get title => name;
}

// صنف عام: أي شي بيحتوي قائمة من Person (مشفى، تخصص، دكتور)
abstract class Group<T extends Person> extends Person {
  final List<T> items = [];
  Group(super.name);

  void add(T x) => items.add(x);

  T? find(String n) {
    for (final x in items) {
      if (x.name == n) return x;
    }
    return null;
  }

  // عدد العناصر بالمستوى الأعمق (مثلاً: عدد مرضى التخصص)
  int get grandChildren =>
      items.whereType<Group>().fold(0, (a, g) => a + g.items.length);

  void show([String ind = '']) {
    print('$ind$title');
    for (final x in items) {
      x is Group ? x.show('$ind    ') : print('$ind    - ${x.title}');
    }
  }
}

class Patient extends Person {
  Patient(super.name);
}

class Doctor extends Group<Patient> {
  Doctor(super.name);
  @override
  String get title => 'د. $name';
}

class Specialty extends Group<Doctor> {
  Specialty(super.name);
  @override
  String get title => 'قسم $name';
}

class Hospital extends Group<Specialty> {
  Hospital(super.name);
  @override
  String get title => 'مشفى $name';
}

// بيانات تجريبية
Hospital sampleHospital() => Hospital('المواساة')
  ..add(Specialty('القلبية')
    ..add(Doctor('سامر خطيب')..add(Patient('ليلى حداد'))..add(Patient('كريم عيسى')))
    ..add(Doctor('هالة منصور')..add(Patient('نور الدين'))))
  ..add(Specialty('الأطفال')
    ..add(Doctor('رامي سليمان')..add(Patient('جود'))..add(Patient('ميرا'))))
  ..add(Specialty('العظمية'));
