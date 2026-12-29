# Wordwell

A small English synonym dictionary for the UNIX Environment & Tools course.
The web application uses HTML, CSS, JavaScript, PHP (PDO) and MySQL. The seed data contains 80 searchable entries and 398 synonym links. Search is exact and case-insensitive. Some synonyms have their own entries. For example, you can search for both `happy` and `joyful`.

## Files

- `index.html` – interface
- `style.css` – responsive styling
- `script.js` – search, results, random word and copy behavior
- `api.php` – JSON API, input validation and prepared SQL queries
- `db.php` – database connection from environment variables
- `database.sql` – schema and seed data (two tables)

## Local development on Ubuntu

Install dependencies:

```bash
sudo apt update
sudo apt install php-cli php-mysql mysql-server
sudo systemctl start mysql
```

Open a terminal in the project directory. Import the database:

```bash
sudo mysql < database.sql
```

Create a restricted MySQL account. Replace `YOUR_LOCAL_PASSWORD` with a new strong password; do not commit it to Git.

```bash
sudo mysql
```

```sql
CREATE USER 'wordwell_app'@'localhost' IDENTIFIED BY 'YOUR_LOCAL_PASSWORD';
GRANT SELECT ON wordwell.* TO 'wordwell_app'@'localhost';
EXIT;
```

Run the development web server (only bound to this machine):

```bash
read -rsp 'Database password: ' DB_PASSWORD; echo
export DB_PASSWORD
php -S 127.0.0.1:8000
```

Open http://127.0.0.1:8000 in Ubuntu's browser. For access from the Windows host, use VS Code SSH port forwarding, or bind the server to the VM's private network and configure the firewall appropriately. The PHP development server is for local testing, not production.

## API tests

```bash
curl -i 'http://127.0.0.1:8000/api.php?word=happy'
curl -i 'http://127.0.0.1:8000/api.php?word=notaword'
curl -i 'http://127.0.0.1:8000/api.php?random=1'
```

Expected status codes: 200, 404, 200. Invalid input receives 400. An unavailable database receives 503.

`DB_HOST` defaults to `127.0.0.1`, `DB_NAME` to `wordwell`, and `DB_USER` to `wordwell_app`. Set `DB_PASSWORD` in the server environment. The application uses only SELECT privileges. No external API, CDN, framework or paid dependency is required.

## Checking a deployment

The MySQL container imports `database.sql` when the data volume is first created. Rebuilding the web image leaves an existing database in place. For a server with the original 60 words, back up the database first. From the deployed checkout, run this once with the same Compose project name and environment as the running stack.

```bash
sed -n '/^-- Additional dictionary entries$/,$p' database.sql |
  docker compose -p wordwell exec -T db sh -c 'MYSQL_PWD="$MYSQL_PASSWORD" exec mysql -u"$MYSQL_USER" "$MYSQL_DATABASE"'
```

This imports only the new rows. The database user needs INSERT and SELECT permissions. If the app user has read-only access, have the database administrator import that section instead. Keep the existing volume.

Run the search checks with Bash, curl and PHP CLI. Use the web server's base URL without a trailing slash.

```bash
bash tests/search.sh http://127.0.0.1:8080
```

For the PHP development server above, use port 8000. The checks only send HTTP requests. They cover normalized input, multiword and hyphenated entries, random lookup, validation errors, missing words and an unsupported HTTP method.

## Original project notes

The following note predates the Dockerfile, Jenkinsfile and Bash script. See the deployment steps above for the current version.

This package is only the website. Team members should perform their own real Git commits, Bash upload automation, SSH setup, Docker packaging, Jenkins integration/deployment and end-to-end tests as specified by the instructor. Apache/Docker deployment configuration is intentionally left for those later stages. Keep credentials out of Git and do not use the development server as a public production server.
## Git Practice

This section was added while practicing Git and GitHub.

- Created a feature branch.
- Modified the README file.
- Practiced Git commands.
