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
% Exercise 4: printed pages 111 to 114. Places are the scan's.
#(set-global-staff-size 25.7)

\paper {
  paper-width = 317.00\mm
  paper-height = 420\mm
  left-margin = 8.00\mm
  right-margin = 3.36\mm
  line-width = 305.64\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 0\mm
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 111
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #0.0 \lower #1.0 \bold \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \raise #2.50 \with-dimensions #'(0 . 0) #'(-2.50 . 0) \fill-line { \line { \hspace #60.85 \bold \fontsize #-2.5 "A. L. 16588" } "" }
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #1.6 \bold \fromproperty #'page:page-number-string \hspace #1.8 } } % printed page number
  oddFooterMarkup = \markup \raise #0.78 \with-dimensions #'(0 . 0) #'(-0.78 . 0) \fill-line { \line { \hspace #61.47 \bold \fontsize #-2.5 "A. L. 16588" } "" }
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
% facsimile only: begin
% a sign the print leaves out though its note needs it
noSign = \once \omit Staff.Accidental
% facsimile only: end
%{ optimized only:
noSign = {}
%}
% facsimile only: begin
% a sharp or flat after a double one, without the natural before it
oneSign = \once \set Staff.extraNatural = ##f
% facsimile only: end
%{ optimized only:
oneSign = {}
%}

\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(6.41 . -3.48) \concat { \fontsize #3 "E. J. " \fontsize #5 \bold "4" }
  \translate #'(6.41 . -9.34) \fontsize #0.4 \override #'(line-width . 74.75) \justify-line { "A" "travailler" "successivement" "avec" "chacune" "des" "articulations" "suivantes:" }
}
\noPageBreak
\score {
  \new Staff \with { \magnifyStaff #0.66 } \fixed c' {
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 15.33))
    \euterpes-bars "32.19 56.34 80.01 104.27 128.18 152.08 176.46 198.30"
    \euterpes-places "11.72 14.32 17.04 19.65 22.25 24.74 27.46 29.82 | 36.22 38.58 41.31 43.79 46.51 49.23 51.84 54.21 | 59.77 62.25 64.86 67.34 70.06 72.67 75.27 77.99 | 83.56 86.16 88.65 91.13 93.85 96.58 99.06 101.55 | 107.70 110.19 112.67 115.28 117.76 120.36 123.09 125.45 | 131.73 134.09 136.70 139.06 141.79 144.27 146.99 149.48 | 155.52 157.88 160.49 162.97 165.69 168.18 171.02 173.62 | 179.66 182.14 184.63 187.23 189.96 192.44 195.05 197.18"
    \time 4/2 \set Timing.measureLength = #1 c8[(-\tweak extra-offset #'(-1.4 . 0.2) ^\markup \bold \fontsize #2 "1" d e f] g[ a b c']) \bar "||" \noBreak
    c8[(-\tweak extra-offset #'(-1.4 . 0.2) ^\markup \bold \fontsize #2 "2" d e f]) g[( a b c']) \bar "||" \noBreak
    c8[-.-\tweak extra-offset #'(-1.4 . 0.2) ^\markup \bold \fontsize #2 "3" d( e f]) g[-. a( b c']) \bar "||" \noBreak
    c8[(-\tweak extra-offset #'(-1.4 . 0.2) ^\markup \bold \fontsize #2 "4" d e) f]-. g[( a b) c']-. \bar "||" \noBreak
    c8[(-\tweak extra-offset #'(-1.4 . 0.2) ^\markup \bold \fontsize #2 "5" d) e-. f]-. g[( a) b-. c']-. \bar "||" \noBreak
    c8[-.-\tweak extra-offset #'(-1.4 . 0.2) ^\markup \bold \fontsize #2 "6" d-. e( f]) g[-. a-. b( c']) \bar "||" \noBreak
    c8[-.-\tweak extra-offset #'(-1.4 . 0.2) ^\markup \bold \fontsize #2 "7" d( e) f]-. g[-. a( b) c']-. \bar "||" \noBreak
    c8[-.-\tweak extra-offset #'(-1.4 . 0.2) ^\markup \bold \fontsize #2 "8" d( e) f]( g[) a( b) c']\laissezVibrer \bar "||"
  }
  \layout { indent = 2.47\mm short-indent = 2.47\mm line-width = 300.00\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 4/2
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 24.49))
    \euterpes-bars "46.79 86.16 125.45"
    \euterpes-places "10.08 12.19 14.53 16.56 18.98 21.17 23.51 25.78 29.06 31.32 33.74 35.85 38.04 40.23 42.65 44.68 | 49.21 51.48 53.82 56.01 59.21 61.55 63.90 66.16 68.58 70.77 72.96 75.14 77.64 79.83 82.10 84.13 | 88.50 90.69 93.11 95.38 98.50 100.61 102.87 105.22 107.48 109.67 112.01 114.28 116.47 118.65 121.15 123.11"
    \key c \major c8[ d e f] g[ a b c'] d'[ c' b a] g[ f e d] |
    e[ f g a] b[ c' d' e'] f'[ e' d' c'] b[ a g f] |
    g[ a b c'] d'[ e' f' g'] a'[ g' f' e'] d'[ c' b a] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 4.14) (Y-offset . 33.82))
    \euterpes-bars "46.79 89.28 132.25"
    \euterpes-places "6.80 9.30 11.72 14.37 17.03 19.45 21.87 24.29 26.87 29.21 31.64 34.06 36.56 39.06 41.71 44.13 | 49.45 51.95 54.52 56.94 59.44 61.87 64.44 66.71 69.29 71.63 74.13 76.55 79.13 81.47 84.05 86.47 | 92.10 94.52 96.94 99.28 102.95 105.37 107.87 110.37 112.95 115.29 117.79 120.14 122.72 125.14 127.64 129.98"
    b8[ c' d' e'] f'[ g' a' b'] c''[ b' a' g'] f'[ e' d' c'] |
    b[ c' d' e'] f'[ g' a' b'] a'[ g' f' e'] d'[ c' b a] |
    g[ a b c'] d'[ e' f' g'] f'[ e' d' c'] b[ a g f] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 4.14) (Y-offset . 42.96))
    \euterpes-bars "44.91 87.41 132.25"
    \euterpes-places "6.87 9.22 11.56 13.83 17.26 19.61 21.95 24.37 26.79 28.98 31.25 33.51 35.85 38.12 40.54 42.88 | 47.49 49.68 52.02 54.29 56.63 59.13 61.55 63.97 66.32 68.58 71.94 75.22 77.57 79.83 82.41 84.75 | 90.38 92.72 95.22 97.56 100.14 103.34 106.70 108.97 111.39 113.73 117.17 120.45 122.95 125.29 127.79 129.98"
    e8[ f g a] b[ c' d' e'] d'[ c' b a] g[ f e d] |
    c[ d e f] g[ a b c'] b[ a gis f!] e[ d' c' b] \bar "||"
    a[-\tweak extra-offset #'(-0.9 . 0.4) ^\markup \sans \bold \fontsize #-5 "RELATIF MINEUR" b c' d'] e'[ fis' gis' a'] b'[ a' gis'! f'] e'[ d' c' b] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 4.14) (Y-offset . 52.12))
    \euterpes-bars "46.87 89.99 132.25"
    \euterpes-places "7.03 9.30 11.48 14.69 18.12 20.07 22.57 24.84 27.11 29.37 31.71 33.90 37.34 40.23 42.81 44.99 | 49.45 52.34 55.46 57.80 60.38 62.57 65.07 67.26 70.54 72.72 75.30 77.64 80.22 82.33 85.14 88.03 | 92.56 94.83 97.09 99.44 102.02 104.20 107.25 110.37 112.79 115.61 118.81 121.00 123.57 125.76 128.11 129.98"
    c'8[ d' e' fis'] gis'[ a' b' c''] d''[ c'' b' a'] g'[ f' e' d'] |
    e'[ fis' gis' a'] b'[ c'' d'' e''] f''![ e'' d'' c''] b'[ a' gis'! fis'!] |
    gis'[ a' b' c''] d''[ e'' fis'' gis''] a''[ g'' f'' e''] d''[ c'' b' a'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 4.14) (Y-offset . 63.43))
    \euterpes-bars "46.79 89.44 132.25"
    \euterpes-places "7.11 9.30 11.56 13.83 16.33 18.75 21.56 24.76 27.34 29.45 31.87 34.06 36.40 38.43 42.02 44.29 | 49.05 52.26 55.46 57.65 59.99 62.18 64.60 66.94 69.44 71.63 74.05 76.16 79.60 82.72 85.22 87.33 | 92.02 94.28 96.63 99.83 103.34 105.53 107.87 110.22 112.64 114.90 118.34 121.31 123.81 126.00 128.34 130.14"
    gis'8[ a' b' c''] d''[ e'' f''! g''!] f''[ e'' d'' c''] b'[ a' g' f'] |
    e'[ fis' gis' a'] b'[ c'' d'' e''] d''[ c'' b' a'] g'[ f' e' d'] |
    c'[ d' e' fis'] gis'[ a' b' c''] b'[ a' gis'! f'] e'[ d' c' b] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 4.14) (Y-offset . 76.11))
    \euterpes-bars "49.52 91.63 132.25"
    \euterpes-places "7.19 9.53 11.87 14.37 16.79 20.15 23.67 26.09 29.53 31.95 34.29 36.79 39.13 42.18 44.60 46.87 | 52.73 55.07 57.41 59.91 63.12 65.54 67.88 70.22 72.64 74.83 77.33 79.60 82.17 84.44 87.02 89.28 | 94.28 96.55 98.97 101.31 103.81 106.00 108.50 110.76 113.26 115.45 117.95 120.45 122.79 125.14 127.56 129.82"
    a8[ b c' d'] e'[ fis' gis' a'] g'[ f' e' d'] c'[ bes a g] \bar "||"
    \key f \major f[ g a bes] c'[ d' e' f'] g'[ f' e' d'] c'[ bes a g] |
    a[ bes c' d'] e'[ f' g' a'] bes'[ a' g' f'] e'[ d' c' bes] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 4.14) (Y-offset . 84.76))
    \euterpes-bars "48.51 90.69 132.25"
    \euterpes-places "9.14 11.56 14.06 16.40 18.83 21.25 23.67 26.09 28.75 31.01 33.74 36.01 38.67 40.85 43.43 45.85 | 51.01 53.43 56.09 58.35 61.01 63.43 65.85 67.96 70.77 73.04 75.93 78.19 80.77 83.19 85.77 88.11 | 93.11 95.61 98.27 100.53 102.87 105.37 108.03 110.37 112.79 115.14 117.87 120.22 122.87 125.14 127.64 129.82"
    c'8[ d' e' f'] g'[ a' bes' c''] d''[ c'' bes' a'] g'[ f' e' d'] |
    e'[ f' g' a'] bes'[ c'' d'' e''] f''[ e'' d'' c''] bes'[ a' g' f'] |
    e'[ f' g' a'] bes'[ c'' d'' e''] d''[ c'' bes' a'] g'[ f' e' d'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 4.14) (Y-offset . 95.49))
    \euterpes-bars "47.81 89.13 130.37"
    \euterpes-places "9.22 11.40 13.83 16.25 18.83 21.09 23.59 26.01 28.43 30.70 33.35 35.62 38.20 40.62 43.12 45.46 | 50.62 52.96 55.62 57.88 60.23 62.57 65.07 67.18 70.07 72.33 74.83 77.10 79.60 81.86 84.44 86.63 | 91.78 94.20 96.70 99.20 102.25 104.59 107.17 109.51 112.01 114.20 117.48 120.68 123.03 125.37 127.71 129.75"
    c'8[ d' e' f'] g'[ a' bes' c''] bes'[ a' g' f'] e'[ d' c' bes] |
    a[ bes c' d'] e'[ f' g' a'] g'[ f' e' d'] c'[ bes a g] |
    f[ g a bes] c'[ d' e' f'] e'[ d' cis' bes!] a[ g f e] \bar "||"
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 4.14) (Y-offset . 104.20))
    \euterpes-bars "47.65 89.91 132.25"
    \euterpes-places "9.14 11.33 13.51 15.62 18.59 21.56 24.84 26.87 29.21 31.25 33.43 36.32 38.67 40.85 43.20 45.46 | 50.23 52.34 54.60 57.33 60.93 63.19 65.46 67.80 70.15 72.33 74.52 76.63 79.83 82.64 85.14 87.41 | 92.41 95.38 98.73 100.84 103.03 105.30 107.64 109.75 112.87 114.90 117.40 119.59 121.93 124.12 127.25 130.14"
    d8[-\tweak extra-offset #'(-2.1 . 0.2) ^\markup \sans \bold \fontsize #-5 "MINEUR" e f g] a[ b cis' d'] e'[ d' cis'! bes] a[ g f e] |
    f[ g a b] cis'[ d' e' f'] g'[ f' e' d'] c'[ bes a g] |
    a[ b cis' d'] e'[ f' g' a'] bes'![ a' g' f'] e'[ d' cis'! b!] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 4.14) (Y-offset . 114.56))
    \euterpes-bars "49.13 89.83 132.25"
    \euterpes-places "9.22 11.48 13.98 16.25 18.67 20.86 24.21 27.11 29.76 32.65 36.01 38.20 40.85 43.12 45.46 47.65 | 51.95 54.13 56.40 58.74 61.16 63.51 65.93 69.13 71.71 74.05 76.32 78.66 80.92 83.11 85.69 87.88 | 92.41 95.14 98.34 100.61 103.11 105.30 107.87 110.14 112.56 114.83 117.40 119.67 123.03 125.92 128.50 130.21"
    cis'8[ d' e' f'] g'[ a' b' cis''] d''[ c'' bes' a'] g'[ f' e' d'] |
    cis'[ d' e' f'] g'[ a' bes' c''!] bes'[ a' g' f'] e'[ d' c' bes] |
    a[ b cis' d'] e'[ f' g' a'] g'[ f' e' d'] c'[ bes a g] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 4.14) (Y-offset . 125.23))
    \euterpes-bars "48.35 91.55 132.25"
    \euterpes-places "9.22 11.40 13.83 16.64 20.00 22.26 24.61 26.87 29.29 31.48 33.74 36.63 39.06 41.24 43.67 45.77 | 50.70 52.80 55.15 57.57 60.46 63.35 66.79 68.90 72.02 74.99 77.25 79.52 82.02 84.91 87.33 89.60 | 96.47 98.73 101.16 103.42 105.84 108.11 110.30 112.79 115.06 117.17 119.51 121.70 124.12 126.39 128.50 130.21"
    f8[ g a b] cis'[ d' e' f'] e'[ d' cis' bes] a[ g f e] |
    d[ e f g] \stemUp a[ b cis' d'] \stemNeutral c'[ bes a g] \stemUp f[ es' d' c'] \stemNeutral \bar "||"
    \key bes \major bes[ c' d' es'] f'[ g' a' bes'] c''[ bes' a' g'] f'[ es' d' c'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 4.14) (Y-offset . 134.56))
    \euterpes-bars "49.52 91.16 132.25"
    \euterpes-places "10.31 12.89 15.47 17.73 20.15 22.65 25.00 27.57 30.15 32.42 34.99 37.42 39.84 42.34 44.76 47.10 | 52.10 54.52 56.94 59.21 61.79 64.21 66.63 69.36 71.79 74.13 76.55 79.05 81.63 84.05 86.63 89.05 | 93.74 96.16 98.66 101.16 103.66 106.00 108.34 110.84 113.34 115.84 118.50 120.92 123.42 125.84 128.34 130.37"
    d'8[ es' f' g'] a'[ bes' c'' d''] es''[ d'' c'' bes'] a'[ g' f' es'] |
    f'[ g' a' bes'] c''[ d'' es'' f''] g''[ f'' es'' d''] c''[ bes' a' g'] |
    a'[ bes' c'' d''] es''[ f'' g'' a''] bes''[ a'' g'' f''] es''[ d'' c'' bes'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 4.14) (Y-offset . 146.77))
    \euterpes-bars "49.37 91.24 132.25"
    \euterpes-places "10.47 12.65 15.00 17.42 20.07 22.42 24.84 27.26 30.00 32.34 34.92 37.34 39.99 42.34 44.84 47.02 | 52.02 54.52 57.10 59.52 61.87 64.36 66.71 69.05 71.94 74.05 76.71 79.05 81.39 83.82 86.63 88.97 | 93.50 95.84 98.11 100.45 103.03 105.37 107.72 110.22 112.87 115.37 117.72 120.22 122.56 125.14 127.56 129.82"
    a'8[ bes' c'' d''] es''[ f'' g'' a''] g''[ f'' es'' d''] c''[ bes' a' g'] |
    f'[ g' a' bes'] c''[ d'' es'' f''] es''[ d'' c'' bes'] a'[ g' f' es'] |
    d'[ es' f' g'] a'[ bes' c'' d''] c''[ bes' a' g'] f'[ es' d' c'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 4.14) (Y-offset . 158.76))
    \euterpes-bars "47.65 89.91 132.25"
    \euterpes-places "10.55 12.81 15.08 17.26 19.53 21.64 23.98 26.17 28.43 30.46 34.06 36.17 38.59 40.62 42.96 45.15 | 50.46 52.80 54.99 57.33 60.30 63.04 66.40 68.58 70.77 72.96 75.46 78.35 80.77 82.96 85.46 87.88 | 92.64 94.75 96.94 99.83 103.03 105.22 107.48 109.67 112.17 114.20 116.62 118.81 121.70 124.75 127.25 129.75"
    bes8[ c' d' es'] f'[ g' a' bes'] a'[ g' fis' es'] \stemUp d'[ c' bes a] \stemNeutral \bar "||"
    g[-\tweak extra-offset #'(-1.2 . 0.4) ^\markup \sans \bold \fontsize #-5 "MINEUR" a bes c'] d'[ e' fis' g'] a'[ g' fis'! es'] \stemUp d'[ c' bes a] \stemNeutral |
    bes[ c' d' e'] fis'[ g' a' bes'] c''[ bes' a' g'] f'[ es' d' c'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 4.14) (Y-offset . 167.70))
    \euterpes-bars "50.70 93.42 132.25"
    \euterpes-places "10.47 13.67 16.72 19.06 21.48 23.51 25.62 27.89 31.32 33.51 35.93 38.20 40.38 42.42 45.46 48.27 | 52.96 55.07 57.33 59.52 61.87 63.97 67.18 70.46 72.80 75.54 78.82 81.00 84.28 86.47 88.89 90.85 | 96.00 98.03 100.30 102.56 104.91 107.17 109.59 112.72 115.06 117.25 119.51 121.70 124.12 126.15 128.50 130.29"
    d'8[ e' fis' g'] a'[ bes' c'' d''] es''![ d'' c'' bes'] a'[ g' fis'! e'!] |
    fis'[ g' a' bes'] c''[ d'' e'' fis''] g''[ f'' es'' d''] c''[ bes' a' g'] |
    fis'[ g' a' bes'] c''[ d'' es'' f''!] es''[ d'' c'' bes'] a'[ g' f' es'] |
    \pageBreak
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.97) (Y-offset . 4.19))
    \euterpes-bars "48.66 88.50 129.95"
    \euterpes-places "10.94 13.83 16.95 19.06 21.40 23.43 25.62 27.73 29.92 32.10 34.29 36.17 39.53 42.42 44.84 46.95 | 51.16 53.35 55.46 58.35 61.47 63.66 65.85 68.04 70.38 72.33 74.68 77.64 79.91 82.02 84.44 86.47 | 90.69 92.80 94.99 97.25 99.75 102.64 105.84 107.95 111.08 114.12 116.39 118.65 120.68 123.73 126.00 128.26"
    d'8[ e' fis' g'] a'[ bes' c'' d''] c''[ bes' a' g'] f'[ es' d' c'] |
    bes[ c' d' e'] fis'[ g' a' bes'] a'[ g' fis' es'] d'[ c' bes a] |
    g[ a bes c'] d'[ e' fis' g'] f'[ es' d' c'] bes[ as g f] \bar "||"
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.97) (Y-offset . 14.03))
    \euterpes-bars "50.54 92.33 135.21"
    \euterpes-places "11.72 14.14 16.56 18.83 22.34 24.76 27.18 29.37 31.87 34.29 36.63 38.90 41.56 43.82 46.16 48.43 | 53.12 55.38 57.88 60.69 63.66 66.01 68.58 70.93 73.50 75.61 78.11 80.38 82.96 85.22 87.80 90.06 | 94.99 97.41 99.83 102.25 104.83 107.33 109.83 112.40 114.75 117.17 119.67 122.17 124.82 127.17 129.82 132.32"
    \key es \major es8[ f g as] bes[ c' d' es'] f'[ es' d' c'] bes[ as g f] |
    \stemDown g[ as bes c'] \stemNeutral d'[ es' f' g'] as'[ g' f' es'] d'[ c' bes as] |
    bes[ c' d' es'] f'[ g' as' bes'] c''[ bes' as' g'] f'[ es' d' c'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.97) (Y-offset . 23.87))
    \euterpes-bars "50.23 92.02 135.21"
    \euterpes-places "11.64 14.06 16.56 19.06 21.56 23.82 26.25 28.67 31.32 33.43 36.01 38.35 40.93 43.12 45.85 48.20 | 52.96 55.46 57.96 60.30 62.72 65.22 67.72 70.07 72.72 75.22 77.64 79.99 82.64 84.75 87.33 89.52 | 94.36 96.70 99.20 101.70 104.28 106.55 108.89 111.47 113.97 116.39 119.04 121.47 124.04 126.54 129.12 131.31"
    d'8[ es' f' g'] as'[ bes' c'' d''] es''[ d'' c'' bes'] as'[ g' f' es'] |
    d'[ es' f' g'] as'[ bes' c'' d''] c''[ bes' as' g'] f'[ es' d' c'] |
    bes[ c' d' es'] f'[ g' as' bes'] as'[ g' f' es'] d'[ c' bes as] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.97) (Y-offset . 35.03))
    \euterpes-bars "49.21 89.99 135.21"
    \euterpes-places "11.33 13.67 15.94 18.20 21.40 23.75 26.09 28.28 30.70 32.89 35.39 37.73 39.99 42.26 44.68 46.79 | 51.55 53.51 55.93 57.88 61.24 63.74 65.93 68.04 70.54 72.57 76.16 78.35 80.77 82.80 85.22 87.33 | 92.64 94.83 97.25 99.44 101.62 104.67 108.65 111.15 113.73 116.00 118.65 121.70 124.12 126.62 129.12 131.46"
    g8[ as bes c'] d'[ es' f' g'] f'[ es' d' c'] bes[ as g f] |
    es[ f g as] bes[ c' d' es'] \stemUp d'[ c' b as] \stemNeutral g[ f es d] \bar "||"
    c[-\tweak extra-offset #'(-1.1 . 0.2) ^\markup \sans \bold \fontsize #-5 "MINEUR" d es f] g[ a b c'] \stemUp d'[ c' b! as] \stemNeutral g[ f es d] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.97) (Y-offset . 43.52))
    \euterpes-bars "50.54 92.41 135.21"
    \euterpes-places "11.17 13.44 15.54 18.59 21.95 24.06 26.48 29.60 31.79 34.14 36.40 38.51 41.48 44.37 46.63 48.66 | 52.73 55.69 58.82 60.93 63.35 65.46 67.80 70.15 73.43 75.61 78.11 80.38 82.64 84.83 87.88 90.53 | 94.83 97.02 99.44 101.55 103.89 106.00 109.05 112.01 114.36 117.40 120.84 123.03 125.37 127.71 129.90 132.25"
    es8[ f g a] b[ c' d' es'] f'[ es' d' c'] bes[ as g f] |
    \stemDown g[ a b c'] \stemNeutral d'[ es' f' g'] as'![ g' f' es'] d'[ c' b! a!] |
    b[ c' d' es'] f'[ g' a' b'] c''[ bes' as' g'] f'[ es' d' c'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.97) (Y-offset . 53.44))
    \euterpes-bars "48.74 90.92 135.21"
    \euterpes-places "11.17 13.36 15.78 18.20 20.62 22.89 25.23 28.35 30.70 33.12 35.39 37.73 39.99 42.26 44.60 46.79 | 50.77 53.90 57.33 59.60 62.02 64.44 67.02 69.36 71.63 73.89 76.39 78.66 81.86 84.44 87.02 89.13 | 93.19 95.53 97.88 100.84 104.51 106.70 109.05 111.47 113.89 116.15 119.12 122.01 124.43 126.86 129.35 131.39"
    b8[ c' d' es'] f'[ g' as' bes'!] as'[ g' f' es'] d'[ c' \noSign bes as] |
    \stemDown g[ a b c'] \stemNeutral d'[ es' f' g'] f'[ es' d' c'] bes[ as g f] |
    es[ f g a] b[ c' d' es'] \stemUp d'[ c' b! as] \stemNeutral g[ f es d] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.97) (Y-offset . 64.03))
    \euterpes-bars "52.73 94.91 135.21"
    \euterpes-places "11.01 13.12 15.54 18.04 20.62 23.75 26.79 28.90 32.10 35.07 37.34 39.53 42.57 45.93 48.12 50.30 | 58.90 60.85 63.04 65.30 67.49 69.68 72.02 74.29 76.63 78.89 81.39 83.58 85.92 88.11 90.61 92.72 | 97.25 99.36 101.70 103.73 106.23 108.34 110.53 112.95 115.45 117.40 119.98 122.32 124.75 126.93 129.43 131.23"
    c8[ d es f] g[ a b c'] bes[ as g f] es![ des' c' bes] \bar "||"
    \key as \major as[ bes c' des'] es'[ f' g' as'] bes'[ as' g' f'] es'[ des' c' bes] |
    c'[ des' es' f'] g'[ as' bes' c''] des''[ c'' bes' as'] g'[ f' es' des'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.97) (Y-offset . 73.88))
    \euterpes-bars "50.38 91.70 135.21"
    \euterpes-places "11.87 14.14 16.56 18.98 21.48 23.82 26.25 28.67 31.25 33.51 36.01 38.20 40.85 43.20 45.77 48.12 | 53.19 55.30 57.65 60.23 62.65 64.99 67.41 69.68 72.49 74.75 77.25 79.44 82.10 84.28 86.94 89.20 | 94.36 96.63 98.97 101.39 103.89 106.31 108.97 111.55 113.65 115.92 118.58 120.92 123.65 126.00 128.65 131.00"
    es'8[ f' g' as'] bes'[ c'' des'' es''] f''[ es'' des'' c''] bes'[ as' g' f'] |
    g'[ as' bes' c''] des''[ es'' f'' g''] as''[ g'' f'' es''] des''[ c'' bes' as'] |
    g'[ as' bes' c''] des''[ es'' f'' g''] f''[ es'' des'' c''] bes'[ as' g' f'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.97) (Y-offset . 86.03))
    \euterpes-bars "49.76 90.38 134.55"
    \euterpes-places "11.64 13.90 16.33 18.59 20.93 23.20 25.78 28.12 30.70 32.89 35.39 37.65 40.23 42.42 44.84 47.10 | 52.18 54.52 57.02 59.21 61.79 63.97 66.40 68.90 71.40 73.58 76.08 78.27 80.61 82.88 85.53 87.88 | 92.95 95.22 97.64 99.83 102.64 104.83 107.41 109.90 112.33 114.44 118.03 120.29 122.87 125.29 127.71 130.29"
    es'8[ f' g' as'] bes'[ c'' des'' es''] des''[ c'' bes' as'] g'[ f' es' des'] |
    c'[ des' es' f'] g'[ as' bes' c''] bes'[ as' g' f'] es'[ des' c' bes] |
    as[ bes c' des'] es'[ f' g' as'] g'[ f' e' des'] c'[ bes as g] \bar "||"
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.97) (Y-offset . 95.52))
    \euterpes-bars "50.30 91.55 135.21"
    \euterpes-places "11.40 13.51 15.86 18.28 21.01 23.82 27.11 29.29 31.71 33.74 36.87 39.60 42.02 44.13 46.40 48.43 | 52.65 54.91 57.18 59.91 63.12 65.22 67.72 69.91 72.33 74.52 77.02 79.13 82.25 84.99 87.33 89.44 | 94.28 96.94 99.98 102.17 104.59 106.70 108.81 111.08 114.20 116.23 118.65 120.76 123.26 125.53 127.95 131.07"
    f8[-\tweak extra-offset #'(-2.8 . 1.3) ^\markup \sans \bold \fontsize #-5 "MINEUR" g as bes] c'[ d' e' f'] g'[ f' e'! des'] c'[ bes as g] |
    as[ bes c' d'] e'[ f' g' as'] bes'[ as' g' f'] es'[ des' c' bes] |
    c'[ d' e' f'] g'[ as' bes' c''] des''![ c'' bes' as'] g'[ f' e'! d'!] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.97) (Y-offset . 106.04))
    \euterpes-bars "50.54 90.45 135.21"
    \euterpes-places "11.40 13.51 15.78 18.12 20.31 22.57 25.62 28.82 31.09 33.98 37.18 39.29 41.79 43.90 46.32 48.51 | 52.88 55.15 57.65 59.76 62.26 64.68 66.71 69.83 72.18 74.52 76.78 78.82 81.08 83.11 86.39 88.42 | 92.95 95.77 98.97 101.23 103.66 105.84 108.03 110.45 112.87 115.14 117.33 119.59 122.79 125.92 128.34 130.29"
    e'8[ f' g' as'] bes'[ c'' d'' e''] f''[ es'' des'' c''] bes'[ as' g' f'] |
    e'[ f' g' as'] bes'[ c'' des'' es''!] des''[ c'' bes' as'] g'[ f' es' des'] |
    c'[ d' e' f'] g'[ as' bes' c''] bes'[ as' g' f'] es'[ des' c' bes] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.97) (Y-offset . 118.80))
    \euterpes-bars "47.65 88.42 135.21"
    \euterpes-places "11.09 13.28 15.62 18.43 21.56 23.51 25.70 28.04 30.31 32.26 34.45 37.34 39.53 41.56 43.67 45.62 | 49.91 51.71 53.90 56.09 58.74 61.47 64.91 66.94 69.60 72.49 74.75 76.71 78.74 81.71 83.89 86.00 | 96.63 98.81 101.08 103.34 106.16 108.34 110.76 112.87 115.37 117.33 119.43 121.54 123.89 126.07 128.34 130.45"
    as8[ bes c' d'] e'[ f' g' as'] g'[ f' e' des'] c'[ bes as g] |
    f[ g as bes] c'[ d' e' f'] es'[ des' c' bes] as[ ges f es] \bar "||"
    \key des \major des[ es f ges] as[ bes c' des'] es'[ des' c' bes] as[ ges f es] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.97) (Y-offset . 127.86))
    \euterpes-bars "49.91 91.08 135.21"
    \euterpes-places "11.87 14.06 16.48 18.90 22.03 24.29 26.64 29.14 31.64 33.90 36.24 38.51 40.85 43.12 45.54 47.73 | 52.57 54.99 57.57 59.91 62.26 64.60 67.10 69.36 71.94 74.05 76.71 78.82 81.47 83.89 86.39 88.58 | 93.50 95.61 98.11 100.45 103.03 105.37 107.87 110.14 112.79 114.98 117.56 119.98 122.64 124.90 127.79 130.29"
    f8[ ges as bes] c'[ des' es' f'] ges'[ f' es' des'] c'[ bes as ges] |
    as[ bes c' des'] es'[ f' ges' as'] bes'[ as' ges' f'] es'[ des' c' bes] |
    c'[ des' es' f'] ges'[ as' bes' c''] des''[ c'' bes' as'] ges'[ f' es' des'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.97) (Y-offset . 138.14))
    \euterpes-bars "49.91 90.92 130.84"
    \euterpes-places "11.64 13.98 16.33 18.51 21.17 23.43 26.01 28.12 30.62 32.81 35.54 37.73 40.31 42.57 44.99 47.41 | 52.34 54.76 57.02 59.44 61.94 64.29 66.71 69.13 71.71 73.97 76.32 78.66 81.16 83.42 85.92 88.35 | 93.42 95.61 97.95 100.30 103.42 105.61 108.03 110.45 112.87 115.37 117.79 120.22 122.72 124.98 127.56 130.06"
    c'8[ des' es' f'] ges'[ as' bes' c''] bes'[ as' ges' f'] es'[ des' c' bes] |
    as[ bes c' des'] es'[ f' ges' as'] ges'[ f' es' des'] c'[ bes as ges] |
    f[ ges as bes] c'[ des' es' f'] es'[ des' c' bes] as[ ges f es] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.97) (Y-offset . 147.54))
    \euterpes-bars "47.88 90.22 135.21"
    \euterpes-places "11.25 13.44 15.86 18.20 20.62 22.81 25.07 27.42 29.76 31.87 35.07 37.26 39.45 41.71 43.98 45.93 | 50.70 52.96 55.30 57.49 59.76 62.65 65.85 67.96 71.16 73.27 75.77 78.89 81.16 83.27 85.61 87.80 | 92.49 94.59 96.86 99.83 102.95 105.22 107.64 109.98 112.25 114.51 117.09 119.20 122.25 125.29 127.56 129.82"
    des8[ es f ges] \stemUp as[ bes c' des'] \stemNeutral c'[ bes a ges] \stemUp f[ es' des' c'] \stemNeutral \bar "||"
    bes[-\tweak extra-offset #'(-1.4 . 1.4) ^\markup \sans \bold \fontsize #-5 "MINEUR" c' des' es'] f'[ g' a' bes'] c''![ bes' a'! ges'] f'[ es' des' c'] |
    des'[ es' f' g'] a'[ bes' c'' des''] es''[ des'' c'' bes'] as'[ ges' f' es'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.97) (Y-offset . 156.89))
    \euterpes-bars "51.01 92.56 135.21"
    \euterpes-places "11.25 14.29 17.26 19.45 21.95 23.98 26.17 28.51 31.79 33.98 36.32 38.67 41.09 43.12 46.16 48.98 | 53.19 55.46 57.80 60.23 62.57 64.76 67.65 70.85 73.43 76.55 79.60 81.55 83.74 86.00 88.35 90.45 | 94.99 97.09 99.36 101.70 104.20 106.31 108.42 111.70 114.12 116.31 118.89 121.15 123.50 125.68 127.87 130.21"
    f'8[ g' a' bes'] c''[ des'' es'' f''] ges''![ f'' es'' des''] c''[ bes' a'! g'!] |
    a'[ bes' c'' des''] es''[ f'' g'' a''] bes''[ as'' ges'' f''] es''[ des'' c'' bes'] |
    a'[ bes' c'' des''] es''[ f'' ges'' as''!] ges''[ f'' es'' des''] c''[ bes' as' ges'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.97) (Y-offset . 170.38))
    \euterpes-bars "47.02 84.99 125.37"
    \euterpes-places "11.09 13.90 16.56 18.59 20.86 22.81 25.00 27.03 29.21 31.25 33.20 35.07 37.88 40.70 42.81 44.91 | 49.37 51.32 53.43 56.48 59.60 61.63 63.74 66.01 68.19 70.22 72.18 75.07 77.25 79.21 81.24 83.27 | 87.17 89.28 91.47 93.50 95.53 98.42 101.55 103.58 106.62 109.36 111.23 113.34 115.53 118.26 120.53 122.79"
    f'8[ g' a' bes'] c''[ des'' es'' f''] es''[ des'' c'' bes'] as'[ ges' f' es'] |
    des'[ es' f' g'] a'[ bes' c'' des''] c''[ bes' a' ges'] f'[ es' des' c'] |
    bes[ c' des' es'] f'[ g' a' bes'] as'[ ges' f' es'] des'[ ces' bes as] |
    \pageBreak
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.19) (Y-offset . 5.96))
    \euterpes-bars "51.95 92.72 133.26"
    \euterpes-places "13.67 15.94 18.51 20.78 23.98 26.40 28.90 31.17 33.51 35.62 38.12 40.38 42.88 45.15 47.49 49.76 | 54.37 56.79 59.29 61.63 64.13 66.71 69.13 71.47 73.82 76.24 78.66 81.00 83.58 85.85 88.35 90.77 | 94.99 97.48 99.83 102.25 104.67 106.94 109.44 111.94 114.59 116.78 119.20 121.54 124.04 126.31 128.89 131.07"
    \key ges \major ges8[ as bes ces'] des'[ es' f' ges'] as'[ ges' f' es'] des'[ ces' bes as] |
    bes[ ces' des' es'] f'[ ges' as' bes'] ces''[ bes' as' ges'] f'[ es' des' ces'] |
    des'[ es' f' ges'] as'[ bes' ces'' des''] es''[ des'' ces'' bes'] as'[ ges' f' es'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.19) (Y-offset . 16.45))
    \euterpes-bars "51.95 92.72 133.26"
    \euterpes-places "13.67 16.17 18.43 20.70 23.12 25.54 28.12 30.31 32.73 35.23 37.88 39.92 42.42 44.68 47.26 49.45 | 54.68 57.10 59.37 61.87 64.36 66.63 69.21 71.40 73.82 76.00 78.50 80.77 83.27 85.46 88.03 90.30 | 95.53 97.80 100.14 102.48 104.83 107.33 109.75 112.01 114.59 116.70 119.28 121.62 124.12 126.54 128.89 131.07"
    f'8[ ges' as' bes'] ces''[ des'' es'' f''] ges''[ f'' es'' des''] ces''[ bes' as' ges'] |
    f'[ ges' as' bes'] ces''[ des'' es'' f''] es''[ des'' ces'' bes'] as'[ ges' f' es'] |
    des'[ es' f' ges'] as'[ bes' ces'' des''] ces''[ bes' as' ges'] f'[ es' des' ces'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.19) (Y-offset . 29.05))
    \euterpes-bars "49.91 90.22 131.15"
    \euterpes-places "13.59 15.70 18.20 20.54 22.81 25.00 27.18 29.37 31.71 33.82 36.32 38.51 40.85 43.20 45.38 47.65 | 52.10 54.29 56.63 58.90 61.79 64.05 66.47 68.66 71.00 73.11 76.55 78.82 81.24 83.35 85.69 87.80 | 92.49 94.83 97.17 99.59 102.41 105.14 108.34 110.53 112.95 114.98 118.18 121.07 123.34 125.76 128.18 130.53"
    bes8[ ces' des' es'] f'[ ges' as' bes'] as'[ ges' f' es'] des'[ ces' bes as] |
    ges[ as bes ces'] des'[ es' f' ges'] f'[ es' d' ces'] bes[ as ges f] \bar "||"
    es[-\tweak extra-offset #'(-0.5 . 1.1) ^\markup \sans \bold \fontsize #-5 "MINEUR" f ges as] bes[ c' d' es'] f'[ es' d'! ces'] bes[ as ges f] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.19) (Y-offset . 37.75))
    \euterpes-bars "51.48 92.64 133.26"
    \euterpes-places "13.51 15.86 18.12 21.01 24.45 26.56 28.98 31.17 33.28 35.54 37.81 39.92 42.81 45.70 47.88 49.91 | 53.90 56.63 59.99 62.10 64.52 66.71 68.82 70.93 73.97 76.16 78.66 80.92 83.11 84.99 88.03 90.77 | 95.14 97.25 99.59 101.94 104.05 106.16 108.81 111.78 114.12 116.86 120.22 122.25 124.75 126.93 129.20 131.39"
    ges8[ as bes c'] d'[ es' f' ges'] as'[ ges' f' es'] des'[ ces' bes as] |
    bes[ c' d' es'] f'[ ges' as' bes'] ces''![ bes' as' ges'] f'[ es' d'! c'!] |
    d'[ es' f' ges'] as'[ bes' c'' d''] es''[ des'' ces'' bes'] as'[ ges' f' es'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.19) (Y-offset . 47.71))
    \euterpes-bars "50.23 91.08 131.54"
    \euterpes-places "13.51 15.78 17.97 20.31 22.50 24.61 27.03 30.07 32.34 34.53 36.87 39.13 41.63 43.82 46.16 48.12 | 52.49 55.38 58.35 60.54 62.88 65.15 67.41 69.68 72.10 74.44 76.78 78.97 81.86 84.52 86.86 89.05 | 93.34 95.53 97.72 100.77 104.51 106.55 108.89 111.78 114.28 116.39 119.36 122.48 124.51 126.62 128.96 130.92"
    d'8[ es' f' ges'] as'[ bes' ces'' des''!] ces''[ bes' as' ges'] f'[ es' des' ces'] |
    bes[ c' d' es'] f'[ ges' as' bes'] as'[ ges' f' es'] des'[ ces' bes as] |
    ges[ as bes c'] d'[ es' f' ges'!] f'[ es' d'! ces'] bes[ as ges f] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.19) (Y-offset . 59.42))
    \euterpes-bars "67.41 133.26"
    \euterpes-places "13.28 16.56 19.76 22.97 27.18 30.54 34.45 37.34 41.17 44.84 47.81 50.77 53.98 57.02 60.85 64.13 | 83.19 86.16 89.28 92.33 95.61 98.58 101.62 104.75 107.80 110.92 114.04 117.25 120.29 123.26 126.46 129.82"
    es8[ f ges as] bes[ c' d' es'] des'[ ces' bes as] ges[ e' dis' cis'] \bar "||"
    \key b \major b[ cis' dis' e'] fis'[ gis' ais' b'] cis''[ b' ais' gis'] fis'[ e' dis' cis'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.19) (Y-offset . 69.40))
    \euterpes-bars "51.01 91.86 133.26"
    \euterpes-places "12.26 14.69 17.03 19.76 22.18 24.45 26.79 29.37 31.71 34.06 36.32 38.67 41.09 43.67 46.01 48.43 | 53.43 55.93 58.27 60.69 63.04 65.30 67.88 70.38 72.64 75.07 77.64 79.91 82.33 84.60 87.02 89.36 | 94.67 96.94 99.28 101.78 104.28 106.55 108.65 111.39 113.97 116.39 118.73 121.15 123.50 125.84 128.26 131.00"
    dis'8[ e' fis' gis'] ais'[ b' cis'' dis''] e''[ dis'' cis'' b'] ais'[ gis' fis' e'] |
    fis'[ gis' ais' b'] cis''[ dis'' e'' fis''] gis''[ fis'' e'' dis''] cis''[ b' ais' gis'] |
    ais'[ b' cis'' dis''] e''[ fis'' gis'' ais''] b''[ ais'' gis'' fis''] e''[ dis'' cis'' b'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.19) (Y-offset . 82.18))
    \euterpes-bars "50.70 91.63 133.26"
    \euterpes-places "12.26 14.45 16.87 19.37 21.72 24.21 26.79 29.29 31.71 33.98 36.24 38.82 41.32 43.67 45.93 48.27 | 53.27 55.69 57.96 60.38 62.80 65.22 67.57 69.91 72.33 74.68 77.33 79.60 81.94 84.36 86.78 89.05 | 94.28 96.63 99.05 101.47 104.05 106.16 108.50 110.84 113.50 115.84 118.26 120.61 123.11 125.37 127.87 130.14"
    ais'8[ b' cis'' dis''] e''[ fis'' gis'' ais''] gis''[ fis'' e'' dis''] cis''[ b' ais' gis'] |
    fis'[ gis' ais' b'] cis''[ dis'' e'' fis''] e''[ dis'' cis'' b'] ais'[ gis' fis' e'] |
    dis'[ e' fis' gis'] ais'[ b' cis'' dis''] cis''[ b' ais' gis'] fis'[ e' dis' cis'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.19) (Y-offset . 94.65))
    \euterpes-bars "50.15 90.53 133.26"
    \euterpes-places "12.19 14.53 16.95 19.22 21.64 23.82 25.86 28.20 30.78 33.20 36.56 38.82 41.09 43.35 45.62 47.88 | 52.34 54.52 56.71 59.05 61.94 64.83 68.04 70.15 72.25 74.52 77.02 79.75 81.86 84.13 86.47 88.66 | 92.72 94.99 97.48 100.53 104.05 106.16 108.11 110.37 112.72 114.90 117.25 119.36 122.72 125.61 128.03 130.37"
    b8[ cis' dis' e'] fis'[ gis' ais' b'] ais'[ gis' fisis' e'] dis'[ cis' b ais] \bar "||"
    gis[-\tweak extra-offset #'(-1.1 . 1.2) ^\markup \sans \bold \fontsize #-5 "MINEUR" ais b cis'] dis'[ eis' fisis' gis'] ais'[ gis' fisis'! e'] dis'[ cis' b ais] |
    b[ cis' dis' eis'] fisis'[ gis' ais' b'] cis''[ b' ais' gis'] \oneSign fis'[ e' dis' cis'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.19) (Y-offset . 104.46))
    \euterpes-bars "51.48 92.72 132.32"
    \euterpes-places "11.95 15.08 18.20 20.47 22.50 24.84 27.03 29.29 32.57 34.68 37.10 39.37 41.87 43.98 46.40 49.29 | 53.98 56.09 58.04 60.30 62.49 64.83 68.35 70.77 73.04 76.08 79.28 81.32 83.66 86.00 88.27 90.45 | 95.30 97.48 99.75 102.09 104.28 106.39 108.73 111.94 114.20 116.23 118.58 120.84 123.03 125.06 128.42 130.53"
    dis'8[ eis' fisis' gis'] ais'[ b' cis'' dis''] e''![ dis'' cis'' b'] ais'[ gis' fisis' eis'!] |
    fisis'[ gis' ais' b'] cis''[ dis'' eis'' fisis''] gis''[ \oneSign fis'' e'' dis''] cis''[ b' ais' gis'] |
    fisis'[ gis' ais' b'] cis''[ dis'' e'' fis''!] e''[ dis'' cis'' b'] ais'[ gis' \oneSign fis' e'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.19) (Y-offset . 116.31))
    \euterpes-bars "47.96 86.24 126.23"
    \euterpes-places "12.03 14.92 17.97 20.07 22.03 24.14 26.25 28.43 30.39 32.57 34.84 36.95 40.07 42.10 44.21 46.24 | 50.15 52.26 54.37 57.18 60.46 62.49 64.52 66.71 68.97 71.24 73.27 76.32 78.50 80.53 82.57 84.60 | 88.42 90.38 92.56 94.52 97.41 100.22 103.27 105.30 108.19 111.08 113.11 115.37 117.33 120.22 122.32 124.43"
    dis'8[ eis' fisis' gis'] ais'[ b' cis'' dis''] cis''[ b' ais' gis'] \oneSign fis'[ e' dis' cis'] |
    b[ cis' dis' eis'] fisis'[ gis' ais' b'] ais'[ gis' fisis' e'] dis'[ cis' b ais] |
    gis[ ais b cis'] dis'[ eis' fisis' gis'] \oneSign fis'[ e' dis' cis'] b[ a gis fis] \bar "||"
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.19) (Y-offset . 126.75))
    \euterpes-bars "49.84 90.85 132.09"
    \euterpes-places "10.70 13.04 15.47 17.73 21.01 23.28 25.62 27.89 30.31 32.57 34.99 37.26 39.60 41.95 44.60 46.95 | 52.18 54.68 56.94 59.29 62.41 64.83 67.33 69.44 71.79 73.97 76.39 78.66 81.24 83.50 85.92 88.27 | 93.66 96.00 98.50 101.00 103.42 105.84 108.26 110.53 112.95 115.29 117.95 120.29 122.87 125.37 127.79 130.14"
    \key e \major e8[ fis gis a] b[ cis' dis' e'] fis'[ e' dis' cis'] b[ a gis fis] |
    gis[ a b cis'] dis'[ e' fis' gis'] a'[ gis' fis' e'] dis'[ cis' b a] |
    b[ cis' dis' e'] fis'[ gis' a' b'] cis''[ b' a' gis'] fis'[ e' dis' cis'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.19) (Y-offset . 136.43))
    \euterpes-bars "49.29 90.30 131.85"
    \euterpes-places "10.70 13.04 15.54 17.97 20.31 22.57 25.00 27.65 30.15 32.34 34.84 37.34 39.68 42.10 44.68 46.95 | 52.10 54.21 56.63 58.98 61.24 63.58 66.08 68.82 71.47 73.66 76.00 78.50 81.16 83.58 85.92 88.11 | 92.80 95.22 97.72 100.14 102.72 105.14 107.41 109.90 112.40 114.90 117.33 119.59 122.17 124.59 127.17 129.51"
    dis'8[ e' fis' gis'] a'[ b' cis'' dis''] e''[ dis'' cis'' b'] a'[ gis' fis' e'] |
    dis'[ e' fis' gis'] a'[ b' cis'' dis''] cis''[ b' a' gis'] fis'[ e' dis' cis'] |
    b[ cis' dis' e'] fis'[ gis' a' b'] a'[ gis' fis' e'] dis'[ cis' b a] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.19) (Y-offset . 147.27))
    \euterpes-bars "47.73 88.27 131.85"
    \euterpes-places "10.47 12.81 15.15 17.50 20.00 22.26 24.61 27.11 29.37 31.56 33.98 36.32 38.67 40.85 43.27 45.54 | 50.30 52.49 54.76 57.02 59.76 61.94 64.13 66.47 68.90 70.93 74.21 76.32 78.74 81.08 83.35 85.46 | 90.92 93.03 95.30 97.56 100.92 103.89 107.33 109.51 111.86 113.97 117.33 120.45 122.72 124.98 127.25 129.35"
    \stemDown gis8[ a b cis'] \stemNeutral dis'[ e' fis' gis'] fis'[ e' dis' cis'] b[ a gis fis] |
    e[ fis gis a] b[ cis' dis' e'] dis'[ cis' bis a] gis[ fis e dis] \bar "||"
    cis[-\tweak extra-offset #'(-1.5 . 0.3) ^\markup \sans \bold \fontsize #-5 "MINEUR" dis e fis] \stemDown gis[ ais bis cis'] \stemNeutral dis'[ cis' bis! a] gis[ fis e dis] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.19) (Y-offset . 155.90))
    \euterpes-bars "48.90 90.77 131.70"
    \euterpes-places "10.47 12.73 14.76 17.65 20.86 23.20 25.39 27.96 30.23 32.57 34.60 36.87 39.84 42.57 44.84 46.95 | 51.24 54.29 57.96 60.15 62.41 64.76 66.94 69.29 72.18 74.68 76.94 79.21 81.47 83.58 86.39 89.13 | 93.27 95.45 97.64 99.91 102.02 104.28 107.41 110.45 112.48 115.69 118.81 121.07 123.11 125.45 127.56 129.98"
    e8[ fis gis ais] bis[ cis' dis' e'] fis'[ e' dis' cis'] b[ a gis fis] |
    \stemDown gis[ ais bis cis'] \stemNeutral dis'[ e' fis' gis'] a'![ gis' fis' e'] dis'[ cis' bis! ais!] |
    bis[ cis' dis' e'] fis'[ gis' ais' bis'] cis''[ b' a' gis'] fis'[ e' dis' cis'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.19) (Y-offset . 165.05))
    \euterpes-bars "47.81 89.91 131.54"
    \euterpes-places "10.55 12.65 15.00 17.42 19.76 22.26 24.14 27.11 29.60 32.10 34.45 36.56 38.82 40.93 43.35 45.38 | 50.07 53.04 56.32 58.51 61.32 63.66 66.08 68.43 70.69 73.04 75.38 77.41 80.53 83.35 85.69 87.64 | 92.17 94.52 96.63 99.67 103.19 105.30 107.56 109.90 112.33 114.51 117.56 120.53 122.87 125.21 127.48 129.67"
    bis8[ cis' dis' e'] fis'[ gis' a' b'!] a'[ gis' fis' e'] dis'[ cis' b a] |
    gis[ ais bis cis'] dis'[ e' fis' gis'] fis'[ e' dis' cis'] b[ a gis fis] |
    e[ fis gis ais] bis[ cis' dis' e'] dis'[ cis' bis! a] gis[ fis e dis] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.19) (Y-offset . 174.74))
    \euterpes-bars "50.23 93.66 131.54"
    \euterpes-places "10.15 12.58 15.08 17.34 20.00 23.04 26.40 28.59 31.79 34.84 36.79 38.82 41.09 44.37 46.48 48.35 | 57.88 60.07 62.33 64.76 67.10 69.13 71.24 73.35 75.61 77.88 80.38 82.64 84.75 87.10 89.44 91.70 | 95.92 98.03 100.30 102.56 104.98 107.09 109.28 111.78 113.97 116.08 118.34 120.68 123.03 125.21 127.32 129.67"
    cis8[ dis e fis] gis[ ais bis cis'] b[ a gis fis] e[ d' cis' b] \bar "||"
    \key a \major a[ b cis' d'] e'[ fis' gis' a'] b'[ a' gis' fis'] e'[ d' cis' b] |
    cis'[ d' e' fis'] gis'[ a' b' cis''] d''[ cis'' b' a'] gis'[ fis' e' d'] |
    \pageBreak
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 6.21))
    \euterpes-bars "53.12 94.28 134.51"
    \euterpes-places "14.45 16.95 19.29 21.79 24.21 26.56 28.90 31.40 33.74 35.85 38.43 40.77 43.35 45.38 48.12 50.38 | 55.85 58.04 60.69 62.96 65.54 68.04 70.46 72.80 75.14 77.64 80.30 82.49 84.67 87.02 89.44 91.78 | 97.02 99.28 101.78 104.12 106.47 108.97 111.15 113.81 116.31 118.65 121.15 123.34 125.84 128.18 130.68 132.95"
    e'8[ fis' gis' a'] b'[ cis'' d'' e''] fis''[ e'' d'' cis''] b'[ a' gis' fis'] |
    gis'[ a' b' cis''] d''[ e'' fis'' gis''] a''[ gis'' fis'' e''] d''[ cis'' b' a'] |
    gis'[ a' b' cis''] d''[ e'' fis'' gis''] fis''[ e'' d'' cis''] b'[ a' gis' fis'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 18.95))
    \euterpes-bars "52.26 93.34 134.51"
    \euterpes-places "14.29 16.79 19.22 21.79 24.14 26.56 28.90 31.40 33.74 36.17 38.51 40.85 43.27 45.38 47.81 50.07 | 54.84 57.10 59.52 61.87 64.36 66.71 69.29 71.71 74.13 76.55 78.97 81.24 83.66 85.85 88.42 90.61 | 95.45 97.72 100.30 102.56 105.14 107.48 109.90 112.17 114.75 117.17 120.45 122.79 125.29 127.48 130.06 132.25"
    e'8[ fis' gis' a'] b'[ cis'' d'' e''] d''[ cis'' b' a'] gis'[ fis' e' d'] |
    cis'[ d' e' fis'] gis'[ a' b' cis''] b'[ a' gis' fis'] e'[ d' cis' b] |
    a[ b cis' d'] e'[ fis' gis' a'] gis'[ fis' eis' d'] cis'[ b a gis] \bar "||"
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 28.97))
    \euterpes-bars "52.65 93.50 134.51"
    \euterpes-places "14.37 16.48 18.75 20.86 23.36 26.32 29.06 31.32 33.67 35.62 38.67 41.48 43.90 46.01 48.27 50.38 | 54.84 57.02 59.37 62.26 65.22 67.41 69.68 71.63 73.89 76.16 78.58 80.53 83.42 86.39 88.74 90.92 | 95.92 98.58 101.55 103.58 105.92 107.95 110.37 112.25 115.69 117.72 120.06 122.17 124.43 126.46 129.75 132.87"
    fis8[-\tweak extra-offset #'(-2.9 . 0.4) ^\markup \sans \bold \fontsize #-5 "MINEUR" gis a b] cis'[ dis' eis' fis'] gis'[ fis' eis'! d'] cis'[ b a gis] |
    a[ b cis' dis'] eis'[ fis' gis' a'] b'[ a' gis' fis'] e'[ d' cis' b] |
    cis'[ dis' eis' fis'] gis'[ a' b' cis''] d''![ cis'' b' a'] gis'[ fis' eis'! dis'!] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 39.56))
    \euterpes-bars "53.27 92.72 134.51"
    \euterpes-places "14.37 16.64 18.90 21.25 23.51 25.78 28.75 31.87 34.37 37.42 40.46 42.49 44.91 46.87 49.05 51.09 | 55.69 57.80 59.99 62.26 64.52 66.79 69.13 72.25 74.91 77.18 79.52 81.78 83.97 86.00 88.66 90.77 | 95.14 97.88 101.23 103.50 105.84 108.11 110.37 112.56 114.98 117.33 119.90 122.09 125.29 128.26 130.68 132.95"
    eis'8[ fis' gis' a'] b'[ cis'' dis'' eis''] fis''[ e'' d'' cis''] b'[ a' gis' fis'] |
    eis'[ fis' gis' a'] b'[ cis'' d'' e''!] d''[ cis'' b' a'] gis'[ fis' e' d'] |
    cis'[ dis' eis' fis'] gis'[ a' b' cis''] b'[ a' gis' fis'] e'[ d' cis' b] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 51.21))
    \euterpes-bars "52.02 93.34 133.10"
    \euterpes-places "14.06 16.25 18.43 21.32 24.29 26.48 28.67 31.09 33.20 35.15 38.04 40.85 43.12 45.31 47.49 49.60 | 54.05 56.09 58.27 60.62 63.51 66.32 69.75 71.79 74.75 77.64 79.99 82.17 84.21 86.86 89.20 91.39 | 98.89 101.00 103.34 105.53 108.50 110.61 112.95 115.14 117.40 119.51 121.70 123.73 126.00 128.03 130.37 132.48"
    a8[ b cis' dis'] eis'[ fis' gis' a'] gis'[ fis' eis'! d'] cis'[ b a gis] |
    fis[ gis a b] cis'[ dis' eis' fis'] e'[ d' cis' b] a[ g fis e] \bar "||"
    \key d \major d[ e fis g] a[ b cis' d'] e'[ d' cis' b] a[ g fis e] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 60.30))
    \euterpes-bars "51.79 93.27 134.51"
    \euterpes-places "12.73 15.08 17.42 19.68 23.04 25.70 28.04 30.54 33.04 35.23 37.73 39.92 42.49 44.68 47.34 49.45 | 54.21 56.48 59.13 61.47 64.05 66.40 69.05 71.63 74.05 76.32 78.89 81.16 83.66 85.92 88.50 90.61 | 95.69 97.95 100.53 103.03 105.61 107.95 110.37 112.72 115.06 117.33 120.06 122.40 125.14 127.40 129.90 132.64"
    fis8[ g a b] cis'[ d' e' fis'] g'[ fis' e' d'] cis'[ b a g] |
    a[ b cis' d'] e'[ fis' g' a'] b'[ a' g' fis'] e'[ d' cis' b] |
    cis'[ d' e' fis'] g'[ a' b' cis''] d''[ cis'' b' a'] g'[ fis' e' d'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 70.94))
    \euterpes-bars "51.40 92.95 134.51"
    \euterpes-places "12.65 15.08 17.58 20.07 22.42 24.76 27.50 29.92 32.42 34.60 37.34 39.76 42.18 44.45 46.95 49.05 | 53.82 56.01 58.43 60.77 63.35 65.69 68.35 70.69 73.27 75.38 78.11 80.30 82.96 85.06 87.56 89.91 | 95.38 97.80 100.14 102.48 105.61 107.95 110.37 112.87 115.29 117.64 119.98 122.40 124.75 127.01 129.75 131.85"
    cis'8[ d' e' fis'] g'[ a' b' cis''] b'[ a' g' fis'] e'[ d' cis' b] |
    a[ b cis' d'] e'[ fis' g' a'] g'[ fis' e' d'] cis'[ b a g] |
    fis[ g a b] cis'[ d' e' fis'] e'[ d' cis' b] a[ g fis e] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 81.35))
    \euterpes-bars "50.77 92.41 134.51"
    \euterpes-places "12.50 14.84 17.11 19.53 21.95 24.14 26.40 28.75 30.93 32.96 36.17 38.98 41.32 43.74 46.09 48.35 | 53.27 55.62 58.12 60.30 62.65 65.93 69.29 71.63 74.13 76.32 78.89 81.86 83.97 86.16 88.50 90.61 | 94.91 96.94 99.20 102.17 105.53 107.87 110.22 112.48 114.75 117.17 119.43 121.70 124.98 128.18 130.60 132.87"
    d8[ e fis g] \stemUp a[ b cis' d'] \stemNeutral cis'[ b ais g!] \stemUp fis[ e' d' cis'] \stemNeutral \bar "||"
    b[-\tweak extra-offset #'(-1.0 . 1.1) ^\markup \sans \bold \fontsize #-5 "MINEUR" cis' d' e'] fis'[ gis' ais' b'] cis''[ b' ais'! g'] fis'[ e' d' cis'] |
    d'[ e' fis' gis'] ais'[ b' cis'' d''] e''[ d'' cis'' b'] a'[ g' fis' e'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 92.19))
    \euterpes-bars "52.88 94.67 134.51"
    \euterpes-places "12.65 15.62 18.36 20.78 23.12 25.46 27.89 30.07 33.28 35.78 38.12 40.46 42.81 44.99 47.81 50.85 | 55.54 57.65 59.91 62.18 64.44 66.55 69.83 73.11 75.38 78.19 81.55 83.66 86.00 88.27 90.61 92.72 | 97.09 99.44 101.78 103.97 106.16 108.81 111.15 114.04 116.39 118.65 121.00 123.26 125.53 127.87 130.45 132.87"
    fis'8[ gis' ais' b'] cis''[ d'' e'' fis''] g''![ fis'' e'' d''] cis''[ b' ais'! gis'!] |
    ais'[ b' cis'' d''] e''[ fis'' gis'' ais''] b''[ a'' g'' fis''] e''[ d'' cis'' b'] |
    ais'[ b' cis'' d''] e''[ fis'' g'' a''!] g''[ fis'' e'' d''] cis''[ b' a' g'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 105.18))
    \euterpes-bars "50.54 90.30 131.93"
    \euterpes-places "12.50 15.70 18.59 20.70 22.65 25.00 27.34 29.53 31.40 33.51 35.46 37.57 40.70 43.82 46.09 48.43 | 52.80 54.99 57.26 60.23 63.51 65.69 68.04 70.30 72.64 74.75 77.02 79.99 82.33 84.28 86.31 88.27 | 92.64 94.67 96.94 99.13 101.23 104.67 107.41 109.44 112.64 115.45 117.72 119.90 122.01 124.98 127.09 129.28"
    fis'8[ gis' ais' b'] cis''[ d'' e'' fis''] e''[ d'' cis'' b'] a'[ g' fis' e'] |
    d'[ e' fis' gis'] ais'[ b' cis'' d''] cis''[ b' ais' g'] fis'[ e' d' cis'] |
    b[ cis' d' e'] fis'[ gis' ais' b'] a'[ g' fis' e'] d'[ c' b a] \bar "||"
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 116.81))
    \euterpes-bars "50.30 92.33 134.35"
    \euterpes-places "11.33 13.75 16.25 18.51 21.79 24.21 26.71 29.06 31.40 33.98 36.56 39.21 41.56 43.82 46.09 48.20 | 53.35 55.69 58.19 60.77 63.19 65.69 68.19 70.69 72.88 75.30 78.03 80.30 82.72 85.22 87.88 90.14 | 95.06 97.33 99.91 102.41 104.91 107.33 109.83 112.40 114.75 117.25 119.83 122.25 124.67 126.93 129.59 132.01"
    \key g \major g8[ a b c'] d'[ e' fis' g'] a'[ g' fis' e'] d'[ c' b a] |
    b[ c' d' e'] fis'[ g' a' b'] c''[ b' a' g'] fis'[ e' d' c'] |
    d'[ e' fis' g'] a'[ b' c'' d''] e''[ d'' c'' b'] a'[ g' fis' e'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 128.04))
    \euterpes-bars "50.30 92.02 134.28"
    \euterpes-places "11.25 13.67 16.17 18.83 21.25 23.67 25.93 28.59 31.09 33.43 35.78 38.04 40.77 43.04 45.46 47.57 | 53.04 55.62 57.80 60.23 62.72 65.15 67.96 70.38 72.80 75.30 77.64 80.14 82.57 84.91 87.41 89.60 | 94.83 97.25 99.83 102.17 104.59 107.17 109.67 112.01 114.59 116.86 119.43 121.70 124.20 126.78 129.43 131.62"
    fis'8[ g' a' b'] c''[ d'' e'' fis''] g''[ fis'' e'' d''] c''[ b' a' g'] |
    fis'[ g' a' b'] c''[ d'' e'' fis''] e''[ d'' c'' b'] a'[ g' fis' e'] |
    d'[ e' fis' g'] a'[ b' c'' d''] c''[ b' a' g'] fis'[ e' d' c'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 140.13))
    \euterpes-bars "49.52 91.24 134.20"
    \euterpes-places "11.17 13.59 16.09 18.67 21.01 23.36 25.62 28.04 30.46 32.65 35.15 37.42 39.84 42.10 44.52 46.79 | 51.71 53.98 56.40 58.66 61.71 63.82 66.24 68.58 70.93 72.80 75.93 79.05 81.55 83.50 86.00 88.19 | 94.05 96.24 98.42 100.61 103.81 106.94 110.22 112.56 114.98 117.25 119.51 122.64 124.98 127.25 129.75 131.85"
    b8[ c' d' e'] fis'[ g' a' b'] a'[ g' fis' e'] d'[ c' b a] |
    g[ a b c'] d'[ e' fis' g'] fis'[ e' dis' c'!] b[ a g fis] \bar "||"
    e[-\tweak extra-offset #'(-1.0 . 0.4) ^\markup \sans \bold \fontsize #-5 "MINEUR" fis g a] b[ cis' dis' e'] fis'[ e' dis'! c'] b[ a g fis] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 149.45))
    \euterpes-bars "49.91 92.56 134.04"
    \euterpes-places "11.17 13.44 15.54 18.59 21.64 23.90 26.09 28.35 30.62 32.89 34.84 36.87 40.07 43.04 45.62 47.88 | 52.26 55.38 58.66 60.85 63.04 65.30 67.49 69.68 72.96 75.07 77.41 79.60 81.86 83.82 87.10 89.99 | 95.06 97.09 99.20 101.31 103.66 105.61 108.73 112.17 114.44 117.25 120.76 122.79 125.14 127.56 129.82 131.93"
    g8[ a b cis'] dis'[ e' fis' g'] a'[ g' fis' e'] d'[ c' b a] |
    b[ cis' dis' e'] fis'[ g' a' b'] c''![ b' a' g'] fis'[ e' dis'! cis'!] |
    dis'[ e' fis' g'] a'[ b' cis'' dis''] e''[ d'' c'' b'] a'[ g' fis' e'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 159.57))
    \euterpes-bars "49.05 92.02 133.96"
    \euterpes-places "11.17 13.36 15.70 18.12 20.39 23.04 25.15 28.20 30.46 32.81 35.23 37.42 39.92 42.02 44.60 46.71 | 51.16 54.44 57.88 60.15 62.65 64.83 67.33 69.75 72.10 74.21 76.78 78.89 82.17 85.14 87.64 89.83 | 94.28 96.63 98.97 102.02 105.69 108.11 110.53 113.03 115.37 117.56 119.83 122.95 125.37 127.64 129.90 132.01"
    dis'8[ e' fis' g'] a'[ b' c'' d''!] c''[ b' a' g'] fis'[ e' d' c'] |
    b[ cis' dis' e'] fis'[ g' a' b'] a'[ g' fis' e'] d'[ c' b a] |
    g[ a b cis'] dis'[ e' fis' g'] fis'[ e' dis' c'] b[ a g fis] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 171.37))
    \euterpes-bars "54.44 96.86 133.49"
    \euterpes-places "10.94 13.20 15.62 18.04 21.17 24.37 27.57 29.68 33.04 36.24 38.67 41.01 43.20 46.32 48.74 51.24 | 58.82 60.77 63.12 65.46 68.04 70.30 72.80 75.22 78.43 80.69 83.19 85.53 87.88 90.38 92.41 94.91 | 99.44 101.86 104.12 106.31 108.42 110.76 113.26 115.53 117.72 120.06 122.32 124.90 127.40"
    e8[ fis g a] b[ cis' dis' e'] d'[ c' b a] g[ f e d] \bar "||"
    \key c \major c[ d e f] g[ a b c'] d'[ e' f' g'] a'[ b' c'' b'] |
    a'[ g' f' e'] d'[ c' b a] g[ f e d] c4 \bar "|."
  }
  \layout { indent = 17.81\mm short-indent = -6.88\mm line-width = 305.64\mm }
}
