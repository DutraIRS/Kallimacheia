\version "2.26.0"

% Ernesto Koehler, 35 Exercises for the Flute, Op. 33, Book II, No. 1 (Carl Fischer, 1905), printed page 2.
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
  left-margin = 9.58\mm
  right-margin = 9.58\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 10.04\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 2
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #0.3 \lower #2.5 \bold \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \raise #5.64 \with-dimensions #'(0 . 0) #'(-5.64 . 0) \fill-line { \line { \hspace #1.31 \bold \fontsize #-2.5 "9089_18" } "" }
  oddHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \null
}

\header {
  tagline = ##f
}

\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(27.93 . -8.34) \bold \fontsize #7 "12"
  \translate #'(34.86 . -8.34) \fontsize #8.4 \override #'(line-width . 72.19) \justify-line { "Medium" "Difficult" "Exercises" }
  \translate #'(50.83 . -14.03) \bold \fontsize #4.2 \override #'(line-width . 25.52) \justify-line { "for" "the" "Flute." }
  \translate #'(102.60 . -19.43) \bold \fontsize #0.4 \override #'(line-width . 23.55) \justify-line { "ERNESTO" "KÖHLER." }
  \translate #'(104.21 . -22.56) \bold \fontsize #-0.4 \override #'(line-width . 17.06) \justify-line { "Op.33," "Book" "II." }
  % facsimile only: begin
  \translate #'(40.33 . -171.47) \bold \italic \fontsize #-1 \override #'(line-width . 46.53) \justify-line { "Published" "MCMV" "by" "Carl" "Fischer" "New" "York." }
  % facsimile only: end
}
\noPageBreak
\score {
  \new Staff \with { 
  %{ optimized only:
  instrumentName = \markup \bold \fontsize #6.5 "1."
  %}
  } \fixed c' {
  \autoBreaksOff
  \override Slur.details.region-size = #9 % over a high note, not through it
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 23.30)) \euterpes-bars "39.05 60.75 96.95 119.34" \euterpes-places "9.12 12.76 14.88 18.01 19.91 22.17 24.14 26.47 28.66 30.85 32.96 35.15 37.41 | 40.47 43.75 45.8 47.98 50.17 52.21 55.27 58.27 | 62.5 64.39 66.58 68.69 70.95 73.14 75.4 77.52 79.71 82.18 84.15 86.49 88.46 90.79 93.12 94.95 | 98.08 101.36 104.35 107.27 109.9 112.45 115.95"
  \override BreathingSign.text = \markup \fontsize #0.6 ")" \time 4/4 \clef treble \once \override Score.MetronomeMark.font-size = #2 \once \override Score.MetronomeMark.extra-offset = #'(0.5 . -0.3) \tempo "Allegro." \autoBreaksOff e'4~(-\tweak extra-offset #'(-0.6 . 0.0) \f-\tweak extra-offset #'(1.1 . 2.6) _\markup { \fontsize #1 \italic "risoluto." } \once \override Beam.positions = #'(-2.2 . -1.1) e'16 f' fis' a' g' e' c' g \once \override Beam.positions = #'(3.3 . 4.7) e g c' e' |
  g'4) a'16( b' c'' d'' e''4) r8 b' |
  \once \override Beam.positions = #'(-0.9 . -2.0) d''16(^> c'' g' e') \once \override Beam.positions = #'(-1.4 . -2.8) a'(^> g' e' c') \once \override Beam.positions = #'(-2.1 . -3.9) f'(^> e' c' g) \once \override Beam.positions = #'(4.2 . 3.0) d'_( c' g e) |
  g4~_( g16 fis f e d4) r |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 34.68)) \euterpes-bars "33.76 54.4 89.11 125.79" \euterpes-places "6.42 9.26 12.25 13.93 16.85 18.52 20.42 22.24 24.06 26.11 28.15 29.97 31.87 | 34.93 37.77 40.91 42.73 44.48 46.53 49.46 52.5 | 55.71 57.68 59.8 61.98 63.95 65.92 67.96 69.93 72.05 74.31 76.2 79.27 81.24 83.28 85.54 87.36 | 90.57 92.83 94.8 96.84 99.61 101.66 103.7 106.54 108.58 111.57 113.61 115.8 117.92 119.67 121.93 123.97"
  a'~( \once \override Beam.positions = #'(-1.2 . -0.2) a'16 gis' a' bes' \once \override Beam.positions = #'(-1.9 . -3.4) a' f' d' a \once \override Beam.positions = #'(-4.6 . -3.0) f a d' f' |
  a'4) b'!16( cis'' d'' e'' f''4) r8 fis'' |
  a''16( g'' e'' c'' \once \override Beam.positions = #'(-1.9 . -3.2) a' g' e' c' \once \override Beam.positions = #'(3.0 . 1.9) a g e dis \once \override Beam.positions = #'(2.9 . 4.6) e g c' e') |
  \once \override Beam.positions = #'(-2.9 . -4.0) g'( f' b g) \once \override Beam.positions = #'(-2.8 . -4.1) gis'( f' b g!) a'( g' f' d'-\tweak extra-offset #'(1.9 . 0.0) _\markup { \fontsize #-0.5 \italic "rall." } \stemDown \once \override Beam.positions = #'(-4.2 . -4.0) b g f e') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 49.21)) \euterpes-bars "44.59 85.25 125.79" \euterpes-places "6.27 9.33 11.81 15.31 17.72 20.35 22.75 25.01 27.71 30.26 32.89 35.44 37.85 40.18 42.51 | 46.53 48.71 51.27 53.67 56.08 58.56 60.89 63.59 65.85 68.4 70.88 73.29 75.62 78.25 80.73 83.06 | 86.85 90.43 92.83 95.24 97.86 100.12 102.68 106.1 108.44 111.06 113.4 116.09 118.65 120.98 123.39"
  \stemNeutral \once \override Beam.positions = #'(3.6 . 2.8) c'8 e16( g \once \override Beam.positions = #'(-3.2 . -4.2) d' c') g( c' \once \override Beam.positions = #'(-2.1 . -3.0) f' e') c'( e' \once \override Beam.positions = #'(-0.9 . -1.9) a' g') e'( g' |
  d'' c'' e'')( g'') d''( g'') c''( g'') \once \override Beam.positions = #'(-0.1 . -1.0) b'( g'') c''( g' \once \override Beam.positions = #'(4.5 . 3.0) e' c' g e |
  \once \override Beam.positions = #'(2.3 . 1.9) a8) c16( e \once \override Beam.positions = #'(3.1 . 2.9) b a) e( a \once \override Beam.positions = #'(-2.9 . -4.0) d' c') a( c' \once \override Beam.positions = #'(-2.0 . -3.1) f' e') c'( e' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 59.38)) \euterpes-bars "43.24 83.64 125.76" \euterpes-places "6.2 8.6 11.08 13.42 15.82 18.16 20.49 23.12 26.25 28.44 30.77 32.96 35.29 37.77 39.96 42.51 | 46.6 50.03 52.07 54.91 57.32 60.31 62.42 64.32 67.02 69.5 72.41 74.45 77.15 79.49 81.89 | 86.34 90.13 92.61 95.97 98.3 101.51 103.84 106.18 108.8 111.06 113.76 116.46 118.72 120.91 123.24"
  b'-\tweak extra-offset #'(-1.4 . -0.6) ^\markup { \fontsize #1.6 \italic "a tempo." } a') c''( e'') b'( e'') a'( e'') gis'( e'') a'( e' \once \override Beam.positions = #'(3.8 . 2.3) c' a e c) |
  \once \override Beam.positions = #'(2.8 . 3.3) cis8 bes16( a) \once \override Beam.positions = #'(-2.3 . -0.9) f'( e') bes'( a') f''( e'') bes'( a') \once \override Beam.positions = #'(-2.0 . -4.0) f'( e') bes( a) |
  \once \override Beam.positions = #'(2.8 . 3.3) cis8 bes16( a) \once \override Beam.positions = #'(-2.1 . -1.0) f'( e') bes'( a') f''( e'') bes'( a') f'( e') bes( a) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 73.61)) \euterpes-bars "44.41 84.08 125.61" \euterpes-places "6.13 9.77 12.03 15.24 17.5 20.78 23.34 25.45 27.93 30.41 32.6 35.37 37.99 39.96 42.22 | 45.8 49.44 51.85 54.98 57.32 60.67 62.86 65.49 67.82 70.37 72.63 74.82 77.59 80 82.26 | 86.92 90.13 92.54 94.95 98.3 100.42 103.11 105.37 107.85 110.11 112.45 114.85 116.9 119.01 122.07 124.04"
  \once \override Beam.positions = #'(2.9 . 3.3) d8 bes16( a) \once \override Beam.positions = #'(-2.3 . -1.0) e'( d') bes'( a') g''( f'') bes'( a') \once \override Beam.positions = #'(-1.9 . -3.5) e'( d') bes( a) |
  \once \override Beam.positions = #'(2.8 . 3.4) d8 bes16( a) \once \override Beam.positions = #'(-2.4 . -1.1) e'( d') bes'( a') g''( f'') bes'( a') \once \override Beam.positions = #'(-2.2 . -3.6) e'( d') bes( a) |
  \once \override Beam.positions = #'(3.3 . 2.1) gis( b!) f( e \once \override Beam.positions = #'(-4.7 . -2.8) gis b d' f' \once \override Beam.positions = #'(-2.0 . -0.3) e' d'' c'' b' \once \override Beam.positions = #'(-0.0 . -1.1) f'' e'') gis'( b') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 86.89)) \euterpes-bars "47.47 87.51 125.61" \euterpes-places "7.58 9.84 12.25 14.73 17.87 20.27 22.83 25.23 27.78 29.97 32.52 35 37.41 39.74 42.88 45.14 | 48.79 51.05 53.38 55.93 59 61.4 63.88 66.29 68.84 71.17 73.58 75.84 78.17 80.65 83.13 85.32 | 89.11 91.52 93.78 96.26 99.54 101.58 103.84 105.81 108.07 110.33 112.45 114.85 117.12 119.23 121.49 123.9"
  \once \override Beam.positions = #'(3.4 . 2.2) gis( b) f( e \once \override Beam.positions = #'(-4.1 . -2.6) gis b d' f' \once \override Beam.positions = #'(-1.9 . -0.3) e' d'' c'' b' \once \override Beam.positions = #'(0.0 . -1.0) f'' e'') gis'( b') |
  a( c') f( e a b c' f' \once \override Beam.positions = #'(-2.0 . -1.0) e' c'' b' a' f'' e'') a'( c'') |
  a( c') f( e a b c' f' \once \override Beam.positions = #'(-2.1 . -0.9) e' c'' b' a' f'' e'') a'( c'') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 100.11)) \euterpes-bars "46.67 87.95 125.76" \euterpes-places "7.51 9.84 12.11 14.73 17.14 19.54 21.73 24.28 27.42 29.75 32.16 34.64 37.56 39.82 42.37 44.7 | 49.37 52.14 54.33 56.66 60.02 62.2 64.54 66.94 69.5 71.76 74.02 76.57 78.83 80.94 83.64 85.98 | 89.55 92.98 95.38 97.43 99.91 102.24 104.35 106.83 109.24 112.16 114.49 117.04 119.3 121.42 123.68"
  fis( a) e( d \stemUp \once \override Beam.positions = #'(3.1 . 4.6) fis a c' e' \stemNeutral \once \override Beam.positions = #'(-2.1 . -0.8) d' c'' b' a' e'' d'') a'( c'') |
  \once \override Beam.positions = #'(2.8 . 1.9) fis\(_( a) e d \stemUp \once \override Beam.positions = #'(3.0 . 4.5) fis a c' e' \stemNeutral \once \override Beam.positions = #'(-2.2 . -1.0) d' c'' b' a' e'' d''\) a'( c'') |
  \once \override Beam.positions = #'(-3.1 . -4.1) b'8 g16( g' \once \override Beam.positions = #'(-3.8 . -3.3) a g' b g' \once \override Beam.positions = #'(-3.2 . -2.6) c' g' cis' g' \once \override Beam.positions = #'(-3.0 . -2.9) d' g' cis' g' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 109.83)) \euterpes-bars "45.72 84.3 125.68" \euterpes-places "6.49 9.63 12.18 14.58 17.28 19.91 22.9 25.23 27.93 31.21 33.62 35.88 38.58 41.06 43.46 | 47.33 50.61 53.31 55.79 58.12 60.82 63.37 65.92 68.33 70.66 73.07 75.55 77.88 80.22 82.7 | 87.07 89.4 91.81 94.22 96.77 99.25 101.66 104.13 106.4 109.09 111.28 113.83 116.24 118.72 121.05 123.39"
  \once \override Beam.positions = #'(-2.4 . -0.9) d'8)( g'16\( g''\) a' g'' b' g'' c'' g'' cis'' g'' d'' g'' cis'' g'' |
  \once \override Beam.positions = #'(-3.3 . -4.3) d''8) g16( g' d' g' g g' d' g' g g' \once \override Beam.positions = #'(-3.7 . -3.9) d' g' g g') |
  \once \override Beam.positions = #'(-3.7 . -3.9) dis'( g' g g' dis' g' g g' dis' g' g g' \once \override Beam.positions = #'(-3.8 . -3.8) dis' g' g g' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 122.44)) \euterpes-bars "45.07 88.82 125.5" \euterpes-places "6.2 9.55 12.4 14.51 17.21 20.35 22.83 25.45 27.86 30.55 32.89 35.44 37.77 40.25 42.73 | 46.67 49.44 51.92 54.26 56.95 59.21 61.84 65.19 67.53 71.03 73.43 76.06 78.61 81.31 83.72 86.05 | 90.43 93.93 96.48 99.03 101.36 103.77 105.96 108.36 110.48 112.81 115.07 117.12 119.52 121.56 123.68"
  e'8)-\tweak extra-offset #'(-1 . 0) ^\markup { \fontsize #0.6 \italic "a tempo." } g16( g' e' g' dis' g' e' g' g g' \once \override Beam.positions = #'(-2.2 . -2.1) e' g' dis' g' |
  \once \override Beam.positions = #'(-3.2 . -4.0) e' g'\<) g( a \once \override Beam.positions = #'(-3.2 . -2.1) b c' d'\! dis' e'\> d' c' b a g f e\! |
  \stemDown \once \override Beam.positions = #'(-5.1 . -3.9) d8) g16( g' \stemNeutral \once \override Beam.positions = #'(-1.8 . -2.0) f' g' e' g'-\tweak extra-offset #'(0.8 . 0.7) ^\markup { \fontsize #-1 \italic \bold "rall:" } \once \override Beam.positions = #'(-3.6 . -3.8) f' g' g g' \once \override Beam.positions = #'(-1.9 . -1.9) f' g' e' g' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 136.14)) \euterpes-bars "46.67 85.17 125.54" \euterpes-places "6.2 8.6 11.3 13.34 16.7 19.03 21.51 24.5 26.62 30.19 32.52 35.66 37.92 40.18 42.51 44.85 | 47.76 51.12 53.31 56.37 58.85 61.04 63.37 65.49 67.82 70.15 73.58 75.99 78.17 80.36 82.77 | 86.71 89.04 91.96 94.29 96.55 99.18 101.29 103.77 106.18 108.58 110.92 113.32 116.02 118.5 121.05 123.39"
  \once \override Beam.positions = #'(-3.1 . -4.2) f' g'\<) g( a \once \override Beam.positions = #'(-4.1 . -3.1) ais b\! c' cis' d'\> c' b a \once \override Beam.positions = #'(2.2 . 1.0) g f e\! d-\tweak extra-offset #'(1.0 . -0.1) \p |
  \stemDown \once \override Beam.positions = #'(-5.4 . -3.7) c8) e'16( d' \stemNeutral \once \override Beam.positions = #'(-3.8 . -3.8) cis' a b cis' \once \override Beam.positions = #'(-3.5 . -3.6) d' a d' c' \once \override Beam.positions = #'(2.9 . 2.8) b g a b |
  \stemDown \once \override Beam.positions = #'(-4.0 . -3.9) c' g c' b) \stemNeutral \once \override Beam.positions = #'(-3.7 . -2.0) a( d' f' a') \once \override Beam.positions = #'(-4.0 . -2.4) g( c' e' g') \once \override Beam.positions = #'(-4.1 . -2.4) g( b d' g') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 143.68)) \euterpes-bars "42.66 82.62 125.43" \euterpes-places "6.34 9.7 11.81 14.88 16.77 19.18 21.59 23.85 25.81 28.22 31.5 33.84 36.24 38.21 40.47 | 44.05 46.45 48.79 50.9 53.6 56.08 58.63 61.04 63.52 65.85 68.48 70.95 73.51 75.91 78.47 80.73 | 83.79 86.41 89.04 91.37 94.51 97.06 99.69 102.31 104.65 107.42 109.97 112.59 115.22 117.7 120.4 123.09"
  \once \override Beam.positions = #'(-3.1 . -2.0) c'8^. e'16( d' \once \override Beam.positions = #'(-3.8 . -3.7) cis' a b cis' \once \override Beam.positions = #'(-2.8 . -3.1) d' a' d' c' b g a b |
  \once \override Beam.positions = #'(-3.1 . -3.3) c' g') c'( b \once \override Beam.positions = #'(-3.7 . -2.0) a d' f' a') \once \override Beam.positions = #'(-4.1 . -2.1) g( c' e' g') \once \override Beam.positions = #'(-4.3 . -2.4) g( b d' g') |
  c'_. e(\< g c' \once \override Beam.positions = #'(-2.1 . -0.2) e' g' c'' e''\! \once \override Beam.positions = #'(0.1 . -1.0) f''_\(-\tweak extra-offset #'(0.00 . 0.84) \> d'' b' g' \once \override Beam.positions = #'(-2.4 . -4.1) f' d'\! b\) g |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 158.75)) \euterpes-bars "42.95 80.36 115.98 123.97" \euterpes-places "6.2 8.53 10.87 12.91 15.82 18.23 20.35 22.75 24.79 26.91 29.39 31.5 34.06 36.17 38.43 40.84 | 44.56 46.67 48.93 51.27 53.6 56.01 57.97 60.23 62.5 64.76 67.16 69.71 71.83 74.24 76.06 78.25 | 81.6 84.01 86.27 88.46 90.72 92.76 95.02 97.28 99.25 101.51 103.62 105.74 107.78 110.04 112.37 114.42 | 117.12 119.4 121.69"
  \once \override Beam.positions = #'(3.9 . 3.8) c') e(\< g c' \once \override Beam.positions = #'(-2.0 . -0.5) e' g' c''\! e'' \once \override Beam.positions = #'(0.1 . -0.9) f'' d''\> b' g' \once \override Beam.positions = #'(-2.4 . -3.7) f' d' b\! g) \once \override BreathingSign.extra-offset = #'(2.06 . 0.87) \breathe |
  c'^.\< g'( e' c' \once \override Beam.positions = #'(-3.1 . -2.3) b g' f' d' c' g' e' c'\! \once \override Beam.positions = #'(-3.2 . -2.1) b g' f' d' |
  \once \override Beam.positions = #'(-3.0 . -1.9) c') c''( g' e' c' g' e' c' g e' c' g \once \override Beam.positions = #'(3.6 . 3.5) e c' g e |
  c4) s r2 |
  \bar "|."
  }
  \layout { \context { \Score \omit BarNumber } }
}
