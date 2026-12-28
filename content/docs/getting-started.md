---
title: Your first project
description: From an empty account to a first annotation in MMU, using a IIIF document from a library or your own images.
weight: 10
---

## Five words to know

| Word | What it means in MMU |
|---|---|
| **Media** | An image, a video or a file |
| **Manifest** | A document in the IIIF format: a list of pages, in order. Libraries and museums publish them; you can also make your own |
| **Canvas** | One page of a manifest: a page of a book, a photograph, a video |
| **Project** | Your workspace: the manifests you opened, how they are laid out, and your annotations |
| **Annotation** | A note attached to a part of an image or a moment of a video |

## From an account to an annotation

{{< numbered >}}

### Create your account

Open [MMU](https://app.mirador-multi-user.com/), create an account, then confirm your email address with the link you receive.

### Create a project

Click **Projects** in the left menu, then **New project** at the bottom right. Give it a title and click **Add**. Its settings open: close them, then click the **Open Project** icon at the end of the project's line.

### Find a document

You need the address of a IIIF manifest. Many libraries give it on the page of each document, near the IIIF logo or under "Share".

To try right away, copy this one, a 15th-century herbal from the Wellcome Collection:

```text
https://iiif.wellcomecollection.org/presentation/v3/b18934894
```

To use your own images instead, [make a manifest from them](../manifests/#make-a-manifest-from-your-images).

### Add it to the project

Click **Add resource** at the bottom right, paste the address in **Resource location** and click **Add**. Then click the document in the list to open it.

### Write an annotation

1. Open the side bar of the window with **Show sidebar**, and choose **Annotations**.
2. Click **Create annotation**, the square with a plus.
3. Choose **Note**.
4. Pick a shape and draw it on the image.
5. Write your text, add tags if you want, and click **Save**.

{{< /numbered >}}

{{< screenshot src="editor.webp" alt="The annotation form in MMU, beside a page of a herbal: a text field, tags, and buttons to draw a rectangle, a circle, a polygon or a freehand shape" caption="The annotation form, on the right of the page. Manuscript: Wellcome Collection, public domain." >}}

MMU saves the project as you work: **All changes saved** appears in the left menu.

## What next

- [Invite a colleague](../sharing/) to work on the project with you.
- [Ask the assistant](../assistant/) about the page you have open.
- [Publish the result](../publishing/) as a link that opens without an account.
