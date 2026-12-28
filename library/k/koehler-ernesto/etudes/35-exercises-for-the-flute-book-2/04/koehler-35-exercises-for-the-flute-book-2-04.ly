\version "2.26.0"

% Ernesto Koehler, 35 Exercises for the Flute, Op. 33, Book II, No. 4 (Carl Fischer, 1905), printed page 5.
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
  left-margin = 10.04\mm
  right-margin = 10.04\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 6.72\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 5
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \null
  evenFooterMarkup = \markup \null
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #3.9 \bold \fromproperty #'page:page-number-string \hspace #0.3 } } % printed page number
  oddFooterMarkup = \markup \raise #3.61 \with-dimensions #'(0 . 0) #'(-3.61 . 0) \fill-line { \line { \hspace #0.66 \bold \fontsize #-2.5 "9089_18" } "" }
}

\header {
  tagline = ##f
}

\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #6.5 "4." } \fixed c' {
  \autoBreaksOff
  \override Slur.details.region-size = #9 % over a high note, not through it
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 11.01)) \euterpes-bars "44.73 81.46 120.7" \euterpes-places "8.81 11.28 13.47 15.51 18.56 20.75 23.22 25.26 27.3 29.63 31.81 34.29 36.62 38.58 40.62 42.95 | 46.15 48.55 50.74 52.92 55.03 57.14 59.55 61.66 63.91 66.17 68.36 70.68 72.58 74.98 77.24 79.49 | 82.84 85.17 87.28 89.25 92.52 94.63 96.96 99 101.19 104.17 106.28 108.61 111.74 114 116.18 118.58"
  \override BreathingSign.text = \markup \fontsize #0.6 ")" \time 4/4 \clef treble \once \override Score.MetronomeMark.font-size = #2 \once \override Score.MetronomeMark.extra-offset = #'(0.6 . 1.5) \tempo "Allegro." \autoBreaksOff \set Staff.extraNatural = ##f \once \override Beam.positions = #'(-4.0 . -2.9) a16(-\tweak extra-offset #'(-1.6 . 1.8) \p c') e'^. e'^. dis'16( e') e'^. e'^. \once \override Beam.positions = #'(-4.2 . -2.8) a( c') e'^. e'^. dis'( e') e'^. e'^. |
  \once \override Beam.positions = #'(-4.1 . -2.2) a( c' e' a') \once \override Beam.positions = #'(-1.2 . -3.1) c''( a' e' c') \once \override Beam.positions = #'(-2.1 . -4.1) a'( e' c' a) \once \override Beam.positions = #'(4.9 . 3.2) e'( c' a e) |
  \once \override Beam.positions = #'(-4.0 . -2.7) b( d') e'^. e'^. dis'( e') e'^. e'^. \once \override Beam.positions = #'(-3.7 . -2.7) b( d') e'^. e'^. dis'( e') e'^. e'^. |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 22.50)) \euterpes-bars "45.17 83.97 124.7" \euterpes-places "6.33 9.03 11.21 13.61 15.94 18.42 20.67 23.15 25.62 27.88 30.36 32.61 35.74 38.07 40.47 43.17 | 46.3 48.55 50.67 53 56.34 58.82 61 63.33 65.44 67.99 70.25 72.5 74.69 77.02 79.64 81.9 | 85.17 87.5 89.9 92.3 95.36 97.84 100.39 102.71 105.12 106.86 109.78 112.32 115.16 117.78 120.33 122.73"
  b( d' e' b') \once \override Beam.positions = #'(-1.0 . -2.4) d''( b' e' d') \once \override Beam.positions = #'(-2.0 . -3.1) b'( e' d' b) gis'( e' d' b) \once \override BreathingSign.extra-offset = #'(-1.07 . 0.70) \breathe |
  \once \override Beam.positions = #'(-4.1 . -2.8) a( c') e'^. e'^. \once \override Beam.positions = #'(-2.4 . -1.9) dis'( e') e'^. e'^. \once \override Beam.positions = #'(-4.3 . -2.8) a( c') e'^. e'^. dis'( e') e'^. e'^. |
  \once \override Beam.positions = #'(3.8 . 4.8) f( a) d'-. d'_. cis'( d') d'^. d'^. \once \override Beam.positions = #'(3.3 . 4.4) e( a) c'_. c'_. b( c') c'^. c'^. |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 34.52)) \euterpes-bars "41.89 80.99 125.14" \euterpes-places "6.55 9.03 11.28 13.1 15.8 18.13 20.38 22.57 24.6 26.64 28.75 31.01 34 36.11 38.36 40.55 | 44.19 47.32 49.5 51.61 54.45 56.56 58.6 60.64 63.33 66.1 68.21 70.39 73.31 75.27 77.38 79.57 | 82.19 85.46 87.57 91.07 94.12 97.18 100.02 103.01 105.48 108.68 110.94 113.12 116.4 118.8 121.13 122.95"
  \once \override Beam.positions = #'(2.1 . 3.9) d( f) b_. b_. \stemDown \once \override Beam.positions = #'(-4.2 . -3.4) ais( b) b^. b^. \stemNeutral d( f) b_. b_. \stemDown \once \override Beam.positions = #'(-4.1 . -3.4) ais( b) b^. b^. |
  \stemNeutral \once \override Beam.positions = #'(1.9 . 3.1) dis( fis)-\tweak extra-offset #'(1.2 . 0.6) _\markup { \italic "rit." } b_. b_. \stemDown \once \override Beam.positions = #'(-4.2 . -3.3) ais( b) b^. b^. \stemNeutral \once \override Beam.positions = #'(-2.3 . -1.0) dis'( fis') b'^. b'^. ais'( b') b'^. b'^. |
  \once \override Beam.positions = #'(2.1 . 3.1) e(-\tweak extra-offset #'(-0.7 . 0.5) \f-\tweak extra-offset #'(1.5 . 2.8) _\markup { \italic "a tempo" } gis16 a ais \once \override Beam.positions = #'(-3.9 . -3.6) b gis' a fis') \once \override Beam.positions = #'(-2.4 . -1.9) e'(-\prall dis' e' gis' \once \override Beam.positions = #'(-1.0 . -2.0) cis'' b' gis' e') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 45.64)) \euterpes-bars "44.88 83.71 125.21" \euterpes-places "6.77 9.68 12.67 14.12 16.96 19 20.82 23.95 26.57 28.32 30.57 32.76 34.87 38 39.75 42.8 | 46.44 49.65 51.83 54.67 57.14 59.98 62.53 65.22 67.7 70.68 72.43 74.83 76.87 79.57 81.82 | 86.41 88.59 91.5 93.47 96.6 98.78 100.82 102.93 106.06 108.03 110.94 113.12 116.04 117.93 121.35 123.17"
  dis'( e' gis' b \once \override Beam.positions = #'(-4.1 . -4.4) ais b e' gis \once \override Beam.positions = #'(2.9 . 4.2) fisis gis b dis' \once \override Beam.positions = #'(-2.2 . -0.9) e' fisis' gis' ais' |
  b'8) a'!16( b' gis' b' fis' b'-\tweak extra-offset #'(0.4 . 2.0) ^\markup { \italic "diminuendo." } f' b' fis' b' \once \override Beam.positions = #'(-2.3 . -2.2) e' b' dis' b' |
  \once \override Beam.positions = #'(-3.3 . -2.2) cisis' b' dis' b' cis' b' b b' \once \override Beam.positions = #'(-4.3 . -3.9) ais b' a b' gis b' fis b') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 59.30)) \euterpes-bars "48.48 88.26 125.06" \euterpes-places "6.7 9.75 11.94 15.07 17.83 20.46 23.44 26.5 29.85 32.83 34.87 37.42 40.18 42.22 44.41 46.73 | 51.1 53.29 55.62 57.73 60.86 62.97 65.22 67.55 70.76 72.94 75.27 78.18 80.44 82.55 84.81 86.77 | 89.47 92.52 95 96.89 100.09 101.77 104.1 106.79 109.99 112.11 114.07 116.47 119.09 121.06 123.24"
  \once \override Beam.positions = #'(1.9 . 3.3) e( g! a ais \once \override Beam.positions = #'(-4.4 . -3.5) b g'! a fis') \once \override Beam.positions = #'(-2.4 . -1.7) e'(-\tweak extra-offset #'(0.07 . 1.05) -\prall dis' e' g' \once \override Beam.positions = #'(-0.9 . -2.1) c''! b' g' e') |
  dis'16( e' g' b \once \override Beam.positions = #'(-3.9 . -4.4) ais b e' g fis g b dis \once \override Beam.positions = #'(2.9 . 5.0) e g b e') |
  g'(-\tweak extra-offset #'(0.30 . 1.01) -\prall fis' g' b') fis''( e'' b'8) \once \override Beam.positions = #'(-0.4 . 0.0) b'16(-\tweak extra-offset #'(-0.06 . 1.21) -\prall ais' b' e'') a''!( g'' fis'' e'') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 73.41)) \euterpes-bars "44.84 84.44 124.99" \euterpes-places "7.43 9.54 12.59 14.7 17.47 19.29 22.49 24.6 27.3 29.34 32.39 34.43 36.98 39.09 41.06 43.24 | 46.37 48.12 51.32 53.29 55.11 58.09 60.86 63.33 66.03 67.77 69.74 72.21 74.83 77.82 79.42 82.48 | 85.9 87.79 90.92 92.96 95.8 98.57 101.19 103.95 107.01 108.9 111.01 113.2 115.38 118.51 120.7 122.95"
  dis''( e'') ais'( b') fis'( g') dis'( e') \once \override Beam.positions = #'(3.2 . 3.0) ais( b) fis( g) \once \override Beam.positions = #'(-4.3 . -3.0) ais( b) dis'( e') |
  \once \override Beam.positions = #'(-2.4 . -1.2) e'(-\tweak extra-offset #'(0.22 . 1.64) -\prall-\tweak extra-offset #'(0.36 . 1.14) ^\markup { \tiny \sharp } d' fis'16 a') e''(-\tweak extra-offset #'(-0.00 . -0.21) -\prall dis'' d'' cis'' \once \override Beam.positions = #'(-0.9 . -2.3) c'' a' fis' d' \once \override Beam.positions = #'(4.0 . 2.9) cis' c' a fis) |
  \once \override Beam.positions = #'(1.8 . 3.1) e^(-\tweak extra-offset #'(-0.15 . -1.16) -\prall-\tweak extra-offset #'(-0.22 . -1.82) ^\markup { \tiny \sharp } d fis a) e'(-\tweak extra-offset #'(0.44 . 0.02) -\prall dis' d' cis' \once \override Beam.positions = #'(-3.4 . -2.9) c' b c' d' \once \override Beam.positions = #'(-2.2 . -1.0) e' fis' b' a') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 83.57)) \euterpes-bars "44.99 84.84 124.63" \euterpes-places "6.26 8.66 11.06 13.18 15.43 18.56 21.77 23.66 26.35 28.54 30.5 33.19 35.38 37.78 39.67 42.73 | 46.44 48.77 50.81 53.21 56.05 58.24 61.37 63.62 65.81 67.99 70.54 72.8 75.63 77.82 81.09 83.28 | 87.35 89.47 92.45 94.34 97.04 99.22 102.21 103.95 107.01 108.98 111.09 113.12 116.18 117.86 120.91 123.24"
  \once \override Beam.positions = #'(-2.3 . -1.2) e'(-\tweak extra-offset #'(-0.36 . 0.84) -\prall-\tweak extra-offset #'(-0.22 . 0.18) ^\markup { \tiny \sharp } d' g' b') e''(-\tweak extra-offset #'(-0.14 . 0.22) -\prall-\tweak extra-offset #'(-0.14 . -0.20) ^\markup { \tiny \sharp } dis'' d'' b' \once \override Beam.positions = #'(-1.0 . -2.3) a' g' e' d' b a g fis) |
  \once \override Beam.positions = #'(2.0 . 3.5) e(-\tweak extra-offset #'(0.15 . 0.45) -\prall-\tweak extra-offset #'(0.15 . 0.19) ^\markup { \tiny \sharp } d g b) e'(-\tweak extra-offset #'(-0.22 . -0.22) -\prall-\tweak extra-offset #'(-0.22 . -0.68) ^\markup { \tiny \sharp } d' cis' d') a'( g') cis'( d') \once \override Beam.positions = #'(3.3 . 2.8) ais( b) fis( g) |
  \once \override Beam.positions = #'(2.0 . 3.4) dis( e) gis( a) \once \override Beam.positions = #'(-3.3 . -2.2) b\<( c') dis'( e') \once \override Beam.positions = #'(-1.1 . -0.1) gis'( a') b'( c'') dis''( e'') gis''\!( a'') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 98.15)) \euterpes-bars "45.24 85.06 124.84" \euterpes-places "7.13 9.39 11.43 14.27 17.33 19.36 21.62 24.53 27.37 29.77 31.74 34.72 36.69 38.73 41.13 43.17 | 47.54 49.43 52.63 54.52 57.73 59.69 62.09 64.13 67.19 70.32 72.5 74.47 76.58 78.91 81.17 83.21 | 86.41 89.61 92.52 94.12 97.4 99.29 101.7 103.52 106.21 109.27 111.45 113.71 116.33 118.44 120.55 122.95"
  \once \override Beam.positions = #'(0.1 . -0.4) bes''(-\tweak extra-offset #'(-0.4 . 0.1) \f g'' e'' cis'' \once \override Beam.positions = #'(-1.9 . -3.0) bes' g' e' cis' \once \override Beam.positions = #'(3.1 . 1.7) bes g e dis \once \override Beam.positions = #'(2.2 . 4.5) e g bes cis') |
  \once \override Beam.positions = #'(-3.4 . -1.8) b!( e') gis'^. b'^. ais'( b') b'^. b'^. fisis''( gis'') gis''^. gis''^. ais'( b') b'^. b'^. |
  \once \override Beam.positions = #'(-3.4 . -1.9) b( dis') fis'^. b'^. \once \override Beam.positions = #'(-0.3 . 0.1) ais'( b') b'^. b'^. gis''( a''!) a''^. a''^. \once \override Beam.positions = #'(-0.2 . -0.1) ais'!( b') b'^. b'^. |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 114.28)) \euterpes-bars "43.9 83.64 124.81" \euterpes-places "6.33 9.39 11.57 14.05 17.11 19.15 21.69 23.66 26.5 28.39 30.65 33.12 35.09 37.64 39.96 42.15 | 45.35 48.85 50.81 53.21 56.34 58.67 60.49 63.19 65.37 67.63 70.03 72.14 74.54 76.87 79.13 81.53 | 86.04 88.45 90.56 93.03 95.94 99 101.26 103.22 106.06 108.1 110.36 112.91 115.53 118.66 120.77 123.02"
  \once \override Beam.positions = #'(-2.1 . -0.9) e'( gis') b'^. e''^. dis''( e'') e''^. e''^. \once \override Beam.positions = #'(-2.1 . -0.9) e'( gis') b'^. e''^. dis''( e'') e''^. e''^. |
  \once \override Beam.positions = #'(-2.2 . -1.0) e'( gis') b'^. e''^. dis''( e'') e''^. e''^. dis''( e'') e''^. e''^. dis''( e'') e''^. e''^. |
  dis''( e'') e''^. e''^. cis''( d'') d''^. d''^. \once \override Beam.positions = #'(-0.3 . -0.1) ais'( b'_~) b'^. b'^. fisis'( gis') gis'^. gis'^. |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 126.42)) \euterpes-bars "48.3 86.7 124.7" \euterpes-places "7.35 9.54 12.08 14.2 17.33 20.53 22.86 25.04 28.24 30.36 32.69 35.09 38.29 41.64 43.6 46.15 | 49.94 51.83 54.38 56.71 59.55 62.09 64.13 66.24 68.65 71.19 73.23 75.49 77.89 80.22 82.55 85.1 | 88.3 90.48 92.52 94.78 97.33 99.58 101.55 103.95 106.43 108.83 111.3 113.34 115.75 118.22 120.48 122.59"
  dis'( e') e'^. e'^.-\tweak extra-offset #'(2.5 . 0) _\markup { \fontsize #-1 \italic \bold "allargando." } cis'( d') d'^. d'^. \stemDown \once \override Beam.positions = #'(-3.6 . -3.0) ais^( b) b^. b^. \stemNeutral \once \override Beam.positions = #'(3.1 . 5.4) fisis( gis16) e_. e'_. |
  \once \override Beam.positions = #'(-4.3 . -3.0) a(-\tweak extra-offset #'(0 . 0.9) ^\markup { \italic "a tempo." } c') e'^. e'^. dis'( e') e'^. e'^. \once \override Beam.positions = #'(-4.3 . -3.0) a( c') e'^. e'^. \once \override Beam.positions = #'(-2.4 . -1.9) dis'( e') e'^. e'^. |
  \once \override Beam.positions = #'(-4.5 . -2.5) a( c' e' a') c''( a' e' c') \once \override Beam.positions = #'(-2.2 . -4.1) a'( e' c' a) \once \override Beam.positions = #'(4.9 . 3.5) e'( c' a e) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 137.21)) \euterpes-bars "46.3 85.68 124.84" \euterpes-places "6.19 9.1 11.21 13.69 16.96 19.29 21.77 23.8 26.28 29.41 32.03 34.36 37.34 39.6 42.15 44.26 | 47.9 50.52 52.41 54.82 57.14 59.33 61.88 64.28 66.61 69.01 70.98 73.52 76.73 78.84 81.09 83.5 | 87.06 89.61 91.8 94.05 97.18 99.07 101.7 104.46 106.5 108.68 111.09 113.42 115.67 118 120.11 122.52"
  \once \override Beam.positions = #'(-3.4 . -2.6) b( d') e'^. e'^. dis'( e') e'^. e'^. b( d') d'^. d'^. \once \override Beam.positions = #'(-2.4 . -2.0) dis'( e') e'^. e'^. |
  b( d' e' b') d''( b' e' d') \once \override Beam.positions = #'(-1.8 . -3.1) b'( e' d' b) gis'( e' d' b) |
  \once \override Beam.positions = #'(-4.4 . -2.8) a( c') e'^. e'^. \once \override Beam.positions = #'(-2.3 . -1.9) dis'( e') e'^. e'^. \once \override Beam.positions = #'(-4.5 . -2.6) a( c') e'^. e'^. dis'( e') e'^. e'^. |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 149.81)) \euterpes-bars "33.92 62.35 94.56 124.92" \euterpes-places "6.62 8.23 9.83 11.36 14.12 15.65 17.25 18.85 20.38 22.06 24.1 25.62 27.44 29.19 30.87 32.47 | 34.8 36.54 38.36 40.04 42.15 43.75 45.28 46.88 48.26 50.01 51.68 53.43 55.25 57 58.67 60.35 | 63.26 66.39 67.99 69.52 72.5 74.25 76.29 78.04 79.42 81.31 83.21 85.46 87.5 89.47 91.07 92.81 | 95.65 98.42 100.09 101.91 103.81 105.55 107.37 108.98 110.94 112.69 114.58 116.04 118.22 120.11 121.71 123.75"
  \stemDown \once \override Beam.positions = #'(-4.9 . -3.4) f( a) d'^. d'^. \stemNeutral \once \override Beam.positions = #'(-3.3 . -2.7) cis'( d') d'^. d'^. \stemDown \once \override Beam.positions = #'(-4.8 . -3.4) f( a) d'^. d'^. \stemNeutral cis'( d') d'^. d'^. |
  \once \override Beam.positions = #'(3.6 . 4.5) e( a) c'_. c'_. b( c') c'^. c'^. \once \override Beam.positions = #'(3.7 . 4.5) e( a) c'_. c'_. b( c') c'^. c'^. |
  \once \override Beam.positions = #'(2.8 . 3.7) e( gis) b_. b_. \stemDown \once \override Beam.positions = #'(-4.5 . -3.4) ais( b) b^. b^. \stemNeutral \once \override Beam.positions = #'(2.7 . 3.3) e( gis) b_. b_. \stemDown \once \override Beam.positions = #'(-4.1 . -3.3) ais( b) b^. b^. |
  \stemNeutral a16( gis) a_. e_. a( gis) a_. e_. a( gis) a_. f_. \once \override Beam.positions = #'(-4.7 . -3.8) a( gis) a^. a'^. |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 160.61)) \euterpes-bars "30.43 58.31 87.1 112.43 123.83" \euterpes-places "5.82 8.52 9.97 10.99 12.88 14.41 16.09 17.47 19.15 20.6 22.06 23.22 24.97 26.57 28.03 29.85 | 31.59 34.36 35.74 37.05 38.73 40.11 41.71 42.8 44.99 46.52 48.12 49.28 50.81 53.72 55.32 57 | 59.4 62.17 63.7 64.93 66.54 67.99 69.59 70.98 72.87 74.47 76.14 77.45 79.13 81.97 83.64 85.24 | 88.3 90.26 92.17 94.05 96.89 99.54 101.55 102.52 103.52 104.9 106.57 108.49 110.44 | 113.63 116.91 118.73 121.28"
  a( gis) a e_. a( gis) a_. e_. a( gis) a_. f_. \once \override Beam.positions = #'(-4.8 . -3.9) a( gis) a^. a'^. |
  a( gis) a_. e_. a( gis) a_. e_.-\tweak extra-offset #'(2.1 . -1) ^\markup { \italic "cresc." } \once \override Beam.positions = #'(-3.2 . -3.8) c'( b) c'^. a^. \once \override Beam.positions = #'(-2.3 . -2.9) e'( dis') e'^. c'^. |
  a'( gis') a'^. e'^. a'( gis') a'^. e'^. \once \override Beam.positions = #'(-0.1 . -0.2) c''( b') c''^. a'^. e''( dis'') e''^. c''^. |
  a''8 r r32 \once \override Beam.positions = #'(2.8 . 5.5) e(\p fis gis a b c' d' e'8) r r4 |
  a4*1/2 r8 r4 r2 |
  \bar "|."
  }
  \layout { \context { \Score \omit BarNumber } }
}
