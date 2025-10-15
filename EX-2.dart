class BankAccount {
    // TODO
    final int _accountId;
    final String _accountOwner;
    double _balance;

    BankAccount({required int accountId, required String accountOwner})
        : _accountId = accountId,
          _accountOwner = accountOwner,
          _balance = 0.0;

    int get accountId => _accountId;
    String get accountOwner => _accountOwner;
    double get balance => _balance;   

    void withdraw(double amount) {
      if (amount > _balance){
        throw Exception('Insufficient balance for withdrawal!');
      } else if (amount <= 0) {
        throw Exception('Withdrawal amount must be positive!');
        } else {
        _balance -= amount;
        }
    }

    void credit(double amount) {
      if (amount <= 0) {
        throw Exception('Credit amount must be positive!');
      } else {
        _balance += amount;
      }
    }

    double getBalance() => _balance;

}


class Bank {
    // TODO
  final String _name;
  List<BankAccount> _accounts = [];
  Bank({required String name}) : _name = name;

  get name => _name;

  BankAccount createAccount(int accountId, String accountOwner) {
    for (var account in _accounts) {
      if (account.accountId == accountId) {  
        throw Exception('Account with ID $accountId already exists!');
      }
    }
    var newAccount = BankAccount(accountId: accountId, accountOwner: accountOwner);
    _accounts.add(newAccount);
    return newAccount;
  }

}

void main() {

  Bank myBank = Bank(name: "CADT Bank");
  BankAccount ronanAccount = myBank.createAccount(100, 'Ronan');

  print(ronanAccount.getBalance()); // Balance: $0
  ronanAccount.credit(100);
  print(ronanAccount.getBalance()); // Balance: $100
  ronanAccount.withdraw(50);
  print(ronanAccount.getBalance()); // Balance: $50

  try {
    ronanAccount.withdraw(75); // This will throw an exception
  } catch (e) {
    print(e); // Output: Insufficient balance for withdrawal!
  }

  try {
    myBank.createAccount(100, 'Honlgy'); // This will throw an exception
  } catch (e) {
    print(e); // Output: Account with ID 100 already exists!
  }
}
