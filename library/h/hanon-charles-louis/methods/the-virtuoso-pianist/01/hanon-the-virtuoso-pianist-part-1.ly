\version "2.24.0"

% euterpes-commands: begin
euterpes-space =
#(define-void-function (room) (string?)
   "Euterpes' own: staff spaces added here between two blocks of the page, or taken if negative. LilyPond does nothing."
   #t)
% euterpes-commands: end

% Page measurements taken from the scan (300 dpi).
#(set-global-staff-size 23.05)

\paper {
  paper-width = 258.06\mm
  paper-height = 347.22\mm
  two-sided = ##t
  inner-margin = 8.30\mm
  outer-margin = 22.94\mm
  indent = 13.08\mm
  top-margin = 12\mm
  bottom-margin = 6\mm
  % the preface is page 0; before it stand the cover and the title page
% facsimile only: begin
  first-page-number = -2
% facsimile only: end
%{ optimized only:
  first-page-number = -1
%}
  print-first-page-number = ##t
  ragged-bottom = ##t
  ragged-last-bottom = ##t
  system-system-spacing = #'((basic-distance . 16.70) (minimum-distance . 16.70) (padding . 0) (stretchability . 0))
  oddHeaderMarkup = \markup \fill-line { "" \lower #1.6 \fromproperty #'page:page-number-string }
  evenHeaderMarkup = \markup \fill-line { \lower #1.6 \fromproperty #'page:page-number-string "" }
  oddFooterMarkup = \markup \with-dimensions-from \null \raise #8 \general-align #Y #DOWN \column { \if \on-first-page-of-part \column { \line { \hspace #3 \fontsize #-1 \override #'(line-width . 108.6) \justify-line { "(1)" "For" "brevity," "we" "shall" "henceforward" "indicate" "only" "by" "their" "figures" "those" "fingers" "which" "are" "to" "be" "specially" "trained" "in" } } \line { \fontsize #-1 \line { "each" "exercise;" "e." "g.," "3-4" "in" "Nº" "2;" "2-3-4" "in" "Nº" "3," "etc." } } \line { \hspace #3 \fontsize #-1 \override #'(line-width . 108.6) \justify-line { "Observe" "that," "throughout" "the" "book," "both" "hands" "are" "continually" "executing" "the" "same" "difficulties;" "in" "this" "way" "the" "left" "hand" } } \line { \fontsize #-1 \override #'(line-width . 111.6) \justify-line { "becomes" "as" "skilful" "as" "the" "right." "Besides," "the" "difficulties" "executed" "by" "the" "left" "hand" "in" "ascending," "are" "exactly" "copied" "by" "the" } } \line { \fontsize #-1 \line { "same" "fingers" "of" "the" "right" "hand" "in" "descending;" "this" "new" "style" "of" "exercise" "will" "cause" "the" "hands" "to" "acquire" "perfect" "equality." } } \fill-line { "" \bold \italic "Copyright, 1900, by G. Schirmer, Inc." "" } \fill-line { \smaller "15538" \bold \italic "Copyright renewal assigned, 1928, to G. Schirmer, Inc." "" } \fill-line { "" \bold \smaller "Printed in the U. S. A." "" } } \unless \on-first-page-of-part \fill-line { \smaller "15538" "" } }
  evenFooterMarkup = \markup \with-dimensions-from \null \raise #8 \general-align #Y #DOWN \column { \if \on-first-page-of-part \column { \line { \hspace #3 \fontsize #-1 \override #'(line-width . 108.6) \justify-line { "(1)" "For" "brevity," "we" "shall" "henceforward" "indicate" "only" "by" "their" "figures" "those" "fingers" "which" "are" "to" "be" "specially" "trained" "in" } } \line { \fontsize #-1 \line { "each" "exercise;" "e." "g.," "3-4" "in" "Nº" "2;" "2-3-4" "in" "Nº" "3," "etc." } } \line { \hspace #3 \fontsize #-1 \override #'(line-width . 108.6) \justify-line { "Observe" "that," "throughout" "the" "book," "both" "hands" "are" "continually" "executing" "the" "same" "difficulties;" "in" "this" "way" "the" "left" "hand" } } \line { \fontsize #-1 \override #'(line-width . 111.6) \justify-line { "becomes" "as" "skilful" "as" "the" "right." "Besides," "the" "difficulties" "executed" "by" "the" "left" "hand" "in" "ascending," "are" "exactly" "copied" "by" "the" } } \line { \fontsize #-1 \line { "same" "fingers" "of" "the" "right" "hand" "in" "descending;" "this" "new" "style" "of" "exercise" "will" "cause" "the" "hands" "to" "acquire" "perfect" "equality." } } \fill-line { "" \bold \italic "Copyright, 1900, by G. Schirmer, Inc." "" } \fill-line { \smaller "15538" \bold \italic "Copyright renewal assigned, 1928, to G. Schirmer, Inc." "" } \fill-line { "" \bold \smaller "Printed in the U. S. A." "" } } \unless \on-first-page-of-part \fill-line { \smaller "15538" "" } }
}

\header {
  tagline = ##f
}

\bookpart {
  \paper {
    oddHeaderMarkup = ##f
    evenHeaderMarkup = ##f
    oddFooterMarkup = ##f
    evenFooterMarkup = ##f
  }
% facsimile only: begin
% the cover
\markup \vspace #1
\noPageBreak
\euterpes-space "-1.31"
\markup \line { \hspace #-5.81 \override #'(box-padding . 0) \box \override #'(baseline-skip . 1) \column { \line { \hspace #115.19 } \vspace #76.32 \line { \null } } }
\noPageBreak
\euterpes-space "-142.78"
\markup \line { \hspace #13.31 \override #'(box-padding . 0) \box \override #'(baseline-skip . 1) \column { \line { \hspace #76.32 } \vspace #6.94 \line { \null } } }
\noPageBreak
\euterpes-space "-24.05"
\markup \line { \hspace #-2.87 \bold \fontsize #0.29 "Hanon." \raise #0 "" }
\noPageBreak
\euterpes-space "-2.83"
\markup \line { \hspace #30.56 \bold \fontsize #0.59 "THE VIRTUOSO PIANIST--Complete" \raise #0 "" }
\noPageBreak
\euterpes-space "-2.85"
\markup \line { \hspace #99.19 \bold \fontsize #0.53 "Piano" \raise #0 "" }
\noPageBreak
\euterpes-space "9.52"
\markup \line { \hspace #17.76 \fontsize #9.16 "SCHIRMER’S LIBRARY" \raise #0 "" }
\noPageBreak
\euterpes-space "1.51"
\markup \line { \hspace #20.80 \fontsize #8.1 "OF MUSICAL CLASSICS" \raise #0 "" }
\noPageBreak
\euterpes-space "13.29"
\markup \line { \hspace #46.68 \bold \fontsize #0.63 "Vol. 925" \raise #0 "" }
\noPageBreak
\euterpes-space "22.25"
\markup \line { \hspace #19.60 \override #'(line-width . 64.22) \justify-line { \fontsize #17.35 "H" \fontsize #17.35 "A" \fontsize #17.35 "N" \fontsize #17.35 "O" \fontsize #17.35 "N" } \raise #0 "" }
\noPageBreak
\euterpes-space "9.71"
\markup \line { \hspace #12.37 \fontsize #11.96 "The Virtuoso Pianist" \raise #0 "" }
\noPageBreak
\euterpes-space "3.20"
\markup \line { \hspace #36.75 \fontsize #5.1 "In Sixty Exercises" \raise #0 "" }
\noPageBreak
\euterpes-space "7.07"
\markup \line { \hspace #32.55 \fontsize #9.61 "For the Piano" \raise #0 "" }
\noPageBreak
\euterpes-space "9.96"
\markup \line { \hspace #44.10 \bold \fontsize #-0.35 "Complete: $2.50" \raise #0 "" }
\pageBreak
% the title page
\markup \vspace #1
\noPageBreak
\euterpes-space "8.90"
\markup \line { \hspace #14.37 \override #'(box-padding . 0) \box \override #'(baseline-skip . 1) \column { \line { \hspace #77.22 } \vspace #7.07 \line { \null } } }
\noPageBreak
\euterpes-space "-11.69"
\markup \line { \hspace #18.76 \fontsize #9.26 "SCHIRMER’S LIBRARY" \raise #0 "" }
\noPageBreak
\euterpes-space "1.74"
\markup \line { \hspace #22.25 \fontsize #8.14 "OF MUSICAL CLASSICS" \raise #0 "" }
\noPageBreak
\euterpes-space "24.62"
\markup \line { \hspace #18.33 \override #'(line-width . 69.57) \justify-line { \fontsize #10.99 "C." \fontsize #10.99 "L." \fontsize #10.99 "H" \fontsize #10.99 "A" \fontsize #10.99 "N" \fontsize #10.99 "O" \fontsize #10.99 "N" } \raise #0 "" }
\noPageBreak
\euterpes-space "8.77"
\markup \line { \hspace #25.01 \fontsize #8.94 "The Virtuoso Pianist" \raise #0 "" }
\noPageBreak
\euterpes-space "1.68"
\markup \line { \hspace #40.69 \fontsize #3.12 "In Sixty Exercises" \raise #0 "" }
\noPageBreak
\euterpes-space "3.58"
\markup \line { \hspace #36.82 \fontsize #7.76 "For the Piano" \raise #0 "" }
\noPageBreak
\euterpes-space "2.89"
\markup \line { \hspace #29.63 \fontsize #0.33 "For the Acquirement of Agility, Independence," \raise #0 "" }
\noPageBreak
\euterpes-space "0.86"
\markup \line { \hspace #29.84 \fontsize #0.36 "Strength, and Perfect Evenness in the Fingers," \raise #0 "" }
\noPageBreak
\euterpes-space "0.74"
\markup \line { \hspace #35.49 \fontsize #0.57 "as well as Suppleness of the Wrist" \raise #0 "" }
\noPageBreak
\euterpes-space "4.92"
\markup \line { \hspace #39.27 \fontsize #-0.77 "Translated from the French by" \raise #0 "" }
\noPageBreak
\euterpes-space "0.50"
\markup \line { \hspace #43.20 \fontsize #-1.91 "DR. THEODORE BAKER" \raise #0 "" }
\noPageBreak
\euterpes-space "7.77"
\markup \line { \hspace #36.38 \bold \fontsize #-2.88 "Book    I (Nos.   1-20)" \raise #0 "" }
\noPageBreak
\euterpes-space "-2.81"
\markup \line { \hspace #53.27 \bold \fontsize #-2.45 "— Library Vol. 1071" \raise #0 "" }
\noPageBreak
\euterpes-space "0.38"
\markup \line { \hspace #36.34 \bold \fontsize #-2.88 "Book  II (Nos. 21-43)" \raise #0 "" }
\noPageBreak
\euterpes-space "-2.81"
\markup \line { \hspace #53.16 \bold \fontsize #-2.57 "— Library Vol. 1072" \raise #0 "" }
\noPageBreak
\euterpes-space "0.38"
\markup \line { \hspace #36.26 \bold \fontsize #-3.24 "Book III (Nos. 44-60)" \raise #0 "" }
\noPageBreak
\euterpes-space "-2.81"
\markup \line { \hspace #53.16 \bold \fontsize #-2.57 "— Library Vol. 1073" \raise #0 "" }
\noPageBreak
\euterpes-space "0.38"
\markup \line { \hspace #36.38 \bold \fontsize #-3.49 "Complete" \raise #0 "" }
\noPageBreak
\euterpes-space "-2.81"
\markup \line { \hspace #53.16 \bold \fontsize #-2.58 "— Library Vol.   925" \raise #0 "" }
\noPageBreak
\euterpes-space "10.31"
\markup \line { \hspace #40.26 \fontsize #4.67 "G. SCHIRMER" \raise #0 "" }
\noPageBreak
\euterpes-space "0.23"
\markup \line { \hspace #41.17 \italic \fontsize #2.08 "New York/London" \raise #0 "" }
\noPageBreak
\euterpes-space "2.26"
\markup \line { \hspace #39.16 \fontsize #-2.19 "Copyright, 1900, by G. Schirmer, Inc." \raise #0 "" }
\noPageBreak
\euterpes-space "-0.77"
\markup \line { \hspace #39.16 \fontsize #-1.99 "Copyright, 1911, by G. Schirmer, Inc." \raise #0 "" }
\noPageBreak
\euterpes-space "-0.77"
\markup \line { \hspace #32.34 \fontsize #-2.08 "Copyright renewal assigned, 1928, to G. Schirmer, Inc." \raise #0 "" }
\noPageBreak
\euterpes-space "-0.26"
\markup \line { \hspace #45.72 \bold \fontsize #-4.46 "Printed in the U. S. A." \raise #0 "" }
\pageBreak
% facsimile only: end
%{ optimized only:
% a title page of its own, without the publisher's lines
\markup \vspace #1
\noPageBreak
\euterpes-space "35.75"
\markup \line { \hspace #18.32 \override #'(line-width . 69.57) \justify-line { \fontsize #10.99 "C." \fontsize #10.99 "L." \fontsize #10.99 "H" \fontsize #10.99 "A" \fontsize #10.99 "N" \fontsize #10.99 "O" \fontsize #10.99 "N" } \raise #0 "" }
\noPageBreak
\euterpes-space "11.32"
\markup \line { \hspace #25.01 \fontsize #8.94 "The Virtuoso Pianist" \raise #0 "" }
\noPageBreak
\euterpes-space "2.57"
\markup \line { \hspace #38.57 \fontsize #4.46 "In Sixty Exercises" \raise #0 "" }
\noPageBreak
\euterpes-space "4.46"
\markup \line { \hspace #36.81 \fontsize #7.76 "For the Piano" \raise #0 "" }
\noPageBreak
\euterpes-space "8.50"
\markup \line { \hspace #27.15 \fontsize #1.24 "For the Acquirement of Agility, Independence," \raise #0 "" }
\noPageBreak
\euterpes-space "1.06"
\markup \line { \hspace #26.85 \fontsize #1.28 "Strength, and Perfect Evenness in the Fingers," \raise #0 "" }
\noPageBreak
\euterpes-space "1.05"
\markup \line { \hspace #33.63 \fontsize #1.48 "as well as Suppleness of the Wrist" \raise #0 "" }
\noPageBreak
\euterpes-space "13.40"
\markup \line { \hspace #45.31 \bold \fontsize #7.48 "Part I" \raise #0 "" }
\noPageBreak
\euterpes-space "1.79"
\markup \line { \hspace #41.92 \fontsize #2.63 "Exercises 1 to 20" \raise #0 "" }
\noPageBreak
\euterpes-space "14.58"
\markup \line { \hspace #38.23 \fontsize #0.02 "Translated from the French by" \raise #0 "" }
\noPageBreak
\euterpes-space "0.75"
\markup \line { \hspace #41.90 \fontsize #-0.85 "DR. THEODORE BAKER" \raise #0 "" }
\pageBreak
%}
\markup \vspace #7.2
\markup \line { \hspace #6.7 \override #'(box-padding . 0) \override #'(thickness . 2.5) \box \override #'(baseline-skip . 3.6) \column {
\line { \null }
\line { \hspace #11.9 \fontsize #6 \italic "HANON ▸ THE VIRTUOSO-PIANIST" }
\line { \override #'(thickness . 2.5) \draw-line #'(96.5 . 0) }
\line { \hspace #42 \fontsize #2.5 "PREFACE." }
\line { \hspace #9.9 \fontsize #1 \override #'(line-width . 82.3) \justify-line { "The" "study" "of" "the" "piano" "is" "now-a-days" "so" "general," "and" "good" "pianists" "are" "so" } }
\line { \hspace #4.2 \fontsize #1 \override #'(line-width . 88.0) \justify-line { "numerous," "that" "mediocrity" "on" "this" "instrument" "is" "no" "longer" "endured." "In" "con-" } }
\line { \hspace #4.2 \fontsize #1 \override #'(line-width . 88.0) \justify-line { "sequence," "one" "must" "study" "the" "piano" "eight" "or" "ten" "years" "before" "venturing" "to" } }
\line { \hspace #4.2 \fontsize #1 \override #'(line-width . 88.0) \justify-line { "perform" "a" "piece" "of" "any" "difficulty," "even" "at" "a" "gathering" "of" "amateurs." "Now," } }
\line { \hspace #4.2 \fontsize #1 \override #'(line-width . 88.0) \justify-line { "how" "few" "persons" "are" "in" "a" "position" "to" "devote" "so" "many" "years" "to" "this" "study!" } }
\line { \hspace #4.2 \fontsize #1 \override #'(line-width . 88.0) \justify-line { "It" "often" "happens," "therefore," "that" "for" "want" "of" "sufficient" "practice" "the" "playing" "is" } }
\line { \hspace #4.2 \fontsize #1 \override #'(line-width . 88.0) \justify-line { "uneven" "and" "incorrect." "The" "left" "hand" "gives" "out" "in" "passages" "of" "slight" "difficulty;" } }
\line { \hspace #4.2 \fontsize #1 \override #'(line-width . 88.0) \justify-line { "the" "fourth" "and" "fifth" "fingers" "are" "almost" "useless" "for" "lack" "of" "special" "exercises" "for" } }
\line { \hspace #4.2 \fontsize #1 \override #'(line-width . 88.0) \justify-line { "these" "fingers," "which" "are" "always" "weaker" "than" "the" "rest;" "and" "when" "passages" "in" } }
\line { \hspace #4.2 \fontsize #1 \override #'(line-width . 88.0) \justify-line { "octaves," "in" "tremolo" "or" "trills" "occur," "they" "are" "usually" "executed" "only" "by" "dint" "of" } }
\line { \hspace #4.2 \fontsize #1 \override #'(line-width . 88.0) \justify-line { "exertion" "and" "fatigue," "so" "that" "the" "performance" "is" "very" "incorrect" "and" "wholly" } }
\line { \hspace #4.2 \fontsize #1 \line { "wanting" "in" "expression." } }
\line { \hspace #9.9 \fontsize #1 \override #'(line-width . 82.3) \justify-line { "For" "several" "years" "we" "have" "labored" "to" "overcome" "this" "state" "of" "affairs," "mak-" } }
\line { \hspace #4.2 \fontsize #1 \override #'(line-width . 88.0) \justify-line { "ing" "it" "our" "aim" "to" "unite" "in" "one" "work" "special" "exercises" "which" "render" "possible" "a" } }
\line { \hspace #4.2 \fontsize #1 \line { "complete" "course" "of" "pianistic" "study" "in" "far" "less" "time." } }
\line { \hspace #9.9 \fontsize #1 \line { "To" "attain" "this" "end," "it" "sufficed" "to" "find" "the" "solution" "of" "the" "following" "problem:" } }
\line { \hspace #9.9 \fontsize #0.73 \italic "If all five fingers of the hand were absolutely equally well trained, they would" }
\line { \hspace #4.2 \fontsize #0.28 \italic "be ready to execute anything written for the instrument, and the only question remain-" }
\line { \hspace #4.2 \fontsize #0.28 \italic "ing would be that of fingering, which could be readily solved." }
\line { \hspace #9.9 \fontsize #1 \override #'(line-width . 82.3) \justify-line { "We" "have" "found" "the" "solution" "of" "this" "problem" "in" "our" "work" "“The" "Virtuoso-" } }
\line { \hspace #4.2 \fontsize #1 \override #'(line-width . 88.0) \justify-line { "Pianist," "in" "60" "Exercises,”" "etc." "In" "this" "volume" "will" "be" "found" "the" "exercises" } }
\line { \hspace #4.2 \fontsize #1 \override #'(line-width . 88.0) \justify-line { "necessary" "for" "the" "acquirement" "of" "agility," "independence," "strength" "and" "perfect" } }
\line { \hspace #4.2 \fontsize #1 \override #'(line-width . 88.0) \justify-line { "evenness" "in" "the" "fingers," "as" "well" "as" "suppleness" "of" "the" "wrists—all" "indispensable" } }
\line { \hspace #4.2 \fontsize #1 \override #'(line-width . 88.0) \justify-line { "qualities" "for" "fine" "execution;" "furthermore," "these" "exercises" "are" "calculated" "to" "ren-" } }
\line { \hspace #4.2 \fontsize #1 \override #'(line-width . 88.0) \justify-line { "der" "the" "left" "hand" "equally" "skilful" "with" "the" "right." "Excepting" "a" "few" "exercises," } }
\line { \hspace #4.2 \fontsize #1 \override #'(line-width . 88.0) \justify-line { "to" "be" "found" "in" "several" "methods," "the" "entire" "book" "is" "our" "personal" "work." "These" } }
\line { \hspace #4.2 \fontsize #1 \override #'(line-width . 88.0) \justify-line { "exercises" "are" "interesting," "and" "do" "not" "fatigue" "the" "student" "like" "the" "generality" "of" } }
\line { \hspace #4.2 \fontsize #1 \override #'(line-width . 88.0) \justify-line { "five-finger" "exercises," "which" "are" "so" "dry" "that" "one" "requires" "the" "perseverance" "of" } }
\line { \hspace #4.2 \fontsize #1 \line { "a" "true" "artist" "to" "summon" "up" "courage" "to" "study" "them." } }
\line { \hspace #9.9 \fontsize #1 \override #'(line-width . 82.3) \justify-line { "These" "exercises" "are" "written" "in" "such" "a" "manner" "that," "after" "having" "read" "them" } }
\line { \hspace #4.2 \fontsize #1 \override #'(line-width . 88.0) \justify-line { "a" "few" "times," "they" "can" "be" "played" "in" "quite" "a" "rapid" "movement;" "they" "thus" "become" } }
\line { \null }
\line { \null }
}
}
\markup \line { \hspace #9.3 \fontsize #-4 \bold "15538" }
\pageBreak
\markup \vspace #7.9
\markup \line { \hspace #5.9 \override #'(box-padding . 0) \override #'(thickness . 2.5) \box \override #'(baseline-skip . 3.6) \column {
\line { \null }
\line { \hspace #11.9 \fontsize #6 \italic "HANON ▸ THE VIRTUOSO-PIANIST" }
\line { \override #'(thickness . 2.5) \draw-line #'(96.5 . 0) }
\line { \hspace #32 \concat { \fontsize #1.5 "PREFACE.—" \fontsize #1.5 \italic "Continued." } }
\line { \hspace #4.2 \fontsize #1 \override #'(line-width . 88.0) \justify-line { "excellent" "practice" "for" "the" "fingers," "and" "one" "loses" "no" "time" "in" "studying" "them." } }
\line { \hspace #4.2 \fontsize #1 \override #'(line-width . 88.0) \justify-line { "If" "desired," "any" "of" "these" "exercises" "may" "be" "played" "on" "several" "pianos" "simul-" } }
\line { \hspace #4.2 \fontsize #1 \override #'(line-width . 88.0) \justify-line { "taneously," "rousing" "a" "spirit" "of" "emulation" "among" "the" "students," "and" "habituating" } }
\line { \hspace #4.2 \fontsize #1 \line { "them" "to" "ensemble-playing." } }
\line { \hspace #9.9 \fontsize #1 \override #'(line-width . 82.3) \justify-line { "All" "descriptions" "of" "difficulties" "will" "be" "met" "with." "The" "exercises" "are" "so" } }
\line { \hspace #4.2 \fontsize #1 \override #'(line-width . 88.0) \justify-line { "arranged," "that" "in" "each" "successive" "number" "the" "fingers" "are" "rested" "from" "the" "fatigue" } }
\line { \hspace #4.2 \fontsize #1 \override #'(line-width . 88.0) \justify-line { "caused" "by" "the" "one" "preceding." "The" "result" "of" "this" "combination" "is," "that" "all" } }
\line { \hspace #4.2 \fontsize #1 \override #'(line-width . 88.0) \justify-line { "mechanical" "difficulties" "are" "executed" "without" "effort" "or" "weariness;" "and," "after" } }
\line { \hspace #4.2 \fontsize #1 \line { "such" "practice," "the" "fingers" "attain" "to" "astonishing" "facility" "of" "execution." } }
\line { \hspace #9.9 \fontsize #1 \override #'(line-width . 82.3) \justify-line { "This" "work" "is" "intended" "for" "all" "piano-pupils." "It" "may" "be" "taken" "up" "after" } }
\line { \hspace #4.2 \fontsize #1 \override #'(line-width . 88.0) \justify-line { "the" "pupil" "has" "studied" "about" "a" "year." "As" "for" "more" "advanced" "students," "they" "will" } }
\line { \hspace #4.2 \fontsize #1 \override #'(line-width . 88.0) \justify-line { "study" "it" "in" "a" "very" "short" "time," "and" "will" "thereafter" "never" "experience" "the" "stiff-" } }
\line { \hspace #4.2 \fontsize #1 \override #'(line-width . 88.0) \justify-line { "ness" "which" "may" "have" "been" "previously" "felt" "in" "fingers" "or" "wrists;" "this" "will" "render" } }
\line { \hspace #4.2 \fontsize #1 \line { "them" "capable" "of" "surmounting" "the" "principal" "mechanical" "difficulties." } }
\line { \hspace #9.9 \fontsize #1 \override #'(line-width . 82.3) \justify-line { "Pianists" "and" "teachers" "who" "cannot" "find" "time" "for" "sufficient" "practice" "to" "keep" } }
\line { \hspace #4.2 \fontsize #1 \override #'(line-width . 88.0) \justify-line { "up" "their" "playing," "need" "only" "to" "play" "these" "exercises" "a" "few" "hours" "in" "order" "to" } }
\line { \hspace #4.2 \fontsize #1 \line { "regain" "all" "the" "dexterity" "of" "their" "fingers." } }
\line { \hspace #9.9 \fontsize #1 \override #'(line-width . 82.3) \justify-line { "This" "entire" "volume" "can" "be" "played" "through" "in" "an" "hour;" "and" "if," "after" "it" } }
\line { \hspace #4.2 \fontsize #1 \override #'(line-width . 88.0) \justify-line { "has" "been" "thoroughly" "mastered," "it" "be" "repeated" "daily" "for" "a" "time," "difficulties" "will" } }
\line { \hspace #4.2 \fontsize #1 \override #'(line-width . 88.0) \justify-line { "disappear" "as" "if" "by" "enchantment," "and" "that" "beautiful," "clear," "clean," "pearling" "execu-" } }
\line { \hspace #4.2 \fontsize #1 \line { "tion" "will" "have" "been" "acquired" "which" "is" "the" "secret" "of" "distinguished" "artists." } }
\line { \hspace #9.9 \fontsize #1 \override #'(line-width . 82.3) \justify-line { "Finally," "we" "offer" "this" "work" "as" "giving" "the" "key" "to" "all" "mechanical" "difficul-" } }
\line { \hspace #4.2 \fontsize #1 \override #'(line-width . 88.0) \justify-line { "ties." "We" "therefore" "consider" "that" "we" "are" "rendering" "a" "real" "service" "to" "young" } }
\line { \hspace #4.2 \fontsize #1 \override #'(line-width . 88.0) \justify-line { "pianists," "to" "teachers," "and" "to" "the" "directors" "of" "boarding-schools," "in" "proposing" } }
\line { \hspace #4.2 \fontsize #1 \line { "their" "adoption" "of" "our" "work," "“The" "Virtuoso-Pianist.”" } }
\line { \null }
\line { \null }
\line { \null }
\line { \null }
\line { \null }
\line { \null }
\line { \null }
\line { \null }
}
}
\markup \line { \hspace #8.5 \fontsize #-4 \bold "15538" }
}

% ----- No. 1 -----
\markup \fill-line { \fontsize #6 \line { "The" "Virtuoso-Pianist." } }
\noPageBreak
\markup \vspace #0.8
\noPageBreak
\markup \fill-line { \bold \fontsize #2 \line { "Part" "I." } }
\noPageBreak
\markup \vspace #0.8
\noPageBreak
\markup \fill-line { \fontsize #1.5 \line { "Preparatory" "Exercises" "for" "the" "Acquirement" "of" "Agility," "Independence," } }
\noPageBreak
\markup \fill-line { \fontsize #1.5 \line { "Strength" "and" "Perfect" "Evenness" "in" "the" "Fingers." } }
\noPageBreak
\markup \fill-line { \bold \line { "Nº" "1." } }
\noPageBreak
\markup \line { \hspace #3 \override #'(line-width . 108.6) \justify-line { "Stretch" "between" "the" "fifth" "and" "fourth" "fingers" "of" "the" "left" "hand" "in" "ascending," "and" "the" "fifth" "and" "fourth" "fin-" } }
\noPageBreak
\markup \line { \line { "gers" "of" "the" "right" "hand" "in" "descending." } }
\noPageBreak
\markup \line { \hspace #3 \override #'(line-width . 108.6) \justify-line { "For" "studying" "the" "20" "exercises" "in" "this" "First" "Part," "begin" "with" "the" "metronome" "set" "at" "60," "gradually" "increas-" } }
\noPageBreak
\markup \line { \line { "ing" "the" "speed" "up" "to" "108;" "this" "is" "the" "meaning" "of" "the" "double" "metronome-mark" "at" "the" "head" "of" "each" "exercise." } }
\noPageBreak
\markup \line { \hspace #3 \line { "Lift" "the" "fingers" "high" "and" "with" "precision," "playing" "each" "note" "very" "distinctly." } }
\noPageBreak
\markup \fill-line { "" \line { "C." "L." "HANON." } }
\noPageBreak

rightI = \relative c {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 40.60) (alignment-distances . (10.65)))
  \repeat volta 2 {
    \change Staff = "lower" \stemUp c16^1^\tweak extra-offset #'(-2.5 . -1.5) \mf_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0 . 1.8) \rotate #15 "ascending"[ e^2 f^3 \set stemRightBeamCount = 1 g^4 \set stemLeftBeamCount = 1 a^5 g f e] |  % 1
  \noBreak
    d^1[ f^2 g^3 \set stemRightBeamCount = 1 a^4 \set stemLeftBeamCount = 1 b^5 a g f] |  % 2
  \noBreak
    e^1[ g^2 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b a g] |  % 3
  \noBreak
    f^1[ a^2 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c b a] |  % 4
  \noBreak
    g^1[ b^2 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d c b] |  % 5
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 67.61) (alignment-distances . (9.84)))
    a^1[ c^2 \change Staff = "upper" d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e d c] |  % 6
  \noBreak
    b_1[ d_2 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f e d] |  % 7
  \noBreak
    c_1[ e_2 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a g f e] |  % 8
  \noBreak
    d_1[ f_2 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a g f] |  % 9
  \noBreak
    e_1[ g_2 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b a g] |  % 10
  \noBreak
    f_1[ a_2 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c b a] |  % 11
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 90.41) (alignment-distances . (11.49)))
    \stemDown g[ b c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d c b] |  % 12
  \noBreak
    a[ c d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e d c] |  % 13
  \noBreak
    b[ d e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f e d] |  % 14
  \bar "||"
  \noBreak
    g^5^\markup \rotate #-15 "descending"[ e^4 d^3 \set stemRightBeamCount = 1 c^2 \set stemLeftBeamCount = 1 b^1 c d e] |  % 15
  \noBreak
    f^5[ d^4 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b c d] |  % 16
  \noBreak
    e^5[ c^4 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a b c] |  % 17
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 114.13) (alignment-distances . (9.92)))
    \stemUp d_5[ b_4 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g a b] |  % 18
  \noBreak
    c_5[ a_4 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f g a] |  % 19
  \noBreak
    b_5[ g_4 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e f g] |  % 20
  \noBreak
    a_5[ f_4 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d e f] |  % 21
  \noBreak
    g_5[ e_4 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c d e] |  % 22
  \noBreak
    f_5[ d_4 c \change Staff = "lower" \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b c d] |  % 23
  \pageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 6.72) (alignment-distances . (9.86)))
    e^5[ c^4 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a b c] |  % 24
  \noBreak
    d^5[ b^4 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g a b] |  % 25
  \noBreak
    c^5[ a^4 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f g a] |  % 26
  \noBreak
    b^5[ g^4 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e f g] |  % 27
  \noBreak
    a^5[ f^4 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d e f] |  % 28
  \noBreak
    g^5[ e^4 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c d e] |  % 29
  }
  \noBreak
  c2 |  % 30
  \bar "|."
}

leftI = \relative c, {
  \repeat volta 2 {
    \stemDown c16_5[ e_4 f_3 \set stemRightBeamCount = 1 g_2 \set stemLeftBeamCount = 1 a_1 g f e] |  % 1
    d_5[ f_4 g_3 \set stemRightBeamCount = 1 a_2 \set stemLeftBeamCount = 1 b_1 a g f] |  % 2
    e_5[ g_4 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b a g] |  % 3
    f_5[ a_4 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c b a] |  % 4
    g_5[ b_4 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d c b] |  % 5
    a_5[ c_4 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e d c] |  % 6
    b^5[ d^4 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f e d] |  % 7
    c^5[ e^4 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a g f e] |  % 8
    d^5[ f^4 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a g f] |  % 9
    e^5[ g^4 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b a g] |  % 10
    f^5[ a^4 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c b a] |  % 11
    g[ b c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d c b] |  % 12
    a[ c d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e d c] |  % 13
    b[ d e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f e d] |  % 14
    g^1[ e^2 d^3 \set stemRightBeamCount = 1 c^4 \set stemLeftBeamCount = 1 b^5 c d e] |  % 15
    f^1[ d^2 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b c d] |  % 16
    e^1[ c^2 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a b c] |  % 17
    d^1[ b^2 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g a b] |  % 18
    c^1[ a^2 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f g a] |  % 19
    b^1[ g^2 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e f g] |  % 20
    a^1[ f^2 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d e f] |  % 21
    g^1[ e^2 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c d e] |  % 22
    f^1[ d^2 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b c d] |  % 23
    e_1[ c_2 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a b c] |  % 24
    d_1[ b_2 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g a b] |  % 25
    c_1[ a_2 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f g a] |  % 26
    b_1[ g_2 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e f g] |  % 27
    a_1[ f_2 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d e f] |  % 28
    g_1[ e_2 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c d e] |  % 29
  }
  c2 |  % 30
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "1."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 2/4
        \tempo \markup \normal-text "(M.M. ♩ = 60 to 108.)"
        \rightI
      }
      \new Voice { s2*29 \stopStaff s2^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.6 . 1.1) \fontsize #-1.9 \column { "As soon as Ex." "1 is mastered," "go on to Ex. 2" "without stop-" "ping on this note." } }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 2/4
      \leftI
    }
  >>
  \layout {
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\noPageBreak

% ----- No. 2 -----
\markup \fill-line { \bold \line { "Nº" "2." } }
\noPageBreak
\markup \line { \hspace #3 \override #'(line-width . 108.6) \justify-line { "(3-4)" "When" "this" "exercise" "is" "mastered," "recommence" "the" "preceding" "one," "and" "play" "both" "together" "four" "times" } }
\noPageBreak
\markup \line { \override #'(line-width . 111.6) \justify-line { "without" "interruption;" "the" "fingers" "will" "gain" "considerably" "by" "practising" "these" "exercises," "and" "those" "following," } }
\noPageBreak
\markup \line { \line { "in" "this" "way." } }
\noPageBreak

rightII = \relative c {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 39.10) (alignment-distances . (9.72)))
  \repeat volta 2 {
    \change Staff = "lower" \stemUp c16^1[ e^2 a^5 \set stemRightBeamCount = 1 g^4 \set stemLeftBeamCount = 1 f^3 g^4 f^3 e^2] |  % 1
  \noBreak
    d^1[ f^2 b^5 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a g f] |  % 2
  \noBreak
    e^1[ g^2 c^5 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b a g] |  % 3
  \noBreak
    f^1[ a^2 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c b a] |  % 4
  \noBreak
    g^1[ b^2 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d c b] |  % 5
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 63.11) (alignment-distances . (9.02)))
    a-\tweak extra-offset #'(-0.35 . -6.4) ^1[ c-\tweak extra-offset #'(-0.35 . -6.1) ^2 \change Staff = "upper" f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e d c] |  % 6
  \noBreak
    b_1[ d_2 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f e d] |  % 7
  \noBreak
    c_1[ e_2 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g f e] |  % 8
  \noBreak
    d_1[ f_2 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a g f] |  % 9
  \noBreak
    e_1[ g_2 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b a g] |  % 10
  \noBreak
    f_1[ a_2 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c b a] |  % 11
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 84.97) (alignment-distances . (10.53)))
    \stemDown g^1[ b^2 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d c b] |  % 12
  \noBreak
    a^1[ c^2 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e d c] |  % 13
  \noBreak
    b^1[ d^2 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f e d] |  % 14
  \bar "||"
  \noBreak
    g^5[ d^2 b^1 \set stemRightBeamCount = 1 c^2 \set stemLeftBeamCount = 1 d^3 c^2 d^3 e^4] |  % 15
  \noBreak
    f^5[ c^2 a^1 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b c d] |  % 16
  \noBreak
    e^5[ b^2 g^1 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a b c] |  % 17
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 104.72) (alignment-distances . (9.10)))
    \stemUp d-\tweak extra-offset #'(0 . 1.2) _5[ a_2 f_1 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a g a b] |  % 18
  \noBreak
    c_5[ g_2 e_1 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f g a] |  % 19
  \noBreak
    b_5[ f_2 d_1 \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e f g] |  % 20
  \noBreak
    a_5[ e_2 c_1 \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d e f] |  % 21
  \noBreak
    g_5[ d_2 b_1 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c d e] |  % 22
  \noBreak
    f^5[ c^2 \change Staff = "lower" a^1 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b c d] |  % 23
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 125.29) (alignment-distances . (9.57)))
    e^5[ b^2 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a b c] |  % 24
  \noBreak
    d^5[ a^2 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a g a b] |  % 25
  \noBreak
    c^5[ g^2 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f g a] |  % 26
  \noBreak
    b^5[ f^2 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e f g] |  % 27
  \noBreak
    a^5[ e^2 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d e f] |  % 28
  }
  \noBreak
  c2 |  % 29
  \bar "|."
}

leftII = \relative c, {
  \repeat volta 2 {
    \stemDown c16_5[ e_3 a_1 \set stemRightBeamCount = 1 g_2 \set stemLeftBeamCount = 1 f_3 g_2 f_3 e_4] |  % 1
    d_5[ f_3 b_1 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a g f] |  % 2
    e_5[ g_3 c_1 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b a g] |  % 3
    f_5[ a_3 d_1 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c b a] |  % 4
    g_5[ b_3 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d c b] |  % 5
    a_5[ c_3 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e d c] |  % 6
    b-\tweak extra-offset #'(0 . -1.6) ^5[ d^3 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f e d] |  % 7
    c-\tweak extra-offset #'(0 . -1.4) ^5[ e^3 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g f e] |  % 8
    d^5[ f^3 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a g f] |  % 9
    e^5[ g^3 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b a g] |  % 10
    f^5[ a^3 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c b a] |  % 11
    g^5[ b^3 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d c b] |  % 12
    a^5[ c^3 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e d c] |  % 13
    b^5[ d^3 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f e d] |  % 14
    g^1[ d^3 b^5 \set stemRightBeamCount = 1 c^4 \set stemLeftBeamCount = 1 d^3 c^4 d^3 e^2] |  % 15
    f^1[ c^3 a^5 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b c d] |  % 16
    e^1[ b^3 g^5 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a b c] |  % 17
    d^1[ a^3 f^5 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a g a b] |  % 18
    c^1[ g^3 e^5 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f g a] |  % 19
    b^1[ f^3 d^5 \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e f g] |  % 20
    a^1[ e^3 c-\tweak extra-offset #'(0 . -1.4) ^5 \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d e f] |  % 21
    g^1[ d^3 b-\tweak extra-offset #'(0 . -1.8) ^5 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c d e] |  % 22
    f_1[ c_3 a_5 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b c d] |  % 23
    e_1[ b_3 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a b c] |  % 24
    d_1[ a_3 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a g a b] |  % 25
    c_1[ g_3 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f g a] |  % 26
    b_1[ f_3 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e f g] |  % 27
    a_1[ e_3 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d e f] |  % 28
  }
  c2 |  % 29
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "2."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 2/4
        \rightII
      }
      \new Voice { s2^\markup \fontsize #-2.5 "(1)" s2*13 s2^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-2.6 . 3.8) \fontsize #-2.5 "(1)" }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 2/4
      \leftII
    }
  >>
  \layout {
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}
\noPageBreak
\euterpes-space "-2.2"
\markup \line { \hspace #3 \fontsize #-1 \override #'(line-width . 108.6) \justify-line { "(1)" "The" "fourth" "and" "fifth" "fingers" "being" "naturally" "weak," "it" "should" "be" "observed" "that" "this" "exercise," "and" "those" "following" "it" } }
\noPageBreak
\euterpes-space "-0.45"
\markup \line { \fontsize #-1 \line { "up" "to" "Nº" "31," "are" "intended" "to" "render" "them" "as" "strong" "and" "agile" "as" "the" "second" "and" "third." } }

\pageBreak
\euterpes-space "3.2"

% ----- No. 3 -----
\markup \fill-line { \bold \line { "Nº" "3." } }
\noPageBreak
\euterpes-space "0.7"
\markup \line { \hspace #3 \override #'(line-width . 108.6) \justify-line { "(2-3-4)" "Before" "beginning" "to" "practise" "Nº" "3," "play" "through" "the" "preceding" "exercises" "once" "or" "twice" "without" } }
\noPageBreak
\markup \line { \override #'(line-width . 111.6) \justify-line { "stopping." "When" "Nº" "3" "is" "mastered," "practise" "Nº" "4," "and" "then" "Nº" "5," "and" "as" "soon" "as" "they" "are" "thoroughly" } }
\noPageBreak
\markup \line { \override #'(line-width . 111.6) \justify-line { "learned" "play" "through" "all" "three" "at" "least" "four" "times" "without" "interruption," "not" "stopping" "until" "the" "last" "note" } }
\noPageBreak
\markup \line { \override #'(line-width . 111.6) \justify-line { "on" "page" "6." "The" "entire" "work" "should" "be" "practised" "in" "this" "manner." "Therefore," "when" "playing" "the" "numbers" "in" } }
\noPageBreak
\markup \line { \line { "the" "First" "Part," "stop" "only" "on" "the" "last" "note" "on" "pp." "3," "6," "9," "12," "15," "18," "and" "21." } }
\noPageBreak

rightIII = \relative c {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 22.55) (alignment-distances . (11.88)))
  \repeat volta 2 {
    \change Staff = "lower" \stemUp c16^1[ e^2 a^5 \set stemRightBeamCount = 1 g^4 \set stemLeftBeamCount = 1 f^3 e^2 f^3 g^4] |  % 1
  \noBreak
    d^1[ f^2 b^5 \set stemRightBeamCount = 1 a^4 \set stemLeftBeamCount = 1 g^3 f^2 g a] |  % 2
  \noBreak
    e^1[ g^2 c^5 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a g a b] |  % 3
  \noBreak
    f^1[ a^2 d^5 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b a b c] |  % 4
  \noBreak
    g^1[ b^2 e^5 \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c b c d] |  % 5
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 49.93) (alignment-distances . (11.12)))
    a^1[ c^2 \change Staff = "upper" f^5 \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d c d e] |  % 6
  \noBreak
    b_1[ d_2 g_5 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e d e f] |  % 7
  \noBreak
    c_1[ e_2 a_5 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f e f g] |  % 8
  \noBreak
    d_1[ f_2 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g f g a] |  % 9
  \noBreak
    e_1[ g_2 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a g a b] |  % 10
  \noBreak
    f_1[ a_2 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b a b c] |  % 11
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 76.22) (alignment-distances . (10.94)))
    \stemDown g^1[ b^2 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c b c d] |  % 12
  \noBreak
    a^1[ c^2 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d c d e] |  % 13
  \noBreak
    b^1[ d^2 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e d e f] |  % 14
  \bar "||"
  \noBreak
    g^5[ d^2 b^1 \set stemRightBeamCount = 1 c^2 \set stemLeftBeamCount = 1 d^3 e^4 d^3 c^2] |  % 15
  \noBreak
    f^5[ c^2 a^1 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c d c b] |  % 16
  \noBreak
    e^5[ b^2 g^1 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b c b a] |  % 17
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 102.22) (alignment-distances . (11.20)))
    \stemUp d_5[ a_2 f_1 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a b a g] |  % 18
  \noBreak
    c_5[ g_2 e_1 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g a g f] |  % 19
  \noBreak
    b_5[ f_2 d_1 \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f g f e] |  % 20
  \noBreak
    a_5[ e_2 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e f e d] |  % 21
  \noBreak
    g_5[ d_2 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d e d c] |  % 22
  \noBreak
    f_5[ c_2 \change Staff = "lower" a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c d c b] |  % 23
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 128.49) (alignment-distances . (11.01)))
    e^5[ b^2 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b c b a] |  % 24
  \noBreak
    d^5[ a^2 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a b a g] |  % 25
  \noBreak
    c^5[ g^2 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g a g f] |  % 26
  \noBreak
    b^5[ f^2 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f g f e] |  % 27
  \noBreak
    a^5[ e^2 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e f e d] |  % 28
  }
  \noBreak
  c2 |  % 29
  \bar "|."
}

leftIII = \relative c, {
  \repeat volta 2 {
    \stemDown c16_5[ e_3 a_1 \set stemRightBeamCount = 1 g_2 \set stemLeftBeamCount = 1 f_3 e_4 f_3 g_2] |  % 1
    d_5[ f_3 b_1 \set stemRightBeamCount = 1 a_2 \set stemLeftBeamCount = 1 g_3 f_4 g a] |  % 2
    e_5[ g_3 c_1 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a g a b] |  % 3
    f_5[ a_3 d_1 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b a b c] |  % 4
    g_5[ b_3 e_1 \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c b c d] |  % 5
    a_5[ c_3 f_1 \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d c d e] |  % 6
    b^5[ d^3 g^1 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e d e f] |  % 7
    c^5[ e^3 a^1 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f e f g] |  % 8
    d^5[ f^3 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g f g a] |  % 9
    e^5[ g^3 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a g a b] |  % 10
    f^5[ a^3 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b a b c] |  % 11
    g^5[ b^3 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c b c d] |  % 12
    a^5[ c^3 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d c d e] |  % 13
    b^5[ d^3 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e d e f] |  % 14
    g^1[ d^3 b^5 \set stemRightBeamCount = 1 c^4 \set stemLeftBeamCount = 1 d^3 e^2 d^3 c^4] |  % 15
    f^1[ c^3 a^5 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c d c b] |  % 16
    e^1[ b^3 g^5 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b c b a] |  % 17
    d^1[ a^3 f^5 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a b a g] |  % 18
    c^1[ g^3 e^5 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g a g f] |  % 19
    b^1[ f^3 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f g f e] |  % 20
    a^1[ e^3 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e f e d] |  % 21
    g^1[ d^3 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d e d c] |  % 22
    f_1[ c_3 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c d c b] |  % 23
    e_1[ b_3 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b c b a] |  % 24
    d_1[ a_3 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a b a g] |  % 25
    c_1[ g_3 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g a g f] |  % 26
    b_1[ f_3 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f g f e] |  % 27
    a_1[ e_3 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e f e d] |  % 28
  }
  c2 |  % 29
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "3."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 2/4
        \rightIII
      }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 2/4
      \leftIII
    }
  >>
  \layout {
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak
\euterpes-space "2.9"

% ----- No. 4 -----
\markup \fill-line { \bold \line { "Nº" "4." } }
\noPageBreak
\euterpes-space "1.6"
\markup \line { \line { "(3-4-5)" "(1)" "Special" "exercise" "for" "the" \concat { "3" \raise #0.7 \fontsize #-4 \underline "rd" "," } \concat { "4" \raise #0.7 \fontsize #-4 \underline "th" } "and" \concat { "5" \raise #0.7 \fontsize #-4 \underline "th" } "fingers" "of" "the" "hand." } }
\noPageBreak

rightIV = \relative c {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 12.54) (alignment-distances . (11.52)))
  \repeat volta 2 {
    \change Staff = "lower" \stemUp c16^1[ d^2 c^1 \set stemRightBeamCount = 1 e^2 \set stemLeftBeamCount = 1 a^5 g f e] |  % 1
  \noBreak
    d^1[ e^2 d \set stemRightBeamCount = 1 f^2 \set stemLeftBeamCount = 1 b^5 a g f] |  % 2
  \noBreak
    e^1[ f e \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 c b a g] |  % 3
  \noBreak
    f^1[ g f \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 d c b a] |  % 4
  \noBreak
    g^1[ a g \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 e d c b] |  % 5
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 41.93) (alignment-distances . (11.29)))
    a-\tweak extra-offset #'(0 . -7.2) ^1[ b a \set stemRightBeamCount = 1 c \change Staff = "upper" \set stemLeftBeamCount = 1 f e d c] |  % 6
  \noBreak
    b_1[ c b \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 g f e d] |  % 7
  \noBreak
    c_1[ d c \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 a g f e] |  % 8
  \noBreak
    d_1[ e d \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 b a g f] |  % 9
  \noBreak
    e_1[ f e \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 c b a g] |  % 10
  \noBreak
    f_1[ g f \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 d c b a] |  % 11
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 69.97) (alignment-distances . (11.63)))
    \stemDown g^1[ a g \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 e d c b] |  % 12
  \noBreak
    a^1[ b a \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 f e d c] |  % 13
  \noBreak
    b^1[ c b \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 g f e d] |  % 14
  \bar "||"
  \noBreak
    g^5[ f^4 g^5 \set stemRightBeamCount = 1 d^2 \set stemLeftBeamCount = 1 b^1 c d e] |  % 15
  \noBreak
    f^5[ e^4 f^5 \set stemRightBeamCount = 1 c^2 \set stemLeftBeamCount = 1 a^1 b c d] |  % 16
  \noBreak
    e^5[ d e \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g a b c] |  % 17
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 98.71) (alignment-distances . (10.50)))
    d^5[ c d \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f g a b] |  % 18
  \noBreak
    c^5[ b c \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e f g a] |  % 19
  \noBreak
    \stemUp b_5[ a b \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d e f g] |  % 20
  \noBreak
    a_5[ g a \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c d e f] |  % 21
  \noBreak
    g_5[ f g \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b c d e] |  % 22
  \noBreak
    f_5[ e f \set stemRightBeamCount = 1 c \change Staff = "lower" \set stemLeftBeamCount = 1 a b c d] |  % 23
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 125.81) (alignment-distances . (11.63)))
    e^5[ d e \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g a b c] |  % 24
  \noBreak
    d^5[ c d \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f g a b] |  % 25
  \noBreak
    c^5[ b c \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e f g a] |  % 26
  \noBreak
    b^5[ a b \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d e f g] |  % 27
  \noBreak
    a^5[ g a \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c d e f] |  % 28
  }
  \noBreak
  c2 |  % 29
  \bar "|."
}

leftIV = \relative c, {
  \repeat volta 2 {
    \stemDown c16_5_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-3.4 . -1.6) \fontsize #-3 "(1)"[ d_4 c_5 \set stemRightBeamCount = 1 e_3 \set stemLeftBeamCount = 1 a_1 g f e] |  % 1
    d_5[ e_4 d_5 \set stemRightBeamCount = 1 f_3 \set stemLeftBeamCount = 1 b_1 a g f] |  % 2
    e_5[ f e \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 c b a g] |  % 3
    f_5[ g f \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 d c b a] |  % 4
    g_5[ a g \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 e d c b] |  % 5
    a-\tweak extra-offset #'(-1.8 . 4.2) _5[ b a \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 f e d c] |  % 6
    b^5[ c b \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 g f e d] |  % 7
    c^5[ d c \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 a g f e] |  % 8
    d^5[ e d \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 b a g f] |  % 9
    e^5[ f e \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 c b a g] |  % 10
    f^5[ g f \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 d c b a] |  % 11
    g^5[ a g \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 e d c b] |  % 12
    a^5[ b a \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 f e d c] |  % 13
    b^5[ c b \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 g f e d] |  % 14
    g^1[ f^2 g^1 \set stemRightBeamCount = 1 d^3 \set stemLeftBeamCount = 1 b^5 c d e] |  % 15
    f^1[ e^2 f^1 \set stemRightBeamCount = 1 c^3 \set stemLeftBeamCount = 1 a^5 b c d] |  % 16
    e^1[ d e \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g a b c] |  % 17
    d^1[ c d \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f g a b] |  % 18
    c^1[ b c \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e f g a] |  % 19
    b^1[ a b \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d e f g] |  % 20
    a^1[ g a \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c d e f] |  % 21
    g^1[ f g \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b c d e] |  % 22
    f^1[ e f \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a b c d] |  % 23
    e_1[ d e \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g a b c] |  % 24
    d_1[ c d \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f g a b] |  % 25
    c_1[ b c \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e f g a] |  % 26
    b_1[ a b \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d e f g] |  % 27
    a_1[ g a \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c d e f] |  % 28
  }
  c2 |  % 29
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "4."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 2/4
        \rightIV
      }
      \new Voice { s2*14 s2^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-2.6 . 4.3) \fontsize #-3 "(1)" }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 2/4
      \leftIV
    }
  >>
  \layout {
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak
\euterpes-space "1.6"

% ----- No. 5 -----
\markup \fill-line { \bold \line { "Nº" "5." } }
\noPageBreak
\euterpes-space "1.2"
\markup \line { \hspace #3 \override #'(line-width . 108.6) \justify-line { "(1-2-3-4-5)" "We" "repeat," "that" "the" "fingers" "should" "be" "lifted" "high," "and" "with" "precision," "until" "this" "entire" "vol-" } }
\noPageBreak
\markup \line { \line { "ume" "is" "mastered." } }
\noPageBreak

rightV = \relative c {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 12.85) (alignment-distances . (11.67)))
  \repeat volta 2 {
    \change Staff = "lower" \stemUp c16^1^\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(-2.2 . 2.3) \fontsize #-3 "(1)"[ a'^5 g^4 \set stemRightBeamCount = 1 a^5 \set stemLeftBeamCount = 1 f^3 g^4 e^2 f^3] |  % 1
  \noBreak
    d^1[ b'^5 a^4 \set stemRightBeamCount = 1 b^5 \set stemLeftBeamCount = 1 g^3 a^4 f^2 g^3] |  % 2
  \noBreak
    e^1[ c' b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a b g a] |  % 3
  \noBreak
    f^1[ d' c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b c a b] |  % 4
  \noBreak
    g^1[ e' d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c d b c] |  % 5
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 42.64) (alignment-distances . (11.41)))
    a^1[ \change Staff = "upper" f' e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d e c d] |  % 6
  \noBreak
    b_1[ g' f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e f d e] |  % 7
  \noBreak
    c_1[ a' g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f g e f] |  % 8
  \noBreak
    d_1[ b' a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g a f g] |  % 9
  \noBreak
    e_1[ c' b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a b g a] |  % 10
  \noBreak
    f_1[ d' c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b c a b] |  % 11
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 70.17) (alignment-distances . (12.48)))
    \stemDown g^1[ e' d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c d b c] |  % 12
  \noBreak
    a^1[ f' e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d e c d] |  % 13
  \noBreak
    b^1[ g' f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e f d e] |  % 14
  \bar "||"
  \noBreak
    c^1[ d^2 c^1 \set stemRightBeamCount = 1 e^3 \set stemLeftBeamCount = 1 d^2 f^4 e^3 g^5] |  % 15
  \noBreak
    b,^1[ c^2 b^1 \set stemRightBeamCount = 1 d^3 \set stemLeftBeamCount = 1 c^2 e^4 d^3 f^5] |  % 16
  \noBreak
    a,^1[ b a \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b d c e] |  % 17
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 98.98) (alignment-distances . (10.44)))
    \stemUp g,_1[ a g \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a c b d] |  % 18
  \noBreak
    f,_1[ g f \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g b a c] |  % 19
  \noBreak
    e,_1[ f e \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f a g b] |  % 20
  \noBreak
    d,_1[ e d \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e g f a] |  % 21
  \noBreak
    c,_1[ d c \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d f e g] |  % 22
  \noBreak
    b,_1[ c b \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c e d f] |  % 23
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 125.92) (alignment-distances . (11.43)))
    \change Staff = "lower" a,^1[ b a \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b d c e] |  % 24
  \noBreak
    g,^1[ a g \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a c b d] |  % 25
  \noBreak
    f,^1[ g f \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g b a c] |  % 26
  \noBreak
    e,^1[ f e \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f a g b] |  % 27
  \noBreak
    d,^1[ e d \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e g f a] |  % 28
  }
  \noBreak
  c,2 |  % 29
  \bar "|."
}

leftV = \relative c, {
  \repeat volta 2 {
    \stemDown c16_5[ a'_1 g_2 \set stemRightBeamCount = 1 a_1 \set stemLeftBeamCount = 1 f_3 g_2 e_4 f_3] |  % 1
    d_5[ b'_1 a_2 \set stemRightBeamCount = 1 b_1 \set stemLeftBeamCount = 1 g_3 a_2 f_4 g_3] |  % 2
    e_5[ c' b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a b g a] |  % 3
    f_5[ d' c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b c a b] |  % 4
    g_5[ e' d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c d b c] |  % 5
    a_5[ f' e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d e c d] |  % 6
    b^5[ g' f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e f d e] |  % 7
    c^5[ a' g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f g e f] |  % 8
    d^5[ b' a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g a f g] |  % 9
    e^5[ c' b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a b g a] |  % 10
    f^5[ d' c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b c a b] |  % 11
    g^5[ e' d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c d b c] |  % 12
    a^5[ f' e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d e c d] |  % 13
    b^5[ g' f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e f d e] |  % 14
    c^5[ d^4 c^5 \set stemRightBeamCount = 1 e^3 \set stemLeftBeamCount = 1 d^4 f^2 e^3 g^1] |  % 15
    b,^5[ c^4 b^5 \set stemRightBeamCount = 1 d^3 \set stemLeftBeamCount = 1 c^4 e^2 d^3 f^1] |  % 16
    a,^5[ b a \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b d c e] |  % 17
    g,^5[ a g \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a c b d] |  % 18
    f,^5[ g f \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g b a c] |  % 19
    e,^5[ f e \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f a g b] |  % 20
    d,^5[ e d \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e g f a] |  % 21
    c,^5[ d c \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d f e g] |  % 22
    b,^5[ c b \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c e d f] |  % 23
    a,_5[ b a \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b d c e] |  % 24
    g,_5[ a g \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a c b d] |  % 25
    f,_5[ g f \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g b a c] |  % 26
    e,_5[ f e \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f a g b] |  % 27
    d,_5[ e d \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e g f a] |  % 28
  }
  c,2 |  % 29
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "5."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 2/4
        \rightV
      }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 2/4
      \leftV
    }
  >>
  \layout {
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}
\noPageBreak
\euterpes-space "-2.2"
\markup \line { \hspace #3 \fontsize #-1 \line { "(1)" "Preparation" "for" "the" "trill" "with" "the" \concat { "4" \raise #0.7 \fontsize #-4 \underline "th" } "and" \concat { "5" \raise #0.7 \fontsize #-4 \underline "th" } "fingers" "of" "the" "right" "hand." } }

\pageBreak
\euterpes-space "2.4"

% ----- No. 6 -----
\markup \fill-line { \bold \line { "Nº" "6." } }
\noPageBreak
\euterpes-space "0.6"
\markup \line { \hspace #3 \override #'(line-width . 108.6) \justify-line { "(5)" "To" "obtain" "the" "good" "results" "which" "we" "promise" "those" "who" "study" "this" "work," "it" "is" "indispensable" "to" "play" } }
\noPageBreak
\markup \line { \line { "daily," "at" "least" "once," "the" "exercises" "already" "learned." } }
\noPageBreak

rightVI = \relative c {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 13.08) (alignment-distances . (11.61)))
  \repeat volta 2 {
    \change Staff = "lower" \stemUp c16^1[ a'^5 g^4 \set stemRightBeamCount = 1 a^5 \set stemLeftBeamCount = 1 f^3 a^5 e^2 a^5] |  % 1
  \noBreak
    d,^1[ b'^5 a^4 \set stemRightBeamCount = 1 b^5 \set stemLeftBeamCount = 1 g^3 b^5 f^2 b^5] |  % 2
  \noBreak
    e,^1[ c' b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a c g c] |  % 3
  \noBreak
    f,^1[ d' c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b d a d] |  % 4
  \noBreak
    g,^1[ \change Staff = "upper" e' d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c e b e] |  % 5
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 42.89) (alignment-distances . (11.27)))
    \change Staff = "lower" a,^1[ \change Staff = "upper" f' e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d f c f] |  % 6
  \noBreak
    b,_1[ g' f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e g d g] |  % 7
  \noBreak
    c,_1[ a' g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f a e a] |  % 8
  \noBreak
    d,_1[ b' a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g b f b] |  % 9
  \noBreak
    e,_1[ c' b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a c g c] |  % 10
  \noBreak
    f,_1[ d' c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b d a d] |  % 11
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 70.23) (alignment-distances . (12.54)))
    \stemDown g,^1[ e' d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c e b e] |  % 12
  \noBreak
    a,^1[ f' e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d f c f] |  % 13
  \noBreak
    b,^1[ g' f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e g d c] |  % 14
  \bar "||"
  \noBreak
    g'^5[ b,^1 c^2 \set stemRightBeamCount = 1 b^1 \set stemLeftBeamCount = 1 d^3 b^1 e^4 b^1] |  % 15
  \noBreak
    f'^5[ a,^1 b^2 \set stemRightBeamCount = 1 a^1 \set stemLeftBeamCount = 1 c^3 a^1 d^4 a^1] |  % 16
  \noBreak
    e'^5[ g,^1 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b g c g] |  % 17
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 98.94) (alignment-distances . (11.10)))
    \stemUp d'[ f,_1 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a f b f] |  % 18
  \noBreak
    c'[ e,_1 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 g e a e] |  % 19
  \noBreak
    b'[ d,_1 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f d g d] |  % 20
  \noBreak
    a'[ c,_1 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e c f c] |  % 21
  \noBreak
    g'[ b,_1 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d b e b] |  % 22
  \noBreak
    f'[ \change Staff = "lower" a,-\tweak extra-offset #'(0 . -9.3) ^1 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c a d a] |  % 23
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 126.29) (alignment-distances . (11.87)))
    \change Staff = "upper" e'[ \change Staff = "lower" g,-\tweak extra-offset #'(0 . -9.5) ^1 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b g c g] |  % 24
  \noBreak
    d'[ f,^1 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a f b f] |  % 25
  \noBreak
    c'[ e,^1 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 g e a e] |  % 26
  \noBreak
    b'[ d,^1 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f d g d] |  % 27
  \noBreak
    a'[ c,^1 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e c f e] |  % 28
  }
  \noBreak
  c2 |  % 29
  \bar "|."
}

leftVI = \relative c, {
  \repeat volta 2 {
    \stemDown c16_5[ a'_1 g_2 \set stemRightBeamCount = 1 a_1 \set stemLeftBeamCount = 1 f_3 a_1 e_4 a_1] |  % 1
    d,_5[ b'_1 a_2 \set stemRightBeamCount = 1 b_1 \set stemLeftBeamCount = 1 g_3 b_1 f_4 b_1] |  % 2
    e,_5[ c' b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a c g c] |  % 3
    f,_5[ d' c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b d a d] |  % 4
    g,_5[ e' d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c e b e] |  % 5
    a,_5[ f' e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d f c f] |  % 6
    b,^5[ g' f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e g d g] |  % 7
    c,^5[ a' g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f a e a] |  % 8
    d,^5[ b' a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g b f b] |  % 9
    e,^5[ c' b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a c g c] |  % 10
    f,^5[ d' c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b d a d] |  % 11
    g,^5[ e' d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c e b e] |  % 12
    a,^5[ f' e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d f c f] |  % 13
    b,^5[ g' f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e g d c] |  % 14
    g'^1[ b,^5 c^4 \set stemRightBeamCount = 1 b^5 \set stemLeftBeamCount = 1 d^3 b^5 e^2 b^5] |  % 15
    f'^1[ a,^5 b^4 \set stemRightBeamCount = 1 a^5 \set stemLeftBeamCount = 1 c^3 a^5 d^2 a^5] |  % 16
    e'^1[ g,^5 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b g c g] |  % 17
    d'[ f,^5 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a f b f] |  % 18
    c'[ e,^5 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 g e a e] |  % 19
    b'[ d,^5 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f d g d] |  % 20
    a'[ c,^5 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e c f c] |  % 21
    g'[ b,^5 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d b e b] |  % 22
    f'[ a,_5 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c a d a] |  % 23
    e'[ g,_5 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b g c g] |  % 24
    d'[ f,_5 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a f b f] |  % 25
    c'[ e,_5 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 g e a e] |  % 26
    b'[ d,_5 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f d g d] |  % 27
    a'[ c,_5 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e c f e] |  % 28
  }
  c2 |  % 29
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "6."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 2/4
        \rightVI
      }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 2/4
      \leftVI
    }
  >>
  \layout {
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak
\euterpes-space "2.9"

% ----- No. 7 -----
\markup \fill-line { \bold \line { "Nº" "7." } }
\noPageBreak
\euterpes-space "1.4"
\markup \line { \hspace #3 \line { "(3-4-5)" "Exercise" "of" "the" "greatest" "importance" "for" "the" \concat { "3" \raise #0.7 \fontsize #-4 \underline "rd" "," } \concat { "4" \raise #0.7 \fontsize #-4 \underline "th" } "and" \concat { "5" \raise #0.7 \fontsize #-4 \underline "th" } "fingers." } }
\noPageBreak

rightVII = \relative c {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 12.67) (alignment-distances . (11.46)))
  \repeat volta 2 {
    \change Staff = "lower" \stemUp c16^1[ e^3 d^2 \set stemRightBeamCount = 1 f^4 \set stemLeftBeamCount = 1 e^3 g^5 f^4 e^3] |  % 1
  \noBreak
    d^1[ f^3 e^2 \set stemRightBeamCount = 1 g^4 \set stemLeftBeamCount = 1 f^3 a^5 g^4 f^3] |  % 2
  \noBreak
    e^1[ g f \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g b a^4 g] |  % 3
  \noBreak
    f^1[ a g \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a c b^4 a] |  % 4
  \noBreak
    g^1[ b a \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b d c^4 b] |  % 5
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 42.47) (alignment-distances . (11.76)))
    a^1[ c b \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c e d^4 c] |  % 6
  \noBreak
    b^1[ \change Staff = "upper" d c \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d f e^4 d] |  % 7
  \noBreak
    c_1[ e d \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e g f_4 e_3] |  % 8
  \noBreak
    d_1[ f e \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f a g_4 f_3] |  % 9
  \noBreak
    e_1[ g f \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g b a_4 g] |  % 10
  \noBreak
    f_1[ a g \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a c b_4 a] |  % 11
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 71.02) (alignment-distances . (12.37)))
    \stemDown g^1[ b a \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b d c^4 b] |  % 12
  \noBreak
    a^1[ c b \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c e d^4 c] |  % 13
  \noBreak
    b^1[ d c \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d f e^3 d] |  % 14
  \bar "||"
  \noBreak
    g^5[ e^3 f^4 \set stemRightBeamCount = 1 d^2 \set stemLeftBeamCount = 1 e^3 c^1 d^3 e^4] |  % 15
  \noBreak
    f^5[ d e \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d b c^3 d] |  % 16
  \noBreak
    e^5[ c d \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c a b^3 c] |  % 17
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 99.59) (alignment-distances . (11.52)))
    \stemUp d_5[ b c \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b g a_3 b] |  % 18
  \noBreak
    c_5[ a b \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a f g_3 a] |  % 19
  \noBreak
    b_5[ g a \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g e f_3 g] |  % 20
  \noBreak
    a_5[ f g \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f d e_3 f] |  % 21
  \noBreak
    g_5[ e f \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e c d_3 e] |  % 22
  \noBreak
    f_5[ d e \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d b c_3 d] |  % 23
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 127.23) (alignment-distances . (11.71)))
    e^5[ c d \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c \change Staff = "lower" a b^3 c] |  % 24
  \noBreak
    d^5[ b c \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b g a^3 b] |  % 25
  \noBreak
    c^5[ a b \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a f g^3 a] |  % 26
  \noBreak
    b^5[ g a \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g e f^3 g] |  % 27
  \noBreak
    a^5[ f g \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f d e^3 f] |  % 28
  }
  \noBreak
  c2 |  % 29
  \bar "|."
}

leftVII = \relative c, {
  \repeat volta 2 {
    \stemDown c16_5[ e_3 d_4 \set stemRightBeamCount = 1 f_2 \set stemLeftBeamCount = 1 e_3 g_1 f_3 e_4] |  % 1
    d_5[ f_3 e_4 \set stemRightBeamCount = 1 g_2 \set stemLeftBeamCount = 1 f_3 a_1 g_3 f_4] |  % 2
    e_5[ g f \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g b a_3 g] |  % 3
    f_5[ a g \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a c b_3 a] |  % 4
    g_5[ b a \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b d c_3 b] |  % 5
    a_5[ c b \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c e d_3 c] |  % 6
    b_5[ d c \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d f e_3 d] |  % 7
    c^5[ e d \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e g f^3 e^4] |  % 8
    d^5[ f e \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f a g^3 f^4] |  % 9
    e^5[ g f \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g b a^3 g] |  % 10
    f^5[ a g \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a c b^3 a] |  % 11
    g^5[ b a \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b d c^3 b] |  % 12
    a^5[ c b \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c e d^3 c] |  % 13
    b^5[ d c \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d f e^3 d] |  % 14
    g^1[ e^3 f^2 \set stemRightBeamCount = 1 d^4 \set stemLeftBeamCount = 1 e^3 c^5 d^4 e^3] |  % 15
    f^1[ d e \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d b^5 c^4 d] |  % 16
    e^1[ c d \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c a b c] |  % 17
    d^1[ b c \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b g a b] |  % 18
    c^1[ a b \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a f g a] |  % 19
    b^1[ g a \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g e f g] |  % 20
    a^1[ f g \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f d e f] |  % 21
    g^1[ e f \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e c d e] |  % 22
    f^1[ d e \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d b c d] |  % 23
    e_1[ c d \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c a b c] |  % 24
    d_1[ b c \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b g a b] |  % 25
    c_1[ a b \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a f g a] |  % 26
    b_1[ g a \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g e f g] |  % 27
    a_1[ f g \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f d e_3 f] |  % 28
  }
  c2 |  % 29
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "7."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 2/4
        \rightVII
      }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 2/4
      \leftVII
    }
  >>
  \layout {
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak
\euterpes-space "4.3"

% ----- No. 8 -----
\markup \fill-line { \bold \line { "Nº" "8." } }
\noPageBreak
\markup \line { \line { "(1-2-3-4-5)" "Very" "important" "exercise" "for" "all" "five" "fingers." } }
\noPageBreak

rightVIII = \relative c {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 12.50) (alignment-distances . (12.45)))
  \repeat volta 2 {
    \change Staff = "lower" \stemUp c16^1[ e^2 g^4 \set stemRightBeamCount = 1 a^5 \set stemLeftBeamCount = 1 f^3 g^4 e^2 f^3] |  % 1
  \noBreak
    d^1[ f^2 a^4 \set stemRightBeamCount = 1 b^5 \set stemLeftBeamCount = 1 g^3 a f g] |  % 2
  \noBreak
    e^1[ g^2 b^4 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a b g a] |  % 3
  \noBreak
    f^1[ a^2 c^4 \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b c a b] |  % 4
  \noBreak
    g^1[ b^2 d^4 \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c d b c] |  % 5
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 43.21) (alignment-distances . (11.15)))
    a^1[ c^2 \change Staff = "upper" e^4 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d e c d] |  % 6
  \noBreak
    b^1[ d^2 f^4 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e f d e] |  % 7
  \noBreak
    c_1[ e_2 g_4 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f g e f] |  % 8
  \noBreak
    d_1[ f_2 a_4 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g a f g] |  % 9
  \noBreak
    e_1[ g_2 b_4 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a b g a] |  % 10
  \noBreak
    f_1[ a c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b c a b] |  % 11
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 71.29) (alignment-distances . (12.43)))
    \stemDown g^1[ b d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c d b c] |  % 12
  \noBreak
    a^1[ c e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d e c d] |  % 13: most of the notehead did not print, read from the scan by eye
  \noBreak
    b^1[ d f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e f d e] |  % 14
  \bar "||"
  \noBreak
    g^5[ e^4 c^2 \set stemRightBeamCount = 1 b^1 \set stemLeftBeamCount = 1 d^3 c^2 e^4 d^3] |  % 15
  \noBreak
    f^5[ d^4 b^2 \set stemRightBeamCount = 1 a^1 \set stemLeftBeamCount = 1 c^3 b^2 d^4 c^3] |  % 16
  \noBreak
    e^5[ c^4 a^2 \set stemRightBeamCount = 1 g^1 \set stemLeftBeamCount = 1 b a c b] |  % 17
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 100.00) (alignment-distances . (11.55)))
    \stemUp d_5[ b_4 g_2 \set stemRightBeamCount = 1 f_1 \set stemLeftBeamCount = 1 a g b a] |  % 18
  \noBreak
    c_5[ a f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 g f a g] |  % 19
  \noBreak
    b_5[ g e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f e g f] |  % 20
  \noBreak
    a_5[ f d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e d f e] |  % 21
  \noBreak
    g_5[ e c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d c e d] |  % 22
  \noBreak
    f^5[ d \change Staff = "lower" b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c b d c] |  % 23
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 127.81) (alignment-distances . (12.32)))
    e^5[ c a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b a c b] |  % 24
  \noBreak
    d^5[ b g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a g b a] |  % 25
  \noBreak
    c^5[ a f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 g f a g] |  % 26
  \noBreak
    b^5[ g e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f e g f] |  % 27
  \noBreak
    a^5[ f d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e d f e] |  % 28
  }
  \noBreak
  c2 |  % 29
  \bar "|."
}

leftVIII = \relative c, {
  \repeat volta 2 {
    \stemDown c16_5[ e_4 g_2 \set stemRightBeamCount = 1 a_1 \set stemLeftBeamCount = 1 f_3 g_2 e_4 f_3] |  % 1
    d_5[ f_4 a_2 \set stemRightBeamCount = 1 b_1 \set stemLeftBeamCount = 1 g_3 a f g] |  % 2
    e_5[ g_4 b_2 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a b g a] |  % 3
    f_5[ a_4 c_2 \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b c a b] |  % 4
    g_5[ b_4 d_2 \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c d b c] |  % 5
    a_5[ c_4 e_2 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d e c d] |  % 6
    b_5[ d_4 f_2 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e f d e] |  % 7
    c^5[ e^4 g^2 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f g e f] |  % 8
    d^5[ f^4 a^2 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g a f g] |  % 9
    e^5[ g^4 b^2 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a b g a] |  % 10
    f^5[ a c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b c a b] |  % 11
    g^5[ b d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c d b c] |  % 12
    a^5[ c e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d e c d] |  % 13
    b^5[ d f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e f d e] |  % 14
    g^1[ e^2 c^4 \set stemRightBeamCount = 1 b^5 \set stemLeftBeamCount = 1 d^3 c^4 e^2 d^3] |  % 15
    f^1[ d^2 b^4 \set stemRightBeamCount = 1 a^5 \set stemLeftBeamCount = 1 c^3 b^4 d^2 c^3] |  % 16
    e^1[ c^2 a^4 \set stemRightBeamCount = 1 g^5 \set stemLeftBeamCount = 1 b a c b] |  % 17
    d^1[ b^2 g^4 \set stemRightBeamCount = 1 f^5 \set stemLeftBeamCount = 1 a g b a] |  % 18
    c^1[ a f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 g f a g] |  % 19
    b^1[ g e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f e g f] |  % 20
    a^1[ f d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e d f e] |  % 21
    g^1[ e c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d c e d] |  % 22
    f_1[ d b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c b d c] |  % 23
    e_1[ c a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b a c b] |  % 24
    d_1[ b g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a g b a] |  % 25
    c_1[ a f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 g f a g] |  % 26
    b_1[ g e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f e g f] |  % 27
    a[ f d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e d f e] |  % 28
  }
  c2 |  % 29
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "8."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 2/4
        \rightVIII
      }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 2/4
      \leftVIII
    }
  >>
  \layout {
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak
\euterpes-space "1.9"

% ----- No. 9 -----
\markup \fill-line { \bold \line { "Nº" "9." } }
\noPageBreak
\euterpes-space "1.1"
\markup \line { \hspace #3 \line { "Extension" "of" "the" \concat { "4" \raise #0.7 \fontsize #-4 \underline "th" } "and" \concat { "5" \raise #0.7 \fontsize #-4 \underline "th" "," } "and" "general" "finger-exercise." } }
\noPageBreak

rightIX = \relative c {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 11.24) (alignment-distances . (12.45)))
  \repeat volta 2 {
    \change Staff = "lower" \stemUp c16^1[ e^2 f^3 \set stemRightBeamCount = 1 e^2 \set stemLeftBeamCount = 1 g^4 f^3 a^5 g^4] |  % 1
  \noBreak
    d^1[ f^2 g^3 \set stemRightBeamCount = 1 f^2 \set stemLeftBeamCount = 1 a^4 g^3 b^5 a^4] |  % 2
  \noBreak
    e^1[ g^2 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b a c b] |  % 3
  \noBreak
    f^1[ a^2 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c b d c] |  % 4
  \noBreak
    g^1[ b^2 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d c e d] |  % 5
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 42.05) (alignment-distances . (11.20)))
    a^1[ c^2 d \set stemRightBeamCount = 1 c \change Staff = "upper" \set stemLeftBeamCount = 1 e d f e] |  % 6
  \noBreak
    b_1[ d_2 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f e g f] |  % 7
  \noBreak
    c_1[ e_2 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 g f a g] |  % 8
  \noBreak
    d_1[ f_2 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a g b a] |  % 9
  \noBreak
    e_1[ g_2 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b a c b] |  % 10
  \noBreak
    f_1[ a_2 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c b d c] |  % 11
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 70.28) (alignment-distances . (12.65)))
    \stemDown g^1[ b^2 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d c e d] |  % 12
  \noBreak
    a^1[ c^2 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e d f e] |  % 13
  \noBreak
    b^1[ d^2 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f e g f] |  % 14
  \bar "||"
  \noBreak
    g^5[ e^4 d^3 \set stemRightBeamCount = 1 e^4 \set stemLeftBeamCount = 1 c^2 d^3 b^1 c^2] |  % 15
  \noBreak
    f^5[ d^4 c^3 \set stemRightBeamCount = 1 d^4 \set stemLeftBeamCount = 1 b^2 c^3 a^1 b^2] |  % 16
  \noBreak
    e^5[ c^4 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a b g a] |  % 17
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 99.07) (alignment-distances . (11.60)))
    \stemUp d_5[ b_4 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g a f g] |  % 18
  \noBreak
    c_5[ a_4 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f g e f] |  % 19
  \noBreak
    b_5[ g_4 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e f d e] |  % 20
  \noBreak
    a_5[ f_4 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d e c d] |  % 21
  \noBreak
    g_5[ e_4 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c d b c] |  % 22
  \noBreak
    f_5[ d_4 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b c a b] |  % 23
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 126.95) (alignment-distances . (12.21)))
    e_5[ c_4 b \set stemRightBeamCount = 1 c \change Staff = "lower" \set stemLeftBeamCount = 1 a b g a] |  % 24
  \noBreak
    d^5[ b^4 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g a f g] |  % 25
  \noBreak
    c^5[ a^4 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f g e f] |  % 26
  \noBreak
    b^5[ g^4 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e f d e] |  % 27
  \noBreak
    a^5[ f^4 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d e d e] |  % 28
  }
  \noBreak
  c2 |  % 29
  \bar "|."
}

leftIX = \relative c, {
  \repeat volta 2 {
    \stemDown c16_5[ e_4 f_3 \set stemRightBeamCount = 1 e_4 \set stemLeftBeamCount = 1 g_2 f_3 a_1 g_2] |  % 1
    d_5[ f_4 g_3 \set stemRightBeamCount = 1 f_4 \set stemLeftBeamCount = 1 a_2 g_3 b_1 a_2] |  % 2
    e_5[ g_4 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b a c b] |  % 3
    f_5[ a_4 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c b d c] |  % 4
    g_5[ b_4 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d c e d] |  % 5
    a_5[ c_4 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e d f e] |  % 6
    b^5[ d^4 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f e g f] |  % 7
    c^5[ e^4 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 g f a g] |  % 8
    d^5[ f^4 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a g b a] |  % 9
    e^5[ g^4 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b a c b] |  % 10
    f^5[ a^4 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c b d c] |  % 11
    g^5[ b^4 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d c e d] |  % 12
    a^5[ c^4 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e d f e] |  % 13
    b^5[ d^4 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f e g f] |  % 14
    g^1[ e^2 d^3 \set stemRightBeamCount = 1 e^2 \set stemLeftBeamCount = 1 c^4 d^3 b^5 c^4] |  % 15
    f^1[ d^2 c^3 \set stemRightBeamCount = 1 d^2 \set stemLeftBeamCount = 1 b^4 c^3 a^5 b^4] |  % 16
    e^1[ c^2 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a b g a] |  % 17
    d^1[ b^2 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g a f g] |  % 18
    c^1[ a^2 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f g e f] |  % 19
    b^1[ g^2 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e f d e] |  % 20
    a^1[ f^2 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d e c d] |  % 21
    g^1[ e^2 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c d b c] |  % 22
    \stemUp f_1[ d_2 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b c a b] |  % 23
    \stemDown e_1[ c_2 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a b g a] |  % 24
    d_1[ b_2 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g a f g] |  % 25
    c_1[ a_2 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f g e f] |  % 26
    b_1[ g_2 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e f d e] |  % 27
    a_1[ f_2 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d e d e] |  % 28
  }
  c2 |  % 29
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "9."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 2/4
        \rightIX
      }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 2/4
      \leftIX
    }
  >>
  \layout {
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak
\euterpes-space "2.7"

% ----- No. 10 -----
\markup \fill-line { \bold \line { "Nº" "10." } }
\noPageBreak
\euterpes-space "1.0"
\markup \line { \hspace #3 \override #'(line-width . 106.0) \justify-line { "(3-4)" "Preparation" "for" "the" "trill," "for" "the" \concat { "3" \raise #0.7 \fontsize #-4 \underline "rd" } "and" \concat { "4" \raise #0.7 \fontsize #-4 \underline "th" } "fingers" "of" "the" "left" "hand" "in" "ascending" "(1);" "and" "for" "the" } }
\noPageBreak
\markup \line { \line { \concat { "3" \raise #0.7 \fontsize #-4 \underline "rd" } "and" \concat { "4" \raise #0.7 \fontsize #-4 \underline "th" } "of" "the" "right," "descending" "(2)." } }
\noPageBreak

rightX = \relative c {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 12.83) (alignment-distances . (12.47)))
  \repeat volta 2 {
    \change Staff = "lower" \stemUp c16^1[ a'^5 g^4 \set stemRightBeamCount = 1 f^3 \set stemLeftBeamCount = 1 e^2 f^3 e^2 f^3] |  % 1
  \noBreak
    d^1[ b'^5 a^4 \set stemRightBeamCount = 1 g^3 \set stemLeftBeamCount = 1 f^2 g^3 f^2 g^3] |  % 2
  \noBreak
    e^1[ c'^5 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a g a] |  % 3
  \noBreak
    f^1[ d'^5 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b a b] |  % 4
  \noBreak
    g^1[ e'^5 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c b c] |  % 5
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 43.35) (alignment-distances . (11.16)))
    a^1[ \change Staff = "upper" f'^5 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d c d] |  % 6
  \noBreak
    \change Staff = "lower" b^1[ \change Staff = "upper" g'^5 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e d e] |  % 7
  \noBreak
    c_1[ a'_5 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f e f] |  % 8
  \noBreak
    d_1[ b'_5 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g f g] |  % 9
  \noBreak
    e_1[ c'_5 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a g a] |  % 10
  \noBreak
    f_1[ d'_5 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b a b] |  % 11
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 71.58) (alignment-distances . (12.37)))
    \stemDown g^1[ e'^5 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c b c] |  % 12
  \noBreak
    a^1[ f'^5 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d c d] |  % 13
  \noBreak
    b^1[ g'^5 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e d e] |  % 14
  \bar "||"
  \noBreak
    g^5[ b,^1 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e^\markup \fontsize #-3 "(2)" d e d] |  % 15
  \noBreak
    f^5[ a,^1 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c d c] |  % 16
  \noBreak
    e^5[ g,^1 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b c b] |  % 17
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 100.02) (alignment-distances . (11.21)))
    \stemUp d_5[ f,_1 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a b a] |  % 18
  \noBreak
    c_5[ e,_1 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a g a g] |  % 19
  \noBreak
    b_5[ d,_1 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f g f] |  % 20
  \noBreak
    a_5[ c,_1 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e f e] |  % 21
  \noBreak
    g_5[ b,_1 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d e d] |  % 22
  \noBreak
    f^5[ \change Staff = "lower" a,^1 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c d c] |  % 23
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 127.39) (alignment-distances . (12.12)))
    \change Staff = "upper" e^5[ \change Staff = "lower" g,^1 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b c b] |  % 24
  \noBreak
    d^5[ f,^1 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a b a] |  % 25
  \noBreak
    c^5[ e,^1 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a g a g] |  % 26
  \noBreak
    b^5[ d,^1 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f g f] |  % 27
  \noBreak
    a^5[ c,^1 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e f e] |  % 28
  }
  \noBreak
  c2 |  % 29
  \bar "|."
}

leftX = \relative c, {
  \repeat volta 2 {
    \stemDown c16_5[ a'_1 g_2 \set stemRightBeamCount = 1 f_3_\markup \with-dimensions #'(0 . 0) #'(0 . 0) \translate #'(0.3 . -2.2) \fontsize #-4 "(1)" \set stemLeftBeamCount = 1 e_4 f_3 e_4 f_3] |  % 1
    d_5[ b'_1 a_2 \set stemRightBeamCount = 1 g_3 \set stemLeftBeamCount = 1 f_4 g_3 f_4 g_3] |  % 2
    e_5[ c'_1 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a g a] |  % 3
    f_5[ d'_1 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b a b] |  % 4
    g_5[ e'_1 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c b c] |  % 5
    a_5[ f'_1 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d c d] |  % 6
    b_5[ g'_1 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e d e] |  % 7
    c^5[ a'^1 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f e f] |  % 8
    d^5[ b'^1 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g f g] |  % 9
    e^5[ c'^1 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a g a] |  % 10
    f^5[ d'^1 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b a b] |  % 11
    g^5[ e'^1 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c b c] |  % 12
    a^5[ f'^1 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d c d] |  % 13
    b^5[ g'^1 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e d e] |  % 14
    g^1[ b,^5 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d e d] |  % 15
    f^1[ a,^5 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c d c] |  % 16
    e^1[ g,^5 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b c b] |  % 17
    d^1[ f,^5 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a b a] |  % 18
    c^1[ e,^5 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a g a g] |  % 19
    b^1[ d,^5 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f g f] |  % 20
    a^1[ c,^5 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e f e] |  % 21
    g^1[ b,^5 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d e d] |  % 22
    f_1[ a,_5 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c d c] |  % 23
    e_1[ g,_5 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b c b] |  % 24
    d_1[ f,_5 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a b a] |  % 25
    c_1[ e,_5 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a g a g] |  % 26
    b_1[ d,_5 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f g f] |  % 27
    a_1[ c,_5 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e f e] |  % 28
  }
  c2 |  % 29
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "10."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 2/4
        \rightX
      }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 2/4
      \leftX
    }
  >>
  \layout {
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak
\euterpes-space "2.2"

% ----- No. 11 -----
\markup \fill-line { \bold \line { "Nº" "11." } }
\noPageBreak
\euterpes-space "1.2"
\markup \line { \hspace #3 \line { "(3-4-5)" "Another" "preparation" "for" "the" "trill," "for" "the" \concat { "4" \raise #0.7 \fontsize #-4 \underline "th" } "and" \concat { "5" \raise #0.7 \fontsize #-4 \underline "th" } "fingers." } }
\noPageBreak

rightXI = \relative c {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 11.04) (alignment-distances . (12.71)))
  \change Staff = "lower" \stemUp c16^1[ e^2 a^5 \set stemRightBeamCount = 1 g^4 \set stemLeftBeamCount = 1 a^5 g^4 f^3 g^4] |  % 1
  \noBreak
  d^1[ f^2 b^5 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a g a] |  % 2
  \noBreak
  e^1[ g^2 c^5 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b a b] |  % 3
  \noBreak
  f^1[ a^2 d^5 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c b c] |  % 4
  \noBreak
  g^1[ b^2 \change Staff = "upper" e^5 \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d c d] |  % 5
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 41.82) (alignment-distances . (11.36)))
  \change Staff = "lower" a^1[ c^2 \change Staff = "upper" f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e d e] |  % 6
  \noBreak
  \change Staff = "lower" b^1[ \change Staff = "upper" d^2 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f e f] |  % 7
  \noBreak
  c_1[ e_2 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a g f g] |  % 8
  \noBreak
  d_1[ f_2 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a g a] |  % 9
  \noBreak
  e_1[ g_2 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b a b] |  % 10
  \noBreak
  f_1[ a_2 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c b c] |  % 11
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 70.35) (alignment-distances . (12.17)))
  \stemDown g^1[ b^2 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d c d] |  % 12
  \noBreak
  a^1[ c^2 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e d e] |  % 13
  \noBreak
  b^1[ d^2 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f e f] |  % 14
  \bar "||"
  \noBreak
  g^5[ d^2 b^1 \set stemRightBeamCount = 1 c^2 \set stemLeftBeamCount = 1 b^1 c^2 d^3 c^2] |  % 15
  \noBreak
  f^5[ c^2 a^1 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b c b] |  % 16
  \noBreak
  e^5[ b^2 g^1 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a b a] |  % 17
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 99.72) (alignment-distances . (11.05)))
  \stemUp d_5[ a_2 f_1 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g a g] |  % 18
  \noBreak
  c_5[ g_2 e_1 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f g f] |  % 19
  \noBreak
  b_5[ f_2 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e f e] |  % 20
  \noBreak
  a_5[ e_2 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d e d] |  % 21
  \noBreak
  g_5[ d_2 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c d c] |  % 22
  \noBreak
  f_5[ c_2 \change Staff = "lower" a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b c b] |  % 23
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 128.26) (alignment-distances . (11.96)))
  \change Staff = "upper" e^5[ \change Staff = "lower" b^2 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a b a] |  % 24
  \noBreak
  d^5[ a^2 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g a g] |  % 25
  \noBreak
  c^5[ g^2 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f g f] |  % 26
  \noBreak
  b^5[ f^2 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e f e] |  % 27
  \noBreak
  a^5[ e^2 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d e d] |  % 28
  \bar ":|."
  \noBreak
  c2 |  % 29
  \bar "|."
}

leftXI = \relative c, {
  \stemDown c16_5[ e_3 a_1 \set stemRightBeamCount = 1 g_2 \set stemLeftBeamCount = 1 a_1 g_2 f_3 g_2] |  % 1
  d_5[ f_3 b_1 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a g a] |  % 2
  e_5[ g_3 c_1 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b a b] |  % 3
  f_5[ a_3 d_1 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c b c] |  % 4
  g_5[ b_3 e_1 \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d c d] |  % 5
  a_5[ c_3 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e d e] |  % 6
  b_5[ d_3 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f e f] |  % 7
  c^5[ e^3 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a g f g] |  % 8
  d^5[ f^3 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a g a] |  % 9
  e^5[ g^3 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b a b] |  % 10
  f^5[ a^3 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c b c] |  % 11
  g^5[ b^3 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d c d] |  % 12
  a^5[ c^3 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e d e] |  % 13
  b^5[ d^3 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f e f] |  % 14
  g^1[ d^3 b^5 \set stemRightBeamCount = 1 c^4 \set stemLeftBeamCount = 1 b^5 c^4 d^3 c^4] |  % 15
  f^1[ c^3 a^5 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b c b] |  % 16
  e^1[ b^3 g^5 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a b a] |  % 17
  d^1[ a^3 f^5 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g a g] |  % 18
  c^1[ g^3 e^5 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f g f] |  % 19
  b^1[ f^3 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e f e] |  % 20
  a^1[ e^3 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d e d] |  % 21
  g_1[ d_3 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c d c] |  % 22
  f_1[ c_3 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b c b] |  % 23
  e_1[ b_3 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a b a] |  % 24
  d_1[ a_3 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g a g] |  % 25
  c_1[ g_3 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f g f] |  % 26
  b_1[ f_3 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e f e] |  % 27
  a_1[ e_3 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d e d] |  % 28
  c2 |  % 29
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "11."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 2/4
        \rightXI
      }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 2/4
      \leftXI
    }
  >>
  \layout {
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak
\euterpes-space "4.2"

% ----- No. 12 -----
\markup \fill-line { \bold \line { "Nº" "12." } }
\noPageBreak
\euterpes-space "0.5"
\markup \line { \line { "Extension" "of" "1-5," "and" "exercise" "for" "3-4-5." } }
\noPageBreak

rightXII = \relative c {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 12.78) (alignment-distances . (12.83)))
  \change Staff = "lower" \stemUp g'16^5[ c,^1 e^3 \set stemRightBeamCount = 1 d^2 \set stemLeftBeamCount = 1 c^1 d^2 e^3 c^1] |  % 1
  \noBreak
  b'^5[ d,^1 f^3 \set stemRightBeamCount = 1 e^2 \set stemLeftBeamCount = 1 d^1 e f d] |  % 2
  \noBreak
  c'^5[ e,^1 g^3 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f g e] |  % 3
  \noBreak
  d'^5[ f,^1 a^3 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g a f] |  % 4
  \noBreak
  e'^5[ g,^1 b^3 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a b g] |  % 5
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 44.14) (alignment-distances . (11.30)))
  \change Staff = "upper" f'^5[ \change Staff = "lower" a,^1 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b c a] |  % 6
  \noBreak
  \change Staff = "upper" g'_5[ b,_1 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c d b] |  % 7
  \noBreak
  a'_5[ c,_1 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d e c] |  % 8
  \noBreak
  b'_5[ d,_1 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e f d] |  % 9
  \noBreak
  c'_5[ e,_1 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f g e] |  % 10
  \noBreak
  d'_5[ f,_1 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g a f] |  % 11
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 72.44) (alignment-distances . (12.15)))
  \stemDown e'^5[ g,^1 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a b g] |  % 12
  \noBreak
  f'^5[ a,^1 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b c a] |  % 13
  \noBreak
  g'^5[ b,^1 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c d e] |  % 14
  \bar "||"
  \noBreak
  b^1[ g'^5 e^3 \set stemRightBeamCount = 1 f^4 \set stemLeftBeamCount = 1 g^5 f^4 e^3 g^5] |  % 15
  \noBreak
  a,^1[ f'^5 d^3 \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e d f] |  % 16
  \noBreak
  g,^1[ e'^5 c^3 \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d c e] |  % 17
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 101.78) (alignment-distances . (11.08)))
  \stemUp f,_1[ d'_5 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c b d] |  % 18
  \noBreak
  e,_1[ c'_5 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b a c] |  % 19
  \noBreak
  d,_1[ b'_5 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a g b] |  % 20
  \noBreak
  c,_1[ a'_5 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a g f a] |  % 21
  \noBreak
  b,_1[ g'_5 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f e g] |  % 22
  \noBreak
  a,_1[ f'_5 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e d f] |  % 23
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 130.02) (alignment-distances . (11.92)))
  \change Staff = "lower" g,^1[ \change Staff = "upper" e'^5 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d c e] |  % 24
  \noBreak
  \change Staff = "lower" f,^1[ d'^5 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c b d] |  % 25
  \noBreak
  e,^1[ c'^5 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b a c] |  % 26
  \noBreak
  d,^1[ b'^5 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a g b] |  % 27
  \noBreak
  c,^1[ a'^5 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a g f a] |  % 28
  \noBreak
  c,^1[ g'^5 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f e f] |  % 29
  \bar ":|."
  \noBreak
  c2 |  % 30
  \bar "|."
}

leftXII = \relative c, {
  \stemDown g'16_1[ c,_5 e_3 \set stemRightBeamCount = 1 d_4 \set stemLeftBeamCount = 1 c_5 d_4 e_3 c_5] |  % 1
  b'_1[ d,_5 f_3 \set stemRightBeamCount = 1 e_4 \set stemLeftBeamCount = 1 d_5 e f d] |  % 2
  c'_1[ e,_5 g_3 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f g e] |  % 3
  d'_1[ f,_5 a_3 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g a f] |  % 4
  e'_1[ g,_5 b_3 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a b g] |  % 5
  f'_1[ a,_5 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b c a] |  % 6
  g'^1[ b,^5 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c d b] |  % 7
  a'^1[ c,^5 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d e c] |  % 8
  b'^1[ d,^5 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e f d] |  % 9
  c'^1[ e,^5 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f g e] |  % 10
  d'^1[ f,^5 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g a f] |  % 11
  e'^1[ g,^5 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a b g] |  % 12
  f'^1[ a,^5 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b c a] |  % 13
  g'^1[ b,^5 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c d e] |  % 14
  b^5[ g'^1 e^3 \set stemRightBeamCount = 1 f^2 \set stemLeftBeamCount = 1 g^1 f^2 e^3 g^1] |  % 15
  a,^5[ f'^1 d^3 \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e d f] |  % 16
  g,^5[ e'^1 c^3 \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d c e] |  % 17
  f,^5[ d'^1 b^3 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c b d] |  % 18
  e,^5[ c'^1 a^3 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b a c] |  % 19
  d,^5[ b'^1 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a g b] |  % 20
  c,^5[ a'^1 f^3 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a g f a] |  % 21
  b,^5[ g'^1 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f e g] |  % 22
  a,^5[ f'^1 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e d f] |  % 23
  g,_5[ e'_1 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d c e] |  % 24
  f,_5[ d'_1 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c b d] |  % 25
  e,_5[ c'_1 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b a c] |  % 26
  d,_5[ b'_1 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a g b] |  % 27
  c,_5[ a'_1 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a g f a] |  % 28
  c,_5[ g'_1 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f e f] |  % 29
  c2 |  % 30
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "12."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 2/4
        \rightXII
      }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 2/4
      \leftXII
    }
  >>
  \layout {
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak

% ----- No. 13 -----

rightXIII = \relative c {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 10.48) (alignment-distances . (12.65)))
  \repeat volta 2 {
    \change Staff = "lower" \stemUp e16^3[ c^1 f^4 \set stemRightBeamCount = 1 d^2 \set stemLeftBeamCount = 1 g^5 e^3 f^4 g^5] |  % 1
  \noBreak
    f^3[ d^1 g^4 \set stemRightBeamCount = 1 e^2 \set stemLeftBeamCount = 1 a^5 f^3 g^4 a^5] |  % 2
  \noBreak
    g^3[ e^1 a^4 \set stemRightBeamCount = 1 f^2 \set stemLeftBeamCount = 1 b^5 g a b] |  % 3
  \noBreak
    a^3[ f^1 b \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 c a b c] |  % 4
  \noBreak
    b^3[ g^1 c \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 d b c d] |  % 5
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 42.25) (alignment-distances . (11.21)))
    c^3[ a^1 d \set stemRightBeamCount = 1 b \change Staff = "upper" \set stemLeftBeamCount = 1 e c d e] |  % 6
  \noBreak
    d_3[ b_1 e \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 f d e f] |  % 7
  \noBreak
    e_3[ c_1 f \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 g e f g] |  % 8
  \noBreak
    f_3[ d_1 g \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 a f g a] |  % 9
  \noBreak
    g_3[ e_1 a \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 b g a b] |  % 10
  \noBreak
    a_3[ f_1 b \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 c a b c] |  % 11
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 70.53) (alignment-distances . (12.07)))
    \stemDown b^3[ g^1 c \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 d b c d] |  % 12
  \noBreak
    c^3[ a^1 d \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 e c d e] |  % 13
  \noBreak
    d^3[ b^1 e \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 f d e f] |  % 14
  \bar "||"
  \noBreak
    e^3[ g^5 d^2 \set stemRightBeamCount = 1 f^4 \set stemLeftBeamCount = 1 e^3 c^1 d^3 e^4] |  % 15
  \noBreak
    d^3[ f^5 c^2 \set stemRightBeamCount = 1 e^4 \set stemLeftBeamCount = 1 d^3 b^1 c^3 d^4] |  % 16
  \noBreak
    c^3[ e^5 b \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c a^1 b^3 c^4] |  % 17
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 99.93) (alignment-distances . (11.15)))
    \stemUp b_3[ d_5 a \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b g_1 a_3 b_4] |  % 18
  \noBreak
    a_3[ c_5 g \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a f_1 g_3 a_4] |  % 19
  \noBreak
    g[ b f \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g e_1 f_3 g_4] |  % 20
  \noBreak
    f[ a e \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f d_1 e_3 f_4] |  % 21
  \noBreak
    e[ g d \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e c_1 d_3 e_4] |  % 22
  \noBreak
    d[ f c \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d b_1 c_3 d_4] |  % 23
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 128.18) (alignment-distances . (12.21)))
    c[ e b \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c \change Staff = "lower" a^1 b^3 c^4] |  % 24
  \noBreak
    b[ d a \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b g^1 a^3 b^4] |  % 25
  \noBreak
    a[ c g \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a f^1 g^3 a^4] |  % 26
  \noBreak
    g[ b f \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g e^1 f^3 g^4] |  % 27
  \noBreak
    f[ a e \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f d^1 e^3 f^4] |  % 28
  }
  \noBreak
  c2 |  % 29
  \bar "|."
}

leftXIII = \relative c, {
  \repeat volta 2 {
    \stemDown e16_3[ c_5 f_2 \set stemRightBeamCount = 1 d_4 \set stemLeftBeamCount = 1 g_1 e_3 f_2 g_1] |  % 1
    f_3[ d_5 g_2 \set stemRightBeamCount = 1 e_4 \set stemLeftBeamCount = 1 a_1 f_3 g_2 a_1] |  % 2
    g_3[ e_5 a_2 \set stemRightBeamCount = 1 f_4 \set stemLeftBeamCount = 1 b_1 g a b] |  % 3
    a_3[ f_5 b \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 c a b c] |  % 4
    b_3[ g_5 c \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 d b c d] |  % 5
    c_3[ a_5 d \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 e c d e] |  % 6
    d^3[ b^5 e \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 f d e f] |  % 7
    e^3[ c^5 f \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 g e f g] |  % 8
    f^3[ d^5 g \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 a f g a] |  % 9
    g^3[ e^5 a \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 b g a b] |  % 10
    a^3[ f^5 b \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 c a b c] |  % 11
    b^3[ g^5 c \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 d b c d] |  % 12
    c^3[ a^5 d \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 e c d e] |  % 13
    d^3[ b^5 e \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 f d e f] |  % 14
    e^3[ g^1 d^4 \set stemRightBeamCount = 1 f^2 \set stemLeftBeamCount = 1 e^3 c^5 d^3 e^2] |  % 15
    d^3[ f^1 c^4 \set stemRightBeamCount = 1 e^2 \set stemLeftBeamCount = 1 d^3 b^5 c^3 d^2] |  % 16
    c^3[ e^1 b \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c a^5 b^3 c^2] |  % 17
    b^3[ d^1 a \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b g^5 a^3 b^2] |  % 18
    a^3[ c^1 g \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a f^5 g^3 a^2] |  % 19
    g[ b f \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g e^5 f^3 g^2] |  % 20
    f[ a e \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f d^5 e^3 f^2] |  % 21
    e[ g d \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e c^5 d^3 e^2] |  % 22
    d[ f c \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d b^5 c^3 d^2] |  % 23
    c[ e b \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c a_5 b_3 c_2] |  % 24
    b[ d a \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b g_5 a_3 b_2] |  % 25
    a[ c g \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a f_5 g_3 a_2] |  % 26
    g[ b f \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g e_5 f_3 g_2] |  % 27
    f[ a e \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f d_5 e_3 f_2] |  % 28
  }
  c2 |  % 29
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "13."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 2/4
        \rightXIII
      }
      \new Voice { s2-\tweak extra-offset #'(-1.3 . 0) ^\markup \fontsize #-1 "(3-4-5)" }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 2/4
      \leftXIII
    }
  >>
  \layout {
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak
\euterpes-space "6.9"

% ----- No. 14 -----
\markup \line { \line { "(3-4)" "Another" "preparation" "for" "the" "trill," "for" "the" \concat { "3" \raise #0.7 \fontsize #-4 \underline "rd" } "and" \concat { "4" \raise #0.7 \fontsize #-4 \underline "th" } "fingers." } }
\noPageBreak

rightXIV = \relative c {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 12.24) (alignment-distances . (12.69)))
  \repeat volta 2 {
    \change Staff = "lower" \stemUp c16^1[ d^2 f^4 \set stemRightBeamCount = 1 e^3 \set stemLeftBeamCount = 1 f^4 e^3 g^5 f^4] |  % 1
  \noBreak
    d^1[ e^2 g^4 \set stemRightBeamCount = 1 f^3 \set stemLeftBeamCount = 1 g^4 f^3 a^5 g^4] |  % 2
  \noBreak
    e^1[ f^2 a^4 \set stemRightBeamCount = 1 g^3 \set stemLeftBeamCount = 1 a g b^5 a^4] |  % 3
  \noBreak
    f^1[ g b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a c^5 b^4] |  % 4
  \noBreak
    g^1[ a c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b d^5 c^4] |  % 5
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 43.62) (alignment-distances . (11.19)))
    a^1[ b d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c e^5 d^4] |  % 6
  \noBreak
    b^1[ c \change Staff = "upper" e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d f^5 e^4] |  % 7
  \noBreak
    c_1[ d f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e g_5 f_4] |  % 8
  \noBreak
    d_1[ e g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f a_5 g_4] |  % 9
  \noBreak
    e_1[ f a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a g b_5 a_4] |  % 10
  \noBreak
    f_1[ g b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a c_5 b_4] |  % 11
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 71.55) (alignment-distances . (12.07)))
    \stemDown g^1[ a c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b d^5 c^4] |  % 12
  \noBreak
    a^1[ b d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c e^5 d^4] |  % 13
  \noBreak
    b^1[ c e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d f^5 e^3] |  % 14
  \bar "||"
  \noBreak
    g^5[ f^4 d^2 \set stemRightBeamCount = 1 e^3 \set stemLeftBeamCount = 1 d^2 e^3 c^1 d^3] |  % 15
  \noBreak
    f^5[ e^4 c^2 \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d b^1 c^3] |  % 16
  \noBreak
    e^5[ d b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c a^1 b^3] |  % 17
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 100.40) (alignment-distances . (11.05)))
    \stemUp d_5[ c a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b g_1 a_3] |  % 18
  \noBreak
    c_5[ b g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a f_1 g_3] |  % 19
  \noBreak
    b_5[ a f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g e_1 f_3] |  % 20
  \noBreak
    a_5[ g e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f d_1 e_3] |  % 21
  \noBreak
    g_5[ f d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e c_1 d_3] |  % 22
  \noBreak
    f_5[ e c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d b_1 c_3] |  % 23
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 128.35) (alignment-distances . (11.94)))
    e_5[ d b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c \change Staff = "lower" a^1 b^3] |  % 24
  \noBreak
    d^5[ c a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b g^1 a^3] |  % 25
  \noBreak
    c^5[ b g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a f^1 g^3] |  % 26
  \noBreak
    b^5[ a f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g e^1 f^3] |  % 27
  \noBreak
    a^5[ g e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f d^1 e^3] |  % 28
  }
  \noBreak
  c2 |  % 29
  \bar "|."
}

leftXIV = \relative c, {
  \repeat volta 2 {
    \stemDown c16_5[ d_4 f_2 \set stemRightBeamCount = 1 e_3 \set stemLeftBeamCount = 1 f_2 e_3 g_1 f_3] |  % 1
    d_5[ e_4 g_2 \set stemRightBeamCount = 1 f_3 \set stemLeftBeamCount = 1 g_2 f_3 a_1 g_3] |  % 2
    e_5[ f_4 a_2 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a g b_1 a_3] |  % 3
    f_5[ g b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a c_1 b_3] |  % 4
    g_5[ a c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b d_1 c_3] |  % 5
    a_5[ b d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c e_1 d_3] |  % 6
    b_5[ c e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d f_1 e_3] |  % 7
    c^5[ d f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f e g^1 f^3] |  % 8
    d^5[ e g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g f a^1 g^3] |  % 9
    e^5[ f a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a g b^1 a^3] |  % 10
    f^5[ g b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b a c^1 b^3] |  % 11
    g^5[ a c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c b d^1 c^3] |  % 12
    a^5[ b d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d c e^1 d^3] |  % 13
    b^5[ c e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e d f^1 e^3] |  % 14
    g^1[ f^2 d^4 \set stemRightBeamCount = 1 e^3 \set stemLeftBeamCount = 1 d^4 e^3 c^5 d^4] |  % 15
    f^1[ e^2 c^4 \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d b^5 c^4] |  % 16
    e^1[ d b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c a^5 b^4] |  % 17
    d^1[ c a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b g^5 a^4] |  % 18
    c^1[ b g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a f^5 g^4] |  % 19
    b^1[ a f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g e^5 f^4] |  % 20
    a^1[ g e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f d^5 e^4] |  % 21
    g^1[ f d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d e c^5 d^4] |  % 22
    f^1[ e c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c d b^5 c^4] |  % 23
    e_1[ d b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b c a_5 b_4] |  % 24
    d_1[ c a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a b g_5 a_4] |  % 25
    c_1[ b g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g a f_5 g_4] |  % 26
    b_1[ a f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f g e_5 f_4] |  % 27
    a_1[ g e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e f d_5 e_3] |  % 28
  }
  c2 |  % 29
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "14."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 2/4
        \rightXIV
      }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 2/4
      \leftXIV
    }
  >>
  \layout {
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak
\euterpes-space "7.3"

% ----- No. 15 -----
\markup \line { \hspace #3 \line { "Extension" "of" "1-2," "and" "exercise" "for" "all" "5" "fingers." } }
\noPageBreak

rightXV = \relative c {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 11.50) (alignment-distances . (12.83)))
  \repeat volta 2 {
    \change Staff = "lower" \stemUp c16^1[ e^2 d^1 \set stemRightBeamCount = 1 f^3 \set stemLeftBeamCount = 1 e^2 g^4 f^3 a^5] |  % 1
  \noBreak
    d,^1[ f^2 e^1 \set stemRightBeamCount = 1 g^3 \set stemLeftBeamCount = 1 f^2 a^4 g^3 b^5] |  % 2
  \noBreak
    e,^1[ g^2 f^1 \set stemRightBeamCount = 1 a^3 \set stemLeftBeamCount = 1 g^2 b^4 a c] |  % 3
  \noBreak
    f,^1[ a^2 g^1 \set stemRightBeamCount = 1 b^3 \set stemLeftBeamCount = 1 a^2 c b d] |  % 4
  \noBreak
    g,^1[ b^2 a^1 \set stemRightBeamCount = 1 c^3 \set stemLeftBeamCount = 1 b d c e] |  % 5
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 42.98) (alignment-distances . (11.16)))
    a,^1[ c^2 b^1 \set stemRightBeamCount = 1 d^3 \set stemLeftBeamCount = 1 c \change Staff = "upper" e d f] |  % 6
  \noBreak
    b,_1[ d_2 c_1 \set stemRightBeamCount = 1 e_3 \set stemLeftBeamCount = 1 d f e g] |  % 7
  \noBreak
    c,_1[ e_2 d_1 \set stemRightBeamCount = 1 f_3 \set stemLeftBeamCount = 1 e g f a] |  % 8
  \noBreak
    d,_1[ f_2 e_1 \set stemRightBeamCount = 1 g_3 \set stemLeftBeamCount = 1 f a g b] |  % 9
  \noBreak
    e,_1[ g_2 f_1 \set stemRightBeamCount = 1 a_3 \set stemLeftBeamCount = 1 g b a c] |  % 10
  \noBreak
    f,_1[ a_2 g_1 \set stemRightBeamCount = 1 b_3 \set stemLeftBeamCount = 1 a c b d] |  % 11
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 71.09) (alignment-distances . (12.32)))
    \stemDown g,^1[ b^2 a^1 \set stemRightBeamCount = 1 c^3 \set stemLeftBeamCount = 1 b d c e] |  % 12
  \noBreak
    a,^1[ c^2 b^1 \set stemRightBeamCount = 1 d^3 \set stemLeftBeamCount = 1 c e d f] |  % 13
  \noBreak
    b,^1[ d^2 c^1 \set stemRightBeamCount = 1 e^3 \set stemLeftBeamCount = 1 d f e^3 f^4] |  % 14
  \bar "||"
  \noBreak
    g^5[ e^3 f^4 \set stemRightBeamCount = 1 d^2 \set stemLeftBeamCount = 1 e^3 c^1 d^2 b^1] |  % 15
  \noBreak
    f'^5[ d^3 e^4 \set stemRightBeamCount = 1 c^2 \set stemLeftBeamCount = 1 d^3 b^1 c^2 a^1] |  % 16
  \noBreak
    e'^5[ c d \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c^3 a^1 b^2 g^1] |  % 17
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 100.25) (alignment-distances . (12.09)))
    \stemUp d'[ b c \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b g a_2 f_1] |  % 18
  \noBreak
    c'[ a b \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a f g_2 e_1] |  % 19
  \noBreak
    b'[ g a \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g e f_2 d_1] |  % 20
  \noBreak
    a'[ f g \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f d e_2 c_1] |  % 21
  \noBreak
    g'[ e f \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e c d_2 b_1] |  % 22
  \noBreak
    f'[ d e \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d b c_2 a_1] |  % 23
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 129.19) (alignment-distances . (11.58)))
    e'[ c d \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c \change Staff = "lower" a b^2 g^1] |  % 24
  \noBreak
    d'[ b c \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b g a^2 f^1] |  % 25
  \noBreak
    c'[ a b \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a f g^2 e^1] |  % 26
  \noBreak
    b'[ g a \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g e f^2 d^1] |  % 27
  \noBreak
    a'[ f g \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f^3 d^1 e^3 d^2] |  % 28
  }
  \noBreak
  c2 |  % 29
  \bar "|."
}

leftXV = \relative c, {
  \repeat volta 2 {
    \stemDown c16_5[ e_3 d_4 \set stemRightBeamCount = 1 f_2 \set stemLeftBeamCount = 1 e_3 g_1 f_2 a_1] |  % 1
    d,_5[ f_3 e_4 \set stemRightBeamCount = 1 g_2 \set stemLeftBeamCount = 1 f_3 a_1 g_2 b_1] |  % 2
    e,_5[ g_3 f_4 \set stemRightBeamCount = 1 a_2 \set stemLeftBeamCount = 1 g_3 b_1 a_2 c_1] |  % 3
    f,_5[ a g \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a_3 c_1 b_2 d_1] |  % 4
    g,_5[ b a \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b_3 d_1 c_2 e_1] |  % 5
    a,_5[ c b \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c_3 e_1 d_2 f_1] |  % 6
    b,[ d c \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d^3 f^1 e^2 g^1] |  % 7
    c,[ e d \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e^3 g^1 f^2 a^1] |  % 8
    d,[ f e \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f^3 a^1 g^2 b^1] |  % 9
    e,[ g f \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g^3 b^1 a^2 c^1] |  % 10
    f,[ a g \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a^3 c^1 b^2 d^1] |  % 11
    g,[ b a \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b^3 d^1 c^2 e^1] |  % 12
    a,[ c b \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c^3 e^1 d^2 f^1] |  % 13
    b,[ d c \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d^3 f^1 e^3 f^2] |  % 14
    g^1[ e^2 f^1 \set stemRightBeamCount = 1 d^3 \set stemLeftBeamCount = 1 e^2 c^4 d^3 b^5] |  % 15
    f'^1[ d^2 e^1 \set stemRightBeamCount = 1 c^3 \set stemLeftBeamCount = 1 d^2 b^4 c^3 a^5] |  % 16
    e'^1[ c^2 d^1 \set stemRightBeamCount = 1 b^3 \set stemLeftBeamCount = 1 c^2 a b g] |  % 17
    d'^1[ b^2 c^1 \set stemRightBeamCount = 1 a^3 \set stemLeftBeamCount = 1 b g a f] |  % 18
    c'^1[ a^2 b^1 \set stemRightBeamCount = 1 g^3 \set stemLeftBeamCount = 1 a f g e] |  % 19
    b'^1[ g^2 a^1 \set stemRightBeamCount = 1 f^3 \set stemLeftBeamCount = 1 g e f d] |  % 20
    a'^1[ f^2 g^1 \set stemRightBeamCount = 1 e^3 \set stemLeftBeamCount = 1 f d e c] |  % 21
    g'^1[ e^2 f^1 \set stemRightBeamCount = 1 d^3 \set stemLeftBeamCount = 1 e c d b] |  % 22
    f'^1[ d^2 e^1 \set stemRightBeamCount = 1 c^3 \set stemLeftBeamCount = 1 d b c a] |  % 23
    e'_1[ c_2 d_1 \set stemRightBeamCount = 1 b_3 \set stemLeftBeamCount = 1 c a b g] |  % 24
    d'_1[ b_2 c_1 \set stemRightBeamCount = 1 a_3 \set stemLeftBeamCount = 1 b g a f] |  % 25
    c'_1[ a_2 b_1 \set stemRightBeamCount = 1 g_3 \set stemLeftBeamCount = 1 a f g e] |  % 26
    b'_1[ g_2 a_1 \set stemRightBeamCount = 1 f_3 \set stemLeftBeamCount = 1 g e f d] |  % 27
    a'_1[ f_2 g_1 \set stemRightBeamCount = 1 e_3 \set stemLeftBeamCount = 1 f d e_3 d_4] |  % 28
  }
  c2 |  % 29
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "15."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 2/4
        \rightXV
      }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 2/4
      \leftXV
    }
  >>
  \layout {
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak
\euterpes-space "6.1"

% ----- No. 16 -----
\markup \line { \line { "Extension" "of" "3-5," "and" "exercise" "for" "3-4-5." } }
\noPageBreak

rightXVI = \relative c {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 11.29) (alignment-distances . (12.75)))
  \repeat volta 2 {
    \change Staff = "lower" \stemUp c16^1[ e^3 d^2 \set stemRightBeamCount = 1 e^3 \set stemLeftBeamCount = 1 a^5 g^4 f^3 g^4] |  % 1
  \noBreak
    d^1[ f^3 e^2 \set stemRightBeamCount = 1 f^3 \set stemLeftBeamCount = 1 b^5 a g a] |  % 2
  \noBreak
    e^1[ g^3 f^2 \set stemRightBeamCount = 1 g^3 \set stemLeftBeamCount = 1 c^5 b a b] |  % 3
  \noBreak
    f^1[ a^3 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 d^5 c b c] |  % 4
  \noBreak
    g^1[ b a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 e^5 d c d] |  % 5
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 42.26) (alignment-distances . (11.29)))
    a^1[ c b \set stemRightBeamCount = 1 c \change Staff = "upper" \set stemLeftBeamCount = 1 f^5 e d e] |  % 6
  \noBreak
    b_1[ d c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 g_5 f e f] |  % 7
  \noBreak
    c_1[ e d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 a_5 g f g] |  % 8
  \noBreak
    d_1[ f e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 b_5 a g a] |  % 9
  \noBreak
    e_1[ g f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 c_5 b a b] |  % 10
  \noBreak
    f_1[ a g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 d_5 c b c] |  % 11
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 70.12) (alignment-distances . (12.19)))
    \stemDown g^1[ b a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 e^5 d c d] |  % 12
  \noBreak
    a^1[ c b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 f^5 e d e] |  % 13
  \noBreak
    b^1[ d c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 g^5 f e f] |  % 14
  \bar "||"
  \noBreak
    g^5[ d^2 e^3 \set stemRightBeamCount = 1 d^2 \set stemLeftBeamCount = 1 b^1 c^2 d^3 c^2] |  % 15
  \noBreak
    f^5[ c^2 d^3 \set stemRightBeamCount = 1 c^2 \set stemLeftBeamCount = 1 a^1 b^2 c^3 b^2] |  % 16
  \noBreak
    e^5[ b^2 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g^1 a b a] |  % 17
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 98.80) (alignment-distances . (11.28)))
    \stemUp d_5[ a_2 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f_1 g a g] |  % 18
  \noBreak
    c_5[ g_2 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e f g f] |  % 19
  \noBreak
    b_5[ f_2 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d e f e] |  % 20
  \noBreak
    a_5[ e_2 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c d e d] |  % 21
  \noBreak
    g_5[ d_2 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b c d c] |  % 22
  \noBreak
    f_5[ c_2 d \set stemRightBeamCount = 1 c \change Staff = "lower" \set stemLeftBeamCount = 1 a b c b] |  % 23
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 126.56) (alignment-distances . (12.03)))
    e^5[ b^2 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g a b a] |  % 24
  \noBreak
    d^5[ a^2 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f g a g] |  % 25
  \noBreak
    c^5[ g^2 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e f g f] |  % 26
  \noBreak
    b^5[ f^2 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d e f e] |  % 27: notehead partly unprinted, read from the scan by eye
  \noBreak
    a^5[ e^2 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c d e d] |  % 28
  }
  \noBreak
  c2 |  % 29
  \bar "|."
}

leftXVI = \relative c, {
  \repeat volta 2 {
    \stemDown c16_5[ e_3 d_4 \set stemRightBeamCount = 1 e_3 \set stemLeftBeamCount = 1 a_1 g_2 f_3 g_2] |  % 1
    d_5[ f_3 e_4 \set stemRightBeamCount = 1 f_3 \set stemLeftBeamCount = 1 b_1 a g a] |  % 2
    e_5[ g_3 f_4 \set stemRightBeamCount = 1 g_3 \set stemLeftBeamCount = 1 c_1 b a b] |  % 3
    f_5[ a_3 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 d_1 c b c] |  % 4
    g_5[ b_3 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 e_1 d c d] |  % 5
    a_5[ c b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 f_1 e d e] |  % 6
    b^5[ d c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 g^1 f e f] |  % 7
    c^5[ e d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 a^1 g f g] |  % 8
    d^5[ f e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 b^1 a g a] |  % 9
    e^5[ g f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 c^1 b a b] |  % 10
    f^5[ a g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 d^1 c b c] |  % 11
    g^5[ b a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 e^1 d c d] |  % 12
    a^5[ c b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 f^1 e d e] |  % 13
    b^5[ d c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 g^1 f e f] |  % 14
    g^1[ d^3 e^2 \set stemRightBeamCount = 1 d^3 \set stemLeftBeamCount = 1 b^5 c^4 d^3 c^4] |  % 15
    f^1[ c^3 d^2 \set stemRightBeamCount = 1 c^3 \set stemLeftBeamCount = 1 a^5 b^4 c^3 b^4] |  % 16
    e^1[ b^3 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g^5 a b a] |  % 17
    d^1[ a^3 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f^5 g a g] |  % 18
    c^1[ g^3 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e^5 f g f] |  % 19
    b^1[ f^3 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d^5 e f e] |  % 20
    a^1[ e^3 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c^5 d e d] |  % 21
    g^1[ d^3 e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b c d c] |  % 22
    f^1[ c^3 d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a b c b] |  % 23
    e_1[ b_3 c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g a b a] |  % 24
    d_1[ a_3 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f g a g] |  % 25
    c_1[ g_3 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e f g f] |  % 26
    b_1[ f_3 g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d e f e] |  % 27
    a_1[ e_3 f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c d e d] |  % 28
  }
  c2 |  % 29
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "16."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 2/4
        \rightXVI
      }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 2/4
      \leftXVI
    }
  >>
  \layout {
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak
\euterpes-space "6.6"

% ----- No. 17 -----
\markup \line { \hspace #3 \line { "Extension" "of" "1-2," "2-4," "4-5," "and" "exercise" "for" "3-4-5." } }
\noPageBreak

rightXVII = \relative c {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 10.82) (alignment-distances . (12.63)))
  \repeat volta 2 {
    \change Staff = "lower" \stemUp c16^1[ e^2 a^4 \set stemRightBeamCount = 1 g^3 \set stemLeftBeamCount = 1 b^5 a^4 g^3 a^4] |  % 1
  \noBreak
    d,^1[ f^2 b^4 \set stemRightBeamCount = 1 a^3 \set stemLeftBeamCount = 1 c^5 b^4 a^3 b^4] |  % 2
  \noBreak
    e,^1[ g^2 c^4 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d^5 c b c] |  % 3
  \noBreak
    f,^1[ a^2 d^4 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e^5 d c d] |  % 4
  \noBreak
    g,^1[ b^2 \change Staff = "upper" e^4 \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f^5 e d e] |  % 5
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 41.72) (alignment-distances . (11.15)))
    \change Staff = "lower" a,^1[ c^2 \change Staff = "upper" f^4 \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 g^5 f e f] |  % 6
  \noBreak
    b,_1[ d_2 g_4 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a g f g] |  % 7
  \noBreak
    c,_1[ e_2 a_4 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b_5 a g a] |  % 8
  \noBreak
    d,_1[ f_2 b_4 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c_5 b a b] |  % 9
  \noBreak
    e,_1[ g_2 c_4 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d_5 c b c] |  % 10
  \noBreak
    f,_1[ a_2 d_4 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e_5 d c d] |  % 11
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 69.31) (alignment-distances . (12.64)))
    \stemDown g,^1[ b^2 e^4 \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f^5 e d e] |  % 12
  \noBreak
    a,^1[ c^2 f^4 \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 g^5 f e f] |  % 13
  \noBreak
    b,^1[ d^2 g^4 \set stemRightBeamCount = 1 f^3 \set stemLeftBeamCount = 1 a^5 g^4 f^3 e^2] |  % 14
  \bar "||"
  \noBreak
    g^5[ d^3 b^2 \set stemRightBeamCount = 1 c^3 \set stemLeftBeamCount = 1 a^1 b^2 c^3 a^1] |  % 15
  \noBreak
    f'^5[ c^3 a^2 \set stemRightBeamCount = 1 b^3 \set stemLeftBeamCount = 1 g^1 a b g] |  % 16
  \noBreak
    e'^5[ b^3 g^2 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f^1 g a f] |  % 17
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 98.41) (alignment-distances . (11.36)))
    \stemUp d'_5[ a_3 f_2 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e_1 f g e] |  % 18
  \noBreak
    c'_5[ g_3 e_2 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d_1 e f d] |  % 19
  \noBreak
    b'_5[ f_3 d_2 \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c_1 d e c] |  % 20
  \noBreak
    a'_5[ e_3 c_2 \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b_1 c d b] |  % 21
  \noBreak
    g'^5[ d^3 \change Staff = "lower" b^2 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a^1 b c a] |  % 22
  \noBreak
    \change Staff = "upper" f'^5[ \change Staff = "lower" c^3 a^2 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g^1 a b g] |  % 23
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 125.93) (alignment-distances . (12.03)))
    \change Staff = "upper" e'^5[ \change Staff = "lower" b^3 g^2 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f^1 g a f] |  % 24
  \noBreak
    d'^5[ a^3 f^2 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e^1 f g e] |  % 25
  \noBreak
    c'^5[ g^3 e^2 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d^1 e f d] |  % 26
  \noBreak
    b'^5[ f^3 d^2 \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c^1 d e d] |  % 27
  }
  \noBreak
  c2 |  % 28
  \bar "|."
}

leftXVII = \relative c, {
  \repeat volta 2 {
    \stemDown c16_5[ e_4 a_2 \set stemRightBeamCount = 1 g_3 \set stemLeftBeamCount = 1 b_1 a_2 g_3 a_2] |  % 1
    d,_5[ f_4 b_2 \set stemRightBeamCount = 1 a_3 \set stemLeftBeamCount = 1 c_1 b_2 a_3 b_2] |  % 2
    e,_5[ g_4 c_2 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d_1 c b c] |  % 3
    f,_5[ a_4 d_2 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e_1 d c d] |  % 4
    g,_5[ b_4 e_2 \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f_1 e d e] |  % 5
    a,_5[ c_4 f_2 \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 g_1 f e f] |  % 6
    b,^5[ d^4 g^2 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a^1 g f g] |  % 7
    c,^5[ e^4 a^2 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b^1 a g a] |  % 8
    d,^5[ f^4 b^2 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c^1 b a b] |  % 9
    e,^5[ g^4 c^2 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d^1 c b c] |  % 10
    f,^5[ a^4 d^2 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e^1 d c d] |  % 11
    g,^5[ b^4 e^2 \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f^1 e d e] |  % 12
    a,^5[ c^4 f^2 \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 g^1 f e f] |  % 13
    b,^5[ d^4 g^2 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a^1 g^2 f^3 e^4] |  % 14
    g^1[ d^2 b^4 \set stemRightBeamCount = 1 c^3 \set stemLeftBeamCount = 1 a^5 b^4 c^3 a^5] |  % 15
    f'^1[ c^2 a^4 \set stemRightBeamCount = 1 b^3 \set stemLeftBeamCount = 1 g^5 a b g] |  % 16
    e'^1[ b^2 g^4 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f^5 g a f] |  % 17
    d'^1[ a^2 f^4 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e^5 f g e] |  % 18
    c'^1[ g^2 e^4 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d^5 e f d] |  % 19
    b'^1[ f^2 d^4 \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c^5 d e c] |  % 20
    a'^1[ e^2 c^4 \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b^5 c d b] |  % 21
    g'_1[ d_2 b_4 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a_5 b c a] |  % 22
    f'_1[ c_2 a_4 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g_5 a b g] |  % 23
    e'_1[ b_2 g_4 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f_5 g a f] |  % 24
    d'_1[ a_2 f_4 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e_5 f g e] |  % 25
    c'_1[ g_2 e_4 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d_5 e f d] |  % 26
    b'_1[ f_2 d_4 \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c_5 d e d] |  % 27
  }
  c2 |  % 28
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "17."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 2/4
        \rightXVII
      }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 2/4
      \leftXVII
    }
  >>
  \layout {
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak

% ----- No. 18 -----

rightXVIII = \relative c {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 11.74) (alignment-distances . (12.22)))
  \repeat volta 2 {
    \change Staff = "lower" \stemUp c16^1[ d^2 f^4 \set stemRightBeamCount = 1 e^3 \set stemLeftBeamCount = 1 g^5 f^4 d^2 e^3] |  % 1
  \noBreak
    d^1[ e^2 g^4 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a^5 g e f] |  % 2
  \noBreak
    e^1[ f^2 a^4 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b^5 a f g] |  % 3
  \noBreak
    f^1[ g^2 b^4 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c^5 b g a] |  % 4
  \noBreak
    g^1[ a c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d^5 c a b] |  % 5
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 42.43) (alignment-distances . (12.64)))
    a^1[ b d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e^5 d b c] |  % 6
  \noBreak
    b^1[ c \change Staff = "upper" e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f^5 e c d] |  % 7
  \noBreak
    c_1[ d f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 g_5 f d e] |  % 8
  \noBreak
    d_1[ e g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a_5 g e f] |  % 9
  \noBreak
    e_1[ f a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b_5 a f g] |  % 10
  \noBreak
    f_1[ g b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c_5 b g a] |  % 11
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 71.48) (alignment-distances . (12.81)))
    \stemDown g^1[ a c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d^5 c a b] |  % 12
  \noBreak
    a^1[ b d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e^5 d b c] |  % 13
  \noBreak
    b^1[ c e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f^5 e c^1 d^2] |  % 14
  \bar "||"
  \noBreak
    g^5[ f^4 d^2 \set stemRightBeamCount = 1 e^3 \set stemLeftBeamCount = 1 c^1 d^2 f^4 e^3] |  % 15
  \noBreak
    f^5[ e^4 c^2 \set stemRightBeamCount = 1 d^3 \set stemLeftBeamCount = 1 b^1 c e^4 d^3] |  % 16
  \noBreak
    e^5[ d^4 b^2 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a^1 b d^4 c^3] |  % 17
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 100.81) (alignment-distances . (11.14)))
    \stemUp d_5[ c_4 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g a c_4 b_3] |  % 18
  \noBreak
    c_5[ b_4 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f g b_4 a_3] |  % 19
  \noBreak
    b_5[ a_4 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e f a_4 g_3] |  % 20
  \noBreak
    a_5[ g_4 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d e g_4 f_3] |  % 21
  \noBreak
    g_5[ f d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c d f_4 e_3] |  % 22
  \noBreak
    f_5[ e c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b c e_4 d_3] |  % 23
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 128.06) (alignment-distances . (12.06)))
    e^5[ d \change Staff = "lower" b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a b d^4 c^3] |  % 24
  \noBreak
    d^5[ c a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g a c^4 b^3] |  % 25
  \noBreak
    c^5[ b g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f g b^4 a^3] |  % 26
  \noBreak
    b^5[ a f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e f a^4 g^3] |  % 27
  \noBreak
    a^5[ g e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d^1 e^3 g^5 f^4] |  % 28
  }
  \noBreak
  c2^1 |  % 29
  \bar "|."
}

leftXVIII = \relative c, {
  \repeat volta 2 {
    \stemDown c16_5[ d_4 f_2 \set stemRightBeamCount = 1 e_3 \set stemLeftBeamCount = 1 g_1 f_2 d_4 e_3] |  % 1
    d_5[ e_4 g_2 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a_1 g e f] |  % 2
    e_5[ f_4 a_2 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b_1 a f g] |  % 3
    f_5[ g_4 b_2 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c_1 b g a] |  % 4
    g_5[ a c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d_1 c a b] |  % 5
    a_5[ b d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e_1 d b c] |  % 6
    b[ c e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f_1 e c d] |  % 7
    c^5[ d f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 g^1 f d e] |  % 8
    d^5[ e g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a^1 g e f] |  % 9
    e^5[ f a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b^1 a f g] |  % 10
    f^5[ g b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c^1 b g a] |  % 11
    g^5[ a c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 d^1 c a b] |  % 12
    a^5[ b d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 e^1 d b c] |  % 13
    b^5[ c e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 f^1 e c^5 d^4] |  % 14
    g^1[ f^2 d^4 \set stemRightBeamCount = 1 e^3 \set stemLeftBeamCount = 1 c^5 d^4 f^2 e^3] |  % 15
    f^1[ e^2 c^4 \set stemRightBeamCount = 1 d^3 \set stemLeftBeamCount = 1 b^5 c^4 e^2 d^3] |  % 16
    e^1[ d^2 b^4 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a^5 b d^2 c^3] |  % 17
    d^1[ c^2 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g a c^2 b^3] |  % 18
    c^1[ b^2 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f g b^2 a^3] |  % 19
    b^1[ a f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e f a^2 g^3] |  % 20
    a^1[ g e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d e g^2 f^3] |  % 21
    g^1[ f d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c d f^2 e^3] |  % 22
    f^1[ e c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b c e^2 d^3] |  % 23
    e_1[ d b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a b d_2 c_3] |  % 24
    d_1[ c a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g a c_2 b_3] |  % 25
    c_1[ b g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f g b_2 a_3] |  % 26
    b_1[ a f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e f a_2 g_3] |  % 27
    a_1[ g e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d e g_1 f_2] |  % 28
  }
  c2-\tweak extra-offset #'(0 . -1.8) _5 |  % 29
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "18."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 2/4
        \rightXVIII
      }
      \new Voice { s2-\tweak extra-offset #'(-4 . 0) ^"(1-2-3-4-5)" }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 2/4
      \leftXVIII
    }
  >>
  \layout {
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak

% ----- No. 19 -----

rightXIX = \relative c {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 10.33) (alignment-distances . (12.20)))
  \repeat volta 2 {
    \change Staff = "lower" \stemUp c16^1[ a'^5 f^3 \set stemRightBeamCount = 1 g^4 \set stemLeftBeamCount = 1 a^5 f^3 e^2 g^4] |  % 1
  \noBreak
    d^1[ b'^5 g^3 \set stemRightBeamCount = 1 a^4 \set stemLeftBeamCount = 1 b^5 g^3 f^2 a^4] |  % 2
  \noBreak
    e^1[ c'^5 a^3 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c a g b] |  % 3
  \noBreak
    f^1[ d'^5 b^3 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d b a c] |  % 4
  \noBreak
    g^1[ \change Staff = "upper" e'^5 c^3 \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e c b d] |  % 5
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 41.06) (alignment-distances . (11.41)))
    \change Staff = "lower" a^1[ \change Staff = "upper" f'^5 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f d c e] |  % 6
  \noBreak
    b_1[ g'_5 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g e d f] |  % 7
  \noBreak
    c_1[ a'_5 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a f e g] |  % 8
  \noBreak
    d_1[ b'_5 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b g f a] |  % 9
  \noBreak
    e_1[ c'_5 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c a g b] |  % 10
  \noBreak
    f_1[ d'_5 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d b a c] |  % 11
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 69.28) (alignment-distances . (12.62)))
    \stemDown g^1[ e'^5 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e c b d] |  % 12
  \noBreak
    a^1[ f'^5 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f d c e] |  % 13
  \noBreak
    b^1[ g'^5 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g e d f] |  % 14
  \bar "||"
  \noBreak
    g^5[ b,^1 d^3 \set stemRightBeamCount = 1 c^2 \set stemLeftBeamCount = 1 b^1 d^3 e^4 c^2] |  % 15
  \noBreak
    f^5[ a,^1 c^3 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a^1 c^3 d^4 b^2] |  % 16
  \noBreak
    \stemUp e_5[ g,_1 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g_1 b_3 c_4 a_2] |  % 17
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 98.53) (alignment-distances . (11.37)))
    d_5[ f,_1 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f_1 a_3 b_4 g_2] |  % 18
  \noBreak
    c_5[ e, g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e g a_4 f_2] |  % 19
  \noBreak
    b_5[ d, f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d f g_4 e_2] |  % 20
  \noBreak
    a_5[ c, e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c e f_4 d_2] |  % 21
  \noBreak
    g_5[ b, d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b d e_4 c_2] |  % 22
  \noBreak
    f^5[ \change Staff = "lower" a, c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a c d^4 b^2] |  % 23
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 126.61) (alignment-distances . (12.03)))
    \change Staff = "upper" e^5[ \change Staff = "lower" g, b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g b c^4 a^2] |  % 24
  \noBreak
    d^5[ f, a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f a b^4 g^2] |  % 25
  \noBreak
    c^5[ e, g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e g a^4 f^2] |  % 26
  \noBreak
    b^5[ d, f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d f g^4 e^2] |  % 27
  \noBreak
    a^5[ c, e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c e f^4 d^2] |  % 28
  }
  \noBreak
  c2 |  % 29
  \bar "|."
}

leftXIX = \relative c, {
  \repeat volta 2 {
    \stemDown c16_5[ a'_1 f_3 \set stemRightBeamCount = 1 g_2 \set stemLeftBeamCount = 1 a_1 f_3 e_4 g_2] |  % 1
    d_5[ b'_1 g_3 \set stemRightBeamCount = 1 a_2 \set stemLeftBeamCount = 1 b_1 g_3 f_4 a_2] |  % 2
    e_5[ c'_1 a_3 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c a g b] |  % 3
    f_5[ d'_1 b_3 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d b a c] |  % 4
    g_5[ e'_1 c_3 \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e c b d] |  % 5
    a_5[ f'_1 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f d c e] |  % 6
    b^5[ g'^1 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g e d f] |  % 7
    c^5[ a'^1 f \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 a f e g] |  % 8
    d^5[ b'^1 g \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 b g f a] |  % 9
    e^5[ c'^1 a \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 c a g b] |  % 10
    f^5[ d'^1 b \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 d b a c] |  % 11
    g^5[ e'^1 c \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 e c b d] |  % 12
    a^5[ f'^1 d \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 f d c e] |  % 13
    b^5[ g'^1 e \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 g e d f] |  % 14
    g^1[ b,^5 d^3 \set stemRightBeamCount = 1 c^4 \set stemLeftBeamCount = 1 b^5 d^3 e^2 c^4] |  % 15
    f^1[ a,^5 c^3 \set stemRightBeamCount = 1 b^4 \set stemLeftBeamCount = 1 a^5 c^3 d^2 b^4] |  % 16
    e^1[ g,^5 b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g^5 b^3 c^2 a^4] |  % 17
    d^1[ f,^5 a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f^5 a^3 b^2 g^4] |  % 18
    c^1[ e, g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e g a^2 f^4] |  % 19
    b^1[ d, f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d f g^2 e^4] |  % 20
    a^1[ c, e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c e f^2 d^4] |  % 21
    g^1[ b, d \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 b d e^2 c^4] |  % 22
    f_1[ a, c \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 a c d_2 b_4] |  % 23
    e_1[ g, b \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 g b c_2 a_4] |  % 24
    d_1[ f, a \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 f a b_2 g_4] |  % 25
    c_1[ e, g \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 e g a_2 f_4] |  % 26
    b_1[ d, f \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 d f g_2 e_4] |  % 27
    a_1[ c, e \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 c e f_2 d_4] |  % 28
  }
  c2 |  % 29
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "19."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 2/4
        \rightXIX
      }
      \new Voice { s2-\tweak extra-offset #'(-4 . 0) ^"(1-2-3-4-5)" }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 2/4
      \leftXIX
    }
  >>
  \layout {
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}

\pageBreak
\euterpes-space "4.8"

% ----- No. 20 -----
\markup \line { \hspace #3 \line { "Extension" "of" "2-4," "4-5," "and" "exercise" "for" "2-3-4." } }
\noPageBreak

rightXX = \relative c {
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 9.27) (alignment-distances . (11.59)))
  \repeat volta 2 {
    \change Staff = "lower" \stemUp e16^1[ g^2 c^4 \set stemRightBeamCount = 1 e^5 \set stemLeftBeamCount = 1 c^4 b^3 c^4 a^2] |  % 1
  \noBreak
    f^1[ a^2 d^4 \set stemRightBeamCount = 1 f^5 \set stemLeftBeamCount = 1 d^4 c^3 d^4 b^2] |  % 2
  \noBreak
    g^1[ b^2 \change Staff = "upper" e^4 \set stemRightBeamCount = 1 g^5 \set stemLeftBeamCount = 1 e^4 d e c^2] |  % 3
  \noBreak
    \change Staff = "lower" a^1[ \change Staff = "upper" c^2 f^4 \set stemRightBeamCount = 1 a^5 \set stemLeftBeamCount = 1 f^4 e f d] |  % 4
  \noBreak
    b_1[ d_2 g_4 \set stemRightBeamCount = 1 b_5 \set stemLeftBeamCount = 1 g_4 f g e_2] |  % 5
  \noBreak
    c_1[ e_2 a_4 \set stemRightBeamCount = 1 c_5 \set stemLeftBeamCount = 1 a_4 g a f_2] |  % 6
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 35.16) (alignment-distances . (11.73)))
    d_1[ f_2 b_4 \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b_4 a b g] |  % 7
  \noBreak
    \stemDown e^1[ g^2 c^4 \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c b c a^2] |  % 8
  \noBreak
    f^1[ a^2 d^4 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 d c d b^2] |  % 9
  \noBreak
    g^1[ b^2 e^4 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 e d e c^2] |  % 10
  \noBreak
    \stemUp a^1[ c^2 f^4 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f e f d^2] |  % 11
  \noBreak
    b^1[ d^2 g^4 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g f g e^2] |  % 12
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 61.92) (alignment-distances . (10.80)))
    c^1[ e^2 a^4 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a g a f^2] |  % 13
  \noBreak
    d^1[ f^2 b^4 \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b a b g^2] |  % 14
  \noBreak
    e^1[ g^2 c^4 \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c b c g^2] |  % 15
  \bar "||"
  \noBreak
    e'^5[ c^4 g^2 \set stemRightBeamCount = 1 e^1 \set stemLeftBeamCount = 1 g^3 f^2 g^3 e^1] |  % 16
  \noBreak
    d'^5[ b^4 f^2 \set stemRightBeamCount = 1 d^1 \set stemLeftBeamCount = 1 f^3 e f d] |  % 17
  \noBreak
    c'^5[ a^4 e^2 \set stemRightBeamCount = 1 c^1 \set stemLeftBeamCount = 1 e^3 d e c] |  % 18
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 89.02) (alignment-distances . (10.49)))
    b'^5[ g^4 d^2 \set stemRightBeamCount = 1 b^1 \set stemLeftBeamCount = 1 d^3 c d b] |  % 19
  \noBreak
    a'^5[ f^4 c^2 \set stemRightBeamCount = 1 a^1 \set stemLeftBeamCount = 1 c^3 b c a] |  % 20
  \noBreak
    g'^5[ e^4 b^2 \set stemRightBeamCount = 1 g^1 \set stemLeftBeamCount = 1 b^3 a b g] |  % 21
  \noBreak
    f'^5[ d^4 a^2 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a^3 g a f] |  % 22
  \noBreak
    e'^5[ c^4 g^2 \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 g^3 f g e] |  % 23
  \noBreak
    d'_5[ b_4 f_2 \set stemRightBeamCount = 1 d_1 \set stemLeftBeamCount = 1 f_3 e f d] |  % 24
  \break \noPageBreak
  \once \override Score.NonMusicalPaperColumn.line-break-system-details = #'((Y-offset . 118.29) (alignment-distances . (9.68)))
    c'_5[ a_4 e_2 \set stemRightBeamCount = 1 c_1 \set stemLeftBeamCount = 1 e_3 d e c] |  % 25
  \noBreak
    b'_5[ g_4 d_2 \set stemRightBeamCount = 1 b_1 \set stemLeftBeamCount = 1 d_3 c d b] |  % 26
  \noBreak
    a'^5[ f^4 \change Staff = "lower" c^2 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 c^3 b c a] |  % 27
  \noBreak
    \change Staff = "upper" g'^5[ e^4 \change Staff = "lower" b^2 \set stemRightBeamCount = 1 g \set stemLeftBeamCount = 1 b^3 a b g] |  % 28
  \noBreak
    \change Staff = "upper" f'^5[ d^4 \change Staff = "lower" a^2 \set stemRightBeamCount = 1 f \set stemLeftBeamCount = 1 a^3 g a f] |  % 29
  \noBreak
    \change Staff = "upper" e'^5[ c^4 \change Staff = "lower" g^2 \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 g^3 f g f] |  % 30
  }
  \noBreak
  <e c'>2 |  % 31
  \bar "|."
}

leftXX = \relative c, {
  \repeat volta 2 {
    \stemDown e16_5[ g_4 c_2 \set stemRightBeamCount = 1 e_1 \set stemLeftBeamCount = 1 c_2 b_3 c_2 a_4] |  % 1
    f_5[ a_4 d_2 \set stemRightBeamCount = 1 f_1 \set stemLeftBeamCount = 1 d_2 c_3 d_2 b_4] |  % 2
    g_5[ b_4 e_2 \set stemRightBeamCount = 1 g_1 \set stemLeftBeamCount = 1 e_2 d e c_4] |  % 3
    a_5[ c_4 f_2 \set stemRightBeamCount = 1 a_1 \set stemLeftBeamCount = 1 f_2 e f d] |  % 4
    b^5[ d^4 g^2 \set stemRightBeamCount = 1 b^1 \set stemLeftBeamCount = 1 g f g e^4] |  % 5
    c^5[ e^4 a^2 \set stemRightBeamCount = 1 c^1 \set stemLeftBeamCount = 1 a g a f^4] |  % 6
    d^5[ f^4 b^2 \set stemRightBeamCount = 1 d^1 \set stemLeftBeamCount = 1 b a b g^4] |  % 7
    e^5[ g^4 c^2 \set stemRightBeamCount = 1 e^1 \set stemLeftBeamCount = 1 c b c a^4] |  % 8
    f^5[ a^4 d^2 \set stemRightBeamCount = 1 f^1 \set stemLeftBeamCount = 1 d c d b^4] |  % 9
    g^5[ b^4 e^2 \set stemRightBeamCount = 1 g^1 \set stemLeftBeamCount = 1 e d e c^4] |  % 10
    a_5[ c_4 \change Staff = "upper" f_2 \set stemRightBeamCount = 1 a \set stemLeftBeamCount = 1 f e f d_4] |  % 11
    b_5[ d_4 g_2 \set stemRightBeamCount = 1 b \set stemLeftBeamCount = 1 g f g e_4] |  % 12
    c_5[ e_4 a_2 \set stemRightBeamCount = 1 c \set stemLeftBeamCount = 1 a g a f_4] |  % 13
    d_5[ f_4 b_2 \set stemRightBeamCount = 1 d \set stemLeftBeamCount = 1 b a b g_4] |  % 14
    e_5[ g_4 c_2 \set stemRightBeamCount = 1 e \set stemLeftBeamCount = 1 c b c g_4] |  % 15
    e'_1[ c_2 g_4 \set stemRightBeamCount = 1 e_5 \set stemLeftBeamCount = 1 g_3 f_4 g_3 e_5] |  % 16
    d'_1[ b_2 f_4 \set stemRightBeamCount = 1 d_5 \set stemLeftBeamCount = 1 f_3 e f d] |  % 17
    c'_1[ a_2 e_4 \set stemRightBeamCount = 1 c_5 \set stemLeftBeamCount = 1 e_3 d e c] |  % 18
    b'_1[ g_2 d_4 \set stemRightBeamCount = 1 b_5 \set stemLeftBeamCount = 1 d_3 c d b] |  % 19
    a'_1[ f_2 c_4 \set stemRightBeamCount = 1 a_5 \set stemLeftBeamCount = 1 c_3 b c a] |  % 20
    g'_1[ e_2 \change Staff = "lower" b_4 \set stemRightBeamCount = 1 g_5 \set stemLeftBeamCount = 1 b_3 a b g] |  % 21
    \change Staff = "upper" f'_1[ d_2 \change Staff = "lower" a_4 \set stemRightBeamCount = 1 f_5 \set stemLeftBeamCount = 1 a_3 g a f] |  % 22
    \change Staff = "upper" e'_1[ c_2 \change Staff = "lower" g_4 \set stemRightBeamCount = 1 e_5 \set stemLeftBeamCount = 1 g_3 f g e] |  % 23
    d'^1[ b^2 f^4 \set stemRightBeamCount = 1 d^5 \set stemLeftBeamCount = 1 f^3 e f d] |  % 24
    c'^1[ a^2 e^4 \set stemRightBeamCount = 1 c^5 \set stemLeftBeamCount = 1 e^3 d e c] |  % 25
    b'^1[ g^2 d^4 \set stemRightBeamCount = 1 b^5 \set stemLeftBeamCount = 1 d^3 c d b] |  % 26
    a'_1[ f_2 c_4 \set stemRightBeamCount = 1 a_5 \set stemLeftBeamCount = 1 c_3 b c a] |  % 27
    g'_1[ e_2 b_4 \set stemRightBeamCount = 1 g_5 \set stemLeftBeamCount = 1 b_3 a b g] |  % 28
    f'_1[ d_2 a_4 \set stemRightBeamCount = 1 f_5 \set stemLeftBeamCount = 1 a_3 g a f] |  % 29
    e'_1[ c_2 g_4 \set stemRightBeamCount = 1 e_5 \set stemLeftBeamCount = 1 g_3 f g f] |  % 30
  }
  <c c'>2 |  % 31
}

\score {
  \new PianoStaff \with {
    instrumentName = \markup \fontsize #6 "20."
    \override StaffGrouper.staff-staff-spacing = #'((basic-distance . 11.60) (minimum-distance . 11.60) (padding . 0) (stretchability . 0))
  } <<
    \new Staff = "upper" <<
      \new Voice {
        \clef treble \key c \major \time 2/4
        \rightXX
      }
    >>
    \new Staff = "lower" {
      \clef bass \key c \major \time 2/4
      \leftXX
    }
  >>
  \layout {
    \context { \Score \omit BarNumber \override Fingering.add-stem-support = ##t }
  }
}
\noPageBreak
\euterpes-space "-2.9"
\markup \fill-line { \bold \fontsize #0.7 \line { "End" "of" "Part" "I." } }
\noPageBreak
\markup \vspace #0.8
\noPageBreak
\euterpes-space "-1.6"
\markup \line { \hspace #3 \fontsize #-1 \override #'(line-width . 108.6) \justify-line { "After" "having" "mastered" "this" "First" "Part," "play" "it" "through" "once" "or" "twice" "daily" "for" "some" "time" "before" "commencing" "the" } }
\noPageBreak
\euterpes-space "-0.45"
\markup \line { \fontsize #-1 \override #'(line-width . 111.6) \justify-line { "study" "of" "the" "Second" "(“transcendent”)" "Part;" "by" "so" "doing," "one" "is" "sure" "to" "obtain" "every" "possible" "advantage" "that" "this" "work" } }
\noPageBreak
\euterpes-space "-0.45"
\markup \line { \fontsize #-1 \line { "promises." "Complete" "mastery" "of" "Part" "I" "gives" "the" "key" "to" "the" "difficulties" "found" "in" "Part" "II." } }
