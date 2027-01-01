# HBase product reviews

I built a `reviews` table in HBase 1.1.2 on a Hadoop sandbox. I used row keys to retrieve individual reviews, filtered by reviewer name and checked how a rating changed across two cell versions.

| Row key | Reviewer | Product | Final rating |
| --- | --- | --- | ---: |
| 101 | Chris | hat | 5 |
| 112 | Tina | vest | 4 |
| 133 | Helen | vest | 4 |

## Implementation

The [original command sequence](scripts/hbase_commands.txt) covers all ten tasks. I started HBase in Ambari and used HBase Shell for table operations. I disabled the table to change the version limits, then enabled it and verified the schema.

| Column family | Example qualifiers | Maximum versions |
| --- | --- | ---: |
| `summary` | `product`, `rating` | 3 |
| `reviewer` | `name`, `location` | 2 |
| `details` | `comment`, `tip` | 2 |

I inserted row 101 interactively. For the batch load, I copied the course-supplied `hbasedata.txt` from HDFS to the local shell and ran it with `hbase shell ~/hbasedata.txt`. Its eight writes populated rows 112 and 133. That file stays private. Repeating the load requires an authorized copy and a fresh sandbox.

## Recorded evidence

These are original sandbox screenshots in task order. Masks cover the student identifier, console URL and private addresses. The captures retain earlier attempts and the original spelling of the review text.

**1.** The new table appeared in the table list with three column families.

![The new table appeared in the table list with three column families.](screenshots/01-create.png)

**2.** The disabled-state check returned true.

![The disabled-state check returned true.](screenshots/02-disable.png)

**3.** After correcting the syntax, the schema showed version limits of two, two and three.

![After correcting the syntax, the schema showed version limits of two, two and three.](screenshots/03-versions.png)

**4.** The enabled-state check returned true and the new limits persisted.

![The enabled-state check returned true and the new limits persisted.](screenshots/04-enable.png)

**5.** A lookup of row 101 returned the product hat.

![A lookup of row 101 returned the product hat.](screenshots/05-first-product.png)

**6.** The first scan returned one row.

![The first scan returned one row.](screenshots/06-first-scan.png)

**7.** The intermediate lookup showed Chris’s rating of 5 and the comment Great Value.

![The intermediate lookup showed Chris’s rating of 5 and the comment Great Value.](screenshots/07-chris-review.png)

**8.** The scan after the batch load returned three rows. The final comment spelling was Greate Value.

![The scan after the batch load returned three rows. The final comment spelling was Greate Value.](screenshots/08-loaded-rows.png)

**9.** The value filter selected Tina’s row 112. Projecting reviewer names returned all three reviewers.

![The value filter selected Tina’s row 112. Projecting reviewer names returned all three reviewers.](screenshots/09-filter.png)

**10.** The update changed Tina’s rating to 4. The scan still returned three rows.

![The update changed Tina’s rating to 4. The scan still returned three rows.](screenshots/10-rating-update.png)

**11.** The version query requested up to three values and returned two, with 4 newer than 5.

![The version query requested up to three values and returned two, with 4 newer than 5.](screenshots/11-cell-history.png)

The final lookup demonstrates version retention for one cell. The configured limit of three is a maximum. The two recorded versions show the update history for this example.
