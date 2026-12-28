---
title: Manifests
description: Add a IIIF document from another institution to MMU, make one from your own images, add layers, change its pages and its description.
weight: 40
---

A manifest is a document in the IIIF format: a list of pages, in order, with a title and a description. Any IIIF viewer can open it. Yours are on the **Manifests** page.

## Link or upload?

Click the round **+** button on **Manifests**.

- **Link**: the document stays on the website of its institution. MMU keeps its address and shows it as it is there. You can annotate it, not change it.
- **Upload**: you have the manifest file, and MMU keeps a copy that you can change.

IIIF Presentation 2 and 3 are both accepted.

## Make a manifest from your images

On **Manifests**, click **+**, then **Create**.

{{< numbered >}}

### Choose the media

Upload files or a whole folder, pick from your media, or paste the address of an image or a video.

### Order the pages

There is one page, or canvas, per media. Drag them into order and correct their names.

### Name it

Give it a title and, if you want, a picture.

### Check, then create

MMU shows the pages as the viewer will. Click **Create the manifest**.

{{< /numbered >}}

{{< screenshot src="new-manifest.webp" alt="The first step of a new manifest in MMU: upload files, pick from your media, or paste an address" caption="The first step: choose the images." >}}

## Several images of the same page

Photographs of a page under different lights, or before and after restoration, can be layers of one canvas. While ordering the pages, click **Add layer** on the canvas, add the other image and name it. In the viewer, readers choose the layer they see.

## Change a manifest

Click **Edit manifest**, the pencil on its line. Editors and admins of the manifest can change:

- its title, description and picture, in **General**;
- its descriptive fields, in **Metadata**;
- its pages, in **Canvases**: add, remove, reorder, rename;
- everything else, in **Advanced edit**, as JSON.

Only a manifest stored in MMU can be changed. For a linked one, the title, the description and the metadata are kept in MMU and the original stays as it is.

{{< callout type="warning" >}}
Annotations are attached to a page. If you remove the page, they are no longer shown. MMU warns you first.
{{< /callout >}}

## With the assistant

Ask it to build the manifest from your images, to rename the pages or to write the description. It shows what it will change, and saves only when you agree. See [Using the assistant](../assistant/#prepare-documents-and-descriptions).

## Delete a manifest

In **General**, click **Delete**. The projects and publications that use it will no longer show it. Only admins of the manifest can do it.
