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
% Exercise 5: printed pages 115. Places are the scan's.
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
  first-page-number = 115
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \bold \fromproperty #'page:page-number-string "" } % printed page number
  evenFooterMarkup = \markup \raise #2.03 \with-dimensions #'(0 . 0) #'(-2.03 . 0) \fill-line { \line { \hspace #59.83 \bold \fontsize #-2.5 "A. L. 16588" } "" }
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #2.1 \bold \fromproperty #'page:page-number-string \hspace #1.1 } } % printed page number
  oddFooterMarkup = \markup \raise #2.03 \with-dimensions #'(0 . 0) #'(-2.03 . 0) \fill-line { \line { \hspace #59.83 \bold \fontsize #-2.5 "A. L. 16588" } "" }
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
  \translate #'(2.81 . -5.20) \concat { \concat { \fontsize #3 "E. J. " \fontsize #5 \bold "5" } \fontsize #0.3 \line { \bold " — " \bold \italic "GAMMES CHROMATIQUES" } }
  \translate #'(2.66 . -11.69) \fontsize #0.5 \override #'(line-width . 75.54) \justify-line { "A" "travailler" "successivement" "avec" "chacune" "des" "articulations" "suivantes:" }
  \translate #'(1.25 . -45.12) \sans \bold "A"
  \translate #'(1.25 . -54.65) \sans \bold "B"
  \translate #'(1.25 . -64.49) \sans \bold "C"
  \translate #'(1.09 . -74.80) \sans \bold "D"
  \translate #'(1.09 . -85.27) \sans \bold "E"
  \translate #'(0.78 . -95.42) \sans \bold "F"
  \translate #'(0.94 . -107.61) \sans \bold "G"
  \translate #'(0.94 . -119.01) \sans \bold "H"
  \translate #'(1.25 . -131.35) \sans \bold "I"
  \translate #'(0.78 . -143.38) \sans \bold "J"
  \translate #'(0.62 . -155.88) \sans \bold "K"
  \translate #'(0.47 . -168.54) \sans \bold "L"
  \translate #'(0.00 . -176.19) \fontsize #-0.5 \italic \override #'(line-width . 129.59) \justify-line { "N." "B." "—" "La" "Méthode" "contient" "tout" "ce" "qui" "concerne" "les" "Gammes." "Toutefois," "les" "élèves" "qui" "voudront" "avoir" "sous" "la" "main" "un" "recueil" "spé-" }
  \translate #'(0.31 . -179.16) \fontsize #-1.4 \italic \override #'(line-width . 120.06) \justify-line { "cial" "pour" "ce" "travail" "journalier" "se" "pocureront" "utilement" "l’ouvrage" "de" "GARIBOLDI:" "“ÉTUDE" "COMPLÈTE" "DES" "GAMMES" "POUR" "FLÛTE”" }
}
\noPageBreak
\score {
  \new Staff \with { \omit StaffSymbol \omit Clef \hide NoteHead \magnifyStaff #0.7 } \fixed c' {
    \override Beam.positions = #'(2 . 2) \override Script.extra-offset = #'(0.6 . 0) \override Slur.extra-offset = #'(0.6 . 0.5)
    \stemUp \slurDown \bar "||-start"
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 18.60))
    \euterpes-bars "37.05 72.53 108.13 143.62 178.88"
    \euterpes-places "3.98 6.81 9.47 11.96 14.84 17.26 20.16 22.90 25.37 28.46 31.17 34.00 | 39.47 42.09 44.77 47.35 50.12 52.75 55.65 58.18 61.05 63.73 66.41 69.04 | 75.18 77.81 80.49 83.17 85.89 88.57 91.47 94.20 96.88 99.76 102.24 104.97 | 110.33 112.96 115.64 118.43 121.00 123.83 126.62 129.25 131.93 134.61 137.49 140.12 | 146.04 148.67 151.14 154.01 156.66 159.31 162.10 164.92 167.46 170.14 172.96 175.50"
    \once \override Staff.TimeSignature.extra-offset = #'(-1 . 0) \time 6/8 e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "1" e e e e e] e[ e e e e e]) \bar "||" \noBreak
    e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "2" e e e e e]) e[( e e e e e]) \bar "||" \noBreak
    e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "3" e e e) e-. e]-. e[( e e e) e-. e]-. \bar "||" \noBreak
    e16[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "4" e-. e( e e e]) e[-. e-. e( e e e]) \bar "||" \noBreak
    e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "5" e) e-. e-. e-. e]-. e[( e) e-. e-. e-. e]-. \bar "||"
  }
  \layout { indent = 2.82\mm short-indent = 2.82\mm line-width = 289.45\mm \context { \Score \barsFirst } }
}
\noPageBreak
\score {
  \new Staff \with { \omit StaffSymbol \omit Clef \hide NoteHead \magnifyStaff #0.7 } \fixed c' {
    \override Beam.positions = #'(2 . 2) \override Script.extra-offset = #'(0.6 . 0) \override Slur.extra-offset = #'(0.6 . 0.5)
    \stemUp \slurDown \bar "||-start"
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 28.37))
    \euterpes-bars "37.05 72.31 107.91 143.62 178.88"
    \euterpes-places "3.87 6.59 9.26 11.95 14.63 17.26 20.27 22.91 25.59 28.26 30.94 33.78 | 39.47 41.89 44.77 47.25 50.12 52.75 55.65 58.18 60.85 63.69 66.32 69.04 | 76.40 78.93 81.58 83.87 86.71 89.24 92.03 94.45 97.11 99.77 102.25 104.86 | 110.33 112.97 115.65 118.34 121.01 123.83 126.40 129.22 131.91 134.59 137.48 139.90 | 146.04 148.66 151.35 154.01 156.69 159.31 162.10 164.74 167.43 170.14 172.93 175.50"
    \once \override Staff.TimeSignature.extra-offset = #'(-1 . 0) \time 2/4 \set Timing.measureLength = #3/4 e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "6" e \innerEnd e) \innerStart e( e e]) e[( e \innerEnd e) \innerStart e( e e]) \bar "||" \noBreak
    e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "7" e \innerEnd e) \innerStart e-. e-. e]-. e[( e \innerEnd e) \innerStart e-. e-. e]-. \bar "||" \noBreak
    \time 6/8 e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "8" e) e( e) e( e]) e[( e) e( e) e( e]) \bar "||" \noBreak
    e16[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "9" e( e) e( e) e]( e[) e( e) e( e) e]\laissezVibrer \bar "||" \noBreak
    e16[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "10" e-. e-. e-. e-. e]-. e[-. e-. e-. e-. e-. e]-. \bar "||"
  }
  \layout { indent = 2.82\mm short-indent = 2.82\mm line-width = 289.45\mm \context { \Score \barsFirst } }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \key c \major \once \override Staff.TimeSignature.stencil = #ly:text-interface::print \once \override Staff.TimeSignature.text = \markup \concat { \compound-meter #'(6 8) \hspace #0.8 \compound-meter #'(2 4) } \time 6/8
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 40.34))
    \euterpes-bars "36.01 62.57 89.13 115.45 122.52"
    \euterpes-places "11.56 14.22 15.70 18.28 20.00 21.64 24.21 25.70 28.20 29.68 32.26 34.68 | 37.65 40.38 41.95 44.60 46.32 47.96 50.46 52.18 54.60 56.32 58.90 61.40 | 64.13 65.77 68.35 69.91 72.72 74.21 76.78 79.21 80.85 83.58 85.14 87.96 | 90.77 92.41 95.06 96.55 99.36 100.84 103.34 105.76 107.17 109.90 111.39 114.12 | 117.33 120.88"
    c16[ cis d dis e f] fis[ g gis a bes b] | \noBreak
    c'[ cis' d' dis' e' f'] fis'[ g' gis' a' bes' b'] | \noBreak
    c''[ b' bes' a' as' g'] fis'[ f' e' es' d' des'] | \noBreak
    c'[ b bes a as g] fis[ f e es d des] | \noBreak
    c4 r \bar "||"
  }
  \layout { indent = 16.05\mm short-indent = 16.05\mm line-width = 294.71\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \key des \major \omit Staff.TimeSignature \time 6/8
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 49.55))
    \euterpes-bars "35.23 60.38 87.80 115.29 122.36"
    \euterpes-places "11.09 13.59 15.23 17.65 19.29 21.01 23.51 25.07 27.42 28.98 31.40 33.98 | 36.87 39.45 40.93 43.43 45.07 46.71 49.21 50.77 53.12 54.68 57.10 59.83 | 62.65 64.05 66.79 68.04 71.40 72.88 75.30 77.72 79.05 81.71 83.03 86.39 | 89.36 90.85 93.58 94.99 98.50 99.98 102.48 105.14 106.39 108.89 110.14 113.50 | 117.01 120.65"
    des16[ d es e f ges] g[ as a bes ces' c'] | \noBreak
    des'[ d' es' e' f' ges'] g'[ as' a' bes' ces'' c''] | \noBreak
    des''[ c'' ces'' bes' beses' as'] g'[ ges' f' fes' es' eses'] | \noBreak
    \stemUp des'[ c' ces' bes beses as] \stemNeutral g[ ges f fes es eses] | \noBreak
    des4 r \bar "||"
  }
  \layout { indent = 16.40\mm short-indent = 16.40\mm line-width = 294.71\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \key d \major \omit Staff.TimeSignature \time 6/8
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 59.74))
    \euterpes-bars "34.14 60.38 87.80 115.29 122.28"
    \euterpes-places "8.75 11.40 13.12 15.94 17.50 19.14 21.72 23.20 25.93 27.65 30.23 32.73 | 35.54 38.12 39.68 42.42 44.06 45.85 48.59 50.23 53.04 54.60 57.02 59.60 | 62.57 64.29 66.86 68.35 71.08 72.49 75.22 77.88 79.21 81.78 83.27 86.00 | 89.75 91.24 94.05 95.53 98.50 100.06 102.72 105.22 106.62 109.20 110.69 113.50 | 117.40 120.80"
    d16[ dis e eis fis g] gis[ a ais b c' cis'] | \noBreak
    d'[ dis' e' eis' fis' g'] gis'[ a' ais' b' c'' cis''] | \noBreak
    d''[ cis'' c'' b' bes' a'] gis'[ g' fis' f' e' es'] | \noBreak
    \stemUp d'[ cis' c' b bes a] \stemNeutral gis[ g fis f e es] | \noBreak
    d4 r \bar "||"
  }
  \layout { indent = 16.40\mm short-indent = 16.40\mm line-width = 294.53\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \key es \major \omit Staff.TimeSignature \time 6/8
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 69.27))
    \euterpes-bars "34.92 61.47 88.66 115.53 122.60"
    \euterpes-places "9.84 12.50 14.06 16.72 18.36 20.00 22.50 24.06 26.64 28.28 31.09 33.59 | 36.40 38.98 40.54 43.27 44.91 46.63 49.37 51.09 53.51 55.15 57.88 60.54 | 63.82 65.46 68.04 69.52 72.18 73.74 76.39 78.97 80.30 82.96 84.36 87.10 | 90.45 92.10 94.91 96.47 99.28 100.77 103.27 106.16 107.64 110.30 111.86 114.28 | 117.01 120.76"
    es16[ e f fis g as] \stemUp a[ bes b c' des' d'] \stemNeutral | \noBreak
    es'[ e' f' fis' g' as'] a'[ bes' b' c'' des'' d''] | \noBreak
    es''[ d'' des'' c'' ces'' bes'] a'[ as' g' ges' f' fes'] | \noBreak
    es'[ d' des' c' ces' bes] a[ as g ges f fes] | \noBreak
    es4 r \bar "||"
  }
  \layout { indent = 15.87\mm short-indent = 15.87\mm line-width = 294.71\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \key e \major \omit Staff.TimeSignature \time 6/8
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 80.03))
    \euterpes-bars "35.39 61.94 88.81 115.29 122.52"
    \euterpes-places "10.55 13.12 14.69 17.50 19.14 20.70 23.43 25.00 27.50 29.06 31.64 34.14 | 37.03 39.84 41.48 44.06 45.62 47.26 49.99 51.55 54.21 55.85 58.51 61.08 | 64.29 65.85 68.19 69.75 72.41 73.97 76.63 79.05 80.38 83.11 84.44 87.10 | 90.45 91.86 94.52 96.00 98.73 100.14 102.95 105.30 106.78 109.28 110.61 113.26 | 116.93 120.68"
    e16[ eis fis fisis gis a] \stemUp ais[ b bis cis' d' dis'] \stemNeutral | \noBreak
    e'[ eis' fis' fisis' gis' a'] ais'[ b' bis' cis'' d'' dis''] | \noBreak
    e''[ dis'' d'' cis'' c'' b'] ais'[ a' gis' g' fis' f'] | \noBreak
    e'[ dis' d' cis' c' b] ais[ a gis g fis f] | \noBreak
    e4 r \bar "||"
  }
  \layout { indent = 16.05\mm short-indent = 16.05\mm line-width = 294.71\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \key f \major \omit Staff.TimeSignature \time 6/8
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 90.09))
    \euterpes-bars "33.51 59.91 87.56 114.75 121.82"
    \euterpes-places "7.73 10.31 11.95 14.69 16.25 18.04 20.86 22.57 25.31 27.03 29.76 32.34 | 35.15 37.96 39.60 42.34 44.06 45.70 48.43 50.07 52.65 54.29 57.10 58.66 | 62.10 63.74 66.55 68.04 70.85 72.41 74.99 77.80 79.28 82.10 83.50 86.24 | 89.36 90.92 93.74 95.30 98.11 99.59 102.25 104.83 106.31 108.89 110.37 113.03 | 116.47 120.10"
    f16[ fis g gis a bes] b[ c' cis' d' es' e'] | \noBreak
    f'[ fis' g' gis' a' bes'] b'[ c'' cis'' d'' dis'' e''] | \noBreak
    f''[ e'' es'' d'' des'' c''] b'[ bes' a' as' g' ges'] | \noBreak
    f'[ e' es' d' des' c'] b[ bes a as g ges] | \noBreak
    f4 r \bar "||"
  }
  \layout { indent = 17.11\mm short-indent = 17.11\mm line-width = 294.18\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \key ges \major \omit Staff.TimeSignature \time 6/8
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 101.08))
    \euterpes-bars "36.01 60.93 87.88 115.37 122.83"
    \euterpes-places "12.42 15.00 16.56 19.14 20.70 22.26 24.84 26.25 28.82 30.39 32.73 35.07 | 37.34 39.92 41.48 43.90 45.46 47.02 49.52 51.01 53.35 54.91 57.26 59.83 | 62.02 63.51 66.32 67.72 71.08 72.41 74.75 77.25 78.58 81.63 83.03 86.47 | 89.67 91.24 93.89 95.38 98.81 100.14 102.56 105.06 106.39 109.59 110.92 114.12 | 116.78 120.76"
    ges16[ g as a bes ces'] c'[ des' d' es' fes' f'] | \noBreak
    ges'[ g' as' a' bes' ces''] c''[ des'' d'' es'' fes'' f''] | \noBreak
    ges''[ f'' fes'' es'' eses'' des''] c''[ ces'' bes' beses' as' ases'] | \noBreak
    ges'[ f' fes' es' eses' des'] \stemUp c'[ ces' bes beses as ases] \stemNeutral | \noBreak
    ges4 r \bar "||"
  }
  \layout { indent = 16.05\mm short-indent = 16.05\mm line-width = 295.41\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \key g \major \omit Staff.TimeSignature \time 6/8
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 112.96))
    \euterpes-bars "33.35 60.46 87.96 115.14 122.28"
    \euterpes-places "8.20 10.86 12.42 15.08 16.72 18.36 21.09 22.73 25.62 27.26 29.76 32.26 | 34.76 37.34 38.98 41.71 43.27 44.91 47.65 49.29 52.10 53.66 56.48 59.29 | 62.57 64.13 66.71 68.11 70.85 72.25 74.91 77.57 79.05 81.71 83.27 86.24 | 89.75 91.47 94.20 95.69 98.50 99.91 102.48 105.14 106.62 109.28 110.84 113.58 | 116.62 120.41"
    g16[ gis a ais b c'] cis'[ d' dis' e' f' fis'] | \noBreak
    g'[ gis' a' ais' b' c''] cis''[ d'' dis'' e'' f'' fis''] | \noBreak
    g''[ fis'' f'' e'' es'' d''] cis''[ c'' b' bes' a' as'] | \noBreak
    g'[ fis' f' e' es' d'] \stemUp cis'[ c' b bes a as] \stemNeutral | \noBreak
    g4 r \bar "||"
  }
  \layout { indent = 16.05\mm short-indent = 16.05\mm line-width = 294.18\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \key as \major \omit Staff.TimeSignature \time 6/8
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 124.48))
    \euterpes-bars "35.07 61.24 88.27 114.98 122.13"
    \euterpes-places "10.55 13.12 14.69 17.34 18.98 20.54 23.20 24.84 27.34 28.90 31.48 34.14 | 36.40 38.90 40.46 43.04 44.84 46.48 48.98 50.54 52.88 54.44 57.18 59.83 | 63.27 64.68 67.49 68.90 71.86 73.43 75.85 78.50 79.83 82.41 83.89 87.33 | 89.99 91.47 94.28 95.77 98.50 99.91 102.48 105.14 106.47 108.97 110.22 113.65 | 116.62 120.33"
    as16[ a bes b c' des'] d'[ es' e' f' ges' g'] | \noBreak
    as'[ a' bes' b' c'' des''] d''[ es'' e'' f'' ges'' g''] | \noBreak
    as''[ g'' ges'' f'' fes'' es''] d''[ des'' c'' ces'' bes' beses'] | \noBreak
    as'[ g' ges' f' fes' es'] d'[ des' c' ces' bes beses] | \noBreak
    as4 r \bar "||"
  }
  \layout { indent = 16.05\mm short-indent = 16.05\mm line-width = 293.83\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \key a \major \omit Staff.TimeSignature \time 6/8
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 136.84))
    \euterpes-bars "35.15 61.79 88.35 115.14 122.28"
    \euterpes-places "9.92 12.65 14.29 16.87 18.51 20.15 22.73 24.37 27.18 28.82 31.40 34.21 | 36.56 39.29 40.85 43.51 45.07 46.79 49.45 51.09 53.82 55.38 58.04 60.69 | 63.74 65.30 68.04 69.60 72.41 73.89 76.47 79.05 80.61 83.35 84.67 87.41 | 90.38 91.86 94.67 96.16 98.97 100.45 103.19 105.69 107.09 109.67 111.08 113.81 | 116.93 120.57"
    a16[ ais b bis cis' d'] dis'[ e' eis' fis' g' gis'] | \noBreak
    a'[ ais' b' bis' cis'' d''] dis''[ e'' eis'' fis'' g'' gis''] | \noBreak
    a''[ gis'' g'' fis'' f'' e''] dis''[ d'' cis'' c'' b' bes'] | \noBreak
    a'[ gis' g' fis' f' e'] dis'[ d' cis' c' b bes] | \noBreak
    a4 r \bar "||"
  }
  \layout { indent = 15.52\mm short-indent = 15.52\mm line-width = 293.65\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \key bes \major \omit Staff.TimeSignature \time 6/8
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 148.64))
    \euterpes-bars "34.21 61.24 88.27 115.14 122.21"
    \euterpes-places "9.22 11.80 13.44 16.09 17.58 19.22 21.79 23.28 25.70 27.42 30.15 32.73 | 35.54 38.04 39.68 42.42 44.13 45.77 48.43 50.07 52.80 54.60 57.33 59.91 | 63.12 64.68 67.33 68.66 71.16 72.64 75.30 78.03 79.60 82.33 83.82 86.71 | 90.06 91.63 94.75 96.16 98.97 100.38 102.95 105.61 107.01 109.75 111.08 113.81 | 117.01 120.57"
    bes16[ b c' cis' d' es'] e'[ f' fis' g' as' a'] | \noBreak
    bes'[ b' c'' cis'' d'' es''] e''[ f'' fis'' g'' as'' a''] | \noBreak
    bes''[ a'' as'' g'' ges'' f''] e''[ es'' d'' des'' c'' ces''] | \noBreak
    bes'[ a' as' g' ges' f'] e'[ es' d' des' c' ces'] | \noBreak
    bes4 r \bar "||"
  }
  \layout { indent = 15.52\mm short-indent = 15.52\mm line-width = 293.47\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \key b \major \omit Staff.TimeSignature \time 6/8
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 161.63))
    \euterpes-bars "36.01 62.41 88.58 114.90 121.97"
    \euterpes-places "11.64 14.22 15.86 18.75 20.47 22.11 24.84 26.32 29.06 30.62 32.89 35.39 | 37.88 40.54 42.02 44.76 46.32 47.81 50.38 51.95 54.60 56.24 58.90 61.47 | 64.36 66.01 68.74 69.99 72.33 73.97 76.47 79.13 80.53 83.19 84.67 87.17 | 90.30 92.02 94.52 96.24 98.81 100.22 102.80 105.22 106.70 109.20 110.61 113.11 | 116.39 120.14"
    b16[ bis cis' cisis' dis' e'] eis'[ fis' fisis' gis' a' ais'] | \noBreak
    b'[ bis' cis'' cisis'' dis'' e''] eis''[ fis'' fisis'' gis'' a'' ais''] | \noBreak
    b''[ ais'' a'' gis'' g'' fis''] eis''[ e'' dis'' d'' cis'' c''] | \noBreak
    b'[ ais' a' gis' g' fis'] eis'[ e' dis' d' cis' c'] | \noBreak
    b4 r \bar "||"
  }
  \layout { indent = 15.52\mm short-indent = 15.52\mm line-width = 292.94\mm }
}
