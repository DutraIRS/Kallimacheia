\version "2.26.0"

% Antonio Vivaldi, Concerto for Flute and String Orchestra, Op. 10, No. 3, RV 428, second movement, Larghetto cantabile, printed pages 9 to 9.
% Places are the print's: \euterpes-bars and \euterpes-places are Euterpes' own and LilyPond passes over them.
% euterpes-commands: begin
euterpes-bars =
#(define-void-function (edges) (string?)
   "Euterpes' own: where the bar lines of the line beginning here stand, in staff spaces from its left end. LilyPond does nothing."
   #t)
euterpes-places =
#(define-void-function (places) (string?)
   "Euterpes' own: where the notes of the line beginning here stand, bar by bar, in staff spaces from its left end. LilyPond does nothing."
   #t)
euterpes-separator =
#(define-void-function (place) (string?)
   "Euterpes' own: how far right and up of its usual place the sign over the line beginning here stands, in staff spaces, or none. LilyPond does nothing."
   #t)
% euterpes-commands: end

#(set-global-staff-size 20)

\paper {
  paper-width = 254.00\mm
  paper-height = 330.20\mm
  left-margin = 29.78\mm
  right-margin = 22.43\mm
  top-margin = 10\mm
  bottom-margin = 40\mm
  indent = 19.03\mm
  short-indent = 0\mm
  ragged-right = ##f
  system-separator-markup = \markup \center-align \vcenter \combine \beam #2.6 #0.55 #0.55 \raise #0.9 \beam #2.6 #0.55 #0.55
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 9
  print-first-page-number = ##t
  oddHeaderMarkup = \markup \null
  evenHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \null
  evenFooterMarkup = \markup \null
}

\header {
  tagline = ##f
}

