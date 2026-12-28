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
% Exercise 3: printed pages 108 to 110. Places are the scan's.
#(set-global-staff-size 25.7)

\paper {
  paper-width = 317.00\mm
  paper-height = 420\mm
  left-margin = 8.00\mm
  right-margin = 8.30\mm
  line-width = 300.70\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 0\mm
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 108
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #0.0 \lower #0.6 \bold \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \raise #2.97 \with-dimensions #'(0 . 0) #'(-2.97 . 0) \fill-line { \line { \hspace #60.07 \bold \fontsize #-2.5 "A. L. 16588" } "" }
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #7.0 \bold \fromproperty #'page:page-number-string \hspace #4.8 } } % printed page number
  oddFooterMarkup = \markup \raise #8.44 \with-dimensions #'(0 . 0) #'(-8.44 . 0) \fill-line { \line { \hspace #62.02 \bold \fontsize #-2.5 "A. L. 16588" } "" }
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
  \translate #'(4.84 . -6.14) \concat { \concat { \fontsize #3 "E. J. " \fontsize #5 \bold "3" } \fontsize #0.3 \line { \bold " — " \bold \italic "GAMMES" } }
  \translate #'(4.37 . -14.89) \fontsize #0.7 \override #'(line-width . 82.41) \justify-line { "A" "—" "A" "travailler" "successivement" "avec" "chacune" "des" "articulations" "suivantes:" }
}
\noPageBreak
\score {
  \new Staff \with { \magnifyStaff #0.68 } \fixed c' {
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 24.62))
    \euterpes-bars "46.29 67.20 89.26 109.70 130.61 152.32 173.69 194.99"
    \euterpes-places "8.85 11.03 13.44 15.97 18.15 20.33 22.63 24.81 27.45 29.64 31.70 34.23 36.76 38.94 41.24 43.31 | 48.82 51.12 53.42 55.83 58.24 60.54 62.83 65.02 | 70.53 72.48 74.90 77.19 79.49 81.90 84.20 86.61 | 91.67 93.74 96.15 98.33 100.97 103.15 105.57 107.52 | 112.92 115.22 117.51 119.81 122.11 124.52 126.82 129.00 | 133.94 136.01 138.42 140.60 142.79 144.97 147.38 149.33 | 154.96 157.14 159.44 161.51 163.92 166.22 168.40 170.81 | 176.10 178.40 180.69 185.06 187.36 189.65 191.95 193.90"
    \time 4/2 c8[(-\tweak extra-offset #'(-1.4 . 0.2) ^\markup \bold \fontsize #2 "1" d e f] g[ a b c']) d'[( e' f' g'] a'[ b' c'' b']) \bar "||" \noBreak
    \set Timing.measureLength = #1 c8[(-\tweak extra-offset #'(-1.4 . 0.2) ^\markup \bold \fontsize #2 "2" d e f]) g[( a b c']) \bar "||" \noBreak
    c8[-.-\tweak extra-offset #'(-1.4 . 0.2) ^\markup \bold \fontsize #2 "3" d( e f]) g[-. a( b c']) \bar "||" \noBreak
    c8[(-\tweak extra-offset #'(-1.4 . 0.2) ^\markup \bold \fontsize #2 "4" d e) f]-. g[( a b) c']-. \bar "||" \noBreak
    c8[(-\tweak extra-offset #'(-1.4 . 0.2) ^\markup \bold \fontsize #2 "5" d) e-. f]-. g[( a) b-. c']-. \bar "||" \noBreak
    c8[-.-\tweak extra-offset #'(-1.4 . 0.2) ^\markup \bold \fontsize #2 "6" d-. e( f]) g[-. a-. b( c']) \bar "||" \noBreak
    c8[-.-\tweak extra-offset #'(-1.4 . 0.2) ^\markup \bold \fontsize #2 "7" d( e) f]-. g[-. a( b) c']-. \bar "||" \noBreak
    c8[-.-\tweak extra-offset #'(-1.4 . 0.2) ^\markup \bold \fontsize #2 "8" d( e) f]( g[) a( b) c']\laissezVibrer \bar "||"
  }
  \layout { indent = -1.41\mm short-indent = -1.41\mm line-width = 300.00\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 4/2
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 36.08))
    \euterpes-bars "66.32 122.09"
    \euterpes-places "10.00 13.44 16.87 20.23 23.90 27.34 30.85 34.45 38.59 42.10 45.54 48.98 52.26 55.85 59.44 62.88 | 69.36 72.64 76.39 79.60 83.27 86.63 89.99 93.50 97.17 100.53 103.97 107.41 111.08 114.44 117.87 121.39"
    c8[ d e f] g[ a b c'] d'[ e' f' g'] a'[ b' c'' b'] |
    a'[ g' f' e'] d'[ c' b a] g[ f e d] c[ d e f] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 47.98))
    \euterpes-bars "47.06 90.26 133.38"
    \euterpes-places "7.23 9.73 12.07 14.33 17.85 20.35 22.85 25.35 27.69 30.27 32.69 35.19 37.61 40.03 42.69 44.95 | 49.80 52.30 54.80 57.14 59.48 62.06 64.79 67.29 69.72 72.22 74.87 77.14 79.95 82.21 84.71 87.06 | 92.84 95.49 97.91 100.57 102.84 105.41 107.76 110.18 112.91 115.41 117.83 120.41 122.99 125.41 127.91 130.41"
    g8[ a b c'] d'[ e' f' g'] a'[ b' c'' b'] a'[ g' f' e'] |
    d'[ c' b a] g[ f e d] c[ d e f] g[ a b c'] |
    d'[ e' f' g'] a'[ b' c'' b'] a'[ g' f' e'] d'[ c' b a] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 59.83))
    \euterpes-bars "56.83 109.55 132.41"
    \euterpes-places "7.07 10.12 13.16 16.21 19.33 22.54 25.43 28.55 31.91 34.96 38.24 41.20 45.11 48.16 51.36 54.33 | 59.33 62.53 65.58 68.54 71.90 75.03 78.15 81.28 84.32 87.60 90.49 93.38 96.74 99.71 102.68 105.80 | 116.35"
    g8[ f e d] c[ d e f] g[ a b c'] d'[ e' f' g'] |
    a'[ b' c'' b'] a'[ g' f' e'] d'[ c' b a] g[ f e d] |
    c1 \bar "|."
  }
  \layout { indent = 14.29\mm short-indent = -4.32\mm line-width = 297.35\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 4/2
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 72.84))
    \euterpes-bars "66.79 125.68"
    \euterpes-places "10.39 13.98 17.42 20.93 24.45 27.81 31.32 34.68 38.98 42.81 46.16 49.52 53.04 56.40 59.91 63.19 | 69.29 72.96 76.39 79.91 83.66 87.10 90.53 93.97 97.64 100.84 104.28 107.72 111.47 114.75 118.34 121.78"
    d8[ e f g] \stemUp a[ b c' d'] \stemNeutral e'[ f' g' a'] b'[ c'' d'' c''] |
    b'[ a' g' f'] e'[ d' c' b] a[ g f e] d[ e f g] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 84.43))
    \euterpes-bars "47.14 90.03 132.91"
    \euterpes-places "6.91 9.41 11.99 14.41 17.77 20.35 22.85 25.43 27.69 30.27 32.92 35.11 37.69 40.11 42.77 44.95 | 49.72 52.06 54.72 57.14 59.64 62.14 64.56 66.90 69.40 72.14 74.71 77.45 80.26 82.84 85.49 87.92 | 92.99 95.57 98.15 100.57 103.30 105.73 108.23 110.65 113.22 115.72 117.99 120.49 123.22 125.64 128.22 130.80"
    \stemUp a8[ b c' d'] \stemNeutral e'[ f' g' a'] b'[ c'' d'' c''] b'[ a' g' f'] |
    e'[ d' c' b] a[ g f e] d[ e f g] \stemUp a[ b c' d'] \stemNeutral |
    e'[ f' g' a'] b'[ c'' d'' c''] b'[ a' g' f'] e'[ d' c' b] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 95.82))
    \euterpes-bars "56.59 109.08 132.18"
    \euterpes-places "6.83 9.88 12.85 15.90 19.02 22.14 25.11 28.24 31.60 34.96 38.16 41.36 44.80 47.84 50.81 53.86 | 59.33 62.53 65.65 68.70 71.82 74.87 78.00 81.04 84.24 87.29 90.34 93.54 96.51 99.48 102.68 105.73 | 116.90"
    a8[ g f e] d[ e f g] \stemUp a[ b c' d'] \stemNeutral e'[ f' g' a'] |
    b'[ c'' d'' c''] b'[ a' g' f'] e'[ d' c' b] a[ g f e] |
    d1 \bar "|."
  }
  \layout { indent = 12.52\mm short-indent = -4.32\mm line-width = 296.82\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 4/2
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 109.22))
    \euterpes-bars "66.47 125.14"
    \euterpes-places "10.31 13.83 17.26 20.62 25.00 28.51 32.03 35.39 38.90 42.57 45.93 49.21 52.73 56.09 59.60 62.96 | 68.97 72.33 75.93 79.44 82.88 86.39 89.83 93.27 96.86 100.30 103.73 107.09 110.84 114.04 117.56 121.23"
    e8[ f g a] b[ c' d' e'] f'[ g' a' b'] c''[ d'' e'' d''] |
    c''[ b' a' g'] f'[ e' d' c'] b[ a g f] e[ f g a] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 120.71))
    \euterpes-bars "46.44 89.48 132.52"
    \euterpes-places "6.44 8.94 11.44 14.10 16.68 19.25 21.60 24.41 26.99 29.49 31.67 34.33 36.75 39.17 41.60 44.17 | 49.25 51.67 54.33 56.67 59.25 61.59 64.25 66.67 69.09 71.75 74.40 76.82 80.03 82.53 85.03 87.37 | 92.29 94.79 97.21 99.55 102.37 104.94 107.29 109.63 112.37 114.71 117.44 119.71 122.29 124.79 127.44 129.94"
    b8[ c' d' e'] f'[ g' a' b'] c''[ d'' e'' d''] c''[ b' a' g'] |
    f'[ e' d' c'] b[ a g f] e[ f g a] b[ c' d' e'] |
    f'[ g' a' b'] c''[ d'' e'' d''] c''[ b' a' g'] f'[ e' d' c'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 132.17))
    \euterpes-bars "56.20 108.93 131.63"
    \euterpes-places "6.37 9.41 12.46 15.51 18.71 21.75 24.96 28.08 32.07 35.19 38.31 41.44 44.25 47.61 50.66 53.55 | 58.62 61.90 64.72 68.08 71.04 74.40 77.29 80.34 83.62 86.67 89.79 92.76 95.96 98.85 101.98 105.26 | 116.43"
    b8[ a g f] e[ f g a] b[ c' d' e'] f'[ g' a' b'] |
    c''[ d'' e'' d''] c''[ b' a' g'] f'[ e' d' c'] b[ a g f] |
    e1 \bar "|."
  }
  \layout { indent = 12.52\mm short-indent = -4.32\mm line-width = 295.59\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 4/2
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 145.43))
    \euterpes-bars "66.55 125.06"
    \euterpes-places "10.15 13.75 17.18 20.70 25.23 28.75 32.10 35.62 39.37 42.57 46.09 49.37 53.04 56.55 60.15 63.58 | 69.21 72.57 76.08 79.44 83.19 86.63 89.99 93.34 97.17 100.38 103.89 107.17 110.69 114.28 117.79 121.31"
    f8[ g a b] c'[ d' e' f'] g'[ a' b' c''] d''[ e'' f'' e''] |
    d''[ c'' b' a'] g'[ f' e' d'] c'[ b a g] f[ g a b] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 156.86))
    \euterpes-bars "46.20 89.17 132.13"
    \euterpes-places "6.29 8.87 11.37 14.10 16.76 18.94 21.21 23.79 26.28 28.94 31.60 33.78 36.52 38.94 41.83 44.09 | 49.02 51.52 53.94 56.28 58.70 61.05 63.62 66.04 68.62 71.36 73.78 76.36 79.79 82.21 84.79 87.45 | 91.74 94.24 96.74 99.48 102.05 104.48 106.98 109.32 112.05 114.32 116.97 119.47 122.05 124.55 127.13 129.55"
    c'8[ d' e' f'] g'[ a' b' c''] d''[ e'' f'' e''] d''[ c'' b' a'] |
    g'[ f' e' d'] c'[ b a g] f[ g a b] c'[ d' e' f'] |
    g'[ a' b' c''] d''[ e'' f'' e''] d''[ c'' b' a'] g'[ f' e' d'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 168.44))
    \euterpes-bars "56.20 108.77 131.32"
    \euterpes-places "5.98 9.26 12.15 15.35 18.55 21.60 24.80 27.93 31.99 35.11 38.24 41.28 44.56 47.53 50.58 53.47 | 58.86 61.83 64.95 68.08 71.36 74.32 77.45 80.57 83.70 86.82 89.95 92.84 96.20 99.01 102.05 105.26 | 115.88"
    c'8[ b a g] f[ g a b] c'[ d' e' f'] g'[ a' b' c''] |
    d''[ e'' f'' e''] d''[ c'' b' a'] g'[ f' e' d'] c'[ b a g] |
    f1 \bar "|."
  }
  \layout { indent = 11.99\mm short-indent = -4.32\mm line-width = 294.88\mm }
}
\pageBreak
\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(7.50 . -127.76) \fontsize #0.4 \override #'(line-width . 79.44) \justify-line { "B" "—" "A" "travailler" "successivement" "avec" "chacune" "des" "articulations" "suivantes:" }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 4/2
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 10.28))
    \euterpes-bars "62.18 116.70"
    \euterpes-places "10.08 13.44 16.64 19.76 23.98 27.11 30.39 33.43 36.56 39.68 43.12 46.24 49.45 52.73 56.01 59.21 | 64.76 68.11 71.40 74.36 77.49 81.00 84.13 87.25 90.61 93.81 96.94 100.22 103.34 106.62 109.83 113.11"
    g8[ a b c'] d'[ e' f' g'] a'[ b' c'' d''] e''[ f'' g'' f''] |
    e''[ d'' c'' b'] a'[ g' f' e'] d'[ c' b a] g[ a b c'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 22.28))
    \euterpes-bars "43.43 83.58 123.57"
    \euterpes-places "6.33 8.59 11.01 13.59 15.78 18.20 20.54 22.73 25.23 27.50 30.07 32.10 34.53 36.71 39.29 41.71 | 45.77 48.04 50.54 52.65 55.15 57.33 59.91 62.18 64.52 66.79 69.21 71.47 74.91 77.02 79.28 81.47 | 86.08 88.42 90.85 93.11 95.53 97.88 100.38 102.64 104.91 107.17 109.59 111.86 114.28 116.47 118.81 120.92"
    d'8[ e' f' g'] a'[ b' c'' d''] e''[ f'' g'' f''] e''[ d'' c'' b'] |
    a'[ g' f' e'] d'[ c' b a] g[ a b c'] d'[ e' f' g'] |
    a'[ b' c'' d''] e''[ f'' g'' f''] e''[ d'' c'' b'] a'[ g' f' e'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 34.29))
    \euterpes-bars "51.32 98.81 122.69"
    \euterpes-places "6.41 9.14 11.87 14.76 17.34 20.31 23.04 25.78 29.21 32.10 34.84 37.81 40.38 43.20 45.93 48.74 | 53.66 56.40 59.13 62.10 64.83 67.80 70.69 73.43 76.39 79.21 82.02 84.60 87.56 90.38 93.34 96.16 | 105.76"
    d'8[ c' b a] g[ a b c'] d'[ e' f' g'] a'[ b' c'' d''] |
    e''[ f'' g'' f''] e''[ d'' c'' b'] a'[ g' f' e'] d'[ c' b a] |
    g1 \bar "|."
  }
  \layout { indent = 26.28\mm short-indent = 10.58\mm line-width = 290.30\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 4/2
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 47.57))
    \euterpes-bars "62.10 116.39"
    \euterpes-places "10.31 13.51 16.87 20.07 23.36 26.56 29.76 32.65 36.09 39.21 42.42 45.54 48.82 52.18 55.46 58.82 | 64.60 67.80 71.08 74.05 77.49 80.69 83.97 87.25 90.45 93.58 96.86 100.06 103.19 106.39 109.67 112.95"
    a8[ b c' d'] e'[ f' g' a'] b'[ c'' d'' e''] f''[ g'' a'' g''] |
    f''[ e'' d'' c''] b'[ a' g' f'] e'[ d' c' b] a[ b c' d'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 59.57))
    \euterpes-bars "43.39 83.31 123.22"
    \euterpes-places "6.21 8.55 11.05 13.32 15.58 18.01 20.35 22.85 25.19 27.69 29.96 32.07 34.49 36.75 39.10 41.36 | 45.89 48.23 50.58 53.00 55.34 57.53 60.19 62.53 64.79 67.14 69.48 71.90 74.32 76.59 78.85 81.12 | 86.12 88.31 90.73 93.15 95.41 97.68 100.10 102.21 104.94 106.98 109.48 111.74 114.01 116.35 118.85 121.27"
    e'8[ f' g' a'] b'[ c'' d'' e''] f''[ g'' a'' g''] f''[ e'' d'' c''] |
    b'[ a' g' f'] e'[ d' c' b] a[ b c' d'] e'[ f' g' a'] |
    b'[ c'' d'' e''] f''[ g'' a'' g''] f''[ e'' d'' c''] b'[ a' g' f'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 71.54))
    \euterpes-bars "51.05 98.70 122.26"
    \euterpes-places "6.21 8.94 11.76 14.65 17.54 20.35 23.16 25.89 28.86 31.60 34.49 37.22 40.11 42.92 45.89 48.63 | 53.70 56.51 59.40 62.22 65.03 68.08 70.89 73.62 76.43 79.32 82.21 84.87 87.76 90.57 93.31 96.27 | 105.57"
    e'8[ d' c' b] a[ b c' d'] e'[ f' g' a'] b'[ c'' d'' e''] |
    f''[ g'' a'' g''] f''[ e'' d'' c''] b'[ a' g' f'] e'[ d' c' b] |
    a1 \bar "|."
  }
  \layout { indent = 25.93\mm short-indent = 10.67\mm line-width = 289.42\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 4/2
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 84.91))
    \euterpes-bars "61.94 116.23"
    \euterpes-places "10.39 13.75 16.95 20.31 23.28 26.48 29.76 32.96 36.17 39.60 42.57 46.01 48.90 52.02 55.38 58.66 | 64.29 67.49 71.08 74.21 77.49 80.61 83.82 87.02 90.38 93.50 96.63 99.91 102.95 106.31 109.51 112.87"
    b8[ c' d' e'] f'[ g' a' b'] c''[ d'' e'' f''] g''[ a'' b'' a''] |
    g''[ f'' e'' d''] c''[ b' a' g'] f'[ e' d' c'] b[ c' d' e'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 97.79))
    \euterpes-bars "43.47 83.39 122.99"
    \euterpes-places "6.44 8.63 10.90 13.40 15.58 18.08 20.43 22.77 25.19 27.46 29.80 31.99 34.41 36.67 39.17 41.28 | 45.89 48.08 50.27 52.61 55.34 57.45 59.95 62.29 64.72 66.98 69.48 71.82 74.17 76.36 78.78 81.12 | 86.35 88.54 90.65 92.99 95.57 97.84 100.10 102.37 104.94 107.37 109.71 111.97 114.32 116.51 118.85 121.04"
    f'8[ g' a' b'] c''[ d'' e'' f''] g''[ a'' b'' a''] g''[ f'' e'' d''] |
    c''[ b' a' g'] f'[ e' d' c'] b[ c' d' e'] f'[ g' a' b'] |
    c''[ d'' e'' f''] g''[ a'' b'' a''] g''[ f'' e'' d''] c''[ b' a' g'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 110.73))
    \euterpes-bars "51.20 98.85 122.02"
    \euterpes-places "6.21 9.10 11.83 14.57 17.54 20.50 23.16 25.97 28.78 31.67 34.49 37.22 40.19 43.00 45.74 48.47 | 53.70 56.59 59.40 62.53 65.26 68.15 71.04 73.78 76.59 79.25 82.29 85.10 88.07 91.04 93.70 96.59 | 105.26"
    f'8[ e' d' c'] b[ c' d' e'] f'[ g' a' b'] c''[ d'' e'' f''] |
    g''[ a'' b'' a''] g''[ f'' e'' d''] c''[ b' a' g'] f'[ e' d' c'] |
    b1 \bar "|."
  }
  \layout { indent = 25.93\mm short-indent = 10.67\mm line-width = 288.89\mm }
}
\noPageBreak
\score {
  \new Staff \with { \magnifyStaff #0.66 } \fixed c' {
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 133.96))
    \euterpes-bars "42.73 78.70 114.09 150.07 184.92"
    \euterpes-places "9.94 12.31 15.15 17.63 20.36 22.84 26.98 29.59 32.19 34.80 37.28 39.88 | 46.51 49.00 51.72 54.44 57.05 59.41 63.08 65.69 68.17 70.66 73.26 75.63 | 81.78 84.27 86.99 89.47 92.32 95.04 98.82 101.31 104.15 106.75 109.24 111.73 | 117.52 119.89 122.61 124.98 127.82 130.31 134.33 137.05 139.66 142.26 144.86 147.23 | 153.62 155.63 158.00 160.37 163.09 165.34 169.60 172.20 174.81 177.65 180.13 182.74"
    \time 6/8 c16[(-\tweak extra-offset #'(-1.4 . 0.2) ^\markup \bold \fontsize #2 "1" d e f g a] b[ c' d' e' f' g']) \bar "||" \noBreak
    c16[(-\tweak extra-offset #'(-1.4 . 0.2) ^\markup \bold \fontsize #2 "2" d e f g a]) b[( c' d' e' f' g']) \bar "||" \noBreak
    c16[(-\tweak extra-offset #'(-1.4 . 0.2) ^\markup \bold \fontsize #2 "3" d e f) g-. a]-. b[( c' d' e') f'-. g']-. \bar "||" \noBreak
    c16[-.-\tweak extra-offset #'(-1.4 . 0.2) ^\markup \bold \fontsize #2 "4" d-. e( f g a]) b[-. c'-. d'( e' f' g']) \bar "||" \noBreak
    c16[(-\tweak extra-offset #'(-1.4 . 0.2) ^\markup \bold \fontsize #2 "5" d) e-. f-. g-. a]-. b[( c') d'-. e'-. f'-. g']-. \bar "||"
  }
  \layout { indent = 11.11\mm short-indent = 11.11\mm line-width = 288.71\mm }
}
\noPageBreak
\score {
  \new Staff \with { \magnifyStaff #0.66 } \fixed c' {
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 142.30))
    \euterpes-bars "42.02 77.40 115.75 150.90 185.16"
    \euterpes-places "10.30 12.78 15.39 17.87 20.71 23.08 26.98 29.47 32.07 34.68 37.16 39.53 | 45.21 47.70 50.30 53.02 55.86 58.35 62.02 64.74 67.11 69.59 72.20 74.56 | 83.79 86.28 89.00 91.49 94.33 96.93 100.60 103.20 105.93 108.41 110.78 113.03 | 119.42 121.79 124.15 126.76 129.24 131.49 135.16 137.64 140.13 142.73 145.34 147.94 | 154.21 156.46 158.95 161.43 164.16 166.52 170.19 172.68 174.93 177.65 180.13 182.62"
    \time 2/4 \set Timing.measureLength = #3/4 c16[(-\tweak extra-offset #'(-1.4 . 0.2) ^\markup \bold \fontsize #2 "6" d \innerEnd e) \innerStart f( g a]) b[( c' \innerEnd d') \innerStart e'( f' g']) \bar "||" \noBreak
    c16[(-\tweak extra-offset #'(-1.4 . 0.2) ^\markup \bold \fontsize #2 "7" d \innerEnd e) \innerStart f-. g-. a]-. b[( c' \innerEnd d') \innerStart e'-. f'-. g']-. \bar "||" \noBreak
    \time 6/8 c16[(-\tweak extra-offset #'(-1.4 . 0.2) ^\markup \bold \fontsize #2 "8" d) e( f) g( a]) b[( c') d'( e') f'( g']) \bar "||" \noBreak
    c16[-.-\tweak extra-offset #'(-1.4 . 0.2) ^\markup \bold \fontsize #2 "9" d( e) f( g) a]( b[) c'( d') e'( f') g']\laissezVibrer \bar "||" \noBreak
    c16[-.-\tweak extra-offset #'(-1.4 . 0.2) ^\markup \bold \fontsize #2 "10" d-. e-. f-. g-. a]-. b[-. c'-. d'-. e'-. f'-. g']-. \bar "||"
  }
  \layout { indent = 10.58\mm short-indent = 10.58\mm line-width = 288.53\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \once \override Staff.TimeSignature.stencil = #ly:text-interface::print \once \override Staff.TimeSignature.text = \markup \concat { \compound-meter #'(2 4) \hspace #0.8 \compound-meter #'(6 8) } \time 6/8
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 154.13))
    \euterpes-bars "45.62 80.69 115.84"
    \euterpes-places "12.89 15.54 18.20 20.93 23.67 26.32 30.15 32.73 35.46 38.12 41.01 43.51 | 48.66 51.40 53.98 56.63 59.21 61.87 64.68 67.26 69.99 72.64 75.38 77.64 | 83.50 86.16 88.89 91.63 94.44 96.78 99.52 102.17 105.06 107.72 110.53 113.11"
    c16[ d \innerEnd e \innerStart f g a] b[ c' \innerEnd d' \innerStart e' f' g'] |
    a'[ b' \innerEnd c'' \innerStart b' a' g'] f'[ e' \innerEnd d' \innerStart c' b a] |
    g[ f \innerEnd e \innerStart d c d] e[ f \innerEnd g \innerStart a b c'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 164.93))
    \euterpes-bars "31.01 58.12 85.06 112.17 122.28"
    \euterpes-places "6.64 8.59 10.55 12.73 14.69 16.72 18.67 20.70 22.97 24.92 27.11 29.14 | 33.51 35.46 37.65 39.60 41.71 43.67 45.85 47.88 49.99 51.87 54.13 56.16 | 60.69 62.72 64.76 66.79 68.90 71.00 73.11 75.22 77.41 79.28 81.32 83.27 | 87.64 89.67 91.63 93.74 95.84 97.80 99.83 101.86 104.12 106.16 108.19 110.30 | 115.29"
    d'16[ e' \innerEnd f' \innerStart g' a' b'] c''[ b' \innerEnd a' \innerStart g' f' e'] |
    d'[ c' \innerEnd b \innerStart a g f] e[ d \innerEnd c \innerStart d e f] |
    g[ a \innerEnd b \innerStart c' d' e'] f'[ g' \innerEnd a' \innerStart b' c'' b'] |
    a'[ g' \innerEnd f' \innerStart e' d' c'] b[ a \innerEnd g \innerStart f e d] |
    c2 \bar "||"
  }
  \layout { indent = 26.45\mm short-indent = 10.41\mm line-width = 288.53\mm }
}
\pageBreak
\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(3.59 . -151.51) \fontsize #0.6 \override #'(line-width . 97.41) \justify-line { "Travailler" "les" "Exercices" "ci-dessus" "en" "y" "ajoutant" "successivement" "les" "altérations" "suivantes:" }
  \translate #'(2.66 . -166.35) \fontsize #0.3 "Exemples"
  \translate #'(71.32 . -172.75) \fontsize #0.4 \italic "etc…"
  \translate #'(124.28 . -173.54) \fontsize #0.1 \italic "etc…"
  \translate #'(46.63 . -161.43) \draw-line #'(0.00 . -0.78)
  \translate #'(46.63 . -162.21) \draw-line #'(19.68 . 0.00)
  \translate #'(66.32 . -162.21) \draw-line #'(0.00 . 0.78)
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \omit Staff.TimeSignature \time 6/8
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 5.53))
    \euterpes-bars "36.75 69.33 101.51 132.91"
    \euterpes-places "7.23 9.57 12.07 14.72 16.99 19.33 22.77 25.11 27.53 29.80 32.38 34.72 | 39.10 41.44 44.09 46.36 48.94 51.28 54.17 56.59 59.17 61.36 64.01 66.51 | 72.29 74.56 77.14 79.25 81.82 84.17 86.82 89.17 91.67 94.01 96.51 99.01 | 104.09 106.66 109.16 111.66 114.24 116.51 118.85 121.04 123.93 126.35 128.77 130.88"
    d16[ e \innerEnd f \innerStart g a b] c'[ d' \innerEnd e' \innerStart f' g' a'] |
    b'[ c'' \innerEnd d'' \innerStart c'' b' a'] g'[ f' \innerEnd e' \innerStart d' c' b] |
    a[ g \innerEnd f \innerStart e d e] f[ g \innerEnd a \innerStart b c' d'] |
    e'[ f' \innerEnd g' \innerStart a' b' c''] d''[ c'' \innerEnd b' \innerStart a' g' f'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 15.78))
    \euterpes-bars "41.67 78.62 115.65 132.24"
    \euterpes-places "7.15 9.88 12.93 15.51 18.40 21.13 24.25 26.91 30.03 32.61 35.66 38.63 | 44.33 46.98 50.03 52.77 55.73 58.55 61.36 64.09 66.83 69.64 72.68 75.34 | 81.35 83.93 86.98 89.63 92.68 95.49 98.46 100.96 103.93 106.51 109.40 112.13 | 119.94"
    e'16[ d' \innerEnd c' \innerStart b a g] f[ e \innerEnd d \innerStart e f g] |
    a[ b \innerEnd c' \innerStart d' e' f'] g'[ a' \innerEnd b' \innerStart c'' d'' c''] |
    b'[ a' \innerEnd g' \innerStart f' e' d'] c'[ b \innerEnd a \innerStart g f e] |
    d2 \bar "||"
  }
  \layout { indent = 0.09\mm short-indent = 0.09\mm line-width = 300.70\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \omit Staff.TimeSignature \time 6/8
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.00))
    \euterpes-bars "36.52 69.01 101.35 132.91"
    \euterpes-places "6.99 9.57 11.91 14.41 16.83 19.02 22.38 24.80 27.22 29.72 32.14 34.56 | 39.41 41.83 44.17 46.67 49.33 51.75 54.25 56.51 58.94 61.20 63.70 66.20 | 71.59 74.01 76.36 78.54 81.04 83.46 87.06 89.48 91.90 94.32 96.74 99.16 | 104.09 106.58 109.16 111.58 114.08 116.43 118.69 121.11 123.61 126.04 128.69 131.03"
    e16[ f \innerEnd g \innerStart a b c'] d'[ e' \innerEnd f' \innerStart g' a' b'] |
    c''[ d'' \innerEnd e'' \innerStart d'' c'' b'] a'[ g' \innerEnd f' \innerStart e' d' c'] |
    b[ a \innerEnd g \innerStart f e f] g[ a \innerEnd b \innerStart c' d' e'] |
    f'[ g' \innerEnd a' \innerStart b' c'' d''] e''[ d'' \innerEnd c'' \innerStart b' a' g'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 36.68))
    \euterpes-bars "41.28 78.39 115.10 132.24"
    \euterpes-places "6.91 9.73 12.62 15.35 18.24 21.21 24.18 26.91 29.64 32.61 35.35 38.00 | 44.09 46.83 49.80 52.69 55.50 58.23 61.12 64.09 66.59 69.79 72.29 75.11 | 80.96 83.78 86.59 89.40 92.29 95.34 97.99 100.96 103.77 106.58 109.16 111.97 | 119.24"
    f'16[ e' \innerEnd d' \innerStart c' b a] g[ f \innerEnd e \innerStart f g a] |
    b[ c' \innerEnd d' \innerStart e' f' g'] a'[ b' \innerEnd c'' \innerStart d'' e'' d''] |
    c''[ b' \innerEnd a' \innerStart g' f' e'] d'[ c' \innerEnd b \innerStart a g f] |
    e2 \bar "||"
  }
  \layout { indent = 0.09\mm short-indent = 0.09\mm line-width = 300.70\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \omit Staff.TimeSignature \time 6/8
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 47.36))
    \euterpes-bars "36.21 68.70 100.73 132.91"
    \euterpes-places "6.76 9.18 11.68 14.10 16.52 18.86 22.07 24.57 27.07 29.25 31.52 33.94 | 39.10 41.44 43.78 46.05 48.78 51.20 53.86 56.20 58.70 61.20 63.70 65.97 | 71.20 73.70 76.28 78.62 80.89 83.31 86.82 89.24 91.59 93.93 96.35 98.70 | 103.69 105.96 108.38 110.96 113.15 115.80 118.38 120.72 123.22 125.57 127.99 130.41"
    f16[ g \innerEnd a \innerStart b c' d'] e'[ f' \innerEnd g' \innerStart a' b' c''] |
    d''[ e'' \innerEnd f'' \innerStart e'' d'' c''] b'[ a' \innerEnd g' \innerStart f' e' d'] |
    c'[ b \innerEnd a \innerStart g f g] a[ b \innerEnd c' \innerStart d' e' f'] |
    g'[ a' \innerEnd b' \innerStart c'' d'' e''] f''[ e'' \innerEnd d'' \innerStart c'' b' a'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 58.40))
    \euterpes-bars "40.97 78.00 114.79 132.24"
    \euterpes-places "6.68 9.33 12.22 14.96 17.93 20.74 23.71 26.36 29.18 31.91 34.88 37.61 | 43.78 46.75 49.56 52.30 55.03 58.08 60.97 63.78 66.59 69.56 72.37 75.11 | 80.81 83.78 86.59 89.24 92.13 94.87 98.07 100.65 103.38 106.19 108.93 111.74 | 118.85"
    g'16[ f' \innerEnd e' \innerStart d' c' b] a[ g \innerEnd f \innerStart g a b] |
    c'[ d' \innerEnd e' \innerStart f' g' a'] b'[ c'' \innerEnd d'' \innerStart e'' f'' e''] |
    d''[ c'' \innerEnd b' \innerStart a' g' f'] e'[ d' \innerEnd c' \innerStart b a g] |
    f2 \bar "||"
  }
  \layout { indent = 0.09\mm short-indent = 0.09\mm line-width = 300.70\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \omit Staff.TimeSignature \time 6/8
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 69.93))
    \euterpes-bars "36.13 68.47 100.65 132.91"
    \euterpes-places "6.60 9.10 11.44 13.94 16.21 18.71 21.36 23.71 26.28 28.63 31.21 33.78 | 39.02 41.44 43.70 46.13 48.55 50.89 53.55 55.97 58.55 60.73 63.23 65.65 | 71.12 73.70 76.28 78.62 81.12 83.54 85.89 88.38 90.88 93.23 95.65 98.31 | 103.30 105.80 108.46 110.88 113.46 115.88 118.30 120.57 122.99 125.33 127.83 130.33"
    g16[ a \innerEnd b \innerStart c' d' e'] f'[ g' \innerEnd a' \innerStart b' c'' d''] |
    e''[ f'' \innerEnd g'' \innerStart f'' e'' d''] c''[ b' \innerEnd a' \innerStart g' f' e'] |
    \stemDown d'[ c' \innerEnd b \innerStart a g a] \stemNeutral b[ c' \innerEnd d' \innerStart e' f' g'] |
    a'[ b' \innerEnd c'' \innerStart d'' e'' f''] g''[ f'' \innerEnd e'' \innerStart d'' c'' b'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 81.88))
    \euterpes-bars "40.58 77.68 114.47 132.24"
    \euterpes-places "6.52 9.49 12.22 15.04 17.93 20.74 23.71 26.36 29.25 32.14 35.03 37.77 | 43.63 46.59 49.48 52.14 54.87 57.76 60.89 63.47 66.43 69.25 72.06 74.87 | 80.81 83.39 86.12 88.85 91.74 94.56 97.60 100.41 103.23 106.04 108.85 111.58 | 118.77"
    a'16[ g' \innerEnd f' \innerStart e' d' c'] b[ a \innerEnd g \innerStart a b c'] |
    d'[ e' \innerEnd f' \innerStart g' a' b'] c''[ d'' \innerEnd e'' \innerStart f'' g'' f''] |
    e''[ d'' \innerEnd c'' \innerStart b' a' g'] f'[ e' \innerEnd d' \innerStart c' b a] |
    g2 \bar "||"
  }
  \layout { indent = 0.09\mm short-indent = 0.09\mm line-width = 300.70\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \omit Staff.TimeSignature \time 6/8
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 93.91))
    \euterpes-bars "35.74 68.15 100.26 132.91"
    \euterpes-places "6.44 8.87 11.68 14.02 16.36 18.71 21.29 23.55 26.13 28.55 31.05 33.47 | 38.55 41.05 43.55 45.97 48.47 51.12 53.78 56.20 58.47 61.12 63.78 66.20 | 71.12 73.47 76.04 78.23 80.81 83.23 85.73 88.15 90.49 92.92 95.34 97.76 | 102.84 105.41 108.38 110.80 113.22 115.65 118.22 120.49 122.91 125.10 127.60 129.71"
    a16[ b \innerEnd c' \innerStart d' e' f'] g'[ a' \innerEnd b' \innerStart c'' d'' e''] |
    f''[ g'' \innerEnd a'' \innerStart g'' f'' e''] d''[ c'' \innerEnd b' \innerStart a' g' f'] |
    e'[ d' \innerEnd c' \innerStart b a b] c'[ d' \innerEnd e' \innerStart f' g' a'] |
    b'[ c'' \innerEnd d'' \innerStart e'' f'' g''] a''[ g'' \innerEnd f'' \innerStart e'' d'' c''] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 106.62))
    \euterpes-bars "40.42 77.37 114.24 132.24"
    \euterpes-places "6.29 8.94 11.99 14.72 17.69 20.50 23.55 26.13 29.10 31.75 34.72 37.53 | 43.55 46.13 49.17 51.83 54.56 57.45 60.42 63.31 66.20 69.09 71.82 74.95 | 80.42 83.07 85.89 88.70 91.67 94.56 97.37 100.10 102.91 105.65 108.46 111.27 | 118.54"
    b'16[ a' \innerEnd g' \innerStart f' e' d'] c'[ b \innerEnd a \innerStart b c' d'] |
    e'[ f' \innerEnd g' \innerStart a' b' c''] d''[ e'' \innerEnd f'' \innerStart g'' a'' g''] |
    f''[ e'' \innerEnd d'' \innerStart c'' b' a'] g'[ f' \innerEnd e' \innerStart d' c' b] |
    a2 \bar "||"
  }
  \layout { indent = 0.09\mm short-indent = 0.09\mm line-width = 300.70\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \omit Staff.TimeSignature \time 6/8
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 119.53))
    \euterpes-bars "35.42 70.03 99.87 132.91"
    \euterpes-places "5.98 8.55 11.05 13.63 16.05 18.40 21.05 23.55 25.89 28.39 30.66 32.92 | 38.16 40.58 43.08 45.50 48.00 50.50 52.84 55.34 57.69 60.03 62.53 65.03 | 70.73 72.84 75.42 77.84 80.42 82.99 85.49 87.99 90.26 92.76 95.18 97.76 | 102.44 104.94 107.60 110.02 112.68 115.26 117.68 119.79 122.13 124.47 127.05 129.63"
    b16[ c' \innerEnd d' \innerStart e' f' g'] a'[ b' \innerEnd c'' \innerStart d'' e'' f''] |
    g''[ a'' \innerEnd b'' \innerStart a'' g'' f''] e''[ d'' \innerEnd c'' \innerStart b' a' g'] |
    f'[ e' \innerEnd d' \innerStart c' b c'] d'[ e' \innerEnd f' \innerStart g' a' b'] |
    c''[ d'' \innerEnd e'' \innerStart f'' g'' a''] b''[ a'' \innerEnd g'' \innerStart f'' e'' d''] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 132.76))
    \euterpes-bars "40.11 76.98 113.85 131.11"
    \euterpes-places "6.05 8.55 11.44 14.10 17.22 20.04 23.08 25.89 28.86 31.60 34.56 37.30 | 43.08 45.81 48.31 51.44 54.25 57.30 60.26 62.84 65.73 68.62 71.43 74.01 | 79.87 82.76 85.73 88.54 91.59 94.40 97.21 100.02 102.76 105.41 108.30 111.12 | 118.38"
    c''16[ b' \innerEnd a' \innerStart g' f' e'] d'[ c' \innerEnd b \innerStart c' d' e'] |
    f'[ g' \innerEnd a' \innerStart b' c'' d''] e''[ f'' \innerEnd g'' \innerStart a'' b'' a''] |
    g''[ f'' \innerEnd e'' \innerStart d'' c'' b'] a'[ g' \innerEnd f' \innerStart e' d' c'] |
    b2 \bar "|."
  }
  \layout { indent = 0.09\mm short-indent = 0.09\mm line-width = 300.70\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \omit Staff.TimeSignature \set Staff.printKeyCancellation = ##f
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 156.29))
    \euterpes-bars "12.30 22.46 33.71 45.89 59.48 74.25 87.84 100.18 111.58 121.90 130.60"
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
  \layout { indent = 0.09\mm short-indent = 0.09\mm line-width = 297.00\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \once \override Staff.TimeSignature.stencil = #ly:text-interface::print \once \override Staff.TimeSignature.text = \markup \compound-meter #'(2 4) \time 6/8
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 168.02))
    \euterpes-bars "38.20 68.78"
    \euterpes-places "9.30 11.56 13.98 16.17 18.51 20.78 24.76 27.03 29.45 31.64 33.90 36.17 | 40.38 43.51 45.93 48.04 50.46 52.57 54.91 57.10 59.37 61.32 64.21 66.55"
    c16[ d \innerEnd e \innerStart f g a] bes[ c' \innerEnd d' \innerStart e' f' g'] | \noBreak
    a'[ bes' \innerEnd c'' \innerStart bes' a' g'] f'[ e' \innerEnd d' \innerStart c' bes a] \bar "||"
  }
  \layout { indent = 0.71\mm short-indent = 0.71\mm line-width = 158.02\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \once \override Staff.TimeSignature.stencil = #ly:text-interface::print \once \override Staff.TimeSignature.text = \markup \compound-meter #'(2 4) \time 6/8
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 170.08))
    \euterpes-bars "36.98"
    \euterpes-places "9.69 11.87 15.00 17.03 19.45 21.40 24.45 26.48 28.59 31.48 33.51 35.70"
    c16[ d \innerEnd es \innerStart f g a] bes[ c' \innerEnd d' \innerStart es' f' g'] \bar "||"
  }
  \layout { indent = 191.89\mm short-indent = 191.89\mm line-width = 277.42\mm }
}
