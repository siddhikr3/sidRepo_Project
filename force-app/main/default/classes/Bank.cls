public class Bank {
    // Properties of the Bank class
    public String bankName;
    public String branchCode;

    // Constructor to initialize Bank properties
    public Bank(String bankName, String branchCode) {
        this.bankName = bankName;
        this.branchCode = branchCode;
    }

    // Method to display bank details
    public void displayBankInfo() {
        System.debug('Bank Name: ' + bankName);
        System.debug('Branch Code: ' + branchCode);
    }
}