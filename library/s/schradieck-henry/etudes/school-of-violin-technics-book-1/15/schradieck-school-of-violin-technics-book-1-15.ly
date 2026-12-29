\version "2.26.0"

% Henry Schradieck, The School of Violin Technics, Book I, section XV (G. Schirmer), printed page 24 to 25.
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
  left-margin = 19.75\mm
  right-margin = 15.33\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 0.00\mm
  short-indent = 0\mm
  ragged-right = ##f
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 24
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #0.6 \lower #11.6 \bold \fontsize #1 \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \null
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #10.6 \bold \fontsize #1 \fromproperty #'page:page-number-string \hspace #2.9 } } % printed page number
  oddFooterMarkup = \markup \null
}

\header {
  tagline = ##f
}

\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(46.80 . -13.18) \fontsize #7.3 "XV."
  \translate #'(29.37 . -15.93) \fontsize #0.8 \override #'(line-width . 48.22) \justify-line { "Exercises" "passing" "through" "Five" "Positions." }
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
  \override Score.Clef.space-alist.key-signature = #'(minimum-space . 3.39)
  \override Staff.KeySignature.padding = #-0.09
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 17.64)) \euterpes-bars "54.47 102.23" \euterpes-places "9.4 12.37 15.28 18.01 20.93 23.72 26.57 29.36 32.27 34.82 37.85 40.58 43.37 46.34 49.25 52.22 | 56.95 59.93 62.72 65.51 68.42 71.27 74.06 76.97 79.82 82.61 85.89 88.68 91.41 94.32 96.93 99.78"
  \once \override Staff.TimeSignature.extra-offset = #'(-0.6 . 0) \time 4/4 \key a \major \clef treble \once \override Score.RehearsalMark.extra-offset = #'(1.2 . 1.0) \mark \markup \fontsize #-4.2 \number "1" \repeat volta 2 { \once \override Beam.positions = #'(-0.2 . 0.9) \shape #'((-0.3 . -0.9) (-3.7 . 2.1) (3.4 . -0.5) (-0.1 . 0.1)) Slur a,16-\tweak extra-offset #'(-0.29 . 1.88) ^\markup \bold \fontsize #-1.2 \underline "a"-\tweak extra-offset #'(0.1 . -2.0) ^\markup { \fontsize #-1.2 "IV." }^( b, cis_\tweak extra-offset #'(0 . -0.4) -1 d e_1 fis gis a \once \override Beam.positions = #'(2.9 . 2.9) gis a gis fis \once \override Beam.positions = #'(1.2 . 0.1) e d_\tweak extra-offset #'(0.1 . -0.2) -2 cis b,_\tweak extra-offset #'(0.1 . -0.4) -2 |
  \once \override Beam.positions = #'(-0.1 . 0.9) a,16 b, cis_\tweak extra-offset #'(0 . -0.2) -1 d e_\tweak extra-offset #'(0 . -0.2) -1 fis gis a \once \override Beam.positions = #'(0.2 . 1.0) b,_\tweak extra-offset #'(0.2 . -0.2) -1 cis dis_\tweak extra-offset #'(0 . -0.3) -1 e fis_\tweak extra-offset #'(-0 . -0.2) -1 gis a b) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 30.35)) \euterpes-bars "55.8 101.04" \euterpes-places "9.46 12.49 15.22 18.01 21.84 24.44 28.69 31.66 34.21 37.06 39.91 42.7 45.49 48.34 51.13 53.98 | 57.74 60.41 63.32 66.23 69.09 71.82 74.61 77.4 80.31 83.22 86.01 88.86 91.71 94.56 97.29 99.96"
  \shape #'((-0.4 . -0.6) (-3.9 . 0.2) (0.3 . 1.4) (-0.4 . -1.7)) Slur e16_1-\tweak extra-offset #'(-0.7 . -0.6) ^\markup { \fontsize #-1.2 "III." }^( fis gis_\tweak extra-offset #'(-0.1 . 0.2) -1 a \once \override Beam.positions = #'(-3.1 . -2.0) b^\tweak extra-offset #'(-0.1 . -1.1) -1 cis' dis' e' \once \override Beam.positions = #'(-2.2 . -2.9) dis' e' dis' cis' b a_\tweak extra-offset #'(-0.1 . 0.7) -2 gis fis_\tweak extra-offset #'(0.1 . -0.2) -2 |
  \once \override Beam.positions = #'(3.1 . 3.0) e16 gis_\tweak extra-offset #'(-0 . 0.4) -1 b gis \once \override Beam.positions = #'(4.1 . 2.4) d'! b gis fis_\tweak extra-offset #'(-0 . -0.2) -4 \once \override Beam.positions = #'(1.8 . 1.9) e fis d e \once \override Beam.positions = #'(0.8 . 0.8) cis d b,_\tweak extra-offset #'(0.1 . -0.2) -2 cis) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 41.61)) \euterpes-bars "8.86 56.29 100.92" \euterpes-places "12.68 15.59 18.26 20.99 23.47 26.26 29.05 31.66 34.39 37.12 39.97 42.52 45.19 48.1 50.53 53.13 | 59.26 61.87 64.6 67.27 70.18 72.66 75.52 78 80.85 83.4 86.19 88.86 91.29 94.08 96.87 99.41"
  \once \override Score.RehearsalMark.extra-offset = #'(2.6 . 1.3) \mark \markup \fontsize #-4.2 \number "1" \repeat volta 2 { \once \override Beam.positions = #'(-0.1 . 1.0) \shape #'((-0.1 . 0.4) (4.5 . 1.9) (-4.5 . 1.6) (-0.1 . 0.2)) Slur a,16-\tweak extra-offset #'(-2.06 . 2.19) ^\markup \bold \fontsize #-1.2 \underline "b"-\tweak extra-offset #'(-1.0 . -2.1) ^\markup { \fontsize #-1.2 "IV." }^( b, cis_\tweak extra-offset #'(0.2 . -0) -1 d e_\tweak extra-offset #'(0.2 . -0) -1 fis gis a e fis gis a b^\tweak extra-offset #'(-0.3 . -1.4) -1-\tweak extra-offset #'(-0.6 . -1.6) ^\markup { \fontsize #-1.2 "III." } cis' d' e') |
  \shape #'((0.6 . 2.0) (8.4 . 3.6) (0.4 . -1.1) (-0.8 . -0.4)) Slur a16^\tweak extra-offset #'(-0 . -2) -1^( b cis' d' e' fis' gis' a' e' fis' gis' a' b' cis'' d'' e'') |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 53.55)) \euterpes-bars "9.1 55.68 102.48" \euterpes-places "13.04 15.71 18.5 21.17 23.72 26.45 29.17 31.9 34.57 37.18 39.97 42.64 45.31 47.98 50.59 53.38 | 58.84 61.44 64.11 66.9 69.69 72.18 74.97 77.52 80.43 82.91 85.64 88.25 91.1 93.71 96.44 99.23"
  \once \override Score.RehearsalMark.extra-offset = #'(2.7 . 0.1) \mark \markup \fontsize #-4.2 \number "2." \repeat volta 2 { \shape #'((-0.8 . 0.0) (-4.4 . -0.2) (3.3 . 4.2) (-0.1 . 0.7)) Slur a'16^1^( b' cis''^1 d'' e'' fis'' e'' cis'' d'' e'' d'' b'^\tweak extra-offset #'(-0 . 0.2) -2 cis'' d'' cis'' a' |
  \once \override Beam.positions = #'(-0.2 . -0.9) b'16 cis'' b' gis'^2 \once \override Beam.positions = #'(-0.2 . -1.1) a' b' a' fis' gis' a' gis' e' \once \override Beam.positions = #'(-2.1 . -3.2) d' e' d' b) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 66.55)) \euterpes-bars "54.16 100.98" \euterpes-places "9.7 12.31 15.35 17.95 20.74 23.41 26.51 29.17 31.97 34.76 37.55 40.21 43.19 45.92 48.89 51.44 | 56.29 59.08 61.87 64.66 67.27 70.24 72.91 75.76 78.67 81.34 84.19 87.95 91.1 93.89 96.74 99.59"
  \once \override Beam.positions = #'(-3.7 . -2.6) \shape #'((-0.4 . 0.1) (-3.6 . 2.6) (-3.4 . 0.0) (-0.7 . -0.6)) Slur a16^( b cis' d'^\tweak extra-offset #'(-0.1 . -0.7) -1 e' fis' e' cis'^\tweak extra-offset #'(-0.1 . -0.2) -2 \once \override Beam.positions = #'(-2.2 . -3.0) d' e' d' b cis' d' cis' a^\tweak extra-offset #'(-0 . -1.6) -0 |
  \stemDown \once \override Beam.positions = #'(-3.1 . -4.0) b16^\tweak extra-offset #'(0 . -1.2) -3 cis' b gis \stemNeutral \once \override Beam.positions = #'(3.2 . 3.0) a b a fis_\tweak extra-offset #'(-0 . -0.2) -2 \once \override Beam.positions = #'(2.8 . 4.2) e gis b dis' \once \override Beam.positions = #'(-1.9 . -0.9) e' gis' b'^4 e''^\tweak extra-offset #'(-0.1 . -0.2) -0) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 78.91)) \euterpes-bars "8.55 55.97 100.92" \euterpes-places "13.22 15.77 18.26 20.99 23.17 25.84 28.39 31.12 33.6 36.09 38.82 42.88 46.04 48.58 51.13 53.38 | 60.9 63.38 65.93 68.48 72 74.61 76.91 79.58 81.94 84.67 87.16 89.89 92.26 94.92 97.35 99.72"
  \once \override Score.RehearsalMark.extra-offset = #'(2.3 . 0.0) \mark \markup \fontsize #-4.2 \number "3." \repeat volta 2 { \once \override Beam.positions = #'(-2.2 . -3.8) \shape #'((1.0 . -0.0) (2.6 . 0.0) (-2.0 . -0.4) (-0.7 . -0.3)) Slur a'16^\tweak extra-offset #'(-0.2 . -0) -1^( e' cis' a \once \override Beam.positions = #'(1.2 . 0.7) e cis a,^\tweak extra-offset #'(-0.1 . -0.4) -1 cis \once \override Beam.positions = #'(3.4 . 4.4) e gis b dis' \once \override Beam.positions = #'(-1.9 . -1.0) e' gis' b'^\tweak extra-offset #'(-0.2 . -0) -4 e''^\tweak extra-offset #'(-0 . -0.3) -0) |
  }
  \once \override Score.RehearsalMark.extra-offset = #'(1.0 . 0.1) \mark \markup \fontsize #-4.2 \number "4." \repeat volta 2 { \once \override Beam.positions = #'(1.9 . 3.0) \shape #'((-0.4 . -0.2) (1.2 . 0.4) (-8.0 . 0.8) (-0.7 . -1.3)) Slur a,16^( cis e a cis' e' a'^\tweak extra-offset #'(0 . 0.4) -1 cis'' \once \override Beam.positions = #'(-0.2 . -1.8) e'' cis'' a' e'^\tweak extra-offset #'(-0.1 . 0.3) -0 \once \override Beam.positions = #'(3.9 . 2.4) cis' a e cis) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 90.92)) \euterpes-bars "8.37 54.7 100.73" \euterpes-places "12.86 16.8 19.29 21.59 25.11 27.42 29.66 32.33 34.45 37.06 39.49 41.85 44.46 46.76 49.07 51.68 | 59.62 63.57 67.45 69.87 73.27 75.82 78 80.49 83.04 85.4 88.01 90.31 92.8 95.29 97.53 99.9"
  \once \override Score.RehearsalMark.extra-offset = #'(2.3 . 0.0) \mark \markup \fontsize #-4.2 \number "5." \repeat volta 2 { \once \override Beam.positions = #'(1.9 . 3.2) \shape #'((-0.3 . -0.3) (4.3 . 1.3) (-4.0 . 0.3) (0.2 . -2.0)) Slur a,16^( c e a \once \override Beam.positions = #'(-2.8 . -1.6) c' e' a'^1 c'' \once \override Beam.positions = #'(-0.8 . -2.0) e'' c'' a' e'^0 \once \override Beam.positions = #'(3.8 . 2.4) c' a e c) |
  }
  \once \override Score.RehearsalMark.extra-offset = #'(0.6 . 0.1) \mark \markup \fontsize #-4.2 \number "6." \repeat volta 2 { \once \override Beam.positions = #'(1.9 . 2.9) \shape #'((-0.4 . 0.5) (1.4 . 0.1) (-8.1 . 0.1) (-0.3 . 0.0)) Slur a,16^( c f a \once \override Beam.positions = #'(-2.9 . -1.4) c' f'^\tweak extra-offset #'(-0.2 . 0.2) -1-\tweak extra-offset #'(-0.4 . 0.2) ^\markup { \fontsize #-1.2 "II" } a' c'' \once \override Beam.positions = #'(0.2 . -1.1) f'' c'' a' f' \once \override Beam.positions = #'(3.7 . 2.6) c'_\tweak extra-offset #'(0 . 1.1) -2 a f c_\tweak extra-offset #'(0.2 . -0.3) -3) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 102.57)) \euterpes-bars "9.22 55.36 100.85" \euterpes-places "14.31 16.86 20.56 22.99 26.26 29.11 31.66 34.09 36.09 38.58 41.06 43.37 45.92 48.28 50.83 53.01 | 60.53 63.69 67.27 69.87 72.72 75.52 77.94 80.25 82.61 84.86 87.71 90.19 92.5 94.86 97.11 99.53"
  \once \override Score.RehearsalMark.extra-offset = #'(2.3 . 0.1) \mark \markup \fontsize #-4.2 \number "7." \repeat volta 2 { \shape #'((-1.2 . -0.2) (3.4 . 0.8) (-1.8 . -1.7) (-0.2 . -0.2)) Slur bes,16^( d_\tweak extra-offset #'(-0.1 . -0.2) -4 f bes d' f' bes'^\tweak extra-offset #'(-0.1 . 0.2) -1 d'' \once \override Beam.positions = #'(-0.0 . -1.2) f'' d'' bes' f'^\tweak extra-offset #'(0.2 . 0.4) -1 \once \override Beam.positions = #'(4.2 . 2.7) d' bes f d_\tweak extra-offset #'(-0 . -0.3) -4) |
  }
  \once \override Score.RehearsalMark.extra-offset = #'(0.8 . 0.0) \mark \markup \fontsize #-4.2 \number "8." \repeat volta 2 { \shape #'((-0.6 . 0.1) (1.2 . -1.5) (-7.7 . 1.6) (-0.2 . 0.1)) Slur bes,16^( des f bes des' f' bes'^\tweak extra-offset #'(-0.1 . 0.2) -1 des'' \once \override Beam.positions = #'(0.3 . -1.2) f'' des'' bes' f'^\tweak extra-offset #'(0 . 0.3) -1 \once \override Beam.positions = #'(4.1 . 2.5) des' bes f des) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 115.01)) \euterpes-bars "9.22 56.76 100.98" \euterpes-places "14.74 18.44 22.08 24.32 27.6 29.72 31.78 34.57 37.91 40.27 42.34 44.76 47.07 49.68 51.86 54.04 | 61.81 65.33 68.9 71.21 74.24 76.55 78.97 81.03 83.4 85.64 88.01 90.19 92.62 94.86 97.35 99.59"
  \once \override Score.RehearsalMark.extra-offset = #'(2.6 . -0.2) \mark \markup \fontsize #-4.2 \number "9." \repeat volta 2 { \once \override Beam.positions = #'(1.8 . 3.3) \shape #'((-1.2 . 0.1) (0.6 . -1.9) (-8.4 . -0.1) (-0.9 . 0.2)) Slur bes,16^( des ges bes \once \override Beam.positions = #'(-2.3 . -0.8) des' ges' bes'^\tweak extra-offset #'(0 . 0.2) -1 des'' \once \override Beam.positions = #'(0.0 . -1.2) ges'' des'' bes' ges'^2 \once \override Beam.positions = #'(4.2 . 2.7) des' bes ges des) |
  }
  \once \override Score.RehearsalMark.extra-offset = #'(1.0 . 0.1) \mark \markup \fontsize #-4.2 \number "10." \repeat volta 2 { \once \override Beam.positions = #'(1.8 . 2.8) \shape #'((-0.7 . -0.3) (-2.9 . -1.3) (-10.3 . 2.3) (0.1 . -2.1)) Slur ais,16_1^( cis fis ais \once \override Beam.positions = #'(-2.9 . -1.4) cis' fis'^1-\tweak extra-offset #'(-0.0 . -2.5) ^\markup { \fontsize #-1.2 "II." } ais' cis'' \once \override Beam.positions = #'(-0.1 . -1.2) fis'' cis'' ais' fis' \once \override Beam.positions = #'(3.9 . 2.5) cis'_\tweak extra-offset #'(-0 . 1.9) -2 ais fis cis) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 127.20)) \euterpes-bars "8.55 55.85 100.92" \euterpes-places "12.98 17.17 19.65 22.02 25.78 28.45 30.93 33.54 36.15 38.82 41.31 43.79 46.64 49.01 51.56 54.23 | 58.84 62.53 65.33 67.81 71.09 73.7 76.36 78.79 81.52 84.07 86.49 89.1 91.59 94.14 96.62 99.23"
  \once \override Score.RehearsalMark.extra-offset = #'(2.2 . 0.0) \mark \markup \fontsize #-4.2 \number "11." \repeat volta 2 { \once \override Beam.positions = #'(1.8 . 3.4) \shape #'((-0.2 . -1.0) (4.6 . 1.8) (-5.2 . 0.2) (-0.6 . -2.1)) Slur b,16^( dis fis b dis' fis' b'^\tweak extra-offset #'(0.2 . 0.2) -1 dis'' \once \override Beam.positions = #'(-0.0 . -1.2) fis'' dis'' b' fis'^\tweak extra-offset #'(0.2 . 0.4) -1 \once \override Beam.positions = #'(4.1 . 2.6) dis' b fis dis) |
  }
  \once \override Score.RehearsalMark.extra-offset = #'(0.8 . -0.0) \mark \markup \fontsize #-4.2 \number "12." \repeat volta 2 { \once \override Beam.positions = #'(1.6 . 3.5) \shape #'((-0.1 . 0.4) (4.6 . 1.8) (-2.0 . -0.1) (-0.4 . 0.1)) Slur b,16^( d! fis b d' fis' b'^\tweak extra-offset #'(-0 . 0.4) -1 d'' \once \override Beam.positions = #'(-0.0 . -1.1) fis'' d'' b' fis'^1 \once \override Beam.positions = #'(4.2 . 2.4) d' b fis d) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 140.20)) \euterpes-bars "8.86 57.56 100.98" \euterpes-places "13.34 15.95 19.89 23.84 27.11 29.6 32.45 34.94 37.42 40.09 42.7 45.01 47.92 50.28 53.01 55.62 | 60.23 63.69 66.05 68.72 71.27 73.82 76.49 79.28 81.7 84.13 86.74 89.41 91.95 94.32 97.05 99.59"
  \once \override Score.RehearsalMark.extra-offset = #'(2.1 . -0.0) \mark \markup \fontsize #-4.2 \number "13." \repeat volta 2 { \once \override Beam.positions = #'(1.2 . 2.4) \shape #'((-0.9 . 0.4) (1.8 . -0.2) (1.1 . -0.1) (0.2 . -0.4)) Slur b,16^( d_\tweak extra-offset #'(-0 . -0.2) -4 f gis! \once \override Beam.positions = #'(-3.1 . -1.8) b d' f' gis' b'^\tweak extra-offset #'(-0.1 . 0.4) -1 d'' f'' d'' \once \override Beam.positions = #'(0.3 . -0.8) b' d'' b' gis'^\tweak extra-offset #'(-0.1 . 0.5) -2 |
  f'16 gis'! b' gis' \once \override Beam.positions = #'(-1.1 . -2.2) f' gis' f' d' \once \override Beam.positions = #'(-3.1 . -2.4) b d' f'^\tweak extra-offset #'(-0.1 . 0.4) -4 d' b gis f d) |
  }
  \pageBreak \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 12.44)) \euterpes-bars "7.85 54.99 100.31" \euterpes-places "11.62 14.44 16.89 20.31 23.78 26.12 28.93 31.69 34.14 36.72 39.29 41.93 44.45 47.08 49.72 52.35 | 57.44 60.38 64.81 67.09 69.6 72.3 74.82 77.39 80.09 82.66 85.24 87.93 90.51 92.97 95.42 98.12"
  \once \override Score.RehearsalMark.extra-offset = #'(1.9 . -0.0) \mark \markup \fontsize #-4.2 \number "14." \repeat volta 2 { \shape #'((0.7 . -1.8) (-0.3 . 2.0) (3.5 . 2.0) (0.0 . -0.9)) Slur gis,16^( b, d f \once \override Beam.positions = #'(-4.1 . -2.6) gis b d' f' \once \override Beam.positions = #'(-1.0 . -0.2) gis' b'^\tweak extra-offset #'(0.1 . -1.1) -2 d'' b' \once \override Beam.positions = #'(0.0 . -1.1) d'' b' gis'^\tweak extra-offset #'(0 . 0.2) -4 f' |
  d'16 b^\tweak extra-offset #'(-0.1 . -1.2) -1 f'^\tweak extra-offset #'(0 . 0.2) -4 d' f' d' b gis \once \override Beam.positions = #'(2.2 . 2.1) f d gis f \once \override Beam.positions = #'(2.4 . 0.9) gis f d b,) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.85)) \euterpes-bars "8.15 56.19 100.49" \euterpes-places "11.86 14.38 16.89 20.67 23.3 25.94 28.57 31.21 34.56 37.32 39.77 42.47 44.93 47.5 50.14 52.77 | 58.4 62.6 65.23 67.75 70.74 73.32 75.89 78.17 80.99 83.44 85.84 88.77 90.93 93.57 95.96 98.18"
  \once \override Score.RehearsalMark.extra-offset = #'(2.0 . -0.1) \mark \markup \fontsize #-4.2 \number "15." \repeat volta 2 { \shape #'((1.3 . 0.7) (-2.2 . 1.2) (3.4 . 1.7) (-0.1 . -0.7)) Slur gis,16^( b, d f gis f gis f \once \override Beam.positions = #'(-3.9 . -2.6) gis b d'^\tweak extra-offset #'(-0 . -0.2) -1 f' gis' f' gis' f' |
  \once \override Beam.positions = #'(-1.1 . -3.1) gis'16 f' d' b^\tweak extra-offset #'(0.2 . -1.2) -1 gis f gis f gis f gis f gis f d b,) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 36.98)) \euterpes-bars "8.45 55.71 101.92" \euterpes-places "11.98 14.92 17.61 20.37 23.3 26.06 28.87 31.63 34.26 36.96 39.89 42.47 45.4 48.04 50.8 53.55 | 58.58 61.28 63.91 66.67 69.42 72.12 75.06 77.63 80.45 83.32 86.08 88.77 91.59 94.46 96.98 99.61"
  \once \override Score.RehearsalMark.extra-offset = #'(2.0 . -0.2) \mark \markup \fontsize #-4.2 \number "16." \repeat volta 2 { \once \override Beam.positions = #'(0.0 . 1.1) \shape #'((1.1 . -0.5) (3.7 . 2.3) (3.7 . -0.3) (0.2 . 0.0)) Slur a,16-\tweak extra-offset #'(-0.7 . -0.6) ^\markup { \fontsize #-1.2 "IV." }^( b, cis_\tweak extra-offset #'(0.2 . 0.1) -1 d e_1 fis gis a gis a gis a gis a gis a |
  g16 a g a g a g a fis a fis a fis a fis a) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 48.96)) \euterpes-bars "54.75 100.31" \euterpes-places "10.12 12.82 15.51 18.45 21.32 23.96 26.78 29.59 32.35 35.16 37.74 40.61 43.25 46.18 48.88 51.69 | 57.98 60.8 63.73 66.37 69.13 71.88 74.46 77.15 80.03 82.6 85.54 88.11 90.99 93.15 95.84 98.48"
  \shape #'((0.2 . -0.2) (-3.3 . 0.2) (3.5 . 2.5) (0.1 . -1.3)) Slur f16^( a f a f a f a e a e a e a e a |
  dis16 a dis a dis a dis a \once \override Beam.positions = #'(2.8 . 3.0) e a gis fis \once \override Beam.positions = #'(1.0 . 0.7) e d_4 cis b,) |
  }
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 61.99)) \euterpes-bars "8.33 56.07 101.86" \euterpes-places "12.1 14.92 17.49 20.43 23.12 25.94 28.87 31.45 34.32 37.02 39.89 42.65 45.23 48.04 50.8 53.73 | 58.16 60.86 63.61 66.25 69.19 71.82 74.7 77.45 80.39 83.2 85.84 88.53 91.41 94.22 96.98 99.44"
  \once \override Score.RehearsalMark.extra-offset = #'(1.3 . -0.1) \mark \markup \fontsize #-4.2 \number "17." \repeat volta 2 { \shape #'((0.2 . 0.2) (-3.2 . 0.5) (3.1 . -2.9) (-0.4 . -0.2)) Slur a,16^( cis e_\tweak extra-offset #'(0.1 . -0.2) -4 cis e cis e cis \once \override Beam.positions = #'(1.1 . 0.8) e cis a, cis e cis e cis |
  \once \override Beam.positions = #'(1.8 . 1.8) b,16_\tweak extra-offset #'(0.2 . -0.2) -1 d fis_4 d fis d fis d fis d b, d fis d fis d) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 73.52)) \euterpes-bars "53.91 101.77" \euterpes-places "8.39 11.56 14.32 17.13 20.13 22.76 25.52 28.39 31.15 33.9 36.66 39.47 42.29 44.99 47.92 50.68 | 56.91 59.66 62.42 65.41 68.35 71.1 73.74 76.61 79.19 82.06 84.58 87.63 90.33 93.09 95.78 98.6"
  \once \override Beam.positions = #'(2.1 . 2.0) \shape #'((-0.2 . -0.1) (-3.6 . -0.9) (3.5 . -1.3) (-0.0 . -0.1)) Slur cis16^( e gis_\tweak extra-offset #'(0 . 0.2) -4 e gis e gis e \once \override Beam.positions = #'(2.1 . 1.8) gis e cis e gis e gis e |
  \once \override Beam.positions = #'(2.8 . 2.8) d16_1 fis a_\tweak extra-offset #'(0.2 . 0.8) -4 fis a fis a fis a fis d fis a fis a fis) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 82.70)) \euterpes-bars "53.67 101.95" \euterpes-places "8.63 11.86 14.5 17.55 20.25 22.82 25.82 28.45 31.45 33.96 36.96 39.83 42.29 45.28 47.98 50.8 | 56.25 59.12 61.82 64.87 67.39 70.38 73.14 76.01 78.71 81.64 84.52 87.28 89.85 92.67 95.36 98.48"
  \once \override Beam.positions = #'(3.1 . 3.1) \shape #'((0.4 . -0.0) (-0.4 . 0.4) (2.4 . -2.1) (-1.1 . -0.4)) Slur e16_\tweak extra-offset #'(-0 . -0.2) -1-\tweak extra-offset #'(-0.4 . -0.4) ^\markup { \fontsize #-1.2 "III." }^( gis b_\tweak extra-offset #'(0.1 . 1) -4 gis b gis b gis \once \override Beam.positions = #'(3.1 . 2.8) b gis e gis b gis b gis |
  \once \override Beam.positions = #'(3.8 . 3.8) fis16_1 a cis' a \stemUp \once \override Beam.positions = #'(3.7 . 3.8) cis' a cis' a \stemNeutral \once \override Beam.positions = #'(3.8 . 3.0) cis' a fis a \stemUp \once \override Beam.positions = #'(3.8 . 3.8) cis' a cis' a) |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 95.34)) \euterpes-bars "53.07 101.98" \euterpes-places "8.69 11.5 14.38 17.19 19.83 22.4 25.34 28.21 30.85 33.54 36.48 39.29 41.81 44.63 47.56 50.26 | 55.71 58.34 61.46 64.21 66.91 69.66 72.36 75 77.93 80.57 83.44 86.38 89.13 93.21 95.66 98.42"
  \stemNeutral \once \override Beam.positions = #'(-4.0 . -3.0) \shape #'((0.3 . 1.0) (-3.0 . 1.9) (2.9 . -2.0) (-0.6 . -0.8)) Slur gis16^\tweak extra-offset #'(-0 . -2.2) -1^( b d' b d' b d' b \once \override Beam.positions = #'(-4.2 . -4.2) d' b gis b d' b d' b |
  a16^\tweak extra-offset #'(-0.1 . -2) -1 cis' e' cis' \once \override Beam.positions = #'(-3.1 . -3.0) e' cis' b cis' \stemDown \once \override Beam.positions = #'(-3.8 . -3.7) a gis^\tweak extra-offset #'(-0 . -2.2) -1 a cis' \stemNeutral \once \override Beam.positions = #'(-2.1 . -2.1) e' dis' e' gis') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 105.69)) \euterpes-bars "54.15 101.95" \euterpes-places "8.63 11.44 14.44 17.13 19.89 22.64 25.46 28.33 31.03 33.9 36.54 39.24 42.23 45.11 47.74 50.62 | 56.61 59.48 62.12 65.17 67.87 70.74 73.44 76.43 78.95 81.76 84.52 87.34 90.09 93.03 95.54 98.54"
  \shape #'((0.6 . -0.3) (-2.9 . 0.3) (3.8 . -0.8) (0.3 . 0.0)) Slur a'16^( cis'' e'' cis'' e'' cis'' e'' cis'' e'' cis'' a' cis'' e'' cis'' e'' cis'' |
  \once \override Beam.positions = #'(-0.9 . -0.1) gis'16^\tweak extra-offset #'(0 . 0.4) -1 b'^\tweak extra-offset #'(0 . 0.3) -2 e'' b' e'' b' e'' b' \once \override Beam.positions = #'(-0.8 . -0.8) e'' b' gis' b' e'' b' e'' b') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 117.95)) \euterpes-bars "54.15 101.92" \euterpes-places "8.75 11.62 14.5 17.25 20.07 22.82 25.52 28.39 31.15 33.9 36.66 39.29 42.35 45.23 47.86 50.68 | 56.85 59.6 62.36 65.23 67.99 70.92 73.5 76.55 79.19 81.94 84.7 87.57 90.27 93.03 95.6 98.48"
  \once \override Beam.positions = #'(-1.2 . -0.5) \shape #'((0.4 . 1.3) (-3.0 . 0.6) (0.6 . -1.7) (-0.2 . -0.3)) Slur fis'16^\tweak extra-offset #'(-0.1 . -1) -1^( a'^\tweak extra-offset #'(-0.2 . -0.8) -3 cis'' a' cis'' a' cis'' a' \once \override Beam.positions = #'(-1.2 . -1.1) cis'' a' fis' a' cis'' a' cis'' a' |
  e'16^0 gis'^2 cis'' gis' cis'' gis' cis'' gis' \once \override Beam.positions = #'(-1.8 . -1.8) cis'' gis' e' gis' cis'' gis' cis'' gis') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 129.49)) \euterpes-bars "54.51 102.04" \euterpes-places "8.75 11.74 14.62 17.49 20.25 23 25.88 28.87 31.87 34.56 37.5 40.49 43.01 46.12 48.94 51.57 | 56.79 59.72 62.54 65.47 68.35 71.28 74.16 76.73 79.37 82.36 85.3 88.23 90.81 93.57 96.44 99.14"
  \once \override Beam.positions = #'(-2.1 . -1.0) \shape #'((0.7 . -1.0) (-2.7 . 1.9) (3.5 . -1.3) (0.0 . 0.1)) Slur d'16^\tweak extra-offset #'(-0 . -0.7) -1^( fis' a' fis' a' fis' a' fis' \once \override Beam.positions = #'(-2.1 . -2.1) a' fis' d' fis' a' fis' a' fis' |
  cis'16^\tweak extra-offset #'(-0 . -0.2) -1 e'^2 a' e' a' e' a' e' \once \override Beam.positions = #'(-2.8 . -2.8) a' e' cis' e' a' e' a' e') |
  \break \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 142.29)) \euterpes-bars "50.68 95.28 100.87" \euterpes-places "8.63 11.2 13.72 16.59 19.23 21.92 24.44 27.02 29.77 32.35 35.16 37.86 40.37 43.19 45.76 48.22 | 52.65 55.35 58.22 60.56 64.15 66.91 69.6 72.24 74.82 77.45 80.21 82.6 85.42 88.05 90.69 93.33 | 98.96"
  \shape #'((0.4 . 0.3) (-3.1 . 0.7) (3.5 . -0.2) (0.0 . -0.6)) Slur b16^\tweak extra-offset #'(-0 . -2.1) -1^( d'^\tweak extra-offset #'(-0 . -0.2) -3 fis'^4 d' \once \override Beam.positions = #'(-2.4 . -3.7) fis' d' b a^\tweak extra-offset #'(0.1 . -2.1) -2 \once \override Beam.positions = #'(-4.1 . -3.2) gis^\tweak extra-offset #'(0.2 . -2) -1 b d' b d' b a gis |
  a16^\tweak extra-offset #'(-0.1 . -1.1) -1 cis' e' cis' \once \override Beam.positions = #'(3.8 . 3.8) a cis' a fis_\tweak extra-offset #'(0.3 . -0.3) -3 \once \override Beam.positions = #'(2.8 . 2.9) e a e d \once \override Beam.positions = #'(1.1 . 1.1) cis_3 e cis b,) |
  }
  a,1 \bar "|." |
  }
  \layout { \context { \Score \omit BarNumber } }
}
