---
title: Waypoints
summary: Places you aim for and check off along the way.
weight: 10
---

*Places you aim for and check off along the way.*

**[▶ Try Waypoints](/projects/waypoints/app/)**: opens in your browser, no install.

Waypoints is a simple "bucket list" checklist app. Each bucket list is a
*campaign* (for example, every Tennessee state park), and you mark each place
as done, starred as a next target, or still to go.

## Features

- Switch between campaigns from a drop-down: Tennessee State Parks (70 parks),
  US National Parks (64 parks) and US States (50 states plus DC)
- List view with checkboxes, next-target stars, search, and filters
- Map view colored by status, with zoom to West / Middle / East Tennessee
  and press-and-hold to see names
- National parks can be zoomed by region (West Coast, Southwest, Rockies &
  Plains, Central, East, Alaska, Hawaii & Islands) or by state: pick one from
  the menu or tap a state on the map. Each park shows its state in the list
  and in the map's name pop-up
- Visit dates and notes for each place, and for each park a link to its
  page on NPS.gov or TNStateParks.com: tap the ↗ arrow in the list, or open
  the park's details
- Progress stays on your device, with a saved file as your backup
- Works on iPhone as a Home Screen app

## Using it on iPhone

1. Open [the app](/projects/waypoints/app/) in Safari.
2. Tap **Share**, then **Add to Home Screen**. It opens full-screen from its
   own icon.
3. Use the Home Screen icon from then on. It keeps its own copy of your
   progress, separate from Safari; use **Save to Files** / **Open file**
   to move marks between them.

## Saving your progress

Your marks are kept in the browser on your phone, which is erased if you
clear Safari's website data. To keep a lasting copy, save it to a file:

1. Tap **Save to Files**. The iPhone share sheet opens.
2. Choose **Save to Files** and pick a spot in iCloud Drive, such as
   `iCloud Drive/Waypoints/waypoints.json`. Save over the same file each time
   to keep it current.
3. To restore, or to move to another device, tap **Open file** and choose that
   file. The app warns you first if the phone has newer changes than the file.

The bar at the bottom of the app shows when you have changes that aren't
saved yet. The file is plain JSON, so you can also read it on a computer.

## Status

Current version: **v2.0.0**

In progress. Tennessee park map positions are approximate. National parks are
marked at their main visitor center, which for a few parks (mostly in Alaska)
is in a nearby town just outside the park. American Samoa and the Virgin
Islands are shown in small boxes beside Hawaii.

To do:

- [ ] Offline support. Right now the app has to load from the web each time,
  so with no signal (out at a park, say) the Home Screen icon shows an error
  instead of opening. Your marks are safe; they're stored on the phone. Once
  the app is cached, it will open without a connection after your first visit,
  and start faster.

### Versions

- **v2.0.0**: adds the US National Parks campaign (all 64 parks, including
  Chiricahua, added in October 2026), each marked at its visitor center.
  Adds four Tennessee parks (Angel's Hollow, Buffalo River, Clinch River
  Valley and Dry Branch, for 70 in all) and a link from each park to its page
  on NPS.gov or TNStateParks.com.
- **v1.0.0**: Tennessee State Parks and US States campaigns.

## Data sources

- Tennessee State Parks: the list of parks and the link to each park's page
  come from Tennessee State Parks'
  [Find a Park](https://tnstateparks.com/find-a-park) list.
- US National Parks: the list of parks and the links to each park's page come
  from the National Park Service's
  [National Park System](https://www.nps.gov/aboutus/national-park-system.htm)
  page. Park locations are visitor-center GPS coordinates gathered for this
  campaign.

## Links

- [Try it](/projects/waypoints/app/)
- [Source code](https://github.com/naughtont3/naughtont3.github.io/tree/main/static/projects/waypoints/app)
