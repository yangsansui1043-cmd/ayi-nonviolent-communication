# ayi-nonviolent-communication

`ayi-nonviolent-communication` is a Codex Skill for Nonviolent Communication (NVC). It helps turn emotion, conflict, and difficult wording into:

```text
Observation -> Feeling -> Need -> Request
```

In Chinese usage, you can think of it as a “非暴力沟通 / NVC 工具箱”.

## Repository Layout

```text
skills/ayi-nonviolent-communication/
  SKILL.md              # Codex skill entrypoint
  test-prompts.json     # Trigger, non-trigger, and edge-case tests
  agents/openai.yaml    # UI metadata
install.ps1             # Windows installer
install.sh              # macOS/Linux installer
README.md               # Usage and installation guide
ayi-nonviolent-communication-release.zip
```

## What It Can Do

### 1. 润色话术

把指责、抱怨、阴阳怪气、太冲的话，改成更清楚、更不容易激怒对方的表达。

Example:

```text
用非暴力沟通帮我润色：你每次都这样，根本不尊重我。
```

### 2. 帮你回复别人

别人说了难听、攻击、逃避、冷淡的话，它可以帮你听出对方背后的感受和需要，再设计回应。

Example:

```text
他说“你别再烦我了”，我该怎么用 NVC 回？
```

### 3. 处理自己的情绪

当你生气、委屈、内疚、焦虑、纠结时，它可以帮你拆解：到底发生了什么、你感受到什么、你真正需要什么、下一步可以请求什么。

Example:

```text
我现在很生气，用非暴力沟通帮我理一理。
```

### 4. 复盘冲突

适合吵架后、冷战后、合作出问题后，帮你区分“事实”和“评价”，也区分“需要”和“策略”。

Example:

```text
帮我复盘这次争吵，看看双方各自的感受和需要是什么。
```

### 5. 调解难谈话

比如伴侣沟通、亲子沟通、朋友误会、同事协作、客户冲突。它会先找双方共同的需要，再设计更容易被接受的说法。

Example:

```text
我想和合伙人谈分工不公平的问题，用 NVC 帮我组织一下。
```

### 6. 表达感谢、反馈、批评

不是空泛地说“你真好”，也不是攻击式批评，而是说清楚：对方做了什么、给你带来了什么、满足了什么需要。

Example:

```text
用非暴力沟通帮我写一段感谢。
```

### 7. 做决策 / 自我教练

当你纠结“该不该做某事”时，它可以帮你看见不同选择背后的需要，而不是只在对错里打转。

Example:

```text
我该不该离职？用 NVC 帮我理清我的需要。
```

### 8. 判断边界

当你不确定还要不要继续沟通、是否该暂停、离开、求助、记录证据或采取保护行动时，它会先判断安全和边界。

Example:

```text
对方一直威胁我，我还要继续非暴力沟通吗？
```

## Simplest Usage

After installation, start a new Codex session and say:

```text
用非暴力沟通帮我……
```

or:

```text
用 NVC 帮我……
```

or explicitly:

```text
Use $ayi-nonviolent-communication to rewrite this message with Nonviolent Communication.
```

It is especially useful for:

- “我该怎么说”
- “我该怎么回”
- “我为什么这么难受”
- “怎么把冲突谈下去”
- “怎么表达感谢/反馈/批评”
- “什么时候该继续沟通，什么时候该设边界”

## Install

### Windows PowerShell

Run from this package directory:

```powershell
.\install.ps1
```

### macOS / Linux

Run from this package directory:

```bash
bash install.sh
```

The installer copies:

```text
skills/ayi-nonviolent-communication
```

to:

```text
~/.codex/skills/ayi-nonviolent-communication
```

If `CODEX_HOME` is set, it installs to:

```text
$CODEX_HOME/skills/ayi-nonviolent-communication
```

## Included Files

```text
skills/ayi-nonviolent-communication/SKILL.md
skills/ayi-nonviolent-communication/test-prompts.json
skills/ayi-nonviolent-communication/agents/openai.yaml
install.ps1
install.sh
README.md
```

## Guardrails

This Skill is for communication support. It does not replace:

- urgent safety action
- legal advice
- HR procedure
- clinical therapy
- evidence investigation
- emergency support

It should not be used to manipulate, threaten, shame, stalk, pressure, or punish someone with “nice” wording.

## Validate

If you have Codex's skill creator utilities available, validate the skill folder with:

```bash
python path/to/quick_validate.py skills/ayi-nonviolent-communication
```
