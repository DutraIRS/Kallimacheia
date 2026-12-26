\version "2.26.0"

% euterpes-commands: begin
euterpes-bars =
#(define-void-function (edges) (string?)
   "Euterpes' own: where the bar lines of the line beginning here stand, in staff spaces from its left end. LilyPond does nothing."
   #t)
euterpes-places =
#(define-void-function (places) (string?)
   "Euterpes' own: where the notes of the line beginning here stand, bar by bar, in staff spaces from its left end. LilyPond does nothing."
   #t)
% euterpes-commands: end

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 66, page 36 of the print, 4 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.01)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 36
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.5\mm
  paper-height = 292.98\mm
  top-margin = 6.52\mm
  bottom-margin = 3\mm
  left-margin = 12.87\mm
  right-margin = 14.31\mm
  indent = 11.94\mm
  short-indent = 0\mm
  top-markup-spacing.basic-distance = #1.4
}

\header {
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "66." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
          \time 3/4 \clef treble \key a \major \once \override Score.MetronomeMark.font-size = #1.15 \once \override Score.MetronomeMark.extra-offset = #'(0.20 . 2.63) \tempo "Allegro vivace." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 4.18) (alignment-distances . (11.29))) \euterpes-bars "37.92 61.71 85.53 107.88" \euterpes-places "13.93 15.89 17.89 18.65 21.82 22.61 24.87 26.97 30.41 32.27 32.97 36.15 | 39.97 42.03 44.14 46.2 48.26 50.12 51.88 53.94 56.19 59.51 | 63.66 65.41 67.31 69.21 71.21 73.23 73.68 76.7 78.58 79.37 81.17 84.28 | 87.26 89.14 91.01 93.03 95 96.82 98.69 100.75 102.57 105.73" \once \override DynamicLineSpanner.Y-offset = #-5.6 cis'16-\tweak extra-offset #'(0 . -0.9) -3(-\tweak extra-offset #'(-0.2 . 0.5) \p a b cis' d'-\tweak extra-offset #'(0 . -1.4) -1 e' fis' gis' a'-\tweak extra-offset #'(0 . -0.7) -1 b' cis'' a' |
          b'-\tweak extra-offset #'(0 . -1.0) -2 cis'' b' cis'' d''-4 cis'' b' a'-\tweak extra-offset #'(0 . -1.2) -1 gis'8^2) r |
          d'16-\tweak extra-offset #'(0 . -0.5) -4( b-\tweak extra-offset #'(0 . -2.1) -2 cis'-\tweak extra-offset #'(0 . -2.3) -3 d'^\tweak extra-offset #'(0 . -0.4) -1 e' fis' gis'-\tweak extra-offset #'(0 . -1.6) -4 a'-\tweak extra-offset #'(0 . -1.0) -1 b' cis'' d''-4 b' |
          cis''-\tweak extra-offset #'(0 . -0.9) -3 d'' cis'' d'' e''-5 d'' cis'' b' a'8) r |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 29.89) (alignment-distances . (10.44))) \euterpes-bars "36.15 63.03 89.54 113.30" \euterpes-places "11.61 13.59 16.00 17.98 20.03 22.02 24.14 26.47 28.60 30.72 32.77 35.04 | 38.51 40.70 42.75 44.80 46.93 48.98 50.89 52.94 55.00 57.12 59.24 61.36 | 65.04 67.03 69.01 71.27 73.32 75.45 77.64 79.69 81.89 84.29 86.28 88.40 | 91.41 93.72 95.84 97.88 99.86 101.98 104.04 106.11 108.29 112.04" \ottava #1 \set Staff.ottavation = "8" a'16^\tweak extra-offset #'(0 . -1.9) -1( b' cis''-\tweak extra-offset #'(0 . -0.7) -3 d''-\tweak extra-offset #'(0 . -0.1) -1 e'' fis'' gis'' a''^1 b'' cis''' d''' e'''-\tweak extra-offset #'(0 . 0.0) -5 |
          d''' cis''' b'' a''-\tweak extra-offset #'(0 . 0.1) -1 gis''^4 fis'' e'' d'' \stemDown cis''-\tweak extra-offset #'(0 . -1.0) -3 b' a' gis'-\tweak extra-offset #'(0 . -2.3) -4 \stemNeutral \ottava #0 |
          fis'^3 e' d' cis'-\tweak extra-offset #'(0 . -1.1) -3 b a gis-\tweak extra-offset #'(0 . -6.7) -3 fis e-\tweak extra-offset #'(-0.5 . -8.5) -1 d'-\tweak extra-offset #'(0 . -5.9) -5 cis'-\tweak extra-offset #'(0 . -6.2) -3 b-\tweak extra-offset #'(0 . -7.0) -2 |
          a-\tweak extra-offset #'(0 . -2.1) -\tweak extra-offset #'(0 . -0.4) -1 b cis'-\tweak extra-offset #'(0 . -1.2) -3 d'^1 e' fis' gis' a' a8) r |
          } \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 57.04) (alignment-distances . (10.40))) \euterpes-bars "36.49 62.95 87.89 114.59" \euterpes-places "11.33 13.95 15.97 18.02 20.14 22.11 24.38 26.36 28.62 30.79 32.96 34.83 | 38.58 40.71 42.75 44.69 46.7 48.84 50.9 53.09 54.88 57.27 59.47 61.44 | 65.14 66.91 69.02 70.83 72.9 74.76 76.72 78.77 80.54 82.45 84.39 86.36 | 89.9 91.95 94.33 96.31 98.34 100.35 102.38 104.05 106.24 108.04 110.23 112.48" \stemUp \stemDown b'16-\tweak extra-offset #'(0.5 . 0.6) -5( e' a'-\tweak extra-offset #'(0 . 0.4) -4 \stemNeutral e' \stemNeutral gis'-3 e' a' e' b' e' gis'-3 e' |
          a'-\tweak extra-offset #'(0 . -1.3) -5 b gis'-4 b fis'-3 b gis' b a' b fis' b) |
          a'16-5( b gis' b fis' b gis' b a' b fis' b |
          gis'-4 b fis'-3 b e'-2 b fis' b gis' b e' b) |
          \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 81.75) (alignment-distances . (10.52))) \euterpes-bars "36.92 64.62 94.05 114.24" \euterpes-places "11.6 13.6 15.84 18.02 20.32 22.43 24.7 26.65 28.75 30.74 33.09 35.37 | 38.82 41.3 43.27 45.41 47.78 49.65 51.82 54.01 56.46 58.93 60.94 62.96 | 66.56 68.79 72.77 75.04 77.25 79.41 81.42 83.52 85.83 87.89 90.15 92.16 | 95.97 99.34 102.65 105.9 108.65 112.5" \stemDown gis'-\tweak extra-offset #'(0 . 0.5) -4( b fis'-\tweak extra-offset #'(0 . -1.2) -3 b e'-\tweak extra-offset #'(0 . 0.0) -2 b fis' b gis' b e' b |
          cis'-\tweak extra-offset #'(0 . -0.5) -2 fis'^\tweak extra-offset #'(0 . 0.0) -4 cis'-\tweak extra-offset #'(0 . -1.1) -1 fis'-\tweak extra-offset #'(0 . 0.1) -3 a'^\tweak extra-offset #'(0 . -1.1) -5 fis'-\tweak extra-offset #'(0 . 0) -3 a' fis' cis'-\tweak extra-offset #'(0 . -1.1) -1 fis'-\tweak extra-offset #'(0 . 0.0) -4 cis'-\tweak extra-offset #'(0 . -0.5) -2 fis' \stemNeutral |
          b-\tweak extra-offset #'(0 . -1.3) -1 cis' dis' e'-\tweak extra-offset #'(0 . -0.1) -1 fis' gis' a' b'-\tweak extra-offset #'(0 . -0.3) -5 fis'-\tweak extra-offset #'(0 . -0.3) -2 a'-\tweak extra-offset #'(0 . -0.5) -4 gis' fis' |
          e'8-\tweak extra-offset #'(0 . -0.1) -1-.) e'-\tweak extra-offset #'(0 . -0.7) -2([ gis'-\tweak extra-offset #'(0 . -0.3) -4 fis' e' d'!)] |
          \bar "||"
        }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice { \voiceOne
          \clef bass \key a \major \repeat volta 2 { a,4 <e cis>-. <e cis>-. |
          e, <gis, d b,>-. <gis, d b,>-. |
          e, <gis, d b,>-. <gis, d b,>-. |
          a, <e cis>-. <e cis>-. |
          cis,^4 <e, a,>-. <e, a,>-. |
          d,-\tweak extra-offset #'(0 . 0.0) -5 <fis, b,>-. <fis, b,> |
          e, <gis,-\tweak extra-offset #'(-1.5 . -6.0) -3 d-\tweak extra-offset #'(-1.5 . -5.4) -1>-. <gis, d>-. |
          \oneVoice <cis-\tweak extra-offset #'(0 . -7.2) -1 a,-\tweak extra-offset #'(0 . -0.5) -2>-\tweak extra-offset #'(0 . 0.4) \staccato r r-\tweak extra-offset #'(-0.50 . -11.46) ^\markup { \fontsize #0.49 \italic \bold "Fine." } |
          } \voiceOne e, <gis, b,>-\tweak extra-offset #'(0 . 0.5) \staccato <gis, b,>-. |
          b,, <dis, a,>-. <dis, a,>-. |
          b,, <dis, a,>-. <dis, a,>-. |
          e, <gis, b,> <gis, b,>-. |
          e, <gis, b,>-. <gis, b,>-. |
          a,,-\tweak extra-offset #'(0.6 . -0.4) -5 <fis,-\tweak extra-offset #'(0 . 0.1) -1 cis,-\tweak extra-offset #'(0 . 0.3) -3> <fis, cis,>-. |
          b,, <gis, e,>-\tweak extra-offset #'(0 . 0.6) \staccato <dis, a,>-\tweak extra-offset #'(0 . 0.5) \staccato |
          \oneVoice <gis,_\tweak extra-offset #'(0 . 1.0) -1 e,-\tweak extra-offset #'(0 . -7.2) -2>-\tweak extra-offset #'(0 . 0.4) \staccato-\tweak extra-offset #'(1.85 . 1.0) _\markup { \fontsize #1.50 \italic \bold "D. C. al Fine." } r r |
        }
        \new Voice { \voiceTwo
          \repeat volta 2 { a,2.-\tweak extra-offset #'(0 . 1.0) -4 |
          e, |
          e, |
          a, |
          cis, |
          d, |
          e,-\tweak extra-offset #'(-0.1 . -0.2) -5 |
          s2. |
          } e,_\tweak extra-offset #'(0.6 . 0.2) -4 |
          b,,-\tweak extra-offset #'(0.5 . -1.3) -5 |
          b,, |
          e,2.-\tweak extra-offset #'(0.9 . -0.5) -4 |
          e, |
          a,, |
          b,,2 b,,4 |
          s2. |
        }
      >>
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
