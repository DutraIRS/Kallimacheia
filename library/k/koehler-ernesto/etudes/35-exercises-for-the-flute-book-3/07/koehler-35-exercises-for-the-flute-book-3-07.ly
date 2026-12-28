\version "2.26.0"

% Ernesto Koehler, 35 Exercises for the Flute, Op. 33, Book III, No. 7 (Carl Fischer, 1905), printed page 16 to 17.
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
  left-margin = 9.79\mm
  right-margin = 9.79\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 9.91\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 16
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #-0.1 \lower #4.2 \bold \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \raise #5.26 \with-dimensions #'(0 . 0) #'(-5.26 . 0) \fill-line { \line { \hspace #0.15 \bold \fontsize #-2.5 "9090_17" } "" }
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #3.1 \bold \fromproperty #'page:page-number-string \hspace #-0.5 } } % printed page number
  oddFooterMarkup = \markup \raise #5.65 \with-dimensions #'(0 . 0) #'(-5.65 . 0) \fill-line { \line { \hspace #0.87 \bold \fontsize #-2.5 "9090_17" } "" }
}

\header {
  tagline = ##f
}

\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #6.5 "7." } \fixed c' {
  \autoBreaksOff
  \override Slur.details.region-size = #9 % over a high note, not through it
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 7.83)) \euterpes-bars "50.24 84.13 118.28" \euterpes-places "13.54 15.65 17.98 20.1 23.15 25.34 27.81 29.78 32.76 35.17 37.64 39.68 41.87 43.98 46.02 48.49 | 51.77 53.88 55.85 57.45 60.58 62.4 64.36 66.55 69.02 70.99 73.03 74.92 76.96 78.78 80.89 82.93 | 85.55 87.81 89.7 91.52 94.44 96.33 98.29 100.33 103.25 104.92 107.03 108.85 110.89 112.78 114.97 117.01"
  \time 4/4 \clef treble \key a \major \once \override Score.MetronomeMark.font-size = #2 \once \override Score.MetronomeMark.extra-offset = #'(0.8 . -0.5) \tempo "Allegro spiritoso." \autoBreaksOff \once \override Beam.positions = #'(-2.9 . -4.2) fis'16-\tweak extra-offset #'(-0.7 . 0.1) _\markup { \fontsize #-0.5 \italic \bold "con bravura." }( cis' a fis \once \override Beam.positions = #'(2.2 . 4.0) eis fis a cis') \once \override Beam.positions = #'(-3.0 . -4.3) fis'^>( cis' a fis) \once \override Beam.positions = #'(-3.0 . -4.4) gis'^>( cis' a fis) |
  \once \override Beam.positions = #'(-3.0 . -4.4) a'^>( cis' a fis eis fis a cis') \once \override Beam.positions = #'(-2.7 . -4.3) gis'^>( cis' a fis) \once \override Beam.positions = #'(-3.0 . -4.3) fis'^>( cis' a fis) |
  \once \override Beam.positions = #'(-2.5 . -4.1) fis'^>( d' b gis \once \override Beam.positions = #'(2.8 . 4.1) eis gis b d') \once \override Beam.positions = #'(-2.9 . -4.6) gis'^>( d' b eis) \once \override Beam.positions = #'(-2.9 . -4.9) cis''^>( d' b eis) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 21.86)) \euterpes-bars "49.84 86.24 124.62" \euterpes-places "11.14 13.54 15.36 17.77 21.04 22.79 25.27 27.45 30.8 33.13 35.31 37.72 39.75 42.08 44.27 46.45 | 50.53 52.86 55.26 57.37 59.63 61.74 64.07 66.33 68.66 70.77 73.03 75.07 77.54 79.95 82.2 84.39 | 88.39 90.43 92.69 95.16 97.06 99.31 101.64 103.97 106.16 108.63 110.89 113.15 115.48 117.88 120.43 122.83"
  \once \override Beam.positions = #'(-3.0 . -4.2) b'( d' b gis \once \override Beam.positions = #'(2.9 . 4.3) eis gis b d') \once \override Beam.positions = #'(-3.2 . -4.8) a'^>( d' b eis) \once \override Beam.positions = #'(-3.0 . -4.8) gis'^>( d' b eis) |
  gis'^>( fis' cis' a) b'^>( a' fis' cis') \once \override Beam.positions = #'(-0.0 . -1.3) d''^>( cis'' a' fis') \once \override Beam.positions = #'(0.1 . -0.3) gis''^>( fis'' cis'' a') |
  \once \override Beam.positions = #'(0.1 . -1.3) d''^>( cis'' a' fis') b'^>( a' fis' cis') gis'^>( fis' cis' a) \once \override Beam.positions = #'(4.2 . 3.2) d'^>_( cis' a fis) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 35.85)) \euterpes-bars "47.55 85.95 124.58" \euterpes-places "11.07 13.18 15 18.06 21.12 23.08 26.21 28.54 30.65 32.11 34.15 36.26 39.1 41.28 43.69 45.94 | 49.07 50.53 52.79 55.92 58.61 60.65 63.93 66.11 68.44 70.77 73.03 74.92 77.11 79.44 81.69 83.66 | 88.25 90.5 92.69 94.51 97.78 99.75 101.94 104.27 107.03 109.51 111.69 113.88 115.99 118.39 120.43 122.69"
  \once \override Beam.positions = #'(2.2 . 1.8) gis( d cis eis \once \override Beam.positions = #'(-4.3 . -2.7) gis cis' eis' gis' \stemUp \once \override Beam.positions = #'(0.2 . 1.5) d''-\tweak extra-offset #'(-0.2 . 3.5) ^>) d( cis eis \stemNeutral \once \override Beam.positions = #'(-4.3 . -2.8) gis cis' eis' gis' |
  \stemUp \once \override Beam.positions = #'(0.2 . 1.6) cis''-\tweak extra-offset #'(-0.2 . 2.9) ^>) d( cis eis \stemNeutral \once \override Beam.positions = #'(-4.3 . -2.7) gis cis' eis' gis') \once \override Beam.positions = #'(-1.9 . -2.9) b'^>( gis' eis' cis' \once \override Beam.positions = #'(3.2 . 4.7) eis gis cis' eis') |
  \once \override Beam.positions = #'(-3.0 . -4.5) fis'^>( cis' a fis \once \override Beam.positions = #'(2.6 . 3.9) eis fis a cis') \once \override Beam.positions = #'(-3.1 . -4.7) fis'^>( cis' a fis) \once \override Beam.positions = #'(-3.1 . -4.7) gis'^>( cis' a fis) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 48.54)) \euterpes-bars "47.18 87.12 124.76" \euterpes-places "11.21 13.62 15.44 17.62 20.82 22.79 25.19 27.23 30.14 32.18 34.66 36.77 38.74 40.85 43.4 45.58 | 48.71 51.91 53.52 55.85 58.83 61.23 62.98 65.6 68.59 70.92 72.96 75.36 77.69 79.95 82.06 84.17 | 87.74 89.7 92.18 94.44 96.55 98.8 100.92 103.46 106.09 108.27 110.53 113.08 115.62 118.1 120.43 122.83"
  \once \override Beam.positions = #'(-3.1 . -4.7) a'^>( cis' a fis eis fis a cis') \once \override Beam.positions = #'(-3.0 . -4.6) gis'^>( cis' a fis) \once \override Beam.positions = #'(-2.9 . -4.8) fis'^>( cis' a fis) |
  \once \override Beam.positions = #'(-2.0 . -3.3) fis'^>( e'! d' b \once \override Beam.positions = #'(3.4 . 4.8) e! b d' e') fis'^>( e' d' b) \once \override Beam.positions = #'(-1.8 . -3.3) gis'^>( e' d' b) |
  fis'^>( e' d' b \once \override Beam.positions = #'(3.5 . 4.7) e b d' e') \once \override Beam.positions = #'(-2.0 . -3.3) fis'( e' d' b) \once \override Beam.positions = #'(-2.5 . -4.0) e'( d' b gis) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 60.88)) \euterpes-bars "49.37 88.25 124.69" \euterpes-places "11.21 13.62 15.51 18.42 21.77 23.59 25.99 28.25 30.51 32.98 35.24 38.23 40.48 42.81 45.29 47.47 | 51.33 53.22 55.85 58.25 61.38 63.64 65.82 68.01 70.34 72.88 75.07 77.25 79.58 81.84 84.24 86.5 | 89.99 92.11 94.58 96.91 99.1 101.35 103.46 105.43 107.61 109.8 111.4 114.24 116.21 118.03 121.08 123.27"
  \once \override Beam.positions = #'(3.9 . 2.4) cis'_( a fis cis) \once \override Beam.positions = #'(-3.0 . -3.2) cis'( a') b( gis') \once \override Beam.positions = #'(-4.0 . -4.1) a( fis') gis( eis') \once \override Beam.positions = #'(-3.5 . -3.7) b( gis') a( fis') |
  \once \override Beam.positions = #'(4.2 . 2.4) d'_( b fis d) \once \override Beam.positions = #'(-2.7 . -2.8) d'( b') cis'( a') \once \override Beam.positions = #'(-3.4 . -3.9) b( gis') a( fis') \once \override Beam.positions = #'(-2.9 . -3.3) cis'( a') b( gis') |
  \once \override Beam.positions = #'(-3.1 . -4.6) fis'( cis' a fis) \once \override Beam.positions = #'(-0.8 . -1.3) a'( cis'' a' fis') \once \override Beam.positions = #'(-2.3 . -3.1) d''^> d'( cis' c' b c' cis' d') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 73.49)) \euterpes-bars "47.04 84.68 124.69" \euterpes-places "11.21 13.62 15.73 17.69 19.8 22.21 24.17 26.36 28.47 30.29 33.35 35.24 38.3 40.34 42.16 45.51 | 48.35 50.39 52.72 54.68 57.01 59.41 61.38 63.64 65.89 67.28 70.55 73.54 75.58 77.4 80.53 82.93 | 85.99 88.61 90.87 93.93 96.11 98.88 101.06 103.46 105.65 108.27 110.53 113.08 115.26 117.81 120.43 122.61"
  \once \override Beam.positions = #'(-4.1 . -4.6) d''( b) b'( fis) \once \override Beam.positions = #'(-3.8 . -4.6) d''( b) b'( fis) \once \override Beam.positions = #'(-2.9 . -3.3) cis''^> cis'( c' b ais b c' cis') |
  \once \override Beam.positions = #'(-3.8 . -4.5) cis''( a) a'( fis) \once \override Beam.positions = #'(-3.9 . -4.4) cis''( a) a'( fis) \once \override Beam.positions = #'(-3.7 . -4.2) b'^> b( ais a gis a ais b) |
  \once \override Beam.positions = #'(-4.4 . -5.5) b'( gis) gis'( eis) \once \override Beam.positions = #'(-4.3 . -5.5) b'( gis) gis'( eis) \once \override Beam.positions = #'(-3.1 . -4.5) fis'( cis' a fis) \once \override Beam.positions = #'(-2.2 . -3.5) a'(\( fis' cis' a) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 84.31)) \euterpes-bars "47.33 85.55 124.76" \euterpes-places "11.14 13.25 15.44 17.4 20.68 22.86 25.19 27.38 29.42 31.75 34.08 36.26 38.59 40.92 43.25 45.36 | 49.22 51.11 53.15 55.26 58.39 60.8 63.2 65.09 67.42 69.46 72.81 75.21 77.47 79.8 81.77 84.1 | 86.94 90.29 92.54 94.87 97.2 99.61 101.79 104.12 106.45 108.71 111.04 113.37 115.91 117.95 120.5 122.69"
  \once \override Beam.positions = #'(-4.2 . -2.8) gis\) d''( b' gis' \once \override Beam.positions = #'(-3.8 . -3.0) eis' d' b cis'') \once \override Beam.positions = #'(-3.5 . -4.6) fis'( cis' a fis) \once \override Beam.positions = #'(-2.2 . -3.7) a'(\( fis' cis' a) |
  \once \override Beam.positions = #'(-4.2 . -2.7) gis\) d''( b' gis' \once \override Beam.positions = #'(-3.8 . -2.9) eis' d' b cis'') fis'( cis') eis'!( cis') fis'( cis') eis'( cis') |
  fis'( eis' fis' eis' fis' eis' fis' eis' fis' eis' fis' eis' fis' eis' fis' eis' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 97.55)) \euterpes-bars "49.29 87.45 124.76" \euterpes-places "12.31 16.09 18.42 21.12 23.15 26.36 28.98 31.02 33.64 35.75 38.01 40.48 42.96 45.36 47.47 | 51.04 53.3 56.5 58.61 61.74 63.86 66.11 68.08 70.34 72.45 74.78 77.11 79.22 80.97 83.44 85.55 | 89.34 91.52 94.44 96.62 98.88 101.21 103.46 105.43 107.69 110.02 112.27 114.6 116.5 118.68 120.94 122.98"
  \once \override Beam.positions = #'(4.5 . 3.1) e'!8) dis16( e \once \override Beam.positions = #'(-4.3 . -3.0) gis b d'! e' \once \override Beam.positions = #'(-1.0 . 0.1) gis' b' d'' fis'' \once \override Beam.positions = #'(0.1 . -1.0) e'' d'' b' gis') |
  a'^>( e' c' a gis! a c' e') \once \override Beam.positions = #'(-2.5 . -3.7) a'^>( e' c' a) b'^>( e' c' a) |
  c''^>( e' c' a gis a c' e') \once \override Beam.positions = #'(-2.2 . -3.5) b'( e' c' a) \once \override Beam.positions = #'(-2.3 . -3.8) a'( e' c' a) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 109.31)) \euterpes-bars "48.2 84.75 124.62" \euterpes-places "11.14 14.34 16.53 18.64 21.77 23.95 26.36 28.54 30.73 33.13 35.46 37.64 39.68 41.72 44.2 46.45 | 49.8 52.72 55.04 57.16 60.14 61.96 64.15 66.18 68.88 71.21 73.17 74.92 77.11 79.07 81.55 83.44 | 87.45 89.92 92.83 94.58 97.49 99.31 102.08 105.14 107.03 108.78 111.76 113.88 116.72 118.83 120.72 122.83"
  \once \override Beam.positions = #'(-1.9 . -3.4) a'( f' d' b \once \override Beam.positions = #'(-4.6 . -3.0) gis! b d' f') \once \override Beam.positions = #'(-2.1 . -4.2) b'( f' d' gis) \once \override Beam.positions = #'(-2.2 . -4.3) e''( f' d' gis) |
  \once \override Beam.positions = #'(-1.9 . -3.3) d''( f' d' b \once \override Beam.positions = #'(-4.4 . -3.0) gis! b d' f') \once \override Beam.positions = #'(-2.5 . -4.1) c''( f' d' gis) \once \override Beam.positions = #'(-1.3 . -2.1) b'( f' e' d' |
  \once \override Beam.positions = #'(4.1 . 2.9) c') c( cis d \once \override Beam.positions = #'(1.3 . 2.4) dis e fis! gis!) \once \override Beam.positions = #'(3.0 . 1.9) a e( c e \once \override Beam.positions = #'(-3.6 . -2.5) a c' e' a') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 121.15)) \euterpes-bars "48.13 84.79 124.8" \euterpes-places "11.58 14.49 17.47 19.51 21.92 24.61 27.74 29.49 32.26 34.44 36.26 38.44 40.48 42.38 44.49 46.53 | 49.51 51.4 54.32 55.99 58.39 60.51 62.33 64.58 66.84 70.04 72.08 74.19 76.74 78.78 80.89 83.15 | 86.5 88.61 91.67 93.71 95.75 97.64 100.04 102.66 105.65 108.56 110.89 113.22 115.84 118.1 120.36 122.98"
  e( f gis! b \once \override Beam.positions = #'(-2.4 . -1.0) d' f' gis'! b') \once \override Beam.positions = #'(-0.0 . -1.0) f''( d'' b' gis' \once \override Beam.positions = #'(-3.0 . -4.3) f' d' b gis) |
  \once \override Beam.positions = #'(-3.9 . -3.8) e'-. a( c' e') \once \override Beam.positions = #'(3.6 . 4.7) e( a c' e' \once \override Beam.positions = #'(-0.4 . 0.1) a' c'' e'' c'' \once \override Beam.positions = #'(-2.3 . -3.7) a' e' c' a) |
  \once \override Beam.positions = #'(-3.9 . -3.2) e' a( c' e') \once \override Beam.positions = #'(3.3 . 4.7) e( a c' e' \once \override Beam.positions = #'(-0.3 . 0.1) a' c'' e'' c'' \once \override Beam.positions = #'(-2.4 . -3.7) a' e' c' a) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 134.61)) \euterpes-bars "49.15 90.5 108.82 124.54" \euterpes-places "11.43 14.2 16.6 19 21.12 23.45 25.63 27.81 31.31 33.49 35.9 38.08 40.48 42.59 45.07 47.18 | 50.68 53.95 56.14 58.32 60.8 62.98 64.87 67.5 70.41 74.05 77.18 79.22 81.26 83.88 86.35 88.76 | 95.31 97.13 99.68 102.08 104.34 106.45 | 110.45 112.57 115.77 118.03 120.28 122.9"
  \once \override Beam.positions = #'(-4.9 . -3.9) e'-. gis!( b e') \once \override Beam.positions = #'(3.1 . 4.6) e( gis b e' \once \override Beam.positions = #'(-1.1 . 0.0) gis' b' e'' b' \once \override Beam.positions = #'(-2.6 . -4.5) gis' e' b gis) |
  \once \override Beam.positions = #'(-4.1 . -3.6) e'-. gis!( d' e') \once \override Beam.positions = #'(2.9 . 4.1) e( gis b d' \once \override Beam.positions = #'(-2.1 . -1.0) e' gis'!-\tweak extra-offset #'(1.3 . -0.4) _\markup { \fontsize #-0.5 \italic \bold "dim." } cis''!) b'^> \once \override Beam.positions = #'(-1.8 . -3.5) gis'^> e'^> d'^> b^> \bar "||" |
  \once \override Staff.TimeSignature.extra-offset = #'(-0.2 . 0) \time 3/8 \once \override Beam.positions = #'(4.1 . 4.0) a_(_\markup { \fontsize #-0.5 \italic \bold "a tempo." } cis' a gis cis' gis |
  \once \override Beam.positions = #'(1.9 . 2.4) fis e dis e fis gis) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 148.37)) \euterpes-bars "29.09 48.93 68.15 86.83 107.36 124.83" \euterpes-places "11.58 14.78 17.62 20.53 23.45 26.79 | 30.94 33.71 37.42 40.34 43.4 46.38 | 50.31 53.3 56.14 59.56 62.47 65.38 | 69.75 72.59 75.87 78.93 81.48 84.53 | 89.63 92.69 95.89 98.59 101.5 104.7 | 108.92 112.13 115.11 118.1 121.47"
  \once \override Beam.positions = #'(3.7 . 3.7) a_( cis' a gis cis' gis |
  fis e dis e fis gis |
  \once \override Beam.positions = #'(3.7 . 3.7) a cis' a gis cis' gis |
  \once \override Beam.positions = #'(3.7 . 3.5) fis cis' fis e cis' e |
  \once \override Beam.positions = #'(3.7 . 4.0) dis cis' dis e cis' e |
  \once \override Beam.positions = #'(3.6 . 3.6) fis cis' fis e) r8 |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 158.56)) \euterpes-bars "28.69 48.35 67.42 87.15 106.23 124.65" \euterpes-places "11.43 14.42 17.26 20.97 23.52 26.21 | 30.36 33.13 35.9 39.61 42.38 46.23 | 49.8 52.35 55.41 59.27 62.03 64.73 | 69.17 72.08 74.92 77.83 80.53 84.9 | 88.9 91.96 94.8 97.78 100.55 103.97 | 107.69 110.67 113.8 116.57 119.19 122.1"
  \once \override Beam.positions = #'(-3.4 . -3.8) b16( d' b ais d' ais |
  \once \override Beam.positions = #'(3.8 . 3.0) b e fis gis! a ais |
  b d' b ais d' ais |
  \once \override Beam.positions = #'(3.7 . 3.1) b e fis gis a ais |
  \once \override Beam.positions = #'(-3.6 . -4.2) b d' b a d' a |
  \stemDown \once \override Beam.positions = #'(-4.4 . -5.1) gis d' gis fis d' fis |
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 9.31)) \euterpes-bars "26.28 43.05 58.95 75.54 91.7 108.9 125.53" \euterpes-places "12.12 14.67 16.92 19.24 21.78 24.25 | 27.81 31.22 34.05 36.3 38.62 41.02 | 44.72 47.12 49.95 52.13 54.52 56.77 | 60.48 62.95 65.92 68.97 71.22 73.69 | 77.03 79.86 82.26 84.73 87.56 89.81 | 93.29 96.05 99.17 101.64 104.55 106.94 | 110.79 113.04 115.51 118.05 120.66 123.28"
  \stemNeutral \once \override Beam.positions = #'(-5.2 . -3.4) e b a gis fis' e' |
  \once \override Beam.positions = #'(-4.2 . -4.3) gis f' e' gis cis' b) |
  \once \override Beam.positions = #'(-3.8 . -4.4) a( cis'') a-. gis( cis'') gis-. |
  fis_( e) dis-. e-. fis-. gis-. |
  \once \override Beam.positions = #'(-3.7 . -4.2) a( cis'') a-. gis( cis'') gis-. |
  \once \override Beam.positions = #'(1.8 . 2.4) fis_( e) dis-. e-. fis-. gis-. |
  \once \override Beam.positions = #'(-3.4 . -4.4) a( cis'') a-. gis( cis'') gis-. |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 21.12)) \euterpes-bars "26.5 43.45 57.32 73.47 90.82 107.89 125.53" \euterpes-places "12.2 14.45 16.92 19.17 21.64 24.25 | 29.62 31.73 34.05 36.52 38.77 41.31 | 45.09 47.55 49.8 52.13 54.11 | 58.88 60.98 63.53 67.01 69.04 71.8 | 75.07 77.1 79.5 82.84 85.02 88.65 | 92.71 94.74 97.29 100.84 103.02 105.56 | 109.55 112.02 114.71 117.18 119.94 123.42"
  \once \override Beam.positions = #'(-4.5 . -5.2) fis( cis'') fis-. e( cis'') e-. |
  \once \override Beam.positions = #'(-5.5 . -5.1) dis( cis'') dis-. e( cis'') e-. |
  \once \override Beam.positions = #'(-4.4 . -5.0) fis( cis'') fis-. e-. r8 |
  b16( d'') b-. ais( d'') ais-. |
  b_( e) fis-. gis!-. a-. ais-. |
  b( d'') b-. ais( d'') ais-. |
  \once \override Beam.positions = #'(3.3 . 2.8) b_( e) fis-. gis-. a-. ais-. |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 33.12)) \euterpes-bars "24.61 38.7 52.38 65.96 85.27 99.1 112.6 125.45" \euterpes-places "12.12 14.23 16.26 18.66 20.62 22.94 | 26.14 28.39 30.57 32.6 34.7 37.03 | 40.22 42.4 44.43 46.68 48.72 50.89 | 53.87 55.9 58.08 60.26 62.15 64.03 | 72.75 74.92 77.03 78.84 81.31 83.64 | 86.9 89.08 91.4 93.44 95.54 97.65 | 100.7 102.22 104.4 106.58 108.47 110.93 | 113.98 115.87 117.69 119.36 121.46 123.93"
  \once \override Beam.positions = #'(-3.5 . -3.7) b( d'') b-. a( d'') a-. |
  \once \override Beam.positions = #'(-4.1 . -4.6) gis( d'') gis-. fis( d'') fis-. |
  \once \override Beam.positions = #'(-5.1 . -3.8) e( b) a-. gis( fis') e'-. |
  \once \override Beam.positions = #'(-1.1 . -0.1) gis'( fis'') e''-. d''-. cis''-. b'-. \bar "||" |
  \key f \major a'( f' c' a f a |
  \once \override Beam.positions = #'(-2.9 . -3.8) c' f' a' f' c' a) |
  a'( f' c' a f a |
  \once \override Beam.positions = #'(-2.9 . -3.5) c' f' a' f' c' a) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 45.06)) \euterpes-bars "23.74 40.18 57.03 74.82 91.11 109.45 125.24" \euterpes-places "9.08 11.76 13.79 16.41 19.31 21.85 | 25.27 27.37 30.06 33.11 35.57 38.19 | 41.67 44.21 47.05 49.95 52.42 54.74 | 58.88 61.64 64.61 67.08 70.06 72.75 | 76.45 78.99 81.53 83.85 86.83 89.44 | 92.64 96.05 98.23 101.28 103.89 107.67 | 111.22 113.69 116.89 118.7 120.74 123.35"
  a'( e' c' bes e bes |
  \once \override Beam.positions = #'(-2.9 . -3.2) c' e' a' e' c' bes) |
  \once \override Beam.positions = #'(-3.1 . -4.9) g'( e' c' bes e bes |
  \once \override Beam.positions = #'(-2.9 . -3.1) c' e' g' e' c' bes) |
  d''( e' c' bes e g |
  bes b c' e' g' gis') |
  a'( bes' b' d'' c'' a') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 58.42)) \euterpes-bars "23.6 39.89 56.88 74.63 91.51 108.87 125.09" \euterpes-places "8.86 10.89 13.94 16.41 18.95 21.64 | 25.19 27.08 30.06 32.67 35.5 38.12 | 41.6 43.85 47.12 49.88 52.35 54.67 | 58.59 61.42 64.25 66.87 69.77 72.53 | 76.59 79.14 81.46 84 87.12 89.73 | 93.29 95.91 98.88 101.5 104.04 106.58 | 110.86 113.4 115.73 117.9 120.15 122.91"
  \once \override Beam.positions = #'(-1.2 . -1.2) f'( g' gis' bes' a' f') |
  \once \override Beam.positions = #'(-2.9 . -3.0) c'( d' e' g' f' c') |
  \once \override Beam.positions = #'(-3.8 . -3.8) a( bes b d' c' a) |
  \once \override Beam.positions = #'(1.9 . 2.3) f_( c d e f g) |
  \once \override Beam.positions = #'(-3.9 . -1.9) a( c' d' e' f' g') |
  a'( f' c' a f a |
  \once \override Beam.positions = #'(-2.9 . -3.8) c' f' a' f' c' a) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 70.47)) \euterpes-bars "23.74 40.08 56.81 74.67 91.15 106.94 125.09" \euterpes-places "9.08 11.47 13.94 16.55 19.02 21.64 | 25.27 27.08 29.98 32.89 35.36 38.12 | 41.6 44.14 47.05 50.17 52.42 54.81 | 58.52 61.42 64.32 66.79 69.84 72.6 | 76.45 78.99 81.46 83.93 86.61 89.59 | 92.86 94.82 97.14 99.61 101.79 104.26 | 108.97 112.02 114.49 116.89 120.66 122.84"
  a'( f' c' a f a |
  \once \override Beam.positions = #'(-3.0 . -3.8) c' f' a' f' c' a) |
  a'( f' d' a f a |
  \once \override Beam.positions = #'(-2.8 . -3.9) d' f' a' f' d' a) |
  a'( f' d' a f a |
  \once \override Beam.positions = #'(-2.8 . -3.9) d' f' a' f' d' a) |
  a'( fis' c' a fis a |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 82.67)) \euterpes-bars "23.6 39.86 56.48 73.84 91.48 109.45 117.36" \euterpes-places "9.22 12.49 14.52 16.92 19.09 21.64 | 25.05 27.95 30.27 32.82 36.3 38.19 | 41.46 44.58 46.76 49.77 52.49 55.03 | 60.19 63.99 67.3 69.45 73.18 | 77.46 79.57 82.73 85.96 88.54 90.68 | 95.22 98.23 101.24 103.67 107.34 109.37 | 112.57 116.53"
  \once \override Beam.positions = #'(-2.8 . -3.9) c' fis' a' fis' c' a) |
  a'( fis' c' a fis a |
  \once \override Beam.positions = #'(-2.9 . -2.9) c' fis' a' fis' dis' c' |
  \once \override Beam.positions = #'(1.1 . 4.0) cis'8) cis16( fis a cis'! |
  \once \override Beam.positions = #'(-1.2 . 0.1) fis' a' cis'' fis'' e'' d'' |
  \once \override Beam.positions = #'(-1.9 . -2.2) cis'') fis'( eis' fis' gis' fis') |
  a'4(-\tweak extra-offset #'(0.4 . -1.0) _\markup { \fontsize #-0.9 \italic \bold "rall." } gis'8) \bar "||" |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 94.46)) \euterpes-bars "49.04 86.1 125.02" \euterpes-places "14.45 16.26 18.59 20.47 23.67 25.63 27.44 29.62 32.53 34.41 36.95 39.42 41.31 43.56 45.52 47.77 | 50.31 52.71 54.74 56.63 59.68 61.49 64.03 65.85 68.97 70.86 72.82 74.85 77.25 79.72 82.04 84.43 | 87.77 89.95 92.06 94.53 97.36 99.75 101.86 104.33 107.38 109.63 112.24 114.27 116.6 118.78 120.81 123.06"
  \time 4/4 \key a \major \once \override Score.MetronomeMark.font-size = #2 \once \override Score.MetronomeMark.extra-offset = #'(1.1 . -0.3) \tempo "Tempo I." \once \override Beam.positions = #'(-2.8 . -4.4) fis'16( cis' a fis \once \override Beam.positions = #'(2.4 . 3.8) eis fis a cis') \once \override Beam.positions = #'(-2.9 . -4.4) fis'( cis' a fis) \once \override Beam.positions = #'(-3.0 . -4.5) gis'( cis' a fis) |
  \once \override Beam.positions = #'(-3.0 . -4.5) a'( cis' a fis \once \override Beam.positions = #'(2.3 . 3.8) eis fis a cis') \once \override Beam.positions = #'(-3.0 . -4.3) gis'( cis' a fis) \once \override Beam.positions = #'(-2.4 . -4.3) fis'( cis' a fis) |
  \once \override Beam.positions = #'(-2.6 . -4.1) fis'( d' b gis \once \override Beam.positions = #'(2.9 . 4.0) eis gis b d') \once \override Beam.positions = #'(-2.7 . -4.7) gis'( d' b eis) \once \override Beam.positions = #'(-2.7 . -4.8) cis''( d' b eis) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 107.20)) \euterpes-bars "51.04 89.23 124.91" \euterpes-places "11.98 14.08 16.41 19.38 22.29 24.47 26.86 29.26 32.02 34.49 36.95 39.57 42.04 44.36 46.32 48.42 | 51.76 54.02 56.34 59.1 61.35 63.96 66.5 69.04 71.44 73.84 76.3 78.7 80.73 83.56 85.6 87.77 | 90.82 92.93 94.96 97.43 99.68 102.08 104.62 106.58 108.9 111.37 113.48 115.65 117.98 119.94 121.68 123.42"
  \once \override Beam.positions = #'(-2.7 . -4.7) b'( d' b gis \once \override Beam.positions = #'(2.8 . 4.1) eis gis b d') \once \override Beam.positions = #'(-2.9 . -5.5) a'( d' b eis) gis'( d' b eis) |
  gis'( fis' cis' a) b'( a' fis' cis') \once \override Beam.positions = #'(0.1 . -1.2) d''( cis'' a' fis') \once \override Beam.positions = #'(0.1 . -0.3) gis''( fis'' cis'' a') |
  \once \override Beam.positions = #'(-0.1 . -1.3) d''( cis'' a' fis') b'( a' fis' cis') gis'( fis' cis' a) d'_( cis' a fis |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 121.39)) \euterpes-bars "48.79 86.58 124.73" \euterpes-places "12.05 14.16 16.12 19.24 22.22 24.39 27.52 29.48 31.44 33.32 35.57 38.19 40.8 43.2 45.01 47.26 | 50.09 51.98 54.09 57.43 60.04 62.44 65.41 67.37 69.62 71.8 73.62 76.09 78.19 80.37 82.69 85.02 | 88.36 90.53 92.93 95.11 98.37 100.84 102.88 104.69 106.87 108.97 111.3 113.84 116.09 118.56 120.66 122.91"
  \once \override Beam.positions = #'(2.2 . 1.4) gis)( d cis eis \once \override Beam.positions = #'(-4.1 . -2.1) gis cis' eis' gis' \stemUp \once \override Beam.positions = #'(0.1 . 1.4) d'') d( cis d \stemNeutral \once \override Beam.positions = #'(-4.4 . -2.8) gis cis' eis' gis' |
  \stemUp \once \override Beam.positions = #'(0.1 . 1.4) cis'') d( cis eis \stemNeutral \once \override Beam.positions = #'(-4.4 . -2.4) gis cis' eis' gis') \once \override Beam.positions = #'(-1.3 . -2.9) b'( gis' eis' cis') \once \override Beam.positions = #'(3.1 . 4.9) eis_( gis cis' eis') |
  \once \override Beam.positions = #'(-2.9 . -4.4) fis'( cis' a fis \once \override Beam.positions = #'(2.3 . 3.7) eis fis a cis') \once \override Beam.positions = #'(-2.9 . -4.7) fis'( cis' a fis) \once \override Beam.positions = #'(-2.9 . -4.9) gis'( cis' a fis) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 132.94)) \euterpes-bars "50.28 90.21 124.76" \euterpes-places "12.05 14.67 16.41 19.02 22.22 24.25 26.21 28.82 31.8 33.9 36.01 38.41 40.51 42.62 45.45 47.84 | 50.89 53.22 55.03 57.65 60.62 62.65 64.98 67.52 70.5 72.89 75.29 77.39 79.93 82.4 85.38 87.56 | 90.82 93.22 95.69 97.58 99.9 102 104.4 106.43 109.41 111.3 113.48 115.58 117.69 119.72 121.39 123.42"
  \once \override Beam.positions = #'(-3.0 . -4.4) a'( cis' a fis \once \override Beam.positions = #'(2.2 . 3.9) eis fis a cis') \once \override Beam.positions = #'(-3.1 . -4.3) gis'( cis' a fis) \once \override Beam.positions = #'(-2.8 . -4.7) fis'( cis' a fis) |
  fis'( e' d' b \once \override Beam.positions = #'(3.3 . 4.7) e! b d' e') fis'( e' d' b) gis'( e' d' b) |
  fis'( e' d' b \once \override Beam.positions = #'(3.2 . 4.8) e b d' e') \once \override Beam.positions = #'(-1.8 . -3.1) fis'( e' d' b) \once \override Beam.positions = #'(-2.5 . -4.0) e'( d' b gis) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 143.67)) \euterpes-bars "48.39 85.92 124.8" \euterpes-places "12.34 14.16 16.63 19.02 21.93 23.74 26.14 28.53 30.64 33.76 35.5 37.97 40.15 42.11 44.79 46.76 | 50.24 52.13 54.16 56.34 58.3 60.55 62.65 64.61 67.66 69.48 72.6 74.71 76.45 79.43 81.02 84.07 | 87.41 89.81 91.7 93.95 95.47 97.72 100.84 103.02 106 108.25 110.86 112.89 115.51 118.05 120.59 122.84"
  a( fis cis fis \once \override Beam.positions = #'(-3.9 . -2.3) a cis' fis' a') cis''( eis'' fis'' cis'' \once \override Beam.positions = #'(-2.2 . -3.7) a' fis' cis' a |
  \once \override Beam.positions = #'(-4.1 . -2.2) gis) d''( cis'' d'' \once \override Beam.positions = #'(0.1 . -0.9) e'' d'' b' gis' eis') cis'( bis cis' d' dis' 
  % facsimile only: begin
  \once \omit Accidental
  % facsimile only: end
  e' eis'!) |
  \once \override Beam.positions = #'(-3.1 . -4.5) fis'( cis' a fis cis d dis e) eis'( cis' b 
  % facsimile only: begin
  \once \omit Accidental
  % facsimile only: end
  eis) \once \override Beam.positions = #'(-3.1 . -4.9) cis''( cis' b eis) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 157.46)) \euterpes-bars "47.81 79.86 112.75 124.8" \euterpes-places "12.2 14.16 16.26 18.08 20.18 22.07 25.12 27.3 30.2 32.16 33.98 37.03 39.64 41.75 43.63 45.01 | 48.42 50.17 52.93 54.89 56.92 59.17 61.06 63.16 64.91 67.37 69.62 71.44 73.4 75 76.74 78.55 | 81.39 82.98 86.1 87.85 89.81 91.55 93.36 95.25 97.79 99.61 101.71 103.53 105.42 107.52 109.34 111.15 | 114.2 117.47 120.59"
  \once \override Beam.positions = #'(-3.0 . -4.4) fis'( cis' a fis cis d dis e) eis'( cis' b eis) \once \override Beam.positions = #'(-3.2 . -4.9) cis''( cis' b eis) |
  fis'( a' eis' gis' \once \override Beam.positions = #'(-1.9 . -1.9) fis' a' eis' gis' \once \override Beam.positions = #'(-1.9 . -1.9) fis' a' eis' gis' \once \override Beam.positions = #'(-1.9 . -1.9) fis' a' eis' gis') |
  \once \override Beam.positions = #'(2.8 . 2.8) fis_( a eis gis \once \override Beam.positions = #'(2.7 . 2.8) fis a) cis( fis \once \override Beam.positions = #'(-4.2 . -2.9) gis a cis' fis' \once \override Beam.positions = #'(-0.3 . 0.2) a' cis'' fis'' a'') |
  fis''4 fis r2\fermata \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
