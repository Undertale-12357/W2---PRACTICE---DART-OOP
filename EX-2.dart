class BankAccount {
    // TODO
    int? account_id;
    double balance = 0;
    String? name;

    BankAccount(this.account_id, this.name);

    // double balance()
    // {
    //   return current_balance;
    // }

    void withdraw(double amount)
    {
      balance <= amount? print("Your balance is insufficient.") : balance -= amount;
    }

    void credit(double amount)
    {
      balance += amount;
    }
}

class Bank {
    // TODO
    String? name;
    BankAccount? account;
    Map<int, String> accounts_list = {};

    Bank({required this.name});

    BankAccount createAccount(int accountId, String accountOwner){
      this.account = BankAccount(accountId, accountOwner);
      bool flag = false;
      if(accounts_list.isEmpty){
        flag = false;
      }else{
        for (var c in accounts_list.keys) {
        if (c == this.account!.account_id!) {
          flag = true;
        }
      }
      }
      if(flag){
        throw new Exception("Account with ID ${accountId} already exists!");
      }else{
        accounts_list[accountId] = accountOwner;
      }
      return this.account!;
    }
}
 
void main() {

  Bank myBank = Bank(name: "CADT Bank");
  BankAccount ronanAccount = myBank.createAccount(100, 'Ronan');

  print(ronanAccount.balance); // Balance: $0
  ronanAccount.credit(100);
  print(ronanAccount.balance); // Balance: $100
  ronanAccount.withdraw(50);
  print(ronanAccount.balance); // Balance: $50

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
