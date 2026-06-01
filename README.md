# DailyBrief iOS

Native SwiftUI iPhone app for the DailyBrief habit system.

## First Milestone

- Opens directly to the daily check-in without sign-in.
- Full create/edit-today check-in form.
- Live HPS, outcome, and execution scoring.
- Direct online save to the existing Supabase `daily_check_ins` table with a configured fixed `user_id`.

## Configuration

1. Copy `Config/Local.xcconfig.example` to `Config/Local.xcconfig`.
2. Fill in the values from `../performance-dashboard/.env.local`.
3. Keep or change `DAILYBRIEF_USER_ID`. It must match the type expected by the Supabase `daily_check_ins.user_id` column.

`Config/Local.xcconfig` is ignored by git.

## Supabase Policy Note

This build does not authenticate. The app will open either way, but remote reads/writes require Supabase RLS policies that allow the publishable/anon key to access rows for the configured `DAILYBRIEF_USER_ID`.

## Verification

Use the full Xcode developer directory:

```sh
env DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer xcodebuild \
  -project DailyBrief.xcodeproj \
  -scheme DailyBrief \
  -destination 'platform=iOS Simulator,name=iPhone 16' \
  CODE_SIGNING_ALLOWED=NO \
  build test
```
