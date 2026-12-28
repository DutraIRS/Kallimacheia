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
% Exercise 11: printed pages 122 to 125. Places are the scan's.
#(set-global-staff-size 25.7)

\paper {
  paper-width = 317.00\mm
  paper-height = 420\mm
  left-margin = 8.00\mm
  right-margin = 7.43\mm
  line-width = 301.57\mm
  top-margin = 0\mm
  bottom-margin = 0\mm
  indent = 0\mm
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  first-page-number = 122
  print-first-page-number = ##t
  evenHeaderMarkup = \markup \fill-line { \line { \hspace #0.0 \lower #0.5 \bold \fromproperty #'page:page-number-string } "" } % printed page number
  evenFooterMarkup = \markup \raise #3.59 \with-dimensions #'(0 . 0) #'(-3.59 . 0) \fill-line { \line { \hspace #64.36 \bold \fontsize #-2.5 "A. L. 16588" } "" }
  oddHeaderMarkup = \markup \fill-line { "" \line { \lower #2.3 \bold \fromproperty #'page:page-number-string \hspace #1.5 } } % printed page number
  oddFooterMarkup = \markup \raise #1.72 \with-dimensions #'(0 . 0) #'(-1.72 . 0) \fill-line { \line { \hspace #60.73 \bold \fontsize #-2.5 "A. L. 16588" } "" }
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
  \translate #'(4.84 . -3.48) \concat { \concat { \fontsize #3 "E. J. " \fontsize #5 \bold "11" } \fontsize #0.7 \line { \bold " — " \bold \italic "ARPÈGES BRISÉS" } }
  \translate #'(2.50 . -8.40) \fontsize #0.5 \override #'(line-width . 75.85) \justify-line { "A" "travailler" "successivement" "avec" "chacune" "des" "articulations" "suivantes:" }
}
\noPageBreak
\score {
  \new Staff \with { \omit StaffSymbol \omit Clef \hide NoteHead \magnifyStaff #0.7 } \fixed c' {
    \override Beam.positions = #'(2 . 2) \override Script.extra-offset = #'(0.6 . 0) \override Slur.extra-offset = #'(0.6 . 0.5)
    \stemUp \slurDown \bar "||-start"
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 12.08))
    \euterpes-bars "40.40 77.00 113.93 150.76 187.66"
    \euterpes-places "5.99 7.73 9.72 11.51 13.32 15.30 17.09 18.89 20.69 22.65 24.47 26.26 28.09 30.04 32.01 33.75 35.62 37.46 | 42.59 44.53 46.33 48.13 50.02 51.91 53.87 55.59 57.48 59.29 61.27 63.06 65.04 66.66 68.64 70.62 72.42 74.17 | 79.19 80.95 82.93 84.73 86.65 88.51 90.35 92.20 94.19 95.99 97.78 99.77 101.57 103.36 105.35 107.15 108.94 110.89 | 116.35 118.29 120.08 121.88 123.86 125.66 127.47 129.26 131.24 133.04 135.01 136.81 138.62 140.53 142.30 144.18 145.98 147.82 | 153.29 154.94 156.93 158.72 160.51 162.50 164.30 166.33 168.10 169.89 171.89 173.88 175.98 177.72 179.48 181.48 183.26 185.20"
    \once \override Staff.TimeSignature.extra-offset = #'(-1 . 0) \time 9/8 e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "1" e e e e \innerEnd e \innerStart e e e e e \innerEnd e \innerStart e e e e e e]) \bar "||" \noBreak
    e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "2" e e e e \innerEnd e) \innerStart e( e e e e \innerEnd e) \innerStart e( e e e e e]) \bar "||" \noBreak
    e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "3" e e e) e-. \innerEnd e-. \innerStart e( e e e) e-. \innerEnd e-. \innerStart e( e e e) e-. e]-. \bar "||" \noBreak
    e16[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "4" e-. e( e e \innerEnd e) \innerStart e-. e-. e( e e \innerEnd e) \innerStart e-. e-. e( e e e]) \bar "||" \noBreak
    e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "5" e) e-. e-. e-. \innerEnd e-. \innerStart e( e) e-. e-. e-. \innerEnd e-. \innerStart e( e) e-. e-. e-. e]-. \bar "||"
  }
  \layout { indent = 1.06\mm short-indent = 1.06\mm line-width = 301.57\mm \context { \Score \barsFirst } }
}
\noPageBreak
\score {
  \new Staff \with { \omit StaffSymbol \omit Clef \hide NoteHead \magnifyStaff #0.7 } \fixed c' {
    \override Beam.positions = #'(2 . 2) \override Script.extra-offset = #'(0.6 . 0) \override Slur.extra-offset = #'(0.6 . 0.5)
    \stemUp \slurDown \bar "||-start"
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 18.85))
    \euterpes-bars "40.84 77.44 114.38 151.20 187.88"
    \euterpes-places "6.44 8.38 10.36 12.16 13.96 15.75 17.55 19.44 21.32 23.13 25.02 26.90 28.70 30.67 32.48 34.28 36.16 38.02 | 42.70 44.56 46.35 48.34 50.15 52.09 53.93 55.73 57.71 59.52 61.51 63.41 65.29 67.09 69.07 70.88 72.68 74.62 | 79.53 81.37 83.18 85.16 86.96 88.96 90.81 92.65 94.64 96.45 98.43 100.23 102.23 104.02 105.82 107.81 109.64 111.55 | 116.80 118.39 120.35 122.37 124.12 126.12 127.91 129.70 131.66 133.48 135.47 137.26 139.06 140.86 142.81 144.64 146.45 148.38 | 153.62 155.38 157.16 158.96 160.94 162.93 164.75 166.55 168.61 170.33 172.28 174.12 176.13 177.93 179.91 181.70 183.68 185.43"
    \once \override Staff.TimeSignature.extra-offset = #'(-1 . 0) \time 3/4 \set Timing.measureLength = #9/8 e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "6" e e) e( e \innerEnd e) \innerStart e( e e) e( e \innerEnd e) \innerStart e( e e) e( e e]) \bar "||" \noBreak
    e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "7" e e) e-. e-. \innerEnd e-. \innerStart e( e e) e-. e-. \innerEnd e-. \innerStart e( e e) e-. e-. e]-. \bar "||" \noBreak
    e16[(-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "8" e) e( e) e( \innerEnd e) \innerStart e( e) e( e) e( \innerEnd e) \innerStart e( e) e( e) e( e]) \bar "||" \noBreak
    e16[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "9" e( e) e( e) \innerEnd e( \innerStart e) e( e) e( e) \innerEnd e( \innerStart e) e( e) e( e) e]\laissezVibrer \bar "||" \noBreak
    e16[-.-\tweak extra-offset #'(-0.6 . 1.5) ^\markup \bold \fontsize #2 "10" e-. e-. e-. e-. \innerEnd e-. \innerStart e-. e-. e-. e-. e-. \innerEnd e-. \innerStart e-. e-. e-. e-. e-. e]-. \bar "||"
  }
  \layout { indent = 0.35\mm short-indent = 0.35\mm line-width = 301.21\mm \context { \Score \barsFirst } }
}
\noPageBreak
\score {
  \new Staff \fixed c' {
    \time 9/8
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 28.24))
    \euterpes-bars "65.77 123.57"
    \euterpes-places "9.69 12.58 15.70 18.59 21.79 25.23 28.98 31.95 35.15 38.28 41.32 44.45 47.49 50.62 53.59 56.63 59.68 62.72 | 68.19 70.93 74.29 77.18 80.46 83.74 87.88 90.69 93.97 97.09 100.14 103.19 106.16 109.20 112.33 115.14 118.26 121.39"
    c16[ ges es c' ges es'] c'[ ges' es' c'' es' ges'] c'[ es' ges c' es ges] |
    c[ g! es c' g es'] c'[ g' es' c'' es' g'] c'[ es' g c' es g] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 1.25) (Y-offset . 39.18))
    \euterpes-bars "68.04 131.23"
    \euterpes-places "6.72 9.76 13.36 16.64 20.00 23.67 27.81 31.17 34.45 38.04 41.17 44.84 48.04 51.40 54.68 57.96 61.32 64.76 | 70.46 73.82 77.10 80.46 83.89 87.10 91.70 94.99 98.50 101.70 105.22 108.34 112.01 115.22 118.50 121.86 125.29 128.81"
    c16[ as es c' as es'] c'[ as' es' c'' es' as'] c'[ es' as c' es as] |
    c[ gis e! c' gis e'] c'[ gis' e' c'' e' gis'] c'[ e' gis c' e gis] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 1.25) (Y-offset . 50.15))
    \euterpes-bars "67.96 131.23"
    \euterpes-places "6.72 10.00 13.36 16.87 20.15 23.51 27.73 31.01 34.14 37.65 41.01 44.29 47.73 51.16 54.37 57.80 61.40 64.60 | 70.38 73.89 77.18 80.53 83.97 87.25 91.63 94.91 98.50 101.70 105.06 108.42 111.94 115.29 118.73 121.93 125.53 128.81"
    c16[ a e c' a e'] c'[ a' e' c'' e' a'] c'[ e' a c' e a] |
    c[ a f c' a f'] c'[ a' f' c'' f' a'] \stemUp c'[ f' a c' f a] \stemNeutral |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 1.25) (Y-offset . 60.94))
    \euterpes-bars "67.96 131.23"
    \euterpes-places "6.72 9.84 13.44 16.72 20.23 23.51 27.65 30.93 34.29 37.57 41.17 44.52 47.88 51.16 54.60 57.80 61.47 64.68 | 70.46 73.89 77.33 80.38 84.05 87.33 91.70 94.99 98.50 101.78 105.14 108.34 112.01 115.22 118.58 122.25 125.68 128.89"
    c16[ a es c' a es'] c'[ a' es' c'' es' a'] c'[ es' a c' es a] |
    c[ a fis c' a fis'] c'[ a' fis' c'' fis' a'] \stemUp c'[ fis' a c' fis a] \stemNeutral |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 1.25) (Y-offset . 72.05))
    \euterpes-bars "67.96 130.56"
    \euterpes-places "6.80 10.15 13.51 16.79 20.23 23.59 27.73 31.01 34.37 37.81 41.24 44.37 47.88 51.24 54.68 57.96 61.55 64.76 | 70.54 73.89 77.49 80.53 83.97 87.33 91.70 94.99 98.58 101.70 105.14 108.42 111.94 115.29 118.65 122.17 125.68 129.12"
    c16[ as f! c' as f'] c'[ as' f' c'' f' as'] \stemUp c'[ f' as c' f as] \stemNeutral |
    c[ g e c' g e'] c'[ g' e' c'' e' g'] c'[ e' g c' e g] \bar "||"
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 1.25) (Y-offset . 82.81))
    \euterpes-bars "68.19 131.23"
    \euterpes-places "7.03 10.15 13.44 16.87 20.23 23.59 27.65 31.17 34.53 37.88 41.24 44.68 48.04 51.24 54.76 58.04 61.47 64.91 | 70.61 74.05 77.49 80.69 84.05 87.33 91.70 95.14 98.58 101.86 105.37 108.65 112.17 115.37 118.65 122.17 125.68 129.04"
    cis16[ g e cis' g e'] cis'[ g' e' cis'' e' g'] cis'[ e' g cis' e g] |
    cis[ gis e cis' gis e'] cis'[ gis' e' cis'' e' gis'] cis'[ e' gis cis' e gis] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 1.25) (Y-offset . 92.96))
    \euterpes-bars "68.19 131.23"
    \euterpes-places "7.03 10.31 13.44 16.87 20.15 23.51 27.73 31.25 34.60 37.96 41.24 44.60 47.96 51.32 54.76 58.04 61.47 64.99 | 70.54 73.97 77.41 80.69 84.13 87.49 91.86 95.06 98.50 101.86 105.22 108.58 112.09 115.37 118.73 122.17 125.68 129.20"
    cis16[ a e cis' a e'] cis'[ a' e' cis'' e' a'] cis'[ e' a cis' e a] |
    des[ a f des' a f'] des'[ a' f' des'' f' a'] \stemUp des'[ f' a des' f a] \stemNeutral |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 1.25) (Y-offset . 103.90))
    \euterpes-bars "67.96 131.23"
    \euterpes-places "6.95 10.39 13.59 17.03 20.23 23.51 27.81 31.32 34.68 37.88 41.40 44.60 48.12 51.32 54.76 58.12 61.55 64.91 | 70.61 74.21 77.49 80.77 84.21 87.49 91.70 95.14 98.34 101.94 105.22 108.50 112.01 115.29 118.73 122.25 125.68 129.04"
    des16[ bes f des' bes f'] des'[ bes' f' des'' f' bes'] des'[ f' bes des' f bes] |
    \stemUp des[ bes ges des' bes ges'] \stemNeutral des'[ bes' ges' des'' ges' bes'] des'[ ges' bes des' ges bes] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 1.25) (Y-offset . 114.87))
    \euterpes-bars "68.04 131.23"
    \euterpes-places "6.95 10.31 13.67 17.11 20.39 23.67 27.96 31.40 34.53 38.12 41.40 44.76 48.12 51.40 54.84 58.19 61.63 64.99 | 70.54 74.13 77.49 80.92 84.21 87.56 91.63 95.14 98.34 101.94 105.30 108.50 112.01 115.29 118.73 122.17 125.68 129.12"
    des16[ bes fes des' bes fes'] des'[ bes' fes' des'' fes' bes'] des'[ fes' bes des' fes bes] |
    \stemUp des[ bes g des' bes g'] \stemNeutral des'[ bes' g' des'' g' bes'] des'[ g' bes des' g bes] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 1.25) (Y-offset . 125.75))
    \euterpes-bars "67.96 130.56"
    \euterpes-places "6.95 10.70 14.14 17.34 20.31 23.82 27.96 31.48 34.68 38.12 41.40 44.68 48.27 51.55 54.84 58.27 61.63 64.99 | 70.61 74.21 77.57 80.92 84.21 87.56 91.78 95.30 98.50 101.86 105.30 108.65 112.09 115.53 118.73 122.32 125.76 129.12"
    \stemUp des16[ beses ges des' beses ges'] \stemNeutral des'[ beses' ges' des'' ges' beses'] des'[ ges' beses des' ges beses] |
    des[ as f des' as f'] des'[ as' f' des'' f' as'] des'[ f' as des' f as] \bar "||"
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 1.25) (Y-offset . 137.76))
    \euterpes-bars "68.11 131.23"
    \euterpes-places "7.11 10.47 13.75 17.11 20.31 23.67 28.12 31.48 34.84 38.04 41.48 44.68 48.27 51.55 54.91 58.27 61.71 65.30 | 70.61 74.13 77.49 80.77 84.36 87.56 91.78 95.22 98.42 101.70 105.30 108.65 112.09 115.61 118.89 122.32 125.84 129.28"
    d!16[ as f d'! as f'] d'[ as' f' d'' f' as'] d'[ f' as d' f as] |
    d[ a! f d' a f'] d'[ a'! f' d'' f' a'] d'[ f' a d' f a] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 1.25) (Y-offset . 148.16))
    \euterpes-bars "68.11 131.23"
    \euterpes-places "7.11 10.47 13.83 17.11 20.39 23.75 28.12 31.56 34.92 38.12 41.56 44.91 48.35 51.63 54.99 58.35 61.87 65.15 | 70.69 74.21 77.49 80.77 84.28 87.88 91.86 95.30 98.34 102.02 105.45 108.73 112.01 115.53 118.89 122.25 125.76 129.35"
    d16[ bes f d' bes f'] d'[ bes' f' d'' f' bes'] d'[ f' bes d' f bes] |
    d[ ais fis d' ais fis'] d'[ ais' fis' d'' fis' ais'] d'[ fis' ais d' fis ais] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 1.25) (Y-offset . 159.00))
    \euterpes-bars "68.19 131.23"
    \euterpes-places "7.11 10.55 13.90 17.11 20.39 23.90 28.35 31.64 34.84 38.20 41.48 44.99 48.35 51.63 55.07 58.51 61.79 65.22 | 70.77 74.29 77.57 81.00 84.36 87.72 91.86 95.22 98.42 102.09 105.45 108.73 112.01 115.45 118.89 122.40 125.84 129.28"
    d16[ b! fis d' b fis'] d'[ b'! fis' d'' fis' b'] d'[ fis' b d' fis b] |
    \stemUp d[ b g d' b g'] \stemNeutral d'[ b' g' d'' g' b'] d'[ g' b d' g b] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 1.25) (Y-offset . 169.51))
    \euterpes-bars "68.11 131.23"
    \euterpes-places "7.19 10.55 13.75 17.11 20.47 23.82 28.43 31.71 35.07 38.28 41.56 44.91 48.51 51.71 55.15 58.43 61.79 65.38 | 70.61 74.21 77.72 81.16 84.52 87.96 91.86 95.22 98.34 102.02 105.45 108.89 112.01 115.45 118.81 122.48 125.84 129.12"
    d16[ b f d' b f'] d'[ b' f' d'' f' b'] d'[ f' b d' f b] |
    \stemUp d[ b gis d' b gis'] \stemNeutral d'[ b' gis' d'' gis' b'] d'[ gis' b d' gis b] |
    \pageBreak
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.94) (Y-offset . 4.87))
    \euterpes-bars "67.96 130.88"
    \euterpes-places "6.56 10.00 13.28 16.72 19.76 23.04 27.34 30.54 33.90 37.34 41.01 44.37 47.65 51.16 54.68 58.04 61.40 64.83 | 70.15 73.27 76.71 80.14 83.27 86.71 91.00 94.44 97.88 101.16 104.67 108.19 111.70 115.06 118.42 121.86 125.29 128.73"
    \stemUp d16[ bes g d' bes g'] \stemNeutral d'[ bes' g' d'' g' bes'] d'[ g' bes d' g bes] |
    d[ a fis d' a fis'] d'[ a' fis' d'' fis' a'] d'[ fis' a d' fis a] \bar "||"
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.94) (Y-offset . 14.91))
    \euterpes-bars "68.11 131.54"
    \euterpes-places "6.64 9.84 13.36 16.72 19.84 23.04 27.26 30.70 33.67 37.18 40.93 44.37 47.57 51.24 54.60 58.04 61.40 64.99 | 70.46 73.82 77.25 80.53 84.28 87.49 91.08 94.36 97.95 101.31 104.67 108.11 111.70 115.14 118.50 121.93 125.37 128.73"
    dis16[ a fis dis' a fis'] dis'[ a' fis' dis'' fis' a'] dis'[ fis' a dis' fis a] |
    es[ bes ges es' bes! ges'] es'[ bes' ges' es'' ges' bes'] es'[ ges' bes es' ges bes] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.94) (Y-offset . 26.09))
    \euterpes-bars "68.11 131.54"
    \euterpes-places "6.72 10.39 13.59 17.11 20.31 23.82 27.26 30.62 33.82 37.18 40.93 44.13 47.65 50.93 54.60 58.04 61.32 64.91 | 70.54 73.74 77.18 80.61 84.13 87.56 91.00 94.36 97.80 101.31 104.75 108.03 111.78 115.14 118.42 121.86 125.37 128.81"
    es16[ ces' ges es' ces' ges'] es'[ ces'' ges' es'' ges' ces''] es'[ ges' ces' es' ges ces'] |
    es[ b g! es' b g'!] es'[ b' g' es'' g' b'] es'[ g' b es' g b] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.94) (Y-offset . 37.09))
    \euterpes-bars "67.96 131.54"
    \euterpes-places "6.64 10.23 13.44 17.11 20.47 23.82 27.26 30.62 33.74 37.49 41.01 44.21 47.57 51.16 54.52 58.04 61.40 64.91 | 70.69 73.89 77.33 80.77 84.13 87.64 90.92 94.28 97.95 101.31 104.83 108.19 111.70 115.14 118.58 121.86 125.45 128.89"
    es16[ c' g es' c' g'] es'[ c'' g' es'' g' c''] es'[ g' c' es' g c'] |
    es[ c' as es' c' as'] es'[ c'' as' es'' as' c''] es'[ as' c' es' as c'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.94) (Y-offset . 48.15))
    \euterpes-bars "68.19 131.54"
    \euterpes-places "6.72 10.08 13.59 16.95 20.39 23.82 27.18 30.70 33.82 37.42 41.01 44.29 47.49 51.16 54.68 58.12 61.47 64.99 | 70.61 73.89 77.25 80.53 84.21 87.64 91.08 94.52 97.95 101.47 104.83 108.26 111.78 115.06 118.58 122.09 125.53 128.89"
    es16[ c' ges es' c' ges'] es'[ c'' ges' es'' ges' c''] es'[ ges' c' es' ges c'] |
    es[ c' a es' c' a'] es'[ c'' a' es'' a' c''] es'[ a' c' es' a c'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.94) (Y-offset . 59.27))
    \euterpes-bars "68.04 130.88"
    \euterpes-places "6.80 10.23 13.51 17.11 20.31 23.82 27.34 30.62 33.82 37.42 40.93 44.45 47.65 51.16 54.52 58.04 61.55 65.07 | 70.54 73.97 77.25 80.69 84.21 87.56 91.00 94.59 98.03 101.47 104.91 108.26 111.86 115.29 118.58 122.09 125.61 128.89"
    es16[ ces' as es' ces' as'] es'[ ces'' as' es'' as' ces''] es'[ as' ces' es' as ces'] |
    es[ bes g es' bes g'] es'[ bes' g' es'' g' bes'] es'[ g' bes es' g bes] \bar "||"
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.94) (Y-offset . 70.68))
    \euterpes-bars "68.19 131.54"
    \euterpes-places "6.72 10.31 13.51 17.03 20.23 23.82 27.26 30.62 33.82 37.34 41.01 44.45 47.65 51.01 54.60 58.04 61.47 65.07 | 70.54 73.89 77.25 80.69 84.13 87.72 91.24 94.67 98.03 101.55 104.91 108.34 111.94 115.22 118.73 122.17 125.61 128.96"
    e!16[ bes g e'! bes g'] e'[ bes' g' e''! g' bes'] e'[ g' bes e' g bes] |
    e[ b! g e' b g'] e'[ b'! g' e'' g' b'] e'[ g' b e' g b] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.94) (Y-offset . 82.50))
    \euterpes-bars "68.11 131.54"
    \euterpes-places "6.72 10.15 13.51 17.18 20.47 23.82 27.18 30.70 33.82 37.34 40.93 44.45 47.73 51.24 54.52 58.12 61.40 65.07 | 70.61 73.89 77.33 80.69 84.21 87.80 91.24 94.67 97.95 101.55 104.91 108.26 111.86 115.29 118.65 122.17 125.61 128.96"
    e16[ c' g e' c' g'] e'[ c'' g' e'' g' c''] e'[ g' c' e' g c'] |
    e[ bis gis e' bis gis'] e'[ bis' gis' e'' gis' bis'] e'[ gis' bis e' gis bis] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.94) (Y-offset . 93.72))
    \euterpes-bars "68.04 131.54"
    \euterpes-places "6.64 10.23 13.67 17.18 20.39 23.82 27.26 30.70 33.98 37.26 41.09 44.37 47.73 51.16 54.68 58.19 61.40 65.22 | 70.61 73.89 77.18 80.69 84.13 87.64 91.16 94.75 97.88 101.47 104.98 108.42 111.78 115.22 118.73 122.25 125.61 128.96"
    e16[ cis' gis e' cis' gis'] e'[ cis'' gis' e'' gis' cis''] e'[ gis' cis' e' gis cis'] |
    e[ cis' a e' cis' a'] e'[ cis'' a' e'' a' cis''] e'[ a' cis' e' a cis'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.94) (Y-offset . 104.74))
    \euterpes-bars "67.80 131.54"
    \euterpes-places "6.64 10.23 13.44 17.11 20.31 23.75 27.18 30.78 33.82 37.42 40.93 44.29 47.73 51.24 54.60 57.96 61.40 65.07 | 70.54 73.97 77.33 80.53 83.97 87.64 90.92 94.83 98.03 101.55 104.91 108.42 111.86 115.22 118.65 122.17 125.53 129.04"
    e16[ cis' g e' cis' g'] e'[ cis'' g' e'' g' cis''] e'[ g' cis' e' g cis'] |
    e[ cis' ais e' cis' ais'] e'[ cis'' ais' e'' ais' cis''] e'[ ais' cis' e' ais cis'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.94) (Y-offset . 115.82))
    \euterpes-bars "67.96 130.88"
    \euterpes-places "6.64 10.15 13.51 16.95 20.39 23.67 27.26 30.54 33.74 37.18 40.85 44.13 47.57 50.93 54.37 58.04 61.32 64.76 | 70.30 73.82 77.18 80.53 84.13 87.49 90.92 94.52 97.88 101.39 104.83 108.11 111.70 115.06 118.50 122.01 125.37 128.81"
    e16[ c'! a! e' c' a'] e'[ c'' a' e'' a' c''] e'[ a' c' e' a c'] |
    e[ b gis e' b gis'] e'[ b' gis' e'' gis' b'] e'[ gis' b e' gis b] \bar "||"
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.94) (Y-offset . 126.51))
    \euterpes-bars "68.04 131.54"
    \euterpes-places "6.48 10.08 13.36 16.87 20.15 23.51 27.11 30.46 33.59 37.03 40.70 44.13 47.57 50.77 54.37 57.88 61.08 64.83 | 70.38 73.74 77.10 80.38 84.05 87.56 91.08 94.44 97.72 101.16 104.59 108.03 111.62 114.90 118.50 121.93 125.29 128.89"
    f16[ ces' as f' ces' as'] f'[ ces'' as' f'' as' ces''] f'[ as' ces' f' as ces'] |
    f[ c'! as f' c' as'] f'[ c''! as' f'' as' c''] f'[ as' c' f' as c'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.94) (Y-offset . 137.27))
    \euterpes-bars "67.96 131.54"
    \euterpes-places "6.41 9.92 13.36 16.72 20.00 23.51 27.03 30.39 33.59 37.10 40.70 44.13 47.41 50.85 54.21 57.80 61.16 64.60 | 70.22 73.58 76.94 80.46 83.89 87.33 90.85 94.44 97.80 101.16 104.67 108.03 111.47 114.98 118.42 121.78 125.37 128.81"
    f16[ des' as f' des' as'] f'[ des'' as' f'' as' des''] f'[ as' des' f' as des'] |
    f[ cis' a f' cis' a'] f'[ cis'' a' f'' a' cis''] f'[ a' cis' f' a cis'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.94) (Y-offset . 148.59))
    \euterpes-bars "67.88 131.54"
    \euterpes-places "6.56 9.69 13.20 16.64 20.00 23.36 26.87 30.39 33.43 37.03 40.62 43.90 47.26 50.77 54.21 57.73 60.93 64.52 | 70.15 73.58 76.86 80.30 83.74 87.25 90.61 94.28 97.48 101.16 104.36 107.87 111.39 114.83 118.34 121.70 125.14 128.57"
    f16[ d' a f' d' a'] f'[ d'' a' f'' a' d''] f'[ a' d' f' a d'] |
    f[ d' bes f' d' bes'] f'[ d'' bes' f'' bes' d''] f'[ bes' d' f' bes d'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.94) (Y-offset . 159.54))
    \euterpes-bars "67.80 131.54"
    \euterpes-places "6.41 9.76 13.12 16.48 19.76 23.43 26.79 30.23 33.28 36.95 40.54 43.82 47.26 50.62 54.13 57.57 60.85 64.60 | 69.99 73.27 76.71 80.07 83.66 87.17 90.45 94.20 97.48 100.92 104.28 107.87 111.23 114.75 118.11 121.54 125.14 128.42"
    f16[ d' as f' d' as'] f'[ d'' as' f'' as' d''] f'[ as' d' f' as d'] |
    f[ d' b f' d' b'] f'[ d'' b' f'' b' d''] f'[ b' d' f' b d'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 0.94) (Y-offset . 170.44))
    \euterpes-bars "67.80 130.88"
    \euterpes-places "6.33 9.61 13.04 16.56 19.53 23.28 26.56 30.15 33.20 36.71 40.31 43.74 47.02 50.46 53.98 57.49 60.77 64.29 | 69.83 73.19 76.63 80.07 83.50 87.02 90.53 94.05 97.41 100.92 104.36 107.56 111.00 114.51 118.03 121.39 125.06 128.42"
    f16[ des' bes f' des' bes'] f'[ des'' bes' f'' bes' des''] f'[ bes' des' f' bes des'] |
    f[ c' a f' c' a'] f'[ c'' a' f'' a' c''] f'[ a' c' f' a c'] \bar "||"
    \pageBreak
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 1.25) (Y-offset . 2.02))
    \euterpes-bars "68.19 131.07"
    \euterpes-places "6.64 10.00 13.44 16.87 20.31 23.51 26.95 30.31 33.59 37.03 40.15 43.67 47.10 50.38 53.82 57.26 60.54 63.97 | 71.40 74.75 78.11 81.63 84.99 88.19 91.55 95.06 98.58 101.62 105.14 108.42 111.86 115.14 118.42 121.93 125.21 128.89"
    fis16[ c' a fis' c' a'] fis'[ c'' a' fis'' a' c''] fis'[ a' c' fis' a c'] |
    fis[ cis' a fis' cis' a'] fis'[ cis'' a' fis'' a' cis''] fis'[ a' cis' fis' a cis'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 1.25) (Y-offset . 12.94))
    \euterpes-bars "68.11 131.07"
    \euterpes-places "6.48 10.00 13.36 16.87 20.15 23.36 26.95 30.23 33.67 36.95 40.15 43.67 47.02 50.38 53.82 57.18 60.62 64.13 | 71.40 74.68 78.19 81.63 84.83 88.35 91.63 95.14 98.50 101.70 105.14 108.50 111.78 115.14 118.42 121.78 125.14 128.73"
    fis16[ d' a fis' d' a'] fis'[ d'' a' fis'' a' d''] fis'[ a' d' fis' a d'] |
    fis[ cisis' ais fis' cisis' ais'] fis'[ cisis'' ais' fis'' ais' cisis''] fis'[ ais' cisis' fis' ais cisis'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 1.25) (Y-offset . 24.16))
    \euterpes-bars "68.19 131.07"
    \euterpes-places "6.64 10.00 13.44 16.79 20.07 23.51 26.87 30.39 33.51 36.87 40.23 43.59 47.10 50.46 53.90 57.33 60.62 64.13 | 71.32 74.83 78.11 81.71 85.06 88.50 91.63 95.14 98.34 101.94 105.06 108.42 111.86 115.22 118.34 121.93 125.21 128.81"
    fis16[ dis' ais fis' dis' ais'] fis'[ dis'' ais' fis'' ais' dis''] fis'[ ais' dis' fis' ais dis'] |
    fis[ dis' b! fis' dis' b'] fis'[ dis'' b' fis'' b' dis''] fis'[ b' dis' fis' b dis'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 1.25) (Y-offset . 35.17))
    \euterpes-bars "68.11 131.07"
    \euterpes-places "6.56 10.08 13.36 16.79 20.23 23.43 26.95 30.31 33.67 36.95 40.23 43.51 47.26 50.46 53.82 57.33 60.69 64.29 | 71.55 74.83 78.27 81.71 84.91 88.27 91.63 95.22 98.42 101.78 105.14 108.50 111.86 115.29 118.65 122.01 125.45 128.81"
    fis16[ dis' a fis' dis' a'] fis'[ dis'' a' fis'' a' dis''] fis'[ a' dis' fis' a dis'] |
    fis[ dis' c' fis' dis' c''] fis'[ dis'' c'' fis'' c'' dis''] fis'[ c'' dis' fis' c' dis'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 1.25) (Y-offset . 46.28))
    \euterpes-bars "68.19 130.56"
    \euterpes-places "6.48 10.08 13.36 16.95 20.15 23.28 26.87 30.23 33.59 37.03 40.15 43.59 47.10 50.46 53.90 57.33 60.54 63.97 | 71.40 74.99 78.35 81.71 84.91 88.58 91.86 95.30 98.50 101.86 105.22 108.42 112.01 115.22 118.58 122.09 125.45 128.73"
    fis16[ d'! b fis' d' b'] fis'[ d''! b' fis'' b' d''] fis'[ b' d' fis' b d'] |
    fis[ cis' ais fis' cis' ais'] fis'[ cis'' ais' fis'' ais' cis''] fis'[ ais' cis' fis' ais cis'] \bar "||"
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 1.25) (Y-offset . 58.19))
    \euterpes-bars "68.27 131.07"
    \euterpes-places "6.48 10.08 13.44 16.95 20.15 23.43 26.95 30.39 33.67 36.87 40.15 43.74 47.26 50.46 53.98 57.41 60.77 64.21 | 71.47 74.91 78.35 81.78 84.99 88.42 91.78 95.22 98.66 102.02 105.30 108.73 112.17 115.29 118.65 122.17 125.45 129.04"
    g16[ des' bes g' des' bes'] g'[ des'' bes' g'' bes' des''] g'[ bes' des' g' bes des'] |
    g[ d'! bes g' d' bes'] g'[ d''! bes' g'' bes' d''] g'[ bes' d' g' bes d'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 1.25) (Y-offset . 69.52))
    \euterpes-bars "68.35 131.07"
    \euterpes-places "6.41 10.08 13.44 16.72 20.15 23.51 26.95 30.54 33.74 37.03 40.46 43.82 47.26 50.54 54.05 57.33 60.85 64.44 | 71.47 74.99 78.43 81.86 85.14 88.50 91.86 95.45 98.73 102.02 105.37 108.81 112.25 115.53 118.89 122.32 125.61 129.12"
    g16[ es' bes g' es' bes'] g'[ es'' bes' g'' bes' es''] g'[ bes' es' g' bes es'] |
    g[ dis' b! g' dis' b'] g'[ dis'' b'! g'' b' dis''] g'[ b' dis' g' b dis'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 1.25) (Y-offset . 81.40))
    \euterpes-bars "68.35 131.07"
    \euterpes-places "6.64 10.08 13.44 16.87 20.15 23.36 27.03 30.39 33.74 37.10 40.31 43.82 47.26 50.70 54.05 57.41 60.77 64.44 | 71.55 75.07 78.35 81.78 85.30 88.58 92.02 95.38 98.81 102.02 105.45 108.81 112.25 115.61 118.81 122.32 125.76 129.20"
    g16[ e' b g' e' b'] g'[ e'' b' g'' b' e''] g'[ b' e' g' b e'] |
    g[ e' c' g' e' c''] g'[ e'' c'' g'' c'' e''] g'[ c'' e' g' c' e'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 1.25) (Y-offset . 92.96))
    \euterpes-bars "68.19 131.07"
    \euterpes-places "6.64 10.08 13.51 16.87 20.23 23.43 26.95 30.46 33.74 36.87 40.15 43.59 47.26 50.62 54.05 57.41 60.69 64.44 | 71.63 74.83 78.43 81.86 85.14 88.58 91.78 95.45 98.66 102.02 105.45 108.97 112.25 115.61 118.81 122.25 125.76 129.20"
    g16[ e' bes g' e' bes'] g'[ e'' bes' g'' bes' e''] g'[ bes' e' g' bes e'] |
    g[ e' cis' g' e' cis''] g'[ e'' cis'' g'' cis'' e''] g'[ cis'' e' g' cis' e'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 1.25) (Y-offset . 104.28))
    \euterpes-bars "68.11 130.56"
    \euterpes-places "6.72 10.15 13.51 16.87 20.31 23.51 26.95 30.54 33.82 37.10 40.31 43.82 47.34 50.70 54.05 57.57 60.69 64.36 | 71.55 74.99 78.35 81.71 85.22 88.50 91.78 95.30 98.58 101.94 105.45 108.58 112.25 115.61 118.89 122.40 125.68 129.04"
    g16[ es' c'! g' es' c''] g'[ es'' c'' g'' c'' es''] g'[ c'' es' g' c' es'] |
    g[ d' b g' d' b'] g'[ d'' b' g'' b' d''] g'[ b' d' g' b d'] \bar "||"
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 1.25) (Y-offset . 115.27))
    \euterpes-bars "68.11 131.07"
    \euterpes-places "6.72 10.00 13.51 17.03 20.23 23.43 26.95 30.39 33.74 37.10 40.23 43.59 47.26 50.62 53.98 57.49 60.69 64.29 | 71.55 75.07 78.27 81.86 85.30 88.58 91.86 95.45 98.66 102.02 105.53 108.89 112.09 115.37 118.73 122.32 125.68 129.04"
    gis16[ d' b gis' d' b'] gis'[ d'' b' gis'' b' d''] gis'[ b' d' gis' b d'] |
    gis[ dis' b gis' dis' b'] gis'[ dis'' b' gis'' b' dis''] gis'[ b' dis' gis' b dis'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 1.25) (Y-offset . 126.74))
    \euterpes-bars "68.19 131.07"
    \euterpes-places "6.64 10.08 13.51 16.87 20.23 23.28 26.95 30.31 33.74 37.03 40.15 43.74 47.10 50.46 54.05 57.49 60.77 64.44 | 71.40 74.99 78.35 81.78 85.22 88.35 91.86 95.38 98.66 101.94 105.37 108.89 112.17 115.53 118.65 122.25 125.61 128.96"
    gis16[ e' b gis' e' b'] gis'[ e'' b' gis'' b' e''] gis'[ b' e' gis' b e'] |
    as[ e' c' as' e' c''] as'[ e'' c'' as'' c'' e''] as'[ c'' e' as' c' e'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 1.25) (Y-offset . 138.98))
    \euterpes-bars "68.27 131.07"
    \euterpes-places "6.64 10.15 13.36 16.87 20.15 23.43 26.95 30.23 33.74 36.95 40.23 43.59 47.26 50.54 53.98 57.41 60.69 64.13 | 71.40 74.83 78.19 81.71 85.06 88.50 91.78 95.30 98.66 102.02 105.14 108.65 112.01 115.29 118.58 122.17 125.53 128.96"
    as16[ f' c' as' f' c''] as'[ f'' c'' as'' c'' f''] as'[ c'' f' as' c' f'] |
    as[ f' des' as' f' des''] as'[ f'' des'' as'' des'' f''] as'[ des'' f' as' des' f'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 1.25) (Y-offset . 151.27))
    \euterpes-bars "68.35 131.07"
    \euterpes-places "6.72 9.92 13.44 16.72 20.15 23.28 27.03 30.07 33.59 36.95 40.23 43.82 47.10 50.38 53.82 57.10 60.69 64.21 | 71.40 74.99 78.11 81.47 85.06 88.19 91.63 94.91 98.42 101.62 105.06 108.50 112.01 114.98 118.58 122.09 125.37 128.81"
    as16[ f' ces' as' f' ces''] as'[ f'' ces'' as'' ces'' f''] as'[ ces'' f' as' ces' f'] |
    as[ f' d' as' f' d''] as'[ f'' d'' as'' d'' f''] as'[ d'' f' as' d' f'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((X-offset . 1.25) (Y-offset . 163.56))
    \euterpes-bars "68.35 130.56"
    \euterpes-places "6.64 10.00 13.51 16.87 20.23 23.43 26.79 30.23 33.59 36.79 39.99 43.51 47.02 50.38 53.82 57.18 60.62 64.13 | 71.47 74.91 78.03 81.47 85.06 88.11 91.70 94.83 98.34 101.62 104.98 108.26 111.70 115.06 118.42 121.93 125.29 128.81"
    as16[ fes' des' as' fes' des''] as'[ fes'' des'' as'' des'' fes''] as'[ des'' fes' as' des' fes'] |
    as[ es' c' as' es' c''] as'[ es'' c'' as'' c'' es''] as'[ c'' es' as' c' es'] \bar "||"
    \pageBreak
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 6.64))
    \euterpes-bars "68.58 132.25"
    \euterpes-places "6.56 10.00 13.59 16.79 20.31 23.75 27.34 30.70 34.14 37.73 41.01 44.45 47.81 51.32 54.68 58.04 61.55 65.07 | 71.24 74.75 78.27 81.55 84.83 88.27 91.70 95.30 98.58 101.94 105.37 108.89 112.33 115.76 119.12 122.56 126.00 129.51"
    a!16[ es' c' a' es' c''] a'![ es'' c'' a'' c'' es''] a'[ c'' es' a' c' es'] |
    a[ e'! c' a' e' c''] a'[ e''! c'' a'' c'' e''] a'[ c'' e' a' c' e'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 17.69))
    \euterpes-bars "68.66 132.25"
    \euterpes-places "6.56 10.00 13.51 17.03 20.39 23.90 27.34 30.62 34.14 37.57 41.01 44.45 47.88 51.32 54.68 58.04 61.47 64.99 | 71.40 74.83 78.27 81.63 84.99 88.42 91.70 95.14 98.66 102.02 105.45 109.05 112.40 115.84 119.12 122.64 126.07 129.51"
    a16[ f' c' a' f' c''] a'[ f'' c'' a'' c'' f''] a'[ c'' f' a' c' f'] |
    a[ eis' cis' a' eis' cis''] a'[ eis'' cis'' a'' cis'' eis''] a'[ cis'' eis' a' cis' eis'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 28.95))
    \euterpes-bars "68.58 132.25"
    \euterpes-places "6.64 9.92 13.67 17.03 20.39 23.90 27.18 30.85 33.98 37.18 40.85 44.29 47.81 51.16 54.76 58.04 61.63 65.07 | 71.55 74.83 78.50 81.63 85.06 88.27 91.78 95.06 98.50 101.78 105.45 108.81 112.56 115.76 119.36 122.64 126.23 129.59"
    a16[ fis' cis' a' fis' cis''] a'[ fis'' cis'' a'' cis'' fis''] a'[ cis'' fis' a' cis' fis'] |
    a[ fis' d' a' fis' d''] a'[ fis'' d'' a'' d'' fis''] a'[ d'' fis' a' d' fis'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 40.14))
    \euterpes-bars "68.66 132.25"
    \euterpes-places "6.56 10.08 13.67 17.03 20.47 23.75 27.34 30.85 34.21 37.49 40.93 44.29 47.96 51.24 54.84 58.12 61.63 65.07 | 71.55 74.83 78.43 81.71 85.06 88.50 91.86 95.30 98.66 102.09 105.53 109.12 112.64 115.92 119.36 122.95 126.31 129.82"
    a16[ fis' c' a' fis' c''] a'[ fis'' c'' a'' c'' fis''] a'[ c'' fis' a' c' fis'] |
    a[ fis' dis' a' fis' dis''] a'[ fis'' dis'' a'' dis'' fis''] a'[ dis'' fis' a' dis' fis'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 51.43))
    \euterpes-bars "68.66 131.81"
    \euterpes-places "6.64 10.23 13.67 17.11 20.39 23.82 27.18 30.85 34.14 37.73 41.09 44.52 47.88 51.40 54.84 58.12 61.71 65.07 | 71.55 74.99 78.50 81.86 85.14 88.66 92.02 95.38 98.89 102.25 105.61 109.12 112.72 116.00 119.51 122.95 126.23 129.75"
    a16[ f'! d'! a' f' d''!] a'[ f''! d'' a'' d'' f''] a'[ d'' f' a' d' f'] |
    a[ e' cis' a' e' cis''] a'[ e'' cis'' a'' cis'' e''] a'[ cis'' e' a' cis' e'] \bar "||"
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 61.74))
    \euterpes-bars "68.58 132.25"
    \euterpes-places "6.80 10.08 13.67 17.18 20.54 23.98 27.42 30.85 34.29 37.81 41.17 44.68 47.96 51.48 54.99 58.35 61.94 65.22 | 71.55 74.91 78.50 81.86 85.30 88.58 92.02 95.38 98.97 102.33 105.76 109.20 112.72 116.08 119.36 122.95 126.39 129.90"
    ais16[ e' cis' ais' e' cis''] ais'[ e'' cis'' ais'' cis'' e''] ais'[ cis'' e' ais' cis' e'] |
    bes[ f' des' bes' f' des''] bes'[ f'' des'' bes'' des'' f''] bes'[ des'' f' bes' des' f'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 73.69))
    \euterpes-bars "68.58 132.25"
    \euterpes-places "6.87 10.08 13.75 17.11 20.54 23.90 27.34 30.78 34.29 37.65 41.01 44.37 48.04 51.40 54.91 58.19 61.71 65.22 | 71.71 75.14 78.58 81.86 85.14 88.58 92.10 95.61 98.81 102.41 105.76 109.28 112.79 116.15 119.59 123.03 126.46 129.98"
    bes16[ ges' des' bes' ges' des''] bes'[ ges'' des'' bes'' des'' ges''] bes'[ des'' ges' bes' des' ges'] |
    bes[ fis' d'! bes' fis' d''!] bes'[ fis'' d'' bes'' d'' fis''] bes'[ d'' fis' bes' d' fis'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 85.56))
    \euterpes-bars "68.58 132.25"
    \euterpes-places "6.72 10.08 13.59 17.11 20.62 23.98 27.34 30.85 34.29 37.81 41.09 44.52 47.96 51.48 54.91 58.27 61.71 65.22 | 71.71 74.99 78.50 81.86 85.14 88.58 92.10 95.45 98.97 102.41 105.76 109.36 112.79 116.23 119.51 122.95 126.39 129.90"
    bes16[ g' d' bes' g' d''] bes'[ g'' d'' bes'' d'' g''] bes'[ d'' g' bes' d' g'] |
    bes[ g' es' bes' g' es''] bes'[ g'' es'' bes'' es'' g''] bes'[ es'' g' bes' es' g'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 97.40))
    \euterpes-bars "68.66 132.25"
    \euterpes-places "6.80 10.15 13.75 17.03 20.47 23.98 27.34 30.85 34.37 37.73 41.09 44.60 47.96 51.40 54.76 58.27 61.71 65.15 | 71.63 74.99 78.50 81.78 85.14 88.50 92.02 95.53 98.97 102.41 105.84 109.36 112.72 116.15 119.59 123.11 126.46 129.98"
    bes16[ g' des' bes' g' des''] bes'[ g'' des'' bes'' des'' g''] bes'[ des'' g' bes' des' g'] |
    bes[ g' e' bes' g' e''] bes'[ g'' e'' bes'' e'' g''] bes'[ e'' g' bes' e' g'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 109.34))
    \euterpes-bars "68.43 131.81"
    \euterpes-places "6.80 10.23 13.67 16.95 20.47 23.90 27.34 30.85 34.29 37.73 41.01 44.52 47.96 51.48 54.91 58.19 61.79 65.15 | 71.55 75.07 78.43 81.63 85.06 88.50 91.94 95.38 98.89 102.25 105.76 109.12 112.72 116.15 119.51 122.87 126.23 129.67"
    bes16[ ges' es' bes' ges' es''] bes'[ ges'' es'' bes'' es'' ges''] bes'[ es'' ges' bes' es' ges'] |
    bes[ f' d' bes' f' d''] bes'[ f'' d'' bes'' d'' f''] bes'[ d'' f' bes' d' f'] \bar "||"
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 122.51))
    \euterpes-bars "68.43 132.25"
    \euterpes-places "6.72 10.08 13.51 17.11 20.39 23.82 27.34 30.62 34.29 37.57 40.93 44.37 47.81 51.32 54.84 58.12 61.63 65.22 | 71.55 74.99 78.35 81.63 85.14 88.42 91.94 95.45 98.89 102.33 105.76 109.12 112.64 116.08 119.36 122.87 126.39 129.82"
    b!16[ f' d' b'! f' d''] b'[ f'' d'' b'' d'' f''] b'[ d'' f' b' d' f'] |
    b[ fis' d' b' fis' d''] b'[ fis'' d'' b'' d'' fis''] b'[ d'' fis' b' d' fis'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 134.41))
    \euterpes-bars "68.50 132.25"
    \euterpes-places "6.72 9.92 13.59 16.95 20.31 23.75 27.18 30.78 34.21 37.57 40.77 44.45 47.73 51.16 54.68 58.12 61.47 64.99 | 71.47 74.91 78.43 81.63 85.06 88.58 91.78 95.38 98.73 102.33 105.76 109.20 112.64 116.00 119.51 122.95 126.39 129.90"
    b16[ g' d' b' g' d''] b'[ g'' d'' b'' d'' g''] b'[ d'' g' b' d' g'] |
    b[ fis' dis' b' fis' dis''] b'[ fis'' dis'' b'' dis'' fis''] b'[ dis'' fis' b' dis' fis'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 146.33))
    \euterpes-bars "68.35 132.25"
    \euterpes-places "6.56 10.08 13.51 16.72 20.23 23.67 27.03 30.70 34.06 37.49 40.77 44.21 47.57 51.09 54.52 57.96 61.40 64.83 | 71.40 74.68 78.19 81.47 84.91 88.35 91.55 95.45 98.66 102.09 105.53 109.05 112.40 115.69 119.20 122.72 126.23 129.75"
    b16[ gis' dis' b' gis' dis''] b'[ gis'' dis'' b'' dis'' gis''] b'[ dis'' gis' b' dis' gis'] |
    b[ gis' e' b' gis' e''] b'[ gis'' e'' b'' e'' gis''] b'[ e'' gis' b' e' gis'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 158.05))
    \euterpes-bars "68.43 132.25"
    \euterpes-places "6.48 10.08 13.44 16.72 20.07 23.67 27.03 30.70 34.14 37.34 40.70 44.29 47.65 51.09 54.52 57.88 61.24 64.60 | 71.16 74.75 78.19 81.47 84.75 88.42 91.55 95.30 98.58 102.09 105.30 108.89 112.48 115.92 119.12 122.64 126.23 129.59"
    b16[ gis' d' b' gis' d''] b'[ gis'' d'' b'' d'' gis''] b'[ d'' gis' b' d' gis'] |
    b[ gis' eis' b' gis' eis''] b'[ gis'' eis'' b'' eis'' gis''] b'[ eis'' gis' b' eis' gis'] |
    \break
    \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 169.99))
    \euterpes-bars "60.93 117.25 131.51"
    \euterpes-places "6.41 9.92 13.12 15.86 18.67 21.72 25.07 28.04 31.25 34.37 37.03 40.38 43.12 46.32 48.98 52.18 55.07 58.12 | 63.27 66.24 69.60 72.41 75.61 78.82 81.47 84.67 87.64 90.77 93.50 96.78 99.67 102.80 105.53 108.58 111.62 114.75 | 119.36 123.34 127.48"
    b16[ g'! e'! b' g' e''] b'[ g''! e''! b'' e'' g''] b'[ e'' g' b' e' g'] |
    b[ fis' dis' b' fis' dis''] b'[ fis'' dis'' b'' dis'' fis''] b'[ dis'' fis' b' dis' fis'] |
    b4 r r2 \bar "|."
  }
  \layout { indent = 17.81\mm short-indent = -2.29\mm line-width = 297.35\mm }
}
