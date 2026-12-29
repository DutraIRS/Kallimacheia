\version "2.26.0"

% Henry Schradieck, The School of Violin Technics, Book I, section XII (G. Schirmer), printed page 18 to 19.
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
  left-margin = 18.69\mm
  right-margin = 14.26\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 0.00\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 18
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #0.5 \lower #10.5 \bold \fontsize #1 \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \null
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #9.5 \bold \fontsize #1 \fromproperty #'page:page-number-string \hspace #3.2 } } % printed page number
  oddFooterMarkup = \markup \null
}

\header {
  tagline = ##f
}

\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(47.85 . -11.21) \fontsize #7.2 "XII."
  \translate #'(32.48 . -13.95) \fontsize #0.8 \override #'(line-width . 38.26) \justify-line { "Exercises" "in" "the" "Fourth" "Position." }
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
  \override Score.LeftEdge.space-alist.clef = #'(extra-space . 0.16)
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.87)
  \override Staff.KeySignature.padding = #-0.03
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 15.20)) \euterpes-bars "32.17 54.4 79.23 101.44" \euterpes-places "12.29 13.98 15.66 17.35 18.92 20.6 22.35 24.1 25.79 27.47 29.1 30.79 | 33.74 35.79 37.35 39.04 40.85 42.48 44.16 45.91 47.54 49.04 50.79 52.54 | 56.33 58.32 60.01 63.14 64.95 66.51 68.14 70.01 71.76 73.44 75.19 77.12 | 81.64 83.56 85.19 86.94 88.69 90.55 92.36 94.05 95.92 97.48 99.35 100.74"
  \once \override Staff.TimeSignature.extra-offset = #'(0.5 . 0) \time 3/4 \once \override Staff.KeySignature.extra-offset = #'(-0.5 . 0) \key d \major \clef treble \once \override Score.RehearsalMark.extra-offset = #'(-0.8 . 0.0) \mark \markup \fontsize #-4.2 \number "1." \repeat volta 2 { \shape #'((0.5 . -0.2) (1.9 . 0.2) (-2.8 . 0.1) (-1.4 . -0.3)) Slur d16_1^( fis a b a fis d fis \stemUp \once \override Beam.positions = #'(4.0 . 4.2) a d' cis' b |
  \stemNeutral \once \override Beam.positions = #'(-3.7 . -2.3) a16 cis' e' fis' \once \override Beam.positions = #'(-3.9 . -3.9) e' cis' a cis' e' g' fis' e') |
  \shape #'((0.3 . -1.7) (2.5 . -0.4) (-2.3 . 2.2) (0.1 . 0.3)) Slur d'16^( fis' a' gis' a' fis' d'' cis'' d'' fis'' cis'' d'' |
  b'16 g'! b'^4 g' fis' e' g' e' \once \override Beam.positions = #'(3.7 . 2.8) cis' a g e) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 28.01)) \euterpes-bars "7.95 31.69 53.2 76.64 101.26" \euterpes-places "11.63 13.31 15.12 16.69 18.56 20 21.93 23.5 25.18 26.93 28.68 30.3 | 33.38 35 36.69 38.38 40.13 41.63 43.56 45.13 46.87 48.5 50.37 51.87 | 54.52 56.21 57.96 59.53 61.39 62.96 65.91 67.42 69.29 70.49 73.26 74.95 | 78.5 80.31 81.88 83.75 86.94 88.38 90.07 91.64 93.51 96.76 98.26 100.01"
  \once \override Score.RehearsalMark.extra-offset = #'(2.4 . 0.1) \mark \markup \fontsize #-4.2 \number "2." \repeat volta 2 { \once \override Beam.positions = #'(2.9 . 2.8) \shape #'((0.2 . -0.3) (-0.5 . -0.3) (0.6 . 0.2) (-0.0 . 0.1)) Slur d16^( fis a_\tweak extra-offset #'(-0.1 . 0.2) -4 fis a fis g e \once \override Beam.positions = #'(4.2 . 4.1) fis d d' b |
  a16 cis' e'^4 cis' \once \override Beam.positions = #'(-2.8 . -3.1) e' cis' d' b \once \override Beam.positions = #'(-3.6 . -3.7) cis' a g' e') |
  \once \override Beam.positions = #'(-2.3 . -1.3) \shape #'((0.5 . -1.4) (-1.8 . -1.5) (-6.1 . 3.0) (-0.7 . -1.4)) Slur d'16^( fis' a' fis' a' fis' ais' fis' b'^\tweak extra-offset #'(-0.3 . -0) -4 g'^\tweak extra-offset #'(0.3 . 0.2) -3 gis'^\tweak extra-offset #'(-0.2 . 0.3) -3 b' |
  d''16 fis'' d'' b' gis' e' d' b a g! e a_4) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 39.77)) \euterpes-bars "8.13 57.18 101.32" \euterpes-places "12.17 15.66 19.34 22.95 27.23 31.09 34.52 39.46 42.78 47.6 50.91 54.46 | 58.92 62.6 65.97 70.61 74.11 77.54 81.21 84.53 88.26 91.94 95.43 98.99"
  \once \override Score.RehearsalMark.extra-offset = #'(2.7 . 0.1) \mark \markup \fontsize #-4.2 \number "3." \repeat volta 2 { \shape #'((0.1 . -0.5) (-3.4 . -0.7) (3.3 . 0.0) (-0.2 . -0.2)) Slur d16^( fis a cis' d' cis' d' c' \once \override Beam.positions = #'(-2.7 . -3.1) d' cis' d' b |
  \once \override Beam.positions = #'(-2.2 . -2.9) d'16 cis' d' bes cis' bes cis' bes a g fis e) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 50.36)) \euterpes-bars "8.37 32.78 54.89 78.44 101.38" \euterpes-places "12.23 14.1 15.91 17.59 19.28 21.15 22.77 24.52 26.21 28.02 29.76 31.57 | 34.1 35.97 37.84 39.64 41.39 43.08 44.88 46.75 48.5 50.13 51.75 53.62 | 56.57 58.44 60.19 62.06 63.44 65.37 68.14 69.89 71.33 73.14 74.89 76.64 | 80.31 82.3 85.13 86.64 88.32 90.25 92 93.75 95.49 97.06 98.87 100.67"
  \once \override Score.RehearsalMark.extra-offset = #'(2.7 . 0.1) \mark \markup \fontsize #-4.2 \number "4." \repeat volta 2 { \once \override Beam.positions = #'(2.6 . 4.2) \shape #'((0.5 . 0.5) (-0.5 . 0.7) (1.9 . 0.4) (-1.4 . -0.5)) Slur d16_( fis a d' \once \override Beam.positions = #'(4.1 . 4.2) d d' cis' d' \once \override Beam.positions = #'(4.1 . 4.2) e d' cis' d' |
  \once \override Beam.positions = #'(3.3 . 4.3) fis16 a cis' d' \once \override Beam.positions = #'(4.1 . 4.2) fis d' cis' d' \stemUp \once \override Beam.positions = #'(4.1 . 4.1) g d' cis' d') |
  \stemNeutral \once \override Beam.positions = #'(-3.7 . -2.6) \shape #'((0.4 . -0.6) (-0.0 . 0.3) (-5.3 . 2.9) (-0.0 . -0.1)) Slur a16^( cis' e' a' \once \override Beam.positions = #'(-3.2 . -1.9) a a' gis' a' \once \override Beam.positions = #'(-3.1 . -2.0) b a' gis' a' |
  \once \override Beam.positions = #'(-2.5 . -1.7) cis'16 e' g'! b'^\tweak extra-offset #'(-0.1 . -0.9) -4 g' e' g' e' \once \override Beam.positions = #'(3.4 . 2.1) cis' a g e) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 59.74)) \euterpes-bars "8.5 57.48 101.32" \euterpes-places "12.41 16.09 19.64 23.26 28.08 31.63 35.18 39.04 42.66 46.45 49.95 53.56 | 59.89 63.38 67.12 70.79 74.29 78.02 81.7 85.43 88.99 92.6 96.16 99.65"
  \once \override Score.RehearsalMark.extra-offset = #'(3.2 . -0.0) \mark \markup \fontsize #-4.2 \number "5." \repeat volta 2 { \once \override Beam.positions = #'(2.3 . 4.1) \shape #'((0.3 . -1.6) (3.0 . 1.1) (0.9 . -0.3) (-0.0 . -2.1)) Slur d16^( fis a cis' d' fis' a' cis'' d'' fis'' d'' b' |
  a'16 cis'' e'' cis'' \once \override Beam.positions = #'(-1.2 . -3.0) a' g' e' cis' \once \override Beam.positions = #'(3.3 . 2.1) b a g e) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 73.17)) \euterpes-bars "8.62 56.33 102.6" \euterpes-places "12.53 15.6 18.8 23.2 26.27 30.67 33.44 38.02 40.67 45.37 48.5 52.9 | 59.47 62.48 67.12 70.07 74.47 77.6 82.3 85.13 89.59 92.48 95.49 98.57"
  \once \override Score.RehearsalMark.extra-offset = #'(3.0 . 0.1) \mark \markup \fontsize #-4.2 \number "6." \repeat volta 2 { \shape #'((0.4 . -0.3) (3.0 . 0.9) (-2.7 . -1.2) (-0.3 . -0.5)) Slur d16^( fis d f d fis d f d fis d f |
  fis!16 d f d fis d f d \once \override Beam.positions = #'(2.9 . 4.9) fis a cis' d') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 84.50)) \euterpes-bars "53.74 101.32" \euterpes-places "9.46 12.53 15.66 20.42 23.44 28.2 31.27 35.61 38.86 43.38 46.39 50.73 | 56.99 60.19 64.95 67.72 72.78 75.73 80.49 83.5 88.02 91.1 95.79 98.81"
  \once \override Beam.positions = #'(-4.6 . -4.0) \shape #'((0.0 . -0.7) (-0.7 . 2.5) (3.2 . -2.5) (-0.3 . -0.4)) Slur a16^( cis' a c' \once \override Beam.positions = #'(-3.9 . -3.9) a cis' a c' \once \override Beam.positions = #'(-3.9 . -3.9) a cis' a c' |
  \once \override Beam.positions = #'(-3.8 . -3.9) cis'!16 a c' a \once \override Beam.positions = #'(-3.8 . -3.9) cis' a c' a \once \override Beam.positions = #'(-2.8 . -1.6) cis' e' gis' a') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 96.19)) \euterpes-bars "9.04 58.86 101.38" \euterpes-places "12.65 15.66 20.6 25.12 29.7 32.78 37.72 40.49 45.07 47.96 52.66 55.55 | 60.85 65.49 69.53 72.84 76.09 79.35 82.36 85.49 89.05 92 95.19 98.39"
  \once \override Score.RehearsalMark.extra-offset = #'(3.6 . 0.0) \mark \markup \fontsize #-4.2 \number "7." \repeat volta 2 { \shape #'((0.5 . -0.6) (-3.2 . -2.3) (-3.2 . 3.5) (-0.6 . 0.2)) Slur fis'16^( a' f' gis' fis' a' f' gis' fis' a' f' gis' |
  \once \override Beam.positions = #'(-1.9 . -0.7) e'16 g'! bes'^\tweak extra-offset #'(-0.2 . -0.8) -4 g' e' g' e' cis' \stemDown \once \override Beam.positions = #'(-3.2 . -3.2) bes a bes a) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 106.90)) \euterpes-bars "8.98 57.54 102.93" \euterpes-places "12.71 16.15 20.91 24.22 28.44 31.63 36.21 39.28 43.8 47.05 51.27 54.58 | 59.34 62.42 67.24 70.19 74.71 78.02 82.42 85.43 89.77 92.72 96.82 100.07"
  \once \override Score.RehearsalMark.extra-offset = #'(3.4 . 0.0) \mark \markup \fontsize #-4.2 \number "8." \repeat volta 2 { \stemNeutral \once \override Beam.positions = #'(-3.1 . -3.1) \shape #'((0.8 . -0.3) (3.5 . 1.8) (3.3 . -2.0) (-0.2 . -0.3)) Slur d'16^( a c' a \once \override Beam.positions = #'(-3.1 . -3.1) cis' a c' a \once \override Beam.positions = #'(-2.8 . -3.4) cis' e'^\tweak extra-offset #'(-0.3 . -0.1) -4 bes a |
  \once \override Beam.positions = #'(-3.1 . -3.2) d'16 a c' a \once \override Beam.positions = #'(-3.1 . -3.1) cis' a c' a \once \override Beam.positions = #'(-2.8 . -1.1) cis' e' gis' a') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 118.09)) \euterpes-bars "56.33 101.5" \euterpes-places "9.88 13.38 17.17 21.81 25.3 29.04 32.71 36.15 41.09 44.58 49.4 52.96 | 58.38 61.87 65.31 70.07 73.44 77.06 80.79 85.25 88.75 92.36 95.79 99.47"
  \shape #'((0.8 . 0.2) (-2.9 . -3.2) (2.7 . 2.5) (-0.5 . 0.5)) Slur d''16^( fis'' d'' f'' d'' e'' cis'' e'' c'' e'' cis'' e'' |
  d''16 fis''! d'' f'' d'' e'' cis'' bes'^\tweak extra-offset #'(-0.1 . -0.7) -1 g'^\tweak extra-offset #'(-0 . 0.2) -3 e' cis'^\tweak extra-offset #'(-0 . -1.4) -3 bes) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 129.65)) \euterpes-bars "9.34 55.67 101.44" \euterpes-places "12.77 16.03 19.28 22.77 27.23 30.55 33.98 38.26 42.17 46.27 49.28 52.6 | 57.66 60.85 64.35 68.92 72 75.37 78.8 83.75 86.88 91.64 94.83 98.39"
  \once \override Score.RehearsalMark.extra-offset = #'(3.4 . 0.1) \mark \markup \fontsize #-4.2 \number "9." \repeat volta 2 { \once \override Beam.positions = #'(4.2 . 3.0) \shape #'((0.7 . -0.3) (-2.8 . -0.5) (3.4 . 0.5) (-0.1 . -0.4)) Slur d'16^( d fis a \stemUp \once \override Beam.positions = #'(3.8 . 3.7) c' b c' ais \stemNeutral \once \override Beam.positions = #'(-3.2 . -1.3) b dis' fis' b'^\tweak extra-offset #'(-0.2 . 0.4) -4 |
  \once \override Beam.positions = #'(-1.9 . -0.6) e'16 g' b' dis'' e'' dis'' e'' d'' \once \override Beam.positions = #'(-0.2 . -1.9) cis'' bes'^\tweak extra-offset #'(-0 . 0.2) -1 g' e') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 144.11)) \euterpes-bars "9.34 56.81 101.2" \euterpes-places "12.65 16.45 21.09 24.34 27.47 30.73 35.61 38.86 42.05 45.49 50.19 53.44 | 59.53 63.02 67.78 70.91 74.29 77.66 80.85 84.23 88.26 91.7 94.89 98.02"
  \once \override Score.RehearsalMark.extra-offset = #'(3.0 . 0.0) \mark \markup \fontsize #-4.2 \number "10." \repeat volta 2 { \once \override Beam.positions = #'(3.9 . 1.6) \shape #'((0.4 . 0.9) (-3.1 . -1.7) (2.8 . 0.8) (-0.7 . 0.1)) Slur d'16_( d es d es d e d e d f d |
  f16 d fis d fis d g d \once \override Beam.positions = #'(2.9 . 2.9) gis d a_\tweak extra-offset #'(-0.3 . 0.7) -4 d) |
  }
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 15.78)) \euterpes-bars "7.27 55.17 102.03" \euterpes-places "10.75 14.42 17.9 21.45 24.99 29.57 32.99 36.54 40.08 43.75 47.23 51.08 | 57.56 62.32 65.44 69.23 72.83 76.31 79.8 83.4 86.76 92.02 95.5 98.8"
  \once \override Score.RehearsalMark.extra-offset = #'(1.3 . 0.1) \mark \markup \fontsize #-4.2 \number "11." \repeat volta 2 { \shape #'((1.3 . 0.1) (-2.3 . 0.3) (3.3 . 1.4) (-0.1 . -0.0)) Slur d'16^( cis' d' cis' d' c' d' c' d' b d' b |
  d'16 bes d' bes d' a d' a d' gis^\tweak extra-offset #'(-0 . -2.5) -1 d' a^\tweak extra-offset #'(0 . -2.1) -1) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.46)) \euterpes-bars "7.52 57.07 102.21" \euterpes-places "11.06 14.73 18.27 23.16 26.76 31.53 34.77 38.43 43.2 46.56 50.1 53.58 | 59.57 63.05 66.54 70.14 74.97 78.27 81.75 85.17 90.06 93.42 97.03 100.39"
  \once \override Score.RehearsalMark.extra-offset = #'(1.0 . 0.1) \mark \markup \fontsize #-4.2 \number "12." \repeat volta 2 { \once \override Beam.positions = #'(-2.3 . -1.8) \shape #'((0.8 . -0.9) (-2.6 . 0.1) (0.9 . 2.0) (0.0 . -2.0)) Slur d'16^( e' fis' f' e' fis' e' fis' \once \override Beam.positions = #'(-1.0 . -0.0) gis' a' b' cis'' |
  a'16 b' cis'' d'' dis'' e'' cis'' a' \once \override Beam.positions = #'(-1.0 . -2.0) g'! fis' g' e') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 35.43)) \euterpes-bars "7.88 56.4 103.63" \euterpes-places "11.55 15.46 18.88 22.55 26.27 30.06 33.85 37.45 41.36 45.09 49 52.42 | 58.66 62.08 65.87 69.65 73.44 77.05 80.71 84.62 88.29 91.83 95.62 99.29"
  \once \override Score.RehearsalMark.extra-offset = #'(1.4 . 0.0) \mark \markup \fontsize #-4.2 \number "13." \repeat volta 2 { \once \override Beam.positions = #'(-2.2 . -0.2) \shape #'((0.1 . -3.1) (-3.5 . 0.5) (2.6 . 1.9) (-0.9 . -1.4)) Slur d'16^( fis' a' d'' \once \override Beam.positions = #'(-0.0 . -1.2) fis'' d'' a' fis' \once \override Beam.positions = #'(-2.8 . -2.9) d' e' cis' d' |
  \once \override Beam.positions = #'(-3.1 . -1.6) b16 d' fis' b' \once \override Beam.positions = #'(-0.2 . -1.7) d'' b' fis' d' \once \override Beam.positions = #'(-3.7 . -3.7) b cis' a b) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 46.83)) \euterpes-bars "52.55 102.21" \euterpes-places "8.92 12.65 16.25 19.98 23.77 27.19 30.92 34.52 38.25 41.79 45.64 49.25 | 54.93 58.84 62.51 67.58 70.94 76.01 79.55 83.28 87.98 92.81 96.23 100.63"
  \shape #'((1.2 . -1.0) (-2.3 . 3.0) (3.2 . 1.5) (-0.3 . -0.4)) Slur g16^( b d' g' b'^\tweak extra-offset #'(-0 . -0.6) -4 g' d' b \once \override Beam.positions = #'(2.9 . 2.8) g a fis g |
  e16 fis g gis_\tweak extra-offset #'(-0.1 . 0.4) -4 \once \override Beam.positions = #'(3.0 . 3.2) a bes a bes b c' b cis') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 58.98)) \euterpes-bars "8 56.15 103.53" \euterpes-places "11.85 15.76 19.43 23.16 27.01 30.43 33.91 37.76 41.18 45.09 48.64 52.36 | 58.53 62.14 65.74 69.35 73.2 76.74 80.41 83.95 87.56 91.22 94.95 98.74"
  \once \override Score.RehearsalMark.extra-offset = #'(1.9 . 0.0) \mark \markup \fontsize #-4.2 \number "14." \repeat volta 2 { \once \override Beam.positions = #'(4.4 . 3.1) \shape #'((0.2 . -0.4) (-3.2 . 0.6) (3.9 . 0.4) (0.4 . -1.9)) Slur d'16^( d fis a \once \override Beam.positions = #'(-2.2 . -0.5) d' fis' a' d'' \once \override Beam.positions = #'(0.1 . -1.4) fis'' d'' a' fis' |
  \once \override Beam.positions = #'(4.2 . 3.2) d'16 d fis a \once \override Beam.positions = #'(-2.1 . -0.4) d' fis' a' d'' \once \override Beam.positions = #'(-0.0 . -1.2) fis'' d'' a' fis') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 69.44)) \euterpes-bars "54.2 101.97" \euterpes-places "8.92 12.95 16.56 20.35 24.2 28.17 31.83 35.74 39.65 43.32 47.23 50.9 | 56.82 60.55 64.34 68.07 71.79 75.52 79.25 83.4 87.07 90.92 94.4 98.68"
  \once \override Beam.positions = #'(-2.2 . -0.5) \shape #'((0.4 . -3.0) (-3.0 . 1.7) (3.5 . 0.5) (0.1 . -1.2)) Slur d'16^( fis' a' d'' \once \override Beam.positions = #'(0.1 . -1.2) fis'' d'' a' fis' d' a fis a |
  d'16 fis' a' d'' \once \override Beam.positions = #'(0.1 . -1.1) fis'' d'' a' fis' \once \override Beam.positions = #'(4.1 . 2.9) d' a fis a) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 83.10)) \euterpes-bars "8 56.27 103.63" \euterpes-places "12.22 16.8 19.74 23.95 28.35 31.47 36.05 38.92 43.44 46.37 49.43 53.34 | 58.59 62.93 65.87 69.96 74.24 77.11 81.32 84.32 88.53 91.28 95.25 99.23"
  \once \override Score.RehearsalMark.extra-offset = #'(2.2 . 0.0) \mark \markup \fontsize #-4.2 \number "15." \repeat volta 2 { \shape #'((-0.0 . 0.2) (-3.4 . 2.8) (3.3 . -0.3) (-0.3 . 0.4)) Slur d16^\tweak extra-offset #'(0.2 . -0.3) -1^( dis^\tweak extra-offset #'(-0.4 . -0.8) -2 e^\tweak extra-offset #'(-0 . -1.2) -2 f^3 \once \override Beam.positions = #'(2.0 . 3.0) fis_\tweak extra-offset #'(-0.1 . -0.2) -3 g_\tweak extra-offset #'(-0 . 0.3) -4 gis_\tweak extra-offset #'(-0.1 . 0.6) -1 a_\tweak extra-offset #'(0 . 0.8) -1 ais^\tweak extra-offset #'(-0.1 . -1.2) -2 b^\tweak extra-offset #'(-0.2 . -1) -2 c'^\tweak extra-offset #'(-0.2 . -0.2) -3 cis'^\tweak extra-offset #'(0 . -0.2) -3 |
  d'16^\tweak extra-offset #'(-0.1 . -0.3) -4 dis'^1 e'^1 f'^2 fis'^2 g'^3 gis'^3 a'^4 ais'^1 b'^1 c''^2 cis''^\tweak extra-offset #'(-0.1 . -1) -2) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 94.65)) \euterpes-bars "55.6 102.21" \euterpes-places "9.35 12.65 17.35 20.59 25.36 28.35 32.93 37.03 40.26 45.27 48.27 52.79 | 57.86 62.26 66.66 69.78 74.24 77.29 81.87 85.54 88.9 93.18 96.17 100.08"
  \shape #'((0.9 . -0.1) (-2.7 . -0.5) (-3.4 . 1.1) (-0.5 . -0.3)) Slur d''16^\tweak extra-offset #'(-0 . -0.5) -3^( cis''^\tweak extra-offset #'(-0.1 . -0.2) -2 c''^\tweak extra-offset #'(0.1 . -0.2) -2 b'^\tweak extra-offset #'(0 . 0.2) -1 \once \override Beam.positions = #'(-0.1 . -1.0) bes'^\tweak extra-offset #'(0.2 . 0.1) -1 a'^\tweak extra-offset #'(0 . 0.2) -4 gis'^\tweak extra-offset #'(-0 . -0.2) -3 g'^3 fis'^\tweak extra-offset #'(0 . -0.2) -2 f'^2 e'^1 es'^1 |
  % facsimile only: begin
  \once \override Beam.positions = #'(-2.2 . -3.1) d'16^\tweak extra-offset #'(0 . -0.2) -4 cis'!^\tweak extra-offset #'(-0.2 . -0.3) -3 c'^\tweak extra-offset #'(-0.2 . -0.3) -3 b^\tweak extra-offset #'(0.1 . -0.9) -2 \once \override Beam.positions = #'(3.2 . 1.9) bes_\tweak extra-offset #'(-0.1 . 1) -2 a_\tweak extra-offset #'(0 . 0.2) -1 gis_\tweak extra-offset #'(0.1 . -0.5) -1 g_\tweak extra-offset #'(0.1 . -0.6) -4 f_\tweak extra-offset #'(0 . -1) -3 f!_3 e_2 es_2) |
  % facsimile only: end
  %{ optimized only:
  \once \override Beam.positions = #'(-2.2 . -3.1) d'16^\tweak extra-offset #'(0 . -0.2) -4 cis'!^\tweak extra-offset #'(-0.2 . -0.3) -3 c'^\tweak extra-offset #'(-0.2 . -0.3) -3 b^\tweak extra-offset #'(0.1 . -0.9) -2 \once \override Beam.positions = #'(3.2 . 1.9) bes_\tweak extra-offset #'(-0.1 . 1) -2 a_\tweak extra-offset #'(0 . 0.2) -1 gis_\tweak extra-offset #'(0.1 . -0.5) -1 g_\tweak extra-offset #'(0.1 . -0.6) -4 fis_\tweak extra-offset #'(0 . -1) -3 f!_3 e_2 es_2) |
  %}
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 104.96)) \euterpes-bars "8.74 57.49 101.97" \euterpes-places "12.34 17.29 21.87 25.17 29.27 32.44 35.68 39.04 42.04 45.27 50.29 53.46 | 60.92 64.15 67.27 72.65 75.7 78.76 82.12 85.42 88.72 92.2 95.5 98.74"
  \once \override Score.RehearsalMark.extra-offset = #'(2.6 . 1.0) \mark \markup \fontsize #-4.2 \number "16." \repeat volta 2 { \shape #'((0.1 . 0.2) (8.0 . 1.5) (-2.3 . -0.2) (0.2 . -0.6)) Slur d16^( f_\tweak extra-offset #'(-0 . -0.2) -3 gis_\tweak extra-offset #'(-0.1 . 0.2) -4 b_\tweak extra-offset #'(-0.2 . 0.9) -2 d' f' gis'^3 b' d'' b' f'' d'' |
  \once \override Beam.positions = #'(-0.1 . -0.9) fis''!16 d'' a'^\tweak extra-offset #'(-0.1 . -0.3) -4 gis' \once \override Beam.positions = #'(-1.2 . -2.6) a' fis' d' cis' \once \override Beam.positions = #'(4.1 . 3.2) d' a fis a_\tweak extra-offset #'(0 . 0.6) -4) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 115.76)) \euterpes-bars "8.62 56.94 103.26" \euterpes-places "12.34 16.19 19.86 23.71 27.37 31.22 34.83 38.43 42.4 46.07 49.61 53.52 | 59.14 62.63 66.84 70.08 74.05 77.41 81.32 85.11 89.08 92.44 96.23 99.47"
  \once \override Score.RehearsalMark.extra-offset = #'(2.8 . 0.1) \mark \markup \fontsize #-4.2 \number "17." \repeat volta 2 { \once \override Beam.positions = #'(3.1 . 2.8) \shape #'((-0.4 . -0.6) (7.3 . 3.1) (-3.3 . 0.6) (-0.7 . -0.5)) Slur g16_\tweak extra-offset #'(0.2 . 0) -4^( e a_\tweak extra-offset #'(-0 . 0.8) -4 e \once \override Beam.positions = #'(2.9 . 2.8) g e a e \once \override Beam.positions = #'(2.9 . 2.8) g e a e |
  \once \override Beam.positions = #'(2.9 . 2.9) fis16 d a d \once \override Beam.positions = #'(3.0 . 2.9) fis d a d \once \override Beam.positions = #'(-4.6 . -2.7) fis a d' fis') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 128.18)) \euterpes-bars "54.99 101.78" \euterpes-places "9.71 13.5 17.17 21.14 24.93 28.59 32.51 36.11 40.02 43.75 47.6 51.45 | 57.31 60.79 64.58 68.49 72.28 76.07 79.86 83.46 87.43 91.16 95.07 98.68"
  \shape #'((0.8 . -0.2) (-0.3 . -2.6) (-2.6 . 1.9) (0.4 . 0.6)) Slur g'16^( e' a' e' g' e' a' e' g' e' a' e' |
  \once \override Beam.positions = #'(-1.2 . -0.1) fis'16 a' d'' cis'' e'' d'' fis'' d'' a' fis' d' a) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 143.82)) \euterpes-bars "8.98 52.55 94.69 102.4" \euterpes-places "12.71 15.95 20.04 22.79 27.25 29.88 34.22 37.09 41 44.18 47.17 50.35 | 54.5 57.43 61.83 64.95 69.23 72.28 76.07 79.25 83.22 86.03 89.02 92.99 | 98.13 98.48"
  \once \override Score.RehearsalMark.extra-offset = #'(3.0 . 0.1) \mark \markup \fontsize #-4.2 \number "18." \repeat volta 2 { \once \override Beam.positions = #'(2.0 . 0.9) \shape #'((-0.1 . 0.5) (-3.7 . -1.0) (2.5 . -1.0) (-1.0 . 0.2)) Slur fis16_( d es d e d f d \once \override Beam.positions = #'(2.9 . 2.9) fis d a_\tweak extra-offset #'(-0 . 0.5) -4 d |
  \once \override Beam.positions = #'(1.9 . 0.9) fis16 d es d e d f d \once \override Beam.positions = #'(2.8 . 2.8) fis d a d) |
  }
  <d a fis' d''>4 s2 \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
