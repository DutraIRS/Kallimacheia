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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 65, page 35 of the print, 4 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.52)

\paper {
  oddFooterMarkup = \markup \raise #6.87 \with-dimensions #'(0 . 0) #'(-6.87 . 0) \override #'(baseline-skip . 2.49) \column { \fill-line { \line { \hspace #0.20 \bold \fontsize #-2.50 "11038" } "" } \fill-line { \line { \hspace #0.11 \fontsize #-0.73 \line { "+)" "Also practice in" "D♭." } } "" } }
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 35
  print-first-page-number = ##f
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  paper-width = 219.38\mm
  paper-height = 292.82\mm
  top-margin = 9.99\mm
  bottom-margin = 3\mm
  left-margin = 12.61\mm
  right-margin = 11.76\mm
  indent = 14.81\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "65.⁺⁾" \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 3/4 \clef treble \key d \major \once \override Score.MetronomeMark.font-size = #0.83 \once \override Score.MetronomeMark.extra-offset = #'(0.44 . 0.05) \tempo "Allegro." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 69.60) (alignment-distances . (9.08))) \euterpes-bars "34.04 57.72 81.02 104.68" \euterpes-places "12.4 14.4 16.2 18 19.8 21.5 23.6 25.4 27.1 29.1 30.8 32.6 | 36 37.9 39.7 41.4 43.3 45.3 47 48.8 50.6 52.4 54.4 56.3 | 59.2 61.1 62.8 64.7 66.6 68.5 70.2 72.1 73.9 75.7 77.5 79.4 | 82.8 84.7 86.6 88.6 90.2 92.1 93.9 95.8 97.5 99.5 101.3 103.1" d'16-\tweak extra-offset #'(0 . -0.4) -1\mf e'-2 d' e' d' e' d' e' d' e' d' e' |
        fis'-3 g'^4 fis' g' fis' g' fis' g' fis' g' fis' g' |
        e'-2 fis'-3 e' fis' e' fis' e' fis' e' fis' e' fis' |
        g'-4 a'-5 g' a' g' a' g' a' g' a' g' a' |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 90.52) (alignment-distances . (9.15))) \euterpes-bars "35.09 63.44 91.66 111.80" \euterpes-places "9 11.1 13.3 15.5 17.7 20 22.1 24.3 26.6 28.7 30.9 33.1 | 37.4 39.7 41.7 43.9 46.1 48.3 50.5 52.5 54.8 57 59.3 61.3 | 65.6 67.9 70.1 72.2 74.4 76.5 78.7 80.8 83.1 85.3 87.4 89.5 | 94.25 96.46 98.57 100.73 102.89 106.04 109.14" fis'-3-\tweak extra-offset #'(-0.80 . -1.05) _\markup { \fontsize #1.00 \italic "cresc." } g'-4 fis' g' fis' g' fis' g' fis' g' fis' g' |
        a'16-5 d'-1 e' fis' \ottava #1 \set Staff.ottavation = "8" \stemDown g'-\tweak extra-offset #'(0 . -2.4) -1 a' b' cis''-\tweak extra-offset #'(0 . -0.5) -4 \stemNeutral d''-\tweak extra-offset #'(0 . -0.4) -1 e'' fis'' d''-\tweak extra-offset #'(0 . -0.5) -1 |
        e''-2-\tweak extra-offset #'(-0.1 . -0.7) \f fis'' e'' fis'' e'' fis'' e'' fis'' a''-5 g'' fis'' e'' |
        d''-\tweak extra-offset #'(0 . -0.5) -1 fis''-\tweak extra-offset #'(0.1 . -0.2) -3 a''-\tweak extra-offset #'(0.2 . -0.3) -5 fis'' d''8 \ottava #0 r r4 |
        } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 112.96) (alignment-distances . (9.12))) \euterpes-bars "35.96 61.78 86.89 113.41" \euterpes-places "11.9 13.78 15.82 16.58 19.8 21.7 23.8 25.8 27.9 29.9 31.9 33.9 | 38.05 40.1 42 43.9 46 48 50 51.9 54 56.1 57.9 59.8 | 63.7 65.8 67.6 69.5 71.5 73.4 75.2 77.1 79.2 81.2 83.1 85.1 | 88.9 90.9 92.8 94.9 96.9 98.9 100.9 103 104.9 107 108.8 111" b'16-3-\tweak extra-offset #'(-0.4 . -0.4) \f a'^\tweak extra-offset #'(-0.1 . 0.0) -2 b' a' b' a' b' a' b' a' b' a' |
        g'-1 a'-2 g' a' g' a' g' a' g' a' g' a' |
        g'-1 fis'-3 g'-\tweak extra-offset #'(0 . -0.4) -4 fis'-3 g'-4 fis'-3 g'-4 fis'-3 g' fis' g' fis' |
        e'-2 fis'^3 e' fis' e' fis' e' fis' e' fis' e' fis' |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 134.10) (alignment-distances . (9.19))) \euterpes-bars "35.04 63.29 91.06 111.72" \euterpes-places "8.9 11 13.2 15.5 17.7 19.9 22.1 24.3 26.5 28.8 30.8 33 | 37.2 39.5 41.6 43.7 45.9 48.2 50.4 52.4 54.8 57 59.2 61.2 | 65.5 67.8 70.1 72.1 74.3 76.5 78.7 80.9 83.1 85.4 87.5 89.5 | 94.14 96.36 98.58 100.7 102.82 106.21 109" e'-2 d'-\tweak extra-offset #'(0 . -0.6) -1 e' d' e' d' e' d' e' d' e' d' |
        cis'-\tweak extra-offset #'(0 . -0.6) -3 b-\tweak extra-offset #'(0 . -1.4) -2 cis' b cis' b d'-\tweak extra-offset #'(0 . -0.6) -4 cis' e'-5 d' cis' b |
        a b cis'-\tweak extra-offset #'(0 . -0.6) -3 d'-\tweak extra-offset #'(0 . -0.5) -1 e' fis' g' a'-5 e'-2 g'-4 fis' e' |
        d'-\tweak extra-offset #'(-0.1 . -0.7) -1 fis'-\tweak extra-offset #'(0.1 . -0.2) -3 a'-\tweak extra-offset #'(0.1 . 0.0) -5 fis' d'8 r r4 |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' <<
        \new Voice { \voiceOne
          \clef bass \key d \major \repeat volta 2 { d,4 <fis, a,>-. <fis, a,>-. |
          d, <fis, a,>-. <fis, a,>-. |
          cis, <e, a,>-. <e, a,>-. |
          cis, <e, a,>-. <e, a,>-. |
          d, <fis, a,>-. <fis, a,>-. |
          d,4 <fis, a,>-. <fis, a,>-. |
          a,, <g,-\tweak extra-offset #'(-1.5 . -6.2) -1 cis,-\tweak extra-offset #'(-1.4 . -6.7) -3>-. <g, cis,>-. |
          \oneVoice <fis,-\tweak extra-offset #'(-1.5 . -2.9) -1 d,_\tweak extra-offset #'(-1.3 . 3.9) -2>8-. r <fis, d,>-. r r4 |
          } \repeat volta 2 { \voiceOne fis, <d a,>-. <d a,>-. |
          e,-5 <cis a,>-. <cis a,>-. |
          d,-\tweak extra-offset #'(0 . -0.4) -4 <fis, a,>-. <fis, a,>-. |
          cis,-\tweak extra-offset #'(0 . -0.4) -5 <fis, ais,>-. <fis, ais,>-. |
          b,,-\tweak extra-offset #'(0 . -0.5) -4 <fis, d,>-. <fis, d,>-. |
          g,,^\tweak extra-offset #'(0 . -1.3) -5 <d,-\tweak extra-offset #'(0 . -3.6) -1 b,,-\tweak extra-offset #'(0 . -3.3) -3>-. <d, b,,>-. |
          a,,-\tweak extra-offset #'(0 . -1.5) -5 <fis, d,>-. <g,-\tweak extra-offset #'(-1.7 . -4.4) -1 cis,_\tweak extra-offset #'(-1.5 . 2.4) -3 a,,_\tweak extra-offset #'(-1.5 . 2.6) -5>-. |
          \oneVoice <fis,-\tweak extra-offset #'(-1.7 . -3.1) -1 d,>8-. r <fis, d,>-. r r4 |
          }
        }
        \new Voice { \voiceTwo
          \repeat volta 2 { d,2._4 |
          d, |
          cis,_\tweak extra-offset #'(0.5 . -0.4) -5 |
          cis, |
          d, |
          d, |
          a,,_\tweak extra-offset #'(0 . -0.8) -5 |
          s |
          } \repeat volta 2 { fis,_4 |
          e, |
          d, |
          cis, |
          b,, |
          g,, |
          a,,2 a,,4 |
          s2. |
          }
        }
      >>
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
