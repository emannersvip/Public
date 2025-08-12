#!/bin/bash

# Parse command-line arguments
VERBOSE=false
if [[ "$1" == '--verbose' ]]; then
	VERBOSE=true
fi

#farray=('compute001','compute002','compute003','compute04')
farray=('compute001','compute002','compute003','compute004')
prefix_final=''

IFS=',' read -r -a FA <<< "$farray"

# Begin 'i' at 1 instead of 0 since we rather not compare the source string vs itself
# as that would give us a flase number of matchin characters, as they all would match.
for ((i = 1; i < ${#FA[@]}; i++)); do
	$VERBOSE && echo ${FA[$i]}
  prefix_working=''
	for ((j = 0; j < ${#FA[0]}; j++)); do
		chara=${FA[0]:$j:1}
		charb=${FA[$i]:$j:1}
		if [ $charb == $chara ]; then
			$VERBOSE && echo "Same: $charb - $chara"
			prefix_working=${prefix_working}${chara}
		else
			$VERBOSE && echo "Diff: $charb - $chara"
			if [ i==1 ]; then prefix_final=${prefix_working}; fi
			break
		fi
	done
	if [ ${#prefix_working} -lt ${#prefix_final} ]; then prefix_final=${prefix_working}; fi 
done

echo ${prefix_final}
