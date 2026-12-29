\version "2.26.0"

% Henry Schradieck, The School of Violin Technics, Book I, section X (G. Schirmer), printed page 14 to 15.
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

#(set-global-staff-size 21.00)

\paper {
  paper-width = 228.60\mm
  paper-height = 304.80\mm
  left-margin = 19.16\mm
  right-margin = 14.73\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 0.00\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 14
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #0.2 \lower #10.3 \bold \fontsize #1 \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \null
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #10.0 \bold \fontsize #1 \fromproperty #'page:page-number-string \hspace #2.3 } } % printed page number
  oddFooterMarkup = \markup \null
}

\header {
  tagline = ##f
}

\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(49.67 . -12.65) \fontsize #8.6 "X."
  \translate #'(31.19 . -15.32) \fontsize #1.5 \override #'(line-width . 39.38) \justify-line { "Exercises" "in" "the" "Third" "Position." }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
  \autoBreaksOff
  \override Slur.height-limit = #3.2
  \set Staff.extraNatural = ##f
  \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
  \set Staff.printKeyCancellation = ##f
  \override Staff.TimeSignature.break-visibility = #end-of-line-invisible
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.09)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.33)
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 18.69)) \euterpes-bars "56.07 101.5" \euterpes-places "11.83 14.32 17.05 19.84 23.48 26.4 29.13 31.49 34.53 37.14 39.93 42.48 45.21 48.06 50.73 53.46 | 58.01 60.8 63.65 66.32 69.05 71.72 74.39 76.94 79.91 82.34 85.19 87.8 90.47 93.2 96.06 98.79"
  \once \override Staff.TimeSignature.extra-offset = #'(0.6 . 0) \time 4/4 \key d \major \clef treble \once \override Score.RehearsalMark.extra-offset = #'(2.2 . 0.0) \mark \markup \fontsize #-4.2 \number "1." \repeat volta 2 { \shape #'((1.1 . -1.5) (-2.4 . -2.1) (-14.3 . 3.1) (-0.8 . -0.6)) Slur d16_2^( e fis g a b cis' d' e' fis' g' a' b' a' b' cis'' |
  \once \override Beam.positions = #'(0.2 . -0.4) d''16 cis'' b' a' \once \override Beam.positions = #'(-1.2 . -2.3) g' fis' e' d' \once \override Beam.positions = #'(3.8 . 2.4) cis' b a g fis e g_\tweak extra-offset #'(-0.3 . 0.1) -4 cis) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 29.92)) \euterpes-bars "7.95 54.61 102.91" \euterpes-places "11.59 14.38 16.99 19.54 22.21 24.82 27.61 30.28 32.89 35.56 38.17 40.66 43.26 46.06 48.73 52.49 | 57.34 61.71 64.2 66.75 69.6 72.09 74.7 77.43 80.16 82.77 85.38 87.8 90.29 93.14 95.81 99.94"
  \once \override Score.RehearsalMark.extra-offset = #'(2.5 . -0.0) \mark \markup \fontsize #-4.2 \number "2." \repeat volta 2 { \shape #'((0.7 . 0.1) (8.5 . 1.7) (-3.2 . -1.6) (-0.6 . -0.2)) Slur d16^( cis d cis d cis d cis d cis d cis d cis d dis |
  e16 dis e dis e dis e dis e dis e dis e fis g gis) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 41.29)) \euterpes-bars "54.67 103.12" \euterpes-places "8.56 12.8 15.23 18.08 20.69 23.6 26.21 28.82 31.61 34.41 36.89 39.5 42.17 46.72 49.15 51.82 | 57.52 60.32 62.98 65.72 68.51 71.06 73.79 76.33 79.19 81.98 84.65 87.2 91.56 94.11 96.84 99.76"
  \shape #'((0.3 . -0.1) (-0.4 . 0.8) (0.2 . -0.9) (-0.6 . -0.5)) Slur a16^( gis a gis a gis a gis a gis a gis \once \override Beam.positions = #'(3.0 . 3.8) a ais b cis' |
  d'16 e' d' e' fis' g' fis' g' a' b' a' b' bis' cis'' bis' cis'') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 53.07)) \euterpes-bars "53.03 103" \euterpes-places "8.92 11.65 14.32 16.87 19.6 22.21 24.88 27.67 30.4 33.19 35.74 38.47 41.32 43.99 46.78 50.67 | 55.28 59.1 61.77 64.38 67.17 69.84 72.45 75.12 78.03 80.58 83.56 86.04 88.71 93.02 97.09 99.64"
  \shape #'((2.0 . 0.3) (-1.5 . -0.1) (3.6 . 0.8) (0.2 . 0.2)) Slur d''16^( cis'' d'' cis'' d'' cis'' d'' cis'' d'' cis'' d'' cis'' d'' cis'' b' ais' |
  b'16 ais' b' ais' b' ais' b' ais' b' ais' b' ais' b' a' g' fis') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 66.12)) \euterpes-bars "52.91 101.44" \euterpes-places "8.56 11.47 14.14 16.69 19.3 22.03 24.58 27.24 30.04 33.98 36.41 38.83 41.75 44.36 47.09 50.79 | 54.91 58.43 60.98 63.65 66.14 68.81 71.54 75.42 77.91 81.49 84.04 87.44 89.99 93.93 96.72 100.3"
  \shape #'((1.5 . -0.2) (9.7 . 1.2) (0.1 . -0.8) (-0.6 . -0.2)) Slur g'16^( fis' g' fis' g' fis' g' fis' e' dis' e' dis' e' dis' e' d' |
  cis'16 bis cis' bis cis' bis cis' b a gis a g fis eis fis e) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 78.35)) \euterpes-bars "8.62 55.52 102.91" \euterpes-places "12.26 14.99 17.41 19.84 22.82 25.73 28.34 30.83 33.43 36.16 38.83 41.5 44.11 46.78 49.39 52.06 | 58.19 60.98 63.77 66.38 70.27 73.18 75.79 78.64 81.25 84.04 86.59 89.38 92.05 94.72 97.39 100.12"
  \once \override Score.RehearsalMark.extra-offset = #'(3.1 . -0.0) \mark \markup \fontsize #-4.2 \number "3." \repeat volta 2 { \once \override Beam.positions = #'(2.4 . 3.3) \shape #'((0.1 . -0.3) (2.8 . 1.8) (3.3 . -1.2) (-0.1 . -0.4)) Slur d16^( fis a b a b a b a b a b a fis d fis |
  \once \override Beam.positions = #'(2.6 . 3.7) e16 g b cis' b cis' b cis' b cis' b cis' \once \override Beam.positions = #'(3.0 . 2.5) b g e g) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 92.48)) \euterpes-bars "54.67 102.76" \euterpes-places "9.16 12.01 14.75 17.35 20.45 22.94 25.91 28.64 31.74 34.41 37.32 39.87 42.96 45.87 48.79 51.7 | 57.71 60.62 63.47 66.5 69.36 72.15 75 77.55 80.4 83.49 86.04 89.14 91.87 94.54 97.45 100.06"
  \once \override Beam.positions = #'(-3.8 . -2.5) \shape #'((1.6 . 0.1) (-1.9 . 1.2) (2.9 . 0.7) (-0.6 . -0.9)) Slur a16^( cis' e' fis' e' fis' e' fis' e' fis' e' fis' \once \override Beam.positions = #'(-3.7 . -3.7) e' cis' a cis' |
  \once \override Beam.positions = #'(-2.2 . -0.4) d'16 fis' a' b' a' b' a' b' a' b' a' b' \once \override Beam.positions = #'(-2.1 . -2.1) a' fis' d' fis') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 101.77)) \euterpes-bars "56.01 102.7" \euterpes-places "10.68 13.05 15.96 20.27 23.18 25.85 28.58 31.25 34.04 36.65 39.68 42.35 45.27 48 50.85 53.82 | 57.77 60.44 63.53 67.29 70.39 72.94 75.79 78.46 81.37 84.1 86.89 89.68 92.41 95.08 97.94 100.55"
  \once \override Beam.positions = #'(-2.2 . -0.2) \shape #'((0.5 . -1.2) (-2.9 . 2.1) (3.1 . -2.1) (-0.4 . 0.3)) Slur dis'16^( fis' b' c'' b' c'' b' c'' b' c'' b' c'' \once \override Beam.positions = #'(-2.1 . -2.1) b' fis' dis' fis' |
  \once \override Beam.positions = #'(-2.0 . -0.4) e'16 g' b' cis''! b' cis'' b' cis'' b' cis'' b' cis'' b' cis'' d'' b') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 114.81)) \euterpes-bars "54.91 101.08" \euterpes-places "8.92 11.65 14.93 18.02 20.81 23.66 26.76 29.73 32.4 35.5 38.59 41.26 44.3 47.15 50.12 52.73 | 56.67 59.89 62.8 65.41 68.26 71.06 74.15 77 80.1 83.13 85.98 89.02 91.87 94.54 97.27 100.06"
  \once \override Beam.positions = #'(-0.2 . -1.4) \shape #'((0.9 . 0.3) (3.7 . 1.8) (-9.0 . 0.9) (-0.8 . -0.3)) Slur a'16^( b' a' fis' d' e' d' fis' e' fis' e' cis' \once \override Beam.positions = #'(3.1 . 4.1) a b a cis' |
  \once \override Beam.positions = #'(-2.1 . -1.1) d'16 fis' a'^\tweak extra-offset #'(-0.1 . 0.5) -4 fis' \once \override Beam.positions = #'(-2.2 . -3.4) d' fis' d' b \stemDown \once \override Beam.positions = #'(-3.6 . -4.2) a d'^\tweak extra-offset #'(-0 . -0.3) -4 a g \stemNeutral \once \override Beam.positions = #'(2.9 . 2.9) fis a fis e) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 129.16)) \euterpes-bars "8.31 62.2 102.64" \euterpes-places "12.01 14.08 16.2 18.33 20.63 22.57 24.64 26.82 28.94 31.07 33.13 35.32 37.38 39.44 41.5 43.45 45.63 47.51 49.64 51.76 54.07 55.95 58.19 60.25 | 64.62 66.87 68.87 71.18 74.27 76.46 78.4 80.22 83.74 85.62 87.86 91.02 94.48 96.48 98.06 100.42"
  \once \override Score.RehearsalMark.extra-offset = #'(3.1 . 0.0) \mark \markup \fontsize #-4.2 \number "4." \repeat volta 2 { \once \tupletDown \once \omit TupletBracket \tuplet 3/2 { \once \override Beam.positions = #'(1.8 . 1.8) \shape #'((0.5 . 0.1) (-3.1 . -0.6) (3.8 . 0.8) (0.3 . 0.2)) Slur d16^( cis d } \once \tupletDown \once \omit TupletBracket \once \override TupletNumber.extra-offset = #'(0.1 . 0.5) \tuplet 3/2 { fis e d } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { cis d e cis d e } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \once \override Beam.positions = #'(1.9 . 1.9) d cis d fis e d } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { cis d e cis d e) } |
  \once \override Beam.positions = #'(2.3 . 3.9) \shape #'((0.1 . -0.6) (1.4 . 0.5) (-3.7 . 0.6) (-0.0 . -0.7)) Slur d16^( fis a d' \once \override Beam.positions = #'(-1.3 . -0.1) fis' a' cis'' d'' c'' a' fis' dis' \once \override Beam.positions = #'(3.9 . 2.4) c' a fis dis) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 141.33)) \euterpes-bars "60.25 101.02" \euterpes-places "8.98 11.65 13.29 15.35 17.6 19.54 21.72 23.79 25.85 28.22 30.22 32.46 34.41 36.53 38.59 40.84 43.02 45.02 47.27 49.82 51.82 53.58 55.82 58.13 | 62.01 64.26 66.26 69.9 72.94 75 77.18 79.67 81.61 84.95 86.95 89.26 91.14 94.78 96.9 98.91"
  \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { \shape #'((0.6 . -0.5) (3.2 . -1.8) (3.1 . 0.3) (-0.4 . -0.4)) Slur e16_( dis e g_\tweak extra-offset #'(-0 . 0.2) -4 fis_4 e } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { dis e fis dis e fis } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { e dis e g fis e } \once \omit TupletNumber \once \omit TupletBracket \tuplet 6/4 { dis e fis dis e fis) } |
  \once \override Beam.positions = #'(2.3 . 4.1) \shape #'((0.5 . -1.1) (1.7 . 0.0) (-7.0 . 2.8) (-0.3 . -1.1)) Slur e16^( g b dis' \once \override Beam.positions = #'(-2.0 . -0.1) e' g' b' e'' \once \override Beam.positions = #'(-0.7 . -2.1) cis'' bes' g' e' \once \override Beam.positions = #'(3.8 . 2.1) cis' bes g e) |
  }
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 14.04)) \euterpes-bars "7.56 54.12 101.41" \euterpes-places "11.3 14.74 18.24 20.33 23.83 26.35 28.75 31.21 33.85 36.12 38.7 42.14 44.41 46.99 49.64 51.97 | 56.45 60.14 63.52 67.2 69.42 71.81 74.27 76.73 80.41 82.69 85.08 89.07 91.41 93.56 96.2 98.78"
  \key d \major \once \override Score.RehearsalMark.extra-offset = #'(2.3 . 0.0) \mark \markup \fontsize #-4.2 \number "5." \repeat volta 2 { \shape #'((0.4 . -0.5) (-0.5 . 2.2) (-8.1 . 4.0) (-0.3 . -0.8)) Slur d16^( f gis b d' f' e' d' cis' e' g'! bes' cis'' e''^\tweak extra-offset #'(-0.3 . 0.1) -4 d'' cis'' |
  d''16 b'! gis' f' d' f' e' d' g' e' cis' bes \once \override Beam.positions = #'(3.1 . 3.1) g! bes a g) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.46)) \euterpes-bars "7.74 55.29 103.05" \euterpes-places "11.24 14.01 17.02 19.84 22.48 25.19 28.2 30.9 33.73 36.55 39.19 42.02 44.84 47.24 50.19 52.95 | 57.19 59.96 62.66 65.42 68.19 70.95 73.96 76.54 80.29 82.81 85.63 88.15 91.9 94.48 97.43 100.13"
  \once \override Score.RehearsalMark.extra-offset = #'(2.4 . 0.0) \mark \markup \fontsize #-4.2 \number "6." \repeat volta 2 { \shape #'((0.3 . -0.0) (-0.5 . 0.4) (-2.9 . 2.4) (-0.2 . -0.3)) Slur d'16_\tweak extra-offset #'(-0.1 . 1.7) -4^( a fis d \once \override Beam.positions = #'(2.4 . 3.8) e g a cis'_\tweak extra-offset #'(-0.2 . 1.4) -4 d'_\tweak extra-offset #'(-0.2 . 1.7) -4 a fis d \once \override Beam.positions = #'(2.5 . 3.9) e g a cis' |
  d'16 a fis d cis d cis d eis fis eis fis \once \override Beam.positions = #'(-4.3 . -2.7) gis a d' fis') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 38.44)) \euterpes-bars "53.44 101.6" \euterpes-places "8.29 11.12 13.94 16.71 19.47 22.11 25.06 29 31.51 34.4 37.23 39.87 42.63 45.34 48.22 50.93 | 55.47 58.42 61.43 64.07 68.43 71.07 73.78 76.6 80.47 83.18 85.76 88.64 91.1 94.11 96.69 99.39"
  \once \override Beam.positions = #'(-1.9 . -3.7) \shape #'((1.1 . -0.1) (-2.3 . 0.4) (3.6 . 1.0) (0.2 . 0.9)) Slur a'16^\tweak extra-offset #'(0 . -0.6) -4^( e' cis' a b d' e' gis' \once \override Beam.positions = #'(-2.0 . -3.6) a'^4 e' cis' a b d' e' gis' |
  \once \override Beam.positions = #'(-2.1 . -3.6) a'16 e' cis' a bis cis' bis cis' dis' e' dis' e' a'^\tweak extra-offset #'(-0.1 . -0.3) -4 g'!^\tweak extra-offset #'(-0.1 . -0.7) -4 fis' e') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 50.08)) \euterpes-bars "8.29 56.33 102.99" \euterpes-places "13.45 17.02 19.47 21.81 24.76 27.03 29.67 32.31 35.88 38.39 40.85 43.31 46.01 48.53 51.05 53.87 | 59.03 61.74 64.19 66.84 70.77 73.22 75.74 78.38 81.83 84.34 86.92 89.38 91.96 94.6 97.06 99.95"
  \once \override Score.RehearsalMark.extra-offset = #'(2.7 . 0.0) \mark \markup \fontsize #-4.2 \number "7." \repeat volta 2 { \shape #'((0.4 . 0.0) (-3.1 . -0.6) (3.5 . 0.0) (-0.0 . -1.2)) Slur dis'16^( c' a fis \once \override Beam.positions = #'(2.3 . 3.7) dis fis a c' dis' fis' a' c'' \once \override Beam.positions = #'(-0.0 . -1.4) b' a' g' fis' |
  \once \override Beam.positions = #'(4.7 . 2.5) e'16 b g e \once \override Beam.positions = #'(2.1 . 3.2) dis e g b \once \override Beam.positions = #'(-2.4 . -0.9) dis' e' g' b' \once \override Beam.positions = #'(-0.3 . -1.8) e'' b' g' e') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 61.04)) \euterpes-bars "56.09 101.72" \euterpes-places "10.38 14.37 17.02 19.78 22.48 25.19 28.14 30.9 34.34 37.04 39.68 42.82 45.21 47.85 50.8 53.63 | 58.24 61.06 63.83 66.65 69.35 72 74.82 77.65 81.09 83.91 86.74 89.32 92.15 95.03 97.67 100.56"
  \once \override Beam.positions = #'(3.9 . 2.2) \shape #'((0.5 . -0.3) (3.3 . 0.1) (-2.8 . 0.3) (-0.0 . -1.1)) Slur cis'!16^( bes g e \once \override Beam.positions = #'(2.0 . 3.2) cis e g bes \once \override Beam.positions = #'(-2.8 . -1.4) cis' e' g' bes' a' g' fis' e' |
  d'16 a fis d \once \override Beam.positions = #'(1.2 . 2.8) cis d fis a \once \override Beam.positions = #'(-2.8 . -1.5) cis' d' fis' a' d'' a' fis' d') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 73.05)) \euterpes-bars "8.35 57.68 101.54" \euterpes-places "11.73 16.03 18.61 21.25 24.08 26.97 29.98 32.68 35.88 39.01 41.77 44.48 47.36 50 52.83 55.78 | 60.45 62.97 65.61 67.88 70.77 73.59 76.05 78.63 81.4 84.1 86.74 89.32 91.96 94.6 97.43 99.95"
  \once \override Score.RehearsalMark.extra-offset = #'(2.6 . -0.1) \mark \markup \fontsize #-4.2 \number "8." \repeat volta 2 { \shape #'((0.7 . 0.0) (-2.8 . 0.7) (4.1 . 0.7) (0.7 . -1.5)) Slur b16^( gis b gis b gis b gis d'^4 b d' b d' b d' b |
  f'16^\tweak extra-offset #'(-0.2 . 0.4) -2 d' f' d' f' d' f' d' d'^\tweak extra-offset #'(-0 . -0.2) -4 b d' b d' b d' b) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 83.86)) \euterpes-bars "8.35 55.29 101.6" \euterpes-places "11.92 14.93 17.51 20.21 22.97 25.74 28.44 31.08 33.79 36.61 39.19 42.02 44.72 47.42 50.19 53.01 | 58.54 61.86 64.56 67.08 69.78 72.36 75.25 77.89 80.66 83.12 86 88.64 91.22 93.93 96.45 99.21"
  \once \override Score.RehearsalMark.extra-offset = #'(2.9 . -0.0) \mark \markup \fontsize #-4.2 \number "9." \repeat volta 2 { \once \override Beam.positions = #'(-3.9 . -3.8) \shape #'((0.7 . -0.0) (3.4 . 2.6) (0.9 . 0.7) (-0.1 . 0.0)) Slur d'16^\tweak extra-offset #'(-0.2 . -0.1) -4^( a d' a \once \override Beam.positions = #'(-3.8 . -3.8) d' a d' a fis' d' fis' d' fis' d' fis' d' |
  a'16^4 fis' a' fis' a' fis' a' fis' d'' a' d'' a' d'' a' d'' a') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 95.52)) \euterpes-bars "8.66 56.33 101.41" \euterpes-places "12.04 14.56 17.32 20.09 22.91 25.49 28.2 31.02 35.02 37.78 40.24 43.12 45.7 48.71 51.05 54 | 59.28 62.17 64.93 67.63 70.4 73.16 75.8 78.45 81.21 83.79 86.49 89.14 91.84 94.6 97.12 100.01"
  \once \override Score.RehearsalMark.extra-offset = #'(3.1 . 0.0) \mark \markup \fontsize #-4.2 \number "10." \repeat volta 2 { \shape #'((1.3 . -0.3) (-2.3 . -0.0) (-3.0 . 4.1) (-0.3 . -0.5)) Slur cis''16^( a' cis'' a' cis'' a' cis'' a' bes' a' bes' a' bes' a' bes' a' |
  g'16 e' g' e' g' e' g' e' \once \override Beam.positions = #'(-3.9 . -3.9) cis' a cis' a \once \override Beam.positions = #'(-3.9 . -3.9) cis' a cis' a) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 106.62)) \euterpes-bars "8.78 55.72 102.9" \euterpes-places "11.92 14.68 17.57 20.09 22.85 25.37 28.5 31.02 33.6 36.06 39.01 41.71 45.34 48.04 50.74 53.38 | 57.44 60.02 62.97 65.55 69.54 72 74.58 77.4 80.23 82.93 85.7 88.34 91.65 94.42 97.18 99.82"
  \once \override Score.RehearsalMark.extra-offset = #'(3.1 . -0.1) \mark \markup \fontsize #-4.2 \number "11." \repeat volta 2 { \once \override Beam.positions = #'(4.2 . 1.9) \shape #'((0.0 . -0.4) (-3.5 . 0.2) (-8.7 . 0.2) (-1.0 . -1.0)) Slur d'16_\tweak extra-offset #'(-0.1 . 2.7) -4^( a fis d cis d cis d cis d cis d \once \override Beam.positions = #'(-4.6 . -3.1) fis a d' fis' |
  \once \override Beam.positions = #'(-2.2 . -3.9) a'16^\tweak extra-offset #'(-0.2 . -0.1) -4 fis' d' a gis a gis a gis a gis a \once \override Beam.positions = #'(-2.3 . -1.0) d' fis' a' cis'') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 118.77)) \euterpes-bars "53.01 101.41" \euterpes-places "8.78 11.73 14.5 17.32 20.03 22.85 25.55 28.32 31.21 34.09 36.8 39.62 42.26 45.15 47.92 50.56 | 55.41 58.11 60.88 63.64 67.7 70.52 73.22 75.8 80.17 82.87 85.51 88.28 92.21 94.73 97.74 100.19"
  \shape #'((1.5 . -0.5) (-2.0 . -0.9) (3.2 . -1.6) (-0.2 . -0.4)) Slur d''16^( a' fis' d' e' d' e' d' \once \override Beam.positions = #'(-1.8 . -3.8) a'^\tweak extra-offset #'(-0.2 . -0.1) -4 fis' d' a b a b a |
  \once \override Beam.positions = #'(-2.6 . -4.5) fis'16 d' a fis eis fis eis fis dis e dis e gis a gis a) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 133.22)) \euterpes-bars "8.48 56.27 102.74" \euterpes-places "11.79 14.68 17.51 19.9 22.91 25.68 28.5 31.08 35.2 37.66 40.42 43.25 46.07 48.9 51.48 54.24 | 58.36 61.25 63.83 66.71 69.35 72.24 75.07 77.65 81.27 83.91 86.62 89.32 92.08 94.73 97.49 100.13"
  \once \override Score.RehearsalMark.extra-offset = #'(3.1 . -0.0) \mark \markup \fontsize #-4.2 \number "12." \repeat volta 2 { \shape #'((1.1 . 0.7) (3.6 . -0.8) (0.4 . -1.1) (-0.5 . -0.2)) Slur cis16_( d cis d cis d cis d dis e dis e dis e dis e |
  cis16 d! cis d cis d cis d dis e dis e dis e dis e) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 144.01)) \euterpes-bars "49.02 93.61 101.54" \euterpes-places "8.85 11.24 13.51 15.79 19.29 21.68 23.83 25.98 28.63 32.01 34.28 36.61 40.18 42.2 44.54 46.87 | 51.66 55.16 57.5 59.53 63.4 65.67 68 70.4 72.67 76.54 78.81 80.84 84.9 87.11 89.26 91.47 | 97.74"
  \shape #'((1.4 . 0.6) (0.2 . 0.9) (3.1 . -1.4) (-0.4 . -0.3)) Slur cis16_( d! cis d dis e dis e cis d cis d dis e dis e |
  cis16 d! cis d dis e dis e cis d cis d dis e dis e) |
  }
  <d! a fis' d''>1 \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
