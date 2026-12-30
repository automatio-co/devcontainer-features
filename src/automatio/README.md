# Automatio CLI (automatio)

Installs the [automatio](https://github.com/automatio-co/cli) command in a dev container: give a task to an [Automatio](https://automatio.ai) AI agent from the terminal, search the web, read a page, take a screenshot.

```jsonc
// .devcontainer/devcontainer.json
{
  "image": "mcr.microsoft.com/devcontainers/base:debian",
  "features": {
    "registry.gitlab.com/automatio-ai/cli/features/automatio:1": {}
  },
  // Your API key comes from your own machine and is not in the repository.
  "remoteEnv": { "AUTOMATIO_API_KEY": "${localEnv:AUTOMATIO_API_KEY}" }
}
```

Then, in the container:

```sh
automatio run "Compare the three newest Node.js releases and list what breaks"
```

Make an API key with **Agent runs** switched on at [automatio.ai/integrations](https://automatio.ai/integrations?tab=api-keys). An account is free to start.

| Option | Default | Meaning |
|---|---|---|
| `version` | `latest` | version of the command, for example `1.1.0` |

Works on Debian, Ubuntu, Alpine and Fedora images, on 64-bit Intel and ARM. The program comes from the [releases](https://github.com/automatio-co/cli/releases) and its checksum is checked before it is installed.
