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

% Carl Czerny, Practical Method for Beginners, Op. 599: No. 85, page 48 of the print, 6 systems.
% The \euterpes-… commands put the bar lines and the notes where the print has them.
#(set-global-staff-size 19.52)

\paper {
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \oddFooterMarkup
  first-page-number = 48
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \fill-line { "" \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string } % printed page number
  evenHeaderMarkup = \markup \fill-line { \if \should-print-page-number \fontsize #1 \bold \fromproperty #'page:page-number-string "" } % printed page number
  paper-width = 219.44\mm
  paper-height = 292.9\mm
  top-margin = 7.68\mm
  bottom-margin = 3\mm
  left-margin = 17.77\mm
  right-margin = 9.99\mm
  indent = 13.71\mm
  short-indent = 0\mm
}

\score {
  <<
    \new PianoStaff \with { instrumentName = \markup \concat { \fontsize #4 "85." \hspace #0.6 } } <<
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
        \time 4/4 \clef treble \key d \major \once \override Score.MetronomeMark.font-size = #0.79 \once \override Score.MetronomeMark.extra-offset = #'(0.15 . 0.37) \tempo "Allegro." \autoBreaksOff \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 0.35) (alignment-distances . (9.71))) \euterpes-bars "57.37 102.68" \euterpes-places "13.4 16 18.7 21.5 24.5 27 30.1 32.8 35.85 37.9 41 43.75 46.6 49.2 52.2 54.9 | 59.2 61.9 64.8 67.1 70.2 72.55 75.8 78.45 81.35 83.95 87 89.75 92.7 95.4 98 100.8" r16 a-\tweak extra-offset #'(0 . -2.8) -1([ fis'-\tweak extra-offset #'(0 . -0.8) -4 a]) r16 a([ e'-\tweak extra-offset #'(0 . -0.7) -3 a]) r16 a([ fis' a]) r16 a([ d'-\tweak extra-offset #'(0 . -0.4) -2 a]) |
        r16 a([ g'-5 a]) r16 a([ fis'-4 a]) r16 a([ g' a]) r16 a([ e'-3 a]) |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 22.44) (alignment-distances . (9.42))) \euterpes-bars "42.37 76.38 110.79" \euterpes-places "9.9 11.6 13.9 15.9 18 19.85 22 23.7 25.8 27.8 29.85 31.9 34.05 36 38.1 40.2 | 44.6 46.4 48.3 50.3 52.55 54.6 56.5 58.5 60.4 62.4 64.6 66.6 68.7 70.7 72.5 74.3 | 78.3 80.2 82.3 84.2 86.2 88.1 90.4 92.4 94.3 96.4 98.5 100.65 102.4 104.65 106.7 108.7" r16 a([ fis' a]) r16 a([ d'-\tweak extra-offset #'(0 . -0.9) -2 a]) r16 cis'-\tweak extra-offset #'(0 . -2.6) -2([ g'-\tweak extra-offset #'(0 . -1.1) -5 cis'-\tweak extra-offset #'(0 . -2.4) -2]) r16 d'-\tweak extra-offset #'(0 . -0.5) -1([ fis'-\tweak extra-offset #'(0 . -0.5) -4 d'-\tweak extra-offset #'(0 . -0.7) -1]) |
        r cis'-\tweak extra-offset #'(0 . -0.5) -3([ e' cis'] a-\tweak extra-offset #'(0 . -3.4) -1[-\tweak extra-offset #'(-0.05 . -0.15) _\markup { \fontsize #0.48 \italic "cresc." } b cis' d'-1] e'[ fis' g'-\tweak extra-offset #'(0 . -1.1) -4 fis'] a'[ g' fis' e']) |
        r16-\tweak extra-offset #'(-0.3 . -0.2) \f fis'-\tweak extra-offset #'(0 . -0.9) -3([ a' fis']) r16 e'-\tweak extra-offset #'(0 . -1.1) -2([ a' e']) r16 d'-\tweak extra-offset #'(0 . -0.6) -1([ g'-4 d']) r16 cis'-\tweak extra-offset #'(0 . -1.5) -2([ fis'-\tweak extra-offset #'(0 . -0.6) -5 cis']) |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 45.67) (alignment-distances . (8.74))) \euterpes-bars "44.27 80.91 109.50" \euterpes-places "9.9 11.95 14.1 16.15 18.45 20.4 22.75 24.8 27.1 29.4 31.55 33.6 35.8 38.15 40.25 42.6 | 46.35 48.3 50.8 52.6 54.9 57 59.2 61.2 63.7 65.7 67.85 70.1 72.3 74.5 76.8 79.1 | 83.15 85.2 87.2 89.6 92.1 94.2 96.4 98.5 100.9 105.6" r16 b-\tweak extra-offset #'(0 . -1.9) -1([ e'-\tweak extra-offset #'(0 . -0.8) -4 b]) r16 a([ d'-\tweak extra-offset #'(0 . -1.0) -5 a]) r16 \stemDown g-\tweak extra-offset #'(0 . -2.6) -1([ cis'-\tweak extra-offset #'(0 . -1.6) -4 g]) r16 fis-\tweak extra-offset #'(0 . -3.5) -2([ d'-\tweak extra-offset #'(0 . -0.6) -5 fis-\tweak extra-offset #'(0 . -3.6) -2]) \stemNeutral |
        \stemUp r16 e_([ g b] e'[ b g e)] r e_([ g a] cis'_\tweak extra-offset #'(0 . 1.6) -4[ a g e)] |
        r d_([ fis a_\tweak extra-offset #'(0 . 0.7) -3] d'[ a fis_2 a_\tweak extra-offset #'(0 . 0.7) -4] d4_1) \stemNeutral r |
        } \break \repeat volta 2 { \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 65.77) (alignment-distances . (10.42))) \euterpes-bars "59.67 110.98" \euterpes-places "12.35 15.35 18.14 21.2 24.1 27.1 29.95 32.9 36.1 39 41.8 44.7 47.6 50.6 53.4 56.3 | 62.1 65.35 68.4 71.4 74.6 77.7 80.6 83.7 86.7 89.6 92.9 95.8 99 101.9 104.8 107.9" r16-\tweak extra-offset #'(-0.7 . -1.6) \p a([ cis' e'-\tweak extra-offset #'(0 . -0.5) -4]) r16 a([ cis' e']) r16 a([ d' fis'-4]) r16 a([ cis' g']) |
        r16 a([ d' fis']) r16 d'([ b' a']) r16 cis'-\tweak extra-offset #'(0 . -1.6) -1([ a'-5 g'-\tweak extra-offset #'(0 . -0.6) -4]) r16 d'-\tweak extra-offset #'(0 . -0.5) -1([ g'-\tweak extra-offset #'(0 . -0.4) -4 fis']) |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 88.27) (alignment-distances . (9.49))) \euterpes-bars "42.56 77.18 111.00" \euterpes-places "10.1 12.1 14.1 16.1 18.35 20.55 22.5 24.45 26.65 28.65 30.75 32.8 35.05 37.05 39 41.1 | 44.35 46.4 48.55 50.35 52.6 54.55 56.8 58.7 60.9 63 65.05 67.15 69.3 71.45 73.45 75.5 | 79.1 81.05 83.15 85.1 87.2 89.2 91.25 93.2 95.65 97.45 99.4 101.45 103.75 105.4 107.65 109.8" r16 e'-\tweak extra-offset #'(0 . -0.6) -4([ cis' a]) r16 e'([ cis' a]) r16 fis'([ d' a]) r16 g'([ cis' a]) |
        r16 fis'([ d' a]) r16 a'-5([ d'-\tweak extra-offset #'(0 . -0.4) -1 a']) r16 g'-5([ cis'-\tweak extra-offset #'(0 . -1.3) -2 g']) r16 e'-3([ cis' e']) |
        r16-\tweak extra-offset #'(1.88 . -1.04) _\markup { \fontsize #0.46 \italic "cresc." } fis'-4([ a fis']) r16 e'-3([ a e']) r16 fis'([ a fis']) r16 d'-\tweak extra-offset #'(0 . -0.4) -3([ a d']) |
        \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 109.76) (alignment-distances . (8.83))) \euterpes-bars "44.18 80.91 109.71" \euterpes-places "10.1 12.2 14.5 16.55 18.8 20.8 23.1 25.4 27.6 29.6 31.8 34 36.25 38.25 40.45 42.6 | 46.45 48.65 51 53.15 55.4 57.5 59.4 61.75 63.95 66.2 68.35 70.35 72.9 74.8 77.15 79.35 | 83.5 85.35 87.7 89.85 92.1 94.25 96.25 98.45 100.75 106" r16 \stemDown b-\tweak extra-offset #'(0 . -2.1) -2([ g-\tweak extra-offset #'(0 . -2.8) -1 b-\tweak extra-offset #'(0 . -2.0) -2]) \stemNeutral r16 d'-\tweak extra-offset #'(0 . -0.7) -3([ b-\tweak extra-offset #'(0 . -2.4) -1 d']) r16 g'-\tweak extra-offset #'(0 . -0.8) -4([ d' g']) r16 b'-5([ g' b']) |
        r16-\tweak extra-offset #'(-0.3 . -0.6) \f a'-4([ fis' a']) r16 g'-4([ e' g']) r16 fis'-3([ d' fis']) r16 e'-4([ cis' e']) |
        r16 d'-\tweak extra-offset #'(0 . -0.4) -1([ a'-5 fis'-4] \stemUp d'_\tweak extra-offset #'(0 . 1.9) -2[ a_\tweak extra-offset #'(0 . 0.8) -1 fis_2 a_\tweak extra-offset #'(0 . 0.7) -4] d4_1) \stemNeutral r |
        }
      }
      \new Staff \with { midiInstrument = "acoustic grand" } \fixed c' {
          \clef bass \key d \major \repeat volta 2 { d8^\tweak extra-offset #'(0 . -0.5) -2 r cis^3 r d^1 r fis^2 r |
          e^1 r dis^2 r e^1 r cis^4 r |
          d!^\tweak extra-offset #'(0 . -0.7) -3 r fis^\tweak extra-offset #'(0 . -0.7) -2 r e^1 r d^\tweak extra-offset #'(0 . -0.4) -2 r |
          a,4^5 r r2 |
          \clef treble d'8^2 r cis'^\tweak extra-offset #'(0 . -1.2) -3 r b^\tweak extra-offset #'(0 . -1.3) -2 r a_\tweak extra-offset #'(0 . 1.1) -3 r |
          g_\tweak extra-offset #'(0 . -0.5) -2 r fis_\tweak extra-offset #'(0 . -0.7) -3 r e_\tweak extra-offset #'(0 . -0.5) -2 r d_\tweak extra-offset #'(0 . -0.7) -3 r |
          \clef bass g,2^\tweak extra-offset #'(0 . -0.7) -2^( a,^\tweak extra-offset #'(0 . -0.7) -1 |
          d,^\tweak extra-offset #'(0 . -1.1) -5) r |
          } \repeat volta 2 { a,8^\tweak extra-offset #'(0 . -0.7) -5 r g^1 r fis^2 r e^3 r |
          d^4 r fis^2 r e^1 r d^2 r |
          a,^\tweak extra-offset #'(0 . -0.8) -1 r g,^\tweak extra-offset #'(0 . -0.8) -2 r fis,^\tweak extra-offset #'(0 . -0.8) -3 r e,^\tweak extra-offset #'(0 . -1.7) -4 r |
          d,^\tweak extra-offset #'(0 . -1.5) -5 r fis,^\tweak extra-offset #'(0 . -0.6) -2 r e,^\tweak extra-offset #'(0 . -1.1) -1 r a,,_5 r |
          d,^\tweak extra-offset #'(0 . -1.3) -2 r cis,^\tweak extra-offset #'(0 . -0.4) -3 r d,^\tweak extra-offset #'(0 . -1.3) -1 r fis,^2 r |
          g,^\tweak extra-offset #'(0 . -0.8) -1 r d,^\tweak extra-offset #'(0 . -1.9) -2 r b,,_\tweak extra-offset #'(0 . -0.5) -4 r g,,_\tweak extra-offset #'(0 . -0.5) -5 r |
          a,, r a, r a,, r a, r |
          d,2^\tweak extra-offset #'(0 . -1.4) -1^( d,,4) r |
          }
        }
    >>
  >>
  \layout { \context { \Score \omit BarNumber } }
  \midi { }
}
