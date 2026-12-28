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
% Exercise 16: printed pages 133. Places are the scan's.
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
  first-page-number = 133
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \bold \fromproperty #'page:page-number-string "" } % printed page number
  evenFooterMarkup = \markup \raise #8.28 \with-dimensions #'(0 . 0) #'(-8.28 . 0) \fill-line { \line { \hspace #61.08 \bold \fontsize #-2.5 "A. L. 16588" } "" }
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #8.0 \bold \fromproperty #'page:page-number-string \hspace #3.6 } } % printed page number
  oddFooterMarkup = \markup \raise #8.28 \with-dimensions #'(0 . 0) #'(-8.28 . 0) \fill-line { \line { \hspace #61.08 \bold \fontsize #-2.5 "A. L. 16588" } "" }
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
% a sharp or flat after a double one, without the natural before it
oneSign = \once \set Staff.extraNatural = ##f
% facsimile only: end
%{ optimized only:
oneSign = {}
%}

\markup \with-dimensions #'(0 . 0) #'(0 . 0) \overlay {
  \translate #'(10.62 . -10.83) \concat { \fontsize #3 "E. J. " \fontsize #5 \bold "16" }
  \translate #'(8.75 . -18.79) \fontsize #0.2 \override #'(line-width . 72.72) \justify-line { "A" "travailler" "successivement" "avec" "chacune" "des" "articulations" "suivantes:" }
  \translate #'(8.75 . -42.15) \sans \bold "A"
  \translate #'(8.44 . -113.86) \sans \bold "B"
}
\noPageBreak
\score {
  \new Staff \with { \omit StaffSymbol \omit Clef \hide NoteHead \magnifyStaff #0.7 } \fixed c' {
    \override Beam.positions = #'(2 . 2) \override Script.extra-offset = #'(0.6 . 0) \override Slur.extra-offset = #'(0.6 . 0.5)
    \stemUp \slurDown \bar "||-start"
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 26.39))
    \euterpes-bars "19.86 37.27 54.23 71.42 88.71 105.90 123.08 140.27 157.45 174.64"
    \euterpes-places "4.54 6.38 8.19 10.12 12.02 13.77 15.57 17.48 | 21.72 23.57 25.44 27.30 29.20 30.95 32.95 34.89 | 39.24 40.97 42.76 44.49 46.61 48.34 50.12 51.85 | 55.98 57.92 59.72 61.56 63.57 65.31 67.29 69.04 | 73.39 75.13 76.93 78.86 80.76 82.51 84.58 86.34 | 90.46 92.41 94.19 95.93 97.94 99.58 101.59 103.52 | 108.10 109.62 111.61 113.34 115.24 117.00 118.99 120.93 | 125.06 126.80 128.61 130.52 132.42 134.35 136.15 137.89 | 142.13 143.96 145.75 147.49 149.38 151.20 153.11 154.85 | 159.65 161.58 163.37 165.12 167.24 168.99 170.75 172.48"
    \once \override Staff.TimeSignature.extra-offset = #'(-1 . 0) \time 6/8 \set Timing.measureLength = #1/4 e32[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "1" e e e] e[ e e e]) \bar "||" \noBreak
    e32[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "2" e e e]) e[( e e e]) \bar "||" \noBreak
    e32[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "3" e( e e]) e[-. e( e e]) \bar "||" \noBreak
    e32[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "4" e e) e]-. e[( e e) e]-. \bar "||" \noBreak
    e32[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "5" e) e-. e]-. e[( e) e-. e]-. \bar "||" \noBreak
    e32[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "6" e-. e( e]) e[-. e-. e( e]) \bar "||" \noBreak
    e32[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "7" e( e) e]-. e[-. e( e) e]-. \bar "||" \noBreak
    e32[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "8" e) e( e]) e[( e) e( e]) \bar "||" \noBreak
    e32[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "9" e( e) e]( e[) e( e) e]\laissezVibrer \bar "||" \noBreak
    e32[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "10" e-. e-. e]-. e[-. e-. e-. e]-. \bar "||"
  }
  \layout { indent = 11.64\mm short-indent = 11.64\mm line-width = 291.57\mm \context { \Score \barsFirst } }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 6/8
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 37.48))
    \euterpes-bars "112.79"
    \euterpes-places "10.55 14.53 18.98 23.12 27.18 31.40 35.62 40.07 44.37 48.43 52.80 57.10 61.24 65.69 69.83 74.13 78.43 82.41 86.63 91.08 95.53 99.59 103.97 108.34"
    c32[ es ges beses] cis[ e g bes] d[ f as ces'] dis[ fis a c'] e[ g bes! des'] eis[ gis b d'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 50.31))
    \euterpes-bars "60.54 122.40"
    \euterpes-places "5.78 7.42 9.14 11.72 14.22 16.87 19.45 22.03 24.37 26.87 29.37 32.03 33.90 35.70 38.43 40.85 42.96 45.62 48.27 50.85 52.73 54.37 56.16 58.98 | 62.80 65.30 67.96 71.32 74.13 76.55 79.21 82.72 84.83 86.55 89.44 92.17 94.59 97.25 99.98 102.48 104.05 105.76 108.42 110.92 113.50 116.08 118.65 121.00"
    \stemDown fis32[ a c' es'] \stemNeutral g![ bes des' fes'] gis[ b d' f'] a[ c' es'! ges'] ais[ cis' e' g'] b[ d' f' as'] |
    c'[ es' ges' beses'] cis'[ e' g' bes'] d'[ f' as' ces''] dis'[ fis' a' c''] e'[ g' bes'! des''] eis'[ gis' b' d''] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 61.69))
    \euterpes-bars "63.04 122.48"
    \euterpes-places "5.62 7.42 9.30 12.19 14.69 17.42 20.07 22.73 25.23 27.73 30.39 33.12 34.84 36.63 39.53 42.34 44.60 47.34 49.91 52.49 54.44 56.32 58.27 61.08 | 65.30 67.96 70.54 73.97 76.32 78.74 81.00 84.52 86.55 88.19 90.85 93.81 95.69 97.48 99.44 101.23 103.97 105.69 107.64 110.30 112.72 115.37 118.03 120.76"
    fis'32[ a' c'' es''] g'![ bes' des'' fes''] gis'[ b' d'' f''] a'[ c'' es''! ges''] ais'[ cis'' e'' g''] b'[ d'' f'' as''] |
    c''[ es'' ges'' beses''] cis''[ e'' g'' bes''] d''[ f'' as'' ces'''] ces'''[ as'' f'' d''] bes''![ g'' e'' cis''!] a''[ fis'' dis'' bis'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 77.20))
    \euterpes-bars "63.43 122.32"
    \euterpes-places "5.55 8.20 10.70 13.36 15.23 16.87 19.61 22.34 24.84 27.57 30.07 32.57 34.21 36.09 37.73 40.31 42.57 45.07 47.73 50.46 52.57 55.15 57.65 61.24 | 65.61 67.26 69.91 72.57 74.75 77.18 79.75 82.41 84.36 86.00 88.66 91.24 93.74 96.47 98.97 101.55 104.20 106.08 108.11 110.76 113.03 115.61 118.18 120.76"
    as''32[ f''! d''! b'!] g''[ e'' cis'' ais'] ges''[ es'' c'' a'] f''[ d'' b' gis'] e''[ cis'' ais' fisis'] es''[ c'' a' fis'] |
    d''[ b' gis' eis'] des''[ bes' g' e'] c''[ a' fis' dis'] ces''[ as' f' d'] bes'![ g' e' cis'] a'[ fis' dis' bis] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 92.41))
    \euterpes-bars "60.62 116.47 121.47"
    \euterpes-places "5.55 8.05 10.39 12.65 14.45 15.94 18.43 21.09 23.20 25.93 28.35 30.62 32.26 33.82 35.46 37.96 40.31 42.73 45.31 47.96 50.15 52.49 54.99 58.58 | 62.65 64.05 66.71 69.21 71.71 74.29 76.63 78.97 80.69 82.10 84.60 87.17 89.75 92.25 94.44 96.78 99.44 100.84 102.25 104.75 107.01 109.44 111.78 114.28 | 118.73"
    as'32[ f'! d'! b!] g'[ e' cis' ais] ges'[ es' c' a] f'[ d' b gis] \stemDown e'[ cis' ais fisis] \stemNeutral \stemDown es'[ c' a fis] \stemNeutral |
    d'[ b gis eis] des'[ bes g e] c'[ a fis dis] ces'[ as f d] bes![ g e cis] a[ fis dis bis,] |
    bis,2. \bar "|."
  }
  \layout { indent = 33.86\mm short-indent = 11.64\mm line-width = 289.06\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 6/8
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 108.32))
    \euterpes-bars "112.72"
    \euterpes-places "10.55 14.61 18.90 23.12 27.34 31.32 35.62 39.99 44.21 48.35 52.73 57.02 61.40 65.85 70.07 74.44 78.50 82.96 87.10 91.39 95.77 100.06 104.12 108.58"
    c32[ ges es beses] cis[ g e \oneSign bes] d[ as f ces'] dis[ a fis c'] e[ bes! g des'] eis[ b gis d'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 121.68))
    \euterpes-bars "61.44 122.75"
    \euterpes-places "6.05 7.69 9.65 12.07 14.72 16.99 19.80 22.30 25.04 27.38 30.19 32.61 34.72 37.30 39.02 41.67 44.33 46.91 49.64 52.30 53.86 55.58 57.30 59.87 | 64.01 66.28 69.25 72.53 75.26 77.68 80.65 83.23 84.87 87.53 89.09 91.90 94.56 97.21 99.87 102.52 104.09 106.66 108.38 111.27 113.77 116.19 118.77 121.27"
    \stemDown fis32[ c' a es'] \stemNeutral g![ des' bes fes'] gis[ d' b f'] a[ es'! c' ges'] ais[ e' cis' g'] b[ f' d' as'] |
    c'[ ges' es' beses'] cis'[ g' e' bes'] d'[ as' f' ces''] dis'[ a' fis' c''] e'[ bes'! g' des''] eis'[ b' gis' d''] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 133.09))
    \euterpes-bars "62.14 122.75"
    \euterpes-places "6.05 7.77 9.65 12.15 13.87 16.60 19.33 22.30 25.04 27.46 30.27 33.24 35.03 37.69 39.56 42.38 44.95 47.69 50.03 52.92 54.56 56.20 58.00 60.73 | 64.72 66.83 69.56 73.00 75.65 78.07 80.89 83.78 85.18 87.84 89.87 92.76 94.71 96.43 99.09 100.88 104.09 105.80 107.76 110.65 113.38 115.80 118.77 121.35"
    fis'32[ c'' a' es''] g'[ des'' bes' fes''] gis'[ d'' b' f''] a'[ es''! c'' ges''] ais'[ e'' cis'' g''] b'[ f'' d'' as''] |
    c''[ ges'' es'' beses''] cis''[ g'' e'' bes''] d''[ as'' f'' ces'''] ces'''[ f'' as''! d''] bes''![ e'' g'' cis''!] a''[ dis'' fis'' bis'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 148.67))
    \euterpes-bars "62.69 122.60"
    \euterpes-places "5.82 7.62 9.57 11.91 13.55 16.36 18.08 20.82 23.24 25.97 28.63 31.21 33.00 34.80 36.60 39.17 41.75 44.25 46.98 49.64 52.06 54.48 56.98 60.58 | 64.95 67.68 69.40 72.06 74.48 76.98 79.64 82.37 84.17 86.98 88.85 91.35 93.77 96.35 98.77 101.74 104.40 105.96 107.76 110.49 112.99 115.65 118.38 121.04"
    as''32[ d'' f'' b'!] g''[ cis'' e'' ais'] ges''[ c'' es'' a'] f''[ b' d'' gis'] e''[ ais' cis'' fisis'] es''[ a' c'' fis'] |
    d''[ gis' b' eis'] des''[ g' bes' e'] c''[ fis' a' dis'] ces''[ f' as' d'] bes'![ e' g' cis'] a'[ dis' fis' bis] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 163.41))
    \euterpes-bars "60.73 116.58 121.82"
    \euterpes-places "6.05 8.40 10.82 13.16 14.96 17.46 19.25 21.83 24.33 26.60 29.18 31.52 33.24 34.64 36.52 38.86 41.13 43.39 46.05 48.47 50.89 53.23 55.66 58.94 | 62.84 65.03 66.59 69.09 71.82 74.17 76.67 78.85 80.57 83.15 84.79 87.13 89.87 92.13 94.71 96.98 99.71 101.04 102.76 105.02 107.68 109.79 112.52 114.63 | 118.61"
    as'32[ d'! f'! b!] g'[ cis' e' ais] ges'[ c' es' a] f'[ b d' gis] \stemDown e'[ ais cis' fisis] \stemNeutral \stemDown es'[ a c' fis] \stemNeutral |
    d'[ gis b eis] des'[ g bes e] c'[ fis a dis] ces'[ f as d] bes![ e g cis] a[ dis fis bis,] |
    bis,2. \bar "|."
  }
  \layout { indent = 32.98\mm short-indent = 9.96\mm line-width = 288.01\mm }
}
