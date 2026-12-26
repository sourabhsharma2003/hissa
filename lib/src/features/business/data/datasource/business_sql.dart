abstract class BusinessSql {
  static const business = ''' CREATE TABLE business(
  id TEXT NOT NULL PRIMARY KEY,
  currentUserId TEXT NOT NULL,
  businessName TEXT NOT NULL,
  partnersProfiles TEXT NOT NULL,
  createdAt TEXT NOT NULL,
  totalEarned TEXT NOT NULL,
  totalInvested TEXT NOT NULL) ''';

  static const earnings = '''CREATE TABLE earnings(
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  partnerName TEXT NOT NULL,
  partnerProfile TEXT NOT NULL,
  businessId TEXT NOT NULL,
  earningEntry TEXT NOT NULL,
  FOREIGN KEY (businessId) REFERENCES business(id) ON DELETE CASCADE
  ) ''';
  static const investments = ''' CREATE TABLE investment(
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  partnerName TEXT NOT NULL,
  businessId TEXT NOT NULL,
  partnerProfile TEXT NOT NULL,
  partnerInvestment TEXT NOT NULL,
  FOREIGN KEY (businessId) REFERENCES business(id) ON DELETE CASCADE
  )''';
}
