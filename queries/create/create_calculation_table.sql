create table calculation_table(
      id bigserial primary key,
      created_date timestamp,
      last_modified_date timestamp,
      created_by varchar(255),
      last_modified_by varchar(255),
      deleted BOOLEAN not null default false,

      employee_id bigint not null ,
      amount decimal,
      rate decimal,
      date date,
      organization_id bigint,
      calculated_type varchar(50)
)