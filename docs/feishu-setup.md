# Feishu Setup Notes

## CLI Profile

The current workflow uses:

```bash
dodo-feishu-new
```

Use this profile when creating, reading or updating Feishu documents for the new account.

## Default Wiki Entry

```text
https://qcnlgw1a7y0m.feishu.cn/wiki/GgYfwmDhIiorKYk4VsHcbtF7nQh
```

The wiki node unwraps to a Docx document under the new Feishu account.

## Security Rules

Never commit:

- App Secret
- Access token
- Refresh token
- Device authorization JSON
- QR code screenshots
- Local `.lark-cli` config

Keep secrets in the local CLI configuration or local environment variables.

## Common Commands

Create a document from XML:

```bash
lark-cli --profile dodo-feishu-new docs +create \
  --api-version v2 \
  --as user \
  --parent-token <WIKI_OR_FOLDER_TOKEN> \
  --content @templates/intensive-reading.xml
```

Fetch document outline:

```bash
lark-cli --profile dodo-feishu-new docs +fetch \
  --api-version v2 \
  --as user \
  --doc <DOC_URL> \
  --scope outline \
  --max-depth 2
```

List unresolved comments:

```bash
lark-cli --profile dodo-feishu-new drive file.comments list \
  --as user \
  --params '{"file_token":"<DOC_TOKEN>","file_type":"docx","is_solved":false}'
```

