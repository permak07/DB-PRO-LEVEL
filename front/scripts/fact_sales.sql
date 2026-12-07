do $$
begin

	-- Удаление старых объектов
	begin
		drop table if exists fact_sales cascade;
		drop sequence if exists seq_fact_sales cascade;
	end;

	-- Создание таблицы и счётчика
	begin
		create sequence seq_fact_sales;

		create table fact_sales(
			id bigint not null,
			time_id bigint not null,
			company_id bigint not null,
			storage_id bigint not null,
			product_id bigint not null,
			category_id bigint not null,
			range_id bigint not null,
			personnel_id bigint,
			quantity numeric(18,4) not null default 0,
			amount numeric(18,2) not null default 0,
			date_add timestamp not null default current_timestamp
		);

		alter table fact_sales alter column id set default nextval('seq_fact_sales');
		alter table fact_sales add primary key (id);

		comment on table fact_sales is 'Таблица фактов: продажи';
		comment on column fact_sales.id is 'Код записи';
		comment on column fact_sales.time_id is 'Код временного отрезка';
		comment on column fact_sales.company_id is 'Код организации';
		comment on column fact_sales.storage_id is 'Код склада';
		comment on column fact_sales.product_id is 'Код номенклатуры';
		comment on column fact_sales.category_id is 'Код группы номенклатуры';
		comment on column fact_sales.range_id is 'Код единицы измерения';
		comment on column fact_sales.personnel_id is 'Код сотрудника';
		comment on column fact_sales.quantity is 'Количество';
		comment on column fact_sales.amount is 'Сумма';
		comment on column fact_sales.date_add is 'Дата вставки';
	end;

	-- Связи с таблицами ресурсов
	begin
		alter table fact_sales add constraint fact_sales_company foreign key (company_id) references dim_companies(id);
		alter table fact_sales add constraint fact_sales_time foreign key (time_id) references dim_time(id);
		alter table fact_sales add constraint fact_sales_storage foreign key (storage_id) references dim_storages(id);
		alter table fact_sales add constraint fact_sales_product foreign key (product_id) references dim_products(id);
		alter table fact_sales add constraint fact_sales_category foreign key (category_id) references dim_categories(id);
		alter table fact_sales add constraint fact_sales_range foreign key (range_id) references dim_ranges(id);
		alter table fact_sales add constraint fact_sales_personnel foreign key (personnel_id) references dim_personnel(id);
	end;

end $$;
