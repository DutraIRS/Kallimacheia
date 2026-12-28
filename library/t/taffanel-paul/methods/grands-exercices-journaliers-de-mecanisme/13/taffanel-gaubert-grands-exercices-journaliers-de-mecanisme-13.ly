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
% Exercise 13: printed pages 128 to 129. Places are the scan's.
#(set-global-staff-size 25.7)

\paper {
  paper-width = 317.00\mm
  paper-height = 420\mm
  left-margin = 8.00\mm
  right-margin = 8.65\mm
  line-width = 300.35\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 0\mm
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 128
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #8.0 \lower #8.4 \bold \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \raise #8.44 \with-dimensions #'(0 . 0) #'(-8.44 . 0) \fill-line { \line { \hspace #68.58 \bold \fontsize #-2.5 "A. L. 16588" } "" }
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #5.9 \bold \fromproperty #'page:page-number-string \hspace #6.0 } } % printed page number
  oddFooterMarkup = \markup \raise #10.78 \with-dimensions #'(0 . 0) #'(-10.78 . 0) \fill-line { \line { \hspace #62.02 \bold \fontsize #-2.5 "A. L. 16588" } "" }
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
  \translate #'(14.53 . -10.20) \concat { \concat { \fontsize #3 "E. J. " \fontsize #5 \bold "13" } \fontsize #0.5 \line { \bold " — " \bold \italic "ARPÈGES BRISÉS" } }
  \translate #'(12.81 . -16.14) \fontsize #0.3 \override #'(line-width . 73.97) \justify-line { "A" "travailler" "successivement" "avec" "chacune" "des" "articulations" "suivantes:" }
}
\noPageBreak
\score {
  \new Staff \with { \omit StaffSymbol \omit Clef \hide NoteHead \magnifyStaff #0.7 } \fixed c' {
    \override Beam.positions = #'(2 . 2) \override Script.extra-offset = #'(0.6 . 0) \override Slur.extra-offset = #'(0.6 . 0.5)
    \stemUp \slurDown \bar "||-start"
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 21.06))
    \euterpes-bars "31.69 87.60 144.96 174.30"
    \euterpes-places "4.43 6.82 8.85 11.28 13.51 15.70 18.15 20.23 22.45 24.67 26.89 28.87 | 34.33 36.48 38.53 40.62 42.78 45.05 47.61 49.73 51.73 53.93 56.14 58.21 60.67 62.85 64.88 67.29 69.33 71.49 74.06 75.82 78.04 80.39 82.63 84.77 | 90.69 92.86 95.02 97.30 99.53 101.51 104.08 106.21 108.28 110.51 112.73 114.90 117.58 119.46 121.68 123.93 126.14 128.40 131.08 133.26 135.47 137.51 139.91 141.91 | 147.60 149.60 151.79 154.00 156.22 158.20 161.21 163.47 165.64 168.05 170.30 172.48"
    \once \override Staff.TimeSignature.extra-offset = #'(-1 . 0) \time 12/8 \set Timing.measureLength = #3/4 e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "1" e e e e e] e[ e e e e e]) \bar "||" \noBreak
    \set Timing.measureLength = #3/2 e16[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "2" e( e e e e] e[) e( e e e e] e[) e( e e e e] e[) \shape #'((0 . 0) (0 . 0) (1.7 . 0) (1.7 . 0)) Slur e( e e e e]) \bar "||" \noBreak
    e16[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "3" e( e) e( e) e]-. e[-. e( e) e( e) e]-. e[-. e( e) e( e) e]-. e[-. e( e) e( e) e]-. \bar "||" \noBreak
    \set Timing.measureLength = #3/4 e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "4" e e e) e-. e]-. e[( e e e) e-. e]-. \bar "||"
  }
  \layout { indent = 19.40\mm short-indent = 19.40\mm line-width = 298.80\mm \context { \Score \barsFirst } }
}
\noPageBreak
\score {
  \new Staff \with { \omit StaffSymbol \omit Clef \hide NoteHead \magnifyStaff #0.7 } \fixed c' {
    \override Beam.positions = #'(2 . 2) \override Script.extra-offset = #'(0.6 . 0) \override Slur.extra-offset = #'(0.6 . 0.5)
    \stemUp \slurDown \bar "||-start"
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 30.07))
    \euterpes-bars "28.79 58.03 87.15 115.72 146.29 174.75"
    \euterpes-places "2.64 4.76 6.84 8.86 11.08 13.24 15.48 17.55 19.56 21.58 23.78 25.85 | 31.66 33.81 35.85 37.95 40.27 42.15 44.60 46.77 48.84 51.01 53.22 55.20 | 60.89 62.87 65.09 67.25 69.37 71.49 73.84 75.85 78.04 80.34 82.38 84.55 | 89.46 91.54 93.58 95.82 97.99 100.06 102.40 104.49 106.70 108.91 110.95 113.12 | 120.15 122.11 124.31 126.55 128.58 130.64 133.09 135.25 137.29 139.50 141.71 143.69 | 149.16 151.33 153.36 155.52 157.79 159.76 162.33 164.49 166.66 168.82 170.99 173.15"
    \once \omit Staff.TimeSignature \set Timing.measureLength = #3/4 e16[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "5" e-. e( e e e]) e[-. e-. e( e e e]) \bar "||" \noBreak
    e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "6" e) e-. e-. e-. e]-. e[( e) e-. e-. e-. e]-. \bar "||" \noBreak
    e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "7" e) e( e) e( e]) e[( e) e( e) e( e]) \bar "||" \noBreak
    e16[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "8" e( e) e( e) e]( e[) e( e) e( e) e]\laissezVibrer \bar "||" \noBreak
    \numericTimeSignature \time 4/4 \set Timing.measureLength = #3/4 e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "9" e \innerEnd e) \innerStart e( e e]) e[( e \innerEnd e) \innerStart e( e e]) \bar "||" \noBreak
    e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "10" e \innerEnd e) \innerStart e-. e-. e]-. e[( e \innerEnd e) \innerStart e-. e-. e]-. \bar "||"
  }
  \layout { indent = 18.69\mm short-indent = 18.69\mm line-width = 298.80\mm \context { \Score \barsFirst } }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 12/8
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 40.46))
    \euterpes-bars "114.04"
    \euterpes-places "12.03 16.40 20.70 24.68 29.06 33.12 37.34 41.79 45.77 50.15 54.37 58.66 62.80 67.10 71.40 75.61 79.83 84.05 88.50 92.88 97.02 101.39 105.76 110.37"
    b16[ fis' dis' a' fis' b'] a'[ dis'' b' fis'' dis'' a''] fis''[ a'' dis'' fis'' b' dis''] a'[ b' fis' a' dis' fis'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 5.43) (Y-offset . 53.05))
    \euterpes-bars "63.23 123.54"
    \euterpes-places "5.04 8.01 11.37 13.63 16.05 18.40 20.74 23.16 25.50 28.47 30.74 33.32 35.74 38.08 40.19 42.77 45.03 47.53 49.72 52.22 54.48 57.06 59.01 61.36 | 65.65 68.78 71.51 73.86 76.04 78.46 80.81 83.07 85.49 87.84 90.18 92.52 95.02 97.52 99.79 102.21 104.32 106.82 109.08 111.58 114.01 116.58 118.69 120.96"
    b16[ fis' d'! a' fis' b'] a'[ d''! b' fis'' d'' a''] fis''[ a'' d'' fis'' b' d''] a'[ b' fis' a' d' fis'] |
    b[ f'! d' a' f' b'] a'[ d'' b' f''! d'' a''] f''[ a'' d'' f'' b' d''] a'[ b' f' a' d' f'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 5.43) (Y-offset . 64.33))
    \euterpes-bars "62.06 123.54"
    \euterpes-places "5.12 7.23 9.73 12.93 15.19 17.38 19.88 22.22 24.57 26.83 29.10 32.14 34.80 37.22 39.25 41.83 44.02 46.44 48.55 50.97 53.00 55.50 57.69 60.03 | 64.48 66.75 69.25 72.37 74.71 77.53 79.79 82.06 84.48 86.90 89.24 92.45 94.79 97.29 99.48 102.21 104.24 106.66 108.85 111.35 113.46 116.19 118.30 120.72"
    b16[ f' d' as' f' b'] as'[ d'' b' f'' d'' as''] f''[ as'' d'' f'' b' d''] as'[ b' f' as' d' f'] |
    bes[ f' d' as' f' bes'] as'[ d'' bes' f'' d'' as''] f''[ as'' d'' f'' bes' d''] as'[ bes' f' as' d' f'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 5.43) (Y-offset . 76.79))
    \euterpes-bars "62.22 123.54"
    \euterpes-places "5.59 7.77 10.90 13.94 15.90 18.32 20.58 23.63 26.05 28.39 30.74 33.71 35.97 38.55 40.89 43.16 45.19 47.53 49.56 51.91 54.09 56.59 58.31 60.58 | 64.64 66.59 69.79 72.84 75.11 78.15 80.73 83.62 85.96 88.07 90.42 93.31 95.65 98.31 100.41 102.84 104.87 107.44 109.55 111.82 114.01 116.43 118.54 120.96"
    bes16[ f' des' as' f' bes'] as'[ des'' bes' f'' des'' as''] f''[ as'' des'' f'' bes' des''] as'[ bes' f' as' des' f'] |
    ais[ e' cis' gis' e' ais'] gis'[ cis'' ais' e'' cis'' gis''] e''[ gis'' cis'' e'' ais' cis''] gis'[ ais' e' gis' cis' e'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 5.43) (Y-offset . 90.19))
    \euterpes-bars "63.62 123.54"
    \euterpes-places "5.59 7.85 11.21 14.49 16.68 19.72 21.99 25.11 27.46 29.64 32.07 34.49 36.91 39.41 41.36 43.94 46.05 48.47 50.50 53.00 55.11 57.45 59.48 61.67 | 66.28 68.39 71.67 73.86 76.04 78.23 80.73 83.85 86.04 88.31 90.73 93.07 95.26 97.84 99.79 102.29 104.40 106.98 109.08 111.51 113.69 116.19 118.46 120.88"
    ais16[ e' cis' g'! e' ais'] g'[ cis'' ais' e'' cis'' g''!] e''[ g'' cis'' e'' ais' cis''] g'[ ais' e' g' cis' e'] |
    a![ e' cis' g' e' a'] g'[ cis'' a' e'' cis'' g''] e''[ g'' cis'' e'' a' cis''] g'[ a' e' g' cis' e'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 5.43) (Y-offset . 103.29))
    \euterpes-bars "62.69 123.54"
    \euterpes-places "5.74 7.77 11.44 13.63 15.97 18.32 21.05 23.39 25.74 27.93 30.42 32.46 34.88 37.30 39.49 41.99 44.25 46.83 48.94 51.44 53.62 56.05 58.31 60.73 | 65.19 68.00 70.65 72.92 75.50 77.84 80.34 82.45 84.79 88.07 90.65 92.92 95.41 97.91 100.02 102.60 104.79 107.13 109.55 112.05 114.08 116.58 118.77 121.04"
    a16[ e' c'! g' e' a'] g'[ c''! a' e'' c'' g''] e''[ g'' c'' e'' a' c''] g'[ a' e' g' c' e'] |
    a[ es' c' g' es' a'] g'[ c'' a' es'' c'' g''] es''[ g'' c'' es'' a' c''] g'[ a' es' g' c' es'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 5.43) (Y-offset . 114.79))
    \euterpes-bars "62.76 123.54"
    \euterpes-places "5.82 9.02 11.29 14.41 16.68 18.71 21.05 23.32 25.74 28.55 30.89 33.86 36.44 38.86 40.97 43.39 45.42 47.77 49.64 52.06 54.02 56.44 58.39 60.65 | 65.34 67.92 70.42 73.39 75.73 78.70 81.20 83.31 85.65 88.62 90.96 94.17 96.51 98.93 100.96 103.46 105.41 107.99 110.02 112.44 114.40 116.66 118.93 121.11"
    a16[ es' c' ges' es' a'] ges'[ c'' a' es'' c'' ges''] es''[ ges'' c'' es'' a' c''] ges'[ a' es' ges' c' es'] |
    as[ es' c' ges' es' as'] ges'[ c'' as' es'' c'' ges''] es''[ ges'' c'' es'' as' c''] ges'[ as' es' ges' c' es'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 5.43) (Y-offset . 127.34))
    \euterpes-bars "65.19 123.54"
    \euterpes-places "6.13 9.02 12.22 15.35 17.61 20.43 24.10 26.75 29.18 32.14 34.49 37.77 40.19 42.45 44.64 46.98 48.94 51.36 53.39 55.73 57.53 59.72 61.51 63.47 | 67.61 69.56 71.98 75.11 77.29 80.34 82.76 84.64 87.21 89.40 91.74 94.71 96.98 99.40 101.90 104.16 106.12 108.30 110.65 112.83 114.94 117.21 119.55 121.58"
    as16[ es' ces' ges' es' as'] ges'![ ces'' as' es'' ces'' ges''] es''[ ges'' ces'' es'' as' ces''] ges'[ as' es' ges' ces' es'] |
    gis[ d' b fis' d' gis'] fis'[ b' gis' d'' b' fis''] d''[ fis'' b' d'' gis' b'] fis'[ gis' d' fis' b d'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 5.43) (Y-offset . 139.82))
    \euterpes-bars "64.25 123.54"
    \euterpes-places "6.37 8.48 10.90 14.02 16.52 19.96 22.22 24.49 27.07 29.25 31.67 34.02 36.28 39.02 41.20 43.63 45.89 48.31 50.50 52.92 55.34 57.69 59.87 62.06 | 66.75 68.86 71.43 73.62 76.20 78.31 80.73 82.92 85.34 87.53 90.10 92.37 94.87 97.29 99.48 101.82 104.01 106.51 108.85 111.35 113.54 116.04 118.30 120.65"
    gis16[ d' b f'! d' gis'] f'[ b' gis' d'' b' f''!] d''[ f'' b' d'' gis' b'] f'[ gis' d' f' b d'] |
    g![ d' b f' d' g'!] f'[ b' g' d'' b' f''] d''[ f'' b' d'' g' b'] f'[ g' d' f' b d'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 5.43) (Y-offset . 152.04))
    \euterpes-bars "62.37 123.54"
    \euterpes-places "6.68 8.79 11.99 14.02 16.44 18.71 21.05 23.94 26.36 28.71 31.05 33.32 35.74 38.24 40.19 42.84 45.11 47.45 49.48 51.98 54.09 56.59 58.62 60.81 | 65.11 67.68 71.51 73.70 76.12 78.23 80.65 83.62 86.04 89.09 91.51 93.54 96.04 98.54 100.88 103.38 105.57 108.07 110.33 112.76 114.86 117.13 119.24 121.50"
    g16[ d' bes f' d' g'] f'[ bes' g' d'' bes' f''] d''[ f'' bes' d'' g' bes'] f'[ g' d' f' bes d'] |
    g[ des' bes f' des' g'] f'[ bes' g' des'' bes' f''] des''[ f'' bes' des'' g' bes'] f'[ g' des' f' bes des'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 5.43) (Y-offset . 162.74))
    \euterpes-bars "64.09 123.54"
    \euterpes-places "6.76 9.49 12.93 15.82 18.16 21.21 23.63 26.44 28.78 31.52 33.86 35.89 38.24 40.81 43.08 45.50 47.45 49.72 51.67 53.94 56.05 58.31 60.19 62.22 | 66.90 69.40 73.15 75.34 77.45 80.65 82.84 85.96 88.31 91.12 93.54 95.41 98.07 100.49 102.37 104.63 106.58 109.16 111.43 113.77 115.57 117.60 119.79 121.66"
    g16[ des' bes fes' des' g'] fes'[ bes' g' des'' bes' fes''] des''[ fes'' bes' des'' g' bes'] fes'[ g' des' fes' bes des'] |
    fis[ cis' ais e' cis' fis'] e'[ ais' fis' cis'' ais' e''] cis''[ e'' ais' cis'' fis' ais'] e'[ fis' cis' e' ais cis'] |
    \pageBreak
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 9.46))
    \euterpes-bars "64.36 122.87"
    \euterpes-places "6.87 9.69 13.12 15.39 17.73 20.78 23.12 25.46 27.65 30.85 33.12 35.31 37.81 40.07 42.26 44.76 46.79 49.21 51.32 53.74 55.93 58.12 60.30 62.65 | 67.18 69.91 72.25 74.83 77.02 80.14 82.49 84.67 86.94 89.44 91.78 93.81 96.16 98.73 100.92 103.42 105.53 107.95 110.14 112.40 114.59 117.01 118.89 121.15"
    fis16[ cis' a! e' cis' fis'] e'[ a'! fis' cis'' a' e''] cis''[ e'' a' cis'' fis' a'] e'[ fis' cis' e' a cis'] |
    fis[ c'! a e' c' fis'] e'[ a' fis' c''! a' e''] c''[ e'' a' c'' fis' a'] e'[ fis' c' e' a c'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 20.94))
    \euterpes-bars "63.90 122.87"
    \euterpes-places "6.64 9.06 11.25 14.37 16.64 19.76 22.11 24.45 26.79 28.82 31.17 34.37 36.71 39.13 41.40 43.98 46.01 48.59 50.54 52.88 54.91 57.18 59.37 61.71 | 66.16 68.35 70.69 73.74 76.16 78.50 80.85 83.03 85.30 87.72 89.99 93.27 95.77 98.27 100.38 103.03 105.06 107.56 109.59 111.94 114.04 116.31 118.50 120.68"
    fis16[ c' a es' c' fis'] es'[ a' fis' c'' a' es''] c''[ es'' a' c'' fis' a'] es'[ fis' c' es' a c'] |
    f![ c' a es' c' f'!] es'[ a' f' c'' a' es''] c''[ es'' a' c'' f' a'] es'[ f' c' es' a c'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 33.75))
    \euterpes-bars "62.49 122.64"
    \euterpes-places "6.72 8.83 11.95 15.00 17.18 19.29 21.48 24.68 26.71 28.67 31.01 34.06 36.48 38.90 40.85 43.27 45.07 47.49 49.52 51.71 53.66 56.09 58.04 60.23 | 64.76 67.57 70.85 73.89 75.93 77.96 80.22 83.42 85.53 88.74 90.69 93.81 96.16 98.66 100.61 103.11 104.98 107.33 109.36 111.62 113.73 116.00 118.11 120.53"
    f16[ c' as es' c' f'] es'[ as' f' c'' as' es''] c''[ es'' as' c'' f' as'] es'[ f' c' es' as c'] |
    f[ ces' as es' ces' f'] es'[ as' f' ces'' as' es''] ces''[ es'' as' ces'' f' as'] es'[ f' ces' es' as ces'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 47.24))
    \euterpes-bars "63.82 122.48"
    \euterpes-places "6.64 8.83 12.19 14.37 16.87 19.92 22.18 25.39 27.81 30.00 32.34 34.53 36.95 39.60 41.71 44.21 46.24 48.66 50.85 53.12 55.23 57.57 59.76 62.02 | 66.40 68.58 71.71 74.21 76.47 78.89 81.08 84.28 86.55 88.89 91.31 93.81 96.00 98.66 100.53 103.19 105.22 107.56 109.59 112.01 114.12 116.54 118.65 121.00"
    \stemDown eis16[ b gis d' b eis'] \stemNeutral d'[ gis' eis' b' gis' d''] b'[ d'' gis' b' eis' gis'] d'[ eis' b d' gis b] |
    \stemDown e![ b gis d' b e'!] \stemNeutral d'[ gis' e' b' gis' d''] b'[ d'' gis' b' e' gis'] d'[ e' b d' gis b] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 58.87))
    \euterpes-bars "63.04 122.40"
    \euterpes-places "6.48 8.67 12.11 14.53 16.87 19.22 21.25 23.75 26.01 28.28 30.62 32.96 35.31 38.04 40.07 42.57 44.45 46.79 48.82 51.32 53.59 55.85 57.96 60.77 | 65.22 68.50 71.16 73.43 75.69 78.11 80.46 82.72 85.06 88.27 90.77 93.11 95.53 98.19 100.14 102.80 104.67 107.09 109.12 111.70 113.73 116.08 118.26 120.45"
    \stemDown e16[ b g! d' b e'] \stemNeutral d'[ g'! e' b' g' d''] b'[ d'' g' b' e' g'] d'[ e' b d' g b] |
    \stemDown e[ bes g d' bes e'] \stemNeutral d'[ g' e' bes' g' d''] bes'[ d'' g' bes' e' g'] d'[ e' bes d' g bes] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 69.68))
    \euterpes-bars "62.96 122.17"
    \euterpes-places "6.48 9.37 11.80 14.76 17.18 19.53 21.79 24.06 26.17 29.37 31.48 34.37 36.79 39.45 41.56 44.06 45.85 48.12 50.30 52.65 54.68 56.71 58.66 61.01 | 65.46 68.27 70.46 73.58 76.00 78.89 81.16 83.27 85.46 88.81 91.08 94.20 96.70 99.13 101.31 103.73 105.53 107.95 110.06 112.33 114.28 116.39 118.50 120.76"
    \stemDown e16[ bes g des' bes e'] \stemNeutral des'[ g' e' bes' g' des''] bes'[ des'' g' bes' e' g'] des'[ e' bes des' g bes] |
    \stemDown es[ bes g des' bes es'] \stemNeutral des'[ g' es' bes' g' des''] bes'[ des'' g' bes' es' g'] des'[ es' bes des' g bes] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 81.56))
    \euterpes-bars "64.05 122.25"
    \euterpes-places "6.56 9.45 12.73 15.47 17.81 20.62 22.97 25.93 28.20 31.09 33.35 36.48 38.59 41.09 42.96 45.23 47.10 49.37 51.32 53.51 55.69 57.80 59.83 62.02 | 66.55 68.74 71.71 74.52 76.86 79.75 82.64 85.53 87.80 89.99 92.17 95.06 97.25 99.59 101.47 103.81 105.69 108.03 109.98 112.09 114.20 116.39 118.34 120.45"
    \stemDown es16[ bes ges des' bes es'] \stemNeutral des'[ ges' es' bes' ges' des''] bes'[ des'' ges' bes' es' ges'] des'[ es' bes des' ges bes] |
    dis[ a fis cis' a dis'] cis'[ fis' dis' a' fis' cis''] a'[ cis'' fis' a' dis' fis'] cis'[ dis' a cis' fis a] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 94.23))
    \euterpes-bars "64.05 122.09"
    \euterpes-places "6.48 8.75 11.80 15.08 17.42 20.54 23.04 26.09 28.59 30.70 33.20 35.39 37.65 40.15 42.10 44.68 46.63 49.29 51.09 53.51 55.46 57.73 59.91 62.18 | 66.47 68.43 71.40 73.66 76.16 78.50 81.08 84.05 86.55 88.58 91.08 93.19 95.61 98.03 100.06 102.56 104.67 107.25 109.12 111.47 113.42 115.84 117.95 120.14"
    dis16[ a fis c'! a dis'] c'[ fis' dis' a' fis' c''!] a'[ c'' fis' a' dis' fis'] c'[ dis' a c' fis a] |
    d![ a fis c' a d'!] c'[ fis' d' a' fis' c''] a'[ c'' fis' a' d' fis'] c'[ d' a c' fis a] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 106.61))
    \euterpes-bars "62.72 122.09"
    \euterpes-places "6.41 8.59 11.95 14.22 16.40 18.75 22.03 24.37 26.48 28.67 30.93 33.43 35.78 38.35 40.07 42.57 44.52 46.95 48.74 51.16 53.35 55.62 57.73 60.07 | 65.22 68.11 70.30 72.64 74.83 77.25 80.38 82.57 84.83 87.96 90.22 92.49 94.75 97.33 99.44 101.94 103.81 106.31 108.26 110.69 112.64 115.14 117.33 119.83"
    d16[ a f! c' a d'] c'[ f'! d' a' f' c''] a'[ c'' f' a' d' f'] c'[ d' a c' f a] |
    d[ as f c' as d'] c'[ f' d' as' f' c''] as'[ c'' f' as' d' f'] c'[ d' as c' f as] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 117.42))
    \euterpes-bars "62.57 121.93"
    \euterpes-places "6.17 9.30 11.40 14.61 16.72 19.06 22.18 24.37 26.56 29.53 31.79 34.84 37.42 39.84 41.87 44.21 46.09 48.27 50.30 52.65 54.60 56.79 58.51 60.54 | 64.91 67.72 70.77 72.88 75.22 78.11 80.69 83.66 85.69 88.50 90.77 93.03 95.38 98.03 99.67 102.02 104.05 106.39 108.42 110.69 112.72 115.06 117.09 119.43"
    d16[ as f ces' as d'] ces'[ f' d' as' f' ces''] as'[ ces'' f' as' d' f'] ces'[ d' as ces' f as] |
    cis[ gis eis b gis cis'] b[ eis' cis' gis' eis' b'] gis'[ b' eis' gis' cis' eis'] b[ cis' gis b eis gis] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 130.15))
    \euterpes-bars "63.74 121.93"
    \euterpes-places "6.41 9.22 12.26 14.45 16.79 19.84 22.65 25.07 27.11 30.23 32.42 34.60 37.03 39.45 41.48 43.74 45.62 48.12 50.07 52.41 54.44 56.79 58.74 61.08 | 65.93 68.97 71.24 73.35 75.61 78.50 81.63 83.97 86.16 88.50 90.53 92.88 95.30 97.41 99.28 101.55 103.58 105.92 107.95 110.22 112.33 114.51 116.70 119.04"
    cis16[ gis e! b gis cis'] b[ e'! cis' gis' e' b'] gis'[ b' e' gis' cis' e'] b[ cis' gis b e gis] |
    cis[ g! e b g cis'] b[ e' cis' g'! e' b'] g'[ b' e' g' cis' e'] b[ cis' g b e g] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 139.86))
    \euterpes-bars "63.35 121.70"
    \euterpes-places "6.33 8.44 10.70 13.90 16.01 19.29 22.03 24.29 26.64 28.75 30.93 34.06 36.32 38.82 40.77 43.04 45.07 47.49 49.37 51.71 53.74 56.09 58.19 60.62 | 65.77 67.72 69.99 73.11 75.46 78.03 80.85 82.96 85.22 87.33 89.52 92.33 94.83 97.33 99.28 101.62 103.66 105.84 107.95 110.14 112.25 114.75 116.93 119.28"
    cis16[ g e bes g cis'] bes[ e' cis' g' e' bes'] g'[ bes' e' g' cis' e'] bes[ cis' g bes e g] |
    c![ g e bes g c'!] bes[ e' c' g' e' bes'] g'[ bes' e' g' c' e'] bes[ c' g bes e g] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 150.89))
    \euterpes-bars "61.71 121.62"
    \euterpes-places "6.33 8.28 11.40 14.29 16.72 19.06 22.03 25.23 27.42 29.60 31.79 34.76 36.87 39.45 41.32 43.67 45.54 47.73 49.60 51.63 53.66 55.77 57.73 59.83 | 63.74 66.63 69.91 72.72 74.99 77.41 80.53 83.58 85.77 88.58 90.77 93.74 96.08 98.34 100.22 102.64 104.59 106.78 108.89 111.00 113.03 115.22 117.09 119.36"
    c16[ g es bes g c'] bes[ es' c' g' es' bes'] g'[ bes' es' g' c' es'] bes[ c' g bes es g] |
    c[ ges es bes ges c'] bes[ es' c' ges' es' bes'] ges'[ bes' es' ges' c' es'] bes[ c' ges bes es ges] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 163.05))
    \euterpes-bars "59.76 111.70 120.76"
    \euterpes-places "6.25 8.83 11.95 15.31 17.73 19.92 22.81 25.62 27.57 29.53 31.40 34.99 37.26 39.37 41.09 43.12 44.76 46.95 48.66 50.70 52.26 54.29 55.85 57.96 | 61.87 64.44 67.49 69.36 71.47 73.58 76.47 78.58 80.53 82.41 84.36 86.08 88.35 90.77 92.41 94.67 96.31 98.73 100.22 102.25 103.81 105.92 107.64 109.83 | 115.29"
    c16[ ges es beses ges c'] beses[ es' c' ges' es' beses'] ges'[ beses' es' ges' c' es'] beses[ c' ges beses es ges] |
    c[ g! e! c' g e'] c'[ g'! e' c'' g' e''] c''[ e'' g' c'' e' g'] c'[ e' g c' e g] |
    c1 \bar "|."
  }
  \layout { indent = 39.33\mm short-indent = 8.64\mm line-width = 300.35\mm }
}
