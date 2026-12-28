\version "2.26.0"

% euterpes-commands: begin
euterpes-bars =
#(define-void-function (edges) (string?)
   "Euterpes' own: where the bar lines of the line beginning here stand, in staff spaces from its left end. LilyPond does nothing."
   #t)
euterpes-places =
#(define-void-function (places) (string?)
   "Euterpes' own: where the notes of the line beginning here stand, bar by bar, in staff spaces from its left end. LilyPond does nothing."
   #t)
% euterpes-commands: end

% P. Taffanel and Ph. Gaubert, Methode complete de flute, Quatrieme partie: 17 grands exercices journaliers de mecanisme (Leduc, 1923).
% Exercise 2: printed pages 106 to 107. Places are the scan's.
#(set-global-staff-size 25.7)

\paper {
  paper-width = 317.00\mm
  paper-height = 420\mm
  left-margin = 8.00\mm
  right-margin = 8.47\mm
  line-width = 300.53\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 0\mm
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 106
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #0.0 \lower #1.8 \bold \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \raise #1.41 \with-dimensions #'(0 . 0) #'(-1.41 . 0) \fill-line { \line { \hspace #61.71 \bold \fontsize #-2.5 "A. L. 16588" } "" }
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #0.0 \bold \fromproperty #'page:page-number-string \hspace #0.0 } } % printed page number
  oddFooterMarkup = \markup \raise #3.75 \with-dimensions #'(0 . 0) #'(-3.75 . 0) \fill-line { \line { \hspace #62.65 \bold \fontsize #-2.5 "A. L. 16588" } "" }
}

\header {
  tagline = ##f
}

\layout {
  \context {
    \Score
    \omit BarNumber
  }
}

\defineBarLine "||-start" #'("||" "||" "")
barsFirst = \override BreakAlignment.break-align-orders = #(make-vector 3 '(left-edge clef staff-bar key-signature time-signature))
innerEnd = \set stemRightBeamCount = #1
innerStart = \set stemLeftBeamCount = #1
octaveHigher = { \ottava 1 \set Staff.ottavation = "8" }

