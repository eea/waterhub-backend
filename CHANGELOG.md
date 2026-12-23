# Changelog


## [6.1.7-6](https://github.com/eea/waterhub-backend/releases/tag/6.1.7-6) - 2026-12-23T01:30:09Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.7-3 ~ 6.1.7-4 

##### eeacms/plone-backend:[6.1.7-4](https://github.com/eea/plone-backend/releases/tag/6.1.7-4)
###### Internal

- ci(betterleaks): use the shared EEA action and add a weekly history audit - [valentinab25 - [`a936721`](https://github.com/eea/plone-backend/commit/a9367219cf93758c8e87a1cc483427b1724c104f)]

### Internal

- ci(betterleaks): use the shared EEA action and add a weekly history audit - [valentinab25 -  [`478b17c`](https://github.com/eea/waterhub-backend/commit/478b17c9a5016b6e3e4a9daecde0a8b31faa7b28)]

## [6.1.7-5](https://github.com/eea/waterhub-backend/releases/tag/6.1.7-5) - 2026-12-22T18:34:33Z

### Internal

- chore: build and push amd64+arm64 images from Jenkins on one agent

One docker agent for the whole job, no Rancher 1 upgrade stage, and the
devel image (when DEVEL_IMAGE is set) pushed multi-arch as :latest. - [valentinab25 -  [`e872617`](https://github.com/eea/waterhub-backend/commit/e872617b87ec1dc7bd227f5eef2b52e9a736215b)]

## [6.1.7-3](https://github.com/eea/waterhub-backend/releases/tag/6.1.7-3) - 2026-12-17T01:13:33Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.7-2 ~ 6.1.7-3 

##### eeacms/plone-backend:[6.1.7-3](https://github.com/eea/plone-backend/releases/tag/6.1.7-3)
###### Internal

- chore: build and push amd64+arm64 images from Jenkins

Jenkins builds with buildx, tests the amd64 image, then pushes one
multi-arch tag (latest on master, the git tag on tags) reusing the
tested amd64 layers. The GitHub Actions arm64 workflow is removed. - [valentinab25 - [`141d9a2`](https://github.com/eea/plone-backend/commit/141d9a2b8273bce1ceb6ea222324c4a3176e05c1)]
- chore: drop QEMU install from Jenkinsfile, the agent registers it - [valentinab25 - [`63ad1a3`](https://github.com/eea/plone-backend/commit/63ad1a3a149ceb2ccc5f9503c808575405933b58)]


## [6.1.7-2](https://github.com/eea/waterhub-backend/releases/tag/6.1.7-2) - 2026-12-16T09:57:43Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.7-1 ~ 6.1.7-2 

##### eeacms/plone-backend:[6.1.7-2](https://github.com/eea/plone-backend/releases/tag/6.1.7-2)
###### Internal

- chore(docker): disable runtime zope.i18n .mo compilation for read-only rootfs (#15) - [Alin Voinea - [`292b5cc`](https://github.com/eea/plone-backend/commit/292b5ccf57fd36842edc2e52883dfade80b16452)]


## [6.1.7-1](https://github.com/eea/waterhub-backend/releases/tag/6.1.7-1) - 2026-12-15T16:06:19Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.6-3 ~ 6.1.7-1 

##### eeacms/plone-backend:[6.1.7-1](https://github.com/eea/plone-backend/releases/tag/6.1.7-1)
###### Plone

###### Upgrade 6.1.6 ~ 6.1.7 

* Plone [6.1.7](https://plone.org/download/releases/6.1.7)

###### Internal

- Upgrade Plone backend to 6.1.7

Base image plone/plone-backend:6.1.7, fixing the 20261215 security
advisories. Verified on the built image: Products.CMFPlone 6.1.7,
Products.CMFEditions 4.0.8, Products.CMFDiffTool 4.0.6, AccessControl 7.9.

Full container test suite: 11/11 passed on the built image. - [Alin Voinea - [`8be5647`](https://github.com/eea/plone-backend/commit/8be5647b877122a3cb9646e60c710f04e9b49546)]


## [6.1.6-1](https://github.com/eea/waterhub-backend/releases/tag/6.1.6-1) - 2026-12-15T14:36:18Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.6-2 ~ 6.1.6-3 

##### eeacms/plone-backend:[6.1.6-3](https://github.com/eea/plone-backend/releases/tag/6.1.6-3)
###### Internal

- ci(jenkins): build, test and push plone-backend image to Docker Hub from Jenkins

On master push eeacms/plone-backend:latest, on tag builds push the git tag,
only after the tests pass. - [valentinab25 - [`627f99c`](https://github.com/eea/plone-backend/commit/627f99c9670813c5c7da9e77f9cd34de414d2a02)]

All notable changes to the WaterHub backend image are documented in this file.

## Unreleased

- Pin `collective.volto.formsupport` 3.3.3 for the contact form and
  Friendly Captcha support.
- Use released `eea.waterhub.policy`.
- Add Betterleaks secret scanning and repository-specific detection rules.
- Add project instructions, release documentation, changelog, and MIT license.
- Add a deterministic policy quality-gate image and matching local commands.
- Test `eea.waterhub.policy` with Ruff, pytest, coverage, and package validation.
- Add editable `eea.waterhub.policy` development through `mxdev`.
- Build the development image from the self-contained `develop/` directory on
  top of the production image, with separate development requirements.

Release entries should use the release tag as their heading and summarize
changes since the previous tag. Keep new work under `Unreleased` until a
release is prepared.
