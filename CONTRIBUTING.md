# Contributing to the SPIFFE Project

The change management process for the SPIFFE Project is designed to be transparent, fair, and
efficient. Anyone may contribute to a project in the SPIFFE repositories that they have read access
to, provided they:

* Abide by the CNCF [code of conduct](/CODE-OF-CONDUCT.md)
* Can certify the clauses in the [Developer Certificate of Origin](/DCO) (DCO)

To get started:

* First, [README](/README.md) to become familiar with how the SPIFFE Project is managed
* Make sure you're familiar with our [Coding Conventions](#conventions) when appropriate

If you're new to the SPIFFE Project, we recommend that you join us on the mailing lists and Slack to
discuss any potential changes you'd like to see made.

If your proposal comes under the purview of a SIG, reach out to the SIG lead and seek their feedback
first (bugfixes and changes with minor impact don't need this). The SIG lead may refer you to the
broader group.

## Working on an issue

We're glad you want to help! To make sure your time is well spent and that work isn't duplicated,
issues are assigned to contributors by the maintainers.

If you'd like to work on an open issue:

1. **Say so on the issue.** Leave a comment saying you're interested and briefly describe how you
   plan to approach it. You can also reach out to a maintainer on Slack or at a community call.
1. **Wait to be assigned.** A maintainer will confirm the approach and assign the issue to you. Some
   issues, especially changes to the standards, need discussion before any text or code is written,
   and that conversation often shapes the solution.
1. **Then open your pull request** and link it to the issue.

Please don't open a pull request for an issue that isn't assigned to you, or for one that someone
else is already working on. Pull requests like that may be closed without review. This isn't a
judgement on the work. It's how we keep the review load manageable and make sure contributions
reflect the project's direction.

You're welcome to use AI-assisted tools, but you're responsible for what you submit. Make sure you
understand the change, can explain it, and can respond to review feedback yourself.

## Sending a pull request

1. Fork the repo
1. Commit changes to your fork
1. Update the docs, if necessary
1. Ensure your branch is based on the latest commit in `main`
1. Ensure all tests pass (see project docs for more information)
2. Make sure your commit messages contain a `Signed-off-by: <your-email-address>` line (see `git-commit --signoff`) to certify the [DCO](/DCO)
1. Open a [pull request](https://help.github.com/articles/creating-a-pull-request-from-a-fork/)
  against the upstream `main` branch

All changes to SPIFFE projects must be code reviewed in a pull request (this goes for everyone, even
those who have merge rights).

## After your pull request is submitted

Pull requests are approved according to the process described in our [governance
policies](/GOVERNANCE.md). At least one maintainer must approve the pull request, and for large
changes, another independent reviewer must approve it too.

Once your pull request is submitted, it's your responsibility to:

* Respond to reviewer's feedback
* Keep it merge-ready at all times until it has been approved and actually merged

Following approval, the pull request will be merged by the last maintainer to approve the request.

## Coding Conventions <a name="conventions"></a>

Generally, these are the coding conventions SPIFFE projects should follow. Maintainers will consider
these conventions when reviewing pull requests.

* **General**
  * Command-line flags should use dashes, not underscores
  * Plugin and API protobuf comments are expected to be accompanied with markdowns generated with
    [protoc-gen-doc](https://github.com/pseudomuto/protoc-gen-doc)
  * All documentation and code must conform to the [Inclusive Naming Initiative](https://inclusivenaming.org) [guidelines](https://inclusivenaming.org/language/word-list/)
  * All filenames should be lowercase
    * Source filenames and directories should use underscores, no dashes (snake case)
    * Document filenames and directories should use dashes rather than underscores (kebab case)
  * Most significant functionality must come with unit tests
  * Significant features should have integration and/or end-to-end tests
  * Unit tests should be fully hermetic. Only access resources in the test binary
  * Concurrent unit test runs must pass
* **Go**
  * [Effective Go](https://golang.org/doc/effective_go.html)
  * [Go's commenting conventions](http://blog.golang.org/godoc-documenting-go-code)
* **Bash**
  * [Google shell conventions](https://google.github.io/styleguide/shellguide.html)
* **Python**
  * [PEP8](https://www.python.org/dev/peps/pep-0008/)
* **Markdown**
  * Specifications in `standards/` are linted with [rumdl](https://github.com/rvben/rumdl) in CI,
    configured by `.rumdl.toml`. Run `make lint` to check them and `make fmt` to fix most issues,
    including regenerating the table of contents between the `<!-- toc -->` markers
  * Markdown across the repository, except `ssc/elections/`, is spell checked with
    [typos](https://github.com/crate-ci/typos), configured by `_typos.toml`. `make lint` runs it
    too, and `make fmt` fixes typos that have a single suggested correction

#### Third-party code

When third-party code must be included, all licenses must be preserved. This includes modified
third-party code and excerpts, as well.

#### Repositories and Licenses

All repositories under this project should include:

* A detailed `README.md` which includes a link back to this file
* A `LICENSE` file with the Apache 2.0 license
* A [CODEOWNERS](https://help.github.com/articles/about-codeowners/) file listing the maintainers

All code projects should use the [Apache License version
2.0](https://www.apache.org/licenses/LICENSE-2.0), and all documentation repositories should use the
[Creative Commons License version 4.0](https://creativecommons.org/licenses/by/4.0/legalcode).
