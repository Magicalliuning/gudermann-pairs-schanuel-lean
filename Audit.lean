module

public import GudermannPairs.Classification
public import GudermannPairs.Consequences
public import GudermannPairs.ExpExample

/-!
# Kernel Axiom Audit for Gudermann Pairs Classification (`arXiv:2612.03572v1`)

Guards `#print axioms` strictly to `[propext, Classical.choice, Quot.sound]`.
-/

@[expose] public section

namespace Audit

/-- info: 'GudermannPairs.independent_pi_y_exp' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms GudermannPairs.independent_pi_y_exp

/-- info: 'GudermannPairs.not_both_algebraic' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms GudermannPairs.not_both_algebraic

/-- info: 'GudermannPairs.x_trans_of_scaled_alg' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms GudermannPairs.x_trans_of_scaled_alg

/-- info: 'GudermannPairs.classification' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms GudermannPairs.classification

/-- info: 'GudermannPairs.mean_point' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms GudermannPairs.mean_point

/-- info: 'GudermannPairs.scaled_iff' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms GudermannPairs.scaled_iff

/-- info: 'GudermannPairs.at_most_one' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms GudermannPairs.at_most_one

/-- info: 'GudermannPairs.gd_pi' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms GudermannPairs.gd_pi

/-- info: 'GudermannPairs.gd_e' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms GudermannPairs.gd_e

end Audit
