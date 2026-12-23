do $$
begin

	-- Удаление старых объектов
	begin
		drop table if exists fact_personnel cascade;
		drop sequence if exists seq_fact_personnel cascade;
	end;

	-- Создание таблицы и счётчика
	begin
		create sequence seq_fact_personnel;

		create table fact_personnel(
			id bigint not null,
			time_id bigint not null,
			personnel_id bigint not null,
			job_id bigint,
			job_title text,
			shifts_count integer not null default 0,
			hours_worked numeric(18,2) not null default 0,
			manual_hours numeric(18,2) not null default 0,
			salary_amount numeric(18,2),
			date_add timestamp not null default current_timestamp
		);

		alter table fact_personnel alter column id set default nextval('seq_fact_personnel');
		alter table fact_personnel add primary key (id);

		comment on table fact_personnel is 'Таблица фактов: персонал';
		comment on column fact_personnel.id is 'Код записи';
		comment on column fact_personnel.time_id is 'Код временного отрезка';
		comment on column fact_personnel.personnel_id is 'Код сотрудника';
		comment on column fact_personnel.job_id is 'Код должности';
		comment on column fact_personnel.job_title is 'Наименование должности';
		comment on column fact_personnel.shifts_count is 'Количество смен';
		comment on column fact_personnel.hours_worked is 'Количество отработанных часов';
		comment on column fact_personnel.manual_hours is 'Часы ручной корректировки';
		comment on column fact_personnel.salary_amount is 'Сумма зарплаты';
		comment on column fact_personnel.date_add is 'Дата вставки';
	end;

	-- Связи с таблицами ресурсов
	begin
		alter table fact_personnel add constraint fact_personnel_time foreign key (time_id) references dim_time(id);
		alter table fact_personnel add constraint fact_personnel_personnel foreign key (personnel_id) references dim_personnel(id);
	end;

end $$;
