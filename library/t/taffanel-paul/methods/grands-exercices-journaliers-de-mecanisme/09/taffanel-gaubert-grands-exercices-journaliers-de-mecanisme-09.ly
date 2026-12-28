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
% Exercise 9: printed pages 119. Places are the scan's.
#(set-global-staff-size 25.7)

\paper {
  paper-width = 317.00\mm
  paper-height = 420\mm
  left-margin = 8.00\mm
  right-margin = 10.20\mm
  line-width = 298.80\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 0\mm
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 119
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \bold \fromproperty #'page:page-number-string "" } % printed page number
  evenFooterMarkup = \markup \raise #3.28 \with-dimensions #'(0 . 0) #'(-3.28 . 0) \fill-line { \line { \hspace #60.30 \bold \fontsize #-2.5 "A. L. 16588" } "" }
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #1.6 \bold \fromproperty #'page:page-number-string \hspace #0.3 } } % printed page number
  oddFooterMarkup = \markup \raise #3.28 \with-dimensions #'(0 . 0) #'(-3.28 . 0) \fill-line { \line { \hspace #60.30 \bold \fontsize #-2.5 "A. L. 16588" } "" }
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
  \translate #'(3.12 . -2.70) \concat { \concat { \fontsize #3 "E. J. " \fontsize #5 \bold "9" } \fontsize #0.0 \line { \bold " — " \bold \italic "ARPÈGES" } }
  \translate #'(2.81 . -6.84) \fontsize #0.3 \override #'(line-width . 74.13) \justify-line { "A" "travailler" "successivement" "avec" "chacune" "des" "articulations" "suivantes:" }
  \translate #'(0.94 . -25.28) \sans \bold "A"
  \translate #'(0.94 . -46.52) \sans \bold "B"
  \translate #'(0.94 . -68.55) \sans \bold "C"
  \translate #'(1.09 . -90.42) \sans \bold "D"
  \translate #'(0.94 . -112.29) \sans \bold "E"
  \translate #'(0.94 . -133.07) \sans \bold "F"
  \translate #'(1.25 . -154.79) \sans \bold "G"
  \translate #'(2.50 . -174.16) \fontsize #0.2 \override #'(line-width . 69.91) \justify-line { "Travailler" "les" "Exercices" "ci-dessus" "en" "y" "ajoutant" "successivement" "les" }
  \translate #'(0.00 . -177.13) \fontsize #-0.6 \override #'(line-width . 69.29) \justify-line { "altérations" "(1." "2." "3." "4." "5." "6.)" "qui" "terminent" "respectivement" "chacun" "d’eux." }
  \translate #'(77.72 . -176.03) \fontsize #-0.0 "Exemple"
  \translate #'(122.72 . -175.88) \fontsize #0.7 \italic "etc…"
}
\noPageBreak
\score {
  \new Staff \with { \omit StaffSymbol \omit Clef \hide NoteHead \magnifyStaff #0.7 } \fixed c' {
    \override Beam.positions = #'(2 . 2) \override Script.extra-offset = #'(0.6 . 0) \override Slur.extra-offset = #'(0.6 . 0.5)
    \stemUp \slurDown \bar "||-start"
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 9.75))
    \euterpes-bars "18.30 37.27 56.02 74.99 94.07 113.04 131.79 150.76 169.95 187.47"
    \euterpes-places "1.30 3.26 5.27 7.22 9.45 11.31 13.32 15.48 | 20.50 22.45 24.45 26.30 28.53 30.50 32.50 34.56 | 39.13 41.00 43.00 45.16 47.28 49.24 51.26 53.42 | 58.33 60.38 62.39 64.35 66.47 68.44 70.65 72.61 | 77.18 79.14 81.15 83.10 85.44 87.41 89.42 91.47 | 96.04 98.09 100.22 102.18 104.30 106.25 108.27 110.44 | 115.01 116.98 119.00 121.15 123.16 125.21 127.22 129.19 | 133.98 135.94 137.95 139.90 142.24 144.19 146.20 148.16 | 152.62 154.66 156.50 158.65 160.77 162.73 164.78 166.90 | 171.92 173.89 175.90 178.06 180.18 182.15 184.15 186.21"
    \once \omit Staff.TimeSignature \set Timing.measureLength = #1/2 e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "1" e e e] e[ e e e]) \bar "||" \noBreak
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
  \layout { indent = -1.41\mm short-indent = -1.41\mm line-width = 298.80\mm \context { \Score \barsFirst } }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 4/4
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 18.37))
    \euterpes-bars "46.48 85.85 124.98"
    \euterpes-places "9.53 11.72 14.14 16.25 18.67 20.93 23.36 25.54 28.20 30.07 32.42 34.76 37.26 39.29 41.71 43.82 | 48.98 51.01 53.35 56.01 58.12 60.30 62.80 64.83 67.41 69.52 72.02 74.21 76.32 78.74 80.85 83.27 | 87.96 90.45 92.80 95.14 97.41 99.67 102.02 104.20 106.62 108.89 111.08 113.34 115.92 118.18 120.45 122.87"
    b''16[ f'' b'' f''] d''[ f'' b'' f''] d''[ b' d'' f''] b''[ f'' d'' b'] |
    f'[ b' d'' f''] b''[ f'' d'' b'] f'[ d' f' b'] d''[ f'' b'' f''] |
    d''[ b' f' d'] b[ d' f' b'] d''[ f'' b'' f''] d''[ b' f' d'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 28.44))
    \euterpes-bars "42.81 73.01 85.14 96.93 108.91 120.70 132.28"
    \euterpes-places "6.56 8.59 10.94 13.20 16.01 18.36 20.62 22.73 24.76 27.11 29.29 31.48 33.59 35.85 38.12 40.23 | 45.15 47.41 49.52 51.79 54.76 56.94 59.13 61.71 64.05 | 77.10 | 89.19 | 101.17 | 113.00 | 124.72"
    b16[ f b d'] f'[ b' d'' f''] b''[ f'' d'' b'] \stemUp f'[ d' b f] \stemNeutral |
    d[ f b d'] f'[ b' d'' f''] b''2 \bar ".|"
    \set Timing.measureLength = #1/4 <b dis' fis'>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "1" \bar "||"
    <b d'! fis'>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "2" \bar "||"
    <b d' f'!>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "3" \bar "||"
    <bes d' f'>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "4" \bar "||"
    <bes des' f'>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "5" \bar "||"
  }
  \layout { indent = 14.64\mm short-indent = -3.35\mm line-width = 297.35\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 4/4
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 40.25))
    \euterpes-bars "45.85 85.14 124.51"
    \euterpes-places "9.22 11.40 13.51 15.86 18.43 20.86 23.12 25.15 27.65 29.76 32.10 34.29 36.56 38.74 41.32 43.51 | 48.66 50.54 52.88 55.07 57.65 59.68 62.18 64.52 66.79 69.13 71.63 73.82 76.00 78.43 80.61 82.96 | 87.56 89.99 92.64 94.83 97.17 99.52 101.70 103.89 106.23 108.65 111.00 113.26 115.45 117.87 120.14 122.48"
    a''16[ e'' a'' e''] c''[ e'' a'' e''] c''[ a' c'' e''] a''[ e'' c'' a'] |
    e'[ a' c'' e''] a''[ e'' c'' a'] e'[ c' e' a'] c''[ e'' a'' e''] |
    c''[ a' e' c'] a[ c' e' a'] c''[ e'' a'' e''] c''[ a' e' c'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 50.32))
    \euterpes-bars "42.96 73.09 85.10 96.93 108.95 120.89 132.28"
    \euterpes-places "6.41 8.59 11.09 13.36 16.25 18.12 20.39 22.73 25.07 27.11 29.21 31.40 33.82 35.93 38.20 40.46 | 45.23 47.49 49.91 52.34 55.46 57.49 59.99 61.94 64.36 | 77.22 | 89.23 | 101.17 | 113.11 | 125.09"
    a16[ e a c'] e'[ a' c'' e''] a''[ e'' c'' a'] e'[ c' a e] |
    c[ e a c'] e'[ a' c'' e''] a''2 \bar ".|"
    \set Timing.measureLength = #1/4 <ais cis' e'>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "1" \bar "||"
    <a! cis' e'>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "2" \bar "||"
    <a c'! e'>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "3" \bar "||"
    <a c' es'>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "4" \bar "||"
    <as c' es'>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "5" \bar "||"
  }
  \layout { indent = 15.70\mm short-indent = -3.35\mm line-width = 297.35\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 4/4
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 61.92))
    \euterpes-bars "46.09 85.46 124.43"
    \euterpes-places "9.22 11.64 13.75 15.94 18.43 20.78 22.97 25.15 27.50 29.84 32.26 34.76 36.95 38.90 41.40 43.74 | 48.51 50.77 53.12 55.62 57.88 60.07 62.49 64.76 67.18 69.36 71.63 74.05 76.32 78.89 81.00 83.11 | 87.96 90.22 92.80 94.91 97.33 99.59 101.86 104.20 106.70 108.89 111.08 113.26 115.76 117.95 120.37 122.56"
    g''16[ b'' g'' d''] g''[ b'' g'' d''] b'[ d'' g'' b''] g''[ d'' b' g'] |
    b'[ d'' g'' b''] g''[ d'' b' g'] d'[ g' b' d''] g''[ b'' g'' d''] |
    b'[ g' d' b] d'[ g' b' d''] g''[ b'' g'' d''] b'[ g' d' b] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 71.93))
    \euterpes-bars "43.20 73.24 85.21 97.19 109.06 120.92 132.28"
    \euterpes-places "6.64 9.06 11.25 13.67 15.86 18.20 20.47 22.97 25.07 27.34 29.76 31.95 34.21 36.40 38.90 41.09 | 45.62 47.88 50.30 52.73 54.91 57.41 59.83 62.10 64.60 | 77.37 | 89.60 | 101.28 | 113.19 | 124.90"
    g16[ b d' g'] b'[ d'' g'' b''] g''[ d'' b' g'] d'[ b g d] |
    g[ b d' g'] b'[ d'' g'' b''] g''2 \bar ".|"
    \set Timing.measureLength = #1/4 <gis b dis'>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "1" \bar "||"
    <gis b d'!>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "2" \bar "||"
    <g! b d'>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "3" \bar "||"
    <g bes d'>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "4" \bar "||"
    <g bes des'>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "5" \bar "||"
  }
  \layout { indent = 15.87\mm short-indent = -3.35\mm line-width = 297.35\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 4/4
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 83.70))
    \euterpes-bars "46.63 86.00 124.82"
    \euterpes-places "9.61 11.95 14.29 16.40 18.83 21.25 23.51 25.86 28.20 30.54 32.73 35.15 37.42 39.76 42.10 44.37 | 48.98 51.32 53.74 56.09 58.58 60.62 63.12 65.22 67.72 69.83 72.10 74.36 76.86 79.21 81.63 83.89 | 88.66 90.92 93.50 95.45 97.95 100.30 102.56 104.67 107.17 109.36 111.55 113.89 116.23 118.50 120.76 122.95"
    f''16[ a'' f'' c''] f''[ a'' f'' c''] a'[ c'' f'' a''] f''[ c'' a' f'] |
    a'[ c'' f'' a''] f''[ c'' a' f'] c'[ f' a' c''] f''[ a'' f'' c''] |
    a'[ f' c' a] c'[ f' a' c''] f''[ a'' f'' c''] a'[ f' c' a] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 93.70))
    \euterpes-bars "43.27 73.20 85.14 97.27 109.32 121.11 132.28"
    \euterpes-places "6.64 8.98 11.33 13.75 15.86 18.36 20.70 23.04 25.23 27.50 29.92 32.34 34.53 36.71 39.13 41.17 | 45.77 48.20 50.46 52.73 55.46 57.80 60.07 62.41 64.91 | 78.22 | 89.57 | 101.25 | 113.37 | 125.09"
    f16[ a c' f'] a'[ c'' f'' a''] f''[ c'' a' f'] c'[ a f c] |
    \stemUp f[ a c' f'] \stemNeutral a'[ c'' f'' a''] f''2 \bar ".|"
    \set Timing.measureLength = #1/4 <fis ais cis'>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "1" \bar "||"
    <fis a! cis'>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "2" \bar "||"
    <fis a c'!>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "3" \bar "||"
    <f! a c'>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "4" \bar "||"
    <f as c'>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "5" \bar "||"
  }
  \layout { indent = 14.99\mm short-indent = -3.35\mm line-width = 297.35\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 4/4
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 105.24))
    \euterpes-bars "46.63 85.92 124.90"
    \euterpes-places "9.69 12.03 14.37 16.87 19.29 21.25 23.43 25.46 28.20 30.54 32.89 35.07 37.26 39.29 41.95 44.45 | 48.90 51.09 53.74 55.77 58.58 60.69 63.19 65.30 67.88 70.07 72.33 74.75 76.94 78.97 81.63 83.74 | 88.35 90.53 93.19 95.38 97.88 100.06 102.17 104.59 106.70 109.12 111.62 113.73 116.23 118.34 120.84 123.11"
    e''16[ g'' e'' g''] b''[ g'' e'' b'] e''[ g'' b'' g''] e''[ b' g' b'] |
    e''[ g'' b'' g''] e''[ b' g' e'] g'[ b' e'' g''] b''[ g'' e'' b'] |
    g'[ e' b e'] g'[ b' e'' g''] b''[ g'' e'' b'] g'[ e' b g] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 115.27))
    \euterpes-bars "43.12 73.01 85.29 97.41 109.21 120.96 132.28"
    \euterpes-places "6.64 8.98 11.56 13.83 16.33 18.43 20.62 22.73 25.31 27.42 30.00 32.26 34.60 36.63 38.98 41.24 | 45.93 48.20 50.38 52.65 54.99 57.33 59.83 62.10 64.68 | 77.70 | 89.42 | 101.47 | 113.00 | 124.79"
    b16[ e' g' b'] e''[ g'' b'' g''] e''[ b' g' e'] b[ g e g] |
    b[ e' g' b'] e''[ g'' b'' g''] e''2 \bar ".|"
    \set Timing.measureLength = #1/4 <eis gis b>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "1" \bar "||"
    <e! gis b>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "2" \bar "||"
    <e g! b>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "3" \bar "||"
    <e g bes>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "4" \bar "||"
    <es g bes>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "5" \bar "||"
  }
  \layout { indent = 14.81\mm short-indent = -3.35\mm line-width = 297.35\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 4/4
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 127.20))
    \euterpes-bars "46.32 85.61 124.82"
    \euterpes-places "9.61 12.03 14.53 16.79 19.06 21.40 23.82 25.86 28.28 30.62 32.89 35.07 37.49 39.76 42.10 44.45 | 49.13 51.48 53.82 56.24 58.43 60.62 63.12 65.30 67.88 70.07 72.33 74.75 76.86 79.13 81.32 83.35 | 88.35 90.45 92.88 95.06 97.64 99.67 102.09 104.51 106.70 108.89 111.39 113.50 116.00 118.11 120.37 122.64"
    d''16[ f'' d'' f''] a''[ f'' d'' a'] d''[ f'' a'' f''] d''[ a' f' a'] |
    d''[ f'' a'' f''] d''[ a' f' d'] f'[ a' d'' f''] a''[ f'' d'' a'] |
    f'[ d' a d'] f'[ a' d'' f''] a''[ f'' d'' a'] \stemUp f'[ d' a f] \stemNeutral |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 137.33))
    \euterpes-bars "43.35 73.05 84.92 97.60 109.21 121.07 132.28"
    \euterpes-places "6.72 9.06 11.72 14.06 16.33 18.75 20.70 22.97 25.39 27.57 30.07 32.34 34.53 36.79 39.06 41.40 | 45.93 48.12 50.70 52.73 55.07 57.57 59.91 62.10 64.68 | 78.03 | 89.49 | 101.36 | 113.30 | 124.72"
    a16[ d' f' a'] d''[ f'' a'' f''] d''[ a' f' d'] a[ f d f] |
    a[ d' f' a'] d''[ f'' a'' f''] d''2 \bar ".|"
    \set Timing.measureLength = #1/4 <dis fis ais>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "1" \bar "||"
    <dis fis a!>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "2" \bar "||"
    <d! fis a>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "3" \bar "||"
    <d f! a>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "4" \bar "||"
    <d f as>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "5" \bar "||"
  }
  \layout { indent = 14.99\mm short-indent = -3.35\mm line-width = 297.35\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 4/4
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 148.62))
    \euterpes-bars "46.56 85.69 124.75"
    \euterpes-places "9.61 11.95 14.06 16.48 18.67 20.86 23.51 25.78 28.12 30.46 32.49 34.84 37.26 39.45 41.79 44.29 | 49.05 51.48 53.82 55.85 58.27 60.54 63.04 65.15 67.65 69.91 72.02 74.36 76.78 78.97 81.32 83.58 | 88.27 90.61 92.95 95.14 97.56 99.91 101.94 104.51 106.47 108.58 111.23 113.58 115.92 117.95 120.37 122.64"
    c''16[ e'' c'' e''] g''[ e'' c'' g'] c''[ e'' g'' e''] c''[ g' e' g'] |
    c''[ e'' g'' e''] c''[ g' e' c'] e'[ g' c'' e''] g''[ e'' c'' g'] |
    e'[ c' g c'] e'[ g' c'' e''] g''[ e'' c'' g'] e'[ c' g e] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 157.76))
    \euterpes-bars "40.31 68.66 79.19 89.94 100.61 111.66 121.89 132.28"
    \euterpes-places "6.87 8.98 11.17 13.12 14.92 17.26 19.45 21.40 23.43 25.54 27.81 29.84 31.95 33.90 36.24 38.04 | 42.73 44.76 47.26 49.13 51.32 53.74 55.69 57.80 60.30 | 73.39 | 83.87 | 94.59 | 104.93 | 115.68 | 126.32"
    g16[ c' e' g'] c''[ e'' g'' e''] c''[ g' e' c'] g[ e c e] |
    g[ c' e' g'] c''[ e'' g'' e''] c''2 \bar ".|"
    \set Timing.measureLength = #1/4 <cis eis gis>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "1" \bar "||"
    <cis e! gis>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "2" \bar "||"
    <cis e g!>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "3" \bar "||"
    <c! e g>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "4" \bar "||"
    <c es g>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "5" \bar "||"
    <c es ges>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "6" \bar "||"
  }
  \layout { indent = 14.99\mm short-indent = -3.35\mm line-width = 297.35\mm }
}
\noPageBreak
\score {
  \new Staff \with { \omit Clef \omit TimeSignature } \fixed c' {
    \bar "||-start"
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 169.31))
    \euterpes-bars "12.50 33.98"
    \euterpes-places "4.69 | 15.47 18.36 20.86 23.04 26.25 28.20 30.46 32.42"
    \set Timing.measureLength = #1/4 <b dis' fis'>4 \bar "||" \noBreak
    \set Timing.measureLength = #1/2 b''16[ fis'' b'' fis''] dis''[ fis'' b'' fis''] \bar ""
  }
  \layout { indent = 197.71\mm short-indent = 197.71\mm line-width = 274.95\mm \context { \Score \barsFirst } }
}
