---
title: Using the assistant
description: Ask the MMU assistant about a page, a detail or a document, check its drafts, give it your rules, choose the model, and follow what it costs.
weight: 80
---

The assistant sits on the right of every page. Open it with the sparkle icon at the top right, or with `Ctrl + /`. The conversation follows you from page to page.

{{< screenshot src="assistant.webp" alt="A rectangle drawn around the notes in the margin of a herbal, and a question about them in the assistant's panel" caption="A question about one part of the page." >}}

## Ask

Inside a project, it knows which page you have open. Outside, it answers questions about MMU, your media and your manifests.

| You want | Do this |
|---|---|
| Ask about the page | Type your question and press Enter |
| Ask about one detail | Click **Ask about a region**, drag a rectangle on the image, then ask |
| Name something precisely | Type `@` and choose a manifest, a page, an annotation or a media |
| Add a remark while it works | Send it: it is added to the answer in progress |
| Start again | **New chat**. The old conversation stays in **Past conversations** |

### Questions that work well

Say what to look at, what to write and how:

> Transcribe the note in the right margin. Keep the abbreviations and mark unreadable letters with [...].

> Draw a rectangle around each plant on this page, give its common name in English, and tag it "plant".

> Which of my manifests have no description? Suggest one for each.

## Check its drafts

Every annotation it writes is a **draft**. Readers of the project and visitors of its publications don't see drafts.

You can check drafts in three places: in the conversation, in the project with **drafts to review** on the right edge, or on the **Annotations** page in the **To review** tab.

- **Accept** turns the draft into a normal annotation.
- **Edit** lets you correct it first.
- **Reject** removes it. You can say why.

Each draft says **Check carefully** or **Looks confident**. Both are the opinion of the assistant about its own work: a confident draft can still be wrong. Old handwriting deserves special care.

From the keyboard: `J` and `K` to move, `A` to accept, `E` to edit, `R` to reject. **Undo** appears for a few seconds after each decision.

## Prepare documents and descriptions

It can also build a manifest from your images, rename its pages, write descriptions for many media, create projects and share them with your groups.

For these, it first shows a card with every change, before and after. Nothing is saved until you click **Save these changes**.

It never deletes a project, a manifest or a media.

## Give the assistant your rules

In the project's settings, open the **Assistant** tab and write your instructions, up to 8,000 characters. For example:

```text
Transcribe in diplomatic form and keep abbreviations.
Use only these tags: plant, remedy, marginal note, caption.
Write descriptions in English, quotations in Latin.
If a word is uncertain, say so instead of guessing.
```

They are added to every conversation in this project, for everyone who works in it.

## Choose the model

When several AI models are offered, **Model** at the top of the panel lets you choose. A larger model reads difficult documents better and costs more. Try both on one page before a long job.

## What it costs

The cost of the answer and your use for the month appear under the message field, in dollars.

Each plan includes an amount of AI credit per month, counted at the real price of the models. When it is used up, the assistant pauses until the 1st of the next month, or until you change plan. Nothing is charged on top. See [Pricing](../../pricing/#ai-credit).

## Use your own API key

Where it is offered, the Pro and Max plans let you connect your own Anthropic or Mistral account: open **Settings**, then **AI providers**, and paste your key. The provider then bills you directly, and that use doesn't count in your AI credit.

## Where your data goes

When you use the assistant, your messages, the texts it needs from your project and the parts of the images it looks at are sent to the company that runs the model you chose, Anthropic or Mistral. If you don't use it, nothing is sent to them.

Don't use it on documents you are not allowed to share with these companies.
