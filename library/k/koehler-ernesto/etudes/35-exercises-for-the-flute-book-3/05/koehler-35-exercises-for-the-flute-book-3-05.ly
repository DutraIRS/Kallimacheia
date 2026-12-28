\version "2.26.0"

% Ernesto Koehler, 35 Exercises for the Flute, Op. 33, Book III, No. 5 (Carl Fischer, 1905), printed page 12 to 13.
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
  left-margin = 10.06\mm
  right-margin = 10.06\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 9.47\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 12
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #-0.2 \lower #4.0 \bold \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \raise #4.87 \with-dimensions #'(0 . 0) #'(-4.87 . 0) \fill-line { \line { \hspace #1.31 \bold \fontsize #-2.5 "9090_17" } "" }
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #4.0 \bold \fromproperty #'page:page-number-string \hspace #0.1 } } % printed page number
  oddFooterMarkup = \markup \raise #5.01 \with-dimensions #'(0 . 0) #'(-5.01 . 0) \fill-line { \line { \hspace #0.44 \bold \fontsize #-2.5 "9090_17" } "" }
}

\header {
  tagline = ##f
}

\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #6.5 "5." } \fixed c' {
  \autoBreaksOff
  \override Slur.details.region-size = #9 % over a high note, not through it
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 5.71)) \euterpes-bars "37.92 65.8 92.15 118.97" \euterpes-places "12.48 14.23 16.06 18.54 20.29 22.19 24.67 26.42 29.49 31.6 34.6 36.42 | 40.66 42.55 44.38 46.49 48.68 50.58 52.84 54.52 57.44 59.27 62.19 64.23 | 67.22 69.49 71.38 73.43 75.25 77.59 79.49 81.75 84.67 86.64 88.61 90.73 | 93.5 96.64 98.46 100.43 102.84 105.18 107.3 109.12 111.24 113.35 115.32 117.51"
  \time 3/4 \clef treble \key g \major \once \override Score.MetronomeMark.font-size = #2 \once \override Score.MetronomeMark.extra-offset = #'(-0.1 . -4.9) \tempo "Allegro." \autoBreaksOff \once \override Beam.positions = #'(-3.7 . -2.9) ais16-.-\tweak extra-offset #'(-5.3 . 0.8) ^\markup { \fontsize #-0.5 \italic \bold "ben staccato." } b-. d'-. g''-. \once \override Beam.positions = #'(-4.5 . -4.5) g-. e''-. fis-. d''-. \once \override Beam.positions = #'(4.2 . 5.0) eis-. fis-. e'!-. d'-. |
  \once \override Beam.positions = #'(-4.2 . -3.0) gis-\tweak extra-offset #'(-2.3 . -3.0) ^\markup { \fontsize #-0.5 \italic \bold "simili." } a c' e'' \once \override Beam.positions = #'(-4.7 . -5.0) fis d'' e c'' \once \override Beam.positions = #'(3.7 . 4.4) cis d c'! b |
  \once \override Beam.positions = #'(-3.0 . -3.2) b' d' b b' \once \override Beam.positions = #'(-2.7 . -3.2) c'' d' b' d' \once \override Beam.positions = #'(-3.0 . -4.7) gis' a' c' fis |
  \stemUp \once \override Beam.positions = #'(6.0 . 4.9) a' eis fis c' \stemNeutral \once \override Beam.positions = #'(-4.4 . -4.8) a' c' fis a' \once \override Beam.positions = #'(-3.3 . -3.3) b' c' a' b |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 24.21)) \euterpes-bars "36.6 64.41 94.92 125.11" \euterpes-places "9.05 12.12 14.31 16.71 19.56 21.82 24.01 26.35 28.47 30.73 32.77 35.04 | 38.32 40.51 42.63 44.89 47.15 49.27 51.68 53.79 56.06 58.47 60.65 62.77 | 67 70.22 72.48 74.67 76.71 79.78 81.89 84.16 86.2 88.76 90.95 93.06 | 96.27 99.34 101.38 104.16 107.3 109.56 111.82 114.08 116.2 118.61 120.87 123.21"
  \once \override Beam.positions = #'(6.0 . 3.8) g' cis d e \once \override Beam.positions = #'(-5.7 . -3.6) d d' g' a' \once \override Beam.positions = #'(-4.6 . -5.0) b' fis a' g |
  \once \override Beam.positions = #'(0.0 . -0.9) b' e'' d'' g' \once \override Beam.positions = #'(-1.3 . -2.5) c'' b' d' a' \once \override Beam.positions = #'(-3.2 . -3.5) g' b e' d' |
  \once \override Beam.positions = #'(-4.1 . -3.3) gis f' e' b \once \override Beam.positions = #'(-2.0 . -2.5) a' gis' d' c'' \once \override Beam.positions = #'(-3.8 . -4.1) b' gis f' e' |
  \once \override Beam.positions = #'(2.9 . 2.0) a dis e fis! \once \override Beam.positions = #'(-5.2 . -3.3) e a fis' e' \once \override Beam.positions = #'(-3.0 . -1.3) c' e' fis'' e'' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 37.16)) \euterpes-bars "35.77 63.25 93.03 124.92" \euterpes-places "9.12 11.31 13.5 15.55 17.96 20 22.19 24.38 27.23 29.27 31.68 33.94 | 37.44 39.63 42.04 44.23 46.35 48.47 50.58 52.7 54.82 57.01 59.19 61.38 | 65.18 67.15 69.56 71.75 74.16 76.42 78.9 80.73 83.94 86.06 89.27 91.38 | 95.47 97.59 99.78 102.04 104.45 106.78 108.97 111.31 114.67 116.86 120.51 122.84"
  c'' a' e' c' b d g b \once \override Beam.positions = #'(-2.3 . -1.3) d' fis' g' b' |
  \once \override Beam.positions = #'(-0.0 . -0.3) e'' d'' a' c'' \once \override Beam.positions = #'(-2.0 . -2.9) fis' a' c' e' \once \override Beam.positions = #'(4.1 . 4.5) a c' fis d' |
  \once \override Beam.positions = #'(-4.3 . -2.9) g b d' g'' \once \override Beam.positions = #'(-4.4 . -4.4) g e'' fis d'' \once \override Beam.positions = #'(4.3 . 5.1) eis fis e'! d' |
  \once \override Beam.positions = #'(-4.2 . -3.0) gis a c' e'' \once \override Beam.positions = #'(-4.9 . -4.9) fis d'' e c'' \once \override Beam.positions = #'(3.4 . 4.3) cis d c'! b |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 51.55)) \euterpes-bars "37.74 67.77 96.42 124.92" \euterpes-places "8.98 11.68 14.09 16.42 18.69 21.24 23.65 26.06 28.39 30.95 33.28 35.84 | 39.2 41.53 43.94 45.98 48.83 51.31 53.72 56.2 58.54 61.09 63.5 65.91 | 69.19 72.41 74.81 77.44 79.78 82.48 84.89 87.44 89.92 92.26 94.52 | 98.03 100.07 102.48 104.96 107.3 109.63 111.89 114.08 116.49 118.75 121.02 123.13"
  b' d' b d g b' c'' d' \once \override Beam.positions = #'(-3.3 . -4.3) b' b g' g |
  \once \override Beam.positions = #'(-4.0 . -5.4) a' d' c' d \once \override Beam.positions = #'(-4.9 . -3.4) fis a' b' c' \once \override Beam.positions = #'(-3.8 . -4.8) a' a fis' fis |
  \once \override Beam.positions = #'(-4.3 . -3.9) g8 g16 g'' \once \override Beam.positions = #'(-4.1 . -4.1) a g'' g g'' \once \override Beam.positions = #'(-4.5 . -4.0) fis g'' g g'' |
  \once \override Beam.positions = #'(-4.1 . -4.2) a g'' g g'' \once \override Beam.positions = #'(-4.8 . -4.3) fis g'' g g'' \once \override Beam.positions = #'(-4.1 . -4.1) a g'' g g'' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 65.73)) \euterpes-bars "38.58 66.86 95.03 124.92" \euterpes-places "9.12 11.24 13.94 16.2 19.34 22.41 24.96 27.44 30.36 32.48 34.6 36.79 | 40.07 42.19 45.25 47.15 49.49 51.46 54.23 56.35 58.54 60.8 62.99 65.25 | 68.25 70.65 72.63 74.52 77.52 79.41 81.75 83.94 86.71 88.61 91.53 93.35 | 96.27 98.46 100.58 102.62 105.84 107.88 109.85 112.26 115.32 118.03 121.16 123.35"
  \once \override Beam.positions = #'(-4.8 . -4.2) fis g'' g g'' \once \override Beam.positions = #'(-4.3 . -3.7) gis g'' a g'' \once \override Beam.positions = #'(-3.7 . -3.2) ais g'' b g'' |
  c' g'' cis' g'' \once \override Beam.positions = #'(-2.6 . -3.1) d' g'' c' g'' \once \override Beam.positions = #'(-3.8 . -4.1) b g'' g g'' |
  c'-\tweak extra-offset #'(0.1 . 0.6) \p b a g dis' e' c' g \once \override Beam.positions = #'(-0.9 . -2.2) gis' a' g' e' |
  c' b a g \once \override Beam.positions = #'(-2.8 . -4.3) dis' e' c' g gis' a'! g' e' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 79.10)) \euterpes-bars "37.7 68.43 97.84 124.96" \euterpes-places "10.15 13.14 15.11 17.37 20.73 22.7 24.96 27.08 29.27 32.12 34.01 36.35 | 40.51 43.72 45.69 47.88 50.95 52.92 54.89 57.08 58.98 62.26 64.52 66.42 | 70.8 74.16 76.2 78.32 80.51 82.62 84.74 86.93 89.34 91.53 93.87 96.06 | 99.7 102.7 104.52 106.64 109.49 111.46 113.57 115.47 117.37 119.48 121.67 123.65"
  cis' bes a g dis' e' cis' g \once \override Beam.positions = #'(-0.8 . -1.9) a' bes' g' e' |
  \once \override Beam.positions = #'(3.9 . 3.1) cis' bes a g dis' e' cis' g \once \override Beam.positions = #'(-0.8 . -2.2) a' bes' g' e' |
  \once \override Beam.positions = #'(-1.2 . -0.3) f' gis' a' e'' d'' d'' d'' d'' d'' d'' d'' d'' |
  e' fis'! g' d'' c''! c'' c'' c'' c'' c'' c'' c'' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 90.07)) \euterpes-bars "35.66 63.21 94.16 124.92" \euterpes-places "9.12 12.34 14.31 16.79 19.12 21.17 23.5 25.25 27.59 29.85 31.9 33.79 | 37.08 40.22 42.12 44.16 46.35 48.39 50.58 52.77 55.33 57.22 59.56 61.75 | 64.67 67.37 69.49 71.24 74.08 76.27 78.61 81.17 84.16 86.2 89.49 91.82 | 95.62 98.17 100.14 102.41 105.32 107.44 109.63 112.26 114.96 117.22 120.29 122.48"
  \once \override Beam.positions = #'(-4.2 . -3.1) g ais b a'! g' g' g' g' g' g' g' g' |
  \once \override Beam.positions = #'(-1.0 . -0.0) g' ais' b' a'' g'' g'' g'' g'' g'' g'' g'' g'' |
  \once \override Beam.positions = #'(0.1 . -1.1) c'' b' a' g' \once \override Beam.positions = #'(0.1 . -0.9) dis'' e'' c'' g' gis'' a'' g'' e'' |
  \once \override Beam.positions = #'(0.1 . -0.9) c'' b' a' g' \once \override Beam.positions = #'(0.1 . -0.9) dis'' e'' c'' g' gis'' a'' g'' e'' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 101.65)) \euterpes-bars "39.49 70.22 99.05 124.96" \euterpes-places "10.07 12.99 15.33 17.66 20.73 23.14 25.11 27.44 29.63 33.06 35.25 37.74 | 41.82 44.67 46.86 49.41 52.33 54.67 57.15 59.34 61.17 64.09 65.98 68.25 | 72.48 74.6 76.79 78.76 81.82 84.01 86.27 88.25 90.07 92.41 94.45 96.64 | 99.7 102.19 104.3 106.57 108.24 110.58 112.62 114.74 117 119.05 121.24 123.21"
  \once \override Beam.positions = #'(0.1 . -0.9) cis'' bes' a' g' \once \override Beam.positions = #'(0.1 . -1.0) dis'' e'' cis'' g' a'' bes'' g'' e'' |
  \once \override Beam.positions = #'(0.2 . -0.9) cis'' bes' a' g' \once \override Beam.positions = #'(0.1 . -0.9) dis'' e'' cis'' g' a'' bes'' g'' e'' |
  \once \override Beam.positions = #'(-0.9 . -2.0) cis'' a' g' e' cis' cis' cis' cis' cis' cis' cis' cis' |
  \once \override Beam.positions = #'(-2.2 . -3.9) e' d' b g d d d d d d d d |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 116.44)) \euterpes-bars "38.72 69.52 97.55 124.74" \euterpes-places "9.05 11.61 13.94 16.35 19.49 21.82 24.23 26.64 29.12 31.31 33.65 36.2 | 40.51 42.48 44.96 47.22 51.17 53.5 55.91 58.1 60.65 62.92 65.4 67.73 | 70.95 73.06 74.96 77.37 80.29 82.26 84.67 87 89.05 91.31 93.43 95.76 | 98.76 100.8 102.99 105.4 107.51 109.7 111.89 114.23 116.49 118.61 120.73 122.99"
  \once \override Beam.positions = #'(3.4 . 4.8) d g b e' d' d' d' d' \once \override Beam.positions = #'(-2.3 . -2.3) d' d' d' d' |
  \once \override Beam.positions = #'(3.5 . 5.0) d fis c' e' \once \override Beam.positions = #'(-2.3 . -2.3) d' d' d' d' d' d' d' d' |
  \once \override Beam.positions = #'(3.0 . 3.1) g d a g \once \override Beam.positions = #'(-3.3 . -2.7) c' b e' d' \once \override Beam.positions = #'(-1.1 . -0.3) a' g' c'' b' |
  e'' d'' a'' g'' \once \override Beam.positions = #'(0.1 . -0.8) e'' d'' b' g' \once \override Beam.positions = #'(-2.6 . -3.9) e' d' b g |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 129.38)) \euterpes-bars "34.34 59.78 91.64 124.67" \euterpes-places "9.2 11.39 13.28 15.4 18.32 20.07 22.33 24.23 26.2 28.47 30.22 32.48 | 36.13 37.88 40 42.12 43.94 46.2 48.39 50.51 52.63 54.38 56.64 58.68 | 61.97 64.74 66.28 69.19 71.38 74.38 77.3 80.07 81.6 84.74 86.64 89.7 | 93.72 96.71 98.61 101.89 104.23 106.57 109.63 112.55 114.89 117 120.21 123.06"
  \once \override Beam.positions = #'(2.7 . 3.1) e d a g \once \override Beam.positions = #'(-3.4 . -2.8) c' b e' d' \once \override Beam.positions = #'(-1.0 . -0.5) a' g' c'' b' |
  e'' d'' a'' g'' \once \override Beam.positions = #'(-0.2 . -0.9) e'' d'' b' g' \once \override Beam.positions = #'(-2.7 . -4.1) e' d' b g |
  \once \override Beam.positions = #'(1.4 . 2.0) dis d fis eis b ais dis' d' \once \override Beam.positions = #'(-2.2 . -1.2) fis' eis' b' ais' |
  dis'' d'' fis'' f'' d'' b' gis' f' \once \override Beam.positions = #'(4.4 . 3.0) d' b gis f |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 142.59)) \euterpes-bars "39.01 66.06 95.36 124.85" \euterpes-places "10.07 11.24 14.01 17.01 19.34 22.26 24.96 26.57 29.34 32.26 33.94 37.15 | 41.09 42.92 44.96 47.88 49.85 51.6 54.67 57.59 59.41 61.24 62.99 64.52 | 68.76 71.75 74.89 76.42 78.83 81.89 84.52 86.27 88.46 90.36 92.11 93.65 | 96.93 100 102.77 105.84 107.59 109.41 112.33 114.23 117.3 119.27 121.31 123.13"
  es d fis! eis \once \override Beam.positions = #'(-3.9 . -3.3) b ais es' d' \once \override Beam.positions = #'(-2.0 . -1.4) fis'! eis' b' ais' |
  es'' d'' fis'' f'' d'' b' gis' f' \once \override Beam.positions = #'(4.4 . 3.0) d' b g fis |
  \once \override Beam.positions = #'(1.9 . 2.4) eis dis gis fis \once \override Beam.positions = #'(-3.8 . -3.2) b ais eis' d' \once \override Beam.positions = #'(-1.3 . -0.9) g' fis' b' a' |
  eis'' dis'' ais'' gis'' \once \override Beam.positions = #'(0.0 . -1.3) fis'' dis'' ais' fis' eis' d' a fis |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 156.42)) \euterpes-bars "39.2 68.68 97.37 124.7" \euterpes-places "10.29 13.5 16.35 18.17 21.02 24.52 26.42 28.54 30.66 33.06 35.11 37.22 | 41.39 44.6 47.37 50.44 52.41 54.23 57.22 59.27 61.46 63.28 65.25 67 | 70.87 73.43 76.71 78.68 81.09 83.5 85.47 87.37 89.63 91.89 93.87 95.69 | 98.39 101.31 104.3 105.98 109.12 111.09 112.99 115.11 117.22 119.12 121.46 123.28"
  eis dis gis fis b ais eis' d' g' fis' b' a' |
  eis'' dis'' ais'' gis'' \once \override Beam.positions = #'(0.1 . -1.2) fis'' dis'' ais' fis' e' d' a fis |
  \once \override Beam.positions = #'(2.3 . 2.3) e! cis gis e \once \override Beam.positions = #'(-3.8 . -4.0) c' gis e' c' \once \override Beam.positions = #'(-1.8 . -1.9) g' e' c'' g' |
  e'' cis'' gis'' e'' \once \override Beam.positions = #'(-1.0 . -2.0) dis'' cis'' g' e' \once \override Beam.positions = #'(4.2 . 3.0) d' c' g fis |
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 10.18)) \euterpes-bars "34.19 60.83 91.21 124.74" \euterpes-places "9.17 11.96 15.19 16.66 19.22 21.28 23.26 25.24 27.15 29.2 31.19 33.24 | 35.37 38.23 40.72 42.63 44.54 47.33 49.38 51.29 53.2 55.18 57.16 59.36 | 63.47 66.41 69.27 71.03 74.26 76.31 78.22 80.64 82.62 84.75 86.8 89.15 | 93.7 96.49 99.28 102.07 104.64 107.35 110.06 112.78 115.05 117.77 120.85 122.83"
  e cis gis e \once \override Beam.positions = #'(-4.1 . -4.1) c' gis e' c' \once \override Beam.positions = #'(-1.9 . -2.0) g' e' c'' g' |
  e'' cis'' g''! e'' \once \override Beam.positions = #'(-0.8 . -1.9) cis'' bes' g' e' \once \override Beam.positions = #'(3.6 . 2.9) c' b g e |
  \once \override Beam.positions = #'(2.3 . 2.3) dis bis, gis dis \once \override Beam.positions = #'(-4.1 . -4.0) bis gis d' bis \once \override Beam.positions = #'(-2.2 . -2.2) g' d' g'' g' |
  \once \override Beam.positions = #'(-1.1 . 0.2) g'! g''! e''! f'' d''! es'' c''! des'' a' bes' fis'! g' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 25.47)) \euterpes-bars "36.61 66.37 95.83 124.67" \euterpes-places "9.76 12.03 14.75 17.32 19.08 21.87 23.63 26.42 27.88 30.6 33.17 35.22 | 38.82 40.72 43.15 46.01 49.38 51.14 53.27 55.25 58.19 59.95 62.81 64.79 | 68.75 70.44 72.86 75.8 78.95 80.64 82.92 84.97 87.83 89.52 92.23 94.22 | 97.66 100.31 102.8 105.37 108.89 110.58 112.49 114.25 116.52 119.24 121.22 123.05"
  dis' e'! d' es' \once \override Beam.positions = #'(-3.0 . -3.7) c' des' a bes g es f g |
  as g f es b! c' as es e'! 
  % facsimile only: begin
  \once \omit Accidental
  % facsimile only: end
  f' es' c' |
  as g f es \once \override Beam.positions = #'(4.1 . 3.0) b! c' as es e'! 
  % facsimile only: begin
  \once \omit Accidental
  % facsimile only: end
  f' es' c' |
  a! ges f es b! c' a es 
  % facsimile only: begin
  \once \omit Accidental
  % facsimile only: end
  \once \override Beam.positions = #'(-1.8 . -2.9) f' ges' 
  % facsimile only: begin
  \once \omit Accidental
  % facsimile only: end
  es' c' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 36.57)) \euterpes-bars "38.93 68.39 97.66 125" \euterpes-places "10.27 13.21 15.7 18.34 21.28 23.33 25.31 27.52 30.16 33.31 35.37 37.35 | 41.16 44.1 46.89 48.8 51.8 54.01 56.06 58.19 60.24 62.52 64.42 66.55 | 69.78 72.5 75.28 77.85 80.79 82.92 85.19 87.17 89.45 91.79 94 96.2 | 99.65 102.29 104.19 106.69 109.48 111.61 113.44 115.71 117.7 119.68 121.73 123.57"
  a! ges f es \once \override Beam.positions = #'(3.9 . 3.1) b! c' a es 
  % facsimile only: begin
  \once \omit Accidental
  % facsimile only: end
  \once \override Beam.positions = #'(-1.9 . -3.0) f' ges' 
  % facsimile only: begin
  \once \omit Accidental
  % facsimile only: end
  es' c' |
  \once \override Beam.positions = #'(-2.4 . -1.3) des' e'! f' c'' \once \override Beam.positions = #'(-0.8 . -0.8) bes' bes' bes' bes' \once \override Beam.positions = #'(-0.8 . -0.8) bes' bes' bes' bes' |
  c' d'! es' bes' as' as' as' as' as' as' as' as' |
  es fis! g f' es' es' es' es' es' es' es' es' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 48.41)) \euterpes-bars "35 65.34 95.28 124.59" \euterpes-places "9.54 12.77 14.6 16.95 19.89 21.79 23.85 25.83 27.59 29.5 31.92 33.9 | 37.35 39.11 41.68 44.61 47.33 49.02 51.88 53.86 56.5 59.07 61.78 63.76 | 67.87 69.63 72.2 75.14 77.56 79.32 82.26 84.24 86.95 88.71 91.72 93.26 | 97.66 100.38 103.09 106.03 107.86 110.65 112.41 114.61 117.26 119.09 121.07 123.13"
  es' fis'! g' f'' es'' es'' es'' es'' es'' es'' es'' es'' |
  as' g' f' es' \once \override Beam.positions = #'(-0.8 . -1.8) b'! c'' as'! es' e''! f'' es'' c'' |
  as' g' f' es' \once \override Beam.positions = #'(-0.9 . -2.0) b'! c'' as'! es' e''! 
  % facsimile only: begin
  \once \omit Accidental
  % facsimile only: end
  f'' es'' c'' |
  \once \override Beam.positions = #'(-1.9 . -3.3) bes' f' des' bes \once \override Beam.positions = #'(-0.2 . -1.2) c'' des'' bes' f' e''! 
  % facsimile only: begin
  \once \omit Accidental
  % facsimile only: end
  f'' des'' c'' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 61.07)) \euterpes-bars "39.04 67.51 96.16 124.74" \euterpes-places "10.13 12.77 15.7 18.64 20.77 23.63 25.76 27.66 30.74 32.8 34.93 37.13 | 41.24 43.15 46.37 48.65 50.85 52.98 54.89 56.94 59.14 61.12 63.25 65.6 | 70 72.94 74.92 78 79.98 81.96 84.09 86.29 88.27 90.18 92.6 94.51 | 97.81 100.89 103.9 105.88 108.82 110.8 112.85 114.91 117.11 119.02 121.14 123.27"
  \once \override Beam.positions = #'(-1.9 . -3.4) bes' f' des' bes \once \override Beam.positions = #'(0.2 . -1.3) c'' des'' bes' f' e''! 
  % facsimile only: begin
  \once \omit Accidental
  % facsimile only: end
  f'' des'' bes' |
  \once \override Beam.positions = #'(-0.8 . -2.1) es'' c'' as' 
  % facsimile only: begin
  \once \omit Accidental
  % facsimile only: end
  es' c' es' as' c'' \once \override Beam.positions = #'(-0.8 . -2.0) es'' c'' as' es' |
  \once \override Beam.positions = #'(-0.8 . -1.9) des'' bes' g' es' 
  % facsimile only: begin
  \once \omit Accidental
  % facsimile only: end
  \once \override Beam.positions = #'(-2.4 . -1.0) des' es' g' bes' \once \override Beam.positions = #'(-0.8 . -1.9) des'' bes' g' es' |
  c'' as' es' c' as c' es' as' c'' as' es' c' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 74.89)) \euterpes-bars "36.76 66.15 96.27 124.89" \euterpes-places "10.27 13.13 16.14 17.98 21.06 23.04 25.09 27.15 29.06 31.33 33.53 35.29 | 38.01 41.02 43.81 46.74 49.46 51.44 53.49 55.47 57.97 60.24 62.15 64.13 | 67.87 70.51 73.45 76.61 79.54 81.37 83.43 85.48 88.05 89.96 92.45 94.36 | 98.76 101.7 104.71 106.76 108.74 110.73 113 114.98 116.89 119.09 121.22 123.2"
  \once \override Beam.positions = #'(-1.8 . -3.3) bes' f' des' 
  % facsimile only: begin
  \once \omit Accidental
  % facsimile only: end
  bes \once \override Beam.positions = #'(-4.4 . -3.1) f bes des' f' \once \override Beam.positions = #'(-1.8 . -3.1) bes' f' des' bes |
  g' es' des' bes \stemDown \once \override Beam.positions = #'(-5.0 . -3.4) es bes des' es' \stemNeutral \once \override Beam.positions = #'(-1.9 . -3.3) g' es' des' bes |
  g' e'! des' bes \once \override Beam.positions = #'(3.5 . 4.9) e! bes des' e' \once \override Beam.positions = #'(-2.2 . -3.3) g' e' des' bes |
  e'! cis' bes g \once \override Beam.positions = #'(3.8 . 2.8) cis' bes g e \once \override Beam.positions = #'(3.3 . 2.4) bes g e 
  % facsimile only: begin
  \once \omit Accidental
  % facsimile only: end
  cis |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 84.81)) \euterpes-bars "37.46 66.85 95.9 124.96" \euterpes-places "9.47 11.37 13.35 15.12 18.42 20.18 23.41 25.54 27.3 30.38 32.14 35.37 | 38.96 41.02 43.22 46.15 48.58 50.63 52.76 55.77 57.82 59.73 62.66 64.57 | 68.61 70.66 72.86 74.92 77.12 79.54 81.59 84.02 86.88 88.86 91.94 94 | 98.84 100.67 102.87 104.64 107.13 109.62 111.31 113.95 116.6 118.5 121.44 123.49"
  \once \override Beam.positions = #'(1.1 . 2.1) d e fis g \once \override Beam.positions = #'(2.7 . 3.2) gis a ais b c' cis' d' dis' |
  fis' e' d' cis' \once \override Beam.positions = #'(3.6 . 2.2) c'^\markup { \fontsize #-0.9 \italic \bold "rall." } a e dis \once \override Beam.positions = #'(2.6 . 2.9) e g fis! a |
  \once \override Beam.positions = #'(-4.1 . -2.9) g-\tweak extra-offset #'(-2.3 . -2.4) ^\markup { \fontsize #-0.9 \italic \bold "a tempo." } b d' g'' \once \override Beam.positions = #'(-4.2 . -4.6) g e'' fis d'' \once \override Beam.positions = #'(4.1 . 5.1) eis fis e'! d' |
  \once \override Beam.positions = #'(-4.1 . -3.0) gis a c' e'' \once \override Beam.positions = #'(-5.0 . -5.0) fis d'' e c'' \once \override Beam.positions = #'(3.3 . 4.1) cis d c'! b |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 100.88)) \euterpes-bars "37.06 66.66 96.67 124.89" \euterpes-places "9.32 11.52 13.57 16.07 18.2 20.91 22.89 25.09 28.18 30.67 32.87 35.15 | 38.6 41.75 43.88 46.3 48.58 50.92 53.2 55.33 57.67 60.1 62.3 64.5 | 68.24 71.62 73.96 76.39 78.73 81.01 83.21 85.56 87.91 90.25 92.45 94.8 | 97.96 100.09 102.21 104.71 106.91 109.4 111.68 113.95 116.16 118.43 120.56 122.76"
  b' d' b b' c'' d' b' d' \once \override Beam.positions = #'(-2.8 . -4.3) gis' a' c' fis |
  \once \override Beam.positions = #'(-4.7 . -5.1) a' eis fis c' \once \override Beam.positions = #'(-4.4 . -4.4) a' c' fis a' \once \override Beam.positions = #'(-2.8 . -3.3) b' c' a' b |
  \once \override Beam.positions = #'(5.6 . 4.0) g' cis d e \once \override Beam.positions = #'(-5.5 . -3.3) d d' g' a' \once \override Beam.positions = #'(-4.7 . -4.7) b' fis a' g |
  \once \override Beam.positions = #'(-0.0 . -1.2) b' e'' d'' g' \once \override Beam.positions = #'(-2.0 . -2.3) c'' b' d' a' \once \override Beam.positions = #'(-2.8 . -3.2) g' b e' d' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 113.58)) \euterpes-bars "39.55 69.6 97.63 125.07" \euterpes-places "10.64 13.57 16.14 18.34 20.69 23.85 26.12 28.25 30.52 32.95 35.15 37.5 | 41.02 43.88 46.15 49.31 51.51 54.15 56.13 58.63 60.98 63.54 65.6 67.95 | 71.25 73.08 75.36 77.93 79.83 82.4 84.68 87.02 89.67 91.87 94.14 96.05 | 98.84 101.04 103.24 105.37 107.86 110.06 112.41 114.61 116.74 118.65 121 123.27"
  \once \override Beam.positions = #'(-4.3 . -3.5) gis f' e' b \once \override Beam.positions = #'(-2.2 . -2.0) a' gis' d' c'' \once \override Beam.positions = #'(-4.0 . -4.4) b' gis f' e' |
  \once \override Beam.positions = #'(3.0 . 2.0) a dis e fis! \once \override Beam.positions = #'(-5.0 . -3.2) e a fis' e' c' e' fis'' e'' |
  \once \override Beam.positions = #'(-1.4 . -2.9) c'' a' e' c' b d g b \once \override Beam.positions = #'(-2.4 . -1.1) d' fis' g' b' |
  e'' d'' a' c'' \once \override Beam.positions = #'(-2.0 . -2.8) fis' a' c' e' \once \override Beam.positions = #'(3.8 . 4.4) a c' fis d' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 126.78)) \euterpes-bars "37.79 69.12 97.37 125.18" \euterpes-places "9.54 11.81 13.94 16.51 18.56 20.99 23.55 25.61 28.32 30.67 33.97 36.1 | 40.36 42.56 44.98 47.03 49.46 51.58 54.01 56.35 59.36 61.71 64.64 67.29 | 70.74 73.01 75.28 77.85 80.05 82.26 84.38 86.95 89.3 91.5 93.85 96.05 | 98.69 100.82 102.87 105 107.2 109.18 111.31 114.39 116.6 118.87 121.07 123.57"
  \once \override Beam.positions = #'(-4.1 . -3.0) g b d' g'' \once \override Beam.positions = #'(-4.2 . -4.6) g e'' fis d'' \once \override Beam.positions = #'(4.1 . 5.0) eis fis e'! d' |
  \once \override Beam.positions = #'(-4.3 . -3.1) gis a c' e'' \once \override Beam.positions = #'(-4.8 . -5.1) fis d'' e c'' \once \override Beam.positions = #'(3.3 . 4.2) cis d c'! b |
  \once \override Beam.positions = #'(-3.1 . -5.4) b' d' b d g b' c'' d' \once \override Beam.positions = #'(-3.6 . -4.4) b' b g' g |
  \once \override Beam.positions = #'(-3.7 . -5.7) a' d' c' d \once \override Beam.positions = #'(-4.6 . -6.0) fis a' b' c! \once \override Beam.positions = #'(-5.2 . -5.6) a' d fis' a |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 141.87)) \euterpes-bars "36.14 64.5 93.7 124.85" \euterpes-places "9.39 11.81 14.24 16.58 19 21.72 23.48 25.24 27.74 29.79 32.07 34.19 | 37.72 39.7 41.9 44.03 47.18 49.46 51.66 53.56 56.06 58.19 60.32 62.44 | 65.97 68.09 70.22 72.64 74.92 77.05 79.76 82.26 84.46 86.73 89.3 91.43 | 95.46 97.52 100.16 102.65 105.44 107.94 110.43 112.78 115.05 117.48 120.04 122.32"
  \once \override Beam.positions = #'(4.0 . 5.1) g d e fis' \once \override Beam.positions = #'(-5.7 . -5.1) g' d g b' \once \override Beam.positions = #'(-4.7 . -3.9) a' fis a d'' |
  \once \override Beam.positions = #'(5.5 . 3.4) g' d e fis \once \override Beam.positions = #'(-4.2 . -2.9) g b d' g' \once \override Beam.positions = #'(-2.3 . -2.3) fis' d' e' fis' |
  g' b' g' e' \once \override Beam.positions = #'(-2.7 . -3.1) d' g' d' b c' a fis d' |
  \once \override Beam.positions = #'(3.2 . 5.3) g d e fis' \once \override Beam.positions = #'(-5.7 . -4.8) g' d g b' \once \override Beam.positions = #'(-2.3 . -2.3) a' d' fis' a' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 155.47)) \euterpes-bars "34.12 60.46 86.25 109.37 123.86" \euterpes-places "9.47 11.59 13.57 15.78 18.12 20.18 21.94 24.07 26.05 28.18 30.23 32.51 | 35.59 39.11 41.24 43.59 45.64 47.91 49.68 51.8 53.86 56.79 58.85 | 61.93 63.84 66.04 67.87 70.22 71.98 74.4 76.31 78.44 80.49 82.84 84.82 | 87.69 91.46 94 97.37 99.65 101.77 103.9 105.81 107.86 | 110.95 114.18 116.75 120.63"
  \once \override Beam.positions = #'(-3.2 . -4.5) g' d' e' fis \once \override Beam.positions = #'(-4.3 . -3.6) g d' g' b \once \override Beam.positions = #'(-3.7 . -2.1) a d'' fis'' a'' |
  \once \override Beam.positions = #'(-2.8 . -2.9) g''8 cis'16 g'' \once \override Beam.positions = #'(-2.3 . -2.0) d' g'' e' g'' d' g'' c' g'' |
  \once \override Beam.positions = #'(-3.5 . -3.9) b g'' a g'' \once \override Beam.positions = #'(-4.3 . -4.7) g g'' fis g'' \stemDown \once \override Beam.positions = #'(-5.1 . -6.1) e \stemNeutral g'' \stemDown d \stemNeutral g'' |
  g4 r8 d \tupletUp \once \override Hairpin.to-barline = ##f \once \omit TupletBracket \once \override TupletNumber.extra-offset = #'(0.3 . -2.1) \tuplet 6/4 { \once \override Beam.positions = #'(-4.2 . -2.4) g16(\< b d' g' b' d'' } |
  g''8)\! r r4 r \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
