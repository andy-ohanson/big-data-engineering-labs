# Apache Pig Data Transformation

I used Apache Pig to turn unstructured text into word counts, stored the batch output in the Hadoop Distributed File System (HDFS) and queried it through Hive. In Apache Zeppelin, I joined the counts to frequency ranges with Spark SQL. **13 words appeared more than eight times.** The most frequent was `the`, with 45 occurrences.

[Zeppelin execution report (3 pages)](reports/pigAssignment.pdf) · [Pig Latin commands](screenshots/01-pig-latin.png) · [Final table, top](screenshots/10-join-top.png) · [Final table, bottom](screenshots/11-join-bottom.png)

## Batch transformation

I used `TextLoader` to read each line, `TOKENIZE` and `FLATTEN` to produce word records, then filtered, grouped and counted them. The Pig shell reported a `chararray` word and a `long` count. These statements are transcribed from the original captures.

```pig
A = LOAD '/user/maria_dev/pigassignment/input/3wishes.txt' USING TextLoader() AS (line:chararray);
DESCRIBE A;
B = FOREACH A GENERATE FLATTEN(TOKENIZE(line)) AS word;
C = FILTER B BY  word MATCHES '\\w+';
D = GROUP C BY word;
E = FOREACH D GENERATE group AS Word, COUNT(C) AS Count;
F = ORDER E BY Count DESC;
DESCRIBE F;
DUMP F;
STORE F INTO '/user/maria_dev/pigassignment/word_count' USING PigStorage(',');
```

The [HDFS listing](screenshots/03-hdfs-output.png) shows `_SUCCESS` and a single `part-r-00000` file. I mapped the comma-delimited output to the external Hive table `default.wishes` with `word STRING` and `word_count BIGINT`.

## Classification results

I loaded the four lookup ranges into a PySpark DataFrame, registered `dfview` and used an inclusive `BETWEEN` join. The query kept counts strictly above eight and sorted them in descending order. I checked the displayed rows against the original counts and lookup ranges.

| Label | Count range | Words shown | Example |
| --- | ---: | ---: | --- |
| High Trending | 31–1,000 | 1 | `the` (45) |
| Trending | 21–30 | 1 | `of` (22) |
| Noticed | 11–20 | 7 | `a` (17) |
| Blip | 1–10 | 4 | `woodcutter` (9) |

The labels describe frequency within one text. The batch has no time dimension. Case matters here. The [Pig output](screenshots/02-counts-and-store.png) shows `The` separately at eight occurrences, which falls outside the final selection.

## Execution evidence

| Step | Original captures | Recorded result |
| --- | --- | --- |
| Pig processing | [Commands](screenshots/01-pig-latin.png) · [Counts and storage](screenshots/02-counts-and-store.png) · [HDFS](screenshots/03-hdfs-output.png) | Sorted counts and successful output write. |
| Hive integration | [External table definition](screenshots/04-hive-external-table.png) · [Hive preview](screenshots/05-hive-preview.png) | The first visible counts match the Pig output. |
| Zeppelin | [Hive read](screenshots/06-zeppelin-wishes.png) · [CSV and schema](screenshots/07-trending-schema.png) · [Temporary view](screenshots/08-temporary-view.png) · [View query](screenshots/09-view-rows.png) | Spark read the word counts and returned all four lookup ranges. |
| Spark SQL | [Query and top rows](screenshots/10-join-top.png) · [Lower rows](screenshots/11-join-bottom.png) | The two overlapping views show 13 distinct rows across four labels. |

The notebook print clips some query text and table columns. The screenshots preserve the wider view, including the lower rows. The third PDF page contains an empty `READY` paragraph. The evidence covers the eight requested captures, but the source folder lacked the separate in-class exercise and a standalone Pig script.

The portfolio copies mask student and infrastructure identifiers. Both source datasets and the original submission documents remain private. I reviewed the saved evidence without rerunning the coursework.
