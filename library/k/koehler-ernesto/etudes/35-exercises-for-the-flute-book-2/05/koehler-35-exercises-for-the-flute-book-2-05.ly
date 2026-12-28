\version "2.26.0"

% Ernesto Koehler, 35 Exercises for the Flute, Op. 33, Book II, No. 5 (Carl Fischer, 1905), printed page 6 to 7.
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
  left-margin = 9.35\mm
  right-margin = 9.35\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 8.12\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 6
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \null
  evenFooterMarkup = \markup \raise #7.62 \with-dimensions #'(0 . 0) #'(-7.62 . 0) \fill-line { \line { \hspace #0.59 \bold \fontsize #-2.5 "9089_18" } "" }
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #5.9 \bold \fromproperty #'page:page-number-string \hspace #0.4 } } % printed page number
  oddFooterMarkup = \markup \null
}

\header {
  tagline = ##f
}

\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #6.5 "5." } \fixed c' {
  \autoBreaksOff
  \override Slur.details.region-size = #9 % over a high note, not through it
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 11.69)) \euterpes-bars "44.58 82.74 120.13" \euterpes-places "12.46 16.54 18.69 21.14 23.37 25.89 28.34 30.78 33.16 35.6 37.9 40.28 42.8 | 46.14 49.92 52 54.67 56.89 59.49 62.01 64.68 67.35 70.69 73.43 76.1 78.81 80.7 | 84.19 88.64 91.24 93.76 96.65 99.1 101.77 104.59 107.18 109.71 112.3 114.97 117.57"
  \override BreathingSign.text = \markup \fontsize #0.6 ")" \time 4/4 \clef treble \key d \major \once \override Score.MetronomeMark.font-size = #2 \once \override Score.MetronomeMark.extra-offset = #'(1.1 . 0.7) \tempo "Moderato." \autoBreaksOff fis'4~-\tweak extra-offset #'(0.1 . -1.0) _\markup { \fontsize #-0.4 \italic \bold "ben legato e con espressione." } fis'16 a'( fis' b' fis' a' fis' fis'' fis' e'' fis' d'' |
  cis''4 \once \override Beam.positions = #'(-1.0 . -2.1) cis''16) a'(-\prall g' e' \once \override Beam.positions = #'(4.4 . 3.1) cis' a g a \once \override Beam.positions = #'(-3.4 . -1.9) cis'[ e' b') fis'32\rest a'] |
  fis'4~ fis'16 a'( fis' b' fis' a' fis' fis'' fis' e'' fis' d'' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 29.72)) \euterpes-bars "49.36 87.53 125.26" \euterpes-places "10.53 14.61 17.28 20.47 22.92 25.66 28.48 31.15 33.53 37.76 40.35 43.02 45.05 47.62 | 51.26 54.67 57.56 60.31 63.12 65.65 68.17 70.84 73.58 76.55 79.15 82.78 85.45 | 88.94 92.94 95.76 99.03 101.55 104.07 106.81 109.34 111.93 114.9 117.27 120.61 123.21"
  cis''4~) \once \override Beam.positions = #'(-0.8 . -2.1) cis''16 a'(\prall g' e' \once \override Beam.positions = #'(4.1 . 3.0) cis' a g a cis'[ e' b') fis'32\rest a'] |
  fis'4~ \once \override Beam.positions = #'(-1.9 . -2.0) fis'16 a'( e' g' \once \override Beam.positions = #'(-3.1 . -3.1) d' fis' cis' e' \once \override Beam.positions = #'(-4.0 . -4.0) b d' ais cis' |
  b4~ \once \override Beam.positions = #'(-4.2 . -4.3) b16) d'( a! cis' \once \override Beam.positions = #'(3.1 . 2.9) g b fis a \once \override Beam.positions = #'(2.2 . 2.2) e g dis fis |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 44.69)) \euterpes-bars "46.95 85.41 125.51" \euterpes-places "10.76 14.46 17.58 20.1 23.66 27.3 29.67 32.27 35.01 37.46 40.13 42.58 45.17 | 48.44 52.59 56.08 58.6 62.23 64.68 66.98 70.39 72.84 75.44 77.96 80.7 83.37 | 87.9 91.83 94.65 97.47 100.06 103.03 105.63 108.59 111.12 114.38 117.42 120.24 122.98"
  e4~ \once \override Beam.positions = #'(2.1 . 3.2) e16)( fis g ais \once \override Beam.positions = #'(-3.3 . -1.9) cis' e' g' fis' cis'' g' fis' e' |
  d'4~ \once \override Beam.positions = #'(-2.3 . -0.9) d'16) eis'( fis' ais' b' cis'' e''! d'' fis'' d'' cis'' b' |
  eis''4~ eis''16) d''( cis'' b' fis'' d'' cis'' b' \once \override Beam.positions = #'(0.0 . -0.3) g'' d'' cis'' b' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 59.13)) \euterpes-bars "49.25 87.08 125.51" \euterpes-places "10.76 13.28 15.73 18.47 20.77 23.37 25.74 28.26 30.41 33.08 35.09 37.61 40.72 42.73 44.8 47.32 | 50.74 52.81 54.96 57.26 59.34 61.79 64.16 66.39 68.76 71.06 73.29 75.51 78.63 80.7 83 85.08 | 88.34 90.42 92.72 94.87 97.39 99.47 101.84 104.22 106.29 108.52 110.67 112.97 116.16 118.16 121.35 123.95"
  fis'' d'' cis'' b' \once \override Beam.positions = #'(-2.1 . -3.6) fis' d' cis' b) \once \override BreathingSign.extra-offset = #'(-1.44 . 0.69) \breathe \once \override Beam.positions = #'(3.3 . 4.5) fis( b cis' d' \once \override Beam.positions = #'(3.5 . 4.9) eis b cis' d' |
  \once \override Beam.positions = #'(4.0 . 4.9) fis b cis' d' \stemUp \once \override Beam.positions = #'(3.4 . 4.5) g b cis' d' \stemNeutral \once \override Beam.positions = #'(3.4 . 5.0) fis b cis' d' \once \override Beam.positions = #'(3.3 . 4.7) eis b cis' d' |
  \once \override Beam.positions = #'(-5.1 . -3.4) fis b e' d' \once \override Beam.positions = #'(-5.2 . -3.6) g b e' d' \once \override Beam.positions = #'(-5.4 . -3.5) fis b e' d' \stemDown \once \override Beam.positions = #'(-5.7 . -3.3) eis b e'! d' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 74.43)) \euterpes-bars "27.74 47.18 66.13 85.9 107.22 125.02" \euterpes-places "10.53 13.65 17.06 20.1 23.81 | 29.23 33.38 39.16 43.54 | 49.25 52.15 55.63 58.45 62.01 | 68.32 72.03 78.4 82.04 | 90.79 93.61 95.98 98.95 102.36 104.59 | 109.04 111.49 114.31 116.68 120.24 122.91"
  \stemNeutral \once \override Beam.positions = #'(3.3 . 4.9) fis8) b_( cis' d') fis'2~ |
  fis'4 \once \override BreathingSign.extra-offset = #'(-0.63 . 0.80) \breathe fis'( \acciaccatura a'8 g'4 fis') \once \override BreathingSign.extra-offset = #'(0.11 . 0.65) \breathe |
  \once \override Beam.positions = #'(3.0 . 4.2) fis8( a ais cis' fis'2~ |
  fis'4) \once \override BreathingSign.extra-offset = #'(-0.41 . 0.65) \breathe fis'(-\tweak extra-offset #'(0 . -0.5) _\markup { \fontsize #-1 \italic \bold "rall." } \acciaccatura a'8 g'4 fis') \once \override BreathingSign.extra-offset = #'(-0.18 . 0.58) \breathe |
  \time 3/8 \bar "||" \once \override Beam.positions = #'(-2.9 . -4.5) b'16(-\tweak extra-offset #'(-2.6 . 0.9) \f-\tweak extra-offset #'(-3.6 . 0.3) ^\markup { \fontsize #2 \bold "Vivo." } g' e' cis' ais fis') |
  \stemUp \once \override Beam.positions = #'(4.4 . 2.9) d'_([ b fis g gis a] \stemNeutral |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 90.69)) \euterpes-bars "29.78 47.58 66.87 86.53 107.37 125.25" \euterpes-places "11.5 13.95 17.8 20.77 24.26 27.3 | 31.01 34.05 36.94 39.54 42.28 44.95 | 49.33 51.92 55.26 57.49 61.49 64.16 | 68.61 71.21 74.47 77.37 81 84.04 | 89.46 92.2 96.35 98.73 101.62 104.29 | 109.34 112.8 115.94 118.76 122.84"
  \once \override Beam.positions = #'(4.3 . 2.4) ais cis' g! fis f e) |
  \once \override Beam.positions = #'(3.0 . 5.8) d_( fis b cis' d' fis') |
  \once \override Beam.positions = #'(-3.4 . -4.4) b'( g' e' cis' ais fis') |
  \stemUp \once \override Beam.positions = #'(4.5 . 2.9) d'^([ b fis g gis a] \stemNeutral |
  \once \override Beam.positions = #'(-5.8 . -4.2) ais cis' eis b cis' cis'') |
  fis'8 r16 \once \override Beam.positions = #'(2.7 . 3.2) fis( a ais |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 105.40)) \euterpes-bars "27.11 45.32 64.16 84.56 105.14 125.39" \euterpes-places "10.98 13.5 16.24 18.54 22.03 24.33 | 27.74 31.01 34.42 36.87 40.2 43.39 | 46.88 49.25 52.52 54.89 58.38 61.64 | 66.02 69.73 72.17 75.21 78.55 82.19 | 86.42 89.23 91.98 95.02 98.58 101.25 | 105.78 109.56 113.19 115.94 119.35 122.91"
  \once \override Beam.positions = #'(-3.7 . -3.9) cis' fis' cis' a ais cis' |
  \once \override Beam.positions = #'(-1.9 . -2.2) fis' ais' gis' fis' eis' dis' |
  \once \override Beam.positions = #'(-3.2 . -1.9) cis') cis''( c'' b' gis' eis' |
  \once \override Beam.positions = #'(-3.8 . -5.0) fis' ais' cis' fis a! ais |
  \once \override Beam.positions = #'(-3.6 . -3.9) cis' fis' cis' a ais cis' |
  \once \override Beam.positions = #'(-1.9 . -2.3) fis' ais' gis' fis' eis' dis' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 121.03)) \euterpes-bars "28.77 46.17 65.49 85.7 105.36 125.35" \euterpes-places "10.75 13.94 16.46 20.02 23.65 26.33 | 30.33 33.8 37.67 40.42 43.98 | 47.54 50.28 53.25 56.96 59.56 62.52 | 66.97 69.87 72.76 76.54 79.29 82.85 | 87.15 90.12 92.79 96.72 99.46 102.28 | 106.81 110 113.04 116.08 120.08 122.9"
  \once \override Beam.positions = #'(-2.9 . -2.9) cis') cis''( b' gis' eis' cis' |
  fis'8) r16 \once \override Beam.positions = #'(-2.2 . -1.0) eis'( fis' ais' |
  \once \override Beam.positions = #'(-1.0 . -2.1) cis'' fis'' cis'') eis'( fis' b' |
  \once \override Beam.positions = #'(-3.8 . -6.0) d'' fis'' d'') eis(-\tweak extra-offset #'(-0.48 . 0) \p fis ais |
  \stemDown \once \override Beam.positions = #'(-4.5 . -5.7) cis' fis' cis') eis( fis b |
  \once \override Beam.positions = #'(-4.0 . -5.6) d'[ fis' d') \once \override BreathingSign.extra-offset = #'(-0.11 . 0.65) \breathe fis( eis fis] |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 137.43)) \euterpes-bars "27.11 47.51 66.5 86.42 105.7 125.21" \euterpes-places "10.83 14.54 16.91 19.66 22.1 24.85 | 30.12 32.71 35.16 39.16 41.76 45.17 | 49.03 53.18 55.19 57.86 61.94 64.38 | 69.43 72.03 74.7 78.33 81 84.26 | 87.97 90.72 93.76 96.65 100.14 102.96 | 107.56 110.08 113.04 115.57 119.94 122.84"
  \stemNeutral eis fis eis fis eis-\tweak extra-offset #'(0.00 . -1.26) \< fis |
  eis fis g gis a ais |
  \once \override Beam.positions = #'(-3.3 . -2.1) b bis cis' d' dis'16 e' |
  eis' fis' g' gis'\! a' ais') |
  \once \override Beam.positions = #'(-2.8 . -4.3) b'(-\tweak extra-offset #'(-2.1 . 0.5) \f g' e' cis' ais fis') |
  \stemDown \once \override Beam.positions = #'(-4.5 . -5.3) d'( b fis g gis a |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 153.27)) \euterpes-bars "31.27 49.48 69.39 88.64 107.7 125.21" \euterpes-places "12.02 14.84 18.84 21.66 25.59 28.63 | 32.79 35.46 38.2 41.02 44.06 47.03 | 51.26 54.07 56.74 59.86 64.24 66.98 | 71.13 73.95 76.55 79.67 83.82 86.34 | 91.38 93.61 96.58 100.21 102.66 105.48 | 109.19 111.86 114.31 118.01 120.61 123.35"
  \stemNeutral \once \override Beam.positions = #'(4.0 . 1.9) ais[ cis' g! fis f e)] |
  \once \override Beam.positions = #'(2.9 . 6.0) d_( fis b cis' d' fis') |
  \once \override Beam.positions = #'(-2.0 . -4.3) b'( g' e' cis' ais fis') |
  \once \override Beam.positions = #'(4.8 . 2.8) d'_( b fis g gis a |
  \once \override Beam.positions = #'(3.9 . 3.1) ais cis' fis eis fis ais |
  \once \override Beam.positions = #'(4.5 . 3.2) b d' fis eis fis b |
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 14.16)) \euterpes-bars "28.84 48.83 67.71 86.71 106.91 126.06" \euterpes-places "11.41 14.84 17.25 21.11 23.67 26.51 | 31.47 34.53 37.34 40.15 43.65 46.56 | 50.07 53.13 56.56 59.18 62.76 65.82 | 68.74 72.09 75.74 78.36 81.64 84.78 | 87.99 91.34 94.63 97.54 100.39 103.01 | 107.53 111.11 113.81 116.65 119.57 123.5"
  \euterpes-slur-on "up" \once \override Beam.positions = #'(4.4 . 4.4) c' es' fis eis fis c' |
  cis'! e'!) r fis( eis fis |
  \once \override Beam.positions = #'(-4.0 . -2.0) a ais-\tweak extra-offset #'(-0.1 . -0.5) _\markup { \italic "allargando." } bis cis' eis' fis' |
  a'\< ais' bis' cis'' eis'' fis''\! |
  a'') gis''( g'' e''\> cis'' a' |
  \once \override Beam.positions = #'(-1.9 . -4.6) gis' g' e' cis' a gis\! |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 31.20)) \euterpes-bars "26.66 46.67 87.51 125.51" \euterpes-places "11.3 13.86 16.41 18.89 21.88 24.65 | 28.15 30.92 33.98 36.76 40.33 43.68 | 51.41 55.21 58.05 60.68 63.38 66.44 68.77 71.83 74.31 77.01 79.42 82.41 85.11 | 88.75 92.69 95.17 98.16 100.86 103.7 106.33 108.81 111.51 113.91 116.76 119.31 122.31 123.91"
  \once \override Beam.positions = #'(2.7 . 4.9) g! e g a cis' e' |
  g'-\tweak extra-offset #'(0.7 . -1) _\markup { \fontsize #-0.8 \italic \bold "rall." } b' bes' a' gis' \once \override Score.MetronomeMark.font-size = #1.8 \once \override Score.MetronomeMark.extra-offset = #'(3.1 . -0.4) \tempo "Tempo I." g') |
  \time 4/4 \bar "||" fis'4~ fis'16[ \once \override BreathingSign.extra-offset = #'(-0.93 . 0.77) \breathe a'( fis' b'] fis' a' fis' fis'' fis' e'' fis' d'' |
  cis''4~ \once \override Beam.positions = #'(-0.8 . -2.2) cis''16) a'(\prall g' e' \once \override Beam.positions = #'(3.9 . 3.6) cis' a g a cis'[ e' b') b'32\rest a'] |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 46.90)) \euterpes-bars "47.04 87.81 125.69" \euterpes-places "10.65 15.02 17.28 19.98 22.24 25.45 27.71 30.48 33.4 35.81 38.51 41.35 44.05 | 48.86 52.87 55.43 58.78 61.11 63.45 66 68.77 71.11 74.82 77.67 80 83.44 85.33 | 89.7 94.08 96.78 99.55 102.32 104.51 107.13 109.83 112.46 114.79 117.71 121.28 123.76"
  fis'4~ fis'16 a'( fis' b' fis' a' fis' fis'' fis' e'' fis' d'' |
  cis''4~) \once \override Beam.positions = #'(-0.1 . -2.3) cis''16 a'(\prall g' e' \once \override Beam.positions = #'(3.9 . 3.6) cis' a g a cis'[ e' b') b'32\rest a'] |
  fis'4~ \once \override Beam.positions = #'(-1.9 . -1.9) fis'16 a'( e' g' \once \override Beam.positions = #'(-3.1 . -3.1) d' fis' cis' e' b d' ais cis' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 62.18)) \euterpes-bars "50.32 90.14 125.29" \euterpes-places "10.65 15.17 18.09 20.57 23.7 26.47 29.32 31.94 34.71 37.63 40.62 44.49 47.04 | 52.29 56.67 59.29 62.28 65.27 68.55 71.47 74.31 76.87 79.27 81.9 84.52 87.44 | 91.96 96.56 98.89 101.59 104.43 107.13 110.71 114.06 116.98 119.24 123.61"
  b4~) \once \override Beam.positions = #'(-3.4 . -3.4) b16 d'( a cis' \once \override Beam.positions = #'(3.2 . 3.1) g b fis a \once \override Beam.positions = #'(2.2 . 2.2) e g dis fis) |
  e4~ \once \override Beam.positions = #'(2.0 . 3.3) e16 fis( g b \once \override Beam.positions = #'(-2.2 . -0.8) e' fis' g' b' e'' d'' cis'' b') |
  a'4~ a'16 d''( cis'' b' \once \override Beam.positions = #'(-1.1 . -2.9) a'-\tweak extra-offset #'(0.2 . -0.4) _\markup { \fontsize #-0.6 \italic \bold "rall." } gis' g' cis') \once \override Beam.positions = #'(-1.1 . -2.0) fis'8.(\fermata e'16 |
  \bar "||"
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 75.73)) \euterpes-bars "48.5 87.08 125.98" \euterpes-places "10.79 13.05 15.17 17.58 20.2 21.95 24.14 26.11 29.75 31.72 33.91 36.32 38.8 41.06 43.1 45.8 | 49.15 51.49 53.68 56.3 58.56 60.97 63.3 65.78 68.26 70.67 73.07 75.63 77.89 80 82.34 84.67 | 88.54 90.65 93.35 96.12 98.6 101.01 103.56 106.33 108.66 110.92 113.26 115.3 117.56 119.82 122.3 124.49"
  \once \override Beam.positions = #'(3.9 . 4.0) d')_>-\tweak extra-offset #'(-1.3 . -0.7) ^\markup { \fontsize #2.3 \bold "Più presto." }-\tweak extra-offset #'(-0.3 . -0.2) _\markup { \fontsize #0.8 \italic "a tempo." } fis( a d' \once \override Beam.positions = #'(3.9 . 3.1) cis' g b e g a cis' e' g' b' a' g' |
  \once \override Beam.positions = #'(-3.8 . -4.8) fis') fis( a d' \once \override Beam.positions = #'(3.9 . 3.4) cis' g b e \once \override Beam.positions = #'(-4.1 . -2.8) g a cis' e' g' b' a' g' |
  \once \override Beam.positions = #'(-4.0 . -4.4) fis')[ \once \override BreathingSign.extra-offset = #'(0.17 . -0.20) \breathe fis( a d'] b g b e' \once \override Beam.positions = #'(-4.2 . -3.2) cis' a cis' fis' d' b d' g' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 93.36)) \euterpes-bars "44.27 80.95 125.73" \euterpes-places "10.36 12.25 14.15 16.19 18.45 20.35 22.61 25.09 27.35 29.32 31.43 33.55 35.66 37.85 40.04 42.44 | 45.65 47.55 49.81 51.71 53.97 56.08 58.05 60.38 63.45 65.2 67.17 69.21 70.96 74.24 76.58 79.13 | 82.19 84.6 86.86 90.29 92.47 95.61 97.43 100.79 103.78 106.4 109.68 111.95 115.45 117.78 120.41 123.83"
  e' cis' e' a' \once \override Beam.positions = #'(-2.4 . -1.4) fis' d' fis' b' \once \override Beam.positions = #'(-2.2 . -1.3) g' e' g' cis'' \once \override Beam.positions = #'(-1.3 . -0.3) a' fis' a' d'') |
  \once \override Beam.positions = #'(0.1 . -1.0) b'(\> e'' b' g' \once \override Beam.positions = #'(4.6 . 3.0) e' b\! g e) \once \override Beam.positions = #'(0.0 . -0.9) bes'(\> e'' bes' g' \once \override Beam.positions = #'(4.5 . 2.9) e' bes\! g e) |
  a( fis g gis a ais b\< bis \once \override Beam.positions = #'(-3.0 . -2.0) cis' d' dis' e' eis' fis' g' gis'\! |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 107.28)) \euterpes-bars "71.54 126.02" \euterpes-places "10.79 14.15 18.45 22.53 25.82 30.19 33.4 37.7 40.91 44.12 48.5 52.07 55.94 60.09 64.32 68.48 | 73.37 77.38 80.88 84.16 87.44 91.09 93.86 97.14 100.2 103.49 106.77 109.68 113.99 116.98 120.11 123.4"
  a') fis'( fisis'\< gis' a' ais' b' bis' cis'' d'' dis'' e'' eis'' fis''! g''! gis''\! |
  a'') g''!( e'' cis'' \once \override Beam.positions = #'(-0.9 . -3.0) a' g' e' cis' \once \override Beam.positions = #'(3.0 . 2.8) a g e g \once \override Beam.positions = #'(-3.9 . -2.1) a cis' e' a') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 124.43)) \euterpes-bars "67.24 126.09" \euterpes-places "10.87 14.51 17.72 21.3 24.72 28.3 31.58 35.3 40.04 43.54 46.82 50.32 53.89 57.39 60.31 63.74 | 68.84 72.49 75.63 79.2 82.85 86.79 89.92 93.79 98.45 101.59 105.31 108.59 112.16 115.88 119.31 122.96"
  \stemUp \once \override Beam.positions = #'(4.1 . 4.2) d'_>[ \once \override BreathingSign.extra-offset = #'(-0.41 . 2.80) \breathe fis( a d'] \stemNeutral \once \override Beam.positions = #'(3.8 . 3.4) cis' g b e \once \override Beam.positions = #'(-4.3 . -2.9) g\< a cis' e' \once \override Beam.positions = #'(-1.2 . 0.1) g' a' cis'' e''\! |
  \once \override Beam.positions = #'(-4.1 . -5.3) d'') fis( a d' \once \override Beam.positions = #'(3.8 . 3.3) cis' g b e \once \override Beam.positions = #'(-4.3 . -2.9) g\< a cis' e' \once \override Beam.positions = #'(-1.1 . 0.1) g' a' cis'' e'')\! |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 138.89)) \euterpes-bars "69.1 125.95" \euterpes-places "10.65 14.29 18.52 22.24 25.74 29.39 32.96 36.39 41.06 43.68 47.84 51.56 54.48 57.91 62.06 65.56 | 70.67 74.31 78.69 82.41 86.06 89.92 92.98 96.34 99.69 102.9 106.11 109.39 113.55 116.47 119.82 123.32"
  \once \override Beam.positions = #'(-0.2 . 0.1) d''^>[ \once \override BreathingSign.extra-offset = #'(-1.07 . 4.60) \breathe fis''( eis'' fis''] eis'' fis'' eis'' fis'') gis'( a' gis' a') cis''( d'' cis'' d'') |
  fis'^> a'( gis' a' gis' a' gis' a') cis'( d' cis' d') eis'( fis' eis' fis') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 158.83)) \euterpes-bars "62.14 113.26 124.49" \euterpes-places "10.28 13.78 16.85 20.13 23.41 26.55 29.61 32.82 37.19 41.35 44.41 47.48 50.61 53.6 56.37 59.73 | 63.89 66.8 70.01 73.15 76.06 78.76 81.97 85.03 88.9 92.91 95.76 98.67 101.52 104.43 107.5 110.34 | 115.01 120.51"
  \once \override Beam.positions = #'(2.9 . 3.1) d_>[ \once \override BreathingSign.extra-offset = #'(0.25 . -7.20) \breathe a_( fis \once \override TextSpanner.bound-details.left.text = \markup { \italic \bold \fontsize #-0.4 "diminuendo" \hspace #1.32 } \once \override TextSpanner.dash-period = #5.47 \once \override TextSpanner.dash-fraction = #0.174 \once \override TextSpanner.thickness = #2.4 \once \override TextSpanner.bound-details.right.padding = #3.90 \once \override TextSpanner.bound-details.left.stencil-align-dir-y = #DOWN \once \override TextSpanner.direction = #DOWN \once \override TextSpanner.extra-offset = #'(2.42 . -1.80) a\startTextSpan] \once \override Beam.positions = #'(2.9 . 3.2) fis a fis a) fis'^> bes( \once \override TextSpanner.bound-details.left.text = \markup { \italic \bold \fontsize #-0.4 "e" \hspace #1.30 } \once \override TextSpanner.dash-period = #4.23 \once \override TextSpanner.dash-fraction = #0.225 \once \override TextSpanner.thickness = #2.4 \once \override TextSpanner.bound-details.right.padding = #2.15 \once \override TextSpanner.bound-details.left.stencil-align-dir-y = #DOWN \once \override TextSpanner.direction = #DOWN \once \override TextSpanner.extra-offset = #'(2.28 . -1.30) g\startTextSpan\stopTextSpan bes g bes\stopTextSpan-\tweak extra-offset #'(2.9 . -0.8) _\markup { \fontsize #-0.4 \italic \bold "rallentando." } g bes) |
  fis'^> a( fis a fis a fis a) \once \override Beam.positions = #'(-3.1 . -4.2) fis'^> bes( g bes g bes g bes) |
  d2 r\fermata |
  \bar "|."
  }
  \layout { \context { \Score \omit BarNumber } }
}
