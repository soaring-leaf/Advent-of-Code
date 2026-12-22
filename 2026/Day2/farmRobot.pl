#!/usr/bin/perl
use warnings;
use strict;

my @instr; # array of instructions
my $pattern = 'roygbv'; # repeating pattern for robot to traverse with each step
my $distPattern = 'rvbgyo'; # max distance sequence for steps
my %positions = (0 => 'r',1 => 'o',2 => 'y',3 => 'g',4 => 'b',5 => 'v'); # value in each position
my %instrCount; # Hash to count the number of each instruction step
my $distTraveled = 0; # distance the robot travels for the given instructions
my $maxDist = 0; # Maximum distance we can get the robot to travel with the given steps
my $index = 0; # robot position in the pattern
my $test = 'roygbvroygbvroygbv'; # test steps

open(INPUT,"<","input.txt") or die "Can't open Input.txt $!";

while(<INPUT>) {
    chomp;
    @instr = split('',$_);
    #@instr = split('',$test);
}

close(INPUT);

# Part 1 - Process instructions as is

foreach my $move (@instr) {
    my $nextIndex = index($pattern,$move);
    my $curr = $positions{$index};
    
    if($curr eq $move) {
        $distTraveled += 6;
    } elsif($index < $nextIndex) {
        $distTraveled += ($nextIndex - $index);
    } else {
        $distTraveled += ((length($pattern) - $index) + $nextIndex);
    }
    
    $index = $nextIndex;
}

# Part 2 make the robot go as far as possible by rearranging the given instructions
$index = 0; # reset starting index

foreach my $step (@instr) {
    if(exists $instrCount{$step}) {
        $instrCount{$step}++;
    } else {
        $instrCount{$step} = 1;
    }
}

for(my $i = 0; $i < length($distPattern); $i++) {
    my $letterStep = substr($distPattern, $i, 1);

    if($maxDist == 0) {
        $maxDist = $instrCount{$letterStep} * 6;
    } elsif(!(exists $instrCount{$letterStep})) {
        $maxDist--;
    } else {
        $maxDist += 5 + (($instrCount{$letterStep}-1) * 6);
    }
}

# Part 1 - Output Result
print "Part 1 - Total distance the robot will travel: $distTraveled\n";

# Part 2 - Output Result

print "Part 2 - Max distance the robot will travel: $maxDist\n";

exit(0);
#==========================================================================