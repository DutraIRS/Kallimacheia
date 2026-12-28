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
% Exercise 8: printed pages 118. Places are the scan's.
#(set-global-staff-size 25.7)

\paper {
  paper-width = 317.00\mm
  paper-height = 420\mm
  left-margin = 8.00\mm
  right-margin = 5.32\mm
  line-width = 303.68\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 0\mm
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 118
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #0.9 \lower #1.8 \bold \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \raise #2.66 \with-dimensions #'(0 . 0) #'(-2.66 . 0) \fill-line { \line { \hspace #63.27 \bold \fontsize #-2.5 "A. L. 16588" } "" }
  oddHeaderMarkup = \markup \fill-line { "" \bold \fromproperty #'page:page-number-string } % printed page number
  oddFooterMarkup = \markup \raise #2.66 \with-dimensions #'(0 . 0) #'(-2.66 . 0) \fill-line { \line { \hspace #63.27 \bold \fontsize #-2.5 "A. L. 16588" } "" }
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
  \translate #'(7.50 . -3.01) \concat { \fontsize #3 "E. J. " \fontsize #5 \bold "8" }
  \translate #'(6.09 . -7.94) \fontsize #0.1 \override #'(line-width . 72.57) \justify-line { "A" "travailler" "successivement" "avec" "chacune" "des" "articulations" "suivantes:" }
  \translate #'(3.75 . -22.93) \sans \bold "A"
  \translate #'(3.75 . -43.24) \sans \bold "B"
  \translate #'(3.75 . -64.18) \sans \bold "C"
  \translate #'(3.91 . -84.80) \sans \bold "D"
  \translate #'(3.75 . -106.20) \sans \bold "E"
  \translate #'(3.75 . -126.98) \sans \bold "F"
  \translate #'(4.06 . -149.01) \sans \bold "G"
  \translate #'(4.22 . -170.10) \fontsize #0.4 \override #'(line-width . 71.79) \justify-line { "Travailler" "les" "Exercices" "ci-dessus" "en" "y" "ajoutant" "successivement" "les" }
  \translate #'(1.25 . -173.22) \fontsize #-0.5 \override #'(line-width . 70.07) \justify-line { "altérations" "(1." "2." "3." "4." "5." "6.)" "qui" "terminent" "respectivement" "chacun" "d’eux." }
  \translate #'(80.85 . -172.13) \fontsize #0.1 "Exemple"
  \translate #'(126.62 . -171.97) \fontsize #0.8 \italic "etc…"
}
\noPageBreak
\score {
  \new Staff \with { \omit StaffSymbol \omit Clef \hide NoteHead \magnifyStaff #0.7 } \fixed c' {
    \override Beam.positions = #'(2 . 2) \override Script.extra-offset = #'(0.6 . 0) \override Slur.extra-offset = #'(0.6 . 0.5)
    \stemUp \slurDown \bar "||-start"
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 11.17))
    \euterpes-bars "18.75 37.49 56.46 74.99 93.85 112.59 131.34 149.87 168.61 187.21"
    \euterpes-places "2.64 4.39 6.44 8.33 10.45 12.22 14.20 16.15 | 21.17 23.32 25.13 27.08 28.98 31.13 33.14 34.89 | 40.14 41.89 43.89 45.83 47.84 49.69 51.69 53.64 | 58.88 60.84 62.64 64.69 66.70 68.65 70.47 72.50 | 77.52 79.37 81.17 83.21 85.33 87.18 89.29 91.25 | 96.27 98.02 100.02 101.96 104.08 105.83 107.83 109.77 | 114.90 116.75 118.74 120.59 122.83 124.59 126.70 128.63 | 133.54 135.31 137.48 139.45 141.46 143.51 145.33 147.49 | 152.06 154.01 156.00 157.86 159.87 161.80 163.81 165.68 | 171.37 173.42 175.42 177.39 179.62 181.33 183.05 184.76"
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
  \layout { indent = 3.88\mm short-indent = 3.88\mm line-width = 303.68\mm \context { \Score \barsFirst } }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 4/4
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 19.38))
    \euterpes-bars "45.85 84.83 124.51"
    \euterpes-places "9.22 11.48 13.75 15.94 18.51 20.78 23.04 25.23 27.42 29.92 32.18 34.29 36.48 38.82 41.09 43.20 | 48.20 50.54 52.80 54.99 57.33 59.60 61.94 63.97 66.86 69.13 71.40 73.50 75.85 77.96 80.30 82.57 | 87.25 89.36 91.70 93.89 96.08 98.42 100.69 102.95 105.22 107.25 109.59 112.01 115.37 117.33 119.75 121.62"
    c16[ e c e] g[ e c e] g[ c' g e] c[ e g c'] |
    e'[ c' g e] c[ e g c'] e'[ g' e' c'] g[ e c e] |
    g[ c' e' g'] c''[ g' e' c'] g[ e c e] g[ c' e' g'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 27.58))
    \euterpes-bars "44.52 75.27 84.65 93.76 102.95 111.91 121.10 131.66"
    \euterpes-places "6.87 9.06 11.64 13.90 16.25 18.28 20.70 22.89 25.31 27.50 30.00 32.10 35.39 37.65 39.76 42.18 | 46.79 48.98 51.32 53.51 56.48 58.58 61.08 63.58 66.24 | 79.25 | 88.55 | 97.63 | 106.63 | 115.78 | 125.71"
    c''16[ e'' c'' g'] e'[ c' g e] c[ e g c'] e'[ g' c'' e''] |
    g''[ e'' c'' g'] e'[ c' g e] c2 \bar ".|"
    \set Timing.measureLength = #1/4 <c es ges>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "1" \bar "||"
    <c es g!>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "2" \bar "||"
    <c e! g>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "3" \bar "||"
    <cis e g>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "4" \bar "||"
    <cis e gis>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "5" \bar "||"
    <cis eis gis>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "6" \bar "||"
  }
  \layout { indent = 21.69\mm short-indent = 4.06\mm line-width = 303.35\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 4/4
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 39.41))
    \euterpes-bars "45.85 85.06 124.67"
    \euterpes-places "9.37 11.64 14.06 16.17 18.59 20.78 23.04 25.23 27.50 29.60 31.95 34.29 36.56 38.67 41.09 43.35 | 48.51 50.54 53.04 55.30 57.57 59.60 61.94 64.13 67.10 69.36 71.79 74.05 76.32 78.43 80.77 83.11 | 87.49 89.60 91.94 94.13 96.24 98.50 101.00 103.19 105.30 107.41 109.83 112.25 115.37 117.56 119.90 121.62"
    d16[ f d f] a[ f d f] a[ d' a f] d[ f a d'] |
    \stemUp f'[ d' a f] \stemNeutral d[ f a d'] f'[ a' f' d'] a[ f d f] |
    a[ d' f' a'] d''[ a' f' d'] a[ f d f] a[ d' f' a'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 47.57))
    \euterpes-bars "44.60 75.05 86.06 97.03 107.90 118.91 131.66"
    \euterpes-places "6.80 9.06 11.33 13.75 16.25 18.43 20.70 22.81 25.23 27.50 29.76 31.87 35.54 37.57 39.92 42.02 | 47.10 49.52 52.10 54.29 56.63 58.74 61.08 63.43 65.77 | 79.25 | 90.30 | 101.09 | 112.06 | 123.85"
    d''16[ f'' d'' a'] \stemUp f'[ d' a f] \stemNeutral d[ f a d'] f'[ a' d'' f''] |
    a''[ f'' d'' a'] \stemUp f'[ d' a f] \stemNeutral d2 \bar ".|"
    \set Timing.measureLength = #1/4 <d f as>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "1" \bar "||"
    <d f a!>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "2" \bar "||"
    <d fis a>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "3" \bar "||"
    <dis fis a>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "4" \bar "||"
    <dis fis ais>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "5" \bar "||"
  }
  \layout { indent = 21.34\mm short-indent = 4.06\mm line-width = 303.35\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 4/4
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 59.37))
    \euterpes-bars "46.16 85.38 124.82"
    \euterpes-places "9.37 11.64 13.98 16.01 18.51 20.62 22.89 25.23 28.28 30.46 32.73 34.84 36.95 39.37 41.79 43.82 | 48.59 50.77 53.19 55.38 57.73 59.83 62.33 64.52 67.88 69.99 72.25 74.60 76.86 78.89 81.24 83.35 | 87.80 89.99 92.25 94.44 96.63 98.58 101.16 103.42 105.69 107.72 110.14 112.48 115.69 117.64 119.98 121.86"
    e16[ g e g] b[ g e g] \stemUp b[ e' b g] \stemNeutral e[ g b e'] |
    g'[ e' b g] e[ g b e'] g'[ b' g' e'] b[ g e g] |
    b[ e' g' b'] e''[ b' g' e'] b[ g e g] b[ e' g' b'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 67.62))
    \euterpes-bars "45.07 75.47 86.85 97.93 109.17 120.36 131.81"
    \euterpes-places "6.95 9.30 11.48 13.83 16.40 18.51 20.70 22.97 25.23 27.50 29.92 32.18 35.54 37.73 39.92 42.18 | 48.04 50.07 52.34 54.60 57.02 59.21 61.40 63.74 66.08 | 80.04 | 91.28 | 102.47 | 113.52 | 124.60"
    e''16[ g'' e'' b'] g'[ e' b g] e[ g b e'] g'[ b' e'' g''] |
    b''[ g'' e'' b'] g'[ e' b g] e2 \bar ".|"
    \set Timing.measureLength = #1/4 <es g bes>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "1" \bar "||"
    <e! g bes>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "2" \bar "||"
    <e g b!>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "3" \bar "||"
    <e gis b>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "4" \bar "||"
    <eis gis b>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "5" \bar "||"
  }
  \layout { indent = 20.99\mm short-indent = 3.70\mm line-width = 303.35\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 4/4
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 80.41))
    \euterpes-bars "46.32 85.46 124.75"
    \euterpes-places "9.45 11.72 14.06 16.48 18.67 21.01 23.36 25.70 27.89 30.00 32.34 34.45 36.79 39.21 41.63 43.90 | 48.74 50.93 53.43 55.62 58.04 60.30 62.57 64.68 67.49 69.99 72.49 74.52 76.94 79.13 81.39 83.58 | 88.11 90.14 92.33 94.52 96.94 99.28 101.47 103.73 106.08 108.26 110.53 112.95 116.00 118.18 120.06 121.86"
    f16[ c f a] f[ c f a] c'[ a f c] \stemUp f[ a c' f'] \stemNeutral |
    c'[ a f c] \stemUp f[ a c' f'] \stemNeutral a'[ f' c' a] f[ c f a] |
    c'[ f' a' c''] a'[ f' c' a] f[ c f a] c'[ f' a' c''] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 89.48))
    \euterpes-bars "44.99 75.43 86.55 97.49 108.54 119.51 131.81"
    \euterpes-places "7.11 9.22 11.64 13.98 16.25 18.43 20.70 23.12 26.40 28.59 30.85 33.12 35.46 37.73 39.92 42.34 | 47.57 49.99 52.57 54.99 57.18 59.21 61.47 63.66 66.08 | 79.93 | 91.13 | 101.99 | 113.04 | 124.60"
    f''16[ c'' a' f'] c'[ a f c] \stemUp f[ a c' f'] \stemNeutral a'[ c'' f'' a''] |
    f''[ c'' a' f'] c'[ a f c] f2 \bar ".|"
    \set Timing.measureLength = #1/4 <f as c'>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "1" \bar "||"
    <f a! c'>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "2" \bar "||"
    <fis a! c'>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "3" \bar "||"
    <fis a cis'>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "4" \bar "||"
    <fis ais cis'>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "5" \bar "||"
  }
  \layout { indent = 21.16\mm short-indent = 3.70\mm line-width = 303.35\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 4/4
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 101.74))
    \euterpes-bars "45.93 85.38 124.59"
    \euterpes-places "9.45 11.40 13.83 16.25 18.51 20.70 23.04 25.23 27.57 29.68 31.95 34.06 37.26 39.37 41.71 43.98 | 48.35 50.46 52.96 55.07 58.43 60.54 62.65 64.99 67.41 69.60 71.94 74.13 76.32 78.58 80.92 83.03 | 88.03 90.22 92.56 94.75 97.09 99.28 101.55 103.73 106.00 108.03 110.45 112.79 115.84 118.03 120.14 122.32"
    g16[ d g b] g[ d g b] d'[ b g d] g[ b d' g'] |
    d'[ b g d] g[ b d' g'] b'[ g' d' b] g[ d g b] |
    d'[ g' b' d''] b'[ g' d' b] g[ d g b] d'[ g' b' d''] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 110.27))
    \euterpes-bars "44.99 75.50 86.88 98.08 109.24 120.47 131.66"
    \euterpes-places "7.03 9.14 11.48 13.83 16.17 18.36 20.78 22.89 26.32 28.43 30.85 33.04 35.46 37.81 40.07 42.57 | 47.57 49.68 52.49 54.91 57.18 59.37 61.79 63.82 66.32 | 80.18 | 91.38 | 102.58 | 113.62 | 124.82"
    g''16[ d'' b' g'] d'[ b g d] g[ b d' g'] b'[ d'' g'' b''] |
    g''[ d'' b' g'] d'[ b g d] g2 \bar ".|"
    \set Timing.measureLength = #1/4 <g bes des'>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "1" \bar "||"
    <g bes d'!>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "2" \bar "||"
    <g b! d'>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "3" \bar "||"
    <gis b d'>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "4" \bar "||"
    <gis b dis'>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "5" \bar "||"
  }
  \layout { indent = 21.52\mm short-indent = 4.06\mm line-width = 303.35\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 4/4
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 123.55))
    \euterpes-bars "46.32 85.77 124.75"
    \euterpes-places "9.69 11.87 14.14 16.09 18.51 20.54 22.97 25.23 27.34 29.53 32.10 34.21 37.65 39.84 42.10 44.21 | 48.90 50.93 53.43 55.77 58.90 61.16 63.51 65.85 68.11 70.22 72.57 74.83 77.18 79.28 81.71 83.89 | 88.27 90.53 92.88 95.22 97.48 99.75 101.94 104.12 106.55 108.81 111.08 113.26 116.08 118.18 120.53 122.79"
    a16[ e a e] c[ e a c'] a[ e c e] a[ c' e' c'] |
    a[ e c e] a[ c' e' a'] e'[ c' a e] c[ e a c'] |
    e'[ a' c'' a'] e'[ c' a e] c[ e a c'] e'[ a' c'' a'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 132.26))
    \euterpes-bars "45.31 75.88 87.19 98.27 109.51 120.78 131.89"
    \euterpes-places "7.19 9.53 12.19 14.53 16.79 19.06 21.48 23.90 27.34 29.60 31.95 34.29 36.63 38.90 41.40 43.27 | 47.65 49.91 52.65 55.07 57.33 59.52 62.18 64.21 66.79 | 80.68 | 91.73 | 102.59 | 113.75 | 125.20"
    c''16[ a' e' c'] a[ e c e] a[ c' e' a'] c''[ e'' a'' e''] |
    c''[ a' e' c'] a[ e c e] a2 \bar ".|"
    \set Timing.measureLength = #1/4 <as c' es'>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "1" \bar "||"
    <a! c' es'>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "2" \bar "||"
    <a c' e'!>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "3" \bar "||"
    <a cis' e'>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "4" \bar "||"
    <ais cis' e'>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "5" \bar "||"
  }
  \layout { indent = 21.16\mm short-indent = 3.53\mm line-width = 303.35\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 4/4
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 144.57))
    \euterpes-bars "46.71 85.92 124.82"
    \euterpes-places "9.76 11.87 14.14 16.48 18.90 21.17 23.51 25.62 27.89 30.00 32.34 34.60 37.88 40.15 42.42 44.52 | 48.66 50.85 53.35 55.77 58.74 61.01 63.19 65.30 67.80 69.91 72.41 74.36 76.71 78.97 81.47 83.58 | 88.58 90.53 92.80 95.06 97.48 99.83 102.09 104.12 106.39 108.65 111.15 113.42 116.47 118.42 120.68 122.95"
    b16[ f b f] d[ f b d'] b[ f d f] b[ d' f' d'] |
    b[ f d f] b[ d' f' b'] f'[ d' b f] d[ f b d'] |
    f'[ b' d'' b'] f'[ d' b f] d[ f b d'] f'[ b' d'' b'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 153.16))
    \euterpes-bars "45.15 75.72 87.07 98.19 109.50 120.66 131.74"
    \euterpes-places "7.34 9.61 12.11 14.53 16.79 19.06 21.40 23.90 27.34 29.60 32.10 34.14 36.32 38.59 40.93 43.12 | 47.96 50.15 52.80 55.15 57.57 59.83 62.10 64.29 66.94 | 80.34 | 91.50 | 102.92 | 113.78 | 124.90"
    d''16[ b' f' d'] b[ f d f] b[ d' f' b'] d''[ f'' b'' f''] |
    d''[ b' f' d'] b[ f d f] b2 \bar ".|"
    \set Timing.measureLength = #1/4 <bes des' f'>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "1" \bar "||"
    <bes d'! f'>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "2" \bar "||"
    <b! d' f'>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "3" \bar "||"
    <b d' fis'>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "4" \bar "||"
    <b dis' fis'>4-\tweak extra-offset #'(-2.7 . -0.6) ^\markup \bold \fontsize #-1 "5" \bar "||"
  }
  \layout { indent = 20.99\mm short-indent = 3.88\mm line-width = 303.35\mm }
}
\noPageBreak
\score {
  \new Staff \with { \omit Clef \omit TimeSignature } \fixed c' {
    \bar "||-start"
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 170.60))
    \euterpes-bars "10.94 34.29"
    \euterpes-places "4.45 | 14.84 18.04 20.23 22.50 25.70 27.96 30.54 32.81"
    \set Timing.measureLength = #1/4 <c es ges>4 \bar "||" \noBreak
    \set Timing.measureLength = #1/2 c16[ es c es] ges[ es c es] \bar ""
  }
  \layout { indent = 203.35\mm short-indent = 203.35\mm line-width = 281.30\mm \context { \Score \barsFirst } }
}
