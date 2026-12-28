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
% Exercise 15: printed pages 132. Places are the scan's.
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
  first-page-number = 132
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #3.1 \lower #3.4 \bold \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \raise #12.81 \with-dimensions #'(0 . 0) #'(-12.81 . 0) \fill-line { \line { \hspace #60.93 \bold \fontsize #-2.5 "A. L. 16588" } "" }
  oddHeaderMarkup = \markup \fill-line { "" \bold \fromproperty #'page:page-number-string } % printed page number
  oddFooterMarkup = \markup \raise #12.81 \with-dimensions #'(0 . 0) #'(-12.81 . 0) \fill-line { \line { \hspace #60.93 \bold \fontsize #-2.5 "A. L. 16588" } "" }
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
  \translate #'(11.56 . -7.55) \concat { \fontsize #3 "E. J. " \fontsize #5 \bold "15" }
  \translate #'(10.00 . -14.42) \fontsize #0.3 \override #'(line-width . 73.66) \justify-line { "A" "travailler" "successivement" "avec" "chacune" "des" "articulations" "suivantes:" }
  \translate #'(7.81 . -38.87) \sans \bold "A"
  \translate #'(7.66 . -109.17) \sans \bold "B"
  \translate #'(105.37 . -23.40) \fontsize #-1.7 \override #'(line-width . 18.43) \justify-line { "Triple" "coup" "de" "langue" }
}
\noPageBreak
\score {
  \new Staff \with { \omit StaffSymbol \omit Clef \hide NoteHead \magnifyStaff #0.7 } \fixed c' {
    \override Beam.positions = #'(2 . 2) \override Script.extra-offset = #'(0.6 . 0) \override Slur.extra-offset = #'(0.6 . 0.5)
    \stemUp \slurDown \bar "||-start"
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 20.71))
    \euterpes-bars "49.10 94.52 139.82 174.19"
    \euterpes-places "6.33 8.61 10.86 13.10 15.52 17.76 20.20 22.44 24.63 26.97 29.16 31.40 33.63 36.08 38.33 40.75 43.19 45.38 | 51.52 53.91 56.15 58.59 61.04 63.28 65.52 67.55 70.15 72.50 74.70 77.14 79.38 81.83 84.08 86.60 88.86 91.25 | 97.27 99.37 101.80 104.06 106.28 108.71 111.16 113.40 115.68 117.92 120.52 122.56 125.00 127.26 129.70 131.93 134.37 136.77 | 143.50"
    \once \override Staff.TimeSignature.extra-offset = #'(-1 . 0) \time 6/8 \set Timing.measureLength = #9/8 e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "1" e \innerEnd e \innerStart e e \innerEnd e \innerStart e e e]) e[( e \innerEnd e \innerStart e e \innerEnd e \innerStart e e e]) \bar "||" \noBreak
    e16[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "2" e-. \innerEnd e-. \innerStart e-. e-. \innerEnd e-. \innerStart e-. e-. e]-. e[-. e-. \innerEnd e-. \innerStart e-. e-. \innerEnd e-. \innerStart e-. e-. e]-. \bar "||" \noBreak
    e16[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "3" e( \innerEnd e) \innerStart e-. e( \innerEnd e) \innerStart e-. e( e]) e[-. e( \innerEnd e) \innerStart e-. e( \innerEnd e) \innerStart e-. e( e]) \bar "||" \noBreak
    s4-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "4" \bar "||"
  }
  \layout { indent = 9.52\mm short-indent = 9.52\mm line-width = 288.75\mm \context { \Score \barsFirst } }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 6/8 \omit TupletBracket
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 33.60))
    \euterpes-bars "60.07 113.03"
    \euterpes-places "9.92 12.65 15.47 18.20 21.01 23.98 26.40 28.90 32.18 34.60 37.88 41.01 43.20 45.62 48.98 51.63 54.68 57.41 | 62.57 65.15 68.27 70.46 73.74 76.55 79.36 82.10 85.06 88.19 91.00 94.20 97.41 100.06 102.95 105.45 108.42 111.00"
    \tuplet 3/2 8 { c16[ es \innerEnd ges \innerStart cis e \innerEnd g \innerStart d f as] dis[ fis \innerEnd a \innerStart e g \innerEnd bes \innerStart f as ces'] } |
    \omit TupletNumber \tuplet 3/2 8 { fis[ a! \innerEnd c'! \innerStart g bes \innerEnd des' \innerStart gis b d'] a[ c' \innerEnd es' \innerStart bes des' \innerEnd fes' \innerStart b d' f'] } |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 45.74))
    \euterpes-bars "63.19 122.32"
    \euterpes-places "6.72 9.92 13.04 16.01 19.29 22.11 25.39 28.51 31.79 34.84 38.12 41.09 44.21 47.34 50.54 53.59 56.63 59.60 | 65.93 68.90 72.10 75.22 78.35 81.55 84.83 87.56 90.77 94.05 97.17 100.38 103.42 106.62 109.51 112.79 115.92 118.89"
    \tuplet 3/2 8 { c'16[ es' \innerEnd ges' \innerStart cis' e' \innerEnd g' \innerStart d' f' as'] dis'[ fis' \innerEnd a' \innerStart e' g' \innerEnd bes' \innerStart f' as' ces''] } |
    \tuplet 3/2 8 { fis'[ a'! \innerEnd c''! \innerStart g' bes' \innerEnd des'' \innerStart gis' b' d''] a'[ c'' \innerEnd es'' \innerStart bes' des'' \innerEnd fes'' \innerStart b' d'' f''] } |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 58.68))
    \euterpes-bars "63.12 122.32"
    \euterpes-places "6.64 9.92 12.97 16.01 19.29 22.34 25.39 28.51 31.79 34.84 38.04 41.01 44.29 47.34 50.30 53.51 56.63 59.76 | 65.85 69.13 72.10 75.30 78.35 81.55 84.75 87.72 91.08 94.13 97.25 100.61 103.42 106.55 109.75 112.72 115.84 119.20"
    \tuplet 3/2 8 { c''16[ es'' \innerEnd ges'' \innerStart cis'' e'' \innerEnd g'' \innerStart d'' f'' as''] dis''[ fis'' \innerEnd a'' \innerStart e'' g'' \innerEnd bes'' \innerStart f'' as'' ces'''] } |
    \tuplet 3/2 8 { ces'''[ as'' \innerEnd f'' \innerStart bes'' g'' \innerEnd e'' \innerStart a'' fis'' dis''] as''[ f'' \innerEnd d'' \innerStart g'' e'' \innerEnd cis'' \innerStart ges'' es'' c''] } |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 74.25))
    \euterpes-bars "63.19 122.40"
    \euterpes-places "6.72 9.76 12.89 15.70 19.14 22.26 25.46 28.67 31.87 34.68 37.88 41.01 44.29 47.41 50.70 53.66 56.55 59.99 | 65.85 69.13 72.18 75.30 78.43 81.63 84.75 87.72 91.00 94.13 97.41 100.53 103.58 106.70 109.83 112.72 115.92 119.20"
    \tuplet 3/2 8 { f''16[ d'' \innerEnd b' \innerStart e'' cis'' \innerEnd ais' \innerStart es'' c'' a'] d''[ b' \innerEnd gis' \innerStart des'' bes' \innerEnd g' \innerStart c'' a' fis'] } |
    \tuplet 3/2 8 { ces''[ as' \innerEnd f' \innerStart bes' g' \innerEnd e' \innerStart a' fis' dis'] as'[ f' \innerEnd d' \innerStart g' e' \innerEnd cis' \innerStart ges' es' c'] } |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 88.31))
    \euterpes-bars "62.80 121.74"
    \euterpes-places "6.80 9.92 13.04 16.17 19.29 22.50 25.62 28.90 31.95 34.92 38.12 41.09 44.37 47.26 50.62 53.74 56.63 59.91 | 65.93 68.97 72.10 75.54 78.58 81.47 84.83 87.80 91.00 94.20 97.33 100.38 103.66 106.70 109.83 112.64 115.76 118.97"
    \tuplet 3/2 8 { f'16[ d' \innerEnd b \innerStart e' cis' \innerEnd ais \innerStart es' c' a] d'[ b \innerEnd gis \innerStart des' bes \innerEnd g \innerStart c' a fis] } |
    \tuplet 3/2 8 { ces'[ as \innerEnd f \innerStart bes g \innerEnd e \innerStart a fis dis] as[ f \innerEnd d \innerStart g e \innerEnd cis \innerStart ges es c] } \bar "||"
  }
  \layout { indent = 31.22\mm short-indent = 10.05\mm line-width = 286.95\mm }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 6/8 \omit TupletBracket
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 104.20))
    \euterpes-bars "60.15 113.03"
    \euterpes-places "10.00 12.65 15.54 18.20 21.25 23.98 26.79 29.68 32.34 35.15 38.20 40.85 43.67 46.56 49.29 51.79 54.99 57.57 | 62.65 65.22 68.27 70.77 73.82 76.24 79.36 81.94 84.91 87.96 91.55 93.89 96.86 99.75 102.56 105.14 107.95 110.76"
    \tuplet 3/2 8 { c16[ ges \innerEnd es \innerStart cis g \innerEnd e \innerStart d as f] dis[ a \innerEnd fis \innerStart e bes \innerEnd g \innerStart f ces' as] } |
    \omit TupletNumber \tuplet 3/2 8 { fis[ c'! \innerEnd a! \innerStart g des' \innerEnd bes \innerStart gis d' b] a[ es' \innerEnd c' \innerStart bes fes' \innerEnd des' \innerStart b f' d'] } |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 116.34))
    \euterpes-bars "63.51 122.17"
    \euterpes-places "6.95 10.15 13.20 16.40 19.68 22.73 25.70 28.59 31.95 35.15 38.20 41.32 44.37 47.41 50.62 53.82 56.87 59.91 | 66.24 68.97 72.10 75.46 78.50 81.47 84.83 87.64 90.69 93.81 97.09 99.91 103.11 106.31 109.59 112.64 115.45 118.89"
    \tuplet 3/2 8 { c'16[ ges' \innerEnd es' \innerStart cis' g' \innerEnd e' \innerStart d' as' f'] dis'[ a' \innerEnd fis' \innerStart e' bes' \innerEnd g' \innerStart f' ces'' as'] } |
    \tuplet 3/2 8 { fis'[ c''! \innerEnd a'! \innerStart g' des'' \innerEnd bes' \innerStart gis' d'' b'] a'[ es'' \innerEnd c'' \innerStart bes' fes'' \innerEnd des'' \innerStart b' f'' d''] } |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 129.16))
    \euterpes-bars "63.27 122.17"
    \euterpes-places "6.72 10.08 13.28 16.40 19.53 22.65 25.62 28.75 31.87 35.23 38.12 41.40 44.52 47.41 50.62 53.66 56.71 59.99 | 66.08 68.97 72.10 75.38 78.50 81.47 84.75 87.64 90.77 93.81 97.09 99.98 102.95 106.39 109.36 112.48 115.29 118.73"
    \tuplet 3/2 8 { c''16[ ges'' \innerEnd es'' \innerStart cis'' g'' \innerEnd e'' \innerStart d'' as'' f''] dis''[ a'' \innerEnd fis'' \innerStart e'' bes'' \innerEnd g'' \innerStart f'' ces''' as''] } |
    \tuplet 3/2 8 { ces'''[ f'' \innerEnd as'' \innerStart bes'' e'' \innerEnd g'' \innerStart a'' dis'' fis''] as''[ d'' \innerEnd f'' \innerStart g'' cis'' \innerEnd e'' \innerStart ges'' c'' es''] } |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 144.78))
    \euterpes-bars "63.27 122.17"
    \euterpes-places "6.80 9.92 13.20 16.09 19.61 22.57 25.54 28.59 32.03 34.99 38.28 41.09 44.37 47.41 50.70 53.51 56.87 59.91 | 66.01 68.97 72.02 75.30 78.43 81.39 84.52 87.64 90.77 93.81 97.02 99.91 102.95 106.23 109.28 112.33 115.29 118.65"
    \tuplet 3/2 8 { f''16[ b' \innerEnd d'' \innerStart e'' ais' \innerEnd cis'' \innerStart es'' a' c''] d''[ gis' \innerEnd b' \innerStart des'' g' \innerEnd bes' \innerStart c'' fis' a'] } |
    \tuplet 3/2 8 { ces''[ f' \innerEnd as' \innerStart bes' e' \innerEnd g' \innerStart a' dis' fis'] as'[ d' \innerEnd f' \innerStart g' cis' \innerEnd e' \innerStart ges' c' es'] } |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 158.77))
    \euterpes-bars "62.65 121.44"
    \euterpes-places "7.11 10.08 13.36 16.25 19.53 22.65 25.70 28.75 32.18 34.99 38.28 41.09 44.45 47.41 50.85 53.59 56.94 59.76 | 66.16 68.90 71.94 75.38 78.58 81.47 84.44 87.49 90.77 93.81 96.94 99.91 103.03 106.31 109.36 112.48 115.29 118.58"
    \tuplet 3/2 8 { f'16[ b \innerEnd d' \innerStart e' ais \innerEnd cis' \innerStart es' a c'] d'[ gis \innerEnd b \innerStart des' g \innerEnd bes \innerStart c' fis a] } |
    \tuplet 3/2 8 { ces'[ f \innerEnd as \innerStart bes e \innerEnd g \innerStart a dis fis] as[ d \innerEnd f \innerStart g cis \innerEnd e \innerStart ges c es] } \bar "|."
  }
  \layout { indent = 31.22\mm short-indent = 10.05\mm line-width = 286.95\mm }
}
