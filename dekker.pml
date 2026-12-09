bool b[2];
byte k;
bool request[2];
bool cs[2];

proctype P(byte i) {
	byte j = 1-i;
	do
	:: request[i] = true;
		b[i] = true;
		do
		:: b[j] ->
			if
			:: k == j ->
				b[i] = false;
				do
				:: k == j -> skip
				:: else -> break
				od;
				b[i] = true
			:: else -> skip
			fi
		:: else -> break
		od;
		cs[i] = true;
		assert(!cs[j]);
		skip;
		cs[i] = false;
		k = j;
		b[i] = false;
		request[i] = false
	od
}

init {
	atomic {
		if :: k = 0 :: k = 1 fi;
		run P(0);
		run P(1)
	}
}

ltl mutex { [] (!(cs[0] && cs[1])) }
ltl live0 { [] (request[0] -> <> cs[0]) }
ltl live1 { [] (request[1] -> <> cs[1]) }