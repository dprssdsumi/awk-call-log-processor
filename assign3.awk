BEGIN {
    FS = ","
    total = 0
}

{
    for (i = 1; i <= NF; i++) {
        gsub(/^[ \t"]+|[ \t"]+$/, "", $i)
    }

    call_id   = $1
    timestamp = $2
    problem   = $3
    address   = $4
    division  = $5

    date = substr(timestamp, 1, 10)

    total++

    if (!(date in first_time) || timestamp < first_time[date]) {
        first_time[date] = timestamp
        first_call[date] = call_id "," timestamp "," problem "," address "," division
    }
    if (!(date in last_time) || timestamp > last_time[date]) {
        last_time[date] = timestamp
        last_call[date] = call_id "," timestamp "," problem "," address "," division
    }

    dates[date] = 1

    problem_count[problem]++
    division_count[division]++
}

END {
    print "Total calls = " total
    print ""

    n = 0
    for (d in dates) date_list[n++] = d

    for (i = 0; i < n - 1; i++) {
        for (j = 0; j < n - i - 1; j++) {
            if (date_list[j] > date_list[j+1]) {
                tmp = date_list[j]
                date_list[j] = date_list[j+1]
                date_list[j+1] = tmp
            }
        }
    }

    for (i = 0; i < n; i++) {
        d = date_list[i]
        print "Date: " d
        print "First call: " first_call[d]
        print "Last call: " last_call[d]
        print ""
    }

    print "Per-problem totals:"
    for (p in problem_count) {
        print "  " p ": " problem_count[p]
    }
    print ""

    print "Per-division totals:"
    for (d in division_count) {
        print "  " d ": " division_count[d]
    }
}
