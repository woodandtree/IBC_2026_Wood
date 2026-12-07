Question 3ABC
PS C:\Users\woodZ> ssh woodzoe@tinkercliffs.arc.vt.edu

[woodzoe@tinkercliffs2 ~]$ pwd
/home/woodzoe
[woodzoe@tinkercliffs2 ~]$ cd /scratch/marquezlab/BIOL2214/
[woodzoe@tinkercliffs2 BIOL2214]$ ls
Alexei_Clark_A2       KaitlynNichols   software
download_clean_qc.sh  KathyPorras      Sydney_Omo
Gomez                 PraveenKumar_A2  SylviaHieber
GrantDyeA2            R_Marquez
IndigoBW              SampleList.txt
[woodzoe@tinkercliffs2 BIOL2214]$ mkdir woodzoe_A2
[woodzoe@tinkercliffs2 BIOL2214]$ ls
Alexei_Clark_A2       KaitlynNichols   software
download_clean_qc.sh  KathyPorras      Sydney_Omo
Gomez                 PraveenKumar_A2  SylviaHieber
GrantDyeA2            R_Marquez        woodzoe_A2
IndigoBW              SampleList.txt
[woodzoe@tinkercliffs2 BIOL2214]$ cd woodzoe_A2/
[woodzoe@tinkercliffs2 woodzoe_A2]$ for sample in `cat SampleList.txt;
> do
> sbatch --account biol2214\ --cpus-per-task 2 --mem 8G\ --export sample=$sample download_clean_qc.sh
> ^C
[woodzoe@tinkercliffs2 woodzoe_A2]$ for sample in `cat SampleList.txt`;
> do
> sbatch --cpus-per-task 2 --mem 8G --export sample=$sample download_clean_qc.sh
> done
cat: SampleList.txt: No such file or directory
[woodzoe@tinkercliffs2 woodzoe_A2]$ for sample in `cat ../SampleList.txt`; do sbatch --cpus-per-task 2 --mem 8G --export sample=$sample ../download_clean_qc.sh; done
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
sbatch: error: You must specify an account using the '--account=<accountname>' option.
sbatch: error: See your accounts at: https://coldfront.arc.vt.edu/allocation/
sbatch: error: Batch job submission failed: Unspecified error
[woodzoe@tinkercliffs2 woodzoe_A2]$ for sample in `cat ../SampleList.txt`; do sbatch --biol2214 --cpus-per-task 2 --mem 8G --export s
ample=$sample ../download_clean_qc.sh; done
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
sbatch: unrecognized option '--biol2214'
Try "sbatch --help" for more information
[woodzoe@tinkercliffs2 woodzoe_A2]$ for sample in `cat ../SampleList.txt`; do sbatch --account biol2214 --cpus-per-task 2 --mem 8G --
export sample=$sample ../download_clean_qc.sh; done
Submitted batch job 9363102
Submitted batch job 9363103
Submitted batch job 9363104
Submitted batch job 9363105
Submitted batch job 9363106
Submitted batch job 9363107
Submitted batch job 9363108
Submitted batch job 9363109
Submitted batch job 9363110
Submitted batch job 9363111
Submitted batch job 9363112
Submitted batch job 9363113
Submitted batch job 9363114
Submitted batch job 9363115
Submitted batch job 9363116
Submitted batch job 9363117
Submitted batch job 9363118
Submitted batch job 9363119
Submitted batch job 9363120
Submitted batch job 9363121
Submitted batch job 9363122
Submitted batch job 9363123
Submitted batch job 9363124
Submitted batch job 9363125
Submitted batch job 9363126
Submitted batch job 9363127
Submitted batch job 9363128
Submitted batch job 9363129
Submitted batch job 9363130
Submitted batch job 9363131
Submitted batch job 9363132
Submitted batch job 9363133
Submitted batch job 9363134
Submitted batch job 9363135
Submitted batch job 9363136
Submitted batch job 9363137
Submitted batch job 9363138
Submitted batch job 9363139
Submitted batch job 9363140
Submitted batch job 9363141
Submitted batch job 9363142
Submitted batch job 9363143
Submitted batch job 9363144
Submitted batch job 9363145
Submitted batch job 9363146
Submitted batch job 9363147
Submitted batch job 9363148
Submitted batch job 9363149
Submitted batch job 9363150
Submitted batch job 9363151
Submitted batch job 9363152
Submitted batch job 9363153
Submitted batch job 9363154
Submitted batch job 9363155
Submitted batch job 9363156
Submitted batch job 9363157
Submitted batch job 9363158
Submitted batch job 9363159
[woodzoe@tinkercliffs2 woodzoe_A2]$ squeue
             JOBID PARTITION     NAME     USER ST       TIME  NODES NODELIST(REASON)
           9363159  normal_q download  woodzoe PD       0:00      1 (None)
           9363158  normal_q download  woodzoe PD       0:00      1 (None)
           9363157  normal_q download  woodzoe PD       0:00      1 (None)
           9363156  normal_q download  woodzoe PD       0:00      1 (None)
           9363155  normal_q download  woodzoe PD       0:00      1 (None)
           9363154  normal_q download  woodzoe PD       0:00      1 (None)
           9363153  normal_q download  woodzoe PD       0:00      1 (None)
           9363152  normal_q download  woodzoe PD       0:00      1 (None)
           9363151  normal_q download  woodzoe PD       0:00      1 (None)
           9363150  normal_q download  woodzoe PD       0:00      1 (None)
           9363149  normal_q download  woodzoe PD       0:00      1 (None)
           9363148  normal_q download  woodzoe PD       0:00      1 (None)
           9363147  normal_q download  woodzoe PD       0:00      1 (None)
           9363146  normal_q download  woodzoe PD       0:00      1 (None)
           9363145  normal_q download  woodzoe PD       0:00      1 (None)
           9363144  normal_q download  woodzoe PD       0:00      1 (None)
           9363143  normal_q download  woodzoe PD       0:00      1 (None)
           9363142  normal_q download  woodzoe PD       0:00      1 (None)
           9363141  normal_q download  woodzoe PD       0:00      1 (None)
           9363140  normal_q download  woodzoe PD       0:00      1 (None)
           9363139  normal_q download  woodzoe PD       0:00      1 (None)
           9363138  normal_q download  woodzoe PD       0:00      1 (None)
           9363137  normal_q download  woodzoe PD       0:00      1 (None)
           9363136  normal_q download  woodzoe PD       0:00      1 (None)
           9363135  normal_q download  woodzoe PD       0:00      1 (None)
           9363134  normal_q download  woodzoe PD       0:00      1 (None)
           9363133  normal_q download  woodzoe PD       0:00      1 (None)
           9363132  normal_q download  woodzoe PD       0:00      1 (None)
           9363131  normal_q download  woodzoe PD       0:00      1 (None)
           9363130  normal_q download  woodzoe PD       0:00      1 (None)
           9363129  normal_q download  woodzoe PD       0:00      1 (None)
           9363128  normal_q download  woodzoe PD       0:00      1 (None)
           9363127  normal_q download  woodzoe PD       0:00      1 (None)
           9363126  normal_q download  woodzoe PD       0:00      1 (None)
           9363125  normal_q download  woodzoe PD       0:00      1 (None)
           9363124  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363123  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363122  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363121  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363120  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363119  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363118  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363117  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363116  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363115  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363114  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363113  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363112  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363111  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363110  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363109  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363108  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363107  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363106  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363105  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363104  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363103  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363102  normal_q download  woodzoe PD       0:00      1 (Priority)
[woodzoe@tinkercliffs2 woodzoe_A2]$ squeue
             JOBID PARTITION     NAME     USER ST       TIME  NODES NODELIST(REASON)
           9363159  normal_q download  woodzoe PD       0:00      1 (None)
           9363158  normal_q download  woodzoe PD       0:00      1 (None)
           9363157  normal_q download  woodzoe PD       0:00      1 (None)
           9363156  normal_q download  woodzoe PD       0:00      1 (None)
           9363155  normal_q download  woodzoe PD       0:00      1 (None)
           9363154  normal_q download  woodzoe PD       0:00      1 (None)
           9363153  normal_q download  woodzoe PD       0:00      1 (None)
           9363152  normal_q download  woodzoe PD       0:00      1 (None)
           9363151  normal_q download  woodzoe PD       0:00      1 (None)
           9363150  normal_q download  woodzoe PD       0:00      1 (None)
           9363149  normal_q download  woodzoe PD       0:00      1 (None)
           9363148  normal_q download  woodzoe PD       0:00      1 (None)
           9363147  normal_q download  woodzoe PD       0:00      1 (None)
           9363146  normal_q download  woodzoe PD       0:00      1 (None)
           9363145  normal_q download  woodzoe PD       0:00      1 (None)
           9363144  normal_q download  woodzoe PD       0:00      1 (None)
           9363143  normal_q download  woodzoe PD       0:00      1 (None)
           9363142  normal_q download  woodzoe PD       0:00      1 (None)
           9363141  normal_q download  woodzoe PD       0:00      1 (None)
           9363140  normal_q download  woodzoe PD       0:00      1 (None)
           9363139  normal_q download  woodzoe PD       0:00      1 (None)
           9363138  normal_q download  woodzoe PD       0:00      1 (None)
           9363137  normal_q download  woodzoe PD       0:00      1 (None)
           9363136  normal_q download  woodzoe PD       0:00      1 (None)
           9363135  normal_q download  woodzoe PD       0:00      1 (None)
           9363134  normal_q download  woodzoe PD       0:00      1 (None)
           9363133  normal_q download  woodzoe PD       0:00      1 (None)
           9363132  normal_q download  woodzoe PD       0:00      1 (None)
           9363131  normal_q download  woodzoe PD       0:00      1 (None)
           9363130  normal_q download  woodzoe PD       0:00      1 (None)
           9363129  normal_q download  woodzoe PD       0:00      1 (None)
           9363128  normal_q download  woodzoe PD       0:00      1 (None)
           9363127  normal_q download  woodzoe PD       0:00      1 (None)
           9363126  normal_q download  woodzoe PD       0:00      1 (None)
           9363125  normal_q download  woodzoe PD       0:00      1 (None)
           9363124  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363123  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363122  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363121  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363120  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363119  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363118  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363117  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363116  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363115  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363114  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363113  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363112  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363111  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363110  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363109  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363108  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363107  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363106  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363105  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363104  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363103  normal_q download  woodzoe PD       0:00      1 (Priority)
           9363102  normal_q download  woodzoe PD       0:00      1 (Priority)
[woodzoe@tinkercliffs2 woodzoe_A2]$
>
> [woodzoe@tinkercliffs2 woodzoe_A2]$ ls *.log | wc -l
45
[woodzoe@tinkercliffs2 woodzoe_A2]$ ls *.log | wc -l
55
> [woodzoe@tinkercliffs2 woodzoe_A2]$ ls *.log | wc -l
58
[woodzoe@tinkercliffs2 woodzoe_A2]$ ls
> 
