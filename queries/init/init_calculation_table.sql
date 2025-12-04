insert into calculation_table(
    created_date,
    last_modified_date,
    created_by,
    last_modified_by,
    employee_id,
    amount,
    rate,
    date,
    organization_id,
    calculated_type
) values
    (
        now(),
        now(),
        null,
        null,
        1,
        5000000,
        1.0,
        '2025.07.01',
        1,
        'SALARY'

    )