class UserEntity {
  final String id;
  final String name;
  final String number;

  const UserEntity({
    required this.id,
    required this.name,
    required this.number,
  });
}

class LedgerEntity {
  final UserEntity from;
  final UserEntity to;
  final double amount;

  const LedgerEntity({
    required this.from,
    required this.to,
    required this.amount,
  });
}

class UserShareEntity {
  final UserEntity user; // the user in this share
  double amount; // for unequal splits
  double? percentage; // for percentage splits

  UserShareEntity({required this.user, required this.amount, this.percentage});
}

class PaymentEntity {
  final UserEntity payer;
  final List<UserShareEntity> shares;
  final double amount;

  const PaymentEntity({
    required this.payer,
    required this.shares,
    required this.amount,
  });
}

class TripEntity {
  final List<UserEntity> users;
  final List<PaymentEntity> payments;
  final List<LedgerEntity> ledger;
  final Map<String, double> netBalance;

  TripEntity({
    required this.users,
    required this.payments,
    required this.ledger,
    required this.netBalance,
  });
}

final pushkar = UserEntity(id: "1", name: "Pushkar", number: "1");
final rishi = UserEntity(id: "2", name: "Rishi", number: "2");
final harsh = UserEntity(id: "3", name: "Harsh", number: "3");
final gg = UserEntity(id: "4", name: "GG", number: "4");
final yusuf = UserEntity(id: "5", name: "Yusuf", number: "5");

final payment1 = PaymentEntity(
  payer: yusuf,
  shares: [
    UserShareEntity(user: harsh, amount: 100),
    UserShareEntity(user: gg, amount: 100),
    UserShareEntity(user: pushkar, amount: 100),
    UserShareEntity(user: yusuf, amount: 100),
  ],
  amount: 400,
);
final payment2 = PaymentEntity(
  payer: gg,
  shares: [
    UserShareEntity(user: rishi, amount: 300),
    UserShareEntity(user: harsh, amount: 200),
  ],
  amount: 500,
);
final payment3 = PaymentEntity(
  payer: pushkar,
  shares: [
    UserShareEntity(user: harsh, amount: 150),
    UserShareEntity(user: gg, amount: 50),
  ],
  amount: 200,
);
final payment4 = PaymentEntity(
  payer: rishi,
  shares: [
    UserShareEntity(user: harsh, amount: 400),
    UserShareEntity(user: gg, amount: 300),
    UserShareEntity(user: pushkar, amount: 200),
    UserShareEntity(user: yusuf, amount: 400),
  ],
  amount: 1300,
);

TripEntity initializeTrip() {
  final users = [pushkar, rishi, harsh, gg, yusuf];
  final netBalance = {for (final u in users) u.id: 0.0};

  final goaTrip = TripEntity(
    users: users,
    payments: [],
    ledger: [],
    netBalance: netBalance,
  );
  return goaTrip;
}

void addPayment(TripEntity trip, PaymentEntity payment) {
  trip.payments.add(payment);

  trip.netBalance[payment.payer.id] =
      trip.netBalance[payment.payer.id]! + payment.amount;

  for (int i = 0; i < payment.shares.length; i++) {
    final payer = payment.shares[i].user;
    final amount = payment.shares[i].amount;

    trip.netBalance[payer.id] = trip.netBalance[payer.id]! - amount;
  }
}

void checkNetBalance(TripEntity trip) {
  final netBalance = trip.netBalance;
  final Map<String, double> parse = {};
  List<MapEntry<String, double>> entries = netBalance.entries.toList();
  for (int i = 0; i < entries.length; i++) {
    parse[trip.users.where((e) => e.id == entries[i].key).first.name] =
        entries[i].value;
  }
  print(parse);
}

void addLedgers(TripEntity trip) {
  const eps = 0.005; // avoid floating-point leftovers

  final usersMap = <String, UserEntity>{for (final u in trip.users) u.id: u};

  final sorted =
      trip.netBalance.entries.map((e) => (id: e.key, bal: e.value)).toList()
        ..sort((a, b) => a.bal.compareTo(b.bal));

  final ids = sorted.map((e) => e.id).toList();
  final bal = sorted.map((e) => e.bal).toList();

  int lo = 0, hi = bal.length - 1;
  while (lo < hi) {
    if (bal[lo].abs() < eps) {
      lo++;
      continue;
    }
    if (bal[hi].abs() < eps) {
      hi--;
      continue;
    }

    final amount = bal[hi] < -bal[lo]
        ? bal[hi]
        : -bal[lo]; // min(creditor, debt)

    trip.ledger.add(
      LedgerEntity(
        from: usersMap[ids[lo]]!,
        to: usersMap[ids[hi]]!,
        amount: amount,
      ),
    );
    bal[lo] += amount;
    bal[hi] -= amount;
  }
  printLedger(trip);
}

void printLedger(TripEntity trip) {
  for (int i = 0; i < trip.ledger.length; i++) {
    final ledger = trip.ledger[i];
    print("${ledger.from.name} to ${ledger.to.name} = ${ledger.amount}");
  }
}

void main() {
  final goaTrip = initializeTrip();

  checkNetBalance(goaTrip);
  addPayment(goaTrip, payment1);
  checkNetBalance(goaTrip);
  addPayment(goaTrip, payment2);
  checkNetBalance(goaTrip);
  addPayment(goaTrip, payment3);
  checkNetBalance(goaTrip);
  addPayment(goaTrip, payment4);
  checkNetBalance(goaTrip);
  addLedgers(goaTrip);
}
