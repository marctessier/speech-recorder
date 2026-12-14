# EveryVoice SpeechRecorder starter

Use this template to run an [EveryVoice SpeechRecorder](https://github.com/EveryVoiceTTS/SpeechRecorder)
site on GitHub Pages.

The EveryVoice SpeechRecorder is a web application for recording text and audio
together, so that language communities can build their own speech datasets.
Coordinators upload prompts, speakers record them in their web browser,
reviewers check each recording, and coordinators export the results. Read more
in the [documentation](https://speech-recorder.everyvoice.ca).

This repository holds only your site's settings. The app itself is downloaded
from the EveryVoice SpeechRecorder's releases each time the site is published.

| File                            | What it's for                                                        |
| ------------------------------- | -------------------------------------------------------------------- |
| `config/community-config.yaml`  | Your community's settings. You fill this in.                         |
| `speech-recorder-version`       | Which release of the app to publish, e.g. `v0.1.0`.                  |
| `setup.sh`                      | Sets up and checks your Supabase project, with that release.         |
| `.github/workflows/publish.yml` | Checks your settings and publishes the site whenever `main` changes. |

## Setting up your site

[Setting up a site](https://speech-recorder.everyvoice.ca/supabase-setup) walks
through every step. In short:

1. **Make your copy**: **Use this template → Create a new repository**. Public is
   fine: nothing in it is secret.
2. **Turn on GitHub Pages**: **Settings → Pages → Source: GitHub Actions**.
3. **Create a [Supabase](https://supabase.com/dashboard) project**, install the
   [Supabase CLI](https://supabase.com/docs/guides/local-development/cli/getting-started)
   and run `supabase login`.
4. **Run the setup script** in a clone of your copy:

   ```bash
   git clone https://github.com/<owner>/<repository>.git
   cd <repository>
   ./setup.sh
   ```

   It sets up your Supabase project, fills in `config/community-config.yaml`, and
   ends with a report checking each part.

5. **Set your community's name and contact email** in
   `config/community-config.yaml`.
6. **Publish**: commit and push `config/`. The site's address appears under
   **Deployments** on this page, and in the run's summary in the **Actions** tab.
   Then run `./setup.sh --check` to check everything, including the site.

Until steps 2 and 4 are done, each run of **Publish the site** says what's left
to do in its summary, and publishes nothing.

## Updating

To move to a newer release of the app, change the version in
`speech-recorder-version` (see the
[releases](https://github.com/EveryVoiceTTS/SpeechRecorder/releases)), run
`./setup.sh` to apply its database changes, and commit and push.

## Licence

MIT, as with the EveryVoice SpeechRecorder. See [LICENSE](./LICENSE).
