create table region(
    id bigserial primary key,
    created_date timestamp,
    last_modified_date timestamp,
    created_by varchar(255),
    last_modified_by varchar(255),
    deleted BOOLEAN not null default false,

    name varchar(100) not null unique

)