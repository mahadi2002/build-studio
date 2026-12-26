# Field lessons

Mistakes that really happened on a finished project (a PHP and MariaDB web app on shared cPanel hosting, built by a team, December 2026), with the cause and the habit that prevents each one. Read only the section for the step you are on.

## Before a release

| What went wrong | Why | Do this instead |
|---|---|---|
| Users kept seeing the old design after a deploy | The host cached CSS for 7 days | Put a version in every CSS and JS link (`app.css?v=...`), change it when the file changes, and make sure the build script accepts such links |
| The upload switched off the host's PHP version and error log | The zip replaced `.htaccess` and `.user.ini`, where cPanel writes its own lines | Copy the host's versions of these files first; put them back right after extracting |
| Deleted files stayed online | Extracting a zip only adds and replaces | List the files deleted between the two commits and remove exactly those, after the backup is proven |
| A zip built from git would not have brought the site back | It lacks `.env`, generated keys, uploads and the data | Back up the running site and its database, download it, and restore it once on a laptop before anything new goes up |
| A page needs a column that isn't there yet | Code went up before the migration | Migrations first, in number order, additive only, so the previous release still runs on the new schema and rollback is a file swap |
| Rows written during the update were missing from a total | A cron job kept running between the migration and the new code | Make data migrations safe to run twice, and run them again after the upload |
| Every CI check was red after 5 seconds | The account's Actions billing limit: no job started (0 steps) | Read the check's annotation before touching code. Run CI on pull requests only, skip docs-only changes, cancel old runs. Merging without CI is my decision, asked each time |

## On shared hosting

| What went wrong | Why | Do this instead |
|---|---|---|
| People were signed out at random | Another site with a shorter limit cleaned the shared session folder | Keep sessions in the app's own folder outside the web root |
| Two copies of the app blocked each other | MySQL `GET_LOCK` names are shared by the whole server | Put the database name into every lock name |
| Nobody heard that the database was down | The cron script died on connect, before its own alarm code | Catch the connection error first, then alert and exit with an error code. Test the script itself, not only the class behind it |
| Reset emails could land in spam | The subdomain had no SPF or DKIM record | Add both (DNS needs my yes) and send one real test email |
| The main admin could not reset a password | The account had a placeholder address | Real, confirmed addresses on every owner and admin account before launch |

## Numbers and claims

| What went wrong | Why | Do this instead |
|---|---|---|
| A third of the headline saving was not a saving | Use that was only postponed was counted as saved | Report saved, shifted and avoided apart. Recompute each headline number with a separate script |
| "Compared with what?" had no good answer | The baseline assumed people never switch anything off | Publish a second, fairer baseline next to the first |
| Money figures used an old price | The rate was typed in once and never sourced | Store source and date beside every outside figure, and check them before publishing |
| A correct sentence was "corrected" into a wrong one | The local copy had other settings than the live site | Check facts about the live product on the live product |
| The same number differed between page, report and slides | It was typed by hand in many places | Keep one list of published figures and where each one appears; search for the old value after a change |

## Testing

| What went wrong | Why | Do this instead |
|---|---|---|
| A fix on one page put raw codes on another | Both pages used the same service | List every consumer of a shared function before changing its output |
| Tests failed, but not because of the change | The PC was overloaded, or the tests only pass on Linux | Record the failures before the first change. Run a failing test alone, on old and new code, before blaming either |
| "Nothing changed" was only an opinion after a clean-up | Tests don't see layout, wording or exports | Run old and new code side by side on the same data; compare API answers, page pictures, permissions and downloads |
| A person saw a teammate's name | One browser holds one session; a second window had signed in | Send the account with each request and stop when it no longer matches |
| A limit was never lifted for some visitors | The address was shortened when saved, but not when deleted | One function builds a key for writing, reading and deleting |
| A real account was made with a private address | The browser's autofill replaced the test address | Read every field back before submitting on a live site |

## Demos

| What went wrong | Why | Do this instead |
|---|---|---|
| The demo would have shown nothing | Someone had switched the demo devices by hand days before, and Reset kept that | Rehearse on the live site on the day, look at the starting state, and write down how to restore it |
| New versions went live until the night before | No agreed freeze | Freeze a day ahead. After it, only fixes for something broken in the demo itself |

## Working with me and with agents

| What went wrong | Why | Do this instead |
|---|---|---|
| Finished designs were built in and taken out again | I approved a set and disliked single pieces once I used them | Show a page I can tap, ask per item, build only the chosen ones |
| Work seemed merged but was not on `main` | Pull requests were stacked on each other's branches | Target `main`. After a merge, compare `main` with the tested commit |
| A work folder vanished | It was in the system's temp folder | Keep worktrees in a normal folder and commit often |
| Each audit found another hundred items | No line between "must" and "nice" | Agree a severity bar and a stop rule first; the rest goes on a list with a reason |
| README and audit file grew until nobody read them | Everything was added to one file | README: what, setup, links. Details in `docs/`. The audit page shows open items only, history goes to its own file |
| Passwords were pasted into the chat | It was the quickest way | I sign in myself in the browser. A pasted password is never used and has to be changed |
