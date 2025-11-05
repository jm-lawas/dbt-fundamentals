models:
  - name: int_marketing__customer_order_stats
    description: |
      Ephemeral Model showing cust order status details
    columns:
      - name: customer_id
        description: A unique identifier for each customer.
        data_tests:
          - unique
          - not_null
      - name: orders_ordered
        data_tests:
          - not_null
      - name: orders_pending
        data_tests:
        - not_null
      - name: orders_delivered
        data_tests:
        - not_null
      - name: orders_cancelled
        data_tests:
        - not_null
      - name: orders_total
        data_tests:
          - not_null
      - name: avg_order_amount
        data_tests:
        - not_null