// num_comm_params=0
// num_mand_comm_params=0
// num_opt_comm_params=0

// git_link=https://github.com//blob///go/~/go/src/nicolasdilley/gomela-ase21/source/main.go#L32
typedef Wgdef {
	chan update = [0] of {int};
	chan wait = [0] of {int};
	int Counter = 0;}



init { 
	chan child_main320 = [1] of {int};
	run main32(child_main320);
	run receiver(child_main320)
stop_process:skip
}

proctype main32(chan child) {
	bool closed; 
	int i;
	bool state;
	int num_msgs;
	chan child_cliente221 = [1] of {int};
	chan child_cliente220 = [1] of {int};
	Wgdef wg;
	run wgMonitor(wg);
	wg.update!2;
	run cliente22(wg,child_cliente220);
	run receiver(child_cliente220);
	run cliente22(wg,child_cliente221);
	run receiver(child_cliente221);
	wg.wait?0;
	stop_process: skip;
	child!0
}
proctype cliente22(Wgdef wg;chan child) {
	bool closed; 
	int i;
	bool state;
	int num_msgs;
		defer1: skip;
	wg.update!-1;
	stop_process: skip;
	child!0
}

 /* ================================================================================== */
 /* ================================================================================== */
 /* ================================================================================== */ 
proctype wgMonitor(Wgdef wg) {
int i;
do
	:: wg.update?i ->
		wg.Counter = wg.Counter + i;
		assert(wg.Counter >= 0)
	:: wg.Counter == 0 ->
end: if
		:: wg.update?i ->
			wg.Counter = wg.Counter + i;
			assert(wg.Counter >= 0)
		:: wg.wait!0;
	fi
od
}

proctype receiver(chan c) {
c?0
}

