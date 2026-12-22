#!/usr/bin/perl
use warnings;
use strict;

my %ids; # hash of all the container Ids
my $mostCommonProduct = 1; # Product of the 3 most common Ids
my $leastCommonProduct = 1; # Product of the 3 least common Ids

open(INPUT,"<","input.txt") or die "Can't open Input.txt $!";

while(<INPUT>) {
    chomp;
    
    if(exists $ids{$_}) {
        $ids{$_}++;
    } else {
        $ids{$_} = 1;
    }
}

close(INPUT);

my $count = 0;
my $totalCount = keys %ids;

foreach my $currId (sort {$ids{$b} <=> $ids{$a}} keys %ids) {
    if($count < 3) { # Top 3 Ids
        $mostCommonProduct = $mostCommonProduct * $currId;
    } elsif(($totalCount - $count) < 4) {
        $leastCommonProduct = $leastCommonProduct * $currId;
    }
    $count++;
}

# Part 1 - Output Result
print "Part 1 - Result from 3 most common IDs multiplied: $mostCommonProduct\n";

# Part 2 - Output Result

print "Part 2 - Result from 3 least common IDs multiplied: $leastCommonProduct\n";

exit(0);
#==========================================================================
