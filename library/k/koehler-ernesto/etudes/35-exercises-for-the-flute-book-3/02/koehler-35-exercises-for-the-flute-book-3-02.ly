\version "2.26.0"

% Ernesto Koehler, 35 Exercises for the Flute, Op. 33, Book III, No. 2 (Carl Fischer, 1905), printed page 6 to 7.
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
  indent = 10.20\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 6
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #0.1 \lower #4.0 \bold \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \raise #4.93 \with-dimensions #'(0 . 0) #'(-4.93 . 0) \fill-line { \line { \hspace #-0.07 \bold \fontsize #-2.5 "9090_17" } "" }
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #4.3 \bold \fromproperty #'page:page-number-string \hspace #-0.7 } } % printed page number
  oddFooterMarkup = \markup \raise #4.47 \with-dimensions #'(0 . 0) #'(-4.47 . 0) \fill-line { \line { \hspace #-0.65 \bold \fontsize #-2.5 "9090_17" } "" }
}

\header {
  tagline = ##f
}

\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #6.5 "2." } \fixed c' {
  \autoBreaksOff
  \override Slur.details.region-size = #9 % over a high note, not through it
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 11.69)) \euterpes-bars "43.27 79.8 116.01" \euterpes-places "8.89 11.83 14.55 17.35 20.43 23.09 26.24 28.97 31.62 34.7 37.14 40.22 | 45.03 48.25 51.19 54.2 57.29 60.08 62.95 65.82 68.54 71.48 73.99 77.29 | 82.74 85.32 88.05 90.99 93.85 96.65 99.52 102.46 105.61 108.26 111.28 113.93"
  \time 6/8 \clef treble \once \override Score.MetronomeMark.font-size = #2 \once \override Score.MetronomeMark.extra-offset = #'(-0.6 . -0.4) \tempo "Moderato." \autoBreaksOff \set Staff.extraNatural = ##f \stemDown \once \override Beam.positions = #'(-5.2 . -4.2) a16^>( e c' a e' c' \stemNeutral \once \override Beam.positions = #'(-4.2 . -5.6) a'^> e' c' a e c') |
  \stemDown \once \override Beam.positions = #'(-5.5 . -4.3) a^>( e c' a e' c' \stemNeutral \once \override Beam.positions = #'(-4.2 . -5.5) a'^> e' c' a e a) |
  \stemDown \once \override Beam.positions = #'(-5.5 . -4.4) gis^>( e d' b e' d' \stemNeutral \once \override Beam.positions = #'(-4.0 . -5.5) b'^> e' d' b e a) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 24.87)) \euterpes-bars "41.55 79.62 122.5" \euterpes-places "7.31 10.11 13.12 15.49 18.71 21.37 24.38 27.32 30.18 33.2 35.85 38.86 | 43.31 47.11 49.83 52.77 55.49 58.29 61.23 63.95 67.4 70.19 73.63 76.79 | 82.6 85.82 89.69 92.49 96.58 100.38 104.03 107.12 110.99 113.79 117.44 120.31"
  \stemDown \once \override Beam.positions = #'(-5.4 . -3.8) gis^>( e d' b e' d' \stemNeutral \once \override Beam.positions = #'(-3.9 . -5.2) b'^> e' d' b e b) |
  \once \override Beam.positions = #'(-4.6 . -3.3) a( gis a c' e' a') c''( e'' dis'' e'' cisis'' dis'' |
  cis'' d''! bis' cis'' b' c''! ais' b' gisis' ais' gis' a' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 39.93)) \euterpes-bars "47.72 88.37 122.42" \euterpes-places "7.38 11.04 14.55 18.35 22.08 24.81 28.54 31.98 35.63 38.36 41.94 45.67 | 49.76 53.7 56.21 59.22 62.45 65.75 69.4 73.2 76.79 79.44 83.6 86.4 | 89.91 92.35 95.22 97.94 100.66 102.82 105.47 108.34 111.13 113.64 117.3 120.17"
  fisis' gis' fis' g' eis' fis' e' f' dis' e' d' c'! |
  b) dis( e f fis g \once \override Beam.positions = #'(-4.4 . -4.4) gis) f'!( d'! b gis! e') |
  \stemDown \once \override Beam.positions = #'(-5.3 . -4.1) a( e c' a e' c' \stemNeutral \once \override Beam.positions = #'(-4.0 . -6.0) a' e' c' a dis e) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 51.34)) \euterpes-bars "43.23 84.32 122.82" \euterpes-places "6.31 9.75 12.55 15.7 18.71 21.94 24.88 27.75 30.76 33.99 37.86 40.94 | 46.25 50.4 53.27 56.14 59.29 62.31 65.96 69.83 72.7 76.07 78.94 81.88 | 86.83 90.41 93.42 96.22 98.94 101.88 105.32 109.34 112.49 114.57 117.66 120.67"
  \stemDown \once \override Beam.positions = #'(-5.2 . -3.8) a( e c' a e' c' \stemNeutral \once \override Beam.positions = #'(-4.0 . -5.9) a' e' c' a dis e) |
  \once \override Beam.positions = #'(3.5 . 4.6) gis^( eis b gis d' b \once \override Beam.positions = #'(-2.9 . -5.3) b' eis' d' b gis eis) |
  \once \override Beam.positions = #'(3.7 . 4.4) gis^( eis b gis d' b \once \override Beam.positions = #'(-2.9 . -5.3) b' eis' d' b gis eis) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 64.08)) \euterpes-bars "47.61 84.1 122.75" \euterpes-places "7.17 10.83 14.27 17.06 19.93 23.16 26.31 29.97 32.98 37 40.01 42.73 | 48.32 51.05 54.2 57.22 60.44 63.24 66.39 69.48 72.49 75.5 78.51 81.23 | 85.54 88.48 91.34 95.22 97.51 101.38 104.54 107.4 110.27 114.14 116.94 120.6"
  \once \override Beam.positions = #'(3.0 . 4.5) d^( gis eis b gis d' \once \override Beam.positions = #'(-3.4 . -2.2) b eis' d' gis' eis' b') |
  \once \override Beam.positions = #'(-2.3 . -2.2) gis'( f'' d' b' f' d'' \once \override Beam.positions = #'(-3.2 . -4.7) b gis' d' b' 
  % facsimile only: begin
  \once \omit Accidental
  % facsimile only: end
  gis f') |
  \stemDown \once \override Beam.positions = #'(-3.3 . -5.8) e'( d' b gis e dis \stemNeutral \once \override Beam.positions = #'(-5.3 . -2.8) e gis b d'! e' gis') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 78.76)) \euterpes-bars "34.27 65.68 94.96 122.86" \euterpes-places "6.24 8.32 10.47 13.12 15.27 17.78 20.15 22.66 24.81 27.32 29.32 32.62 | 35.42 38.65 40.87 43.95 46.1 48.68 51.77 53.99 56.43 59.44 61.52 63.74 | 66.89 69.26 71.48 73.99 75.86 79.08 81.45 83.6 85.61 88.69 91.2 93.14 | 96.15 98.23 100.95 102.96 105.11 107.69 109.91 112.21 114.72 116.72 118.73 121.24"
  \once \override Beam.positions = #'(-3.5 . -3.7) e'( d' b f' d' b \once \override Beam.positions = #'(-3.7 . -4.6) e' d' b d' b gis) |
  \once \override Beam.positions = #'(3.2 . 3.2) e^( gis b fisis gis b \once \override Beam.positions = #'(-3.6 . -3.6) e' d' b f'! d' b |
  \once \override Beam.positions = #'(-3.5 . -4.4) e' d' b d' b gis \once \override Beam.positions = #'(3.3 . 3.3) e gis b fisis gis b) |
  \once \override Beam.positions = #'(-3.6 . -3.6) e'( d' b f' d' b \once \override Beam.positions = #'(-3.4 . -3.5) e' d' b f' d' b |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 90.25)) \euterpes-bars "33.73 65.03 94.86 123" \euterpes-places "6.38 8.68 10.97 13.34 15.92 18.07 20.51 22.73 25.02 27.39 29.75 31.83 | 35.28 37.5 39.86 43.02 45.03 47.75 50.98 53.13 55.64 57.93 60.15 63.24 | 66.32 68.54 71.48 73.99 76.14 78.58 81.66 83.82 86.11 88.69 90.84 93.21 | 96.15 98.08 101.17 103.32 105.47 107.55 110.56 112.85 114.93 117.44 119.52 121.53"
  \once \override Beam.positions = #'(-3.3 . -3.3) e' d' b f' d' b \once \override Beam.positions = #'(-3.3 . -3.3) e' d' b f' d' b |
  \once \override Beam.positions = #'(-3.1 . -3.2) e' d' b gis' \once \override TextSpanner.bound-details.left.text = \markup { \italic \bold \fontsize #-0.9 "rall." \hspace #2.04 } \once \override TextSpanner.dash-period = #7.31 \once \override TextSpanner.dash-fraction = #0.130 \once \override TextSpanner.thickness = #2.4 \once \override TextSpanner.bound-details.right.padding = #1.33 \once \override TextSpanner.bound-details.left.stencil-align-dir-y = #DOWN \once \override TextSpanner.direction = #UP \once \override TextSpanner.extra-offset = #'(0.46 . -0.80) d'\startTextSpan b \once \override Beam.positions = #'(-3.3 . -4.4) fis' d' b e' d'\stopTextSpan gis)-\tweak extra-offset #'(1.0 . -0.9) ^\markup { \fontsize #-0.9 \italic \bold "a tempo." } |
  \stemDown \once \override Beam.positions = #'(-5.2 . -4.0) a( e cis' a e' cis' \stemNeutral \once \override Beam.positions = #'(-3.9 . -5.3) cis'' e' cis' a e cis') |
  \stemDown \once \override Beam.positions = #'(-5.3 . -4.1) a( e cis' a e' cis' \stemNeutral \once \override Beam.positions = #'(-3.6 . -5.3) cis'' e' cis' a e a) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 103.07)) \euterpes-bars "44.06 83.42 122.93" \euterpes-places "7.17 9.97 13.12 16.13 19.29 22.37 26.1 29.32 32.26 35.28 38.43 41.51 | 46.53 49.62 52.48 55.64 58.43 61.3 65.39 68.26 71.2 74.49 77.36 80.52 | 85.03 89.05 91.99 96.08 99.23 102.17 105.25 108.55 111.42 114.72 117.87 120.6"
  \stemDown \once \override Beam.positions = #'(-5.4 . -3.9) gis( e d' b e' d' \stemNeutral \once \override Beam.positions = #'(-4.0 . -5.4) cis'' e' d' b e a) |
  \stemDown \once \override Beam.positions = #'(-5.4 . -4.1) gis( e d' b e' d' \stemNeutral \once \override Beam.positions = #'(-4.1 . -5.4) cis'' e' d' b e b) |
  \once \override Beam.positions = #'(-5.1 . -3.6) a( gis a cis' e' a' \once \override Beam.positions = #'(-1.9 . -4.2) e'' 
  % facsimile only: begin
  \once \omit Accidental
  % facsimile only: end
  cis'' a' e' cis' a) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 115.63)) \euterpes-bars "46.64 85.86 123.14" \euterpes-places "7.17 10.9 13.48 17.49 21.29 24.74 28.46 32.19 34.99 38.43 41.23 44.17 | 48.18 51.55 54.71 57.57 61.23 64.03 67.68 71.55 74.49 77.43 80.45 83.24 | 87.19 90.48 93.21 96.72 100.52 103.17 106.76 109.63 112.85 116.15 118.59 121.31"
  \once \override Beam.positions = #'(-4.2 . -2.7) ais( gisis ais cis' fis' ais' \once \override Beam.positions = #'(-1.2 . -3.6) fis'' cis'' ais' fis' cis' ais) |
  b( ais b d' fis' a') \once \override Beam.positions = #'(-4.9 . -3.4) gis( fisis gis b e' 
  % facsimile only: begin
  \once \omit Accidental
  % facsimile only: end
  gis') |
  \once \override Beam.positions = #'(-4.3 . -2.7) a( gis a c'! f'! a') \stemDown \once \override Beam.positions = #'(-5.4 . -3.7) f!( e f bes d' f') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.83)) \euterpes-bars "35.24 67.22 95.36 123.18" \euterpes-places "6.81 9.68 11.97 14.12 16.71 18.93 21.51 23.8 26.31 28.32 31.19 33.27 | 36.49 39.72 42.09 44.45 47.61 49.9 52.63 55.92 58.29 60.59 62.88 65.53 | 68.4 70.69 72.85 75.14 77.51 79.51 82.31 84.6 86.68 89.12 91.49 93.64 | 96.65 99.16 101.31 103.53 106.04 108.26 110.42 112.85 114.93 117.37 119.45 121.39"
  \stemNeutral \once \override Beam.positions = #'(1.9 . 1.9) e_( dis e f e dis \once \override Beam.positions = #'(1.9 . 1.9) e dis e f e dis) |
  e_( dis e g bes c' \once \override Beam.positions = #'(4.2 . 3.1) \once \override TextSpanner.bound-details.left.text = \markup { \italic \bold \fontsize #-0.9 "rall." \hspace #1.30 } \once \override TextSpanner.dash-period = #4.66 \once \override TextSpanner.dash-fraction = #0.204 \once \override TextSpanner.thickness = #2.4 \once \override TextSpanner.bound-details.right.padding = #2.51 \once \override TextSpanner.bound-details.left.stencil-align-dir-y = #DOWN \once \override TextSpanner.direction = #UP \once \override TextSpanner.extra-offset = #'(0.95 . -0.70) e'\startTextSpan) d'!_> c'_> bes_> g_> e\stopTextSpan_> |
  \once \override Beam.positions = #'(-4.6 . -3.9) f(-\tweak extra-offset #'(-1.6 . 0.5) ^\markup { \fontsize #-0.9 \italic \bold "a tempo." } a c' a f'^> a e'^> a d'^> a c'^> a) |
  \once \override Beam.positions = #'(-4.8 . -3.6) f( a c' a f'^> a \once \override Beam.positions = #'(-3.8 . -3.8) e'^> a d'^> a c'^> a) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 146.59)) \euterpes-bars "32.59 63.24 93.71 123.25" \euterpes-places "6.31 9.25 11.26 13.26 15.34 17.71 20.15 22.3 24.52 26.67 28.82 30.97 | 33.77 36.78 38.65 40.94 43.02 45.53 48.83 51.41 53.7 56.07 58.86 61.37 | 64.53 68.26 70.34 72.92 74.78 77.15 80.37 82.38 84.68 86.97 89.98 92.13 | 95 98.8 100.74 103.39 105.25 107.62 110.85 112.64 114.65 117.08 119.23 121.6"
  \once \override Beam.positions = #'(4.2 . 3.6) d'_( bes e bes f bes \once \override Beam.positions = #'(3.3 . 3.3) fis bes g bes e bes) |
  \stemDown \once \override Beam.positions = #'(-6.3 . -4.0) c( bes e' bes f' bes \stemNeutral \once \override Beam.positions = #'(-3.5 . -3.5) fis' bes g' bes f' bes) |
  \once \override Beam.positions = #'(4.6 . 3.6) e'_( bes e bes f bes \once \override Beam.positions = #'(3.6 . 3.7) fis bes g bes f bes) |
  e_( bes d bes c bes \once \override Beam.positions = #'(3.4 . 3.5) cis bes d bes e bes) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 158.68)) \euterpes-bars "33.73 61.98 92.02 123.11" \euterpes-places "6.31 8.68 11.11 13.19 15.56 17.78 20 22.37 24.81 27.17 29.4 31.48 | 34.99 37.28 39.65 41.8 44.09 46.39 48.61 50.98 53.42 55.49 57.93 60.23 | 64.46 66.61 68.9 71.34 73.42 75.71 77.79 80.16 82.31 84.6 87.69 90.05 | 94.5 96.65 99.09 101.38 103.75 106.26 108.55 110.99 113.64 115.94 118.8 121.39"
  \once \override Beam.positions = #'(-4.3 . -3.6) f( a c' a f' a \once \override Beam.positions = #'(-3.8 . -3.7) e' a d' a c' a) |
  \once \override Beam.positions = #'(-4.3 . -3.8) f( a c' a f' a \once \override Beam.positions = #'(-3.8 . -3.9) e' a d' a c' a) |
  \once \override Beam.positions = #'(-5.1 . -3.7) es( a c' a a' a g' a f' a es' a) |
  \once \override Beam.positions = #'(-5.3 . -3.8) es( a c' a a' a g' a f' a es' a) |
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 9.99)) \euterpes-bars "35.19 65.77 95.11 124.85" \euterpes-places "6.76 9.74 12.14 14.32 17.23 19.56 21.67 24 26.4 28.72 30.9 33.3 | 36.65 39.92 42.03 44.36 47.48 49.59 51.77 54.03 56.13 58.46 60.64 63.12 | 67.55 69.73 71.77 75.11 77.51 79.91 82.02 84.2 86.53 88.86 91.11 93.36 | 96.56 98.89 101.07 103.4 105.51 107.69 110.09 113.14 115.25 117.58 120.2 122.74"
  \once \override Beam.positions = #'(-5.7 . -3.8) d( bes d' bes bes' bes \once \override Beam.positions = #'(-3.5 . -3.5) a' bes g' bes f' bes) |
  \once \override Beam.positions = #'(-5.8 . -3.8) d( bes d' bes bes' bes \once \override Beam.positions = #'(-3.5 . -3.5) a' bes g' bes f' bes) |
  \once \override Beam.positions = #'(-3.7 . -4.7) g'^>^. a( c' es' c' f) \once \override Beam.positions = #'(-3.1 . -4.2) g''^>^. a( c' es' c' f) |
  \once \override Beam.positions = #'(-4.6 . -4.6) g''^>( a) 
  % facsimile only: begin
  \once \omit Accidental
  % facsimile only: end
  es''^>( f) f''^>( a) \once \override Beam.positions = #'(-3.7 . -4.9) g''^>^. bes( d' f' d' f) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 23.69)) \euterpes-bars "37.67 65.95 94.45 124.78" \euterpes-places "7.49 9.74 12.8 15.2 17.23 20.36 23.41 26.32 28.29 30.76 33.74 35.85 | 39.05 41.01 43.41 46.46 48.5 50.75 53.08 55.41 57.44 59.77 62.1 64.42 | 67.33 69.73 71.84 74.02 76.13 78.46 80.64 82.89 85.37 87.47 89.58 92.42 | 96.85 99.18 101.44 103.62 106.16 109 111.25 113.36 115.61 118.01 120.34 122.67"
  \once \override Beam.positions = #'(-6.2 . -5.0) bes'^>^. d( dis e f bes) \once \override Beam.positions = #'(-5.6 . -4.2) d( d'!) f( f') bes!( bes') |
  \once \override Beam.positions = #'(-3.8 . -4.5) g'^>^. a( c' es' c' f) \once \override Beam.positions = #'(-3.8 . -4.8) g''^> a( c' es' c' f) |
  \once \override Beam.positions = #'(-4.7 . -4.6) g''^>( a) 
  % facsimile only: begin
  \once \omit Accidental
  % facsimile only: end
  es''^>( f) f''^>( a) g''( f'' es'' f'') a''( bes'') |
  cis''( d'') e''( f'') a'( bes') \once \override Beam.positions = #'(-1.9 . -1.9) cis''( d'') e'( f') a'( bes') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 38.28)) \euterpes-bars "37.16 67.99 97.07 125.14" \euterpes-places "6.84 9.6 12.58 14.91 17.16 20.43 22.4 24.8 27.19 30.61 32.87 35.05 | 39.77 42.17 44.5 46.9 49.95 52.35 54.54 56.93 59.33 61.59 64.06 66.17 | 70.53 72.5 74.82 77 79.77 81.95 84.35 86.6 88.57 90.89 93.36 95.4 | 98.31 101.14 103.47 105.73 108.13 110.23 112.56 114.81 117.21 119.4 121.58 123.54"
  a'( f'' es'' d'' c'' bes' \once \override Beam.positions = #'(-1.2 . -2.8) a' g' f' es' d' c') |
  \once \override Beam.positions = #'(-3.3 . -2.7) bes( d' f' d' bes' d' a' d' g' d' f' d') |
  \once \override Beam.positions = #'(-3.2 . -2.6) bes( d' f' d' bes' d' a' d' g' d' f' d') |
  \once \override Beam.positions = #'(-3.5 . -4.5) g'( es' a es' g es' \once \override Beam.positions = #'(-4.7 . -4.7) a es' f es' a es' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 52.44)) \euterpes-bars "33.23 64.28 95.69 124.81" \euterpes-places "6.76 10.03 11.93 14.11 16.51 18.69 20.94 23.2 25.45 27.49 29.81 31.85 | 34.25 37.16 40.14 43.19 45.45 48.28 51.12 52.94 55.84 58.17 60.21 62.24 | 66.9 69.73 71.77 74.97 77 79.26 81.37 83.84 85.8 88.06 90.31 92.28 94.24 | 96.93 100.2 102.6 104.85 106.89 109.07 111.47 113.87 115.98 118.38 120.63 122.74"
  \once \override Beam.positions = #'(-3.5 . -4.4) g' es' a es' g es' \once \override Beam.positions = #'(-4.7 . -4.7) a es' f es' a es') |
  g'( fis' f' e'! f' bes') \once \override Beam.positions = #'(0.1 . -0.9) es''( d'' cis'' d'' bes' g') |
  \stemDown \once \override Beam.positions = #'(-3.9 . -5.6) fis'( f' d' bes f d) \stemNeutral \once \override Beam.positions = #'(-4.6 . -3.8) bes[( f d' bes a') r32 g'^.] |
  \once \override Beam.positions = #'(-3.9 . -4.2) g'16( es' a es' g es' \once \override Beam.positions = #'(-4.7 . -4.7) a es' f es' a es' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 67.09)) \euterpes-bars "35.34 65.73 93.98 124.89" \euterpes-places "6.84 10.25 12.58 14.76 17.01 19.49 22.1 24.21 26.4 28.79 31.12 33.3 | 36.87 39.12 42.1 44.65 47.05 49.08 51.41 53.74 56.35 58.32 60.72 62.75 | 66.39 68.5 71.48 73.88 76.2 78.24 80.64 82.82 85.29 87.33 89.58 92.06 | 95.4 98.53 101.29 103.69 106.16 109.07 111.54 114.23 116.41 118.52 120.85 122.96"
  \once \override Beam.positions = #'(-3.9 . -4.4) g' es' a es' g es' \once \override Beam.positions = #'(-4.8 . -4.8) a es' f es' a es') |
  \once \override Beam.positions = #'(-3.7 . -4.1) g'( d' bes d' a d' \stemDown \once \override Beam.positions = #'(-4.8 . -4.7) bes d' f d' bes d' |
  \stemNeutral \once \override Beam.positions = #'(-3.6 . -4.0) g' d' bes d' a d' \stemDown \once \override Beam.positions = #'(-4.7 . -4.7) bes d' f d' bes d') |
  \stemNeutral \once \override Beam.positions = #'(-3.0 . -5.2) f'( es' c' a f es) \once \override Beam.positions = #'(-3.0 . -4.8) a'( f' es' c' a f) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 77.42)) \euterpes-bars "43.74 84.75 124.81" \euterpes-places "6.69 9.38 12.72 16.58 19.49 22.4 25.67 28.94 31.78 34.98 37.96 40.94 | 45.66 48.86 52.57 55.7 58.97 63.04 66.1 68.79 72.06 75.99 78.75 81.66 | 87.47 90.38 93.22 96.13 100.2 103.25 106.67 109.51 112.63 116.27 119.25 122.45"
  \once \override Beam.positions = #'(-2.2 . -4.0) c''( a' f' es' c' a) \once \override Beam.positions = #'(-1.0 . -2.8) es''( c'' a' f' es' c') |
  g''( f'' es'' d'' c'' bes' \once \override Beam.positions = #'(-1.3 . -2.9) a' g' f' es' d' c' |
  \once \override Beam.positions = #'(3.3 . 2.2) bes a g f e! f \once \override Beam.positions = #'(-4.7 . -4.0) a g f es' d' c') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 92.74)) \euterpes-bars "41.16 58.72 91.69 124.78" \euterpes-places "7.93 10.47 13.23 15.78 18.83 21.67 25.01 27.78 31.05 33.88 36.43 39.12 | 43.56 47.35 51.14 55.69 | 60.28 62.61 65.37 67.91 70.82 73.08 76.06 78.82 81.44 84.2 86.75 89.58 | 93.22 95.69 98.09 100.93 103.54 106.31 109.14 111.98 114.38 117.29 120.12 122.45"
  \once \override Beam.positions = #'(3.1 . 3.2) bes^( d f g a bes \once \override Beam.positions = #'(-2.9 . -1.4) c' d' es' f' g' a' |
  bes'4) r8 r4^\fermata r8 |
  \stemDown \once \override Beam.positions = #'(-5.4 . -4.1) a16( e c' a e' c' \stemNeutral \once \override Beam.positions = #'(-3.9 . -5.4) a' e' c' a e c') |
  \stemDown \once \override Beam.positions = #'(-5.3 . -3.7) a( e c' a e' c' \stemNeutral \once \override Beam.positions = #'(-3.8 . -5.1) a' e' c' a e a) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 104.93)) \euterpes-bars "45.74 85.51 125.07" \euterpes-places "8.36 11.49 14.11 17.74 20.36 23.92 27.41 30.54 33.67 36.94 40.36 43.12 | 48.79 51.84 54.61 58.03 60.86 64.28 67.33 70.53 73.51 76.64 79.69 82.53 | 87.4 90.96 93.87 97 100.27 103.04 106.09 109.29 112.92 116.12 119.76 122.81"
  \stemDown \once \override Beam.positions = #'(-5.2 . -4.0) gis( e d' b e' d' \stemNeutral \once \override Beam.positions = #'(-4.0 . -5.4) b'! e' d' b e a) |
  \stemDown \once \override Beam.positions = #'(-5.4 . -4.0) gis( e d' b e' d' \stemNeutral \once \override Beam.positions = #'(-3.9 . -5.0) b' e' d' b e b) |
  \once \override Beam.positions = #'(-4.4 . -3.4) a( gis a c' e' a') c''( e'' dis'' e'' cisis'' dis'' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 118.05)) \euterpes-bars "47.88 86.93 125.03" \euterpes-places "7.67 11.6 14.87 18 21.49 24.76 28.39 30.79 33.85 36.61 40.03 43.37 | 48.54 51.88 55.08 58.57 61.92 64.68 68.1 71.51 75.15 77.62 80.89 84.67 | 89.18 92.6 95.15 97.55 101.04 103.8 107.14 110.78 114.2 116.89 120.6 122.78"
  cis'' d''! bis' cis''! b' c'' ais' b' gisis' ais' gis' a' |
  fisis' gis' fis' g' eis' fis' e' f' dis' e' d' c'! |
  b) dis^( e f fis g \once \override Beam.positions = #'(-4.7 . -4.7) gis) f'!( d'! b gis! e') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.57)) \euterpes-bars "36.21 66.68 96.09 125.14" \euterpes-places "7.13 9.38 11.78 14.11 16.8 19.27 21.6 23.92 26.4 28.65 31.78 34.32 | 37.74 39.92 42.39 45.08 47.34 49.74 52.06 54.61 56.72 59.19 62.39 64.79 | 67.77 70.68 72.93 75.19 77.51 80.06 82.75 85 87.4 89.87 92.2 94.16 | 97.36 99.62 101.65 104.13 106.53 108.92 111.69 113.94 116.34 118.74 121 123.1"
  \stemDown \once \override Beam.positions = #'(-5.6 . -4.7) a( e c' a e' c' \stemNeutral \once \override Beam.positions = #'(-4.0 . -6.0) a' e' c' a dis e) |
  \stemDown \once \override Beam.positions = #'(-5.4 . -4.5) a( e c' a e' c' \stemNeutral \once \override Beam.positions = #'(-4.1 . -5.7) a' e' c' a dis e) |
  \once \override Beam.positions = #'(3.4 . 4.1) f^( d! a f d' a \once \override Beam.positions = #'(-3.5 . -5.7) a' f' d' a f d) |
  \once \override Beam.positions = #'(2.9 . 4.1) f^( d a f d' a \once \override Beam.positions = #'(-3.5 . -5.7) a' f' d' a f d) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 144.58)) \euterpes-bars "46.79 86.53 125.18" \euterpes-places "7.13 10.33 13.6 16.72 19.71 22.98 26.25 30.1 33.45 36.72 40.5 43.56 | 48.28 50.97 54.17 57.66 60.72 63.77 67.84 70.68 73.95 77 80.28 83.33 | 88.27 90.96 94.38 97.44 100.42 103.4 106.38 110.45 113.43 116.56 119.69 122.74"
  \once \override Beam.positions = #'(-5.4 . -2.8) e( a c' e' a' c'') \once \override Beam.positions = #'(-5.4 . -3.1) e( gis b e' gis' b') |
  \once \override Beam.positions = #'(-3.6 . -1.7) a( c' e' a' c'' e'') \once \override Beam.positions = #'(-4.4 . -4.2) gis( e' b e' gis e') |
  \once \override Beam.positions = #'(-3.8 . -1.7) a( c' e' a' c'' e'') \once \override Beam.positions = #'(-4.3 . -4.3) e'( gis e' b e' gis) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 157.04)) \euterpes-bars "52.97 100.05 113.25 124.19" \euterpes-places "6.76 10.54 15.12 18.98 22.61 26.32 30.25 33.96 38.61 41.96 45.74 49.74 | 54.83 58.53 62.32 65.73 69.88 73.3 76.86 80.93 85.73 89.15 92.71 96.42 | 102.38 107.83 | 116.2"
  \once \override Beam.positions = #'(3.0 . 4.0) a^( e dis e a c' e') a( gis a c' e' |
  \once \override Beam.positions = #'(-3.2 . -3.2) a') c'( b c' e' a' c'') a'( gis' a' c'' e'' |
  a''4.) a' |
  a2.^\fermata \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
