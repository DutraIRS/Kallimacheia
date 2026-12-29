\version "2.26.0"

% Henry Schradieck, The School of Violin Technics, Book I, section V (G. Schirmer), printed page 8.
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
  left-margin = 21.55\mm
  right-margin = 17.12\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 0.00\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 8
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #0.7 \lower #10.8 \bold \fontsize #1 \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \null
  oddHeaderMarkup = \markup \null
  oddFooterMarkup = \markup \null
}

\header {
  tagline = ##f
}

\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(49.45 . -12.18) \fontsize #6.1 "V."
  \translate #'(35.61 . -15.03) \fontsize #0.5 \override #'(line-width . 30.60) \justify-line { "Exercises" "on" "Three" "Strings." }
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
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.28)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.54)
  \override Staff.KeySignature.padding = #-0.12
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 16.26)) \euterpes-bars "31.92 54.69 78.06 100.33" \euterpes-places "10.72 12.05 13.37 14.64 16.56 17.95 19.09 20.42 21.62 22.95 24.21 25.54 26.8 27.89 29.21 30.54 | 33.49 34.82 36.2 37.59 39.51 40.84 42.1 43.37 44.75 46.02 47.28 48.49 49.81 51.08 52.22 53.61 | 56.44 57.64 58.91 60.35 62.4 63.61 64.99 66.32 67.46 68.67 69.99 71.32 72.46 73.67 74.81 77.1 | 79.45 81.56 82.64 83.91 85.17 86.5 87.7 89.09 90.17 91.56 92.58 93.9 95.23 96.49 97.7 99.02"
  \once \override Staff.TimeSignature.extra-offset = #'(-0.8 . 0) \time 4/4 \key e \major \clef treble \once \override Score.RehearsalMark.extra-offset = #'(1.1 . 0.9) \mark \markup \fontsize #-4.2 \number "1." \repeat volta 2 { \shape #'((0.9 . 0.2) (0.3 . -0.3) (-4.8 . 1.2) (0.0 . -0.6)) Slur e16^( fis gis a \once \override Beam.positions = #'(-3.1 . -2.4) b cis' dis' e' \once \override Beam.positions = #'(-2.4 . -2.9) dis' e' dis' cis' b a gis fis |
  e16 fis gis a b cis' dis' e' \once \override Beam.positions = #'(-2.0 . -2.7) dis' e' dis' cis' \once \override Beam.positions = #'(3.4 . 2.1) b a gis fis) |
  \shape #'((0.3 . -0.0) (2.3 . 1.1) (0.3 . -0.7) (-0.4 . -0.4)) Slur e16^( fis gis a b cis' dis' e' b cis' dis' e' \once \override Beam.positions = #'(-1.3 . -0.1) fis' gis' a' ais' |
  \once \override Beam.positions = #'(-0.2 . -1.2) b'16 a'! gis' fis' e'^4 dis' cis' b a_\tweak extra-offset #'(-0.1 . 0.6) -4 gis fis e \once \override Beam.positions = #'(2.8 . 2.9) dis fis a dis) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 27.82)) \euterpes-bars "9.04 34.69 56.62 78.73 100.15" \euterpes-places "12.47 14.09 15.48 16.87 18.37 19.82 21.02 22.47 23.67 25.06 26.44 27.83 29.7 31.02 32.23 33.55 | 36.02 37.47 38.73 40.06 41.26 42.65 43.85 45.24 46.38 47.77 48.97 50.24 51.62 52.95 54.21 55.48 | 58.07 59.51 60.72 62.04 63.37 64.69 65.84 67.1 68.49 69.81 71.08 72.46 73.67 75.11 76.44 77.64 | 80.11 81.38 82.76 84.03 85.29 86.74 88 89.15 90.35 91.74 92.88 94.21 95.59 96.68 98 99.21"
  \once \override Score.RehearsalMark.extra-offset = #'(1.7 . -0.1) \mark \markup \fontsize #-4.2 \number "2." \repeat volta 2 { \shape #'((0.7 . 0.0) (2.5 . 0.5) (-5.7 . -1.1) (-1.3 . -0.3)) Slur e16^( gis fis a \once \override Beam.positions = #'(2.8 . 2.7) gis a fis gis e fis gis a b cis' dis' e' |
  \once \override Beam.positions = #'(-2.8 . -2.4) b16 dis' cis' e' \once \override Beam.positions = #'(-2.8 . -2.8) dis' e' cis' dis' b cis' dis' e' fis' gis' a' b') |
  \shape #'((0.8 . 0.3) (0.2 . 0.7) (-2.1 . 0.5) (-0.4 . -0.3)) Slur e'16^( gis' fis' a' gis' b' a' fis' e' gis' fis' dis' cis' e' dis' b |
  \once \override Beam.positions = #'(3.8 . 3.8) a16 cis' b gis \once \override Beam.positions = #'(2.8 . 2.8) fis a gis e \once \override Beam.positions = #'(1.1 . 2.3) dis e fis gis a gis a fis) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 38.17)) \euterpes-bars "9.1 34.76 56.74 78.73 100.21" \euterpes-places "12.47 13.97 15.48 16.93 18.55 19.94 21.2 22.53 23.91 25.12 26.56 27.89 29.76 31.14 32.41 33.55 | 36.26 37.59 38.73 39.94 41.32 42.65 44.03 45.18 46.62 47.95 49.09 50.42 51.68 52.83 54.21 55.6 | 58.13 59.51 60.96 61.98 63.37 64.57 66.02 67.16 68.55 69.75 71.14 72.46 73.85 74.99 76.26 77.58 | 80.17 81.26 82.76 84.03 85.41 86.44 87.94 89.15 90.41 91.62 92.88 94.21 95.41 96.62 97.94 99.33"
  \once \override Score.RehearsalMark.extra-offset = #'(1.9 . 0.0) \mark \markup \fontsize #-4.2 \number "3." \repeat volta 2 { \once \override Beam.positions = #'(3.1 . 3.0) \shape #'((0.3 . -0.3) (-0.3 . -0.6) (-4.8 . 0.5) (0.2 . -0.3)) Slur e16^( gis b_\tweak extra-offset #'(-0.1 . 1.8) -4 gis \once \override Beam.positions = #'(3.0 . 2.8) b gis a fis \once \override Beam.positions = #'(2.2 . 3.2) gis e gis b \once \override Beam.positions = #'(-2.2 . -2.6) e' dis' e' cis' |
  b16 dis' fis'^\tweak extra-offset #'(-0.1 . -0.2) -4 dis' \once \override Beam.positions = #'(-1.9 . -2.5) fis' dis' e' cis' \once \override Beam.positions = #'(-3.0 . -3.0) dis' b dis' fis' a' gis' a' fis') |
  \shape #'((0.8 . -0.2) (2.5 . 1.1) (-4.9 . 1.3) (-0.2 . -0.2)) Slur e'16^( gis' b' gis' b' gis' a' fis' \once \override Beam.positions = #'(-1.8 . -2.0) gis' e' fis' dis' \once \override Beam.positions = #'(-2.7 . -3.0) e' cis' dis' b |
  cis'16 a b gis a fis gis e \once \override Beam.positions = #'(3.0 . 2.3) b^\tweak extra-offset #'(-0.2 . -2.2) -4 gis fis e \once \override Beam.positions = #'(2.6 . 1.8) a fis e dis) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 49.64)) \euterpes-bars "9.22 34.21 55.29 77.52 100.15" \euterpes-places "12.53 13.91 15 16.56 17.59 18.97 20.78 22.17 23.13 24.21 26.32 27.59 28.61 29.82 31.92 32.95 | 35.78 37.04 38.01 39.21 41.26 42.46 43.73 44.75 46.68 47.71 48.79 50.11 51.02 52.16 53.19 54.45 | 56.44 57.64 58.79 59.87 61.74 62.94 64.75 65.96 66.74 68 69.75 71.02 72.1 73.36 75.17 76.5 | 78.79 80.11 81.92 83.12 85.23 86.26 88 89.33 91.19 92.16 93.24 94.51 96.01 97.34 98.18 99.57"
  \once \override Score.RehearsalMark.extra-offset = #'(2.0 . -0.2) \mark \markup \fontsize #-4.2 \number "4." \repeat volta 2 { \stemDown \once \override Beam.positions = #'(-4.6 . -3.5) \shape #'((0.9 . 0.2) (0.3 . 0.3) (-1.9 . 0.3) (-0.2 . -0.3)) Slur e16^( gis b e' \stemNeutral dis' e' d' e' cis' e' c' e' b e' bes e' |
  \once \override Beam.positions = #'(-4.0 . -4.0) a16 e' gis e' \once \override Beam.positions = #'(-4.7 . -4.6) g e' fis e' \stemDown \once \override Beam.positions = #'(-5.0 . -5.0) f e' e e' \once \override Beam.positions = #'(-5.1 . -4.7) dis e' e e') |
  \stemNeutral \once \override Beam.positions = #'(-2.6 . -1.9) \shape #'((0.9 . 0.2) (-1.4 . 1.1) (3.3 . -1.3) (-0.3 . 0.1)) Slur b16^( dis' fis' b' ais' b' a' b' gis' b' g' b' fis' b' f' b' |
  e'16 b' dis'! b' d' b' cis'! b' \once \override Beam.positions = #'(-3.0 . -3.1) c' b' b b' \once \override Beam.positions = #'(-3.6 . -3.0) ais b' b b') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 62.41)) \euterpes-bars "9.16 33.85 55.78 78.3 100.15" \euterpes-places "12.65 14.34 15.72 17.23 18.61 19.88 21.14 22.35 23.55 24.88 26.14 27.53 28.67 30 31.14 32.59 | 35.24 36.68 37.95 39.21 40.6 41.8 43.13 44.33 45.6 47.04 48.25 49.51 50.84 52.04 53.25 54.63 | 57.04 58.55 59.69 61.26 63.31 64.51 65.78 66.98 68.25 69.51 70.77 72.16 73.3 74.63 75.96 77.28 | 79.45 80.83 81.74 83.36 84.57 85.89 87.1 88.3 89.75 90.89 92.16 93.6 95.23 96.56 97.94 99.27"
  \once \override Score.RehearsalMark.extra-offset = #'(2.1 . -0.1) \mark \markup \fontsize #-4.2 \number "5." \repeat volta 2 { \once \override Beam.positions = #'(-1.9 . -1.9) \shape #'((0.6 . 0.3) (-1.7 . -0.4) (-2.2 . 0.6) (-0.4 . -0.9)) Slur gis'16^( b' e' b' a' b' fis' b' \once \override Beam.positions = #'(-1.9 . -1.8) gis' b' e' b' fis' b' dis' b' |
  \once \override Beam.positions = #'(-2.7 . -2.8) e'16^0 gis' cis' gis' fis' gis' dis' gis' \once \override Beam.positions = #'(-2.8 . -2.8) e' gis' cis' gis' dis' gis' b gis') |
  \once \override Beam.positions = #'(-3.6 . -3.7) \shape #'((0.2 . 0.2) (-0.2 . 0.3) (-7.9 . 1.2) (0.3 . -0.2)) Slur cis'16^( e' a e' d' e' b e' \once \override Beam.positions = #'(-3.6 . -3.6) cis' e' a e' \once \override Beam.positions = #'(-4.0 . -4.0) b e' gis e' |
  \once \override Beam.positions = #'(3.9 . 3.9) a16_\tweak extra-offset #'(0 . 0.7) -0 cis' fis cis' \once \override Beam.positions = #'(3.9 . 3.8) a_\tweak extra-offset #'(-0 . 0.6) -4 cis' e cis' dis fis a cis' \once \override Beam.positions = #'(-3.1 . -2.1) b dis' fis' a') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 72.90)) \euterpes-bars "8.91 32.89 53.85 75.53 100.09" \euterpes-places "12.35 13.85 15.18 16.62 17.89 19.15 20.36 21.44 22.71 23.73 24.94 25.9 28.37 29.51 30.78 31.86 | 34.21 35.48 36.62 37.77 39.03 40.18 41.32 43.55 44.81 45.84 46.86 47.95 49.09 50.3 51.56 52.52 | 55.29 56.5 57.64 58.85 59.99 61.02 62.4 63.49 64.69 65.78 66.92 68.06 70.47 71.44 72.76 74.03 | 77.04 78.3 79.45 80.71 81.8 83.12 84.45 87.16 88.78 90.11 91.44 92.46 93.72 94.99 97.22 98.66"
  \once \override Score.RehearsalMark.extra-offset = #'(1.7 . -0.1) \mark \markup \fontsize #-4.2 \number "6." \repeat volta 2 { \shape #'((1.2 . -0.3) (-1.1 . -1.0) (-7.7 . 1.2) (-0.1 . -0.2)) Slur a'16^( gis' fis' e' \once \override Beam.positions = #'(-1.0 . -2.2) gis' fis' e' dis' fis' e' dis' cis' \once \override Beam.positions = #'(-2.8 . -2.3) bis cis' dis' cis' |
  fis'16 e' dis' cis' \once \override Beam.positions = #'(-2.2 . -3.0) e' dis' cis' b! \once \override Beam.positions = #'(-2.7 . -3.3) dis' cis' b a gis a b a) |
  \once \override Beam.positions = #'(-2.4 . -3.4) \shape #'((0.6 . -0.7) (2.7 . 1.1) (0.2 . -1.4) (-0.5 . -0.5)) Slur dis'16^( cis' b a \once \override Beam.positions = #'(3.6 . 2.6) cis' b a gis b a gis fis eis fis gis a |
  \once \override Beam.positions = #'(1.2 . 2.2) dis16 e fis gis a_\tweak extra-offset #'(-0 . 0.8) -4 gis a_\tweak extra-offset #'(-0 . 0.6) -0 ais b cis' dis' e' \once \override Beam.positions = #'(-0.8 . -0.7) fis' gis' a'! b') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 84.99)) \euterpes-bars "9.16 33.19 54.39 76.02 100.09" \euterpes-places "12.41 13.91 15.36 16.81 18.31 19.64 20.78 22.05 23.31 24.58 25.78 26.86 28.19 29.45 30.54 31.92 | 34.69 36.08 37.35 38.73 39.87 40.96 42.28 43.55 44.81 46.2 47.16 48.55 49.69 50.78 52.1 53.25 | 55.84 57.34 58.43 59.75 60.96 62.1 63.25 64.63 65.84 67.1 68.43 69.63 70.59 71.86 73.18 74.51 | 77.64 79.09 80.29 81.86 83.06 84.33 85.59 87.1 88.54 89.93 91.13 92.76 94.63 96.01 97.28 98.9"
  \once \override Score.RehearsalMark.extra-offset = #'(2.0 . -0.1) \mark \markup \fontsize #-4.2 \number "7." \repeat volta 2 { \shape #'((0.4 . -0.4) (-0.4 . 0.4) (-1.6 . 2.0) (0.4 . -0.1)) Slur e'16^( fis' gis' a' \once \override Beam.positions = #'(-0.1 . -1.1) b' a' gis' fis' \once \override Beam.positions = #'(-1.9 . -0.7) e' fis' gis' a' \once \override Beam.positions = #'(-1.3 . -2.0) gis' fis' e' dis' |
  cis'16 dis' e' fis' \once \override Beam.positions = #'(-1.1 . -2.2) gis' fis' e' dis' cis' dis' e' fis' e' dis' cis' b) |
  \once \override Beam.positions = #'(-3.3 . -2.5) \shape #'((0.6 . 0.1) (-0.0 . 1.0) (-5.5 . 1.6) (-0.7 . -0.5)) Slur a16^( b cis' dis' e' dis' cis' b \once \override Beam.positions = #'(-3.3 . -2.5) a b cis' dis' \stemDown \once \override Beam.positions = #'(-2.8 . -3.7) cis' b a gis |
  \stemNeutral fis16 gis a b \once \override Beam.positions = #'(2.6 . 1.7) a gis fis e \once \override Beam.positions = #'(1.2 . 2.1) dis e fis gis \once \override Beam.positions = #'(-3.5 . -2.5) a b cis' dis') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 96.55)) \euterpes-bars "9.28 34.09 56.44 78.3 100.33" \euterpes-places "12.65 14.4 15.9 17.35 18.79 20.24 21.44 22.59 23.97 25.18 26.44 27.83 29.15 30.48 31.74 33.19 | 35.84 37.04 38.37 39.87 41.2 42.16 43.55 44.81 46.14 47.4 48.85 50.05 51.38 52.83 54.09 55.42 | 57.76 59.15 60.54 61.68 63.06 64.45 65.72 67.1 68.31 69.57 70.84 72.1 73.49 74.75 75.96 77.22 | 79.69 81.01 82.22 83.54 84.75 86.01 87.22 88.54 89.93 91.13 92.52 93.9 94.99 96.92 98 99.51"
  \once \override Score.RehearsalMark.extra-offset = #'(2.0 . 0.0) \mark \markup \fontsize #-4.2 \number "8." \repeat volta 2 { \stemDown \once \override Beam.positions = #'(-4.8 . -4.8) \shape #'((1.1 . -0.4) (-2.5 . -0.5) (-1.9 . 1.2) (0.1 . -0.1)) Slur e'16^( e fis gis \stemNeutral a b cis' dis' e' dis' cis' b \once \override Beam.positions = #'(2.5 . 1.5) a_\tweak extra-offset #'(-0.3 . 0.6) -4 gis fis e |
  \stemDown \once \override Beam.positions = #'(-4.5 . -4.6) e'16 fis gis a \stemNeutral \once \override Beam.positions = #'(-3.2 . -2.8) b cis' dis' e' fis' e' dis' cis' b a gis fis) |
  \once \override Beam.positions = #'(-4.0 . -4.1) \shape #'((1.1 . -0.2) (5.6 . 1.1) (-2.5 . -0.1) (-0.9 . -1.0)) Slur e'16^( gis a b cis' dis' e' fis' \once \override Beam.positions = #'(-1.4 . -2.2) gis' fis' e' dis' \stemDown \once \override Beam.positions = #'(-2.9 . -3.8) cis' b a gis |
  \stemNeutral \once \override Beam.positions = #'(-3.5 . -2.6) a16 b cis' dis' e' fis' gis' a' b' a' fis' dis' \once \override Beam.positions = #'(-3.1 . -3.2) b bis cis' dis') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 107.68)) \euterpes-bars "9.22 33.79 55.23 76.74 100.27" \euterpes-places "12.53 13.91 15.36 16.75 18.13 20.54 21.62 22.95 24.15 25.24 26.44 27.65 28.79 30.06 31.32 32.59 | 35.3 36.38 37.71 38.79 40.36 42.71 43.67 44.69 45.6 46.86 48.13 49.33 50.6 51.86 52.89 54.15 | 56.62 57.82 59.09 60.17 61.44 63.67 64.87 66.08 67.1 68.37 69.63 70.59 71.8 73.06 74.27 75.65 | 78.06 79.39 80.65 81.74 83.18 85.05 86.32 87.46 88.85 91.07 93.24 94.21 95.47 96.98 98.3 99.45"
  \once \override Score.RehearsalMark.extra-offset = #'(2.0 . 0.0) \mark \markup \fontsize #-4.2 \number "9." \repeat volta 2 { \stemDown \once \override Beam.positions = #'(-3.4 . -4.7) \shape #'((1.1 . 0.3) (0.4 . 0.2) (-5.2 . 0.8) (-0.9 . -0.6)) Slur e'16^( b gis e \once \override Beam.positions = #'(-3.2 . -4.7) e' c' a^\tweak extra-offset #'(0.2 . -1.1) -4 e \once \override Beam.positions = #'(-3.5 . -4.6) e' b gis e \once \override Beam.positions = #'(-3.9 . -4.9) e' c' a e |
  \once \override Beam.positions = #'(-3.7 . -5.0) e'16 b gis e \once \override Beam.positions = #'(-3.4 . -4.7) e' c' a e \once \override Beam.positions = #'(-4.1 . -5.1) e' b gis e \stemNeutral \once \override Beam.positions = #'(-3.8 . -2.7) gis b e' gis') |
  \once \override Beam.positions = #'(-1.7 . -2.8) \shape #'((1.7 . 0.2) (1.0 . -0.5) (0.7 . 0.8) (0.1 . 0.1)) Slur b'16^( fis' dis' b \once \override Beam.positions = #'(-1.8 . -2.8) b' g' e'^\tweak extra-offset #'(0.2 . 0) -4 b \once \override Beam.positions = #'(-1.9 . -2.9) b' fis' dis' b \once \override Beam.positions = #'(-2.1 . -3.1) b' g' e' b |
  \once \override Beam.positions = #'(-2.1 . -2.9) b'16 fis' dis' b \once \override Beam.positions = #'(-2.0 . -2.8) b' g' e'^4 b \once \override Beam.positions = #'(-1.7 . -2.9) b' gis' eis'^4 b \once \override Beam.positions = #'(-1.0 . -2.3) b' a' fis' dis') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 119.14)) \euterpes-bars "9.22 34.15 56.62 79.15 100.27" \euterpes-places "12.53 14.03 15.66 17.11 18.55 20 21.2 22.65 23.91 25.36 26.62 27.95 29.33 30.72 31.92 33.19 | 35.54 37.1 38.43 39.69 40.96 42.4 43.61 45.06 46.38 47.71 49.09 50.36 51.56 53.19 54.39 55.78 | 57.95 59.39 60.72 61.86 63.37 64.75 66.08 67.4 68.79 70.17 71.5 72.76 73.97 75.41 76.74 78.06 | 80.41 81.8 83 84.21 85.29 86.8 88.12 89.33 90.53 92.1 93.6 94.57 95.95 97.22 98.48 99.69"
  \once \override Score.RehearsalMark.extra-offset = #'(1.9 . 0.0) \mark \markup \fontsize #-4.2 \number "10." \repeat volta 2 { \shape #'((0.9 . -0.1) (-1.4 . -0.1) (-0.2 . -0.5) (-0.7 . -0.5)) Slur e'16^\tweak extra-offset #'(-0 . -0.2) -0^( gis' b' gis' e' fis' dis' e'^4 cis' e'^\tweak extra-offset #'(-0.2 . 0.1) -0 gis' e' cis' dis' b cis' |
  a16 cis' e' cis' \once \override Beam.positions = #'(3.1 . 3.1) a b gis a_\tweak extra-offset #'(-0.3 . 0.8) -4 \once \override Beam.positions = #'(3.6 . 3.6) fis a_\tweak extra-offset #'(0.1 . 0.2) -0 cis' a fis gis e fis) |
  \once \override Beam.positions = #'(2.9 . 2.9) \shape #'((0.6 . 0.1) (2.2 . 0.3) (-2.3 . 0.3) (-0.5 . 0.1)) Slur dis16^( fis a_\tweak extra-offset #'(-0.2 . 0.4) -4 fis \once \override Beam.positions = #'(1.9 . 2.0) dis fis e gis \once \override Beam.positions = #'(3.5 . 3.6) fis a_\tweak extra-offset #'(-0 . 0.3) -0 cis' a \once \override Beam.positions = #'(2.8 . 3.1) fis a_\tweak extra-offset #'(-0 . 0.5) -4 gis b |
  a16^\tweak extra-offset #'(-0.1 . -2.3) -0 cis' e' cis' a cis' b dis' cis' e'^0 gis' e' cis' e'^\tweak extra-offset #'(-0.2 . -0.4) -4 dis' fis') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 128.57)) \euterpes-bars "9.22 33.73 56.32 78.24 100.15" \euterpes-places "12.41 13.97 15.54 16.87 18.25 19.58 20.78 21.86 23.37 24.52 25.78 26.92 28.37 29.51 30.72 32.83 | 35.12 37.04 39.27 40.24 41.62 42.95 44.15 45.36 46.62 47.89 49.21 50.54 51.44 52.89 53.97 55.36 | 57.58 58.91 60.17 61.62 62.7 63.91 65.53 66.62 68 69.09 70.41 71.68 73.12 74.15 75.47 77.28 | 79.57 81.62 83 83.79 85.53 86.62 87.94 89.21 90.41 91.86 93 94.39 95.53 96.92 98 99.27"
  \once \override Score.RehearsalMark.extra-offset = #'(1.9 . 0.1) \mark \markup \fontsize #-4.2 \number "11." \repeat volta 2 { \shape #'((0.3 . 0.8) (-0.3 . 2.4) (2.6 . 0.5) (0.4 . 0.6)) Slur e'16^( gis' b' gis' b' gis' cis''^\tweak extra-offset #'(0 . -0.2) -4 gis' cis'' gis' b' gis' b' gis' b' g' |
  b'16 g' ais' g' ais' g' fis' e' \once \override Beam.positions = #'(-2.3 . -1.0) dis' fis' b' fis' dis' fis'^\tweak extra-offset #'(-0 . -1.3) -4 dis' b) |
  \shape #'((0.9 . 1.4) (2.8 . 2.7) (-0.0 . -1.3) (-0.9 . -0.4)) Slur a16^( cis' e' cis' e' cis' fis'^\tweak extra-offset #'(-0.1 . -0.9) -4 cis' fis' cis' e' cis' e' cis' e' c' |
  e'16 c' dis' c' \once \override Beam.positions = #'(-2.5 . -3.3) dis' c' b a gis b e' b \once \override Beam.positions = #'(3.1 . 3.1) gis b_\tweak extra-offset #'(-0.3 . 0.2) -4 gis e) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 141.36)) \euterpes-bars "9.1 29.82 50.17 72.52 92.26 100.53" \euterpes-places "12.41 13.61 14.88 15.96 17.17 18.01 18.97 20 21.44 22.53 23.91 24.64 25.9 26.74 27.65 28.85 | 31.44 32.47 33.85 34.63 35.78 36.68 37.83 39.03 40.24 41.56 42.71 44.51 45.84 47.04 48.07 48.97 | 51.68 52.89 54.09 56.2 57.46 59.57 60.54 61.62 62.7 63.97 65.17 67.28 68.55 69.33 70.53 71.56 | 73.79 74.99 76.08 77.28 78.67 79.75 80.77 81.8 82.7 83.66 84.87 85.95 87.04 88.24 89.33 90.53 | 96.8"
  \once \override Score.RehearsalMark.extra-offset = #'(1.7 . -0.0) \mark \markup \fontsize #-4.2 \number "12." \repeat volta 2 { \once \override Beam.positions = #'(2.8 . 2.8) \shape #'((0.3 . -0.1) (1.6 . 0.1) (-3.3 . 0.3) (0.6 . 0.2)) Slur dis16^( fis a gis \once \override Beam.positions = #'(2.5 . 1.6) a fis e dis \once \override Beam.positions = #'(3.1 . 3.0) e gis b_\tweak extra-offset #'(-0.1 . 0.6) -4 gis b gis fis e |
  \once \override Beam.positions = #'(3.2 . 3.1) eis16 gis b_\tweak extra-offset #'(-0.1 . 0.8) -4 gis b gis fis eis fis a^\tweak extra-offset #'(0.1 . -2.1) -0 cis' eis' fis' gis' a' fis') |
  \shape #'((0.5 . 0.2) (-0.2 . 0.8) (0.7 . -0.6) (-0.1 . -0.4)) Slur dis'16^( fis' b' ais' b' a' gis' fis' e' gis' b' ais' b' gis' fis' e' |
  cis'16 e' dis' cis' b e' dis' cis' b a gis fis \once \override Beam.positions = #'(3.0 . 3.2) gis b_\tweak extra-offset #'(-0 . 1.8) -4 gis e) |
  }
  <gis' e b>1 \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
