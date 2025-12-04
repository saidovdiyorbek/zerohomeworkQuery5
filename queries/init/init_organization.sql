insert into organization(
    created_date,
    last_modified_date,
    created_by,
    last_modified_by,
    name,
    region_id,
    parent_id
) values (
             now(),
             now(),
             null,
             null,
             'Evos',
             1,
             null
         ),
         (
             now(),
             now(),
             null,
             null,
             'Evos yunusobod',
             1,
             1
         )