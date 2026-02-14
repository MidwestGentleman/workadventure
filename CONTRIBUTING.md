# Contributing to WorkAdventure (Maestro Fork)

> **Note:** This is a fork of WorkAdventure for the Maestro multi-agent platform. For upstream contributions, see [workadventure/workadventure](https://github.com/workadventure/workadventure).

Are you looking to help on WorkAdventure? Awesome, feel welcome and read the following sections in order to know how to
ask questions and how to work on something.

## Quick Start: Local Development Setup

### Prerequisites

- **Docker** (v20.10+) and **Docker Compose** (v2.0+)
- **Node.js** (v22+) and **npm** (v10+)
- **Git**
- 8GB+ RAM recommended
- Linux, macOS, or Windows with WSL2

### Initial Setup

1. **Clone the repository**
   ```bash
   git clone https://github.com/MidwestGentleman/workadventure.git
   cd workadventure
   ```

2. **Configure environment**
   ```bash
   cp .env.template .env
   ```

3. **Add local hostnames** (required for proper service routing)
   
   Add the following line to `/etc/hosts` (Linux/macOS) or `C:\Windows\System32\drivers\etc\hosts` (Windows):
   
   ```
   127.0.0.1 oidc.workadventure.localhost redis.workadventure.localhost play.workadventure.localhost traefik.workadventure.localhost matrix.workadventure.localhost extra.workadventure.localhost icon.workadventure.localhost map-storage.workadventure.localhost uploader.workadventure.localhost maps.workadventure.localhost api.workadventure.localhost front.workadventure.localhost
   ```

4. **Start the development environment**
   ```bash
   docker compose up
   ```
   
   **First startup takes 5-10 minutes** as it builds containers and installs dependencies.

5. **Access WorkAdventure**
   
   Once all services are running, open your browser to:
   - **Play:** http://play.workadventure.localhost/
   - **Traefik Dashboard:** http://traefik.workadventure.localhost/
   
   **Test credentials:** Username `User1`, Password `pwd`

6. **Hot reload for map development**
   
   Maps are located in the `maps/` directory. Changes to `.json` map files are automatically picked up when you refresh the browser.

### Common Development Tasks

**Run linting:**
```bash
docker compose exec play npm run lint
docker compose exec back npm run lint
```

**Run tests:**
```bash
docker compose exec play npm test
docker compose exec back npm test
```

**View logs for a specific service:**
```bash
docker compose logs -f play    # Frontend
docker compose logs -f back    # Backend
```

**Rebuild after dependency changes:**
```bash
docker compose down
docker compose up --build
```

**Stop all services:**
```bash
docker compose down
```

### Maestro-Specific Workflow

For Maestro agent development:
1. Maps for agent office are in `maps/hq/`
2. Agent integration scripts in `maps/hq/scripts/`
3. Test your changes locally before pushing
4. CI runs automatically on pull requests

### Troubleshooting

See the upstream [troubleshooting guide](docs/others/troubleshooting.md) or Maestro-specific issues in [docs/maestro/](docs/maestro/).

## Contributions we are seeking

We love to receive contributions from our community — you!

There are many ways to contribute, from writing tutorials or blog posts, improving the documentation,
submitting bug reports and feature requests or writing code which can be incorporated into WorkAdventure itself.

## Contributing external resources

You can share your work on maps / articles / videos related to WorkAdventure on our [awesome-workadventure](https://github.com/workadventure/awesome-workadventure) list.

## Developer documentation

Documentation targeted at developers can be found in the [`/docs/others`](docs/others/)

## Using the issue tracker

First things first: **Do NOT report security vulnerabilities in public issues!**.
Please read the [security guide](SECURITY.md) to learn who to do a security disclosure to the WorkAdventure core team.

You can use [GitHub issue tracker](https://github.com/thecodingmachine/workadventure/issues) to:

- File bug reports
- Ask for feature requests

If you have more general questions, a good place to ask is [our Discord server](https://discord.gg/G6Xh9ZM9aR).

Finally, you can come and talk to the WorkAdventure core team... on WorkAdventure, of course! [Our offices are here](https://play.staging.workadventu.re/@/tcm/workadventure/wa-village).

## Pull requests

Good pull requests - patches, improvements, new features - are a fantastic help. They should remain focused in scope
and avoid containing unrelated commits.

Please ask first before embarking on any significant pull request (e.g. implementing features, refactoring code),
otherwise you risk spending a lot of time working on something that the project's developers might not want to merge
into the project.

You can ask us on [Discord](https://discord.gg/G6Xh9ZM9aR) or in the [GitHub issues](https://github.com/thecodingmachine/workadventure/issues).

### Linting your code

Before committing, be sure to install the "Prettier" precommit hook that will reformat your code to our coding style.

In order to enable the "Prettier" precommit hook, at the root of the project, run:

```console
$ # This install all dependencies
$ npm install
$ # This actually installs the precommit hooks.
$ npm run prepare
```

If you don't have the precommit hook installed (or if you committed code before installing the precommit hook), you will need
to run code linting manually:

```console
$ docker-compose exec play npm run pretty
$ docker-compose exec back npm run pretty
```

You can also run ESLint directly for code linting:

```console
# To check for linting errors only
$ docker-compose exec play npm run lint
$ docker-compose exec back npm run lint

# To check and automatically fix linting errors
$ docker-compose exec play npm run lint-fix
$ docker-compose exec back npm run lint-fix
```

All services and libraries in the project use standardized npm scripts:
- `npm run lint` - runs ESLint to check for errors without fixing them
- `npm run lint-fix` - runs ESLint with `--fix` to automatically fix errors where possible

### Providing tests

WorkAdventure is based on a video game engine (Phaser), and video games are not the easiest programs to unit test.

Nevertheless, if your code can be unit tested, please provide a unit test (we use Jasmine), or an end-to-end test (we use Playwright).

If you are providing a new feature, you should setup a test map in the `maps/tests` directory. The test map should contain
some description text describing how to test the feature.

* if the features is meant to be manually tested, you should modify the `maps/tests/index.html` file to add a reference
  to your newly created test map
* if the features can be automatically tested, please provide an end-to-end test

#### Running end-to-end tests

End-to-end tests are available in the "/tests" directory.

More information on running end-to-end tests can be found in the [`/tests/README`](/tests/README.md).

### A bad wording or a missing language

If you notice a translation error or missing language you can help us by following the [how to translate](docs/others/contributing/how-to-translate.md) documentation.
