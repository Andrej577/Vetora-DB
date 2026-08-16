# Vetora database

Samostalni MySQL 8.4 servis s automatskim inicijalnim izvršavanjem `schema.sql`.

MySQL službeni entrypoint iz varijabli kreira bazu `vet_ambulanta`, korisnika `vetora_app` i dodjeljuje mu prava nad tom bazom. Lokalna lozinka je `VetoraLocalDb_2026!`; za produkciju obavezno koristi novu jaku lozinku.

## Lokalno pokretanje

```powershell
Copy-Item .env.example .env
docker compose -f docker-compose.yml -f docker-compose.local.yml up -d --build
```

Baza je lokalno dostupna na `127.0.0.1:3307`.

## ENV varijable

| Varijabla | Lokalna vrijednost | Opis |
| --- | --- | --- |
| `DB_HOST_PORT` | `3307` | Samo lokalni port iz override Compose fajla. |
| `DB_DATABASE` | `vet_ambulanta` | Baza koju MySQL kreira pri prvom pokretanju. |
| `DB_USERNAME` | `vetora_app` | Aplikacijski MySQL korisnik. |
| `DB_PASSWORD` | `VetoraLocalDb_2026!` | Lozinka aplikacijskog korisnika. |
| `DB_ROOT_PASSWORD` | `VetoraLocalRoot_2026!` | Lokalna root lozinka; u produkciji koristi zasebnu jaku vrijednost. |

## Inicijalizacija sheme

`Dockerfile` kopira `schema.sql` u `/docker-entrypoint-initdb.d/001-schema.sql`. MySQL ga automatski izvršava samo kada je `/var/lib/mysql` volume prazan.

Običan redeploy neće ponovno izvršavati shemu niti seed podatke. Za potpuno lokalno ponovno kreiranje baze možeš obrisati volume:

```powershell
docker compose -f docker-compose.yml -f docker-compose.local.yml down -v
docker compose -f docker-compose.yml -f docker-compose.local.yml up -d --build
```

Naredba `down -v` trajno briše lokalne podatke baze.

## Coolify

1. Kreiraj zaseban Docker Compose resource i koristi samo `docker-compose.yml`.
2. Ne dodjeljuj javnu domenu i ne objavljuj MySQL port.
3. Postavi `DB_DATABASE=vet_ambulanta` i `DB_USERNAME=vetora_app`.
4. Kreiraj jake `DB_PASSWORD` i `DB_ROOT_PASSWORD` vrijednosti u Coolifyju.
5. Zadrži named volume `database_data`; Coolify će ga učiniti persistentnim između deployeva.
6. Za povezivanje iz zasebnih `app` i `api` stackova omogući **Connect to Predefined Network**. Kao njihov `DB_HOST` koristi puni naziv ovog servisa, primjerice `database-<resource-uuid>`.

`DB_PASSWORD` spremi kao Coolify project/environment shared varijablu i mapiraj istu vrijednost u `database`, `app` i `api` resource. Ako lozinka sadrži znak `$`, označi je kao **Literal**.
