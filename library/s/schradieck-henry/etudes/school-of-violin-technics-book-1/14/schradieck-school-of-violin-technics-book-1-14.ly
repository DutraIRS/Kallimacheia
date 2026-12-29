\version "2.26.0"

% Henry Schradieck, The School of Violin Technics, Book I, section XIV (G. Schirmer), printed page 22 to 23.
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
  left-margin = 19.58\mm
  right-margin = 15.15\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 0.00\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 22
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #0.2 \lower #13.9 \bold \fontsize #1 \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \null
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #12.0 \bold \fontsize #1 \fromproperty #'page:page-number-string \hspace #3.3 } } % printed page number
  oddFooterMarkup = \markup \null
}

\header {
  tagline = ##f
}

\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(46.34 . -16.00) \fontsize #7.3 "XIV."
  \translate #'(32.68 . -19.91) \fontsize #1.1 \override #'(line-width . 36.83) \justify-line { "Exercises" "in" "the" "Fifth" "Position." }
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
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.67)
  \override Staff.KeySignature.padding = #-0.13
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.36)) \euterpes-bars "54.61 100.78" \euterpes-places "9.25 12.19 15.08 17.78 20.67 23.37 26.37 29.32 32.08 35.02 37.85 40.61 43.37 46.14 48.9 51.78 | 56.47 59.23 62.12 64.88 67.76 70.59 73.41 76.17 79 81.82 84.7 87.53 90.35 93.11 95.94 98.58"
  \once \override Staff.TimeSignature.extra-offset = #'(-2.0 . 0) \time 4/4 \once \override Staff.KeySignature.extra-offset = #'(-0.9 . 0) \key e \major \clef treble \once \override Score.RehearsalMark.extra-offset = #'(0.3 . -0.1) \mark \markup \fontsize #-4.2 \number "1." \repeat volta 2 { \once \override Beam.positions = #'(1.7 . 1.9) \shape #'((1.3 . -0.2) (-2.2 . 0.3) (3.3 . -1.3) (-0.2 . 0.3)) Slur e16_\tweak extra-offset #'(0.1 . 0.4) -1^\markup { \fontsize #-1.2 "IV." }_( fis e fis e fis e gis fis gis fis gis \once \override Beam.positions = #'(2.2 . 2.9) fis gis fis a |
  gis16 a gis a \once \override Beam.positions = #'(2.4 . 3.1) gis a gis b_\tweak extra-offset #'(-0 . 1) -4 fis gis fis gis \once \override Beam.positions = #'(2.5 . 2.8) fis gis fis a) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 42.85)) \euterpes-bars "8.89 55.57 100.96" \euterpes-places "12.86 15.86 18.5 21.15 23.79 26.49 29.08 31.84 34.48 37.25 39.83 42.47 45.24 48 50.7 53.35 | 57.85 60.61 63.2 65.84 68.6 71.43 73.95 76.77 79.24 82.06 84.76 87.41 90.11 92.81 95.4 97.92"
  \once \override Score.RehearsalMark.extra-offset = #'(1.2 . -0.1) \mark \markup \fontsize #-4.2 \number "2." \repeat volta 2 { \shape #'((0.4 . 0.5) (-3.2 . 0.1) (3.0 . -0.0) (-0.5 . -0.1)) Slur gis16_( e fis e fis e gis e \once \override Beam.positions = #'(2.9 . 2.2) a fis gis fis \once \override Beam.positions = #'(2.7 . 2.8) gis fis a fis |
  \once \override Beam.positions = #'(3.1 . 2.7) b16_\tweak extra-offset #'(-0 . 1.1) -4 gis a gis a gis b gis \once \override Beam.positions = #'(2.6 . 2.0) a fis gis fis \once \override Beam.positions = #'(2.8 . 2.7) gis fis a fis) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 57.86)) \euterpes-bars "9.01 56.71 101.02" \euterpes-places "12.92 15.62 18.38 21.09 24.45 26.85 29.5 32.44 34.6 38.75 41.21 43.73 46.38 48.96 51.6 54.13 | 58.75 62.3 64.76 67.22 69.99 72.57 75.09 77.55 80.26 83.8 86.09 88.85 91.25 93.77 96.36 99.06"
  \once \override Score.RehearsalMark.extra-offset = #'(1.5 . -0.1) \mark \markup \fontsize #-4.2 \number "3." \repeat volta 2 { \once \override Beam.positions = #'(2.3 . 3.1) \shape #'((-0.8 . -0.1) (-1.7 . -0.1) (-3.0 . 0.6) (-0.4 . -0.1)) Slur gis16^( e gis b \once \override Beam.positions = #'(-2.3 . -3.0) e' dis' e' b cis' bis cis' e' \once \override Beam.positions = #'(-3.4 . -3.8) cis' bis cis' a |
  \once \override Beam.positions = #'(2.2 . 3.2) gis16 fisis gis b_\tweak extra-offset #'(0.1 . 1.1) -4 gis fisis gis e fis! eis fis a fis eis fis b_\tweak extra-offset #'(-0 . 1.7) -4) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 76.19)) \euterpes-bars "9.31 56.29 101.08" \euterpes-places "13.22 15.92 19.28 22.05 24.57 27.39 29.62 32.26 34.9 37.55 40.07 42.71 45.42 48 50.64 54.13 | 58.27 60.79 63.32 67.16 69.57 72.09 74.61 77.25 79.84 82.48 84.94 87.41 90.11 92.81 95.22 98.22"
  \once \override Score.RehearsalMark.extra-offset = #'(1.7 . -0.1) \mark \markup \fontsize #-4.2 \number "4." \repeat volta 2 { \shape #'((0.6 . 0.0) (-2.9 . -0.6) (2.8 . 0.0) (-0.7 . 0.3)) Slur gis16_( e fisis_\tweak extra-offset #'(0.1 . -0.2) -2 e gis e fisis e gis e fisis e gis e gis eis |
  a16 fis! gis eis a fis gis eis a fis gis eis a fis b_\tweak extra-offset #'(0.1 . 1) -4 fis) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 89.27)) \euterpes-bars "9.37 56.65 101.08" \euterpes-places "15.2 17.42 20 22.59 25.89 28.47 30.76 33.4 37.31 39.53 42.11 44.63 47.04 49.38 51.9 54.61 | 59.59 61.94 64.52 66.86 69.32 73.05 75.45 79.18 81.4 83.68 86.27 88.67 91.43 93.89 96.36 98.58"
  \once \override Score.RehearsalMark.extra-offset = #'(1.8 . 0.1) \mark \markup \fontsize #-4.2 \number "5." \repeat volta 2 { \shape #'((-0.8 . 0.4) (-4.5 . -5.1) (2.3 . 0.4) (-1.1 . 2.2)) Slur fisis16_2^( gis e gis \once \override Beam.positions = #'(-3.2 . -2.1) b dis' e' dis' \once \override Beam.positions = #'(-3.7 . -3.7) bis^\tweak extra-offset #'(0.2 . -1.3) -1 cis' a cis' e' gis' a' gis' |
  eis'16^\tweak extra-offset #'(-0.3 . 0) -1 fis'^\tweak extra-offset #'(0.2 . 0.1) -1 b! dis' \once \override Beam.positions = #'(-1.1 . -0.8) fis' ais' b' a' \once \override Beam.positions = #'(-0.9 . 0.2) gis' gis'' e''^\tweak extra-offset #'(0.1 . -0.7) -3 b'^4 \once \override Beam.positions = #'(-2.5 . -4.2) gis' eis' b gis) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 104.81)) \euterpes-bars "9.97 56.59 101.32" \euterpes-places "13.94 16.58 19.28 21.63 24.39 26.97 29.44 32.14 35.74 38.39 40.85 43.49 46.2 48.54 51.18 53.95 | 59.65 62.36 64.82 67.34 69.93 72.45 75.15 77.61 80.26 82.78 85.54 88.07 90.53 93.11 95.76 98.16"
  \once \override Score.RehearsalMark.extra-offset = #'(2.1 . -0.0) \mark \markup \fontsize #-4.2 \number "6." \repeat volta 2 { \once \override Beam.positions = #'(3.0 . 3.1) \shape #'((-0.7 . -0.6) (1.8 . 1.5) (-13.7 . 3.7) (-0.3 . -1.9)) Slur e16^( gis b_\tweak extra-offset #'(-0 . 1) -4 gis \once \override Beam.positions = #'(3.5 . 4.7) e gis b e' \once \override Beam.positions = #'(-3.1 . -2.3) b dis' fis'^4 dis' \once \override Beam.positions = #'(-2.9 . -1.7) b dis' fis' b' |
  \once \override Beam.positions = #'(-1.7 . -1.9) gis'16 e' gis' b' e'' gis''^\tweak extra-offset #'(-0.1 . -0.6) -4 fis''^\tweak extra-offset #'(0.1 . -0.9) -4 e'' \once \override Beam.positions = #'(-0.1 . -1.3) dis'' b' a' fis' \once \override Beam.positions = #'(3.8 . 2.6) dis' b a fis) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 119.35)) \euterpes-bars "10.03 55.93 101.14" \euterpes-places "13.82 16.4 18.74 21.63 24.15 26.79 29.62 32.08 34.84 37.19 39.65 42.53 45.06 47.7 50.34 52.98 | 58.51 61.09 63.86 66.32 69.08 71.67 74.19 76.77 79.18 82.06 84.64 88.61 91.19 93.83 96.66 99.18"
  \once \override Score.RehearsalMark.extra-offset = #'(2.4 . -0.1) \mark \markup \fontsize #-4.2 \number "7." \repeat volta 2 { \stemDown \once \override Beam.positions = #'(-5.2 . -3.0) \shape #'((0.7 . -1.0) (14.2 . 6.4) (3.0 . -2.3) (-0.7 . -1.0)) Slur e16^( gis b e' \stemNeutral \once \override Beam.positions = #'(-3.8 . -3.7) dis' b cis' dis' e' gis' b' gis' a' gis' a' fis' |
  \once \override Beam.positions = #'(-1.8 . -0.2) e'16 gis' b' e'' dis'' b' cis'' dis'' e'' gis'' e'' g'' e'' fis'' dis'' fis'') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 137.44)) \euterpes-bars "10.39 56.05 101.14" \euterpes-places "14 16.7 19.04 21.75 24.27 26.73 29.26 31.78 34.42 36.83 39.29 41.93 44.45 48.06 50.46 53.04 | 58.45 62.3 64.88 67.4 69.81 72.27 74.97 77.61 80.86 83.32 85.78 88.49 90.83 93.29 95.82 98.28"
  \once \override Score.RehearsalMark.extra-offset = #'(2.5 . 0.1) \mark \markup \fontsize #-4.2 \number "8." \repeat volta 2 { \shape #'((0.2 . -0.4) (-3.3 . -0.1) (3.0 . 1.2) (-0.5 . -0.0)) Slur e''16^( gis'' e'' cis'' \once \override Beam.positions = #'(-0.8 . -1.2) b' gis' a' fis' gis' b' gis' e' \once \override Beam.positions = #'(-2.9 . -4.0) cis' bis cis' a |
  \once \override Beam.positions = #'(3.1 . 3.1) gis16 b!_\tweak extra-offset #'(-0.2 . 1) -4 gis e fis a b dis' e' gis' b' gis' a' b' dis'' fis'') |
  }
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 13.60)) \euterpes-bars "10.46 57.4 101.3" \euterpes-places "14.24 16.66 19.13 22.97 25.39 29.04 31.52 34 36.29 38.82 41.43 44.96 47.43 50.03 52.32 54.74 | 59.32 61.67 63.97 67.56 70.22 73.87 76.16 78.52 81.06 83.72 85.89 89.48 92.64 95.05 97.46 100.07"
  \once \override Score.RehearsalMark.extra-offset = #'(2.8 . 0.0) \mark \markup \fontsize #-4.2 \number "9." \repeat volta 2 { \shape #'((0.4 . 0.1) (14.0 . 3.2) (-2.7 . 1.7) (-0.1 . -0.1)) Slur e''16^( dis'' e'' d'' e'' dis'' e'' cis'' e'' dis'' e'' c'' \once \override Beam.positions = #'(-0.9 . -1.3) b' gis' a' fis' |
  e'16 dis' e' d' \once \override Beam.positions = #'(-2.1 . -2.9) e' dis' e' cis' e' dis' e' c' \once \override Beam.positions = #'(3.2 . 2.8) b gis a fis) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 32.65)) \euterpes-bars "10.53 59.39 101.12" \euterpes-places "14.5 17.34 19.45 21.86 25.58 30.1 32.52 34.56 38.58 41.49 43.91 46.32 50.91 53.07 55.36 57.59 | 60.94 63.23 65.58 69.11 71.15 74.5 76.67 78.89 81.25 83.41 86.14 89.17 91.4 93.69 96.05 98.4"
  \once \override Score.RehearsalMark.extra-offset = #'(2.8 . -0.1) \mark \markup \fontsize #-4.2 \number "10." \repeat volta 2 { \shape #'((-0.1 . -0.1) (7.2 . 2.4) (-2.8 . 0.3) (-0.5 . -2.8)) Slur gis16^( fisis gis e g fis! g e gis fisis gis e fis! a b dis' |
  e'16 dis' e' d' \once \override Beam.positions = #'(-1.9 . -2.8) e' dis' e' cis' \once \override Beam.positions = #'(-1.9 . -3.0) e' dis' e' c' \once \override Beam.positions = #'(-2.2 . -3.5) dis' c' b a) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 46.79)) \euterpes-bars "10.96 55.17 101.43" \euterpes-places "14.86 17.34 19.94 22.48 24.77 28.55 30.84 33.31 35.73 38.33 40.81 43.28 45.7 48.18 50.59 53.25 | 57.59 60.06 62.54 65.14 67.43 69.97 72.39 74.99 77.4 80 82.36 85.08 89.29 92.51 96.1 99.14"
  \once \override Score.RehearsalMark.extra-offset = #'(3.2 . -0.0) \mark \markup \fontsize #-4.2 \number "11." \repeat volta 2 { \once \override Beam.positions = #'(4.3 . 2.5) \shape #'((0.4 . -0.2) (7.6 . 1.4) (0.8 . 1.7) (-0.2 . -1.5)) Slur e'16^( b gis e dis' c' a e \once \override Beam.positions = #'(4.7 . 2.7) e' b gis e \once \override Beam.positions = #'(4.1 . 2.7) dis' c' a e |
  \once \override Beam.positions = #'(-4.2 . -4.3) e'16 b gis b \once \override Beam.positions = #'(-3.2 . -3.2) e' b e' gis' \once \override Beam.positions = #'(-2.1 . -3.1) b' fis' dis' b \once \override Beam.positions = #'(-3.0 . -2.5) c' cis' d' dis') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 62.02)) \euterpes-bars "11.02 57.46 101.43" \euterpes-places "14.86 17.59 20.12 22.79 25.33 29.17 31.64 34.43 36.91 39.51 41.92 44.46 47.25 49.79 52.2 54.74 | 59.57 62.11 64.58 67.06 69.6 73.38 75.79 78.45 80.99 84.34 87 89.35 91.95 94.55 97.09 99.51"
  \once \override Score.RehearsalMark.extra-offset = #'(3.2 . -0.0) \mark \markup \fontsize #-4.2 \number "12." \repeat volta 2 { \once \override Beam.positions = #'(-2.0 . -0.7) \shape #'((0.5 . -1.7) (-3.0 . 1.6) (3.3 . 2.4) (-0.2 . -0.5)) Slur e'16^( gis' b' e'' dis'' c'' a' fis' \once \override Beam.positions = #'(-1.9 . -0.5) e' gis' b' e'' \once \override Beam.positions = #'(-0.3 . -1.2) dis'' c'' a' fis' |
  \once \override Beam.positions = #'(-2.1 . -2.1) e'16 dis' e' gis' b' ais' b' e'' dis'' cisis'' dis'' b' a' gis' a' fis') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 76.14)) \euterpes-bars "11.08 56.78 101.43" \euterpes-places "14.86 17.65 20.19 22.79 25.2 27.86 30.47 33.07 35.73 38.27 40.87 43.59 46.13 48.86 51.33 53.81 | 59.32 61.98 64.52 67.43 69.6 72.51 74.99 77.59 81.37 83.97 86.5 89.11 91.64 94.25 96.72 99.51"
  \once \override Score.RehearsalMark.extra-offset = #'(3.2 . -0.0) \mark \markup \fontsize #-4.2 \number "13." \repeat volta 2 { \once \override Beam.positions = #'(-2.0 . -0.8) \shape #'((0.6 . -2.7) (-2.9 . 1.7) (3.6 . 1.7) (0.1 . -0.3)) Slur e'16^( gis' b' e'' gis'' e'' gis'' e'' \once \override Beam.positions = #'(0.2 . -0.8) gis'' e'' b' gis' e' b e' b |
  \once \override Beam.positions = #'(4.7 . 2.6) e'16 b gis e gis e gis e \once \override Beam.positions = #'(-4.2 . -2.4) gis b e' gis' b' gis' b' gis') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 95.00)) \euterpes-bars "10.75 58.06 102.67" \euterpes-places "14.77 17.44 20.04 22.7 25.3 28.03 30.81 33.29 35.77 38.49 41.22 43.75 47.22 49.88 52.55 55.02 | 60.41 63.2 65.67 68.28 71.19 73.6 76.32 78.86 81.34 84.07 86.54 89.14 91.87 94.28 97.01 99.55"
  \once \override Score.RehearsalMark.extra-offset = #'(2.9 . -0.0) \mark \markup \fontsize #-4.2 \number "14." \repeat volta 2 { \shape #'((0.8 . 0.2) (3.2 . 1.3) (-8.0 . 1.6) (-0.8 . -0.4)) Slur e'16^( dis' cis' b a gis fis e \once \override Beam.positions = #'(2.3 . 3.2) fis gis a b cis' dis' e' fis' |
  \once \override Beam.positions = #'(-1.8 . -2.0) gis'16 fis' e' dis' \stemDown \once \override Beam.positions = #'(-2.9 . -4.0) cis' b a gis \stemNeutral a b cis' dis' e' fis' gis' a') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 107.45)) \euterpes-bars "55.22 102.55" \euterpes-places "11.25 13.91 16.76 19.42 22.21 25.06 27.91 30.82 33.23 36.21 38.87 41.78 44.44 47.23 50.14 52.86 | 57.94 60.6 63.14 66.24 68.96 71.87 74.54 77.07 80.17 82.96 85.56 88.16 91.13 93.92 96.52 99.3"
  \shape #'((1.3 . -0.2) (9.0 . 2.1) (-0.1 . -0.6) (-1.1 . -0.1)) Slur b'16^( a' gis' fis' e' dis' cis' b \once \override Beam.positions = #'(-2.8 . -2.1) cis' dis' e' fis' \once \override Beam.positions = #'(-0.9 . -0.2) gis' a' b' cis'' |
  dis''16 cis'' b' a' gis' fis' e' dis' e' fis' gis' a' b' cis'' dis'' e'') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 124.30)) \euterpes-bars "54.86 102.36" \euterpes-places "11.08 13.68 16.35 19.01 22.11 24.77 27.18 29.91 32.69 35.54 38.14 40.93 43.35 46.19 49.04 51.7 | 57.4 60 62.79 65.58 68.3 71.15 73.93 76.6 79.07 82.11 84.65 87.43 90.03 92.94 95.48 98.15"
  \shape #'((1.5 . -0.6) (-2.0 . -0.9) (-3.0 . 1.7) (-0.5 . -0.6)) Slur e''16^( dis'' cis'' b' a' gis' fis' e' \once \override Beam.positions = #'(-2.3 . -1.3) dis' e' fis' gis' a' b' cis'' dis'' |
  \once \override Beam.positions = #'(-0.2 . -1.0) cis''16 b' a' gis' fis' e' dis' cis' b cis' dis' e' \once \override Beam.positions = #'(-1.1 . -0.8) fis' gis' a' b') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 141.41)) \euterpes-bars "52.57 94.8 101.55" \euterpes-places "11.15 13.81 16.35 19.07 21.55 23.96 26.69 29.29 32.2 34.74 37.15 39.69 42.35 44.89 47.49 50.22 | 54.31 56.97 59.51 62.17 64.77 67.25 69.79 72.26 75.05 77.59 80.31 82.73 85.33 87.87 90.28 92.82 | 98.15"
  \shape #'((1.1 . -0.3) (-2.5 . -0.9) (0.5 . 1.4) (-0.6 . -0.4)) Slur a'16^( gis' fis' e' \once \override Beam.positions = #'(-2.4 . -3.6) dis' cis' b a \stemDown \once \override Beam.positions = #'(-4.3 . -3.1) gis a b cis' \stemNeutral \once \override Beam.positions = #'(-2.3 . -1.9) dis' e' fis' gis' |
  \once \override Beam.positions = #'(-2.0 . -3.1) fis'16 e' dis' cis' \once \override Beam.positions = #'(3.2 . 1.9) b a gis fis e fis gis a b cis' dis' e') |
  }
  e1 \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
