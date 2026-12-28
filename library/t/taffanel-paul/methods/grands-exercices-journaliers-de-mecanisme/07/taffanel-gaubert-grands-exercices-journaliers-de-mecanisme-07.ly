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
% Exercise 7: printed pages 117. Places are the scan's.
#(set-global-staff-size 25.7)

\paper {
  paper-width = 317.00\mm
  paper-height = 420\mm
  left-margin = 8.00\mm
  right-margin = 12.00\mm
  line-width = 297.00\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 0\mm
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 117
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \bold \fromproperty #'page:page-number-string "" } % printed page number
  evenFooterMarkup = \markup \raise #8.44 \with-dimensions #'(0 . 0) #'(-8.44 . 0) \fill-line { \line { \hspace #60.46 \bold \fontsize #-2.5 "A. L. 16588" } "" }
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #8.7 \bold \fromproperty #'page:page-number-string \hspace #5.0 } } % printed page number
  oddFooterMarkup = \markup \raise #8.44 \with-dimensions #'(0 . 0) #'(-8.44 . 0) \fill-line { \line { \hspace #60.46 \bold \fontsize #-2.5 "A. L. 16588" } "" }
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

\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(7.81 . -9.11) \concat { \fontsize #3 "E. J. " \fontsize #5 \bold "7" }
  \translate #'(7.50 . -15.20) \fontsize #0.4 \override #'(line-width . 74.60) \justify-line { "A" "travailler" "successivement" "avec" "chacune" "des" "articulations" "suivantes:" }
  \translate #'(7.66 . -29.81) \fontsize #0.6 \override #'(line-width . 119.75) \justify-line { "Lorsque" "l’élève" "aura" "suffisamment" "travaillé" "cet" "Exercice" "comme" "il" "est" "dit" "ci-dessus," "il" "le" "travaillera" "à" "l’octave" }
  \translate #'(3.28 . -32.78) \fontsize #0.3 \override #'(line-width . 44.84) \justify-line { "supérieure," "et" "dans" "les" "mêmes" "conditions." }
  \translate #'(6.25 . -133.39) \fontsize #0.5 \override #'(line-width . 92.56) \justify-line { "Travailler" "l’Exercice" "ci-dessus" "en" "y" "ajoutant" "successivement" "les" "altérations" "suivantes:" }
  \translate #'(7.50 . -147.29) \fontsize #-0.0 "Exemples"
  \translate #'(6.41 . -170.25) \fontsize #-0.3 \italic \override #'(line-width . 101.31) \justify-line { "N.B." "—" "Arrivé" "à" "cet" "endroit" "de" "la" "Méthode," "l’élève" "travaillera" "utilement" "les" "études" "de" "mécanisme" "des" }
  \translate #'(108.97 . -170.72) \fontsize #-1.9 \bold \italic "“EXERCICES"
  \translate #'(4.53 . -173.38) \fontsize #-2.6 \bold \italic \override #'(line-width . 29.21) \justify-line { "TECHNIQUES" "POUR" "LA" "FLÛTE”" }
  \translate #'(35.15 . -173.38) \fontsize #-0.9 \italic "de"
  \translate #'(38.74 . -173.38) \fontsize #-2.2 \bold \override #'(line-width . 14.84) \justify-line { "Marcel" "MOYSE." }
  \translate #'(55.46 . -153.54) \fontsize #0.4 \italic "etc…"
  \translate #'(118.18 . -154.01) \fontsize #0.1 \italic "etc…"
  \translate #'(55.77 . -162.99) \fontsize #0.1 \italic "etc…"
  \translate #'(118.18 . -163.46) \fontsize #-0.2 \italic "etc…"
}
\noPageBreak
\score {
  \new Staff \with { \omit StaffSymbol \omit Clef \hide NoteHead \magnifyStaff #0.7 } \fixed c' {
    \override Beam.positions = #'(2 . 2) \override Script.extra-offset = #'(0.6 . 0) \override Slur.extra-offset = #'(0.6 . 0.5)
    \stemUp \slurDown \bar "||-start"
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 20.54))
    \euterpes-bars "20.31 37.49 54.90 72.20 89.38 106.35 123.98 141.38 158.35 175.53"
    \euterpes-places "4.65 6.40 8.40 10.34 12.46 14.15 16.00 17.93 | 22.06 23.81 25.81 27.75 29.76 31.60 33.40 35.34 | 39.24 41.00 42.99 44.94 46.94 48.79 50.58 52.52 | 56.65 58.40 60.40 62.34 64.35 66.20 68.19 70.04 | 73.84 75.78 77.60 79.53 81.65 83.39 85.40 87.34 | 91.02 92.86 94.66 96.60 98.61 100.47 102.33 104.19 | 108.10 109.85 111.83 113.67 115.79 117.64 119.43 121.37 | 125.73 127.47 129.26 131.19 133.31 135.09 137.24 139.01 | 143.02 144.86 146.66 148.60 150.61 152.45 154.44 156.19 | 160.32 162.07 164.04 165.90 167.91 169.77 171.65 173.49"
    \once \override Staff.TimeSignature.extra-offset = #'(-1 . 0) \time 4/4 \set Timing.measureLength = #1/2 e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "1" e e e] e[ e e e]) \bar "||" \noBreak
    e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "2" e e e]) e[( e e e]) \bar "||" \noBreak
    e16[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "3" e( e e]) e[-. e( e e]) \bar "||" \noBreak
    e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "4" e e) e]-. e[( e e) e]-. \bar "||" \noBreak
    e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "5" e) e-. e]-. e[( e) e-. e]-. \bar "||" \noBreak
    e16[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "6" e-. e( e]) e[-. e-. e( e]) \bar "||" \noBreak
    e16[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "7" e( e) e]-. e[-. e( e) e]-. \bar "||" \noBreak
    e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "8" e) e( e]) e[( e) e( e]) \bar "||" \noBreak
    e16[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "9" e( e) e]( e[) e( e) e]\laissezVibrer \bar "||" \noBreak
    e16[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "10" e-. e-. e]-. e[-. e-. e-. e]-. \bar "||"
  }
  \layout { indent = 7.76\mm short-indent = 7.76\mm line-width = 289.10\mm \context { \Score \barsFirst } }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 4/4
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 39.25))
    \euterpes-bars "60.69 113.65"
    \euterpes-places "10.47 13.59 16.87 20.00 23.28 26.32 29.45 32.65 35.78 39.06 42.10 45.23 48.43 51.55 54.84 58.04 | 63.51 66.63 69.91 73.04 76.00 79.36 82.41 85.61 88.89 91.86 95.06 98.34 101.47 104.51 107.80 110.92"
    \repeat volta 2 { e'16[ d' c' d'] e'[ d' c' d'] e'[ d' c' d'] e'[ d' c' e'] |
    f'[ e' d' e'] f'[ e' d' e'] f'[ e' d' e'] f'[ e' d' f'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 49.28))
    \euterpes-bars "43.67 82.80 121.77"
    \euterpes-places "7.66 9.92 12.19 14.45 16.87 19.06 21.25 23.51 25.78 28.04 30.62 32.73 34.92 37.03 39.37 41.56 | 46.01 48.20 50.62 53.12 55.30 57.57 59.83 62.26 64.52 66.63 69.05 71.32 73.50 75.85 78.35 80.53 | 85.30 87.64 90.06 92.25 94.59 96.70 99.20 101.39 103.73 105.76 108.42 110.45 112.72 114.98 117.40 119.67"
    g'16[ f' e' f'] g'[ f' e' f'] g'[ f' e' f'] g'[ f' e' g'] |
    a'[ g' f' g'] a'[ g' f' g'] a'[ g' f' g'] a'[ g' f' a'] |
    b'[ a' g' a'] b'[ a' g' a'] b'[ a' g' a'] b'[ a' g' f'] }
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 59.61))
    \euterpes-bars "44.84 84.05 123.26"
    \euterpes-places "8.51 10.78 13.04 15.47 17.73 19.68 22.11 24.29 26.64 28.75 31.17 33.35 35.85 37.81 40.38 42.65 | 47.34 49.60 52.02 54.37 56.71 58.74 61.24 63.43 65.85 67.96 70.46 72.64 75.07 77.18 79.68 81.94 | 86.63 88.81 91.24 93.50 96.00 97.95 100.38 102.64 104.98 107.25 109.59 111.94 114.20 116.31 118.73 121.00"
    \repeat volta 2 { e'16[ c' d' b] e'[ c' d' b] e'[ c' d' b] e'[ c' d' e'] |
    f'[ d' e' c'] f'[ d' e' c'] f'[ d' e' c'] f'[ d' e' f'] |
    g'[ e' f' d'] g'[ e' f' d'] g'[ e' f' d'] g'[ e' f' g'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 69.48))
    \euterpes-bars "43.59 82.56 122.87"
    \euterpes-places "7.26 9.53 12.03 14.14 16.40 18.67 21.09 23.36 25.46 27.81 30.31 32.57 34.76 37.03 39.37 41.71 | 46.01 48.27 50.54 52.96 55.07 57.41 59.68 62.18 64.36 66.47 68.82 71.24 73.43 75.69 78.03 80.22 | 86.78 89.20 91.47 93.74 96.00 98.34 100.53 102.72 105.06 107.48 109.67 111.86 114.20 116.39 118.73 121.00"
    a'16[ f' g' e'] a'[ f' g' e'] a'[ f' g' e'] a'[ f' g' a'] |
    b'[ g' a' f'] b'[ g' a' f'] b'[ g' a' f'] b'[ g' a' f'] }
    \repeat volta 2 { c'[ e' b d'] c'[ e' b d'] c'[ e' b d'] c'[ d' e' c'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 79.89))
    \euterpes-bars "43.82 83.27 122.72"
    \euterpes-places "7.42 9.84 12.11 14.45 16.79 19.22 21.40 23.51 25.70 28.12 30.54 32.65 34.99 37.26 39.53 41.63 | 46.71 48.98 51.32 53.51 56.01 58.27 60.62 62.88 65.30 67.49 69.75 72.02 74.44 76.55 78.82 80.85 | 85.92 88.35 90.77 92.88 95.14 97.64 99.75 102.02 104.20 106.62 108.89 111.23 113.42 115.69 117.79 120.14"
    d'16[ f' c' e'] d'[ f' c' e'] d'[ f' c' e'] d'[ e' f' d'] |
    e'[ g' d' f'] e'[ g' d' f'] e'[ g' d' f'] e'[ f' g' e'] |
    f'[ a' e' g'] f'[ a' e' g'] f'[ a' e' g'] f'[ g' a' f'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 89.72))
    \euterpes-bars "42.80 84.21 122.64"
    \euterpes-places "7.50 9.76 11.80 13.98 16.40 18.83 20.93 22.97 25.46 27.89 29.92 32.18 34.76 36.71 39.06 41.24 | 47.88 49.99 52.34 54.52 56.94 59.13 61.55 63.74 66.16 68.19 70.77 73.04 75.30 77.49 79.83 82.17 | 86.63 88.81 91.24 93.42 95.69 98.11 100.38 102.64 104.91 107.09 109.36 111.70 113.81 116.15 118.42 120.76"
    g'16[ b' f' a'] g'[ b' f' a'] g'[ b' f' a'] g'[ f' e' d'] }
    \repeat volta 2 { e'[ c' b d'] e'[ c' b d'] e'[ c' b d'] e'[ c' d' e'] |
    f'[ d' c' e'] f'[ d' c' e'] f'[ d' c' e'] f'[ d' e' f'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 99.87))
    \euterpes-bars "43.59 82.41 120.91"
    \euterpes-places "7.42 9.53 11.80 14.14 16.56 18.67 21.01 23.20 25.70 27.81 30.23 32.42 34.92 36.95 39.37 41.63 | 46.01 48.27 50.77 52.88 55.23 57.57 59.99 62.26 64.44 66.71 69.29 71.47 73.58 75.77 78.35 80.53 | 84.60 86.86 89.44 91.63 93.97 96.08 98.58 100.61 102.87 105.14 107.64 109.75 112.01 114.28 116.78 119.20"
    g'16[ e' d' f'] g'[ e' d' f'] g'[ e' d' f'] g'[ e' f' g'] |
    a'[ f' e' g'] a'[ f' e' g'] a'[ f' e' g'] a'[ f' g' a'] |
    b'[ g' f' a'] b'[ g' f' a'] b'[ g' f' a'] b'[ a' g' f'] }
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 110.13))
    \euterpes-bars "45.23 83.82 122.56"
    \euterpes-places "8.59 10.94 13.28 15.39 17.89 20.15 22.42 24.61 26.95 29.21 31.48 33.59 36.17 38.35 40.62 42.81 | 47.81 50.15 52.34 54.52 57.02 59.13 61.71 63.82 66.24 68.43 70.93 72.96 75.38 77.41 79.83 82.02 | 86.47 88.58 91.00 93.19 95.69 97.80 100.14 102.17 104.75 106.78 109.12 111.23 113.81 116.15 118.42 120.53"
    \repeat volta 2 { c'16[ e' d' b] c'[ e' d' b] c'[ e' d' b] c'[ e' d' c'] |
    d'[ f' e' c'] d'[ f' e' c'] d'[ f' e' c'] d'[ f' e' d'] |
    e'[ g' f' d'] e'[ g' f' d'] e'[ g' f' d'] e'[ g' f' e'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 120.12))
    \euterpes-bars "51.63 98.81 121.70"
    \euterpes-places "7.11 9.69 12.73 15.39 18.36 20.93 23.98 26.40 29.37 31.95 34.92 37.42 40.46 43.04 45.93 48.51 | 54.44 56.87 59.68 62.41 65.54 67.96 70.93 73.82 76.71 79.21 81.94 84.67 87.64 90.30 93.11 95.69 | 106.94"
    f'16[ a' g' e'] f'[ a' g' e'] f'[ a' g' e'] f'[ a' g' f'] |
    g'[ b' a' f'] g'[ b' a' f'] g'[ b' a' f'] g'[ f' e' d'] }
    c'1 \bar "|."
  }
  \layout { indent = 28.92\mm short-indent = 7.41\mm line-width = 286.24\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \omit Staff.TimeSignature \set Staff.printKeyCancellation = ##f
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 138.50))
    \euterpes-bars "16.01 25.07 36.24 47.02 52.45"
    \key des \major s1 \bar "||" \noBreak
    \key d \major s1 \bar "||" \noBreak
    \key es \major s1 \bar "||" \noBreak
    \key e \major s1 \bar "||" \noBreak
    \key f \major s1 \bar "||"
  }
  \layout { indent = 87.30\mm short-indent = 87.30\mm line-width = 207.76\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 4/4
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 150.21))
    \euterpes-bars "39.68 51.24"
    \euterpes-places "9.61 12.34 14.14 16.01 17.89 19.76 21.64 23.51 25.31 27.11 29.06 30.93 32.89 34.60 36.56 38.35 | 41.63 44.06 46.95 48.82"
    es'16[ des' c' des'] es'[ des' c' des'] es'[ des' c' des'] es'[ des' c' es'] | \noBreak
    \set Timing.measureLength = #1/4 f'[ es' des' es'] \bar ""
  }
  \layout { indent = 6.35\mm short-indent = 6.35\mm line-width = 122.57\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 4/4
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 150.51))
    \euterpes-bars "40.77 52.18"
    \euterpes-places "9.84 11.56 14.53 16.17 18.20 20.15 22.18 24.14 26.01 27.81 29.76 31.56 33.67 35.62 37.34 39.29 | 42.88 44.91 46.79 49.05"
    e'16[ d' cis' d'] e'[ d' cis' d'] e'[ d' cis' d'] e'[ d' cis' e'] | \noBreak
    \set Timing.measureLength = #1/4 fis'[ e' d' e'] \bar ""
  }
  \layout { indent = 144.97\mm short-indent = 144.97\mm line-width = 263.31\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 4/4
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 159.68))
    \euterpes-bars "39.68 51.24"
    \euterpes-places "9.61 11.40 13.36 15.47 17.42 19.22 21.01 22.89 24.84 26.56 28.67 30.62 32.42 34.21 36.32 38.28 | 41.56 44.52 46.79 48.90"
    es'16[ d' c' d'] es'[ d' c' d'] es'[ d' c' d'] es'[ d' c' es'] | \noBreak
    \set Timing.measureLength = #1/4 f'[ es' d' es'] \bar ""
  }
  \layout { indent = 6.35\mm short-indent = 6.35\mm line-width = 122.57\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 4/4
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 159.92))
    \euterpes-bars "40.77 52.18"
    \euterpes-places "9.69 12.26 15.08 16.95 18.98 20.78 22.65 24.53 26.48 28.35 30.15 32.10 33.90 35.78 37.57 39.45 | 42.88 44.68 47.57 49.60"
    e'16[ dis' cis' dis'] e'[ dis' cis' dis'] e'[ dis' cis' dis'] e'[ dis' cis' e'] | \noBreak
    \set Timing.measureLength = #1/4 fis'[ e' dis' e'] \bar ""
  }
  \layout { indent = 144.97\mm short-indent = 144.97\mm line-width = 263.31\mm }
}
