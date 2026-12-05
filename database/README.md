# Existing database

QueryPilot connects to the existing `querypilot_db` database. It does not create, drop, or reseed tables on startup.

The expected tables are `departments`, `employees`, `projects`, `tasks`, and `attendance`. Their original DDL and sample-data scripts remain the ones in your existing repository. If you already have those tables and data, do not run setup scripts again.

For a fresh installation only, use your existing SQL schema/seed scripts from the original repository. Never run a script containing `DROP TABLE` against data you need to keep.
