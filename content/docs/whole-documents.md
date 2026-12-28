---
title: Annotating whole documents
description: Prepare, launch, check and undo a job that annotates a whole manuscript or album with one instruction in MMU, with a full worked example.
weight: 90
---

A **background job** gives the same instruction to the assistant for every page of a manifest. It works alone while you do something else, and leaves drafts for you to check.

It is part of the Pro and Max plans, and uses their [AI credit](../../pricing/#ai-credit).

## Before you start

1. **Try on one page.** Open a typical page and ask the assistant what you plan to ask for the whole document. Correct your sentence until the result suits you.
2. **Try on a difficult page** too: stained, crowded, or in another hand.
3. **Write the rules that never change** (transcription, tags, language) in the [project's instructions](../assistant/#give-the-assistant-your-rules).
4. **Launch a short range first**, ten pages or so, and check it before the rest.

## Write a good instruction

| Rule | Example |
|---|---|
| **Say what to annotate** | "each plant drawn on the page", not "the interesting things" |
| **Say what to write** | "its name as written in the caption, then its common name in English" |
| **Give the exact tags** | `Tag it "plant"` |
| **Say what to leave out** | "Skip the page numbers and the library stamp" |
| **Say what to do when there is nothing** | "If the page has no plant, write nothing" |

One instruction, one task: a job for the plants, another for the marginal notes. Each is easier to check, and to undo.

## Launch the job

{{< numbered >}}

### Open the window

In the project, open the assistant and click **Background job: annotate a whole manifest**.

### Fill it in

Choose the **manifest**, give the job a name, and write your **instructions**, up to 4,000 characters.

### Estimate

Click **Estimate**. MMU shows the number of pages and the likely cost. Choose **From canvas** and **To canvas** if you want only a part, up to 1,000 pages at a time.

### Start

Click **Start**. You can close the panel, change project or close the browser. A ring on the right edge shows the progress.

{{< /numbered >}}

{{< screenshot src="job.webp" alt="The Background job window in MMU, with a manifest chosen and an instruction written" caption="The window where you prepare a job." >}}

The estimate is an average per page. Pages full of text cost more, nearly empty ones less.

## Check the drafts

When the job ends, click **Review them**, or open **Annotations**, then **To review**.

1. Read the ones marked **Check carefully** first: they come first in the list.
2. Look at a good sample of the others beside the image.
3. If the sample is right, click **Accept all confident**. If the same error comes back, correct the instruction rather than each draft.

## Stop or undo

- **Stop** ends the job. The drafts already written are kept.
- **Annotations**, then **Assistant runs** lists every job, with its instruction and what became of its drafts.
- **Revert the run** deletes what the job wrote, accepted annotations included. Those a person corrected are kept, unless you tick the box to delete them too.

## Example: the plants of a herbal

The document is a [15th-century herbal](../getting-started/#find-a-document) of 126 pages, with plants drawn on most pages and later notes in the margins. The aim: each plant located, named and tagged.

{{< numbered >}}

### Try on one page

Open folio 25r, a strawberry, and ask:

> Draw a rectangle around each plant and give its name.

Compare the draft with what you need. Is the name in Latin or in English? Is there a tag? The question didn't say, so make it precise:

> Draw a rectangle around each plant drawn on the page. Write its name as in the caption, in italics, then its common name in English. Tag it "plant". If the caption can't be read, say so. If there is no plant, write nothing.

### Launch a short range

Launch a job with this instruction from folio 21r to folio 39r, and check every draft. Look for errors that come back. If roots are annotated as separate plants, for example, add: *A plant and its roots are one drawing.*

Then click **Revert the run**, and launch the same range again.

### Launch the whole document

Click **Estimate**, look at the cost, and start.

### Check

Begin with the drafts marked **Check carefully**. Then compare a sample of the others with the image. If it is right, click **Accept all confident**.

### Use the result

On **Annotations**, filter by the tag "plant": every plant accepted is there, one click away from its page.

{{< /numbered >}}

## Limits

- The assistant works page by page: it doesn't compare pages with each other during a job.
- Old handwriting, damaged pages and very small details give more errors.
- If your AI credit runs out, the job ends and its drafts are kept. Start again later from the page where it stopped.
