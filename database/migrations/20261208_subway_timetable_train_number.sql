begin;

-- Train number (operator prefix stripped, e.g. "4002" for S4002) used to join
-- scheduled trains with subway_realtime.train_number. Nullable: rows imported
-- before this migration have no train number until the timetable is re-imported.
alter table subway_timetable add column if not exists train_number varchar(10);

commit;
