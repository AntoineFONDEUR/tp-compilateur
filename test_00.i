;/ decl...
n	DS	1
	PUSH	n
	PUSH	100
	STORE
;/ decl arr...
est_premier	DS	100
;/ decl...
i	DS	1
	PUSH	i
	PUSH	0
	STORE
;/ while...
end_44	EQU *
;/ use...
	PUSH	n
	LOAD
;/ use...
	PUSH	i
	LOAD
	SUB
	BGZ	true_42
	PUSH	end_43
	GOTO
true_42	EQU *
;/ affec arr...
	PUSH	est_premier
;/ use...
	PUSH	i
	LOAD
	ADD
	PUSH	1
	STORE
;/ affec...
	PUSH	i
;/ use...
	PUSH	i
	LOAD
	PUSH	1
	ADD
	STORE
	PUSH	end_44
	GOTO
end_43	EQU *
;/ affec arr...
	PUSH	est_premier
	PUSH	0
	ADD
	PUSH	0
	STORE
;/ affec arr...
	PUSH	est_premier
	PUSH	1
	ADD
	PUSH	0
	STORE
;/ decl arr...
l	DS	100
;/ decl...
j	DS	1
	PUSH	j
	PUSH	2
	STORE
;/ while...
end_52	EQU *
;/ use...
	PUSH	n
	LOAD
;/ use...
	PUSH	j
	LOAD
;/ use...
	PUSH	j
	LOAD
	MUL
	SUB
	BGZ	true_50
	PUSH	end_51
	GOTO
true_50	EQU *
;/ if...
;/ use arr...
	PUSH	est_premier
;/ use...
	PUSH	j
	LOAD
	ADD
	LOAD
	BGZ	true_48
	PUSH	end_49
	GOTO
true_48	EQU *
;/ affec arr...
	PUSH	l
;/ use...
	PUSH	j
	LOAD
	ADD
;/ use...
	PUSH	j
	LOAD
	STORE
;/ while...
end_47	EQU *
;/ use...
	PUSH	n
	LOAD
;/ use arr...
	PUSH	l
;/ use...
	PUSH	j
	LOAD
	ADD
	LOAD
;/ use...
	PUSH	j
	LOAD
	MUL
	SUB
	BGZ	true_45
	PUSH	end_46
	GOTO
true_45	EQU *
;/ affec arr...
	PUSH	est_premier
;/ use arr...
	PUSH	l
;/ use...
	PUSH	j
	LOAD
	ADD
	LOAD
;/ use...
	PUSH	j
	LOAD
	MUL
	ADD
	PUSH	0
	STORE
;/ affec arr...
	PUSH	l
;/ use...
	PUSH	j
	LOAD
	ADD
;/ use arr...
	PUSH	l
;/ use...
	PUSH	j
	LOAD
	ADD
	LOAD
	PUSH	1
	ADD
	STORE
	PUSH	end_47
	GOTO
end_46	EQU *
end_49	EQU *
;/ affec...
	PUSH	j
;/ use...
	PUSH	j
	LOAD
	PUSH	1
	ADD
	STORE
	PUSH	end_52
	GOTO
end_51	EQU *
;/ decl...
k	DS	1
	PUSH	k
	PUSH	0
	STORE
;/ while...
end_57	EQU *
;/ use...
	PUSH	n
	LOAD
;/ use...
	PUSH	k
	LOAD
	SUB
	BGZ	true_55
	PUSH	end_56
	GOTO
true_55	EQU *
;/ if...
;/ use arr...
	PUSH	est_premier
;/ use...
	PUSH	k
	LOAD
	ADD
	LOAD
	BGZ	true_53
	PUSH	end_54
	GOTO
true_53	EQU *
;/ print...
;/ use...
	PUSH	k
	LOAD
	OUT
end_54	EQU *
;/ affec...
	PUSH	k
;/ use...
	PUSH	k
	LOAD
	PUSH	1
	ADD
	STORE
	PUSH	end_57
	GOTO
end_56	EQU *
	STOP

