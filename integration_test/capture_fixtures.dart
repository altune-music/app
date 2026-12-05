// Deterministic app state used by `screen_captures_test.dart`.
//
// Seeded before `app.main()` so library rows, playlists, and sorting are the
// same on every capture run (and on every device/screen class). Song IDs and
// artwork URLs come from the live JioSaavn catalog; only the selection is
// fixed here.
//
// Keep in sync with the capture flow: the library screenshot expects these
// rows in A-Z order, and the album flow expects "Aashiqui 2" to be reachable
// from the Albums search tab.
const String captureSeedStateJson = r'''
{
  "v": 1,
  "songs": [
    {
      "id": "aRZbUYD7",
      "name": "Tum Hi Ho",
      "primaryArtists": "Mithoon, Arijit Singh",
      "album": "Aashiqui 2",
      "filePath": "",
      "imageUrl": "https://c.saavncdn.com/430/Aashiqui-2-Hindi-2013-500x500.jpg",
      "localArtworkPath": null,
      "bitrate": null,
      "year": "2013",
      "dateAdded": "2026-11-20T10:00:00.000Z"
    },
    {
      "id": "uiEWT3kP",
      "name": "Channa Mereya",
      "primaryArtists": "Pritam, Arijit Singh",
      "album": "Ae Dil Hai Mushkil",
      "filePath": "",
      "imageUrl": "https://c.saavncdn.com/257/Ae-Dil-Hai-Mushkil-Hindi-2016-500x500.jpg",
      "localArtworkPath": null,
      "bitrate": null,
      "year": "2016",
      "dateAdded": "2026-11-19T10:00:00.000Z"
    },
    {
      "id": "rjkrTnma",
      "name": "Kesariya",
      "primaryArtists": "Pritam, Arijit Singh, Amitabh Bhattacharya",
      "album": "Brahmastra",
      "filePath": "",
      "imageUrl": "https://c.saavncdn.com/871/Brahmastra-Original-Motion-Picture-Soundtrack-Hindi-2022-20221006155213-500x500.jpg",
      "localArtworkPath": null,
      "bitrate": null,
      "year": "2022",
      "dateAdded": "2026-11-18T10:00:00.000Z"
    },
    {
      "id": "qZtKBMZ_",
      "name": "Apna Bana Le",
      "primaryArtists": "Sachin-Jigar, Arijit Singh",
      "album": "Bhediya",
      "filePath": "",
      "imageUrl": "https://c.saavncdn.com/815/Bhediya-Hindi-2023-20230927155213-500x500.jpg",
      "localArtworkPath": null,
      "bitrate": null,
      "year": "2023",
      "dateAdded": "2026-11-17T10:00:00.000Z"
    },
    {
      "id": "st2Dycrf",
      "name": "Gerua",
      "primaryArtists": "Pritam, Arijit Singh, Antara Mitra",
      "album": "Dilwale",
      "filePath": "",
      "imageUrl": "https://c.saavncdn.com/297/Dilwale-Hindi-2015-20260120201359-500x500.jpg",
      "localArtworkPath": null,
      "bitrate": null,
      "year": "2015",
      "dateAdded": "2026-11-16T10:00:00.000Z"
    },
    {
      "id": "1e0En7YX",
      "name": "Pehle Bhi Main",
      "primaryArtists": "Vishal Mishra, Raj Shekhar",
      "album": "ANIMAL",
      "filePath": "",
      "imageUrl": "https://c.saavncdn.com/092/ANIMAL-Hindi-2023-20260724191152-500x500.jpg",
      "localArtworkPath": null,
      "bitrate": null,
      "year": "2023",
      "dateAdded": "2026-11-15T10:00:00.000Z"
    },
    {
      "id": "Yg3KQsIt",
      "name": "Ve Kamleya (From \"Rocky Aur Rani Kii Prem Kahaani\")",
      "primaryArtists": "Amitabh Bhattacharya, Pritam, Arijit Singh, Shreya Ghoshal, Shadab Faridi, Altamash Faridi",
      "album": "Rocky Aur Rani Kii Prem Kahaani",
      "filePath": "",
      "imageUrl": "https://c.saavncdn.com/001/Rocky-Aur-Rani-Kii-Prem-Kahaani-Hindi-2023-20250130073112-500x500.jpg",
      "localArtworkPath": null,
      "bitrate": null,
      "year": "2023",
      "dateAdded": "2026-11-14T10:00:00.000Z"
    },
    {
      "id": "0-5hUtBO",
      "name": "Raabta (Title Track)",
      "primaryArtists": "Pritam, Arijit Singh, Nikhita Gandhi",
      "album": "Raabta",
      "filePath": "",
      "imageUrl": "https://c.saavncdn.com/023/Raabta-Hindi-2017-500x500.jpg",
      "localArtworkPath": null,
      "bitrate": null,
      "year": "2017",
      "dateAdded": "2026-11-13T10:00:00.000Z"
    },
    {
      "id": "3zFgrvoE",
      "name": "Maiyya Mainu",
      "primaryArtists": "Sachet Tandon",
      "album": "Jersey",
      "filePath": "",
      "imageUrl": "https://c.saavncdn.com/799/Jersey-Hindi-2021-20220412145401-500x500.jpg",
      "localArtworkPath": null,
      "bitrate": null,
      "year": "2021",
      "dateAdded": "2026-11-12T10:00:00.000Z"
    },
    {
      "id": "zIPKC8PK",
      "name": "Tum Se Hi",
      "primaryArtists": "Pritam, Mohit Chauhan, Irshad Kamil",
      "album": "Jab We Met",
      "filePath": "",
      "imageUrl": "https://c.saavncdn.com/223/Jab-We-Met-Hindi-2007-20231016162009-500x500.jpg",
      "localArtworkPath": null,
      "bitrate": null,
      "year": "2007",
      "dateAdded": "2026-11-11T10:00:00.000Z"
    }
  ],
  "playlists": [
    {
      "id": "library",
      "name": "Library",
      "songIds": [
        "aRZbUYD7",
        "uiEWT3kP",
        "rjkrTnma",
        "qZtKBMZ_",
        "st2Dycrf",
        "1e0En7YX",
        "Yg3KQsIt",
        "0-5hUtBO",
        "3zFgrvoE",
        "zIPKC8PK"
      ],
      "isSystem": true
    },
    {
      "id": "recent_songs",
      "name": "Recent Songs",
      "songIds": [],
      "isSystem": true
    }
  ],
  "queue": {
    "ids": [],
    "transient": [],
    "index": -1,
    "shuffle": false,
    "repeat": 0
  },
  "currentSongId": null,
  "uiSettings": {
    "librarySortMode": 0,
    "themeColor": 0
  }
}
''';
