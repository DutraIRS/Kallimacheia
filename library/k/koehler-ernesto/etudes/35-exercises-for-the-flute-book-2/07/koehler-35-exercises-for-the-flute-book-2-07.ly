\version "2.26.0"

% Ernesto Koehler, 35 Exercises for the Flute, Op. 33, Book II, No. 7 (Carl Fischer, 1905), printed page 10 to 11.
% Places are the scan's: \euterpes-bars and \euterpes-places are Euterpes' own and LilyPond passes over them.
% euterpes-commands: begin
euterpes-bars =
#(define-void-function (edges) (string?)
   "Euterpes' own: where the bar lines of the line beginning here stand, in staff spaces from its left end. LilyPond does nothing."
   #t)
euterpes-places =
#(define-void-function (places) (string?)
   "Euterpes' own: where the notes of the line beginning here stand, bar by bar, in staff spaces from its left end. LilyPond does nothing."
   #t)
euterpes-slur-on =
#(define-void-function (side) (string?)
   "Euterpes' own: up or down, the side of the notes at which a slur of the line before goes on here. LilyPond does nothing."
   #t)
% euterpes-commands: end

#(set-global-staff-size 17.80)

\paper {
  paper-width = 215.90\mm
  paper-height = 279.40\mm
  left-margin = 9.14\mm
  right-margin = 9.14\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 10.09\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 10
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #0.4 \lower #5.7 \bold \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \null
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #5.7 \bold \fromproperty #'page:page-number-string \hspace #0.2 } } % printed page number
  oddFooterMarkup = \markup \null
}

\header {
  tagline = ##f
}

