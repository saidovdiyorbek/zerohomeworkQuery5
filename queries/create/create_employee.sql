create table employee(
     id bigserial primary key,
     created_date timestamp,
     last_modified_date timestamp,
     created_by varchar(255),
     last_modified_by varchar(255),
     deleted BOOLEAN not null default false,

     first_name varchar(100) not null,
     last_name varchar(100) not null,
     pinfl varchar(14) not null,
     hire_date timestamp,
     organization_id bigint not null,

     constraint fk_employee_organization
            foreign key(organization_id)
            references organization (id)
)