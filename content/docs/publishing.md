---
title: Publishing
description: Publish an MMU project as a read-only link that opens without an account, or show it inside your own website, and update it later.
weight: 70
---

Publishing makes a **snapshot**: a read-only copy of the project as it is now, with its annotations and its own link. Anyone who has the link can open it, without an account.

{{< screenshot src="snapshot.webp" alt="A published project: a page of a herbal with its annotations, in a read-only viewer" caption="What your visitors see." >}}

## Publish a project

Open the project and click **Publish a snapshot** in the left menu. Or, in the project's settings, open **Snapshots** and click **Publish a snapshot**.

The project must have been opened at least once. Visitors don't see the assistant's drafts, only the annotations someone accepted or wrote.

## Share the link

1. In the project's settings, open **Snapshots** and click the snapshot.
2. Click **Copy link**.

## Show it in your website

In the same place, click **Copy embed code** and paste it in your page. The code looks like this:

```html
<iframe src="…" width="100%" height="600px" style="border:none;" title="Project Snapshot"></iframe>
```

Change `600px` to give it more or less height.

## Update it

Working on the project later doesn't change what you published. When the new version is ready, open the snapshot and click **Update from project**. The link and the embed code stay the same.

## Take it down

Open the snapshot and click **Delete snapshot**. The link and the embed code stop working. The project itself is not changed.

## Before you publish

- Accept or reject the assistant's drafts, so that nothing unchecked is left in the project.
- Check that you may show the images: the terms of each institution are in the **Rights** panel of the viewer.
- Images stay where they are. If you delete a media or a manifest from MMU, the publications that use it can no longer show it.
