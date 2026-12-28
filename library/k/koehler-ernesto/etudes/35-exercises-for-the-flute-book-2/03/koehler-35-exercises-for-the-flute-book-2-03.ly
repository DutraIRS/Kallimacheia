\version "2.26.0"

% Ernesto Koehler, 35 Exercises for the Flute, Op. 33, Book II, No. 3 (Carl Fischer, 1905), printed page 4.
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
  left-margin = 9.84\mm
  right-margin = 9.84\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 9.99\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 4
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #0.3 \lower #3.6 \bold \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \raise #4.45 \with-dimensions #'(0 . 0) #'(-4.45 . 0) \fill-line { \line { \hspace #0.94 \bold \fontsize #-2.5 "9089_18" } "" }
  oddHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \null
}

\header {
  tagline = ##f
}

\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #6.5 "3." } \fixed c' {
  \autoBreaksOff
  \override Slur.details.region-size = #9 % over a high note, not through it
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 10.09)) \euterpes-bars "52.82 73.69 118.81" \euterpes-places "14.3 16.89 21.56 23.69 27.59 30.13 31.8 33.32 34.7 36.3 38.62 40.66 42.25 43.85 45.45 47.05 48.72 50.59 | 54.31 61.28 65.34 67.81 70.76 | 76.81 80.09 84.94 88.09 90.8 93.73 95.4 97.14 98.96 100.77 102.37 104.26 106 107.67 109.7 111.81 114.13 116"
  \override BreathingSign.text = \markup \fontsize #0.6 ")" \time 4/4 \clef treble \key g \major \once \override Score.MetronomeMark.font-size = #2 \once \override Score.MetronomeMark.extra-offset = #'(0.9 . 0.4) \tempo "Andante." \autoBreaksOff \acciaccatura ais'8 b'8-\tweak extra-offset #'(-1.8 . 1.0) _\markup { \fontsize #-0.2 \italic \bold "a guisa di Cadenza." }-\tweak extra-offset #'(-3.9 . 0.1) ^\markup { \fontsize #-0.2 \italic \bold "a piacere." }-\tweak extra-offset #'(-2.9 . 0.2) \p r \acciaccatura ais'!8 b' r r16 \once \override Beam.positions = #'(-2.9 . -2.8) e'32(-\tweak extra-offset #'(-0.7 . 0.0) ^\f fis' g' fis' e' e'') \once \override Beam.positions = #'(-2.9 . -2.7) e'(-\tweak extra-offset #'(0.0 . 0.3) ^\p fis' g' fis' e' e'') r16 |
  \once \override TrillSpanner.extra-offset = #'(-1.0 . -1.4) e''2\(_>\startTrillSpan \grace { dis''32_( e''\)\stopTrillSpan } a'8.)( b'16 a'8) r |
  \acciaccatura b'8 c''^>-\tweak extra-offset #'(-0.1 . -0.6) \p r \acciaccatura b'8 c''^> r r16 \once \override Beam.positions = #'(-1.1 . -1.0) a'32[(-\tweak extra-offset #'(-0.6 . -1.2) \f b' c'' b' a' e'')] \once \override Beam.positions = #'(-1.2 . -0.8) a'(-\tweak extra-offset #'(-0.1 . -1.1) \p b' c'' b' a' e'') r16 |
  \key g \major
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 25.37)) \euterpes-bars "29.12 71.04 124.87" \euterpes-places "9.66 18.3 21.42 23.96 26.83 | 30.35 32.89 34.78 36.3 37.61 39.28 41.09 42.91 46.54 48.35 50.95 53.29 55.03 56.85 58.59 60.19 61.64 63.53 66.5 69.26 | 72.66 74.85 76.81 79.64 81.46 83.84 85.44 87.99 89.81 91.12 92.86 95.25 96.84 99.54 101.35 102.95 104.47 106.07 108.18 109.63 111.44 112.9 114.78 116.53 118.34 120.37 122.41"
  \once \override TrillSpanner.extra-offset = #'(-1.0 . -2.4) e''2\(_>\startTrillSpan \grace { dis''32_( e''\)\stopTrillSpan } a'8.)( b'16 a'8) r\fermata |
  r16-\tweak extra-offset #'(1.0 . -0.2) \p \once \override Beam.positions = #'(-1.8 . -2.3) a'32[( c'') c''( a') a'( fis')] e'8[(^> dis'16)] r r \once \override Beam.positions = #'(-1.8 . -2.3) a'32[( c'') c''( a') a'( fis')] e'8[(^> dis'16)] r |
  r a'32( c'') dis'( b') r16 r a'32( c'') dis'( b') r16 r \once \override Beam.positions = #'(-3.0 . -2.9) a'32[( c'') dis'(_\markup { \italic "cresc." } b') a'( c'')] \once \override Beam.positions = #'(-2.7 . -2.6) dis'[( b') a'( c'') dis'( b') a'( c'')] |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 39.20)) \euterpes-bars "66.17 77.35 125.19" \euterpes-places "11.06 13.24 15.2 18.62 20.21 22.25 24.35 26.53 28.71 30.88 32.99 35.02 37.35 39.38 41.48 43.37 45.62 49.76 52.01 55.35 58.18 61.38 63.85 | 67.98 73.36 | 84.9 87.44 89.98 92.31 95.14 97.46 99.78 102.62 105.16 107.7 110.46 112.85 115.1 117.5 120.18 122.73"
  dis'( b') a'( cis'') dis'( b') a'( cis'') dis'( b') a'( cis'') dis'( b') a'( cis'') b'8 ais'16^>-\tweak extra-offset #'(1.3 . -0.8) _\markup { \fontsize #-1 \italic \bold "rall." } b'^> bis'^> cis''^> cisis''^> d''^> |
  fis''2.(_\markup { "C" \sharp "key" } b'4) |
  \key e \major \once \override Score.MetronomeMark.font-size = #2 \once \override Score.MetronomeMark.extra-offset = #'(-0.8 . 0.2) \tempo "Allegro." \bar "||" e''16^>-\tweak extra-offset #'(0.9 . -0.9) _\markup { \fontsize #-1 \italic \bold "a tempo ed energico." } gis'( b' gis' \once \override Beam.positions = #'(-2.0 . -0.8) e' gis' b') e''( dis'') gis'( b' gis' \once \override Beam.positions = #'(-2.1 . -0.9) e' gis' b') dis''( |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 55.11)) \euterpes-bars "47.92 88.5 125.46" \euterpes-places "13.29 15.54 17.64 19.75 22 23.96 26.14 28.46 30.57 32.53 34.78 36.74 39.06 41.09 43.49 45.88 | 49.44 51.4 53.43 55.98 58.08 60.33 62.58 64.83 68.1 70.21 73.26 75.65 78.92 80.95 84.22 86.32 | 90.1 92.06 94.02 96.12 98.23 100.55 102.66 104.84 106.8 110.14 112.17 115.36 117.61 120.81 123.13"
  cis'') gis'( b' gis' \once \override Beam.positions = #'(-2.1 . -0.9) e' gis' b' cis'') cis''(^> a' fis' dis' \once \override Beam.positions = #'(3.1 . 1.8) b a fis dis) |
  b'(^> a' fis' dis' \once \override Beam.positions = #'(3.0 . 1.7) b a fis dis) \once \override BreathingSign.text = \markup \fontsize #0.6 "(‘)" \once \override BreathingSign.extra-offset = #'(-1.94 . 2.30) \breathe cis''(^> b' ais' b' bis' cis'' cisis'' dis'') |
  fis''( e'' dis'' fis'' e'' dis'' e'' cis'' \once \override Beam.positions = #'(-0.2 . -0.4) b'8)[ \once \override BreathingSign.extra-offset = #'(-1.22 . 2.70) \breathe ais'16( b'] bis' cis'' cisis'' dis'' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 68.88)) \euterpes-bars "48.43 84.36 125.09" \euterpes-places "12.78 14.96 17.21 19.46 21.85 24.03 26.35 28.68 30.71 33.18 35.5 37.83 39.79 41.67 44.07 46.32 | 49.8 51.98 54.16 56.48 58.52 60.84 62.8 64.69 66.65 69.26 71.22 73.55 75.36 77.76 79.93 82.26 | 85.52 87.56 90.1 92.35 94.24 96.56 98.81 101.35 104.26 106.43 109.48 111.81 114.93 117.03 120.52 122.84"
  \once \override Beam.positions = #'(-4.0 . -5.1) e'')^> gis( b gis \once \override Beam.positions = #'(-5.7 . -3.4) e gis b) e''(^> \once \override Beam.positions = #'(-3.7 . -5.0) dis'') gis( b gis \once \override Beam.positions = #'(-5.7 . -3.7) e gis b) dis''(^> |
  \once \override Beam.positions = #'(-4.4 . -5.1) cis'')^> gis( b gis \once \override Beam.positions = #'(-5.7 . -3.4) e gis b cis'')^. cis''(^> a' fis' dis' \once \override Beam.positions = #'(3.1 . 2.0) b a fis dis) |
  \once \override Beam.positions = #'(-0.9 . -2.3) b'(^> a' fis' dis' b a fis dis) \once \override Beam.positions = #'(-0.0 . -0.3) cis''( b' ais' b' bis' cis'' cisis'' dis'' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 83.44)) \euterpes-bars "38.26 87.78 125.38" \euterpes-places "13.21 16.26 18.66 20.84 23.09 25.34 27.44 30.2 33.83 | 46.39 48.57 50.97 53.36 56.85 59.03 61.57 64.03 67.37 69.7 72.31 74.78 78.85 80.81 83.27 85.6 | 89.23 90.97 93.08 95.25 98.38 100.55 102.59 105.05 107.89 109.92 112.17 114.28 116.45 118.27 120.52 123.79"
  \once \override Beam.positions = #'(-0.8 . -1.1) e''8)-\tweak extra-offset #'(-0.2 . -0.4) _\markup { \fontsize #-1 \italic "rall." } gis'16( b' fis' b' b b' e'4) r |
  \key c \major \bar "||" \once \override Beam.positions = #'(-3.5 . -4.3) g'16^>-\tweak extra-offset #'(-1.3 . 1.7) \p-\tweak extra-offset #'(0.4 . -1.0) ^\markup { \fontsize #0.4 \italic "a tempo" } b( g b \once \override Beam.positions = #'(1.8 . 3.1) dis e g b) \once \override Beam.positions = #'(-3.5 . -4.4) f'^> b( g b dis! e g b) |
  \once \override Beam.positions = #'(-3.7 . -4.9) e'^> b( g b dis e g b) \once \override Beam.positions = #'(-3.2 . -4.2) e'^> b( a b \once \override Beam.positions = #'(3.4 . 4.6) f a b dis') |
  \key g \major
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 97.13)) \euterpes-bars "49.7 87.78 125.31" \euterpes-places "9.58 12.2 14.74 16.99 19.53 21.85 24.32 27.66 30.57 32.74 35.43 37.9 40.29 42.62 44.94 47.48 | 51.4 53.73 56.41 58.23 60.69 62.87 65.27 68.68 71.88 74.05 76.23 78.63 81.31 85.49 | 89.52 91.48 93.37 95.91 98.67 100.77 102.88 105.2 108.25 110.35 112.68 115.15 117.11 119.28 121.39 123.42"
  \once \override Beam.positions = #'(-3.2 . -4.2) c''16^> b( a b fis a b dis') b'^> b( a b \once \override Beam.positions = #'(3.6 . 4.6) fis a b dis') |
  \once \override Beam.positions = #'(-3.4 . -4.5) fis''^> b( a b fis a b dis') \once \override Beam.positions = #'(-3.0 . -4.9) fis'( e' b g) e8 r |
  \once \override Beam.positions = #'(-3.7 . -4.7) g'16^> b( g b dis e g b) \once \override Beam.positions = #'(-3.6 . -4.5) fis'^> b( g b \once \override Beam.positions = #'(1.9 . 3.1) dis e g b) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 110.96)) \euterpes-bars "48.75 88.86 125.24" \euterpes-places "9.58 11.62 14.01 16.34 19.68 21.93 24.39 26.86 29.98 32.31 34.41 36.74 39.2 41.31 43.49 47.05 | 50.1 52.13 54.38 56.48 58.95 61.64 63.6 66.79 69.77 72.02 74.27 76.59 78.85 81.39 83.56 86.69 | 90.32 92.42 94.82 96.85 99.25 101.42 103.82 107.01 109.92 112.17 114.86 117.18 119.5 122.02"
  e'^> b( g b \once \override Beam.positions = #'(2.0 . 3.1) dis e g b) \once \override Beam.positions = #'(-3.5 . -4.3) e'^> b( a b fis a b dis') |
  \once \override Beam.positions = #'(-3.6 . -4.6) c''^> b( a b \once \override Beam.positions = #'(3.2 . 5.0) fis a b dis') \once \override Beam.positions = #'(-3.5 . -4.3) b'^> b( a b \once \override Beam.positions = #'(3.5 . 4.5) fis a b dis'!) |
  \once \override Beam.positions = #'(-3.4 . -4.6) fis''^> b( a b \once \override Beam.positions = #'(3.4 . 4.8) fis a b dis' \once \override Beam.positions = #'(-2.2 . -0.9) e')-\tweak extra-offset #'(0.4 . -0.4) _\markup { \fontsize #-1 \italic \bold "rall." } g'^> b'^> e''^> e'8 r\fermata |
  \once \override Score.MetronomeMark.extra-offset = #'(-2.9 . 0.3) \once \override Score.MetronomeMark.font-size = #2 \tempo "Andante."
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 122.61)) \euterpes-bars "56.08 79.72 125.17" \euterpes-places "12.12 15.2 19.89 23.06 26.86 28.75 30.71 32.89 34.78 36.95 38.77 40.58 42.83 44.72 46.47 48.64 50.89 52.42 | 58.15 66.58 70.71 73.11 76.39 | 82.91 86.97 90.9 93.94 96.93 99.9 101.64 103.46 105.42 107.38 109.05 111.37 113.11 114.93 117.32 119.28 121.17 123.13"
  \acciaccatura ais'8 b'8-\tweak extra-offset #'(-1.7 . -0.2) \p-\tweak extra-offset #'(-0.2 . 1.2) _\markup { \italic "a piacere come prima." } r \acciaccatura ais'8 b' r r16 \once \override Beam.positions = #'(-2.6 . -2.6) e'32(-\tweak extra-offset #'(0.2 . 0.4) ^\f fis' g' fis' e' e'') \once \override Beam.positions = #'(-2.9 . -2.8) e'(-\tweak extra-offset #'(-1.4 . 0.3) \p fis' g' fis' e' e'') r16 |
  e''2(-\tweak extra-offset #'(-0.2 . -0.9) ^\trill_> \grace { dis''32 e'') } a'8.( b'16 a'8) r\fermata |
  \acciaccatura b'8 c''8-\tweak extra-offset #'(-1.7 . -0.7) \p r \acciaccatura b'8 c''^> r r16 a'32(-\tweak extra-offset #'(-1.5 . -0.4) \f b' c'' b' a' e'') \once \override Beam.positions = #'(-1.2 . -0.9) a'(-\tweak extra-offset #'(-0.1 . -0.4) \p b' c'' b' a' e'') r16 |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 137.01)) \euterpes-bars "30.02 72.93 124.87" \euterpes-places "9.73 18.51 22.36 24.54 27.04 | 31.43 33.61 35.5 37.17 38.62 40.44 42.4 44.07 47.63 49.83 51.53 54.6 56.27 58.01 59.82 61.93 63.38 65.34 68.46 70.93 | 74.34 76.67 78.63 81.68 83.27 85.44 87.34 89.01 90.75 92.78 94.84 97.3 99.75 101.42 103.17 105.27 107.45 109.34 111.01 112.75 114.49 116.45 118.56 120.08 121.75 122.8 123.84"
  e''2(-\tweak extra-offset #'(0.2 . -1.1) ^\trill \grace { dis''32 e'') } a'8.( b'16 a'8) r\fermata |
  r16 \once \override Beam.positions = #'(-1.0 . -1.1) a'32[( c'') c''( a') a'( fis')] \once \override Beam.positions = #'(-2.0 . -2.1) e'8[( dis'16)] r r \once \override Beam.positions = #'(-1.7 . -1.7) a'32[( c'') c''( a') a'( fis')] \once \override Beam.positions = #'(-2.1 . -2.1) e'8[( dis'16)] r |
  r16 a'32( c'') dis'( b') r16 a'32( c'') dis'( b') r16 r a'32(-\tweak extra-offset #'(-0.8 . 0.2) _\markup { \italic "diminuendo." }[ c'') dis'( b') a'( c'')] dis'([ b') a'( c'') dis'( b') a'( c'')] s16 |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 154.22)) \euterpes-bars "41.02 55.18 72.71 90.86 102.22 123.75" \euterpes-places "10.16 15.54 19.17 23.09 28.1 31.87 37.24 | 43.49 50.89 | 58.01 64.83 68.83 | 75.07 82.69 86.83 | 93.95 | 106.94 110.54 114.34 119.24"
  \once \override TextSpanner.bound-details.left.text = \markup { \italic \fontsize #0 "stentatamente" \hspace #1.41 } \once \override TextSpanner.dash-period = #9.90 \once \override TextSpanner.dash-fraction = #0.096 \once \override TextSpanner.thickness = #2.4 \once \override TextSpanner.bound-details.right.padding = #2.22 \once \override TextSpanner.bound-details.left.stencil-align-dir-y = #DOWN \once \override TextSpanner.direction = #DOWN \once \override TextSpanner.extra-offset = #'(-0.92 . 0.90) b'4\startTextSpan-\tweak extra-offset #'(-2.48 . 0) \f \once \override BreathingSign.extra-offset = #'(0.03 . 2.40) \breathe ais'8^> b'^> c''^> cis''^> d''^> dis''^> |
  fis''2.( b'4) \once \override BreathingSign.extra-offset = #'(-0.27 . 2.50) \breathe |
  e''2.\stopTextSpan(^\trill-\tweak extra-offset #'(-1.2 . -1.5) \p c''8 b') |
  e''2.(^\trill c''8 b') \once \override BreathingSign.extra-offset = #'(0.10 . 2.20) \breathe |
  e''1-\tweak extra-offset #'(-0.7 . 0.0) \pp\< |
  \acciaccatura g''8 e'8-\tweak extra-offset #'(-1.4 . -0.4) \ff r r4 r2 |
  \bar "|."
  }
  \layout { \context { \Score \omit BarNumber } }
}