flute = \fixed c' {
  \autoBreaksOff \clef treble \once \override Staff.KeySignature.extra-offset = #'(0.8 . -0.1) \key d \major \once \override Staff.TimeSignature.extra-offset = #'(-0.28 . 0.05) \time 12/8
  % page 9, system 1
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0) (Y-offset . 5.37) (alignment-distances . (10.95 10.74)))
  \euterpes-bars "41.4 71.32 101.53"
  \euterpes-places "11.85 14.57 16.5 19.5 23.42 26.57 30.07 32.14 34.85 38.96 | 43.26 46.2 47.78 50.56 53.49 55.06 57.99 61.63 64.34 66.62 68.77 | 73.34 76.09 77.63 80.41 84.2 87.48 91.41 94.16 96.63 98.84"
  \repeat volta 2 { \once \override Dots.extra-offset = #'(0.2 . 0) 
  % facsimile only: begin
  <>-\tweak extra-offset #'(132.11 . 12) ^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \bold \fontsize #3 "9"
  % facsimile only: end
  d'8.-\tweak extra-offset #'(-6.48 . -0.15) ^\markup \bold \fontsize #4.8 "Larghetto cantabile"-\tweak extra-offset #'(-0.7 . -0.56) \p e'16 d'8 d'4 d'8 \shape #'((-0.14 . -0.3) (2.31 . -0.21) (-1.9 . -0.38) (0.55 . -0.39)) Tie \once \override Dots.extra-offset = #'(0.5 . -0.3) a'4.~ a'4 \once \override Stem.length = #7.4 d'8 |
  \once \override Dots.extra-offset = #'(0.4 . -0.5) a'8. b'16 a'8 \once \override Beam.positions = #'(-0.3 . 0.1) \once \override Dots.extra-offset = #'(0.4 . -0.5) a'8. b'16 cis''8 d''4 d'8 r8 \once \override Rest.extra-offset = #'(-0.1 . -0.1) r8 \once \override Stem.length = #8 b'8 |
  \once \override Dots.extra-offset = #'(0.3 . 0) cis'8. d'16 cis'8 cis'4 g'8 g'4-\tweak extra-offset #'(0 . 0.71) \trill fis'8 \once \override Rest.extra-offset = #'(0.1 . -0.1) r8 \once \override Rest.extra-offset = #'(-0.1 . -0.1) r8 fis'8 |
  % page 9, system 2
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . -0.02) (Y-offset . 46.62) (alignment-distances . (10.83 10.83)))
  \euterpes-separator "none"
  \euterpes-bars "43.54 81.03 111"
  \euterpes-places "9.09 12.29 14.16 18.15 23.21 27.49 32.21 35.59 40.35 | 45.78 50.56 53.95 58.74 62.63 67.8 72.34 75.74 77.72 | 83.41 88.34 92.41 96.58 99.62 104.12"
  \once \override Staff.KeySignature.extra-offset = #'(0.7 . -0.1) \once \override Dots.extra-offset = #'(0.1 . -0.1) e'8. fis'16 e'8 e'4 e'8 \once \override Stem.length = #7.4 b'4 e'8 b'4 d'8 |
  cis'4 e'8 \shape #'((-0.14 . -0.24) (2.6 . 0.15) (-1.75 . 0.37) (0.99 . -0.26)) Tie \once \override Dots.extra-offset = #'(0.6 . -0.3) \once \override Stem.length = #8.4 a'4.~ a'4 \once \override Stem.length = #10 d''8 \once \override Dots.extra-offset = #'(0.3 . -0.3) cis''8. d''16 b'8 |
  a'4 e'8-\tweak extra-offset #'(-0.11 . -0.56) \pp \once \override Dots.extra-offset = #'(0.2 . -0.3) a'8. b'16 \once \override Accidental.extra-offset = #'(-0.3 . -0.1) gis'8 \once \override Dots.extra-offset = #'(0.5 . -0.4) a'2. | }
  % page 9, system 3
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0) (Y-offset . 84.81) (alignment-distances . (10.83 10.76)))
  \euterpes-separator "-1.12 0.33"
  \euterpes-bars "43.3 77.65 112.43"
  \euterpes-places "11.26 14.63 16.54 19.61 24 27.18 31.86 35.75 40.54 | 45.4 48.43 50.54 53.68 56.93 58.82 61.96 65.14 67.18 70.4 74.82 | 79.82 82.81 85.1 88.24 92.63 95.96 100.24 104.24 109.24"
  \once \override Staff.KeySignature.extra-offset = #'(0.9 . -0.1) \repeat volta 2 { \once \override Beam.positions = #'(-0 . -0.1) \once \override Dots.extra-offset = #'(0.3 . -0.3) a'8.-\tweak extra-offset #'(1.19 . -0.5) \p b'16 a'8 a'4 \once \override Stem.length = #7.7 b'8 \shape #'((-0.21 . -0.22) (1.06 . 0.28) (-0.78 . 0.36) (0.49 . -0.18)) Tie \once \override Accidental.extra-offset = #'(-0.3 . -0.2) \once \override Dots.extra-offset = #'(0.3 . -0.3) c''4.~ c''4 \once \override Stem.length = #8.7 c''8 |
  \once \override Dots.extra-offset = #'(0.2 . -0.1) b'8. a'16 g'8 \once \override Beam.positions = #'(-0.2 . -1.2) \once \override Dots.extra-offset = #'(0.3 . -0.4) a'8. g'16 fis'8 \once \override Beam.positions = #'(-1 . -1.3) g'8. fis'16 e'8 \once \override Dots.extra-offset = #'(0.4 . 0) e'4. |
  \once \override Dots.extra-offset = #'(0.2 . -0.1) g'8. a'16 g'8 g'4 a'8 \shape #'((-1.53 . -0.01) (-0.25 . 0.77) (-0.74 . 0.66) (0.54 . 0.13)) Tie \once \override Accidental.extra-offset = #'(-0.6 . -0.1) \once \override Dots.extra-offset = #'(0.1 . 0) bes'4.~ bes'4 \once \override Stem.length = #8 bes'8 |
  % page 9, system 4
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.19) (Y-offset . 124.58) (alignment-distances . (10.91 10.74)))
  \euterpes-separator "-0.64 0.08"
  \euterpes-bars "35.25 62.39 89.89 111"
  \euterpes-places "9.07 11.54 13.28 15.93 18.35 20.21 22.78 25.16 26.85 29.42 32.99 | 37.28 39.89 41.47 44.06 47.78 50.27 54.1 56.77 60.34 | 64.34 67.99 70.66 73.16 74.77 77.34 81.03 83.62 86.25 87.81 | 91.69 95.55 98.12 101.33 103.62 106.98"
  \once \override Staff.KeySignature.extra-offset = #'(0.7 . -0.1) \once \override Beam.positions = #'(-0.3 . -1.4) \once \override Dots.extra-offset = #'(0.2 . -0.4) a'8. g'16 fis'8 \once \override Beam.positions = #'(-1 . -1.2) g'8. fis'16 e'8 fis'8. e'16 d'8 \once \override Dots.extra-offset = #'(0.2 . -0.1) d'4. |
  \once \override Dots.extra-offset = #'(0.2 . -0.2) a'8. b'16 a'8 \once \override Stem.length = #6.4 a'4 a'8 d''4 \shape #'((-0.98 . 0.97) (-0.63 . 1.49) (-0.69 . 1.43) (-0.34 . 1.14)) Tie d'8~ d'4 \once \override Stem.length = #7.8 a'8 |
  d''4 \shape #'((-1.13 . 1.06) (-0.67 . 1.75) (-0.57 . 1.38) (-0.11 . 1.17)) Tie d'8~ \once \override Dots.extra-offset = #'(0.1 . -0.1) d'8. e'16 d'8 d''4 \shape #'((-1.75 . -0.79) (-1.1 . 2.18) (-0.7 . 1.22) (-0.05 . 1.05)) Tie d'8~ \once \override Dots.extra-offset = #'(0.1 . -0.1) d'8. e'16 d'8 |
  d''4 a'8 \once \override Dots.extra-offset = #'(0.1 . 0) fis'8. g'16 e'8 \once \override Dots.extra-offset = #'(0.1 . -0.1) d'2.\fermata | }
}

