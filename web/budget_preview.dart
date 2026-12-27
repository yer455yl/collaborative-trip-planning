import 'dart:html';

import '../src/planning_core/budget.dart';

final start = DateTime.utc(2026, 11, 1);
final trip = TripBudget(
  start: start,
  end: DateTime.utc(2026, 11, 2),
  travelers: 2,
  limitMinor: parseKzt('20000'),
  requiredCategories: {'accommodation', 'activities'},
);
final saved = <BudgetLine>[
  BudgetLine(
    id: 'lodging-night-1',
    chargeKey: 'lodging-night-1',
    category: 'accommodation',
    day: start,
    priceMinor: parseKzt('10000'),
    unit: CostUnit.perGroup,
    source: 'Synthetic fixture',
    checkedAt: start,
  ),
  BudgetLine(
    id: 'activity-1',
    chargeKey: 'activity-1',
    category: 'activities',
    day: start,
    priceMinor: parseKzt('2500'),
    unit: CostUnit.perPerson,
    source: 'Synthetic fixture',
    checkedAt: start,
  ),
];
late BudgetDraft draft;
int currentVersion = 4;

String formatMoney(int? minor) => minor == null
    ? 'Incomplete'
    : '${(minor ~/ 100)}.${(minor % 100).toString().padLeft(2, '0')} KZT';

void main() {
  draft = BudgetDraft(trip: trip, expectedVersion: 4, saved: saved);
  _button('apply').onClick.listen((_) => _applyEdit());
  _button('save').onClick.listen((_) => _prepareSave());
  _button('stale').onClick.listen((_) {
    currentVersion = 5;
    _render('Current trip version changed to 5. Saving this version 4 draft should be rejected.');
  });
  _button('cancel').onClick.listen((_) {
    draft.cancel();
    _render('Draft cancelled. Saved sample remains unchanged.');
  });
  _button('reset').onClick.listen((_) {
    currentVersion = 4;
    draft = BudgetDraft(trip: trip, expectedVersion: 4, saved: saved);
    _input('activity-price').value = '2500.00';
    _render('Sample reset at version 4.');
  });
  _render('Ready. Initial total is 15,000.00 KZT.');
}

void _applyEdit() {
  try {
    final price = parseKzt(_input('activity-price').value ?? '');
    draft.edit(
      removeIds: {'activity-1'},
      additions: [
        BudgetLine(
          id: 'activity-1',
          chargeKey: 'activity-1',
          category: 'activities',
          day: start,
          priceMinor: price,
          unit: CostUnit.perPerson,
          source: 'Synthetic fixture',
          checkedAt: start,
        ),
      ],
    );
    _render('Preview recalculated from the edited per-person price.');
  } catch (error) {
    _status.text = 'Edit rejected: $error';
  }
}

void _prepareSave() {
  try {
    final payload = draft.prepareSave(currentVersion: currentVersion);
    _render('Save payload prepared with expected version ${payload.expectedVersion}. No data has been persisted.');
  } catch (error) {
    _status.text = 'Save blocked: $error';
  }
}

void _render(String message) {
  final result = draft.preview;
  _text('total', formatMoney(result.totalMinor));
  _text('remaining', formatMoney(result.remainingMinor));
  _text('lodging', formatMoney(result.knownByCategory['accommodation']));
  _text('day', formatMoney(result.knownByDay['2026-11-01']));
  _status.text = message;
}

ButtonElement _button(String id) => querySelector('#$id') as ButtonElement;
InputElement _input(String id) => querySelector('#$id') as InputElement;
void _text(String id, String value) => querySelector('#$id')!.text = value;
Element get _status => querySelector('#status')!;