\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(6.87 . -6.14) \concat { \fontsize #3 "E. J. " \fontsize #5 \bold "2" }
  \translate #'(7.03 . -13.09) \fontsize #0.6 \override #'(line-width . 80.69) \justify-line { "A" "travailler" "successivement" "avec" "chacune" "des" "dix" "articulations" "suivantes:" }
}
\noPageBreak
\score {
  \new Staff \with { \magnifyStaff #0.72 } \fixed c' {
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 19.98))
    \euterpes-bars "23.33 41.55 60.54 78.55 96.01 114.13 132.14 149.61 167.51 182.32"
    \euterpes-places "9.66 11.50 13.45 15.30 17.14 18.99 20.94 22.78 | 27.45 29.40 31.35 33.20 35.04 37.00 39.06 41.01 | 45.78 47.52 49.58 51.42 53.38 55.22 57.17 58.91 | 63.25 65.09 67.05 69.00 70.84 72.80 74.75 76.59 | 80.83 82.99 84.84 86.79 88.85 90.70 92.65 94.39 | 98.83 100.79 102.63 104.48 106.43 108.16 110.12 111.96 | 116.30 118.25 120.32 122.27 124.22 126.07 128.02 129.86 | 134.42 136.26 138.32 140.17 142.12 143.97 145.81 147.65 | 152.54 154.27 156.23 158.18 160.02 161.87 163.93 165.66 | 170.33 172.17 174.24 176.19 177.71 178.90 180.09 181.29"
    \time 4/4 \set Timing.measureLength = #1/2 d16[(-\tweak extra-offset #'(-1.4 . 0.2) ^\markup \bold \fontsize #2 "1" e f g] a[ g f e]) \bar "||" \noBreak
    d16[(-\tweak extra-offset #'(-1.4 . 0.2) ^\markup \bold \fontsize #2 "2" e f g]) a[( g f e]) \bar "||" \noBreak
    d16[-.-\tweak extra-offset #'(-1.4 . 0.2) ^\markup \bold \fontsize #2 "3" e( f g]) a[-. g( f e]) \bar "||" \noBreak
    d16[(-\tweak extra-offset #'(-1.4 . 0.2) ^\markup \bold \fontsize #2 "4" e f) g]-. a[( g f) e]-. \bar "||" \noBreak
    d16[(-\tweak extra-offset #'(-1.4 . 0.2) ^\markup \bold \fontsize #2 "5" e) f-. g]-. a[( g) f-. e]-. \bar "||" \noBreak
    d16[-.-\tweak extra-offset #'(-1.4 . 0.2) ^\markup \bold \fontsize #2 "6" e-. f( g]) a[-. g-. f( e]) \bar "||" \noBreak
    d16[-.-\tweak extra-offset #'(-1.4 . 0.2) ^\markup \bold \fontsize #2 "7" e( f) g]-. a[-. g( f) e]-. \bar "||" \noBreak
    d16[(-\tweak extra-offset #'(-1.4 . 0.2) ^\markup \bold \fontsize #2 "8" e) f( g]) a[( g) f( e]) \bar "||" \noBreak
    d16[-.-\tweak extra-offset #'(-1.4 . 0.2) ^\markup \bold \fontsize #2 "9" e( f) g]( a[) g( f) e]\laissezVibrer \bar "||" \noBreak
    d16[-.-\tweak extra-offset #'(-1.4 . 0.2) ^\markup \bold \fontsize #2 "10" e-. f-. g]-. a[-. g-. f-. e]-. \bar "||"
  }
  \layout { indent = 2.12\mm short-indent = 2.12\mm line-width = 300.53\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 4/2
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 30.91))
    \euterpes-bars "123.03"
    \euterpes-places "12.34 15.78 19.37 22.65 26.32 29.92 33.35 36.87 40.31 43.74 47.34 50.85 54.37 57.88 61.47 64.83 68.43 71.79 75.46 79.05 82.41 85.92 89.60 92.88 96.24 99.75 103.34 106.78 110.37 113.97 117.64 121.15"
    \bar ".|:" \repeat volta 2 {
    d16[ e f \innerEnd g \innerStart a g f e] d[ e f \innerEnd g \innerStart a g f e] d[ e f \innerEnd g \innerStart a g f e] d[ e f \innerEnd g \innerStart a g f e] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 41.88))
    \euterpes-bars "132.56"
    \euterpes-places "7.42 11.48 15.47 19.45 23.36 27.26 31.17 35.07 39.13 43.27 47.26 51.16 55.23 59.21 63.19 67.18 71.08 75.07 79.05 83.11 86.94 91.00 95.14 98.81 102.64 106.86 110.92 114.83 118.81 122.79 126.78 130.68"
    d16[ es f! \innerEnd ges \innerStart as ges f es] d[ es f \innerEnd ges \innerStart as ges f es] d[ es f \innerEnd ges \innerStart as ges f es] d[ es f \innerEnd ges \innerStart as f es d] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 52.71))
    \euterpes-bars "132.56"
    \euterpes-places "7.50 11.40 15.54 19.37 23.36 27.34 31.32 35.07 39.21 43.20 47.18 51.24 55.23 59.05 63.12 67.26 71.08 74.99 78.97 82.96 86.86 90.85 94.99 98.81 102.64 106.86 110.84 114.75 118.81 122.87 126.78 130.68"
    es16[ f ges \innerEnd as \innerStart bes as ges f] es[ f ges \innerEnd as \innerStart bes as ges f] es[ f ges \innerEnd as \innerStart bes as ges f] es[ f ges \innerEnd as \innerStart bes as ges f] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 63.49))
    \euterpes-bars "132.56"
    \euterpes-places "7.42 11.56 15.54 19.45 23.36 27.34 31.17 35.15 39.29 43.35 47.18 51.09 55.23 59.05 63.04 67.10 71.08 75.07 78.89 83.03 86.86 90.85 94.91 98.81 102.64 106.78 110.84 114.75 118.58 122.64 126.78 130.60"
    dis16[ e! fis \innerEnd g! \innerStart a! g fis e] dis[ e fis \innerEnd g \innerStart a g fis e] dis[ e fis \innerEnd g \innerStart a g fis e] dis[ e fis \innerEnd g \innerStart a fis e dis] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 74.45))
    \euterpes-bars "132.56"
    \euterpes-places "7.19 11.48 15.54 19.37 23.20 27.26 31.17 35.07 39.21 43.27 47.18 51.09 55.30 59.05 62.96 67.18 71.16 75.07 78.97 83.03 86.78 90.69 94.91 98.58 102.56 106.78 110.84 114.67 118.58 122.56 126.70 130.60"
    e16[ fis g \innerEnd a \innerStart b a g fis] e[ fis g \innerEnd a \innerStart b a g fis] e[ fis g \innerEnd a \innerStart b a g fis] e[ fis g \innerEnd a \innerStart b a g fis] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 85.43))
    \euterpes-bars "132.56"
    \euterpes-places "7.26 11.48 15.47 19.53 23.28 27.26 31.17 35.15 39.21 42.96 47.10 51.01 55.07 58.90 62.96 67.02 71.00 75.07 78.89 82.96 86.94 90.85 94.91 98.73 102.64 106.78 110.76 114.67 118.65 122.72 126.70 130.68"
    e16[ f! g! \innerEnd as \innerStart bes as g f] e[ f g \innerEnd as \innerStart bes as g f] e[ f g \innerEnd as \innerStart bes as g f] e[ f g \innerEnd as \innerStart bes g f e] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 96.28))
    \euterpes-bars "132.56"
    \euterpes-places "7.26 11.33 15.47 19.29 23.20 27.34 31.17 34.99 39.13 43.12 47.10 51.01 55.07 58.90 62.96 67.10 70.93 74.99 78.82 82.88 86.71 90.77 94.83 98.66 102.41 106.70 110.53 114.59 118.50 122.56 126.46 130.53"
    f16[ g as \innerEnd bes \innerStart c' bes as g] f[ g as \innerEnd bes \innerStart c' bes as g] f[ g as \innerEnd bes \innerStart c' bes as g] f[ g as \innerEnd bes \innerStart c' bes as g] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 107.21))
    \euterpes-bars "132.56"
    \euterpes-places "7.26 11.33 15.39 19.22 23.20 27.26 31.01 34.92 39.06 42.88 46.95 50.93 54.99 58.90 62.80 66.94 70.93 74.91 78.74 82.80 86.78 90.69 94.67 98.50 102.41 106.55 110.61 114.51 118.42 122.56 126.39 130.45"
    eis16[ fis gis \innerEnd a! \innerStart b! a gis fis] eis[ fis gis \innerEnd a \innerStart b a gis fis] eis[ fis gis \innerEnd a \innerStart b a gis fis] eis[ fis gis \innerEnd a \innerStart b gis fis eis] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 118.14))
    \euterpes-bars "132.56"
    \euterpes-places "7.19 11.25 15.23 18.98 22.97 27.11 31.01 34.92 38.82 42.88 46.79 50.85 54.91 58.90 62.72 66.86 70.77 74.68 78.74 82.72 86.71 90.53 94.59 98.50 102.33 106.47 110.45 114.44 118.34 122.40 126.23 130.37"
    fis16[ gis a \innerEnd b \innerStart cis' b a gis] fis[ gis a \innerEnd b \innerStart cis' b a gis] fis[ gis a \innerEnd b \innerStart cis' b a gis] fis[ gis a \innerEnd b \innerStart cis' b a gis] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 129.12))
    \euterpes-bars "132.56"
    \euterpes-places "7.03 11.09 15.08 19.06 22.97 27.11 30.70 34.84 38.90 42.88 46.79 50.70 54.76 58.74 62.57 66.79 70.61 74.83 78.58 82.72 86.71 90.61 94.52 98.50 102.25 106.47 110.37 114.36 118.18 122.32 126.07 130.37"
    fis16[ g! a! \innerEnd bes \innerStart c'! bes a g] fis[ g a \innerEnd bes \innerStart c' bes a g] fis[ g a \innerEnd bes \innerStart c' bes a g] fis[ g a \innerEnd bes \innerStart c' a g fis] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 140.12))
    \euterpes-bars "132.56"
    \euterpes-places "6.87 10.86 15.15 18.98 22.73 26.87 30.70 34.76 38.82 42.73 46.79 50.85 54.68 58.82 62.72 66.79 70.69 74.68 78.58 82.57 86.47 90.45 94.44 98.42 102.17 106.23 110.30 114.28 118.18 122.25 126.31 130.29"
    \stemUp g16[ a bes \innerEnd c' \innerStart d' c' bes a] \stemNeutral \stemUp g[ a bes \innerEnd c' \innerStart d' c' bes a] \stemNeutral \stemUp g[ a bes \innerEnd c' \innerStart d' c' bes a] \stemNeutral \stemUp g[ a bes \innerEnd c' \innerStart d' c' bes a] \stemNeutral |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 151.14))
    \euterpes-bars "132.56"
    \euterpes-places "6.80 11.09 15.23 18.90 22.89 26.95 30.78 34.76 38.82 42.73 46.63 50.62 54.60 58.58 62.57 66.71 70.69 74.60 78.50 82.57 86.39 90.22 94.36 98.34 102.17 106.31 110.30 114.36 118.11 122.17 126.07 130.14"
    fisis16[ gis ais \innerEnd b \innerStart cis' b ais gis] fisis[ gis ais \innerEnd b \innerStart cis' b ais gis] fisis[ gis ais \innerEnd b \innerStart cis' b ais gis] fisis[ gis ais \innerEnd b \innerStart cis' ais gis fisis] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 161.58))
    \euterpes-bars "132.56"
    \euterpes-places "6.95 10.94 15.00 18.98 22.81 26.79 30.70 34.68 38.74 42.73 46.79 50.54 54.60 58.66 62.57 66.55 70.69 74.44 78.43 82.41 86.39 90.22 94.36 98.11 102.02 106.08 110.14 114.12 117.95 122.01 126.07 130.06"
    \stemUp gis16[ ais b \innerEnd cis' \innerStart dis' cis' b ais] \stemNeutral \stemUp gis[ ais b \innerEnd cis' \innerStart dis' cis' b ais] \stemNeutral \stemUp gis[ ais b \innerEnd cis' \innerStart dis' cis' b ais] \stemNeutral \stemUp gis[ ais b \innerEnd cis' \innerStart dis' cis' b ais] \stemNeutral |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 172.48))
    \euterpes-bars "132.56"
    \euterpes-places "6.95 11.01 15.08 18.90 22.73 26.71 30.62 34.60 38.74 42.49 46.63 50.46 54.52 58.51 62.49 66.63 70.61 74.60 78.50 82.41 86.31 90.22 94.36 98.27 102.02 106.16 110.14 114.12 117.95 122.01 125.92 130.06"
    \stemUp gis16[ a! b! \innerEnd c'! \innerStart d'! c' b a] \stemNeutral \stemUp gis[ a b \innerEnd c' \innerStart d' c' b a] \stemNeutral \stemUp gis[ a b \innerEnd c' \innerStart d' c' b a] \stemNeutral \stemUp gis[ a b \innerEnd c' \innerStart d' b a gis] \stemNeutral |
    \pageBreak
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.08) (Y-offset . 4.90))
    \euterpes-bars "132.32"
    \euterpes-places "6.95 10.94 14.76 18.67 22.89 26.64 30.70 34.68 38.67 42.65 46.71 50.62 54.52 58.43 62.49 66.40 70.38 74.52 78.43 82.33 86.16 90.22 94.20 98.27 102.33 106.31 110.22 114.20 118.11 122.17 126.07 130.06"
    a16[ b c' \innerEnd d' \innerStart e' d' c' b] a[ b c' \innerEnd d' \innerStart e' d' c' b] a[ b c' \innerEnd d' \innerStart e' d' c' b] a[ b c' \innerEnd d' \innerStart e' d' c' b] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.08) (Y-offset . 15.97))
    \euterpes-bars "132.32"
    \euterpes-places "6.95 10.94 14.84 18.83 22.81 26.64 30.85 34.76 38.74 42.65 46.79 50.77 54.60 58.51 62.49 66.55 70.54 74.44 78.50 82.57 86.39 90.38 94.36 98.27 102.33 106.23 110.22 114.28 118.26 122.25 126.23 130.06"
    a16[ bes c'! \innerEnd des' \innerStart es' des' c' bes] a[ bes c' \innerEnd des' \innerStart es' des' c' bes] a[ bes c' \innerEnd des' \innerStart es' des' c' bes] a[ bes c' \innerEnd des' \innerStart es' c' bes a] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.08) (Y-offset . 27.14))
    \euterpes-bars "132.32"
    \euterpes-places "7.03 10.94 14.84 18.90 22.73 26.71 30.85 34.76 38.82 42.81 46.79 50.77 54.68 58.74 62.57 66.63 70.61 74.60 78.50 82.41 86.39 90.38 94.36 98.34 102.33 106.31 110.30 114.36 118.26 122.25 126.07 129.98"
    bes16[ c' des' \innerEnd es' \innerStart f' es' des' c'] bes[ c' des' \innerEnd es' \innerStart f' es' des' c'] bes[ c' des' \innerEnd es' \innerStart f' es' des' c'] bes[ c' des' \innerEnd es' \innerStart f' es' des' c'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.08) (Y-offset . 38.11))
    \euterpes-bars "132.32"
    \euterpes-places "7.03 11.01 14.92 18.90 22.89 26.87 30.85 34.76 38.74 42.81 46.79 50.70 54.60 58.51 62.49 66.55 70.54 74.44 78.50 82.49 86.24 90.38 94.28 98.42 102.41 106.31 110.45 114.28 118.11 122.32 126.23 130.06"
    ais16[ b! cis' \innerEnd d'! \innerStart e'! d' cis' b] ais[ b cis' \innerEnd d' \innerStart e' d' cis' b] ais[ b cis' \innerEnd d' \innerStart e' d' cis' b] ais[ b cis' \innerEnd d' \innerStart e' cis' b ais] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.08) (Y-offset . 49.12))
    \euterpes-bars "132.32"
    \euterpes-places "6.95 11.01 14.92 18.98 22.89 26.79 30.70 34.84 38.82 42.73 46.71 50.62 54.60 58.66 62.57 66.47 70.54 74.68 78.50 82.64 86.31 90.45 94.28 98.42 102.25 106.39 110.30 114.20 118.18 122.32 126.23 130.14"
    b16[ cis' d' \innerEnd e' \innerStart fis' e' d' cis'] b[ cis' d' \innerEnd e' \innerStart fis' e' d' cis'] b[ cis' d' \innerEnd e' \innerStart fis' e' d' cis'] b[ cis' d' \innerEnd e' \innerStart fis' e' d' cis'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.08) (Y-offset . 60.19))
    \euterpes-bars "132.32"
    \euterpes-places "7.03 11.09 14.84 18.90 22.81 26.87 30.78 34.84 38.82 42.73 46.63 50.77 54.60 58.74 62.57 66.55 70.46 74.60 78.50 82.57 86.39 90.45 94.44 98.50 102.41 106.47 110.30 114.36 118.03 122.40 126.23 130.21"
    b16[ c'! d'! \innerEnd es' \innerStart f'! es' d' c'] b[ c' d' \innerEnd es' \innerStart f' es' d' c'] b[ c' d' \innerEnd es' \innerStart f' es' d' c'] b[ c' d' \innerEnd es' \innerStart f' d' c' b] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.08) (Y-offset . 71.19))
    \euterpes-bars "132.32"
    \euterpes-places "6.95 11.09 14.92 18.98 22.81 26.87 30.78 34.99 38.74 42.88 46.71 50.77 54.68 58.58 62.57 66.71 70.54 74.52 78.50 82.49 86.47 90.53 94.44 98.42 102.41 106.39 110.37 114.36 118.26 122.32 126.31 130.06"
    c'16[ d' es' \innerEnd f' \innerStart g' f' es' d'] c'[ d' es' \innerEnd f' \innerStart g' f' es' d'] c'[ d' es' \innerEnd f' \innerStart g' f' es' d'] c'[ d' es' \innerEnd f' \innerStart g' f' es' d'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.08) (Y-offset . 82.11))
    \euterpes-bars "132.32"
    \euterpes-places "6.95 10.94 15.00 18.98 22.97 26.79 30.78 34.99 38.67 42.81 46.71 50.70 54.68 58.66 62.57 66.63 70.61 74.60 78.66 82.49 86.55 90.45 94.44 98.42 102.56 106.47 110.37 114.44 118.26 122.32 126.39 129.98"
    bis16[ cis' dis' \innerEnd e'! \innerStart fis' e' dis' cis'] bis[ cis' dis' \innerEnd e' \innerStart fis' e' dis' cis'] bis[ cis' dis' \innerEnd e' \innerStart fis' e' dis' cis'] bis[ cis' dis' \innerEnd e' \innerStart fis' dis' cis' bis] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.08) (Y-offset . 93.07))
    \euterpes-bars "132.32"
    \euterpes-places "6.95 10.94 14.84 18.98 22.97 26.79 30.78 34.84 38.82 42.57 46.71 50.62 54.76 58.66 62.65 66.55 70.61 74.52 78.74 82.57 86.39 90.38 94.52 98.42 102.48 106.31 110.37 114.36 118.42 122.40 126.39 130.06"
    cis'16[ dis' e' \innerEnd fis' \innerStart gis' fis' e' dis'] cis'[ dis' e' \innerEnd fis' \innerStart gis' fis' e' dis'] cis'[ dis' e' \innerEnd fis' \innerStart gis' fis' e' dis'] cis'[ dis' e' \innerEnd fis' \innerStart gis' fis' e' dis'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.08) (Y-offset . 104.10))
    \euterpes-bars "132.32"
    \euterpes-places "6.87 10.62 14.76 18.67 22.57 26.32 30.23 34.14 38.20 41.95 45.77 49.76 53.51 57.57 61.32 65.30 69.44 73.35 77.41 81.24 85.14 89.05 93.27 96.86 101.00 104.83 108.65 112.64 116.54 120.29 124.28 128.18"
    cis'16[ d'! e'! \innerEnd f'! \innerStart g'! f' e' d'] cis'[ d' e' \innerEnd f' \innerStart g' f' e' d'] cis'[ d' e' \innerEnd f' \innerStart g' f' e' d'] cis'[ d' e' \innerEnd f' \innerStart g' e' d' cis'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.08) (Y-offset . 112.26))
    \euterpes-bars "132.32"
    \euterpes-places "6.87 10.86 14.84 18.83 22.57 26.79 30.78 34.92 38.74 42.65 46.63 50.54 54.60 58.66 62.49 66.55 70.61 74.60 78.58 82.49 86.47 90.38 94.44 98.42 102.48 106.47 110.45 114.36 118.26 122.40 126.31 130.37"
    \octaveHigher d''16[ e'' f'' \innerEnd g'' \innerStart a'' g'' f'' e''] d''[ e'' f'' \innerEnd g'' \innerStart a'' g'' f'' e''] d''[ e'' f'' \innerEnd g'' \innerStart a'' g'' f'' e''] d''[ e'' f'' \innerEnd g'' \innerStart a'' g'' f'' e''] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.08) (Y-offset . 122.72))
    \euterpes-bars "132.32"
    \euterpes-places "6.80 10.86 14.92 18.75 22.57 26.64 30.70 34.76 38.67 42.57 46.63 50.54 54.29 58.51 62.41 66.63 70.46 74.52 78.58 82.41 86.24 90.38 94.44 98.42 102.41 106.47 110.30 114.36 118.26 122.40 126.31 130.45"
    d''16[ es'' f''! \innerEnd ges'' \innerStart as'' ges'' f'' es''] d''[ es'' f'' \innerEnd ges'' \innerStart as'' ges'' f'' es''] d''[ es'' f'' \innerEnd ges'' \innerStart as'' ges'' f'' es''] d''[ es'' f'' \innerEnd ges'' \innerStart as'' f'' es'' d''] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.08) (Y-offset . 133.31))
    \euterpes-bars "132.32"
    \euterpes-places "6.95 10.86 14.92 18.67 22.73 26.71 30.70 34.76 38.82 42.65 46.56 50.62 54.60 58.51 62.57 66.55 70.61 74.52 78.58 82.49 86.47 90.38 94.36 98.50 102.48 106.47 110.45 114.28 118.26 122.32 126.31 130.37"
    es''16[ f'' ges'' \innerEnd as'' \innerStart bes'' as'' ges'' f''] es''[ f'' ges'' \innerEnd as'' \innerStart bes'' as'' ges'' f''] es''[ f'' ges'' \innerEnd as'' \innerStart bes'' as'' ges'' f''] es''[ f'' ges'' \innerEnd as'' \innerStart bes'' as'' ges'' f''] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.08) (Y-offset . 145.40))
    \euterpes-bars "132.32"
    \euterpes-places "6.95 10.86 15.00 18.90 22.81 26.79 30.62 34.68 38.74 42.65 46.56 50.54 54.68 58.58 62.65 66.63 70.61 74.52 78.58 82.64 86.63 90.45 94.36 98.50 102.56 106.47 110.45 114.44 118.18 122.32 126.39 130.21"
    dis''16[ e''! fis'' \innerEnd g''! \innerStart a''! g'' fis'' e''] dis''[ e'' fis'' \innerEnd g'' \innerStart a'' g'' fis'' e''] dis''[ e'' fis'' \innerEnd g'' \innerStart a'' g'' fis'' e''] dis''[ e'' fis'' \innerEnd g'' \innerStart a'' fis'' e'' dis''] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.08) (Y-offset . 155.76))
    \euterpes-bars "132.32"
    \euterpes-places "7.03 10.94 15.08 18.90 22.89 26.71 30.93 34.84 38.90 42.88 46.71 50.70 54.84 58.51 62.65 66.71 70.77 74.60 78.58 82.33 86.55 90.30 94.52 98.50 102.56 106.55 110.45 114.28 118.42 122.32 126.46 130.29"
    e''16[ fis'' g'' \innerEnd a'' \innerStart b'' a'' g'' fis''] e''[ fis'' g'' \innerEnd a'' \innerStart b'' a'' g'' fis''] e''[ fis'' g'' \innerEnd a'' \innerStart b'' a'' g'' fis''] e''[ fis'' g'' \innerEnd a'' \innerStart b'' a'' g'' fis''] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.08) (Y-offset . 166.50))
    \euterpes-bars "111.55 131.02"
    \euterpes-places "7.11 10.31 13.59 16.72 20.23 23.43 26.56 30.00 33.28 36.48 39.84 42.96 46.32 49.68 52.88 56.24 59.44 62.65 66.24 69.29 72.57 75.85 79.28 82.57 85.85 89.05 92.41 95.45 98.89 102.17 105.45 108.58 | 114.36 119.43 125.61"
    e''16[ f''! g''! \innerEnd as'' \innerStart bes'' as'' g'' f''] e''[ f'' g'' \innerEnd as'' \innerStart bes'' as'' g'' f''] e''[ f'' g'' \innerEnd as'' \innerStart bes'' as'' g'' f''] e''[ f'' g'' \innerEnd as'' \innerStart bes'' g'' f'' e''] |
    f''4 \ottava 0 r r2 }
  }
  \layout { indent = 22.05\mm short-indent = 0.53\mm line-width = 300.35\mm }
}
