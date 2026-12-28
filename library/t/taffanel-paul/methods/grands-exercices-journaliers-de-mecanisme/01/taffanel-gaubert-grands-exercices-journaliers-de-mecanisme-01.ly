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
% Exercise 1: printed pages 104 to 105. Places are the scan's.
#(set-global-staff-size 25.7)

\paper {
  paper-width = 317.00\mm
  paper-height = 420\mm
  left-margin = 8.00\mm
  right-margin = 9.18\mm
  line-width = 299.82\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 0\mm
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 104
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #0.0 \lower #1.6 \bold \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \raise #3.52 \with-dimensions #'(0 . 0) #'(-3.52 . 0) \fill-line { \line { \hspace #59.21 \bold \fontsize #-2.5 "A. L. 16588" } "" }
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #0.0 \bold \fromproperty #'page:page-number-string \hspace #0.0 } } % printed page number
  oddFooterMarkup = \markup \raise #3.20 \with-dimensions #'(0 . 0) #'(-3.20 . 0) \fill-line { \line { \hspace #61.63 \bold \fontsize #-2.5 "A. L. 16588" } "" }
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
  \translate #'(4.06 . -5.67) \concat { \fontsize #3 "E. J. " \fontsize #5 \bold "1" }
  \translate #'(3.75 . -12.47) \fontsize #0.7 \override #'(line-width . 81.16) \justify-line { "A" "travailler" "successivement" "avec" "chacune" "des" "dix" "articulations" "suivantes:" }
  \translate #'(16.25 . -28.56) \fontsize #-2.8 \bold \italic \override #'(line-width . 15.62) \justify-line { "Reprise" "à" "l’octave" }
}
\noPageBreak
\score {
  \new Staff \with { \magnifyStaff #0.68 } \fixed c' {
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 19.53))
    \euterpes-bars "26.42 43.31 63.18 82.59 101.20 119.35 138.77 156.91 176.33 194.19"
    \euterpes-places "9.42 11.37 14.36 16.31 18.26 20.22 21.94 23.89 | 29.06 31.02 33.08 34.92 36.99 38.83 40.78 42.73 | 47.21 49.28 51.23 53.19 55.14 56.98 58.93 60.88 | 66.28 68.23 70.53 72.37 74.32 76.27 78.23 80.07 | 85.01 87.07 89.37 91.32 93.16 95.00 97.07 99.13 | 103.96 105.91 107.75 109.82 111.77 113.61 115.56 117.40 | 122.57 124.41 126.47 128.20 130.38 132.33 134.40 136.24 | 141.41 143.36 145.43 147.27 149.22 151.17 153.24 155.19 | 160.25 162.20 164.04 166.22 168.06 170.01 171.96 173.92 | 179.09 180.92 182.99 184.83 187.01 188.96 191.03 193.10"
    \time 4/4 \set Timing.measureLength = #1/2 d16[(-\tweak extra-offset #'(-1.4 . 0.2) ^\markup \bold \fontsize #2 "1" e fis g] a[ g fis e]) \bar "||" \noBreak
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
  \layout { indent = -1.41\mm short-indent = -1.41\mm line-width = 298.76\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 4/2
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 30.41))
    \euterpes-bars "123.89"
    \euterpes-places "11.64 15.23 18.75 22.11 25.62 29.06 32.57 36.09 39.76 43.04 46.63 50.15 53.74 57.33 60.77 64.13 68.11 71.24 75.07 78.27 82.02 85.30 89.13 92.56 96.24 99.52 103.27 106.70 110.45 113.97 117.72 120.92"
    \bar ".|:" \repeat volta 2 {
    d16[ e fis \innerEnd g \innerStart a g fis e] d[ e fis \innerEnd g \innerStart a g fis e] d[ e fis \innerEnd g \innerStart a g fis e] d[ e fis \innerEnd g \innerStart a g fis e] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 41.29))
    \euterpes-bars "133.42"
    \euterpes-places "7.11 11.09 14.92 18.90 22.89 26.71 30.62 34.53 38.59 42.57 46.63 50.46 54.52 58.27 62.41 66.40 70.30 74.29 78.43 82.17 86.24 90.06 94.20 98.03 101.86 105.84 109.98 113.81 118.03 121.78 126.00 129.67"
    d16[ es f \innerEnd g \innerStart as g f es] d[ es f \innerEnd g \innerStart as g f es] d[ es f \innerEnd g \innerStart as g f es] d[ es f \innerEnd g \innerStart as f es d] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 52.14))
    \euterpes-bars "133.42"
    \euterpes-places "7.11 11.09 14.84 18.98 22.97 26.71 30.54 34.53 38.51 42.57 46.71 50.46 54.52 58.27 62.41 66.24 70.15 74.29 78.35 82.17 86.24 89.99 94.20 97.95 101.86 105.92 109.90 113.73 117.87 121.70 126.00 129.75"
    es16[ f g \innerEnd as \innerStart bes as g f] es[ f g \innerEnd as \innerStart bes as g f] es[ f g \innerEnd as \innerStart bes as g f] es[ f g \innerEnd as \innerStart bes as g f] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 63.08))
    \euterpes-bars "133.42"
    \euterpes-places "7.11 10.94 14.92 18.90 22.89 26.79 30.54 34.68 38.59 42.57 46.56 50.38 54.44 58.35 62.26 66.24 70.15 74.21 78.27 82.10 86.24 90.14 93.97 97.95 101.78 105.84 109.98 113.81 117.79 121.70 125.76 129.67"
    dis16[ e fis \innerEnd gis \innerStart a gis fis e] dis[ e fis \innerEnd gis \innerStart a gis fis e] dis[ e fis \innerEnd gis \innerStart a gis fis e] dis[ e fis \innerEnd gis \innerStart a fis e dis] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 73.88))
    \euterpes-bars "133.42"
    \euterpes-places "6.95 11.09 14.84 18.90 22.89 26.79 30.46 34.60 38.51 42.57 46.56 50.30 54.37 58.43 62.33 66.32 70.15 74.21 78.27 82.10 86.24 90.06 94.05 97.88 101.86 105.76 109.90 113.81 117.79 121.70 125.76 129.59"
    e16[ fis gis \innerEnd a \innerStart b a gis fis] e[ fis gis \innerEnd a \innerStart b a gis fis] e[ fis gis \innerEnd a \innerStart b a gis fis] e[ fis gis \innerEnd a \innerStart b a gis fis] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 84.65))
    \euterpes-bars "133.42"
    \euterpes-places "6.87 10.86 14.69 18.75 22.73 26.71 30.46 34.60 38.51 42.57 46.48 50.23 54.29 58.19 62.33 66.08 70.22 74.21 78.35 82.10 86.08 89.91 94.13 97.80 101.70 105.69 109.67 113.50 117.72 121.47 125.68 129.59"
    e16[ f! g \innerEnd a \innerStart bes a g f] e[ f g \innerEnd a \innerStart bes a g f] e[ f g \innerEnd a \innerStart bes a g f] e[ f g \innerEnd a \innerStart bes g f e] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 95.58))
    \euterpes-bars "133.34"
    \euterpes-places "6.64 10.70 14.76 18.67 22.65 26.64 30.46 34.53 38.43 42.49 46.40 50.15 54.29 58.19 62.18 66.08 70.07 74.05 78.03 81.94 85.92 89.91 93.97 97.72 101.70 105.76 109.59 113.50 117.64 121.47 125.53 129.51"
    f16[ g a \innerEnd bes \innerStart c' bes a g] f[ g a \innerEnd bes \innerStart c' bes a g] f[ g a \innerEnd bes \innerStart c' bes a g] f[ g a \innerEnd bes \innerStart c' bes a g] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 106.36))
    \euterpes-bars "133.34"
    \euterpes-places "6.64 10.86 14.69 18.67 22.57 26.71 30.54 34.53 38.28 42.49 46.32 50.15 54.21 58.27 62.18 66.08 69.99 73.97 78.03 81.94 85.92 89.83 93.89 97.64 101.62 105.61 109.51 113.50 117.48 121.39 125.45 129.43"
    eis16[ fis gis \innerEnd ais \innerStart b ais gis fis] eis[ fis gis \innerEnd ais \innerStart b ais gis fis] eis[ fis gis \innerEnd ais \innerStart b ais gis fis] eis[ fis gis \innerEnd ais \innerStart b gis fis eis] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 117.27))
    \euterpes-bars "133.10"
    \euterpes-places "6.56 10.78 14.61 18.59 22.57 26.71 30.39 34.45 38.35 42.42 46.32 50.07 54.13 58.12 61.94 66.01 69.91 73.97 77.96 81.78 85.85 89.91 93.81 97.64 101.47 105.53 109.44 113.34 117.33 121.39 125.37 129.28"
    fis16[ gis ais \innerEnd b \innerStart cis' b ais gis] fis[ gis ais \innerEnd b \innerStart cis' b ais gis] fis[ gis ais \innerEnd b \innerStart cis' b ais gis] fis[ gis ais \innerEnd b \innerStart cis' b ais gis] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 128.10))
    \euterpes-bars "133.10"
    \euterpes-places "6.48 10.62 14.45 18.51 22.42 26.56 30.23 34.37 38.04 42.34 46.16 50.07 53.98 58.12 61.94 65.93 69.91 73.89 77.88 81.78 85.77 89.75 93.58 97.48 101.39 105.69 109.36 113.42 117.40 121.31 125.37 129.35"
    fis16[ g a \innerEnd b \innerStart c'! b a g] fis[ g a \innerEnd b \innerStart c' b a g] fis[ g a \innerEnd b \innerStart c' b a g] fis[ g a \innerEnd b \innerStart c' a g fis] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 138.99))
    \euterpes-bars "133.03"
    \euterpes-places "6.41 10.55 14.45 18.51 22.34 26.56 30.23 34.45 38.12 42.26 46.09 49.99 53.98 58.12 61.87 66.01 69.99 73.89 77.88 81.71 85.85 89.75 93.81 97.56 101.39 105.37 109.36 113.34 117.25 121.23 125.29 129.35"
    \stemDown g16[ a b \innerEnd c' \innerStart d' c' b a] \stemNeutral \stemDown g[ a b \innerEnd c' \innerStart d' c' b a] \stemNeutral \stemDown g[ a b \innerEnd c' \innerStart d' c' b a] \stemNeutral \stemDown g[ a b \innerEnd c' \innerStart d' c' b a] \stemNeutral |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 149.88))
    \euterpes-bars "132.95"
    \euterpes-places "6.41 10.55 14.61 18.51 22.42 26.64 30.31 34.53 38.04 42.34 46.16 49.99 53.90 58.12 62.02 65.93 69.91 73.74 77.88 81.71 85.77 89.60 93.74 97.41 101.39 105.37 109.28 113.19 117.09 121.15 125.45 129.28"
    \stemDown g16[ as bes \innerEnd c' \innerStart des' c' bes as] \stemNeutral \stemDown g[ as bes \innerEnd c' \innerStart des' c' bes as] \stemNeutral \stemDown g[ as bes \innerEnd c' \innerStart des' c' bes as] \stemNeutral \stemDown g[ as bes \innerEnd c' \innerStart des' bes as g] \stemNeutral |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 160.70))
    \euterpes-bars "132.87"
    \euterpes-places "6.56 10.62 14.61 18.51 22.42 26.56 30.31 34.45 38.20 42.34 46.16 49.99 53.98 58.19 61.94 65.93 69.83 73.74 77.80 81.63 85.69 89.67 93.50 97.33 101.31 105.37 109.36 113.19 117.17 121.15 125.29 129.20"
    as16[ bes c' \innerEnd des' \innerStart es' des' c' bes] as[ bes c' \innerEnd des' \innerStart es' des' c' bes] as[ bes c' \innerEnd des' \innerStart es' des' c' bes] as[ bes c' \innerEnd des' \innerStart es' des' c' bes] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 171.52))
    \euterpes-bars "132.87"
    \euterpes-places "6.41 10.47 14.37 18.43 22.34 26.56 30.39 34.37 38.12 42.42 46.24 49.99 53.90 58.12 61.94 65.93 69.83 73.74 77.88 81.55 85.77 89.60 93.58 97.41 101.39 105.37 109.28 113.26 117.09 121.15 125.21 129.20"
    \stemDown gis16[ a b \innerEnd cis' \innerStart d'! cis' b a] \stemNeutral \stemDown gis[ a b \innerEnd cis' \innerStart d' cis' b a] \stemNeutral \stemDown gis[ a b \innerEnd cis' \innerStart d' cis' b a] \stemNeutral \stemDown gis[ a b \innerEnd cis' \innerStart d' b a gis] \stemNeutral |
    \pageBreak
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.66) (Y-offset . 4.95))
    \euterpes-bars "131.85"
    \euterpes-places "7.03 11.01 15.15 19.06 22.97 27.03 30.85 34.76 38.67 42.65 46.71 50.54 54.52 58.51 62.41 66.32 70.46 74.36 78.35 82.25 86.31 90.22 94.28 98.19 102.25 106.23 110.22 114.04 118.18 122.01 126.00 129.98"
    a16[ b cis' \innerEnd d' \innerStart e' d' cis' b] a[ b cis' \innerEnd d' \innerStart e' d' cis' b] a[ b cis' \innerEnd d' \innerStart e' d' cis' b] a[ b cis' \innerEnd d' \innerStart e' d' cis' b] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.66) (Y-offset . 15.97))
    \euterpes-bars "131.85"
    \euterpes-places "7.11 11.01 15.08 18.98 22.97 26.95 30.85 34.68 38.74 42.81 46.71 50.70 54.60 58.58 62.41 66.40 70.46 74.29 78.35 82.17 86.31 90.14 94.13 98.03 102.17 106.16 110.06 113.89 117.95 121.93 126.00 129.90"
    a16[ bes c'! \innerEnd d' \innerStart es' d' c' bes] a[ bes c' \innerEnd d' \innerStart es' d' c' bes] a[ bes c' \innerEnd d' \innerStart es' d' c' bes] a[ bes c' \innerEnd d' \innerStart es' c' bes a] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.66) (Y-offset . 27.29))
    \euterpes-bars "131.85"
    \euterpes-places "6.95 11.09 14.92 19.06 22.97 26.95 30.85 34.84 38.67 42.73 46.63 50.70 54.60 58.51 62.26 66.47 70.54 74.36 78.35 82.25 86.24 90.14 94.13 98.11 102.17 106.08 109.98 113.97 118.03 121.93 125.84 129.90"
    bes16[ c' d' \innerEnd es' \innerStart f' es' d' c'] bes[ c' d' \innerEnd es' \innerStart f' es' d' c'] bes[ c' d' \innerEnd es' \innerStart f' es' d' c'] bes[ c' d' \innerEnd es' \innerStart f' es' d' c'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.66) (Y-offset . 38.27))
    \euterpes-bars "131.85"
    \euterpes-places "6.95 11.01 14.92 19.06 22.89 26.95 30.85 34.76 38.67 42.65 46.71 50.62 54.52 58.51 62.33 66.40 70.54 74.36 78.19 82.25 86.16 90.14 94.05 98.03 102.09 105.92 109.98 113.81 117.95 121.86 125.76 129.75"
    ais16[ b cis' \innerEnd dis' \innerStart e' dis' cis' b] ais[ b cis' \innerEnd dis' \innerStart e' dis' cis' b] ais[ b cis' \innerEnd dis' \innerStart e' dis' cis' b] ais[ b cis' \innerEnd dis' \innerStart e' cis' b ais] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.66) (Y-offset . 49.42))
    \euterpes-bars "131.85"
    \euterpes-places "6.80 11.09 14.76 18.98 22.89 26.79 30.70 34.68 38.67 42.73 46.40 50.54 54.37 58.43 62.26 66.40 70.30 74.29 78.11 82.17 86.08 90.06 93.89 97.95 102.02 106.08 109.90 113.81 117.72 121.78 125.61 129.75"
    b16[ cis' dis' \innerEnd e' \innerStart fis' e' dis' cis'] b[ cis' dis' \innerEnd e' \innerStart fis' e' dis' cis'] b[ cis' dis' \innerEnd e' \innerStart fis' e' dis' cis'] b[ cis' dis' \innerEnd e' \innerStart fis' e' dis' cis'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.66) (Y-offset . 60.51))
    \euterpes-bars "131.85"
    \euterpes-places "6.87 11.09 14.84 18.90 22.81 26.87 30.62 34.68 38.59 42.65 46.48 50.46 54.44 58.51 62.26 66.32 70.22 74.29 78.11 82.10 86.08 89.99 94.05 98.11 102.02 106.00 109.83 113.73 117.72 121.70 125.53 129.67"
    b16[ c'! d'! \innerEnd e' \innerStart f'! e' d' c'] b[ c' d' \innerEnd e' \innerStart f' e' d' c'] b[ c' d' \innerEnd e' \innerStart f' e' d' c'] b[ c' d' \innerEnd e' \innerStart f' d' c' b] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.66) (Y-offset . 71.62))
    \euterpes-bars "131.85"
    \euterpes-places "6.80 10.94 14.84 18.98 22.89 26.87 30.78 34.60 38.59 42.73 46.48 50.70 54.44 58.35 62.26 66.32 70.30 74.29 78.19 82.10 86.16 90.06 93.89 97.72 101.86 106.00 109.75 113.73 117.72 121.70 125.45 129.67"
    c'16[ d' e' \innerEnd f' \innerStart g' f' e' d'] c'[ d' e' \innerEnd f' \innerStart g' f' e' d'] c'[ d' e' \innerEnd f' \innerStart g' f' e' d'] c'[ d' e' \innerEnd f' \innerStart g' f' e' d'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.66) (Y-offset . 82.35))
    \euterpes-bars "131.85"
    \euterpes-places "6.87 11.01 14.84 18.98 22.73 26.87 30.78 34.68 38.59 42.65 46.48 50.46 54.44 58.35 62.18 66.24 70.22 74.21 78.11 82.02 86.08 89.91 93.97 97.88 101.86 105.76 109.75 113.73 117.72 121.62 125.45 129.59"
    c'16[ des' es' \innerEnd f' \innerStart ges' f' es' des'] c'[ des' es' \innerEnd f' \innerStart ges' f' es' des'] c'[ des' es' \innerEnd f' \innerStart ges' f' es' des'] c'[ des' es' \innerEnd f' \innerStart ges' es' des' c'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.66) (Y-offset . 92.97))
    \euterpes-bars "131.85"
    \euterpes-places "6.80 11.01 14.84 18.90 22.73 26.79 30.70 34.60 38.51 42.65 46.48 50.38 54.21 58.35 62.18 66.24 70.15 74.21 78.11 82.02 85.85 89.83 93.81 97.72 101.86 105.84 109.75 113.65 117.40 121.54 125.45 129.51"
    des'16[ es' f' \innerEnd ges' \innerStart as' ges' f' es'] des'[ es' f' \innerEnd ges' \innerStart as' ges' f' es'] des'[ es' f' \innerEnd ges' \innerStart as' ges' f' es'] des'[ es' f' \innerEnd ges' \innerStart as' ges' f' es'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.66) (Y-offset . 104.87))
    \euterpes-bars "131.85"
    \euterpes-places "6.80 10.94 14.53 18.83 22.50 26.32 30.23 34.29 38.12 42.10 46.01 50.07 53.90 57.88 61.71 65.77 69.52 73.58 77.33 81.32 85.30 89.28 93.03 96.86 100.77 104.67 108.73 112.64 116.62 120.29 124.20 128.11"
    cis'16[ d'! e'! \innerEnd fis' \innerStart g'! fis' e' d'] cis'[ d' e' \innerEnd fis' \innerStart g' fis' e' d'] cis'[ d' e' \innerEnd fis' \innerStart g' fis' e' d'] cis'[ d' e' \innerEnd fis' \innerStart g' e' d' cis'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.66) (Y-offset . 113.18))
    \euterpes-bars "131.85"
    \euterpes-places "6.64 10.86 14.76 18.83 22.42 26.71 30.46 34.45 38.28 42.49 46.24 50.38 54.21 58.19 61.94 65.93 69.75 73.97 77.72 81.78 85.77 89.83 93.66 97.48 101.62 105.53 109.44 113.42 117.25 121.23 125.29 129.28"
    \octaveHigher d''16[ e'' fis'' \innerEnd g'' \innerStart a'' g'' fis'' e''] d''[ e'' fis'' \innerEnd g'' \innerStart a'' g'' fis'' e''] d''[ e'' fis'' \innerEnd g'' \innerStart a'' g'' fis'' e''] d''[ e'' fis'' \innerEnd g'' \innerStart a'' g'' fis'' e''] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.66) (Y-offset . 123.78))
    \euterpes-bars "131.85"
    \euterpes-places "6.64 10.86 14.84 18.67 22.34 26.40 30.23 34.29 38.20 42.42 46.16 50.23 54.05 58.19 61.79 65.93 69.83 73.89 77.80 81.78 85.61 89.75 93.50 97.33 101.47 105.37 109.20 113.26 117.01 121.15 125.06 128.96"
    d''!16[ es'' f''! \innerEnd g'' \innerStart as'' g'' f'' es''] d''[ es'' f'' \innerEnd g'' \innerStart as'' g'' f'' es''] d''[ es'' f'' \innerEnd g'' \innerStart as'' g'' f'' es''] d''[ es'' f'' \innerEnd g'' \innerStart as'' f'' es'' d''] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.66) (Y-offset . 134.37))
    \euterpes-bars "131.85"
    \euterpes-places "6.64 10.62 14.53 18.67 22.34 26.40 30.23 34.14 38.20 42.34 46.24 50.15 53.98 58.12 61.71 65.85 69.75 73.74 77.72 81.63 85.46 89.52 93.34 97.41 101.47 105.30 109.20 113.11 117.01 121.07 125.06 128.96"
    es''16[ f'' g'' \innerEnd as'' \innerStart bes'' as'' g'' f''] es''[ f'' g'' \innerEnd as'' \innerStart bes'' as'' g'' f''] es''[ f'' g'' \innerEnd as'' \innerStart bes'' as'' g'' f''] es''[ f'' g'' \innerEnd as'' \innerStart bes'' as'' g'' f''] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.66) (Y-offset . 146.47))
    \euterpes-bars "131.85"
    \euterpes-places "6.64 10.86 14.76 18.59 22.34 26.48 30.23 34.21 38.28 42.34 46.24 50.15 53.90 57.96 61.79 65.85 69.75 73.66 77.72 81.71 85.38 89.52 93.27 97.41 101.39 105.14 108.97 113.11 117.01 120.92 124.75 128.81"
    dis''16[ e''! fis'' \innerEnd gis'' \innerStart a'' gis'' fis'' e''] dis''[ e'' fis'' \innerEnd gis'' \innerStart a'' gis'' fis'' e''] dis''[ e'' fis'' \innerEnd gis'' \innerStart a'' gis'' fis'' e''] dis''[ e'' fis'' \innerEnd gis'' \innerStart a'' fis'' e'' dis''] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.66) (Y-offset . 156.99))
    \euterpes-bars "131.85"
    \euterpes-places "6.72 10.78 14.69 18.59 22.50 26.32 30.23 34.14 38.28 42.18 46.16 49.91 53.98 57.88 61.71 65.77 69.68 73.66 77.64 81.47 85.53 89.28 93.19 97.17 101.31 105.22 109.12 112.87 116.93 120.76 124.75 128.73"
    e''16[ fis'' gis'' \innerEnd a'' \innerStart b'' a'' gis'' fis''] e''[ fis'' gis'' \innerEnd a'' \innerStart b'' a'' gis'' fis''] e''[ fis'' gis'' \innerEnd a'' \innerStart b'' a'' gis'' fis''] e''[ fis'' gis'' \innerEnd a'' \innerStart b'' a'' gis'' fis''] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.66) (Y-offset . 167.77))
    \euterpes-bars "106.16 130.55"
    \euterpes-places "6.41 9.61 12.89 15.47 18.83 21.87 25.15 28.28 31.48 34.60 37.73 40.85 43.82 47.10 50.15 53.35 56.48 59.60 62.65 65.85 68.90 71.94 75.30 78.43 81.71 84.75 87.88 90.85 93.97 97.09 100.30 103.34 | 109.59 115.80 122.25"
    e''16[ f''! g''! \innerEnd a'' \innerStart bes'' a'' g'' f''] e''[ f'' g'' \innerEnd a'' \innerStart bes'' a'' g'' f''] e''[ f'' g'' \innerEnd a'' \innerStart bes'' a'' g'' f''] e''[ f'' g'' \innerEnd a'' \innerStart bes'' g'' f'' e''] |
    f''4 \ottava 0 r r2 }
  }
  \layout { indent = 17.11\mm short-indent = -4.41\mm line-width = 299.82\mm }
}