upper = \fixed c' {
  \clef treble \once \override Staff.KeySignature.extra-offset = #'(0.5 . 0.1) \key d \major \once \override Staff.TimeSignature.extra-offset = #'(-0.28 . 0.05) \time 12/8
  % page 9, system 1
  \repeat volta 2 { <d fis a>4-\tweak extra-offset #'(0.05 . -1.14) \p <a, d fis>8 <a, d fis>4 <a, d fis>8 << { \once \override Dots.extra-offset = #'(0.1 . -0.1) a8. b16 a8 } \\ { <d fis>4 <d fis>8 } >> <d fis a>4 <d fis>8 |
  <e a>4 <e a>8 <e' e a>4 <e a>8 <fis d' b>4 \once \override Stem.length = #7.6 <fis' d' b>8 \once \override Stem.length = #5.1 <fis d' b>4 \once \override Stem.length = #7.3 <fis d b>8 |
  <e cis' a>4 <e cis a>8 \once \override Stem.length = #6.5 <e cis a>4 \once \override Stem.length = #7.1 <e cis' a>8 \once \override Stem.length = #6.2 <g d b>4 <fis d a>8 <fis d a>4 <fis d a>8 |
  % page 9, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.4 . -0.1) <d e b>4 \once \override Stem.length = #7.5 <d e b>8 \once \override Stem.length = #5.7 <d e b>4 <d e b>8 << { \once \override Dots.extra-offset = #'(0.3 . -0.1) <d' e'>4. \once \override Dots.extra-offset = #'(0.3 . 0) <d' e'>4. } \\ { \shape #'((-0.05 . -0.22) (0.65 . -0.78) (0.25 . 0.17) (0.19 . -0.07)) Slur b4( e8) \shape #'((-0.19 . -0.59) (0.55 . -0.65) (0.02 . 0.34) (-0.19 . 0.33)) Slur b4( d8) } >> |
  <e cis' a>4 <e cis a>8 <e a>4 \once \override Stem.length = #7 <e' e a>8 <fis b a>4 \once \override Stem.length = #7.5 <fis b a>8 \once \override Accidental.extra-offset = #'(-0.3 . -0.1) <gis e b>4 \once \override Stem.length = #7.3 <gis e b>8 |
  <cis e a>4 <cis e a>8 << { <e a>4 \once \override Accidental.extra-offset = #'(-0.3 . -0.1) <d e gis>8 } \\ { \shape #'((-0.05 . 0.36) (-0.21 . 0.34) (0.02 . 0.28) (-0.24 . 0.4)) Slur \once \override Beam.positions = #'(-5.7 . -6.2) \once \override Dots.extra-offset = #'(0.2 . -0.1) cis8.( d16) \once \override NoteColumn.force-hshift = #0 b,8 } >> \once \override Dots.extra-offset = #'(0.2 . -0.1) <cis e a>2. | }
  % page 9, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.5 . 0) \repeat volta 2 { <fis cis a>4-\tweak extra-offset #'(0.33 . -0.57) \p <fis cis a>8 \once \override Dots.extra-offset = #'(0.3 . -0.3) \once \override Stem.length = #6.3 <e cis a>4. \once \override Accidental.extra-offset = #'(-0.4 . -0.2) \once \override Stem.length = #6.4 <fis c a>4 <fis c a>8 \once \override Accidental.extra-offset = #'(-0.3 . -0.1) <fis' c' a>4 \once \override Stem.length = #7.7 <fis c' a>8 |
  <e g b>4 <b, e g>8 \once \override Accidental.extra-offset = #'(-0.2 . -0.2) <c e fis>4 \once \override Accidental.extra-offset = #'(-0.3 . -0.1) <b, dis fis>8 <b, e g>4 <b, e g>8 <b, e g>4 <b, e g>8 |
  <e g b>4 <b, e g>8 \once \override Dots.extra-offset = #'(0.1 . -0.1) <b, e g>4. \once \override Accidental.extra-offset = #'(-0.4 . -0.2) <bes, e g>4 <bes, e g>8 \once \override Accidental.extra-offset = #'(-0.2 . -0.1) <g bes e'>4 \once \override Stem.length = #7.3 <e g bes>8 |
  % page 9, system 4
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0.1) <fis d a>4 <fis d a,>8 \once \override Stem.length = #6.5 <g e b,>4 \once \override Stem.length = #8 <e cis a,>8 <fis d a,>4 <fis d a,>8 <fis d a>4 <fis d a>8 |
  \once \override Dots.extra-offset = #'(0.2 . -0) <fis d' a>4. \once \override Dots.extra-offset = #'(0.2 . -0) \once \override Stem.length = #6.2 <e' e a>4. \once \override Dots.extra-offset = #'(0.3 . 0) <g' g d'>4. \once \override Dots.extra-offset = #'(0.2 . -0) <fis' d' a>4. |
  \once \override Dots.extra-offset = #'(0.3 . -0.1) <g' d' b'>4. \once \override Dots.extra-offset = #'(0.4 . -0.2) <d' a'>4. \once \override Dots.extra-offset = #'(0.3 . 0) <g' d' b>4. \once \override Dots.extra-offset = #'(0.3 . -0) <fis' d' a>4. |
  \once \override Stem.length = #7 <a d' fis'>4 <fis a d'>8 << { \shape #'((0 . -0.5) (0 . -0.42) (0.2 . -0.36) (0.43 . -0.43)) Slur \once \override Beam.positions = #'(2.6 . 3.3) \once \override Dots.extra-offset = #'(0.2 . -0.1) a8.( b16) cis'8 } \\ { \shape #'((0.13 . 0.21) (0.4 . 0.07) (-0.03 . -0.05) (-0.17 . 0.13)) Slur <d fis>4 <e a>8 } >> \once \override Dots.extra-offset = #'(0.3 . 0.1) <d fis a d'>2.-\tweak extra-offset #'(0 . -0.62) \fermata | }
}

