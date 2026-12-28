\version "2.26.0"

% Ernesto Koehler, 35 Exercises for the Flute, Op. 33, Book I, No. 10 (Carl Fischer, 1905), printed page 11.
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
  left-margin = 9.50\mm
  right-margin = 9.50\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 10.52\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 11
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \null
  evenFooterMarkup = \markup \null
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #4.4 \bold \fromproperty #'page:page-number-string \hspace #0.9 } } % printed page number
  oddFooterMarkup = \markup \raise #4.34 \with-dimensions #'(0 . 0) #'(-4.34 . 0) \fill-line { \line { \hspace #0.58 \bold \fontsize #-2.5 "9088_15" } "" }
}

\header {
  tagline = ##f
}

\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #6.5 "10." } \fixed c' {
  \autoBreaksOff
  \override Slur.details.region-size = #9 % over a high note, not through it
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 8.58)) \euterpes-bars "49.75 83.34 119.02" \euterpes-places "12.87 15.28 17.4 19.88 22.15 24.49 26.76 28.8 31.14 33.41 35.82 38.16 40.79 42.99 45.03 47.3 | 51.39 53.51 56.07 58.56 61.04 63.53 65.65 67.92 70.11 71.94 74.13 76.25 78.22 80.69 | 84.66 86.85 89.48 91.68 93.8 95.99 97.96 100.23 102.5 104.69 107.17 109.51 111.27 113.61 115.65 117.63"
  \time 4/4 \clef treble \key d \major \once \override Score.MetronomeMark.extra-offset = #'(1.0 . 0.5) \once \override Score.MetronomeMark.font-size = #2 \tempo "Moderato." d''16(-\tweak extra-offset #'(-1.2 . -0.4) \f-\tweak extra-offset #'(2.4 . 3.2) _\markup \italic "risoluto." fis'') cis''( e'') b'( d'') a'( cis'') \once \override Beam.positions = #'(-1.2 . -1.2) g'( b') fis'( a') \once \override Beam.positions = #'(-2.2 . -2.2) e'( g') d'( fis') |
  \once \override Beam.positions = #'(-3.2 . -3.2) cis'( e') b( d') a( cis' e' g') \once \override Beam.positions = #'(-1.2 . -0.1) fis'( a' e'' d'' a'8^.) r |
  d''16( fis'') cis''( e'') b'( d'') a'( cis'') \once \override Beam.positions = #'(-1.1 . -1.2) g'( b') fis'( a') \once \override Beam.positions = #'(-2.1 . -2.2) e'( g') d'( fis') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 24.71)) \euterpes-bars "46.09 86.85 125.63" \euterpes-places "10.75 13.09 15.79 17.98 20.54 22.96 25.29 27.71 29.9 32.39 34.8 37.14 39.62 43.63 | 48.69 50.96 54.24 56.44 58.85 61.04 63.6 65.72 68.06 69.89 72.38 75.96 78 80.27 82.39 84.73 | 89.77 91.89 94.89 97.52 99.86 102.28 104.54 107.03 109.73 112 114.78 116.6 119.24 122.55"
  cis'( e') b( d') a( cis' e' g') \once \override Beam.positions = #'(-2.3 . -4.5) fis'( d' a fis) d8 r |
  \once \override Beam.positions = #'(-3.1 . -3.9) dis'16^. b( ais b \once \override Beam.positions = #'(-2.4 . -1.2) dis' fis' b' fis') e'( fis' g' a'! b'^> g' fis' e') |
  \once \override Beam.positions = #'(-3.1 . -4.2) dis'^. b( ais b \once \override Beam.positions = #'(-2.2 . -1.2) dis' fis' b' fis') \once \override Beam.positions = #'(-3.2 . -4.6) e'( b g b e8_.) r |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 38.54)) \euterpes-bars "50.22 88.24 125.89" \euterpes-places "10.89 12.94 16.6 18.79 21.35 23.54 26.25 28.29 30.56 33.12 35.53 38.45 41.01 43.35 45.98 48.25 | 53.08 55.27 58.49 60.75 63.31 65.58 67.92 70.33 72.23 74.64 76.69 79.39 81.66 84.82 | 89.77 92.11 94.23 96.72 99.13 101.62 104.4 106.15 108.49 111.71 113.61 115.29 117.63 119.82 121.87 123.92"
  \stemDown \once \override Beam.positions = #'(-3.6 . -4.4) cis'16^. a( gis a \stemNeutral cis' e' a' e') \once \override Beam.positions = #'(-2.3 . -1.1) d'( e' fis' g'! a'^> fis' e' d') |
  \stemDown \once \override Beam.positions = #'(-3.5 . -4.2) cis'!-. a( gis a \stemNeutral cis' e' a' e') d'( a fis a) d8 r |
  \once \override Beam.positions = #'(1.8 . 2.3) d16( fis) e( g) \once \override Beam.positions = #'(2.6 . 3.1) fis( a) g( b) \once \override Beam.positions = #'(3.8 . 3.2) a-.( c' a fis d fis a c') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 51.44)) \euterpes-bars "48.84 86.92 125.79" \euterpes-places "10.67 12.94 15.35 17.76 20.03 22.59 25.15 27.41 29.83 32.97 35.16 37.87 39.99 42.26 44.52 46.71 | 50.37 53.51 55.85 58.19 60.02 62.43 64.55 66.6 69.16 71.42 73.62 75.74 78 79.98 82.24 84.66 | 88.31 92.26 94.82 96.87 99.28 101.62 104.32 106.15 108.49 111.19 113.75 115.87 118.51 121.43 123.55"
  \once \override Beam.positions = #'(-2.2 . -1.8) d'( fis') e'( g') fis'( a') g'( b') \once \override Beam.positions = #'(-0.1 . -1.2) a'( c'' a' fis' d' fis' a' c'') |
  \once \override Beam.positions = #'(-0.8 . -1.3) a'( c'' a' fis' d' fis' a' c'') \once \override Beam.positions = #'(-0.2 . -1.3) a'( c'' a' fis' \once \override Beam.positions = #'(-3.0 . -1.2) d'\< fis' a' c'')\! |
  \once \override Beam.positions = #'(-0.1 . -1.2) e''8 c''16( fis') \once \override Beam.positions = #'(-2.2 . -3.0) a'( d') fis'( c') \once \override Beam.positions = #'(-3.5 . -4.6) e'( a) c'( fis) \once \override Beam.positions = #'(2.8 . 2.0) a_. d( e fis) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 63.26)) \euterpes-bars "50.3 89.45 125.89" \euterpes-places "10.75 14.18 16.45 18.93 22.22 24.86 27.49 30.05 32.31 34.94 37.58 39.99 42.55 45.25 47.81 | 51.98 55.27 57.75 60.53 64.04 66.38 68.72 71.21 73.84 76.03 78.52 80.71 82.9 85.24 87.44 | 90.8 93.72 96.28 98.47 100.81 102.93 105.35 108.49 110.61 112.8 115.29 117.26 119.53 121.72 123.92"
  \once \override Beam.positions = #'(-3.5 . -1.7) g8-\tweak extra-offset #'(2.8 . 0.7) \p g'16( b') \once \override Beam.positions = #'(-1.1 . -0.9) fis'( ais') g'( b') \once \override Beam.positions = #'(0.1 . -1.0) e''^>( d'') b'^. g'^. \once \override Beam.positions = #'(-2.4 . -4.3) e'^>\prall( d') b^. g^. |
  \once \override Beam.positions = #'(-5.1 . -3.0) d8 g'16( b') \once \override Beam.positions = #'(-1.0 . -0.8) fis'( ais') g'( b') \once \override Beam.positions = #'(0.1 . -0.9) e''^>( d'') b'^. g'^. \once \override Beam.positions = #'(-2.3 . -4.2) e'^>\prall( d') b^. g^. |
  \once \override Beam.positions = #'(2.0 . 1.1) fis8 d16( e fis g a b c' b a g \once \override Beam.positions = #'(2.2 . 3.2) fis g a b |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 77.36)) \euterpes-bars "51.36 88.28 125.45" \euterpes-places "11.4 14.33 17.84 19.96 23.25 24.93 27.27 30.34 32.53 35.75 37.65 40.57 43.64 46.57 49.86 | 52.56 55.78 58.27 61.12 63.02 65.36 67.7 70.69 72.89 75.3 77.2 79.47 81.66 83.71 85.97 | 89.7 92.33 94.6 97.45 99.42 101.91 104.32 107.47 109.73 111.85 114.05 116.6 118.8 121.58 123.84"
  c'8) d16( dis \once \override Beam.positions = #'(1.2 . 2.4) e eis fis g \once \override Beam.positions = #'(2.7 . 3.1) gis a ais b \once \override Beam.positions = #'(-3.0 . -2.0) c'\> cis' d'! dis' |
  e'8)-\tweak extra-offset #'(3.1 . -0.1) \p e'16( g') \once \override Beam.positions = #'(-2.2 . -1.8) dis'( fis') e'( g') \once \override Beam.positions = #'(-0.3 . -1.2) c''^>( b') g'^. fis'^. \stemDown \once \override Beam.positions = #'(-3.2 . -4.6) e'^>\prall( b) g^. fis^. |
  \stemNeutral \once \override Beam.positions = #'(-4.4 . -2.9) e8 e'16( g') \once \override Beam.positions = #'(-2.3 . -1.9) dis'( fis') e'( g') \once \override Beam.positions = #'(-0.1 . -1.2) c''^>( b') g'^. fis'^. \stemDown \once \override Beam.positions = #'(-3.0 . -4.9) e'\prall( b) g^. e-. |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 88.52)) \euterpes-bars "48.62 85.02 125.67" \euterpes-places "10.67 13.74 17.25 20.54 22.81 25.08 27.56 30.19 33.26 35.24 37.28 39.62 42.55 44.74 46.71 | 50.08 53.08 55.49 58.34 60.17 62.43 64.41 66.45 69.67 71.57 73.55 76.32 78.66 80.64 82.98 | 86.63 88.97 91.31 93.8 96.5 98.62 101.03 103.45 105.71 107.98 110.54 112.95 115.87 118.51 121.14 123.84"
  \stemNeutral \once \override Beam.positions = #'(-3.5 . -1.9) a8-\tweak extra-offset #'(2.0 . -0.1) \mf a'16( cis''!) \once \override Beam.positions = #'(-1.0 . -0.0) gis'( b') a'( cis'') a''^>( g''!) e''^. cis''^. \once \override Beam.positions = #'(-1.0 . -2.9) a'\prall( g') e'^. cis'^. |
  \stemDown \once \override Beam.positions = #'(-3.9 . -3.6) a8 a16( cis') \once \override Beam.positions = #'(-4.1 . -3.5) gis( b) a( cis') \stemNeutral \once \override Beam.positions = #'(-2.4 . -1.9) e'(-\tweak extra-offset #'(0.4 . 0.5) \<-\tweak extra-offset #'(-0.6 . 0.9) _\markup \italic "allargando." dis' e' fis' \once \override Beam.positions = #'(-1.0 . 0.0) g'! a' b' cis'')\! |
  d''(-\tweak extra-offset #'(-1.2 . -0.3) \f fis'')-\tweak extra-offset #'(2.1 . 0.1) _\markup \italic "a tempo." cis''( e'') b'( d'') a'( cis'') \once \override Beam.positions = #'(-1.1 . -1.1) g'( b') fis'( a') \once \override Beam.positions = #'(-2.3 . -2.3) e'( g') d'( fis') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 104.99)) \euterpes-bars "47.52 88.53 125.67" \euterpes-places "10.67 13.38 15.86 18.13 20.47 23.17 25.37 28.22 30.49 33.41 35.68 38.02 40.35 44.03 | 49.13 51.69 54.46 56.8 59.36 61.92 64.41 66.67 68.87 71.5 74.13 76.4 78.88 81.22 83.85 86.41 | 90.07 92.63 95.18 97.38 100.01 102.5 104.83 107.54 109.88 112 114.19 116.9 119.38 122.61"
  cis'( e') b( d') a( cis' e' g') \once \override Beam.positions = #'(-1.3 . 0.1) fis'( a' e'' d'') a'8^. r |
  d''16( fis'') cis''( e'') b'( d'') a'( cis'') \once \override Beam.positions = #'(-1.3 . -1.3) g'( b') fis'( a') \once \override Beam.positions = #'(-2.2 . -2.2) e'( g') d'( fis') |
  \once \override Beam.positions = #'(-3.3 . -3.1) cis'( e') b( d') \once \override Beam.positions = #'(-4.0 . -2.0) a( cis' e' g') \once \override Beam.positions = #'(-2.5 . -4.5) fis'( d' a fis) d8 r |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 118.59)) \euterpes-bars "49.13 85.32 125.82" \euterpes-places "11.77 13.96 16.89 19.08 21.27 23.61 25.95 28.58 30.78 32.9 35.16 38.02 40.06 42.62 44.89 46.93 | 51.83 53.95 57.17 59.29 61.56 63.46 65.5 68.06 70.11 72.16 74.28 76.32 78.88 82.72 | 87 89.48 92.63 94.75 96.87 99.13 101.25 103.45 105.57 108.05 110.61 113.68 116.24 118.94 121.36 123.99"
  \once \override Beam.positions = #'(-3.1 . -3.9) dis'16^. b( ais b \once \override Beam.positions = #'(-2.2 . -1.3) dis' fis' b' fis') e'( fis' g' a'! b'^> g' fis' e') |
  dis'^. b( ais b \once \override Beam.positions = #'(-2.3 . -1.3) dis' fis' b' fis') e'( b g b) e8 r |
  \stemDown \once \override Beam.positions = #'(-3.6 . -4.5) cis'16 a( gis a \stemNeutral cis' e' a' e') d'( e' fis' g'! a'^> fis' e' d') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 130.65)) \euterpes-bars "45.69 83.71 125.82" \euterpes-places "10.89 13.16 16.45 18.57 20.91 23.25 25.73 27.93 30.27 32.75 34.73 36.85 39.26 43.2 | 47.37 49.86 51.91 54.39 57.32 59.51 61.92 64.33 66.67 68.87 71.42 73.4 75.74 78.08 80.34 82.1 | 86.41 89.34 91.82 94.23 97.3 100.81 102.79 105.57 107.83 109.95 112.22 115.36 117.7 119.89 121.87 124.28"
  \stemDown \once \override Beam.positions = #'(-3.5 . -4.4) cis'^. a( gis a \stemNeutral cis' e' a' e') \stemDown \once \override Beam.positions = #'(-3.5 . -4.7) d'( a fis a) \stemNeutral d8_. r |
  \once \override Beam.positions = #'(2.2 . 3.1) e16(\< g) g( b) b( e') e'( g') \once \override Beam.positions = #'(-1.1 . -0.0) g'( b') b'( e'') \once \override Beam.positions = #'(-0.3 . -1.0) e''(\! b' g' b') |
  eis(-\tweak extra-offset #'(0.00 . -1.17) \< gis) gis( b) b( eis') eis'( gis') \once \override Beam.positions = #'(-1.1 . 0.1) gis'( b') b'( eis'')\! \once \override Beam.positions = #'(0.1 . -1.0) eis''( b' gis' b') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 144.54)) \euterpes-bars "46.86 84.29 125.74" \euterpes-places "10.75 13.74 16.01 18.5 20.62 22.96 25.59 27.56 30.12 32.46 34.87 37.5 39.77 42.11 44.45 | 48.03 51.54 53.81 56.29 58.78 60.9 63.68 66.16 68.43 70.91 73.18 75.52 77.79 79.91 82.17 | 85.61 89.26 91.53 93.94 96.57 99.13 101.69 104.83 107.25 109.81 112.44 115.07 117.92 120.7 123.48"
  a'8-\tweak extra-offset #'(-0.4 . -0.2) \f fis''16( d'') d''( a') a'( fis') \once \override Beam.positions = #'(-2.2 . -3.7) fis'( d') d'( a) \once \override Beam.positions = #'(2.9 . 1.9) a( fis) fis( d) |
  \once \override Beam.positions = #'(0.4 . -1.1) cis8 a'16( g') \once \override Beam.positions = #'(-2.0 . -3.1) g'( e') e'( cis') \once \override Beam.positions = #'(3.8 . 3.0) cis'( a) a( g) \once \override Beam.positions = #'(2.6 . 2.9) g( e) e( a) |
  \once \override Beam.positions = #'(1.4 . -0.1) d8 d''16( a') cis''( a') e''( a') \once \override Beam.positions = #'(-0.4 . -1.1) d''( a') fis'( a') g'\prall( fis' g' a') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 158.06)) \euterpes-bars "39.55 70.47 101.47 115.8 124.65" \euterpes-places "10.53 13.23 15.13 16.89 18.57 20.4 22.3 24.27 25.88 27.85 29.53 31.73 33.48 35.46 37.28 | 40.72 43.57 45.69 47.59 49.86 51.61 53.51 56.15 58.05 59.95 61.85 63.68 65.36 67.04 68.94 | 71.86 74.5 76.47 78.44 80.49 82.39 84.36 86.85 88.53 90.58 92.41 94.31 96.21 97.96 100.01 | 102.93 105.58 109.37 113.45 | 117.48 121.08"
  \once \override Beam.positions = #'(-2.9 . -3.7) fis'8^.-\tweak extra-offset #'(-0.5 . -0.0) \p d'16( a) cis'( a) e'( a) d'( a fis a) \once \override Beam.positions = #'(2.4 . 2.9) g\trill( fis g a) |
  \once \override Beam.positions = #'(2.2 . 1.2) fis8 d16(-\tweak extra-offset #'(0.00 . -1.32) \< e fis g a b cis' d' e' fis' \once \override Beam.positions = #'(-1.0 . 0.1) g' a' b' cis''\! |
  \stemUp \once \override Beam.positions = #'(-0.7 . 1.1) d''8) d16(\< e \stemNeutral \once \override Beam.positions = #'(2.2 . 3.4) fis g a b \once \override Beam.positions = #'(-3.2 . -1.9) cis' d' e' fis' \once \override Beam.positions = #'(-1.0 . -0.2) g' a' b' cis'' |
  d''4)\! r fis''^> r |
  d2\fermata r |
  \bar "|."
  }
  \layout { \context { \Score \omit BarNumber } }
}
