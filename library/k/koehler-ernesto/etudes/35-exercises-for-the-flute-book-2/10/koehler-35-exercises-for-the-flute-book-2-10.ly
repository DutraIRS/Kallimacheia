\version "2.26.0"

% Ernesto Koehler, 35 Exercises for the Flute, Op. 33, Book II, No. 10 (Carl Fischer, 1905), printed page 15.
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
  left-margin = 9.74\mm
  right-margin = 9.74\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 9.25\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 15
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \null
  evenFooterMarkup = \markup \null
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #4.4 \bold \fromproperty #'page:page-number-string \hspace #-0.5 } } % printed page number
  oddFooterMarkup = \markup \null
}

\header {
  tagline = ##f
}

\score {
  \new Staff \with { instrumentName = \markup \bold \fontsize #6.5 "10." } \fixed c' {
  \autoBreaksOff
  \override Slur.details.region-size = #9 % over a high note, not through it
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 8.57)) \euterpes-bars "25.37 41.29 69.33 98.14 119.24" \euterpes-places "8.84 13.51 17.89 20.81 23.15 | 26.58 34.68 38.38 | 42.5 46.8 50.31 52.06 56.3 59.51 61.63 63.53 65.42 67.25 | 70.61 74.62 76.3 78.13 80.54 83.17 85.07 87.7 91.13 93.17 96.9 | 99.09 102.88 106.53 108.36 110.18 112.3 116.32"
  \override BreathingSign.text = \markup \fontsize #0.6 ")" \time 6/8 \clef treble \once \override Score.MetronomeMark.extra-offset = #'(0.3 . -2.4) \once \override Score.MetronomeMark.font-size = #2 \tempo "Adagio patetico." \autoBreaksOff e'4.(-\tweak extra-offset #'(0.4 . -1.6) \p-\tweak extra-offset #'(2.0 . 0.3) _\markup { \italic "con molta espressione." }-\tweak extra-offset #'(2.55 . -3.56) ^\markup \column { \musicglyph "scripts.turn" \tiny \sharp } \once \override Beam.positions = #'(-2.0 . -3.1) a'8.) e'16( c' b) |
  a4.( \grace { gis16 b a } gis!4) r8 |
  a4(-\tweak extra-offset #'(2.11 . -4.31) ^\markup \column { \musicglyph "scripts.turn" \tiny \sharp } \once \override Beam.positions = #'(-4.3 . -3.9) b16.) c'32 d'8(-\tweak extra-offset #'(2.05 . -2.43) ^\markup \column { \musicglyph "scripts.turn" \tiny \sharp }[ d'16. e'32)] \once \override Beam.positions = #'(-2.9 . -4.2) g'32([ f' d' b)] |
  \once \override Beam.positions = #'(3.2 . 2.6) a8.[ \once \override BreathingSign.extra-offset = #'(0.98 . 2.00) \breathe dis32( e] \once \override Beam.positions = #'(4.4 . 5.3) f[ e d'! c'] b8.)[ c'16^.] d'16.-.[ dis'32^.] |
  e'4~( \once \override Beam.positions = #'(-3.0 . -4.2) e'16.*2/3 \once \omit TupletBracket \once \override TupletNumber.extra-offset = #'(1.4 . 1.5) \tuplet 3/2 { d'32 c' b } a4) \once \override BreathingSign.extra-offset = #'(0.17 . 0.66) \breathe cis8^>(\( |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 22.89)) \euterpes-bars "45.49 101.35 124.35" \euterpes-places "6.72 10.3 13.51 16.28 19.42 23.29 26.87 29.86 32.71 37.09 40.01 42.64 | 47.1 51.41 54.84 58.49 60.39 63.31 65.57 67.76 69.88 72.36 74.62 77.84 80.1 82.29 84.34 86.67 88.79 92.08 94.34 96.68 99.52 | 102.88 107.34 109.97 112.3 114.71 117.12 121.75"
  \once \override Beam.positions = #'(2.1 . 4.3) d8~)[ d16\) \once \override BreathingSign.text = \markup \fontsize #0.6 "(‘)" \once \override BreathingSign.extra-offset = #'(-0.20 . -6.70) \breathe f( a d')] \once \override Beam.positions = #'(-1.8 . -2.4) f'8~([ \tupletUp \once \omit TupletBracket \once \override TupletNumber.extra-offset = #'(0.1 . -0.6) \tuplet 3/2 { f'16 e' d')] } \acciaccatura e'8 \once \omit TupletBracket \once \override TupletNumber.extra-offset = #'(0.0 . -1.4) \tuplet 3/2 { d'16([ c' b] } |
  \stemUp \once \override Beam.positions = #'(3.7 . 3.0) c'8)[ \once \override BreathingSign.extra-offset = #'(1.12 . 2.50) \breathe \stemNeutral gis( a)] \once \override BreathingSign.text = \markup \fontsize #0.6 "(‘)" \once \override BreathingSign.extra-offset = #'(0.24 . 2.00) \breathe \tupletDown \once \omit TupletBracket \once \override TupletNumber.extra-offset = #'(0.0 . 1.7) \tuplet 6/4 { \once \override Beam.positions = #'(4.4 . 3.0) b32[( a gis! a f d]) } \tupletUp \once \omit TupletBracket \once \override TupletNumber.extra-offset = #'(0.2 . -0.3) \tuplet 6/4 { \once \override Beam.positions = #'(3.0 . 4.9) f[( e dis e c' b]) } \once \omit TupletBracket \once \override TupletNumber.extra-offset = #'(-0.3 . -0.2) \tuplet 6/4 { \once \override Beam.positions = #'(4.0 . 6.3) gis[( e dis! e f'32.\fermata-\tweak extra-offset #'(-0.2 . -1.4) _\markup { \italic "rall." } e'64]) } \tupletNeutral |
  b4~(-\tweak extra-offset #'(0.8 . -0.5) _\markup { \italic "a tempo." } b32 a c' b a4) r8 |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 38.53)) \euterpes-bars "41.47 85.58 125.15" \euterpes-places "6.57 11.1 14.75 17.38 21.39 24.32 27.38 32.49 35.49 38.63 | 43.15 47.32 50.16 53.23 56.44 60.46 63.54 65.64 67.91 69.95 72 74.11 76.38 78.71 80.69 83.17 | 86.89 91.78 95.29 97.48 99.89 102.23 104.85 106.83 109.16 111.28 113.62 116.1 118.29 120.7 123.11"
  g4(-\tweak extra-offset #'(0.2 . -0.5) \f-\tweak extra-offset #'(1.9 . 2.3) _\markup { \italic "piena voce." } b16. a32) \once \override Beam.positions = #'(3.6 . 2.6) a8~([ \once \omit TupletBracket \once \override TupletNumber.extra-offset = #'(-0.4 . -0.0) \tuplet 3/2 { a16 g f)] } \acciaccatura g8 \once \omit TupletBracket \once \override TupletNumber.extra-offset = #'(-0.3 . -0.4) \tuplet 3/2 { f16([ e d)] } |
  \once \override Beam.positions = #'(2.0 . 4.2) c8~ c16 e( g c') \once \override Beam.positions = #'(-3.5 . -4.2) e'[ r32 b^.] \once \override Beam.positions = #'(-4.3 . -3.6) d'[( c') f'( e'] \once \override Beam.positions = #'(-2.1 . -3.6) a')[ g'^. e'^. c'^.] |
  g4(-\tweak extra-offset #'(1.61 . 1.82) _\markup \column { \musicglyph "scripts.turn" \tiny \sharp } \once \override Beam.positions = #'(-2.8 . -3.1) f'!16. e'32) \once \override Beam.positions = #'(-3.0 . -3.6) e'[( d') d'( c')] \once \override Beam.positions = #'(-3.9 . -4.7) c'[( b) b( a)] \once \override Beam.positions = #'(4.1 . 3.4) a[( g) g( f)] |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 49.83)) \euterpes-bars "33.88 63.02 90.32 125.41" \euterpes-places "7.89 10.73 13.36 15.85 18.33 20.96 24.32 27.31 29.21 32.42 | 35.19 38.33 41.47 43.88 46.22 49.51 52.5 55.06 57.47 60.9 | 64.33 67.25 69.88 72.51 75.06 77.47 80.76 83.46 85.58 88.28 | 91.78 95.65 98.36 101.28 102.96 104.56 106.9 108.65 112.08 115 118.14 119.97 122.01 123.77"
  \once \override Beam.positions = #'(1.9 . 2.5) dis8~( dis16 e g f e8) r16. c'32 b16.[ a32] |
  a8~( a16 gis b a) \once \override Beam.positions = #'(-3.1 . -3.3) c'8~( c'16\< b d' cis') |
  \once \override Beam.positions = #'(-2.2 . -2.2) e'8~( e'16 d' f'\! e') \once \override Beam.positions = #'(-1.9 . -3.3) g'8~ g'16 f'( d' b) |
  \once \override Beam.positions = #'(3.6 . 3.0) a8([ gis16.) e32(] \once \override Beam.positions = #'(2.8 . 2.8) dis[ e f e)] b8[( a16.) \once \override BreathingSign.extra-offset = #'(0.25 . 2.25) \breathe e32(] \once \override Beam.positions = #'(2.7 . 2.7) dis![ e f e)] |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 59.50)) \euterpes-bars "51.73 72.54 93.21 125.3" \euterpes-places "6.72 10.95 14.6 17.96 21.32 24.9 29.01 31.47 34.98 38.48 41.11 43.52 46.29 48.78 | 52.94 58.05 62.8 66.23 69.66 | 73.82 83.02 85.87 89.87 | 94.63 99.74 103.91 106.24 111.13 114.35 116.68 119.09 121.28 123.33"
  \once \override Beam.positions = #'(-3.3 . -2.9) c'8~( c'16 b\> d' c'\! b8) r32 \once \override Beam.positions = #'(-2.9 . -1.9) e'([\< fis' gis'] \once \override Beam.positions = #'(-1.2 . -0.8) a'[ b'\! c'' d''] |
  e''4.)(-\tweak extra-offset #'(-0.5 . -0.5) \f-\tweak extra-offset #'(1.0 . 1.7) _\markup { \italic "ma dolce." }-\tweak extra-offset #'(2.26 . -4.57) ^\markup \column { \musicglyph "scripts.turn" \tiny \sharp } a''8.) e''16( c'' b') |
  a'4.( \grace { gis'32 b' gis' } gis'!8) r r |
  a'4(-\tweak extra-offset #'(2.48 . -3.34) ^\markup \column { \musicglyph "scripts.turn" \tiny \sharp } \once \override Beam.positions = #'(-1.1 . -1.0) b'16.) c''32^. d''8~[\(-\tweak extra-offset #'(2.12 . -4.87) ^\markup \column { \musicglyph "scripts.turn" \tiny \sharp } d''16. e''32(] \once \override Beam.positions = #'(-0.8 . -1.2) g'')[\) f''^> d''^> b'^>] |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 75.16)) \euterpes-bars "33 73.06 125.45" \euterpes-places "6.57 10.3 11.98 13.73 15.55 18.04 19.93 21.83 25.56 27.82 31.54 | 34.25 37.24 39.06 40.89 42.57 44.47 45.93 48.7 51.55 53.23 54.84 56.74 58.56 60.24 61.85 64.69 66.37 68.2 71.49 | 74.7 76.38 79.3 80.9 82.51 84.19 86.89 88.5 90.25 91.86 94.85 96.53 98.58 100.55 103.69 105.51 108.29 110.99 114.13 116.03 118.07 119.82 121.87 123.77"
  \once \override Beam.positions = #'(-2.9 . -3.3) a'8.[ dis'32( e'] \once \override Beam.positions = #'(-3.2 . -2.0) f'[ e' d''! c''] b'8.)\<[ c''16] d''16.[ dis''32\!] |
  \once \override Beam.positions = #'(-0.9 . -1.2) e''8~[-\tweak extra-offset #'(-0.6 . -0.6) \f e''32\< a'( b' c''] \once \override Beam.positions = #'(-1.2 . -0.9) d''[ e'' fis''\! gis''] \once \override Beam.positions = #'(-0.9 . -1.2) a'')[-\tweak extra-offset #'(1.1 . -2.0) \p-\tweak extra-offset #'(0.3 . 1.7) _\markup { \italic "(come eco)" } a'( b' c''] d''[ e'' fis''! gis''] a''16.)[\< a''32]\! |
  \once \override Beam.positions = #'(-0.7 . -1.2) bes''32([ a'' gis'' a'')] \once \override Beam.positions = #'(-0.8 . -0.8) e''([ f'' g'' f'')] e''([ f'') cis''( d'')] \once \override Beam.positions = #'(-1.2 . -0.9) e''([ d'' cis''! d'')] \once \override Beam.positions = #'(-1.2 . -1.2) ais'([ b'! c'' b'] ais')[-\tweak extra-offset #'(-1.1 . -0.4) _\markup { \italic "stentate." } b'^> d''^> f''^>] |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 90.24)) \euterpes-bars "29.43 51.81 86.93 125.26" \euterpes-places "6.35 10.81 13.95 16.06 20.37 22.27 24.9 27.45 | 30.96 34.68 38.26 40.96 44.4 46.95 49.43 | 53.16 56.66 59.15 61.85 64.33 67.03 70.75 73.16 76.09 78.79 82.22 84.56 | 88.06 92.22 95.14 98.21 101.2 104.42 107.56 109.97 113.25 115.66 118.66 121.06 123.33"
  f''4( \once \override Beam.positions = #'(-1.9 . -1.9) gis'16.)-\tweak extra-offset #'(0.0 . -0.8) _\markup { \italic "allargando." } gis'32 \once \override Beam.positions = #'(-1.1 . -1.9) a'8..[ gis'32] \tupletUp \once \omit TupletBracket \once \override TupletNumber.extra-offset = #'(0.1 . -0.2) \tuplet 3/2 { a'16([ d'' c'')] } \tupletNeutral |
  b'4.-\tweak extra-offset #'(-0.5 . -0.4) _\markup { \italic "un poco più mosso." } r16 \once \override Beam.positions = #'(-2.3 . -0.9) dis'( e' gis' c'' b') |
  \once \override Beam.positions = #'(-1.2 . -0.1) a'( gis' a' c'' f'' e'') \once \override Beam.positions = #'(0.0 . -1.3) dis''( e'') b'( c'') gis'!( a') |
  \once \override Beam.positions = #'(-1.1 . -1.2) b'8.([ ais'32 a'] \once \override Beam.positions = #'(-1.9 . -2.1) gis'[ g' fis' f'] \once \override Beam.positions = #'(-2.3 . -0.9) e'16)[ \once \override BreathingSign.extra-offset = #'(-0.78 . 0.96) \breathe dis'( e' gis' c'' b')] |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 101.74)) \euterpes-bars "31.98 51.92 74.59 91.82 110.88 125.34" \euterpes-places "6.5 9.27 11.17 13.22 15.33 17.01 20.08 21.91 23.8 25.7 28.4 30.38 | 33.59 36.73 39.5 41.99 44.76 47.46 50.31 | 53.23 56.44 59.15 62.07 65.57 68.13 71.85 | 80.76 85.29 89.01 | 93.17 96.46 99.38 102.37 105.22 108.8 | 112.38 117.19 120.77 123.26"
  \once \override Beam.positions = #'(-1.3 . -0.1) a'( gis' a' c'' f'' e'') \once \override Beam.positions = #'(-0.0 . -1.1) dis''( e'') b'( c'') gis'!( a') |
  e''-\tweak extra-offset #'(0.6 . -0.6) _\markup { \italic "stringendo." } dis''8 e'' f'' e'' dis'' e''16( |
  e'')-\tweak extra-offset #'(0.4 . -0.5) _\markup { \italic "rall." } dis''8 e'' f'' fis'' g'' gis''16 |
  \key a \major \bar "||" \once \override Score.MetronomeMark.font-size = #2 \once \override Score.MetronomeMark.extra-offset = #'(-2.6 . -1.2) \tempo "Un poco più mosso." \once \override Slur.extra-offset = #'(0.3 . -0.7) a''4.(\f-\tweak extra-offset #'(1.9 . 1.9) _\markup { \italic "con passione." } gis''4 fis''8 |
  e'') a'( b' \once \override Beam.positions = #'(-0.4 . 0.1) cis'') gis''8.( fis''16) |
  e''4.~ e''4 d''16( cis'' |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 119.59)) \euterpes-bars "35.34 47.97 68.31 95.44 110.26 125.59" \euterpes-places "11.61 15.77 17.82 19.93 21.83 24.02 27.24 29.13 31.47 33.22 | 36.8 41.26 45.05 | 49.58 52.35 55.42 58.27 61.41 64.69 | 68.93 71.41 74.48 76.6 79.74 81.93 83.97 86.45 88.35 90.4 93.17 | 96.97 101.5 104.42 107.34 | 112.23 116.68 119.53 122.89"
  \once \override Beam.positions = #'(-4.9 . -6.0) b'8.) dis16( e gis-\tweak extra-offset #'(0.00 . 0.95) \> \once \override Beam.positions = #'(-3.2 . -2.0) b cis' d'! e' fis' gis')\! |
  a'4.(\p gis'4 fis'8 |
  \once \override Beam.positions = #'(-3.1 . -4.0) e') a( b \once \override Beam.positions = #'(-3.5 . -2.0) cis') gis'8.( fis'16) |
  e'8~ e'16 dis'( e' eis' \once \override Beam.positions = #'(-2.0 . -3.3) gis' fis' eis' fis' cis' d') |
  b4.~ b8 r d'-\tweak extra-offset #'(-1.4 . 0.7) \p |
  cis'4.~ cis'8 cis''( b') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 131.86)) \euterpes-bars "27.24 50.82 67.87 95.36 125.45" \euterpes-places "11.61 15.55 18.47 21.61 24.68 | 28.99 31.62 34.76 36.87 39.21 41.26 44.4 48.63 | 52.43 56.37 59.44 62.36 65.42 | 69.22 71.49 73.38 75.65 77.69 79.52 81.71 83.97 85.94 88.43 90.54 92.51 | 96.02 98.14 101.35 103.18 105.37 107.7 109.82 112.89 115.37 117.92 121.14 123.62"
  b'4( a'8) \once \override Beam.positions = #'(-0.8 . -1.2) a'(-\tweak extra-offset #'(-1.1 . -0.8) _\markup { \italic "accelerando e cresc." } gis' fis') |
  e'8~( e'16 dis' e' fis' \once \override Beam.positions = #'(-2.1 . -0.8) e'8) e''8.( d''!16) |
  d''4( cis''8)\< cis''( b' a')\! |
  \once \override Beam.positions = #'(0.2 . -0.3) fis''16( e'') d''-^^. cis''-^^. b'-^^. a'-^^. gis'-^^. fis'-^^. e'-^^. d'-^^. cis'-^^. b-^^. |
  \once \override Beam.positions = #'(-2.3 . -1.9) fis'( e'-\tweak extra-offset #'(0.00 . -0.77) \> dis' e' cis'' gis' \once \override Beam.positions = #'(-1.9 . -3.4) a' eis' gis' fis'\! d' b) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 146.03)) \euterpes-bars "46.62 125.41" \euterpes-places "11.46 14.38 17.89 20.52 23.95 26.21 30.3 32.93 35.41 38.85 41.55 44.32 | 48.19 52.1 54.69 58.49 61.26 63.67 66.52 70.24 73.02 76.3 78.93 82.51 86.02 89.74 92.44 96.31 98.79 102.3 105.22 107.85 110.77 118.8 123.04"
  \once \override Beam.positions = #'(-1.9 . -3.2) fis'( e' dis' e' bis cis' \once \override Beam.positions = #'(4.4 . 3.5) d' cis' gis b a fis) |
  \partial 1*13/8 e8\fermata r16 \once \override TextSpanner.bound-details.left.text = \markup { \italic \fontsize #0 "Cadenza" \hspace #7.18 } \once \override TextSpanner.dash-period = #9.49 \once \override TextSpanner.dash-fraction = #0.100 \once \override TextSpanner.thickness = #2.4 \once \override TextSpanner.bound-details.right.padding = #-0.99 \once \override TextSpanner.bound-details.left.stencil-align-dir-y = #DOWN \once \override TextSpanner.direction = #DOWN \once \override TextSpanner.extra-offset = #'(-0.42 . -0.95) e\startTextSpan( dis e \once \override Beam.positions = #'(3.2 . 2.8) a[ gis fisis gis] \once \override Beam.positions = #'(-3.4 . -2.1) cis'[ b\stopTextSpan \once \override TextSpanner.bound-details.left.text = \markup { \italic \fontsize #0 "ad lib" \hspace #4.24 } \once \override TextSpanner.dash-period = #8.96 \once \override TextSpanner.dash-fraction = #0.106 \once \override TextSpanner.thickness = #2.4 \once \override TextSpanner.bound-details.right.padding = #-0.62 \once \override TextSpanner.bound-details.left.stencil-align-dir-y = #DOWN \once \override TextSpanner.direction = #DOWN \once \override TextSpanner.extra-offset = #'(-0.20 . 0.05) fis'!\startTextSpan eis'] \once \override Beam.positions = #'(-4.4 . -4.6) e')[ gis( dis' gis] d'[ gis b) e(] \grace { 
  % facsimile only: begin
  \once \omit Accidental
  % facsimile only: end
  fis16 e dis! e } \once \override Beam.positions = #'(-2.8 . -3.2) cis'8.\stopTextSpan-\tweak extra-offset #'(0 . 0.9) \fermata[ b16)] |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 159.09)) \euterpes-bars "46.71 83.62 104.03 124.73" \euterpes-places "11.81 17.36 20.35 23.42 27.14 31.45 34 37.95 41.16 43.79 | 48.39 53.87 56.71 61.02 63.8 67.74 70.88 74.68 77.67 80.81 | 84.9 90.38 94.54 99.58 | 105.78 111.28 115.28 120.68"
  \once \override Beam.positions = #'(2.2 . 2.1) a8.\p-\tweak extra-offset #'(-0.4 . 0.8) ^\markup { \fontsize #-1 \italic \bold "I tempo." } dis16( e gis \once \override Beam.positions = #'(-4.5 . -2.6) a bis cis' dis' e' a') |
  \once \override Beam.positions = #'(-2.8 . -3.3) cis''8. bis16( cis' dis' \once \override Beam.positions = #'(-2.2 . -0.9) e' gis'! a' bis' cis'' e'') |
  a''4 r8 a4\p a8 |
  a4\fermata r8 r4 r8 |
  \bar "|."
  }
  \layout { \context { \Score \omit BarNumber } }
}
