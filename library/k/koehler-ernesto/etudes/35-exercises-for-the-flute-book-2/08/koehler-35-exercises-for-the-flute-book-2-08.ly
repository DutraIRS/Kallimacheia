\version "2.26.0"

% Ernesto Koehler, 35 Exercises for the Flute, Op. 33, Book II, No. 8 (Carl Fischer, 1905), printed page 12 to 13.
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
  left-margin = 9.65\mm
  right-margin = 9.65\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 10.16\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 12
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #-0.2 \lower #3.5 \bold \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \raise #4.54 \with-dimensions #'(0 . 0) #'(-4.54 . 0) \fill-line { \line { \hspace #1.31 \bold \fontsize #-2.5 "9089_18" } "" }
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #3.2 \bold \fromproperty #'page:page-number-string \hspace #0.6 } } % printed page number
  oddFooterMarkup = \markup \raise #5.25 \with-dimensions #'(0 . 0) #'(-5.25 . 0) \fill-line { \line { \hspace #0.81 \bold \fontsize #-2.5 "9089_18" } "" }
}

\header {
  tagline = ##f
}

\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #6.5 "8." } \fixed c' {
  \autoBreaksOff
  \override Slur.details.region-size = #9 % over a high note, not through it
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 9.11)) \euterpes-bars "19.3 36.44 51.29 70.11 85.73 103.02 118.89" \euterpes-places "11.31 14.08 16.85 | 20.94 23.2 26.05 28.45 31.3 33.85 | 38.01 42.17 44.87 48.81 | 53.26 56.62 58.95 62.02 64.72 67.27 | 71.72 76.53 79.16 81.93 | 86.38 88.94 91.64 94.41 96.96 99.44 | 103.68 106.3 109.07 111.77 114.33 117.1"
  \override BreathingSign.text = \markup \fontsize #0.6 ")" \time 3/4 \clef treble \key f \major \once \override Score.MetronomeMark.font-size = #2 \once \override Score.MetronomeMark.extra-offset = #'(0.8 . -0.0) \tempo "Tempo di Valse moderato." \autoBreaksOff \partial 4. \once \override Beam.positions = #'(-3.3 . -2.3) a8(-\tweak extra-offset #'(-1.2 . -1.2) _\markup { \fontsize #-1 \italic \bold "con eleganza." } d' e' |
  \once \override Beam.positions = #'(-1.2 . 0.2) f' a' d''\< e'' f'' g''\! |
  a''4.) e''8( f'')[\> cis''(] |
  \once \override Beam.positions = #'(-1.1 . -2.6) d'') gis'( a') e'( f') d'(\! |
  a'4.) \once \override Beam.positions = #'(-0.3 . -0.3) a'8(-\tweak extra-offset #'(-0.2 . -0.7) \p bes' a' |
  g' e' a) g'( a' g' |
  f' d' a) f'( g' f' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.69)) \euterpes-bars "30.06 50.49 71.35 88.06 109.7 125.42" \euterpes-places "9.41 12.84 16.93 20.21 23.35 26.92 | 32.83 37.17 40.49 43.78 47.21 | 52.24 55.3 58.29 61.58 64.93 68.66 | 73.11 78.29 81.42 85.51 | 89.67 93.83 97.18 100.39 103.89 106.96 | 111.19 116.74 119.65 123.08"
  \once \override Beam.positions = #'(-3.5 . -4.0) e' d' gis) d'( e' d' |
  cis'4) r8 \once \override Beam.positions = #'(-3.4 . -2.3) a( d'\< e' |
  \once \override Beam.positions = #'(-1.3 . 0.1) f' a' d'' e'' f'' g''\! |
  a''4.) e''8( f'')[-\tweak extra-offset #'(0.00 . -0.62) \> cis''(] |
  \once \override Beam.positions = #'(-1.2 . -2.3) d'') gis'( a') e'( f') d'(\! |
  a'4.) a'8(\p c'' bes' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 43.39)) \euterpes-bars "23.57 40.49 59.83 74.75 94.52 108.82 125.42" \euterpes-places "9.41 11.97 14.08 16.42 18.9 21.6 | 24.95 27.36 30.42 32.98 35.75 38.23 | 42.1 46.11 49.1 52.09 54.87 57.78 | 61.43 66.03 69.75 72.52 | 77.48 80.47 83.25 86.75 89.16 92 | 96.16 100.68 104.11 106.74 | 110.46 112.87 115.2 118.19 120.89 123.16"
  g' d' bes) g'( bes' a' |
  \once \override Beam.positions = #'(-3.5 . -2.9) f' d' a) f'( a' g' |
  \once \override Beam.positions = #'(-4.1 . -3.1) e' cis' g) e'( g' f' |
  d'4.) \once \override Beam.positions = #'(-2.3 . -2.4) d'8(-\tweak extra-offset #'(-2.0 . 0.4) \f es' d' |
  \once \override Beam.positions = #'(3.8 . 3.7) c'! a d fis a c' |
  d''4.) \once \override Beam.positions = #'(-2.3 . -2.3) d'8( es' d' |
  bes g d g bes d' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 55.94)) \euterpes-bars "25.13 46.88 65.66 86.06 104.77 125.71" \euterpes-places "9.7 15.25 19.04 22.03 | 27.58 30.57 34.07 38.45 41.22 44.21 | 48.59 51.66 54.65 57.93 60.7 63.4 | 67.49 70.7 74.27 77.05 80.99 84.05 | 88.06 91.5 95.07 98.79 101.49 | 106.67 110.02 112.58 116.37 119.73 122.94"
  d''4.) d''8(\p es'' d'') |
  cis''( a'' a''^.) c''( d'' c'') |
  bes'( g'' g''^.) bes'( c'' bes') |
  a'( bes' b' c'' cis'' d'' |
  d'4) r8 \once \override Beam.positions = #'(-0.9 . -0.9) g'(-\tweak extra-offset #'(-0.6 . 0) \f as' g' |
  \once \override Beam.positions = #'(-4.2 . -3.5) f' d' g d' f' g' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 69.90)) \euterpes-bars "23.82 43.7 58.7 78.98 98.9 121.22" \euterpes-places "9.7 14.66 18.24 21.16 | 26.41 29.55 32.54 35.24 38.16 41.15 | 45.45 50.2 53.84 56.47 | 61.58 64.5 67.34 70.92 73.69 76.53 | 81.57 84.78 87.26 90.32 93.46 96.23 | 101.41 104.99 108.64 111.63 115.35 119.36"
  g''4.) \once \override Beam.positions = #'(-0.8 . -0.9) g'8( as' g' |
  \once \override Beam.positions = #'(-3.9 . -3.6) es' c' g c' es' g' |
  g''4.) \once \override Beam.positions = #'(-0.9 . -0.9) g'8(\p as' g') |
  \once \override Beam.positions = #'(-1.3 . -1.3) fis'( d'') d''^. f'( g' f') |
  \once \override Beam.positions = #'(-1.9 . -2.1) es'( c'')-\tweak extra-offset #'(2.0 . -0.3) _\markup { \fontsize #-0.6 \italic \bold "allargando." } c''^. es'( f' es') |
  \once \override Beam.positions = #'(-2.3 . -1.3) des'([ as') fis'^. g']^. es''8.\fermata( d''16) |
  \key c \major \bar "||"
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 84.04)) \euterpes-bars "35.86 65.92 95.61 125.6" \euterpes-places "6.93 10.14 13.28 16.34 19.48 22.62 26.78 29.69 32.61 | 37.57 41.15 44.07 47.35 50.27 53.7 56.84 59.83 63.18 | 67.71 70.48 73.47 76.97 80.69 83.47 86.6 89.59 92.44 | 97.47 100.39 103.82 106.96 110.1 113.74 116.74 120.09 122.94"
  \tupletUp \once \omit TupletBracket \once \override TupletNumber.extra-offset = #'(-0.1 . -2.0) \tuplet 3/2 { \once \override Beam.positions = #'(-0.9 . -1.2) c''8[-\tweak extra-offset #'(-0.1 . -0.0) ^\markup { \fontsize #-0.4 \italic \bold "a tempo." }^>-\tweak extra-offset #'(0.5 . -0.8) _\markup { \italic "espressivo." } \once \override BreathingSign.extra-offset = #'(0.25 . 2.50) \breathe e'( g')] } \once \override TupletNumber.extra-offset = #'(-0.2 . -2.3) \tuplet 3/2 { \once \override Beam.positions = #'(-0.9 . -1.4) e''^> e'( g') } \once \override TupletNumber.extra-offset = #'(-0.5 . -1.5) \tuplet 3/2 { \once \override Beam.positions = #'(-1.0 . -1.3) b'!^> e'( g') } |
  \once \override TupletNumber.extra-offset = #'(0.0 . -1.8) \tuplet 3/2 { \once \override Beam.positions = #'(-0.9 . -1.3) d''^> e'( g') } \once \override TupletNumber.extra-offset = #'(-0.4 . -2.0) \tuplet 3/2 { \once \override Beam.positions = #'(-0.9 . -1.3) c''^> e'( g') } \once \override TupletNumber.extra-offset = #'(-0.1 . -1.9) \tuplet 3/2 { \once \override Beam.positions = #'(-1.4 . -1.3) a'^> e'( g') } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.6 . -4.0) a'^> b( g } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { f b g } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.6 . 3.3) d b g } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.7 . -4.1) a')^> b( g } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.9 . 3.2) f b g } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.7 . 3.2) d b g } |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 100.08)) \euterpes-bars "36.04 65.7 95.5 125.34" \euterpes-places "6.93 10.29 13.64 16.85 20.28 23.49 26.7 29.62 32.83 | 37.72 41.08 43.92 47.28 50.34 53.48 56.32 59.68 63.04 | 67.49 70.19 73.47 76.75 80.47 83.25 86.31 89.38 92.51 | 97.47 100.25 103.68 106.96 109.95 113.67 116.81 120.02 123.01"
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.2 . -1.3) g')[^> \once \override BreathingSign.extra-offset = #'(-0.27 . 1.24) \breathe e'( g')] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.0 . -1.4) e''^> e'( g') } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.0 . -1.3) b'^> e'( g') } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-0.9 . -1.3) d''^> e'( g') } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.0 . -1.3) c''^> e'( g') } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.1 . -1.3) a'^> e'( g') } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.8 . -4.0) a'^> b( g } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.9 . 3.2) f b g } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(3.0 . 3.3) d b g) } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.6 . -4.0) a'^> b( g } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.8 . 3.1) f b g } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.2 . 2.8) d b g) } |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 113.86)) \euterpes-bars "34.07 64.53 97.88 125.42" \euterpes-places "6.93 9.92 13.28 16.34 19.33 22.4 25.1 28.16 31.37 | 36.63 39.54 42.68 45.89 48.81 52.09 56.03 59.02 62.16 | 66.39 70.55 73.4 76.9 79.96 83.68 87.77 90.83 94.99 | 99.74 102.51 105.43 108.64 111.48 114.11 117.1 120.02 122.43"
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.2 . -1.2) g'^> e'( g') } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-0.9 . -1.2) e''^> e'( g') } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.0 . -1.3) d''^> e'( g') } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.9 . -4.1) cis''^> a( g } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.4 . 2.9) e a g } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.2 . 2.9) cis a g) } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-3.0 . -4.2) b'8^> gis(\< a } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.8 . -1.8) cis' e' g'! } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-0.9 . -0.0) gis' a' cis''\! } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-0.9 . -1.2) d'') f'( a') } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-0.9 . -1.2) f''^> f'( a') } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-0.8 . -1.2) e''^> f'( a') } |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 127.90)) \euterpes-bars "36.99 70.99 99.37 125.64" \euterpes-places "8.17 10.87 14.3 17.95 20.94 24.08 27.94 31.23 34.44 | 39.69 43.48 46.62 50.56 54.06 57.71 61.43 64.72 68.58 | 72.74 75.51 78.8 81.72 84.78 87.62 90.62 93.83 96.89 | 101.05 103.75 106.59 109.37 111.92 114.77 117.68 120.53 123.23"
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.8 . -3.7) dis''^> b( a } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.6 . 2.9) fis b a } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.6 . 3.3) dis b a) } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.8 . -4.1) cis''^> ais( b } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.2 . -1.3) dis'\< fis' a'! } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { ais' b' dis''\! } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(0.1 . -0.9) e'')[^>-\tweak extra-offset #'(-1.4 . 0) \f \once \override BreathingSign.extra-offset = #'(-0.12 . 3.40) \breathe b'( g'] } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-3.0 . -4.0) e' b g } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.9 . 3.4) e b g) } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(0.1 . -0.9) e''^> b'( g' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-3.1 . -4.1) e' b g } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.7 . 3.3) e b g) } |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 142.85)) \euterpes-bars "36.7 67.63 96.96 125.2" \euterpes-places "6.93 10.8 14.37 17.36 20.43 24.08 27.51 30.86 33.71 | 38.09 42.02 45.89 48.74 51.29 55.16 58.95 61.94 64.79 | 69.17 72.45 75.29 78.14 81.42 84.71 88.57 91.49 94.41 | 98.57 101.56 104.55 107.76 110.83 113.74 117.32 120.02 122.94"
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e'' cis''( bes' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.3 . -2.7) g' e' cis'-\tweak extra-offset #'(2.1 . -1.1) _\markup { \italic "un poco rit." } } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { bes g' e') } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { e''^> cis''( bes' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.4 . -2.8) g' e' cis' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-3.2 . -1.9) bes g' e') } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d'^>_\markup { \fontsize #-0.6 \italic \bold "dolce a tempo." } b( d') } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.5 . -3.5) b'^> b( d') } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.6 . -3.4) fis'^> b( d') } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.5 . -3.2) a'^> b( d') } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.9 . -3.6) g'^> b( d') } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-3.0 . -3.4) e'^> b( d') } |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 158.38)) \euterpes-bars "36.15 66.1 95.39 125.42" \euterpes-places "7.37 10.58 13.72 17.58 20.65 23.86 27.29 30.28 33.42 | 38.16 40.78 44.36 47.79 50.78 54.21 57.2 60.12 63.33 | 67.78 70.92 73.84 76.46 79.75 82.52 86.46 89.38 92.44 | 96.89 100.1 103.02 106.67 109.51 112.72 116.01 119.14 122.65"
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.6 . -3.4) e'^> c'( a } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(3.2 . 3.9) fis c' a } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(3.5 . 3.8) d c' a) } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.7 . -3.7) e'^> c'( a } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(3.4 . 3.9) fis c' a } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(3.3 . 3.8) d c' a) } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { d'^> b( d') } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.7 . -3.2) b'^> b( d') } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.8 . -3.2) fis'^> b( d') } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.7 . -3.4) a'^> b( d') } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.7 . -3.5) g'^> b( d') } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.8 . -3.5) e'^> b( d') } |
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 10.48)) \euterpes-bars "33.39 62.15 96.92 124.76" \euterpes-places "6.47 9.57 12.6 16.28 19.09 21.96 24.98 27.93 30.74 | 35.09 37.89 40.99 44.6 47.4 50.5 53.16 56.25 59.28 | 63.7 66.58 70.56 74.47 78.52 81.77 85.68 88.92 92.76 | 97.55 100.79 104.48 108.46 112.67 115.54 119.08 121.96"
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.1 . -3.5) e'^> c'( a } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(3.0 . 3.5) fis c' a } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(3.0 . 3.6) d c' a) } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.4 . -3.7) e'8^> c'( a } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(3.3 . 3.9) fis c' a } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(3.0 . 3.6) d c' a) } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.3 . 1.2) g8_>-\tweak extra-offset #'(-1.0 . 0.8) ^\markup { \italic "risoluto." } d( es) } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(3.2 . 2.1) bes_. fis( g) } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-3.0 . -3.5) es'^> a( bes!) } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.9 . -2.5) g'8^> d'( es') } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-0.8 . -1.2) bes'^> fis'( g') } g''8^> r |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 24.97)) \euterpes-bars "38.79 65.93 97.71 125.14" \euterpes-places "6.78 10.1 13.79 17.77 21.75 24.78 28.47 31.78 34.81 | 39.45 42.33 46.53 49.93 54.28 57.15 60.18 63.12 | 67.62 70.43 74.33 77.14 80.82 83.77 87.46 91.3 94.25 | 98.38 101.55 105.16 108.11 112.24 115.12 118.58 122.44"
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.4 . 1.3) g_> d( es) } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { bes_> fis( g) } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-3.0 . -3.6) es'^> a( bes) } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.9 . -2.2) g'8^> d'( es') } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-0.9 . -1.3) bes'^> fis'( g') } g''8^> r |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.2 . 1.3) g8_> d( es) } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(3.5 . 2.2) c'_> fis( g) } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.9 . -3.4) es'^> b!( c') } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.9 . -2.5) g'8^> d'( es') } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-0.9 . -1.2) c''^> fis'( g') } g''8 r |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 38.85)) \euterpes-bars "38.49 64.38 96.13 125.29" \euterpes-places "6.64 9.96 14.09 16.96 20.72 23.67 27.43 31.05 34.29 | 39.16 42.18 45.8 48.67 52.58 55.53 58.33 61.39 | 66.89 71.16 73.74 77.43 81.12 84.81 87.39 90.19 93.36 | 97.93 100.96 103.68 107.52 110.54 113.35 116.59 119.76 122.78"
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.3 . 1.2) g_> d( es) } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(3.5 . 2.5) c'_> fis( g) } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.7 . -3.5) es'^> b!( c') } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.8 . -2.4) g'^> d'( es') } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-0.9 . -1.3) c''^>^. fis'( g') } g''^> r |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { gis''(^> f''! d'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-0.1 . -1.3) b'! gis' f'! } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.0 . 0.1) gis' b' d'') } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { f''(^> d'' b' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.0 . -2.2) gis' f' d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-1.2 . -0.1) f' gis' b') } |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 53.90)) \euterpes-bars "35.1 65.63 99.08 125.29" \euterpes-places "6.86 10.1 14.53 17.55 20.35 23.23 26.33 28.98 32.23 | 37.02 41 44.25 46.98 49.85 53.83 56.86 59.88 63.2 | 68.66 71.46 74.7 77.8 82.08 85.17 89.01 92.33 95.2 | 99.7 102.65 105.6 109.29 112.17 114.82 117.92 120.72 123.01"
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(0.1 . -0.9) d''(^> b' gis' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.3 . -3.2) f' d' b } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.5 . -1.2) d' f' gis') } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-0.1 . -1.2) b'8(^> gis' f' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.8 . -3.9) d' b gis } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { b d' f') } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-0.9 . -2.2) gis'(^> f' d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(3.2 . 1.9) b gis f } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-4.1 . -2.9) gis b d') } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { f'(^> d' b } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.3 . 1.8) gis f d } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(2.0 . 3.4) f gis b) } |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 68.29)) \euterpes-bars "37.83 69.25 98.82 120.76" \euterpes-places "6.49 10.55 13.79 17.7 21.61 24.7 28.54 31.56 35.54 | 40.49 43.66 47.64 50.37 53.54 56.56 60.62 63.72 66.74 | 70.87 73.97 76.77 80.82 83.85 86.94 89.89 93.66 96.46 | 101.84 106.19 108.99 113.12 117.55"
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a( ais b } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-3.0 . -2.6) c'\< cis' d' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.4 . -1.3) dis' e' f'! } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { fis' g' gis' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a' d'' e'' } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { f''! e'' d''\! } |
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { a'') g''^. e''^. } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(0.1 . -0.9) \once \override TextSpanner.bound-details.left.text = \markup { \italic \bold \fontsize #-0.4 "rit." \hspace #5.12 } \once \override TextSpanner.dash-period = #9.19 \once \override TextSpanner.dash-fraction = #0.103 \once \override TextSpanner.thickness = #2.4 \once \override TextSpanner.bound-details.right.padding = #0.41 \once \override TextSpanner.bound-details.left.stencil-align-dir-y = #DOWN \once \override TextSpanner.direction = #DOWN \once \override TextSpanner.extra-offset = #'(-0.28 . 0.40) cis''\startTextSpan^. a'^. g'^. } \once \omit TupletNumber \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(-2.0 . -3.5) e'^. cis'^. a^. } |
  \tupletDown \once \override TupletNumber.extra-offset = #'(0.2 . 1.2) \tuplet 3/2 { \once \override Beam.positions = #'(2.8 . 3.2) gis bes a } f'4.(\(\fermata e'8\stopTextSpan) |
  \key f \major \once \override Score.MetronomeMark.font-size = #2 \once \override Score.MetronomeMark.extra-offset = #'(-0.4 . 0.6) \tempo "Tempo I." \bar "||"
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 83.64)) \euterpes-bars "30.6 57.37 77.87 104.79 125.37" \euterpes-places "9.29 14.04 18.44 22.57 26.92 | 32.67 37.02 40.93 45.06 49.34 53.39 | 58.85 64.97 69.1 73.97 | 79.64 84.81 88.94 92.92 96.9 101.18 | 106.93 112.98 117.18 121.46"
  d'4\) r8 \once \override Beam.positions = #'(-3.8 . -2.1) a( d' e' |
  \once \override Beam.positions = #'(-1.3 . 0.2) f'\< a' d'' e'' f'' g''\! |
  a''4.) e''8( f'')[\> cis''(] |
  \once \override Beam.positions = #'(-0.9 . -2.5) d'') gis'( a') e'( f') d'(\! |
  a'4.) a'8(\p bes' a' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 98.80)) \euterpes-bars "31.49 55.2 79.75 101.32 125.22" \euterpes-places "9 12.83 16.89 20.21 24.19 27.95 | 33.26 36.87 40.93 44.32 48.08 52.14 | 57.08 60.99 65.93 69.39 73.08 77.21 | 82.3 87.18 90.78 94.47 97.79 | 103.39 106.93 110.76 114.6 117.99 122.05"
  \once \override Beam.positions = #'(-3.6 . -2.9) g' e' a) g'( a' g' |
  \once \override Beam.positions = #'(-3.5 . -2.9) f' d' a) f'( g' f' |
  e'-\tweak extra-offset #'(1.3 . 0) _\markup { \italic "rit." } d' gis) d'( e' d' |
  \once \override Score.MetronomeMark.font-size = #2 \once \override Score.MetronomeMark.extra-offset = #'(3.2 . 1.5) \tempo "Tempo I." cis'4) r8 \once \override Beam.positions = #'(-3.6 . -2.2) a\<( d' e' |
  \once \override Beam.positions = #'(-1.3 . 0.4) f' a' d'' e'' f'' g''\! |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 111.43)) \euterpes-bars "27.06 53.8 72.82 99.48 125.33" \euterpes-places "9 14.53 18.58 23.67 | 28.76 34.07 37.9 41.74 45.8 50.07 | 55.46 60.84 64.82 69.02 | 74.63 78.98 82.96 86.87 91 95.35 | 101.25 105.16 109.51 113.49 117.7 121.6"
  a''4.)\> e''8( f'')[ cis''(]\! |
  \once \override Beam.positions = #'(-0.9 . -2.4) d'') gis'( a') e'( f') d'( |
  a'4.) a'8( c'' bes' |
  \once \override Beam.positions = #'(-3.4 . -2.0) g' d' bes) g'( bes' a' |
  \once \override Beam.positions = #'(-3.8 . -2.3) f' d' a) f'( a' g' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 127.38)) \euterpes-bars "37.46 46.57 77.69 87.76 118.29" \euterpes-places "9.22 15.04 19.69 24.41 28.76 33.26 | 40.26 | 48.67 53.17 58.33 64.01 68.29 73.23 | 81.12 | 89.97 94.84 99.56 104.27 108.92 113.49"
  \once \override Beam.positions = #'(-4.0 . -3.0) e' cis' g) e'( g' f') |
  d'2.-\tweak extra-offset #'(-2.9 . 0.8) ^\markup { \fontsize #2 \bold "Più lento." } |
  \once \override Beam.positions = #'(-4.0 . -2.4) e'8( bes a cis' e' a' |
  d'2.) |
  \once \override Beam.positions = #'(4.5 . 2.9) e'8( bes-\tweak extra-offset #'(0 . -1.1) _\markup { \fontsize #-1 \italic \bold "rall." } a g e a)\fermata |
  \key d \major \bar "||"
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 141.61)) \euterpes-bars "28.17 55.09 73.52 98.08 125.44" \euterpes-places "10.55 15.71 20.5 24.19 | 29.79 34.36 39.16 42.99 46.75 51.62 | 57.08 62.39 66.22 70.06 | 75.44 79.13 82.96 87.09 90.78 94.91 | 99.63 103.68 109.14 113.35 117.7 121.83"
  d4.-\tweak extra-offset #'(-0.80 . 0.30) ^\markup { \fontsize #2 \bold "Più vivo." }-\tweak extra-offset #'(-0.8 . -0.5) _\markup { \italic "con fuoco." } \once \override Beam.positions = #'(1.2 . 2.9) e8(\< fis! a |
  \once \override Beam.positions = #'(-2.2 . 0.0) d' fis'! b'! d'' e''\! fis''!) |
  d4. \once \override Beam.positions = #'(1.9 . 2.9) e8(-\tweak extra-offset #'(0.00 . -1.21) \< fis a |
  \once \override Beam.positions = #'(-2.3 . 0.1) d' fis' b' d'' e'' fis'')\! |
  \once \override Beam.positions = #'(-0.3 . -1.4) d''[^>-\tweak extra-offset #'(-0.6 . -0.5) \ff a'( gis' a')] cis''([^> a')] |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 156.95)) \euterpes-bars "34 58.85 83.77 97.64 117.2 125.2" \euterpes-places "10.32 14.16 19.32 23.01 26.99 30.68 | 36.06 39.67 44.47 48.16 51.69 55.53 | 60.69 64.38 69.32 72.86 76.77 80.6 | 85.47 90.17 94.57 | 100.8 105.1 109.9 114.4 | 119.5"
  \once \override Beam.positions = #'(-0.1 . -1.2) d''[^> a'( gis' a')] cis''([ a')] |
  \once \override Beam.positions = #'(-0.3 . -1.2) d''[^> a'( gis' a')] e''([ a')] |
  \once \override Beam.positions = #'(-0.2 . -1.2) fis''[^> a'( gis' a')] e''([ a')] |
  d''4 r r |
  \acciaccatura fis'8 fis''4^> r r8. d'16 |
  d'2.\fermata |
  \bar "|."
  }
  \layout { \context { \Score \omit BarNumber } }
}
