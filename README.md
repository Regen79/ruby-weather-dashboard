# Ruby Weather Dashboard

A Rails 8 dashboard for home weather stations. ESP-based sensors send temperature and
humidity readings to a JSON API, and users browse them as daily and monthly charts.

Live: https://weather.crislabs.com

## Features

- User accounts with e-mail verification and password reset
- Multiple devices per user, each with its own API key
- JSON API for sensors (`POST /api/measurements`)
- Daily charts (with day picker) and monthly averages (Chartkick + Chart.js)

## Stack

- Ruby on Rails 8.1, PostgreSQL
- Hotwire (Turbo, Stimulus), importmap, Propshaft
- Solid Queue / Solid Cache / Solid Cable (no Redis)
- Chartkick + Groupdate
- Deployment with Kamal (Docker), Brevo SMTP for mail

## Local setup

Requirements: Ruby (see `.ruby-version`) and PostgreSQL on `127.0.0.1`
with user `postgres` / password `postgres` (see `config/database.yml`).

```sh
bin/setup        # install gems, prepare the database, start the server
bin/dev          # start the server later on
```

Mail in development opens in the browser (`letter_opener`).

If the server didn't shut down cleanly and won't start because of a stale PID:

```sh
kill -9 $(cat tmp/pids/server.pid)
```

## Sensor API

Create a device in the web UI. Its API key is shown once after creation.

```sh
curl -X POST https://weather.crislabs.com/api/measurements \
  -H "Authorization: Bearer <API_KEY>" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -d '{"measurement": {"temperature": 21.5, "humidity": 48}}'
```

Responses: `201 Created` on success, `401 Unauthorized` for a missing or invalid key,
`422 Unprocessable Entity` for invalid values (temperature -100..60 °C, humidity 0..100 %).

## Tests and checks

```sh
bin/rails test
bin/rubocop
bin/brakeman
bin/bundler-audit
```

CI (GitHub Actions) runs all of the above against a PostgreSQL service.

## Deployment

```sh
bin/kamal deploy
```

Configuration lives in `config/deploy.yml`, secrets in `.kamal/secrets`
(`KAMAL_REGISTRY_PASSWORD`, `RAILS_MASTER_KEY`, `POSTGRES_PASSWORD`).
