"""
$(README)
"""
module EconFunctions

export log_logistic_share, inv_log_logistic_share

using DocStringExtensions
using LogExpFunctions

"""
$(SIGNATURES)

`log(logistic(q))`. Mapping a real argument to [0,1], then taking the log.

Note that `exp(log_logistic_share(q)) + exp(log_logistic_share(-q)) ≈ 1`, so this can be
used for the complement share too, just using - the argument.
"""
log_logistic_share(q) = -log1pexp(-q)

inv_log_logistic_share(s) = -logexpm1(-s)

end # module
