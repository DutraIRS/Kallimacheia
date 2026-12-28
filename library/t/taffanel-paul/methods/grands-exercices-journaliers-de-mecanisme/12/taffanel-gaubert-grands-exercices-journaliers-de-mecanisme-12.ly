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
% Exercise 12: printed pages 126 to 127. Places are the scan's.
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
  first-page-number = 126
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #6.2 \lower #5.1 \bold \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \raise #11.72 \with-dimensions #'(0 . 0) #'(-11.72 . 0) \fill-line { \line { \hspace #64.05 \bold \fontsize #-2.5 "A. L. 16588" } "" }
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #7.6 \bold \fromproperty #'page:page-number-string \hspace #5.4 } } % printed page number
  oddFooterMarkup = \markup \raise #8.59 \with-dimensions #'(0 . 0) #'(-8.59 . 0) \fill-line { \line { \hspace #61.55 \bold \fontsize #-2.5 "A. L. 16588" } "" }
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
  \translate #'(12.50 . -8.01) \concat { \concat { \fontsize #3 "E. J. " \fontsize #5 \bold "12" } \fontsize #-0.1 \line { \bold " — " \bold \italic "ARPÈGES" } }
  \translate #'(10.00 . -14.26) \fontsize #0.4 \override #'(line-width . 74.75) \justify-line { "A" "travailler" "successivement" "avec" "chacune" "des" "articulations" "suivantes:" }
}
\noPageBreak
\score {
  \new Staff \with { \omit StaffSymbol \omit Clef \hide NoteHead \magnifyStaff #0.7 } \fixed c' {
    \override Beam.positions = #'(2 . 2) \override Script.extra-offset = #'(0.6 . 0) \override Slur.extra-offset = #'(0.6 . 0.5)
    \stemUp \slurDown \bar "||-start"
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 19.84))
    \euterpes-bars "51.11 77.00 91.84 106.79 121.74 136.03 150.31 173.75"
    \euterpes-places "5.10 7.94 10.83 13.58 16.48 19.33 22.04 24.96 27.86 30.51 33.40 36.23 39.24 42.08 44.99 47.84 | 53.75 56.60 59.50 62.34 65.24 68.19 70.90 73.95 | 79.97 82.82 85.91 88.57 | 94.70 97.55 100.45 103.30 | 109.88 112.73 115.63 118.47 | 124.28 126.82 130.11 132.87 | 138.45 141.29 144.18 146.93 | 152.51 155.11 157.80 160.32 163.00 165.62 168.28 170.92"
    \once \override Staff.TimeSignature.extra-offset = #'(-1 . 0) \time 4/4 e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "1" e e e] e[ e e e] e[ e e e] e[ e e e]) \bar "||" \noBreak
    \set Timing.measureLength = #1/2 e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "2" e e e] e[ e e e]) \bar "||" \noBreak
    \set Timing.measureLength = #1/4 e16[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "3" e( e e]) \bar "||" \noBreak
    e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "4" e e) e]-. \bar "||" \noBreak
    e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "5" e) e-. e]-. \bar "||" \noBreak
    e16[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "6" e-. e( e]) \bar "||" \noBreak
    e16[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "7" e( e) e]-. \bar "||" \noBreak
    \set Timing.measureLength = #1/2 e16[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "8" e( e) e]( e[) e( e) e]\laissezVibrer \bar "||"
  }
  \layout { indent = 14.81\mm short-indent = 14.81\mm line-width = 293.33\mm \context { \Score \barsFirst } }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 4/4
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 33.35))
    \euterpes-bars "60.46 112.56"
    \euterpes-places "10.86 14.06 17.18 20.07 23.12 26.09 29.14 32.18 35.23 38.28 41.40 44.52 47.73 50.77 54.13 56.94 | 62.72 65.69 69.13 71.86 75.14 78.11 81.55 84.52 87.88 91.08 94.05 97.02 100.14 103.27 106.23 109.44"
    b16[ dis' fis' a'] b'[ dis'' fis'' a''] b''[ a'' fis'' dis''] b'[ a' fis' dis'] |
    b[ d'! fis' a'] b'[ d'' fis'' a''] b''[ a'' fis'' d''] b'[ a' fis' d'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.89) (Y-offset . 46.09))
    \euterpes-bars "63.19 121.93"
    \euterpes-places "7.03 10.39 13.83 17.26 20.78 24.14 27.73 31.32 34.68 38.04 41.56 45.15 48.59 52.18 55.69 59.13 | 65.61 68.82 72.33 75.85 79.28 82.80 86.39 89.91 93.42 96.86 100.38 103.73 107.25 110.84 114.59 117.95"
    b16[ d' f'! a'] b'[ d'' f'' a''] b''[ a'' f'' d''] b'[ a' f' d'] |
    b[ d' f' as'] b'[ d'' f'' as''] b''[ as'' f'' d''] b'[ as' f' d'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.89) (Y-offset . 58.96))
    \euterpes-bars "63.12 121.93"
    \euterpes-places "7.11 10.55 13.83 17.42 20.86 24.14 27.65 31.17 34.76 38.04 41.71 45.23 48.59 52.18 56.01 59.21 | 65.61 68.97 72.41 75.93 79.52 82.88 86.47 89.99 93.58 96.94 100.45 103.81 107.25 110.84 114.51 117.87"
    bes16[ d' f' as'] bes'[ d'' f'' as''] bes''[ as'' f'' d''] bes'[ as' f' d'] |
    bes[ des' f' as'] bes'[ des'' f'' as''] bes''[ as'' f'' des''] bes'[ as' f' des'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.89) (Y-offset . 72.38))
    \euterpes-bars "63.19 121.93"
    \euterpes-places "7.19 10.70 13.98 17.50 20.86 24.37 27.73 31.48 34.68 38.20 41.71 45.15 48.59 52.18 55.93 59.29 | 65.77 68.90 72.33 76.08 79.36 82.96 86.63 89.99 93.50 97.02 100.53 103.73 107.41 110.92 114.59 117.95"
    ais16[ cis' e' gis'] ais'[ cis'' e'' gis''] ais''[ gis'' e'' cis''] ais'[ gis' e' cis'] |
    ais[ cis' e' g'!] ais'[ cis'' e'' g''!] ais''[ g'' e'' cis''] ais'[ g' e' cis'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.89) (Y-offset . 85.86))
    \euterpes-bars "63.19 121.93"
    \euterpes-places "7.19 10.70 14.06 17.50 20.93 24.37 27.89 31.25 34.76 38.28 41.79 45.15 48.59 52.10 55.77 59.29 | 65.77 69.05 72.33 75.93 79.52 83.03 86.63 89.91 93.58 97.09 100.45 103.89 107.41 110.92 114.75 118.03"
    a!16[ cis' e' g'] a'[ cis'' e'' g''] a''[ g'' e'' cis''] a'[ g' e' cis'] |
    a[ c'! e' g'] a'[ c''! e'' g''] a''[ g'' e'' c''] a'[ g' e' c'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.89) (Y-offset . 97.74))
    \euterpes-bars "63.12 121.93"
    \euterpes-places "7.03 10.55 14.06 17.50 21.01 24.29 27.96 31.32 34.92 38.20 41.79 45.38 48.74 52.18 55.85 59.44 | 65.77 68.97 72.57 76.00 79.36 82.88 86.55 90.06 93.42 97.02 100.61 103.89 107.41 111.00 114.59 118.11"
    a16[ c' es' g'] a'[ c'' es'' g''] a''[ g'' es'' c''] a'[ g' es' c'] |
    a[ c' es' ges'] a'[ c'' es'' ges''] a''[ ges'' es'' c''] a'[ ges' es' c'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.89) (Y-offset . 109.82))
    \euterpes-bars "62.96 121.93"
    \euterpes-places "7.19 10.62 13.98 17.42 20.93 24.37 27.89 31.40 34.76 38.28 41.87 45.23 48.74 52.26 55.77 59.37 | 65.85 69.21 72.57 76.00 79.52 83.03 86.55 89.99 93.58 97.02 100.53 103.89 107.33 110.92 114.51 117.95"
    as16[ c' es' ges'] as'[ c'' es'' ges''] as''[ ges'' es'' c''] as'[ ges' es' c'] |
    as[ ces' es' ges'] as'[ ces'' es'' ges''] as''[ ges'' es'' ces''] as'[ ges' es' ces'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.89) (Y-offset . 123.19))
    \euterpes-bars "62.80 121.86"
    \euterpes-places "7.11 10.62 14.06 17.58 21.01 24.29 27.89 31.25 34.84 38.28 41.79 45.07 48.66 52.10 55.77 59.29 | 65.77 69.05 72.57 76.08 79.52 82.88 86.47 89.91 93.58 96.94 100.53 103.73 107.48 111.00 114.51 117.95"
    gis16[ b d' fis'] gis'[ b' d'' fis''] gis''[ fis'' d'' b'] gis'[ fis' d' b] |
    gis[ b d' f'!] gis'[ b' d'' f''!] gis''[ f'' d'' b'] gis'[ f' d' b] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.89) (Y-offset . 136.36))
    \euterpes-bars "63.19 121.86"
    \euterpes-places "7.19 10.55 13.90 17.26 20.93 24.37 27.89 31.25 34.76 38.12 41.79 45.23 48.66 52.18 55.62 59.13 | 65.54 68.97 72.41 75.93 79.44 82.96 86.55 89.99 93.50 96.94 100.45 103.89 107.33 110.84 114.44 117.72"
    g!16[ b d' f'] g'[ b' d'' f''] g''[ f'' d'' b'] g'[ f' d' b] |
    g[ bes d' f'] g'[ bes' d'' f''] g''[ f'' d'' bes'] g'[ f' d' bes] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.89) (Y-offset . 147.79))
    \euterpes-bars "62.96 121.78"
    \euterpes-places "7.11 10.62 14.14 17.50 20.86 24.37 27.89 31.17 34.68 38.20 41.63 45.23 48.51 52.02 55.69 59.29 | 65.46 68.97 72.49 76.00 79.36 82.96 86.63 89.99 93.50 96.86 100.45 103.81 107.33 110.84 114.28 117.87"
    g16[ bes des' f'] g'[ bes' des'' f''] g''[ f'' des'' bes'] g'[ f' des' bes] |
    g[ bes des' fes'] g'[ bes' des'' fes''] g''[ fes'' des'' bes'] g'[ fes' des' bes] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 2.89) (Y-offset . 159.65))
    \euterpes-bars "62.96 121.93"
    \euterpes-places "7.19 10.70 14.14 17.50 21.01 24.29 27.96 31.17 34.92 38.35 41.79 45.15 48.51 52.02 55.62 59.44 | 65.61 68.97 72.57 76.00 79.60 82.96 86.63 89.75 93.58 97.02 100.53 103.89 107.41 111.08 114.44 118.03"
    \stemDown fis16[ ais cis' e'] \stemNeutral fis'[ ais' cis'' e''] fis''[ e'' cis'' ais'] fis'[ e' cis' ais] |
    \stemDown fis[ a! cis' e'] \stemNeutral fis'[ a'! cis'' e''] fis''[ e'' cis'' a'] fis'[ e' cis' a] |
    \pageBreak
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 11.94))
    \euterpes-bars "63.19 122.32"
    \euterpes-places "6.87 10.23 13.75 17.18 20.70 24.06 27.65 31.25 34.68 38.20 41.71 44.91 48.51 52.10 55.69 59.13 | 66.32 69.44 72.88 76.63 80.22 83.42 86.78 89.99 93.66 97.25 100.84 104.59 108.19 111.70 115.22 118.65"
    \stemDown fis16[ a c'! e'] \stemNeutral fis'[ a' c''! e''] fis''[ e'' c'' a'] fis'[ e' c' a] |
    \stemDown fis[ a c' es'] \stemNeutral fis'[ a' c'' es''] fis''[ es'' c'' a'] fis'[ es' c' a] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 24.60))
    \euterpes-bars "63.27 122.40"
    \euterpes-places "6.72 10.31 13.59 17.34 20.78 24.21 27.65 31.25 34.60 38.28 41.87 45.38 48.74 52.26 55.69 59.13 | 66.24 69.83 73.11 76.78 80.14 83.66 87.02 90.22 93.66 97.33 101.16 104.59 108.26 111.62 115.06 118.65"
    \stemDown f!16[ a c' es'] \stemNeutral f'![ a' c'' es''] f''[ es'' c'' a'] f'[ es' c' a] |
    \stemDown f[ as c' es'] \stemNeutral f'[ as' c'' es''] f''[ es'' c'' as'] f'[ es' c' as] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 37.07))
    \euterpes-bars "63.27 122.48"
    \euterpes-places "6.72 10.31 13.90 17.42 20.78 24.37 28.04 31.56 34.92 38.59 42.10 45.70 48.82 52.34 55.69 58.98 | 65.93 69.44 72.57 76.16 80.69 83.97 87.49 90.85 94.52 97.95 101.08 104.67 108.42 111.70 115.22 118.89"
    \stemDown f16[ as ces' es'] \stemNeutral f'[ as' ces'' es''] f''[ es'' ces'' as'] f'[ es' ces' as] |
    eis[ gis b d'] eis'[ gis' b' d''] eis''[ d'' b' gis'] eis'[ d' b gis] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 50.69))
    \euterpes-bars "63.19 122.40"
    \euterpes-places "6.72 10.23 13.83 17.42 21.72 25.39 28.75 32.34 36.01 39.53 42.81 46.40 49.91 52.88 56.09 59.52 | 65.85 69.44 72.64 76.24 80.77 84.13 87.56 91.08 94.36 97.95 101.23 104.75 108.42 111.78 115.45 118.97"
    e!16[ gis b d'] e'![ gis' b' d''] e''[ d'' b' gis'] e'[ d' b gis] |
    e[ g! b d'] e'[ g'! b' d''] e''[ d'' b' g'] e'[ d' b g] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 62.37))
    \euterpes-bars "63.43 122.48"
    \euterpes-places "6.80 10.31 13.90 17.50 21.87 25.39 28.59 32.10 35.62 39.21 42.49 46.09 49.76 52.96 56.24 59.60 | 65.93 69.52 72.88 76.32 80.77 84.21 87.72 91.08 94.52 97.88 101.39 104.75 108.34 111.78 115.29 118.81"
    e16[ g bes d'] e'[ g' bes' d''] e''[ d'' bes' g'] e'[ d' bes g] |
    e[ g bes des'] e'[ g' bes' des''] e''[ des'' bes' g'] e'[ des' bes g] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 74.26))
    \euterpes-bars "63.35 122.48"
    \euterpes-places "7.03 10.31 13.90 17.58 21.95 25.46 28.67 32.18 35.54 39.37 42.81 46.32 49.68 53.04 56.32 59.60 | 65.93 69.60 72.80 76.47 80.92 84.21 87.80 91.24 94.44 97.88 101.47 104.98 108.58 111.86 115.22 118.89"
    es16[ g bes des'] es'[ g' bes' des''] es''[ des'' bes' g'] es'[ des' bes g] |
    es[ ges bes des'] es'[ ges' bes' des''] es''[ des'' bes' ges'] es'[ des' bes ges] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 87.58))
    \euterpes-bars "63.35 122.48"
    \euterpes-places "6.87 10.47 13.90 17.65 21.95 25.54 28.75 32.34 35.62 39.37 42.88 46.32 49.05 52.65 55.93 59.37 | 66.16 69.60 72.64 76.47 81.00 84.36 87.72 91.16 94.75 97.95 101.62 105.06 108.42 111.86 115.29 118.89"
    dis16[ fis a cis'] dis'[ fis' a' cis''] dis''[ cis'' a' fis'] dis'[ cis' a fis] |
    dis[ fis a c'!] dis'[ fis' a' c''!] dis''[ c'' a' fis'] dis'[ c' a fis] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 100.79))
    \euterpes-bars "63.43 122.40"
    \euterpes-places "6.95 10.47 14.06 17.73 22.18 25.62 28.90 32.42 35.70 39.53 42.96 46.09 49.13 52.65 56.01 59.37 | 66.01 69.60 72.88 76.39 81.08 84.36 87.72 91.16 94.67 98.19 101.62 105.14 108.58 111.94 115.45 118.97"
    d!16[ fis a c'] d'![ fis' a' c''] d''[ c'' a' fis'] d'[ c' a fis] |
    d[ f! a c'] d'[ f'! a' c''] d''[ c'' a' f'] d'[ c' a f] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 112.47))
    \euterpes-bars "63.43 122.25"
    \euterpes-places "6.87 10.47 14.06 17.50 21.95 25.46 28.90 32.34 35.70 39.53 42.88 46.24 49.21 52.57 55.85 59.29 | 66.01 69.60 72.88 76.32 80.77 84.21 87.64 91.16 94.67 98.03 101.62 105.06 108.58 111.94 115.29 119.04"
    d16[ f as c'] d'[ f' as' c''] d''[ c'' as' f'] d'[ c' as f] |
    d[ f as ces'] d'[ f' as' ces''] d''[ ces'' as' f'] d'[ ces' as f] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 125.20))
    \euterpes-bars "63.35 122.32"
    \euterpes-places "7.03 10.39 14.06 17.42 22.11 25.78 28.90 32.34 35.70 39.29 42.88 46.32 49.21 52.57 55.85 59.37 | 65.93 69.44 72.80 76.24 80.92 84.36 87.88 91.08 94.59 97.80 101.39 104.83 108.42 111.78 115.53 118.89"
    cis16[ eis gis b] cis'[ eis' gis' b'] cis''[ b' gis' eis'] cis'[ b gis eis] |
    cis[ e! gis b] cis'[ e'! gis' b'] cis''[ b' gis' e'] cis'[ b gis e] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 137.60))
    \euterpes-bars "63.35 122.32"
    \euterpes-places "7.03 10.39 14.06 17.58 22.18 25.54 28.82 32.26 35.62 39.37 42.81 46.09 48.98 52.34 56.01 59.13 | 65.85 69.44 72.80 76.39 80.77 84.28 87.72 91.16 94.44 97.95 101.70 104.98 108.65 111.78 115.61 118.73"
    cis16[ e g! b] cis'[ e' g'! b'] cis''[ b' g' e'] cis'[ b g e] |
    cis[ e g bes] cis'[ e' g' bes'] cis''[ bes' g' e'] cis'[ bes g e] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 150.19))
    \euterpes-bars "41.63 80.92 122.32"
    \euterpes-places "7.03 8.98 11.09 13.98 16.72 18.59 20.62 23.67 25.78 27.73 29.84 31.95 33.67 35.78 37.81 39.60 | 43.59 46.71 48.82 51.55 54.60 57.41 59.44 62.41 64.44 66.55 68.43 70.46 72.57 74.60 76.55 78.58 | 83.19 85.85 88.74 91.63 94.59 97.56 100.45 103.19 105.30 107.48 109.75 111.86 113.73 115.76 117.87 119.90"
    c!16[ e g bes] c'![ e' g' bes'] c''[ bes' g' e'] c'[ bes g e] |
    c[ es g bes] c'[ es' g' bes'] c''[ bes' g' es'] c'[ bes g es] |
    c[ es ges bes] c'[ es' ges' bes'] c''[ bes' ges' es'] c'[ bes ges es] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 162.29))
    \euterpes-bars "58.43 112.25 121.47"
    \euterpes-places "7.03 10.00 13.44 17.50 20.93 24.14 27.34 31.25 34.21 37.10 40.54 43.43 46.56 49.37 52.73 55.46 | 61.16 64.29 67.72 70.46 74.91 77.96 81.08 84.05 87.33 90.38 93.81 96.63 99.83 102.80 106.16 109.20 | 116.62"
    c16[ es ges beses] c'[ es' ges' beses'] c''[ beses' ges' es'] c'[ beses ges es] |
    c[ e! g! c'] e'![ g'! c'' e''] g''[ e'' c'' g'] e'[ c' g e] |
    c1 \bar "|."
  }
  \layout { indent = 36.15\mm short-indent = 8.47\mm line-width = 290.83\mm }
}
