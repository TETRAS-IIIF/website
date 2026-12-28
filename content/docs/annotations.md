---
title: Annotations
description: Annotate part of an image or a moment of a video in MMU, then search, filter, tag, correct and download the annotations of all your projects.
weight: 50
---

An annotation is a note attached to a part of an image or a moment of a video. You write them inside a project; you find them all again on the **Annotations** page.

## Write an annotation

1. Open the project, then the side bar of the window with **Show sidebar**, and choose **Annotations**.
2. Click **Create annotation**, the square with a plus. If the window shows several pages, MMU asks to show only one.
3. Choose what to add: **Note** is the usual one. **Expert mode** edits the IIIF code directly.
4. Pick a shape (rectangle, circle, polygon, freehand) and draw it on the image.
5. Write the text and the tags. The project's tags are suggested, and its note templates can fill the text for you.
6. Click **Save**, or **Save and create next** to go on.

On a video, also set the moment when the annotation starts and ends.

{{< screenshot src="editor.webp" alt="The annotation form in MMU, beside a page of a herbal" caption="A new annotation on a page of a herbal." >}}

Only editors and admins of the project can annotate. Readers see the annotations.

## Find an annotation

The **Annotations** page lists the annotations of all your projects. Type words in the search field, or click **Filters** to choose a project, a person, a tag, a page or dates.

Click a line to see its details, then **Open in project** to see it on the image.

{{< screenshot src="annotations.webp" alt="The Annotations page in MMU: a table with the text, the project, the author, the date and the origin of each annotation" caption="The Annotations page. The orange marks are drafts from the assistant, waiting for someone to check them." >}}

## Correct an annotation

Open its details and click the text to change it, or type in **Add a tag**. Changing the text there keeps only its paragraphs. If it has bold, lists or links, use **Edit annotation**, or open it in its project.

If someone else changed the same annotation meanwhile, MMU shows you both versions and lets you choose.

## Many annotations at once

Tick the lines, or **Select this page**. A bar appears to change their tags, download them or delete them. **Undo** appears for a few seconds.

You can only change the annotations of projects where you are editor or admin.

## Download annotations

Select them and click **Download selected**: you get a zip file with the annotations in the IIIF format.

## Check the assistant's drafts

Annotations written by the assistant are drafts until someone accepts them. They wait in the **To review** tab. See [Check its drafts](../assistant/#check-its-drafts).
