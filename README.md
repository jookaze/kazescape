# KazeScape 2014

**A little space for music discovery, personal collections, and listening memories.**

KazeScape is a music discovery and personal listening journal application developed as part of my Mobile Application Development course project. The application is built with Flutter and designed to provide a simple space where users can explore music, save their favorite tracks, and keep personal notes about the songs they listen to.

More than just a music catalog, KazeScape is an attempt to make listening to music feel a little more personal. Every song can hold a memory, a feeling, or a moment worth remembering. This application was developed around that idea.

## The Inspiration

KazeScape is inspired by **Fujii Kaze**, a Japanese singer-songwriter whose music has become a meaningful source of inspiration for this project.

His amazing discographies, musical creativity, and the way his songs communicate different emotions have encouraged me to explore the relationship between music and personal experiences.

The name KazeScape itself reflects that inspiration. It combines the idea of a musical landscape with a personal space where listeners can explore and collect songs that mean something to them.

A special thank you to **Fujii Kaze** for being my inspiration throughout this project. Thank you for your music, your creativity, and all the wonderful feelings your songs bring. This little project would not have its identity without that inspiration.

## Features

- **Music Discovery**  
  Explore music and discover tracks through the iTunes Search API.

- **Featured Tracks**  
  Discover selected tracks displayed on the home page.

- **Song Details**  
  View information about a selected track, including its artwork and available metadata.

- **Favorites**  
  Save and manage your favorite songs in one place.

- **Personal Listening Journal**  
  Create journal entries connected to songs, record your mood, and write down personal notes or memories.

- **User Authentication**  
  Register, log in, and log out using Firebase Authentication.

- **Theme Customization**  
  Switch between light and dark themes according to your preference.

## Tech Stack

| Technology | Purpose |
|---|---|
| Flutter | Cross-platform application development |
| Dart | Main programming language |
| Firebase Authentication | User registration and authentication |
| iTunes Search API | Music search and track information |
| SQLite (sqflite) | Local storage for journal entries |
| SharedPreferences | Saving application preferences |
| Provider | State management |

## Design Concept

KazeScape uses an editorial-inspired visual approach with a warm, calm, and slightly nostalgic atmosphere.

The interface combines warm neutral backgrounds, earthy green accents, soft orange and brown tones, and expressive typography. The intention is to create an experience that feels personal and comfortable, rather than overwhelming users with too many visual elements.

The design also takes inspiration from the emotional atmosphere of Fujii Kaze's music.

## Getting Started

If you want to run this project locally, follow these steps.

### Prerequisites

Make sure you have installed:

- Flutter SDK
- Dart SDK
- Android Studio or Visual Studio Code
- An Android emulator or physical Android device

### Installation

1. Clone this repository:

   ```bash
   git clone https://github.com/jookaze/kazescape.git
   ```

2. Navigate to the project directory:

   ```bash
   cd kazescape
   ```

3. Install the dependencies:

   ```bash
   flutter pub get
   ```

4. Configure Firebase for your own environment if necessary.

5. Run the application:

   ```bash
   flutter run
   ```

## Project Structure

The project follows a feature-oriented structure to keep its code organized and easier to maintain.

```text
lib/
├── core/
│   └── theme/
├── models/
├── pages/
│   ├── auth/
│   ├── detail/
│   ├── favorites/
│   ├── home/
│   ├── profile/
│   └── search/
├── providers/
├── services/
│   └── database/
└── widgets/
```

## Project Information

| Item | Details |
|---|---|
| Project Name | KazeScape 2014 |
| Application ID | `dev.appmob.jovan.kazescape_2014` |
| Framework | Flutter |
| Language | Dart |
| Project Type | Mobile Application |
| Developer | Jovantri Immanuel Gulo |

## A Personal Note

This project started as an academic assignment, but I wanted to give it an identity beyond simply fulfilling the requirements.

Music has always been an interesting way to connect with emotions and memories. Through KazeScape, I wanted to create a small application that reflects that idea.

It is still a learning project, and there are certainly things that can be improved. Nevertheless, I hope it can become a small representation of my interest in mobile development, music, and the creativity that inspires me.

And once again, thank you, Fujii Kaze, for your amazing music and discographies. Thank you for being the inspiration behind KazeScape.

---

**Made with Flutter, curiosity, and a little inspiration from Fujii Kaze.**