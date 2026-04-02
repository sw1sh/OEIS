<|
 "ID" -> "A000421",
 "FormerIDs" -> {},
 "Revision" -> 67,
 "LastModified" -> "Oct 13 2025 12:48:06",
 "Sequence" -> {1, 2, 6, 20, 91, 509, 3608, 31856, 340416, 4269971, 61133757, 978098997, 17228295555, 330552900516, 6853905618223, 152626436936272, 3631575281503404, 91928898608055819, 2466448432564961852, 69907637101781318907},
 "Name" -> "Number of isomorphism classes of connected 3-regular (trivalent, cubic) loopless multigraphs of order 2n.",
 "Comments" -> {"a(n) is also the number of isomorphism classes of connected 3-regular simple graphs of order 2n with possibly loops. - _Nico Van Cleemput_, Jun 04 2014", "There are no graphs of order 2n+1 satisfying the condition above. -  _Natan Arie Consigli_, Dec 20 2019", "For a visual explanation of Nico Van Cleemput's comment above on counts of cubic graphs with loops but no multi-edges, see Fig. 9 (p. 27) of the Brinkmann-Van Cleemput-Pisanski reference (2013). - _Harry Richman_, Oct 13 2025"},
 "References" -> {"A. T. Balaban, Enumeration of Cyclic Graphs, pp. 63-105 of A. T. Balaban, ed., Chemical Applications of Graph Theory, Ac. Press, 1976; see p. 92 [gives incorrect a(6)].", "CRC Handbook of Combinatorial Designs, 1996, p. 651 [or: 2006, table 4.40]."},
 "Links" -> {"Jan-Peter Börnsen and Anton E. M. van de Ven, <a href=\"https://arxiv.org/abs/1807.04817\">Tangent Developable Orbit Space of an Octupole</a>, arXiv:1807.04817 [hep-th], 2018.", "G. Brinkmann, N. Van Cleemput, and T. Pisanski, <a href=\"http://dx.doi.org/10.1016/j.tcs.2012.01.018\">Generation of various classes of trivalent graphs</a>, Theoretical Computer Science 502, 2013, pp.16-29.", "R. J. Mathar, <a href=\"/A000421/a000421.pdf\">Cubic multigraphs A000421</a>", "Brendan McKay and others, <a href=\"http://pallini.di.uniroma1.it/\">Nauty Traces</a>"},
 "Formulae" -> {"Inverse Euler transform of A129416. - _Andrew Howroyd_, Mar 19 2020"},
 "Examples" -> {"From _Natan Arie Consigli_, Dec 20 2019: (Start)", "a(1) = 1: with two nodes the only viable option is the triple edged path multigraph.", "a(2) = 4: with four nodes we have two cases: the tetrahedral graph and the square graph with single and double edges on opposite sides. (End)"},
 "CrossReferences" -> {"Column k=3 of A328682 (table of k-regular n-node multigraphs).", "Cf. A129416, A005967 (loops allowed), A129417, A129419, A129421, A129423, A129425, A002851 (no multiedges)."},
 "Keywords" -> {"nonn", "hard", "more"},
 "Offset" -> {1, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _Brendan McKay_, Apr 15 2007", "a(13)-a(20) from _Andrew Howroyd_, Mar 19 2020"},
 "MathematicaCode" -> {},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "Unknown" -> {"(nauty) for n in {1..10}; do geng -cqD3 $[2*$n] | multig -ur3; done # _Sean A. Irvine_, Sep 24 2015"}
|>,
 "CrossReferenceIDs" -> {"A002851", "A005967", "A129416", "A129417", "A129419", "A129421", "A129423", "A129425", "A328682"},
 "LLMComment" -> "Number of isomorphism classes of connected 3-regular loopless multigraphs on 2 n vertices; no Mathematica code given, and available code relies on external graph generation/multigraph isomorph rejection (nauty/joeis) not directly reimplementable here with confidence.",
 "SequenceClassification" -> "Combinatorial",
 "PureFunction" -> Missing["NotAvailable"]
|>