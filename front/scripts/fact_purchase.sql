do $$
begin

	-- Удаление старых объектов
	begin
		drop table if exists fact_purchase cascade;
		drop sequence if exists seq_fact_purchase cascade;
	end;

	-- Создание таблицы и счётчика
	begin
		create sequence seq_fact_purchase;

		create table fact_purchase(
			id bigint not null,
			product_id bigint not null,
			range_id bigint not null,
			category_id bigint not null,
			vendor_id bigint not null,
			quantity numeric(18,4) not null,
			amount numeric(18,2) not null,
			date_add timestamp not null default current_timestamp,
			time_id bigint not null
		);

		alter table fact_purchase alter column id set default nextval('seq_fact_purchase');
		alter table fact_purchase add primary key (id);

		comment on table fact_purchase is 'Таблица фактов: закупки продукции';
		comment on column fact_purchase.id is 'Код записи';
		comment on column fact_purchase.product_id is 'Код номенклатуры';
		comment on column fact_purchase.range_id is 'Код единицы измерения';
		comment on column fact_purchase.category_id is 'Код группы номенклатуры';
		comment on column fact_purchase.vendor_id is 'Код поставщика';
		comment on column fact_purchase.quantity is 'Количество';
		comment on column fact_purchase.amount is 'Сумма';
		comment on column fact_purchase.date_add is 'Дата вставки';
		comment on column fact_purchase.time_id is 'Код временного отрезка';
	end;

	-- Связи с таблицами ресурсов
	begin
		alter table fact_purchase add constraint fact_purchase_product foreign key (product_id) references dim_products(id);
		alter table fact_purchase add constraint fact_purchase_range foreign key (range_id) references dim_ranges(id);
		alter table fact_purchase add constraint fact_purchase_category foreign key (category_id) references dim_categories(id);
		alter table fact_purchase add constraint fact_purchase_vendor foreign key (vendor_id) references dim_vendors(id);
		alter table fact_purchase add constraint fact_purchase_time foreign key (time_id) references dim_time(id);
	end;

end $$;

