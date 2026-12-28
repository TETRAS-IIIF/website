---
title: API and access tokens
description: Read or change your MMU projects, manifests, media and annotations from your own scripts, with a personal access token.
weight: 110
---

The API lets your scripts read or change what you have in MMU: projects, manifests, media, annotations, metadata and groups. A script identifies itself with a **personal access token**, a kind of password made for it.

API access is part of the Pro and Max plans. See [Pricing](../../pricing/#compare-the-plans).

## Create a token

1. Open **Settings**, then **API**, and click **New token**.
2. Name it after its use, for example "export script".
3. Choose what it can do: **Read only**, or **Read and write**.
4. Choose when it expires, and click **Generate token**.
5. Copy it now. It is not shown again.

Give a script no more than it needs: a read-only token can't delete anything by mistake.

{{< callout type="warning" >}}
Anyone who has the token can act on your content. Don't put it in a shared file or a public repository. If it leaks, click **Revoke**: it stops working at once. Changing your password doesn't stop tokens.
{{< /callout >}}

## First call

The **API** tab shows the address of the API and an example ready to copy. Below, replace `https://API-ADDRESS` with that address.

```bash
export MMU_TOKEN="mmu_pat_…"
curl -H "Authorization: Bearer $MMU_TOKEN" https://API-ADDRESS/auth/profile
```

The answer is your profile. Its `id` is needed below.

## Useful calls

| To get | Call |
|---|---|
| Your projects | `GET /link-group-project/user/projects/<your id>` |
| Your manifests | `GET /link-manifest-group/manifests` |
| Your media | `GET /link-media-group/medias` |
| Annotations | `GET /annotation/search` |

`/annotation/search` takes the same filters as the Annotations page. Put them after a `?`:

| Filter | Meaning |
|---|---|
| `q=strawberry` | Words in the text |
| `tag=plant` | A tag |
| `projectId=12` | A project |
| `status=published` | Without the assistant's drafts. `draft` for the drafts only |
| `page=0&pageSize=50` | Results by pages, starting at 0 |

### Example: the annotations with a tag, in Python

```python
import os
import requests

API = "https://API-ADDRESS"
headers = {"Authorization": f"Bearer {os.environ['MMU_TOKEN']}"}

page = 0
while True:
    answer = requests.get(
        f"{API}/annotation/search",
        headers=headers,
        params={"tag": "plant", "status": "published", "page": page, "pageSize": 50},
    )
    answer.raise_for_status()
    items = answer.json()["items"]
    if not items:
        break
    for item in items:
        print(item["projectId"], item["id"])
    page += 1
```

## Errors

| Code | Meaning |
|---|---|
| 401 | The token is missing, wrong, expired or revoked |
| 403 | The token is read-only, or you don't have the right on this item, or a token can't do this |
| 404 | The item doesn't exist |

A token never gives access to your account, your password or the administration of MMU.

## All the calls

If you run your own MMU, the complete list is at `/api` on the backend, once `SWAGGER_ENABLED=true` is set. The [API manual](https://github.com/TETRAS-IIIF/mirador-multi-user/wiki/API-manual) on the wiki explains how the addresses are built.
