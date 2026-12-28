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
% Exercise 6: printed pages 116. Places are the scan's.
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
  first-page-number = 116
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #3.7 \lower #5.9 \bold \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \raise #9.37 \with-dimensions #'(0 . 0) #'(-9.37 . 0) \fill-line { \line { \hspace #61.08 \bold \fontsize #-2.5 "A. L. 16588" } "" }
  oddHeaderMarkup = \markup \fill-line { "" \bold \fromproperty #'page:page-number-string } % printed page number
  oddFooterMarkup = \markup \raise #9.37 \with-dimensions #'(0 . 0) #'(-9.37 . 0) \fill-line { \line { \hspace #61.08 \bold \fontsize #-2.5 "A. L. 16588" } "" }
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
  \translate #'(9.06 . -8.64) \concat { \concat { \fontsize #3 "E. J. " \fontsize #5 \bold "6" } \fontsize #0.6 \line { \bold " — " \bold \italic "INTERVALLES" } }
  \translate #'(7.03 . -14.03) \fontsize #0.6 \override #'(line-width . 81.32) \justify-line { "A" "—" "A" "travailler" "successivement" "avec" "chacune" "des" "articulations" "suivantes:" }
  \translate #'(6.87 . -77.61) \fontsize #0.5 \override #'(line-width . 80.69) \justify-line { "B" "—" "A" "travailler" "successivement" "avec" "chacune" "des" "articulations" "suivantes:" }
  \translate #'(6.25 . -141.67) \fontsize #0.3 \override #'(line-width . 103.19) \justify-line { "Travailler" "chacun" "des" "Exercices" "ci-dessus" "en" "y" "ajoutant" "successivement" "les" "altérations" "suivantes:" }
  \translate #'(7.66 . -154.79) \fontsize #-0.2 "Exemples"
  \translate #'(71.00 . -160.96) \fontsize #0.1 \italic "etc…"
  \translate #'(120.06 . -161.58) \fontsize #0.1 \italic "etc…"
  \translate #'(71.00 . -169.79) \fontsize #0.1 \italic "etc…"
  \translate #'(120.06 . -170.41) \fontsize #0.1 \italic "etc…"
}
\noPageBreak
\score {
  \new Staff \with { \omit StaffSymbol \omit Clef \hide NoteHead \magnifyStaff #0.7 } \fixed c' {
    \override Beam.positions = #'(2 . 2) \override Script.extra-offset = #'(0.6 . 0) \override Slur.extra-offset = #'(0.6 . 0.5)
    \stemUp \slurDown \bar "||-start"
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 18.51))
    \euterpes-bars "34.59 68.74 83.02 97.64 112.37 126.65 151.43 176.20"
    \euterpes-places "3.54 5.95 8.59 11.01 13.69 16.20 18.68 21.28 24.07 26.52 29.16 31.77 | 37.01 39.63 42.30 44.82 47.50 50.12 52.59 55.31 57.99 60.60 63.07 65.58 | 71.83 74.45 76.93 79.75 | 86.22 88.85 91.52 94.15 | 100.95 103.58 106.25 108.88 | 115.68 117.89 120.77 123.38 | 129.52 132.23 135.03 137.67 140.46 143.08 145.76 148.38 | 154.29 157.11 159.50 162.10 165.01 167.57 170.09 172.71"
    \once \override Staff.TimeSignature.extra-offset = #'(-1 . 0) \time 3/4 e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "1" e e e] e[ e e e] e[ e e e]) \bar "||" \noBreak
    e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "2" e e e]) e[( e e e]) e[( e e e]) \bar "||" \noBreak
    \set Timing.measureLength = #1/4 e16[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "3" e( e e]) \bar "||" \noBreak
    e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "4" e e) e]-. \bar "||" \noBreak
    e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "5" e) e-. e]-. \bar "||" \noBreak
    e16[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "6" e-. e( e]) \bar "||" \noBreak
    \set Timing.measureLength = #1/2 e16[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "7" e( e) e]-. e[-. e( e) e]-. \bar "||" \noBreak
    e16[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "8" e( e) e]( e[) e( e) e]\laissezVibrer \bar "||"
  }
  \layout { indent = 8.82\mm short-indent = 8.82\mm line-width = 291.22\mm \context { \Score \barsFirst } }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 3/4
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.80))
    \euterpes-bars "42.96 78.97 114.75"
    \euterpes-places "10.08 12.58 15.47 18.28 21.09 23.82 26.64 29.37 32.34 34.99 37.88 40.46 | 45.77 48.59 51.48 54.13 57.02 59.76 62.65 65.30 68.27 70.93 73.58 76.32 | 81.63 84.05 87.02 90.14 92.72 95.38 98.27 101.23 103.97 106.70 109.51 112.25"
    \repeat volta 2 {
    c16[ e d f] e[ g f a] g[ b a c'] |
    b[ d' c' e'] d'[ f' e' g'] f'[ a' g' b'] |
    a'[ c'' b' d''] c''[ e'' d'' f''] e''[ g'' f'' a''] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 38.55))
    \euterpes-bars "43.98 82.80 121.30"
    \euterpes-places "7.89 10.62 13.67 16.48 19.76 22.73 26.01 28.98 32.18 34.84 38.20 41.17 | 46.79 49.45 52.41 55.23 58.51 61.47 64.83 67.80 70.85 73.66 76.86 79.75 | 85.77 88.58 91.63 94.52 97.64 100.53 103.89 106.70 109.90 112.79 116.00 118.73"
    b''16[ g'' a'' f''] g''[ e'' f'' d''] e''[ c'' d'' b'] |
    c''[ a' b' g'] a'[ f' g' e'] f'[ d' e' c'] |
    d'[ b c' a] b[ g a f] g[ e f d] }
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 51.15))
    \euterpes-bars "45.46 84.36 122.87"
    \euterpes-places "9.14 12.11 15.31 18.20 21.40 24.37 27.57 30.46 33.67 36.71 39.84 42.65 | 48.43 51.32 54.29 57.18 60.62 63.51 66.79 69.52 72.80 75.93 78.82 81.71 | 87.02 90.22 93.34 96.31 99.44 102.33 105.53 108.50 111.55 114.44 117.79 120.92"
    \repeat volta 2 {
    e16[ c f d] g[ e a f] b[ g c' a] |
    d'[ b e' c'] f'[ d' g' e'] a'[ f' b' g'] |
    c''[ a' d'' b'] e''[ c'' f'' d''] g''[ e'' a'' f''] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 63.65))
    \euterpes-bars "43.59 82.41 121.69"
    \euterpes-places "7.81 10.86 13.51 16.95 19.92 23.12 26.01 29.21 31.95 34.92 37.73 40.93 | 46.40 49.76 52.57 55.77 58.66 61.87 64.68 67.96 70.69 73.89 76.63 79.75 | 85.46 88.50 91.39 94.44 97.33 100.45 103.27 106.16 109.28 112.56 115.45 118.65"
    g''16[ b'' f'' a''] e''[ g'' d'' f''] c''[ e'' b' d''] |
    a'[ c'' g' b'] f'[ a' e' g'] d'[ f' c' e'] |
    b[ d' a c'] g[ b f a] e[ g d f] }
  }
  \layout { indent = 28.57\mm short-indent = 9.88\mm line-width = 288.18\mm }
}
\noPageBreak
\score {
  \new Staff \with { \omit StaffSymbol \omit Clef \hide NoteHead \magnifyStaff #0.7 } \fixed c' {
    \override Beam.positions = #'(2 . 2) \override Script.extra-offset = #'(0.6 . 0) \override Slur.extra-offset = #'(0.6 . 0.5)
    \stemUp \slurDown \bar "||-start"
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 81.03))
    \euterpes-bars "44.19 87.15 99.87 112.59 125.54 138.71 151.20 163.70 175.31"
    \euterpes-places "4.65 7.05 9.49 11.79 14.25 16.85 19.30 21.50 24.29 26.68 29.12 31.32 34.11 36.53 38.97 41.36 | 47.06 49.44 51.84 54.09 56.99 59.29 61.74 64.24 66.81 69.11 71.75 73.95 76.74 79.32 81.59 83.99 | 89.68 91.80 94.45 97.05 | 102.52 104.91 107.20 109.77 | 115.35 117.67 120.40 122.94 | 128.18 130.78 133.39 135.99 | 141.13 143.55 145.98 148.38 | 153.29 155.67 158.03 160.43 | 165.68 168.10 170.66 173.15"
    \once \override Staff.TimeSignature.extra-offset = #'(-1 . 0) \time 2/2 e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "1" e e e] e[ e e e] e[ e e e] e[ e e e]) \bar "||" \noBreak
    e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "2" e e e] e[ e e e]) e[( e e e] e[ e e e]) \bar "||" \noBreak
    \set Timing.measureLength = #1/4 e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "3" e e e]) \bar "||" \noBreak
    e16[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "4" e( e e]) \bar "||" \noBreak
    e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "5" e e) e]-. \bar "||" \noBreak
    e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "6" e) e-. e]-. \bar "||" \noBreak
    e16[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "7" e-. e( e]) \bar "||" \noBreak
    e16[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "8" e( e) e]-. \bar "||" \noBreak
    e16[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "9" e( e) e]\laissezVibrer \bar "||"
  }
  \layout { indent = 9.17\mm short-indent = 9.17\mm line-width = 290.16\mm \context { \Score \barsFirst } }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 4/4
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 87.82))
    \euterpes-bars "61.24 114.67"
    \euterpes-places "10.31 13.44 16.40 19.53 22.65 25.70 28.98 32.26 36.24 39.29 42.42 45.70 48.82 51.87 54.99 58.12 | 64.13 67.41 70.54 73.66 76.71 79.91 83.03 86.24 89.36 92.80 95.53 98.81 101.94 105.14 108.19 111.55"
    \repeat volta 2 {
    c16[ a d b] e[ c' f d'] g[ e' a f'] b[ g' c' a'] |
    d'[ b' e' c''] f'[ d'' g' e''] a'[ f'' b' g''] c''[ a'' d'' b''] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 99.98))
    \euterpes-bars "63.51 121.30"
    \euterpes-places "7.81 11.01 15.00 18.04 21.64 25.15 28.67 31.95 35.78 38.98 42.57 46.24 49.60 53.19 56.40 59.91 | 66.24 69.60 73.19 76.71 79.91 83.42 86.94 90.38 93.74 97.33 100.77 104.05 107.56 110.92 114.59 118.03"
    b''16[ d'' a'' c''] g''[ b' f'' a'] e''[ g' d'' f'] c''[ e' b' d'] |
    a'[ c' g' b] f'[ a e' g] d'[ f c' e] b[ d a c] }
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 113.31))
    \euterpes-bars "65.07 122.56"
    \euterpes-places "9.30 12.73 16.17 19.61 23.12 26.48 30.00 33.35 37.81 41.24 44.76 48.27 51.79 55.23 58.51 62.10 | 67.80 71.24 74.68 78.11 81.55 85.06 88.58 91.94 95.30 98.81 101.94 105.76 109.05 112.64 116.31 119.75"
    \repeat volta 2 {
    a16[ c b d] c'[ e d' f] e'[ g f' a] g'[ b a' c'] |
    b'[ d' c'' e'] d''[ f' e'' g'] f''[ a' g'' b'] a''[ c'' b'' d''] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 126.64))
    \euterpes-bars "63.12 120.68"
    \euterpes-places "7.97 11.33 14.76 18.20 21.72 25.00 28.82 31.87 35.78 38.98 42.73 46.16 49.68 52.88 56.55 59.76 | 65.77 68.90 72.80 76.24 79.60 83.03 86.47 90.06 93.34 96.94 100.14 103.81 107.01 110.45 113.73 117.33"
    d''16[ b'' c'' a''] b'[ g'' a' f''] g'[ e'' f' d''] e'[ c'' d' b'] |
    c'[ a' b g'] a[ f' g e'] f[ d' e c'] d[ b c a] }
  }
  \layout { indent = 28.04\mm short-indent = 9.52\mm line-width = 287.48\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \omit Staff.TimeSignature \set Staff.printKeyCancellation = ##f
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 145.94))
    \euterpes-bars "12.97 21.87 32.34 43.74 56.55 70.85 83.50 94.75 105.06 114.59 121.42"
    \key f \major s1 \bar "||" \noBreak
    \key bes \major s1 \bar "||" \noBreak
    \key es \major s1 \bar "||" \noBreak
    \key as \major s1 \bar "||" \noBreak
    \key des \major s1 \bar "||" \noBreak
    \key fis \major s1 \bar "||" \noBreak
    \key b \major s1 \bar "||" \noBreak
    \key e \major s1 \bar "||" \noBreak
    \key a \major s1 \bar "||" \noBreak
    \key d \major s1 \bar "||" \noBreak
    \key g \major s1 \bar "||"
  }
  \layout { indent = 9.17\mm short-indent = 9.17\mm line-width = 285.36\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \omit Staff.TimeSignature \time 3/4
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 156.17))
    \euterpes-bars "33.98 64.13"
    \euterpes-places "5.86 8.05 10.47 12.81 15.08 17.42 19.68 21.87 24.21 27.26 29.45 31.64 | 36.40 38.43 40.93 43.20 45.38 47.73 49.99 52.18 54.37 56.71 58.90 61.94"
    c16[ e d f] e[ g f a] g[ bes a c'] | \noBreak
    bes[ d' c' e'] d'[ f' e' g'] f'[ a' g' bes'] |
  }
  \layout { indent = 10.93\mm short-indent = 10.93\mm line-width = 156.26\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \omit Staff.TimeSignature \time 3/4
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 158.09))
    \euterpes-bars "34.99"
    \euterpes-places "7.26 9.45 11.48 14.92 17.18 19.37 21.64 23.82 26.17 28.43 30.70 32.81"
    c16[ e d fis] e[ g fis a] g[ b a c'] |
  }
  \layout { indent = 187.30\mm short-indent = 187.30\mm line-width = 266.84\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \omit Staff.TimeSignature \time 3/4
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 165.09))
    \euterpes-bars "34.45 64.13"
    \euterpes-places "6.01 9.14 11.40 13.59 15.86 18.12 20.47 22.81 25.07 28.20 30.54 32.73 | 36.63 38.67 40.93 44.13 46.32 48.51 50.77 53.12 55.38 57.41 59.99 62.18"
    c16[ es d f] es[ g f a] g[ bes a c'] | \noBreak
    bes[ d' c' es'] d'[ f' es' g'] f'[ a' g' bes'] |
  }
  \layout { indent = 10.93\mm short-indent = 10.93\mm line-width = 156.26\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \omit Staff.TimeSignature \time 3/4
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 166.67))
    \euterpes-bars "34.99"
    \euterpes-places "7.11 9.14 11.40 14.45 16.64 18.83 21.17 23.28 25.46 27.65 29.84 32.96"
    cis16[ e d fis] e[ g fis a] g[ b a cis'] |
  }
  \layout { indent = 187.65\mm short-indent = 187.65\mm line-width = 267.19\mm }
}
