-- 가온은행 샘플 데이터 (모두 지어낸 값, SQLite에서 실행 가능)

-- [계정계] 지금 이 순간의 거래와 장부
CREATE TABLE core_customer (customer_id TEXT PRIMARY KEY, name TEXT, customer_type TEXT, phone TEXT);
INSERT INTO core_customer VALUES ('C-00123','박가온','개인사업자','010-0000-0123');

CREATE TABLE core_account (account_no TEXT PRIMARY KEY, customer_id TEXT, product TEXT, balance INTEGER, status TEXT);
INSERT INTO core_account VALUES ('999-01-000123','C-00123','사업자통장',3250000,'정상');

CREATE TABLE core_transaction (tx_id TEXT PRIMARY KEY, account_no TEXT, tx_time TEXT, tx_type TEXT, amount INTEGER, balance_after INTEGER, memo TEXT);
INSERT INTO core_transaction VALUES
 ('T-9001','999-01-000123','2026-12-23 09:12:05','입금',850000,3650000,'카드매출'),
 ('T-9002','999-01-000123','2026-12-23 11:30:41','출금',400000,3250000,'원두대금');

CREATE TABLE core_loan (loan_no TEXT PRIMARY KEY, customer_id TEXT, principal INTEGER, remaining INTEGER, rate REAL, next_due TEXT, overdue_days INTEGER);
INSERT INTO core_loan VALUES ('L-2025-0077','C-00123',30000000,18000000,5.2,'2027-01-10',0);

-- [정보계] 분석하기 좋게 모으고 요약한 데이터
CREATE TABLE dw_monthly_summary (base_month TEXT, customer_id TEXT, deposit_sum INTEGER, withdraw_sum INTEGER, overdue_count INTEGER);
INSERT INTO dw_monthly_summary VALUES
 ('2026-09','C-00123',11800000,11200000,0),
 ('2026-10','C-00123',12100000,11500000,0),
 ('2026-11','C-00123',12400000,11900000,0);

CREATE TABLE dw_customer_mart (base_date TEXT, customer_id TEXT, industry TEXT, balance INTEGER, avg_deposit_3m INTEGER, total_loan INTEGER);
INSERT INTO dw_customer_mart VALUES ('2026-12-22','C-00123','카페',2800000,12100000,18000000);
