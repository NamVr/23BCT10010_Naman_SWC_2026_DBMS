SELECT COUNT(*) AS payment_count
FROM transactions A
WHERE EXISTS (
    SELECT 1
    FROM transactions B
    WHERE B.merchant_id = A.merchant_id
      and B.credit_card_id = A.credit_card_id
      and B.amount = A.amount
      and B.transaction_timestamp < A.transaction_timestamp
      and A.transaction_timestamp - B.transaction_timestamp <= INTERVAL '10 minutes'
)