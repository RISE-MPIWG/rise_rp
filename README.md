# RISE Resource Provider Application

> **Project status: retired.** The [RISE & SHINE project](https://www.mpiwg-berlin.mpg.de/research/projects/rise-and-shine-research-infrastructure-study-eurasia) at the Max Planck Institute for the History of Science (MPIWG) has ended. This repository is kept for reference and is no longer maintained: issues and pull requests will not be answered. The hosted RISE services at `rise.mpiwg-berlin.mpg.de` may no longer be available.

> **Security: do not deploy as-is.** This application depends on software with known, unpatched vulnerabilities. It runs on Rails 5.2.2, which reached end of life in June 2022 (affected by e.g. CVE-2019-5418). Its Docker images use the unpinned `ruby:latest` tag: images built before 19 November 2026 contain a Ruby affected by Ruby2Shell (CVE-2026-132825 / GHSA-34m4-m9fh-gqp5), and Rails 5.2 is not expected to run on current Ruby releases. The nginx proxy has HTTP/2 enabled on an unpinned `nginx:alpine` image (CVE-2026-123007 and CVE-2026-123633 affect builds older than nginx 1.30.7 / 1.31.9). Upgrade Ruby, Rails and nginx before running this code anywhere reachable from the internet.

This application allows you to maintain collections, resources, sections and 
content units and make them available through a SHINE-compatible api. It relies on docker for development as well as for deployment.

## Installation

First, you will need to install docker. Please visit https://docs.docker.com/install/ and install the appropriate docker CE package for your operating system.

Then, you will need to run the application stack by running
```bash
docker-compose up --build
```
in the folder in which you have cloned this repository.

You will then have to create and migrate the database. To do this, please run

```bash
docker exec -it rise_rp_web_1 bash
```
This will take you into the container in which the application is running. Then, please run

```bash
bundle exec rake db:create
bundle exec rake db:migrate
```
You should then see a few messages indicating that the database has been created, and that the structure has been migrated. The Application is now ready to be used!

you can deploy the stack to a docker swarm host by doing the following:

```bash
export DOCKER_HOST=<your.docker.host>:2375
docker stack deploy -c docker-compose.production.yml rise_rp --with-registry-auth
```
although you might need to have access to fresh builds of the images required by the stack: please modify docker-compose.production.yml to your convenience.

## Usage

The RISE Resource Provider Reference Implementation allows its users to securely host and serve textual data and connect it to the RISE & SHINE Infrastructure.

## Known issues

- **`bundle install` fails as is.** `Gemfile.lock` pins `mimemagic` 0.3.3, which was removed from rubygems.org in 2021. To rebuild the app, update to `mimemagic` >= 0.3.10 (this needs the `shared-mime-info` package in the Docker image) and run `bundle update mimemagic`.
- **Secrets.** The Rails `secret_key_base` is read from the `SECRET_KEY_BASE` environment variable and is no longer kept in the repository. For a production deployment, copy `.production.env.example` to `.production.env` (which git ignores) and fill it in. Generate the key with `bundle exec rake secret`.

## License

The source code in this repository is released under the [MIT License](LICENSE). Copyright (c) 2017-2020 Max Planck Institute for the History of Science.
