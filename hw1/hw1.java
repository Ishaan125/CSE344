/*
 * Copyright ©2025 James Wilcox.  All rights reserved.  Permission is
 * hereby granted to students registered for University of Washington
 * CSE 344, CSE 414, and CSED 514 / DATA 514 solely for purposes of
 * the course.  No other use, copying, distribution, or modification
 * is permitted without prior written consent. Instructors interested
 * in reusing these course materials should contact the author.
 */

import java.util.*;

class Edge {
    public final int source;
    public final int destination;

    public Edge(int source, int destination) {
        this.source = source;
        this.destination = destination;
    }

    @Override
    public String toString() {
        return "(" + this.source + ", " + this.destination + ")";
    }
}


public class hw1 {
    
    public static List<Integer> sourcesNoDups(List<Edge> edges) {
        // Returns a list of unique source values; ordering doesn't matter.
        // This question is analogous to HW1's Q2.5.

        Set<Integer> sources = new HashSet<>();
        for (Edge edge : edges) {
            sources.add(edge.source);
        }
        return new ArrayList<>(sources);
    }

    public static List<Edge> edgesWithSmallerSource(List<Edge> edges) {
        // Return edges where source < destination, sorted by destination.
        // This question is analogous to HW1's Q2.7.

        List<Edge> res = new ArrayList<>();
        for (Edge edge : edges) {
            if (edge.source < edge.destination) {
                res.add(edge);
            }
        }
        Collections.sort(res, Comparator.comparingInt(e -> e.destination));
        return res;
    }

    public static void main(String[] args) {
        List<Edge> edges = new ArrayList<>();
        edges.add(new Edge(11, 6));
        edges.add(new Edge(2, 26));
        edges.add(new Edge(2, 4));
        edges.add(new Edge(5, 5));

        System.out.println(edges);

        List<Integer> srcs = sourcesNoDups(edges);
        Collections.sort(srcs, (i1, i2) -> i1-i2);
        System.out.println(srcs);

        System.out.println(edgesWithSmallerSource(edges));
        System.out.println(edges);
    }
}

// Expected output:
//
// [(11, 6), (2, 26), (2, 4), (5, 5)]
// [2, 5, 11]   
// [(2, 4), (2, 26)]
// [(11, 6), (2, 26), (2, 4), (5, 5)]
//
//
// Your code will be tested on other data, too, not just the provided main
// method, so please don't hard code the answers.