lower = \fixed c' {
  \clef bass \once \override Staff.KeySignature.extra-offset = #'(0.4 . -0) \key d \major \once \override Staff.TimeSignature.extra-offset = #'(-0.28 . 0.05) \time 12/8
  % page 9, system 1
  \repeat volta 2 { d,,4 \once \override Stem.length = #7.3 d,8 d,4 \once \override Stem.length = #7.2 d,8 d,,4 \once \override Stem.length = #7.3 d,8 d,4 \once \override Stem.length = #7.3 d,8 |
  cis,4 cis,8 cis,,4 cis,8 \once \override Stem.length = #6.4 b,,4 b,,8 b,,4 b,,8 |
  a,,4 a,,8 a,,4 a,,8 d,4 d,8 d,4 \once \override Stem.length = #7.5 d,8 |
  % page 9, system 2
  \once \override Staff.KeySignature.extra-offset = #'(0.4 . -0) \once \override Accidental.extra-offset = #'(-0.2 . -0.1) gis,,4 gis,,8 gis,,4 gis,,8 gis,,4 gis,,8 gis,,4 gis,,8 |
  a,,4 a,,8 cis,4 cis,8 d,4 \once \override Stem.length = #7.5 d,8 e,4 e,8 |
  a,,4 a,,8 e,4 e,,8 \once \override Dots.extra-offset = #'(0.3 . -0.1) a,,2. | }
  % page 9, system 3
  \once \override Staff.KeySignature.extra-offset = #'(0.5 . -0) \repeat volta 2 { fis,,4 fis,8 fis,4 e,8 dis,4 \once \override Stem.length = #7.2 dis,8 dis,4 dis,8 |
  e,4 e,8 a,,4 b,,8 e,4 e,8 e,4 e,8 |
  e,,4 e,8 e,4 \once \override Stem.length = #7.2 d,8 cis,4 cis,8 cis,4 cis,8 |
  % page 9, system 4
  \once \override Staff.KeySignature.extra-offset = #'(0.3 . -0) d,4 \once \override Stem.length = #7.5 d,8 g,,4 a,,8 d,4 \once \override Stem.length = #7.2 d,8 d,4 \once \override Stem.length = #7.7 d,8 |
  d4 \once \override Stem.length = #7.9 d8 cis4 cis8 b,4 b,8 a,4 a,8 |
  g,4 g,8 fis,4 fis,8 e,4 e,8 d,4 \once \override Stem.length = #7.7 d,8 |
  d,,4 \once \override Stem.length = #7.4 d,8 a,4 a,,8 \once \override Dots.extra-offset = #'(0.3 . -0.1) d,2.\fermata | }
}

\score {
  <<
      \new Staff \with { \magnifyStaff #0.676 \override KeySignature.padding = #0.2 instrumentName = \markup \fontsize #3.9 "Flute" \override InstrumentName.extra-offset = #'(-2.61 . -0.18) } \flute
    \new PianoStaff \with { instrumentName = \markup \fontsize #2.2 "Cembalo" \override InstrumentName.extra-offset = #'(-0.19 . -0.17) } <<
      \new Staff \with { } \upper
      \new Staff \with { instrumentName = \markup \fontsize #0.23 "Violoncello" \override InstrumentName.extra-offset = #'(0.05 . -0.15) } \lower
    >>
  >>
  \layout { \context { \Score \omit BarNumber \override LeftEdge.space-alist.clef = #'(extra-space . 0.66) \override Clef.space-alist.key-signature = #'(minimum-space . 3.05) } \context { \Staff \override KeySignature.padding = #0 } }
}