\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #6.5 "7." } \fixed c' {
  \autoBreaksOff
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 13.80)) \euterpes-bars "28.98 46.76 65.82 83.09 101.97 120.09" \euterpes-places "11.49 14.78 17.64 20.49 23.34 26.56 | 30.81 33.66 36.37 39.81 42.88 | 48.22 51.15 54.15 57.15 59.93 63.15 | 67.4 70.1 73.4 76.18 78.96 | 85.25 88.03 90.89 93.81 96.59 99.67 | 103.33 107.5 109.84 112.55 116.43"
  \override BreathingSign.text = \markup \fontsize #0.6 ")" \time 3/8 \clef treble \key d \major \once \override Score.MetronomeMark.extra-offset = #'(-0.0 . 1.3) \once \override Score.MetronomeMark.font-size = #2 \tempo "Allegretto." \once \override Beam.positions = #'(-0.9 . -2.3) d''16-\tweak extra-offset #'(1.6 . 0.6) _\markup { \fontsize #-0.4 \italic \bold "e ben staccato." }^.-\tweak extra-offset #'(0.2 . -0.8) \p a'^. fis'^. d'^. a'^. fis'( |
  b')[ g'^. d'^. b]^. g8 \once \override BreathingSign.extra-offset = #'(0.47 . 0.67) \breathe |
  \once \override Beam.positions = #'(-2.8 . -4.0) g'16^. e'^. cis'^. a-. e'^. cis'( |
  \once \override Beam.positions = #'(-2.7 . -4.6) fis')[ d'^. a^. fis]^. d8 \once \override BreathingSign.extra-offset = #'(0.47 . 0.59) \breathe |
  \once \override Beam.positions = #'(-1.2 . -2.3) d''16^. b'^. fis'^. d'^. b'^. fis'( |
  cis'')[ ais'!^. fis'^. cis']^. ais8 |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 28.24)) \euterpes-bars "32.69 49.63 70.45 91.01 110.33 126.36" \euterpes-places "12.09 16.41 19.85 22.92 26.21 30.38 | 34.41 39.24 41.73 45.02 47.43 | 51.09 54.53 57.75 61.34 64.48 67.85 | 72.17 75.46 78.83 82.19 85.34 | 91.63 94.49 98 101.15 104 106.78 | 111.03 113.73 116.95 119.95 122.81"
  gis16[-\tweak extra-offset #'(1.2 . -0.8) _\markup { \fontsize #-1 \italic \bold "rall." } ais b cis'] \once \override Beam.positions = #'(-3.5 . -3.8) d'16.[ cis'32] |
  fis4~^( \once \override Beam.positions = #'(3.0 . 3.8) fis32 g gis a |
  \once \override Beam.positions = #'(-1.1 . -2.4) d''16)-\tweak extra-offset #'(0.4 . -0.1) ^\markup { \italic "a tempo." } a' fis' d' a' fis'( |
  b')[ g' d' b] g8 |
  \once \override Beam.positions = #'(-2.0 . -4.3) g'16 e' cis' a e' cis'( |
  \once \override Beam.positions = #'(-2.1 . -4.4) fis')[ d' a fis] d8 |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 44.73)) \euterpes-bars "27.62 44.38 65.24 84.37 105.6 125.98" \euterpes-places "10.24 13.54 16.47 19.32 22.32 25.32 | 29.49 32.34 35.34 38.2 41.05 | 46.18 49.54 52.54 55.47 59.27 62.86 | 67.18 71.31 74.5 78.23 81.3 | 86.94 90.37 93.45 96.67 99.6 102.82 | 107.5 110.65 113.86 117.08 120.16 123.23"
  \once \override Beam.positions = #'(-1.1 . -2.5) d''16 b' fis' d' b' fis'( |
  \once \override Beam.positions = #'(0.1 . -1.2) fis'')[ d'' b' fis'] d'8 |
  \once \override Beam.positions = #'(4.6 . 4.0) e'16 e( fis) d'_\markup { \fontsize #-1 \italic \bold "rall." } gis cis' |
  a8 r16 a gis a |
  \once \override Beam.positions = #'(-3.6 . -3.6) g'!-\tweak extra-offset #'(0 . 1) ^\markup { \italic "a tempo." } a( b) g' cis' g' |
  \once \override Beam.positions = #'(-2.4 . -4.5) fis'([\prall d') a fis] \once \override Beam.positions = #'(2.4 . 3.2) d[ b] |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 60.17)) \euterpes-bars "25.32 40.54 56.57 73.1 90.52 108.08 126.34" \euterpes-places "10.32 12.73 15.37 17.71 21.08 23.49 | 26.78 28.98 31.47 33.95 36.22 38.49 | 42.08 44.64 46.83 48.81 52.25 54.74 | 58.1 61.4 63.59 66.08 68.71 71.06 | 74.71 77.28 79.76 82.4 85.69 88.11 | 91.84 95.06 97.55 100.03 102.45 105.82 | 109.84 113.35 115.84 118.33 120.89 124.11"
  \once \override Beam.positions = #'(-3.2 . -3.1) a' b( cis') a' dis' a' |
  \once \override Beam.positions = #'(-2.7 . -4.4) g'([\prall e') b g] \once \override Beam.positions = #'(-5.2 . -4.4) e[ \once \override BreathingSign.extra-offset = #'(-1.29 . 1.01) \breathe b'(] |
  e'')-\tweak extra-offset #'(-0.53 . 0) \f d''^. cis''^. b'^. ais'^. b'^. |
  cis'' eis( fis) g^. fis^. cis''( |
  e'') d''^. cis''^. b'^. ais'^. b'^. |
  cis'' eis( fis) g^. fis^. ais'( |
  \once \override Beam.positions = #'(-4.6 . -4.8) cis'') eis( fis) g^. fis^. ais'( |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 74.26)) \euterpes-bars "26.49 43.98 60.59 78.12 94.44 111.01 126.31" \euterpes-places "10.24 13.9 16.32 18.66 21.37 24.51 | 27.95 31.17 33.66 36.15 38.64 42.15 | 45.37 47.93 50.27 53.86 56.27 58.62 | 63.45 65.64 68.13 70.47 73.03 76.25 | 79.91 82.33 84.81 87.52 89.86 92.35 | 96.23 98.86 101.35 103.99 106.4 108.82 | 112.33 115.4 117.96 120.6 123.23"
  cis'') eis( fis) g fis ais'( |
  \stemUp \once \override Beam.positions = #'(6.9 . 3.3) cis'')[ \once \override BreathingSign.text = \markup \fontsize #0.6 "’" \once \override BreathingSign.extra-offset = #'(0.60 . -0.44) \breathe eis( fis) g fis eis!] \stemNeutral |
  \once \override Beam.positions = #'(2.1 . 2.3) fis g fis eis fis g |
  \once \override Beam.positions = #'(-4.6 . -2.8) gis a b cis' d' dis'-\tweak extra-offset #'(0 . -0.5) _\markup { \italic "allargando." } |
  \once \override Beam.positions = #'(-2.1 . -0.3) e'[ fis' g' a' b' \once \override BreathingSign.extra-offset = #'(-0.69 . 1.50) \breathe cis''(] |
  \once \override Beam.positions = #'(-0.8 . -2.3) d'')-\tweak extra-offset #'(0 . -1.3) _\markup { \italic "a tempo." } a'^. fis'^. d'^. a' fis'( |
  \once \override Beam.positions = #'(-1.3 . -3.1) b')[ g' d' b] g8 |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 89.89)) \euterpes-bars "26.89 43.76 62.42 82.76 104.28 126.01" \euterpes-places "10.1 13.1 15.81 18.81 21.66 24.59 | 28.54 31.32 34.17 36.81 39.81 | 45.74 48.66 51.44 54.37 57.01 59.79 | 64.98 68.49 71.2 74.93 77.57 80.57 | 85.33 88.84 92.42 96.01 98.72 101.79 | 107.06 109.84 112.77 116.87 119.65 123.6"
  \once \override Beam.positions = #'(-2.3 . -3.9) g'16 e' cis' a e' cis'( |
  \once \override Beam.positions = #'(-2.9 . -4.7) fis')[ d' a fis] d8 |
  \once \override Beam.positions = #'(-0.9 . -2.2) d''16 a' fis' d' d'' a' |
  \once \override Beam.positions = #'(-0.9 . -2.2) \once \override TextSpanner.bound-details.left.text = \markup { \italic \bold \fontsize #-0.4 "incalzando." \hspace #4.10 } \once \override TextSpanner.dash-period = #6.42 \once \override TextSpanner.dash-fraction = #0.148 \once \override TextSpanner.thickness = #2.4 \once \override TextSpanner.bound-details.right.padding = #-3.03 \once \override TextSpanner.bound-details.left.stencil-align-dir-y = #DOWN \once \override TextSpanner.direction = #DOWN \once \override TextSpanner.extra-offset = #'(-2.10 . -0.10) es''\startTextSpan bes' g' es' es'' bes' |
  \once \override Beam.positions = #'(-0.9 . -2.3) e''! b'! gis' e'! e'' b' |
  \once \override Beam.positions = #'(-0.2 . -1.3) f'' d'' b' f' d'' gis'\stopTextSpan |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 104.16)) \euterpes-bars "28.61 49.07 68.64 82.03 103.29 125.5" \euterpes-places "9.81 13.32 16.25 19.25 22.47 25.98 | 30.22 33.52 36.52 39.81 42.96 46.1 | 50.42 53.93 56.93 59.86 63.01 66.08 | 70.47 73.68 77.79 | 88.98 93.45 96.67 100.84 | 104.94 109.33 112.4 115.99 119.43 123.38"
  a'( a'') g'' fis'' e'' d'' |
  \once \override Beam.positions = #'(-0.8 . -2.3) cis'' b' a' g' e' a' |
  \once \override Beam.positions = #'(-4.7 . -3.0) d'\< fis a d' fis'\! a' |
  d''8 r\fermata-\tweak extra-offset #'(1.8 . 0.5) \f d' |
  \key g \major \time 3/8 \bar "||" \once \override Beam.positions = #'(-3.0 . -3.4) b'8.-\tweak extra-offset #'(-2.9 . 0.9) ^\markup { \fontsize #2 \bold "L’istesso tempo." }-\tweak extra-offset #'(-1.30 . 0.20) _\markup { \italic "espressivo." } b16( c' cis'!) |
  \once \override Beam.positions = #'(-3.0 . -1.8) d'( cis'! d' fis' a'16. g'32) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 118.87)) \euterpes-bars "25.14 49.98 66.63 85.29 104.06 125.57" \euterpes-places "8.78 14.12 17.56 22.17 | 26.71 31.1 34.76 39.3 43.03 47.57 | 51.66 56.57 60.08 63.88 | 69.08 74.5 78.01 81.67 | 88.11 93.16 97.62 101.35 | 106.99 110.13 113.21 116.28 119.87 122.87"
  \once \override Beam.positions = #'(-2.8 . -3.5) g'8. b16( c' cis' |
  \once \override Beam.positions = #'(-3.3 . -2.9) d' cis' d' dis' fis'16. e'32) |
  \stemUp \once \override Beam.positions = #'(4.7 . 3.8) e'8.[ \once \override BreathingSign.extra-offset = #'(1.21 . 3.20) \breathe fis16_( a c'] \stemNeutral |
  \stemUp \once \override Beam.positions = #'(4.8 . 3.8) es'8.) fis16^( a c' |
  \stemNeutral \once \override Beam.positions = #'(-2.1 . -3.1) e'!8.) d'16( cis'-\tweak extra-offset #'(-0.8 . 0) _\markup { \fontsize #-1 \italic \bold "rall." } d' |
  \once \override Beam.positions = #'(-3.0 . -0.9) cis' d' e' fis' g' a' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.85)) \euterpes-bars "24.95 48.99 66.34 90.3 107.28 125.72" \euterpes-places "8.78 13.76 17.12 22.03 | 26.93 31.47 35.27 38.78 42.15 46.54 | 50.64 55.47 58.98 63.15 | 68.13 72.59 76.18 80.5 83.79 88.25 | 91.98 96.96 100.84 104.06 | 109.99 115.26 118.69 122.35"
  \once \override Beam.positions = #'(-2.9 . -3.2) b'8.)-\tweak extra-offset #'(-1.2 . -0.1) ^\markup { \fontsize #1 \italic "a tempo." }[ \once \override BreathingSign.extra-offset = #'(1.56 . 0.83) \breathe b16( c' cis'] |
  \once \override Beam.positions = #'(-3.4 . -2.0) d' cis' d' fis' a'16. g'32 |
  \once \override Beam.positions = #'(-3.0 . -3.4) g'8.) b16( c' cis' |
  \once \override Beam.positions = #'(-3.1 . -2.8) d' cis' d' dis' fis'16. e'32 |
  \stemUp \once \override Beam.positions = #'(4.8 . 3.7) e'8.)[ \once \override BreathingSign.extra-offset = #'(1.80 . 3.20) \breathe fis16_( a c'] \stemNeutral |
  \stemUp \once \override Beam.positions = #'(4.6 . 3.8) es'8.) fis16_( a c' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 148.52)) \euterpes-bars "30.1 44.37 61.64 84.29 102.18 125.41" \euterpes-places "9.97 13.27 17.37 20.8 23.95 27.32 | 31.78 36.72 40.86 | 45.9 51.32 54.61 58.93 | 63.39 67.64 70.86 74 77.52 81.62 | 86.3 91.49 94.86 99.4 | 103.79 108.47 111.76 116.08 119.38 123.25"
  \euterpes-slur-on "up" \stemNeutral \once \override Beam.positions = #'(-2.7 . -4.1) e'! d' cis' d' a b |
  g8) r-\tweak extra-offset #'(2.04 . 0) \p d' |
  \once \override Beam.positions = #'(-2.8 . -3.2) b'8. b16( c' cis' |
  \once \override Beam.positions = #'(-2.3 . -2.1) d' cis' d' fis' a'16. g'32) |
  \once \override Beam.positions = #'(-2.8 . -3.3) g'8. b16( c' cis' |
  \once \override Beam.positions = #'(-3.2 . -2.9) d' cis' d' dis' fis'16. e'32) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 159.55)) \euterpes-bars "24.3 44.78 62.31 85.91 102.89 124.99" \euterpes-places "8.27 13.98 17.42 21.15 | 26.71 32.05 35.49 39.52 | 45.44 50.71 55.4 59.2 | 65.13 68.79 72.23 75.74 79.25 82.76 | 87.45 92.28 95.72 100.18 | 104.42 108.82 112.04 115.47 118.69 122.87"
  \stemUp \once \override Beam.positions = #'(5.1 . 3.8) e'8. fis16_( a c' |
  \once \override Beam.positions = #'(5.0 . 3.8) es'8.) fis16^( a c' |
  \stemNeutral \once \override Beam.positions = #'(-2.2 . -3.3) e'!8.) d'16(-\tweak extra-offset #'(2.6 . -1) _\markup { \fontsize #-1 \italic \bold "rall." } cis' d' |
  \once \override Beam.positions = #'(-3.2 . -0.9) cis' d' e' fis' g' a') |
  \once \override Beam.positions = #'(-3.0 . -3.4) b'8.-\tweak extra-offset #'(0 . 1.2) ^\markup { \italic "a tempo." } b16( c' cis' |
  \once \override Beam.positions = #'(-3.2 . -1.9) d' cis' d' fis' a'16. g'32) |
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 14.56)) \euterpes-bars "25.72 48.84 65.21 82.3 106.08 120.39" \euterpes-places "9.54 15.19 18.86 22.82 | 27.67 31.56 35.01 39.04 42.64 46.82 | 50.78 55.33 58.78 62.23 | 67.88 72.51 75.59 79.41 | 85.35 88.8 93.13 96.43 100.17 103.4 | 108.69 112.83 116.98"
  \once \override Beam.positions = #'(-2.8 . -3.3) g'8. b16( c' cis' |
  \once \override Beam.positions = #'(-3.1 . -3.0) d' cis' d' dis' fis'16. e'32) |
  \stemUp \once \override Beam.positions = #'(5.3 . 4.3) e'8. fis16_( a c' |
  \once \override Beam.positions = #'(4.9 . 3.8) es'8.) fis16^( a c' |
  \stemNeutral \once \override Beam.positions = #'(-2.9 . -4.9) e'! d' cis' d' a b |
  g8) r\fermata d' |
  \key d \major \bar "||"
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 27.96)) \euterpes-bars "29.13 47.34 66.97 85.5 105.64 125.79" \euterpes-places "10.79 13.87 17.03 20.62 23.7 26.57 | 30.68 33.61 36.55 39.48 43.01 | 49.02 51.81 54.97 58.2 60.99 64.21 | 68.69 71.92 74.64 77.79 81.09 | 87.18 90.12 93.06 96.65 99.95 102.74 | 107.37 111.33 113.97 117.42 121.6"
  \once \override Beam.positions = #'(-1.1 . -2.4) d''16-\tweak extra-offset #'(0.1 . 0.4) ^\markup { \fontsize #2 \bold "Tempo I." } a'^. fis'^. d'^. a'^. fis'( |
  \once \override Beam.positions = #'(-1.9 . -3.2) b')[ g'^. d'^. b]^. g8 |
  \once \override Beam.positions = #'(-3.2 . -4.4) g'16 e' cis' a e' cis'( |
  \once \override Beam.positions = #'(-3.4 . -5.2) fis')[ d' a fis] d8 |
  \once \override Beam.positions = #'(-1.1 . -2.5) d''16 b' fis' d' b' fis'( |
  cis'')[ ais' fis' cis'] ais8 |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 41.92)) \euterpes-bars "32.47 50.12 71.44 88.87 108.1 126.08" \euterpes-places "12.11 16.22 19.74 22.6 25.61 30.24 | 34.2 38.68 41.46 45.43 48.07 | 52.11 55.48 58.86 62.01 65.76 68.91 | 73.24 75.96 78.89 81.9 85.13 | 90.63 93.64 96.51 99.66 102.89 105.75 | 109.79 112.72 115.66 118.89 122.12"
  \once \override Beam.positions = #'(-4.9 . -3.7) gis16-\tweak extra-offset #'(0.5 . 0.4) ^\markup { \fontsize #-0.6 \italic \bold "rall." } ais b cis' d'16. cis'32 |
  fis4~^( \once \override Beam.positions = #'(2.7 . 3.9) fis32 g gis a |
  \once \override Beam.positions = #'(-1.1 . -2.3) d''16)-\tweak extra-offset #'(0.4 . -0.1) ^\markup { \fontsize #1 \italic "a tempo." } a' fis' d' a' fis'( |
  \once \override Beam.positions = #'(-1.9 . -3.6) b')[ g' d' b] g8 |
  \once \override Beam.positions = #'(-3.0 . -4.4) g'16 e' cis' a e' cis'( |
  \once \override Beam.positions = #'(-3.2 . -5.3) fis')[ d' a fis] d8 |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 57.96)) \euterpes-bars "29.54 47.23 68.65 87.59 107.29 126.3" \euterpes-places "11.23 13.8 16.95 19.96 23.26 26.86 | 30.97 34.2 36.99 40.44 43.45 | 49.02 52.03 55.19 58.56 62.82 65.9 | 70.45 74.97 78.23 81.46 84.69 | 89.97 92.91 95.84 98.85 101.79 105.09 | 108.91 111.77 114.63 117.42 120.36 123.37"
  \once \override Beam.positions = #'(-1.9 . -2.3) d''16 b' fis' d' b' fis'( |
  \once \override Beam.positions = #'(0.0 . -1.3) fis'')[ d'' b' fis'] d'8 |
  \once \override Beam.positions = #'(4.2 . 3.9) e'16-\tweak extra-offset #'(2.9 . 0.1) ^\markup { \fontsize #-0.4 \italic \bold "rall." } e( fis) d' gis cis' |
  a8 r16 a gis a |
  \once \override Beam.positions = #'(-3.9 . -3.9) g'!-\tweak extra-offset #'(0 . 1.7) ^\markup { \italic "a tempo." } a( b) g' cis' g' |
  \once \override Beam.positions = #'(-3.4 . -5.3) fis'([\prall d') a fis] \once \override Beam.positions = #'(3.0 . 3.5) d[ b] |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 72.70)) \euterpes-bars "28.99 48.22 67.08 86.45 106.05 126.34" \euterpes-places "11.3 14.16 16.81 19.89 23.92 26.64 | 31.04 34.05 37.28 40 43.15 45.94 | 50.05 52.55 55.55 58.2 61.87 64.87 | 69.06 72.95 75.81 78.38 81.46 84.1 | 88.51 91.07 93.79 96.8 100.61 103.62 | 107.88 111.62 114.19 116.98 119.7 123.66"
  \once \override Beam.positions = #'(-3.1 . -3.0) a' b( cis') a' dis' a' |
  \once \override Beam.positions = #'(-3.1 . -5.0) g'([\prall e') b g] \once \override Beam.positions = #'(-6.1 . -4.9) e[ \once \override BreathingSign.extra-offset = #'(-0.99 . 0.65) \breathe b'(] |
  e'')-\tweak extra-offset #'(-0.5 . 0.4) \f d'' cis'' b' ais' b' |
  \once \override Beam.positions = #'(-5.1 . -5.4) cis'' eis( fis) g fis cis''( |
  e'') d'' cis'' b' ais' b' |
  \once \override Beam.positions = #'(-5.2 . -5.1) cis''[ eis( fis) g^. fis^. \once \override BreathingSign.extra-offset = #'(-0.55 . 1.10) \breathe ais'(] |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 83.60)) \euterpes-bars "29.21 49.43 69.17 87.26 107.73 126.19" \euterpes-places "11.08 14.75 17.47 20.4 23.19 26.86 | 31.26 34.86 37.5 40.58 43.37 47.19 | 50.71 54.82 57.24 60.03 62.67 66.56 | 70.38 73.09 75.74 79.48 82.05 85.06 | 90.12 93.2 96.06 98.56 101.42 105.39 | 109.42 111.99 115.15 118.08 120.94 123.81"
  cis'') eis( fis) g^. fis^. ais'( |
  \once \override Beam.positions = #'(-5.3 . -5.2) cis'') eis( fis) g fis ais'( |
  \stemUp \once \override Beam.positions = #'(7.8 . 3.5) cis'')[ \once \override BreathingSign.text = \markup \fontsize #0.6 "’" \once \override BreathingSign.extra-offset = #'(1.42 . 5.76) \breathe eis( fis) g_. fis_. eis!_.] \stemNeutral |
  \once \override Beam.positions = #'(2.2 . 2.2) fis g fis eis fis g |
  \once \override Beam.positions = #'(-5.1 . -3.0) gis-\tweak extra-offset #'(-1.2 . 0.9) ^\markup { \italic "allargando." } a b cis' d' dis' |
  \once \override Beam.positions = #'(-2.3 . -0.9) e'[ fis' g' a' b' \once \override BreathingSign.extra-offset = #'(-0.40 . 2.70) \breathe cis''(] |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 99.77)) \euterpes-bars "28.44 46.38 66.2 84.03 103.92 126.08" \euterpes-places "11.08 14.16 17.32 20.03 22.53 25.98 | 30.24 33.39 35.96 39.04 42.34 | 48.14 51.08 53.72 56.8 59.96 63.19 | 68.18 71.04 74.2 76.98 79.92 | 85.79 88.65 91.73 94.6 97.83 101.13 | 107 110.74 114.04 118.01 120.94 123.81"
  \once \override Beam.positions = #'(-1.9 . -2.3) d'')-\tweak extra-offset #'(-0.6 . 0) ^\markup { \fontsize #0.5 \italic "a tempo." } a' fis' d' a' fis'( |
  \once \override Beam.positions = #'(-1.9 . -3.7) b')[ g' d' b] g8 |
  \once \override Beam.positions = #'(-3.6 . -4.2) g'16 e' cis' a e' cis'( |
  \once \override Beam.positions = #'(-3.1 . -5.1) fis')[ d' a fis] d8 |
  \once \override Beam.positions = #'(-1.9 . -2.1) d''16 a' fis' d' d'' a' |
  \once \override Beam.positions = #'(-0.9 . -1.9) es''-\tweak extra-offset #'(-0.7 . 0.6) ^\markup { \italic "incalzando." } bes' g' es' es'' bes' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 115.96)) \euterpes-bars "32.55 53.68 71.52 89.06 107.37 126.04" \euterpes-places "11.96 16.29 20.11 24.22 26.71 29.94 | 34.79 37.87 40.8 45.21 47.85 51.44 | 55.48 57.9 60.62 63.48 66.34 69.2 | 73.24 75.59 78.01 80.87 83.74 86.6 | 90.78 92.91 95.92 99.88 102.16 105.02 | 108.76 111.33 114.12 117.71 120.65 123.29"
  \once \override Beam.positions = #'(-0.8 . -2.0) e''! b'! gis' e'! e'' b' |
  f'' d'' b' f' d'' gis' |
  a'(-\tweak extra-offset #'(-0.98 . 0) \ff a'') g''^. fis''^. e''^. d''^. |
  \once \override Beam.positions = #'(-0.9 . -2.1) cis''-\tweak extra-offset #'(-0.4 . -0.8) _\markup { \fontsize #-1 \italic \bold "rall." } b' a' g' e' a' |
  \once \override Beam.positions = #'(-2.2 . -0.9) d'([-\tweak extra-offset #'(-0.8 . 0) ^\markup { \italic "a tempo." } \once \override BreathingSign.extra-offset = #'(-1.07 . 0.79) \breathe fis' g' gis' b' a')] |
  \once \override Beam.positions = #'(-1.0 . -1.3) fis''^> fis'( g' gis' b' a') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 130.97)) \euterpes-bars "29.06 47.92 67.88 86.67 107 125.71" \euterpes-places "11.08 14.09 17.83 20.62 23.63 26.49 | 30.82 33.46 36.33 39.41 42.12 45.57 | 49.61 52.33 55.26 59.08 61.79 65.02 | 69.65 72.36 74.86 78.75 81.39 84.32 | 88.21 91.07 94.96 98.05 101.35 104.28 | 108.83 111.62 114.49 117.27 120.14 123.14"
  \once \override Beam.positions = #'(-1.9 . -2.3) e''^> e'( eis' fis' a' g') |
  \once \override Beam.positions = #'(-1.8 . -3.3) cis''(^> g') b'(^> e') g'(^> cis') |
  \once \override Beam.positions = #'(4.6 . 3.5) d'_> fis( g gis b a) |
  \stemUp \once \override Beam.positions = #'(5.3 . 3.7) fis'_> fis( g gis b a) |
  \stemNeutral \once \override Beam.positions = #'(5.1 . 3.4) e'_> e( eis fis a g) |
  \once \override Beam.positions = #'(4.4 . 2.3) cis'(_> g) b(_> e) g(_> cis) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 143.75)) \euterpes-bars "29.28 48.95 69.06 87.63 106.19 125.49" \euterpes-places "11.01 13.58 16.59 20.7 23.78 26.35 | 31.04 33.76 36.47 40.66 43.67 46.53 | 50.78 53.65 56.36 60.25 63.33 66.34 | 70.6 73.09 76.25 78.89 82.12 85.13 | 89.24 92.1 95.18 98.12 100.83 103.7 | 107.66 110.67 113.38 116.25 119.48 122.63"
  \once \override Beam.positions = #'(2.1 . 3.1) d_( fis g gis b a) |
  \once \override Beam.positions = #'(-5.4 . -2.5) fis( a d' eis' g' fis') |
  \once \override Beam.positions = #'(-4.5 . -2.0) a( d' fis' gis' b' a') |
  \once \override Beam.positions = #'(-2.4 . -0.9) d'( fis' a' cis'' e'' d'') |
  \once \override Beam.positions = #'(-0.9 . -1.2) fis''(-\tweak extra-offset #'(-1.1 . -0.8) \pp-\tweak extra-offset #'(1.8 . 1.3) _\markup { \italic "morendo." } d'' a' fis' a' d'') |
  \once \override Beam.positions = #'(-0.9 . -1.2) fis'' d''( a' fis' a' d'') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 157.80)) \euterpes-bars "35 50.52 72.5 88.2 110.33 124.83" \euterpes-places "11.18 15.37 19.33 23.22 27.4 31.44 | 37.02 41.02 45.92 | 52.49 57.42 61.16 64.83 68.87 | 74.22 78.02 83.64 | 90.28 95.73 99.1 102.77 106.44 | 112.17 116.67 120.97"
  \once \override Beam.positions = #'(-0.9 . -1.2) fis''( d'' a' fis' a' d'') |
  fis''8 r r |
  r \once \override Beam.positions = #'(2.1 . 4.5) cis16( g a cis' |
  a'8) r r |
  r \once \override Beam.positions = #'(2.2 . 5.0) d16( fis a d' |
  d''8) r r |
  \bar "|."
  }
  \layout { \context { \Score \omit BarNumber } }
}
