# Changelog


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
