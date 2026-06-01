# DailyBrief Supabase Contract

This contract is inferred from the existing Next.js app. The web repo does not include Supabase migrations, so the iOS app treats the TypeScript row mapping as the source of truth.

## Access Model

- The iOS app currently opens directly with no sign-in.
- iOS reads the same project URL/key as the web app through `Config/Local.xcconfig`.
- Rows use a fixed `DAILYBRIEF_USER_ID` from config.
- Remote reads/writes require Supabase RLS policies that allow anon/publishable-key access for that configured user id, or disabled RLS during early local development.

## `daily_check_ins`

Rows are scoped by `user_id`. The iOS app reads today's row with:

- `user_id == DAILYBRIEF_USER_ID`
- `date == yyyy-MM-dd`

The app upserts rows by `id`, matching the current web behavior.

Required row fields:

| Column | Type |
| --- | --- |
| `id` | text / uuid-compatible string |
| `user_id` | text / uuid |
| `date` | date string, `yyyy-MM-dd` |
| `energy_score` | integer |
| `mental_clarity_score` | integer |
| `sleep_quality_score` | integer |
| `stress_control_score` | integer |
| `mobility_score` | integer |
| `hard_crash_5pm` | boolean |
| `notes` | text |
| `strength_completed` | boolean |
| `strength_type` | nullable text |
| `strength_duration_min` | nullable integer |
| `strength_notes` | text |
| `aerobic_completed` | boolean |
| `aerobic_type` | nullable text |
| `aerobic_duration_min` | nullable integer |
| `aerobic_intensity` | nullable text |
| `aerobic_notes` | text |
| `mobility_completed` | boolean |
| `mobility_duration_min` | nullable integer |
| `mobility_focus_area` | nullable text |
| `mobility_notes` | text |
| `protein_at_lunch` | boolean |
| `carb_at_lunch` | boolean |
| `fruit_at_lunch` | boolean |
| `reading_at_night` | boolean |
| `alcohol_consumed` | boolean |
| `caffeine_after_2pm` | boolean |
| `created_at` | ISO timestamp |
| `updated_at` | ISO timestamp |

## Canonical Derived Rules

- Stable lunch counts only when protein, carb, and fruit/veg are all true.
- Aerobic counts when manually completed, or when duration qualifies:
  - Walk: at least 45 minutes.
  - Hike, Bike, Jog: at least 20 minutes.
- Execution score is seven equal habits:
  - Strength
  - Aerobic
  - Mobility
  - Stable lunch
  - Reading at night
  - No alcohol
  - No late caffeine
- HPS defaults to 60% outcome and 40% execution.
