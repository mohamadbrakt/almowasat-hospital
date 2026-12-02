import 'dart:html';
import 'package:almowasat_hospital/hospital.dart';

final hospital = sampleHospital();
int sel = 0;

Element el(String tag, {String? text, String? cls, List<Node> kids = const []}) {
  final e = Element.tag(tag);
  if (text != null) e.text = text;
  if (cls != null) e.className = cls;
  for (final k in kids) {
    e.append(k);
  }
  return e;
}

FormElement addForm(String hint, String btn, void Function(String) onAdd) {
  final input = InputElement()
    ..placeholder = hint
    ..required = true;
  return FormElement()
    ..className = 'row'
    ..append(input)
    ..append(ButtonElement()
      ..className = 'btn'
      ..text = btn)
    ..onSubmit.listen((e) {
      e.preventDefault();
      final v = input.value?.trim() ?? '';
      if (v.isNotEmpty) {
        onAdd(v);
        render();
      }
    });
}

void render() {
  querySelector('#hname')!.text = hospital.title;

  final nav = querySelector('#nav')!..children.clear();
  for (var i = 0; i < hospital.items.length; i++) {
    nav.append(el('button', text: hospital.items[i].name, kids: [
      el('span', text: '${hospital.items[i].items.length}'),
    ])
      ..setAttribute('aria-current', '${i == sel}')
      ..onClick.listen((_) {
        sel = i;
        render();
      }));
  }

  final main = querySelector('#main')!..children.clear();
  if (hospital.items.isEmpty) {
    main.append(el('p', cls: 'empty', text: 'أضف أول تخصص من القائمة الجانبية.'));
    return;
  }
  if (sel >= hospital.items.length) sel = 0;
  final s = hospital.items[sel];

  main.append(el('div', cls: 'head', kids: [
    el('div', kids: [
      el('h2', text: s.title),
      el('p', text: '${s.items.length} أطباء، ${s.grandChildren} مرضى'),
    ]),
  ]));
  main.append(el('div', cls: 'addbar', kids: [
    addForm('اسم دكتور جديد', 'إضافة دكتور', (v) => s.add(Doctor(v))),
  ]));

  final grid = el('div', cls: 'grid');
  for (final d in s.items) {
    final ul = el('ul');
    if (d.items.isEmpty) ul.append(el('li', cls: 'empty', text: 'ما في مرضى بعد'));
    for (final p in d.items) {
      ul.append(el('li', text: p.title));
    }
    grid.append(el('div', cls: 'card', kids: [
      el('div', cls: 'who', kids: [
        el('div', cls: 'av', text: d.name[0]),
        el('div', kids: [
          el('h3', text: d.title),
          el('small', text: '${d.items.length} مرضى'),
        ]),
      ]),
      ul,
      addForm('اسم مريض جديد', 'إضافة', (v) => d.add(Patient(v))),
    ]));
  }
  if (s.items.isEmpty) {
    grid.append(el('p', cls: 'empty', text: 'القسم فاضي، أضف أول دكتور.'));
  }
  main.append(grid);
}

void main() {
  (querySelector('#fSpec') as FormElement).onSubmit.listen((e) {
    e.preventDefault();
    final input = querySelector('#fSpec input') as InputElement;
    final v = input.value?.trim() ?? '';
    if (v.isEmpty) return;
    hospital.add(Specialty(v));
    sel = hospital.items.length - 1;
    input.value = '';
    render();
  });
  render();
}
