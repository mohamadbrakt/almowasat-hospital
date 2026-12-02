import 'dart:io';
import 'package:almowasat_hospital/hospital.dart';

String ask(String q) {
  stdout.write('$q: ');
  return (stdin.readLineSync() ?? '').trim();
}

void main() {
  final h = sampleHospital();
  while (true) {
    print('\n1) إضافة تخصص   2) إضافة دكتور   3) إضافة مريض   4) عرض الكل   0) خروج');
    switch (ask('اختيارك')) {
      case '1':
        h.add(Specialty(ask('اسم التخصص')));
      case '2':
        final s = h.find(ask('اسم التخصص'));
        s == null ? print('التخصص غير موجود') : s.add(Doctor(ask('اسم الدكتور')));
      case '3':
        final s = h.find(ask('اسم التخصص'));
        final d = s?.find(ask('اسم الدكتور'));
        d == null ? print('الدكتور غير موجود') : d.add(Patient(ask('اسم المريض')));
      case '4':
        h.show();
      case '0':
        return;
      default:
        print('خيار غير صحيح');
    }
  }
}
