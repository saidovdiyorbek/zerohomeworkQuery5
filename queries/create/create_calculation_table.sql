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
      calculated_type varchar(50),

      constraint fk_calculation_table_employee
            foreign key (employee_id)
            references employee (id),

      constraint fk_calculation_table_organization
            foreign key (organization_id)
            references organization (id)
)