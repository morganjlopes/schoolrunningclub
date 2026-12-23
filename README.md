# README

This README would normally document whatever steps are necessary to get the
application up and running.

Things you may want to cover:

* Ruby version

* System dependencies

* Configuration

* Database creation

* Database initialization

* How to run the test suite

* Services (job queues, cache servers, search engines, etc.)

* Deployment instructions

* ...

## Organizer access

Everything under `/organizers` needs a signed-in user with `is_admin` set. Parents and anyone who
signs up are ordinary users and are refused. Organizers can see every club. Manage access from the
command line:

```bash
bin/rails organizers:grant EMAIL=person@example.com   # prints a one-time link to choose a password
bin/rails organizers:list
bin/rails organizers:revoke EMAIL=person@example.com
```

On Heroku, prefix each with `heroku run -a <app> --`. Granting an existing account replaces its
password. Links expire after 6 hours.
