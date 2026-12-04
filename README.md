# Tally

A minimal SwiftUI counter app. GitHub Actions builds it on a cloud Mac and uploads it to TestFlight, so no Mac is needed.

## One-time setup (all doable in Safari on iPhone)

1. **Apple Developer Program**: enroll at developer.apple.com ($99/year). Note your **Team ID** (Membership details).
2. **Register the bundle ID**: developer.apple.com > Certificates, IDs & Profiles > Identifiers > + > App IDs > App. Bundle ID: `com.pragteq.tally` (explicit).
3. **Create the app record**: appstoreconnect.apple.com > Apps > + > New App. Platform iOS, name "Tally" (or any free name), bundle ID `com.pragteq.tally`, SKU `tally`.
4. **API key**: App Store Connect > Users and Access > Integrations > App Store Connect API > Team Keys > generate. Access: **Admin** (needed for cloud signing). Note the **Issuer ID** and **Key ID**, and download the `.p8` file (one download only).
5. **GitHub secrets**: repo > Settings > Secrets and variables > Actions > New repository secret:
   - `APPLE_TEAM_ID`
   - `ASC_ISSUER_ID`
   - `ASC_KEY_ID`
   - `ASC_KEY_P8`: the full text of the `.p8` file, including the BEGIN and END lines.
     On iPhone: in Files, rename the file to end in `.txt`, open it, select all, copy.

## Build

Every push to `main` builds and uploads. To run it by hand: Actions tab > "Build and upload to TestFlight" > Run workflow.

After a successful run, Apple processes the build (about 5 to 15 minutes). Then:

- App Store Connect > Tally > TestFlight > Internal Testing > add a group and add yourself.
- Install the TestFlight app on your iPhone and install Tally from there.

## Notes

- The build number is the GitHub run number, so every upload is unique.
- TestFlight builds expire after 90 days; a new push makes a new build.
- If a run fails with too many certificates, revoke old "Created via API" development certificates at developer.apple.com > Certificates.
