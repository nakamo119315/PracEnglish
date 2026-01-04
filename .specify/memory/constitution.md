<!--
=== Sync Impact Report ===
Version change: (new) → 1.0.0
Modified principles: N/A (initial version)
Added sections:
  - Core Principles (2 principles: Simplicity, Consistency)
  - Development Guidelines
  - Code Quality Standards
  - Governance
Removed sections: N/A (initial version)
Templates checked:
  ✅ .specify/templates/plan-template.md - No updates needed (Constitution Check section exists)
  ✅ .specify/templates/spec-template.md - No updates needed (generic structure)
  ✅ .specify/templates/tasks-template.md - No updates needed (generic structure)
Follow-up TODOs: None
========================
-->

# PracEnglish Constitution

## Core Principles

### I. Simplicity (シンプルさ)

全ての設計・実装においてシンプルさを最優先とする。

- コードは MUST 最小限の複雑さで目的を達成すること
- 不要な抽象化やパターンは MUST NOT 導入しないこと
- 機能は MUST 単一責任原則に従うこと
- 「後で必要になるかも」という理由での実装は MUST NOT 行わないこと (YAGNI)
- 依存関係は MUST 最小限に保つこと

**理由**: シンプルなコードは理解しやすく、保守しやすく、バグが少ない。
複雑さは技術的負債の主要な原因である。

### II. Consistency (整合性)

コードベース全体で一貫したスタイル・パターン・構造を維持する。

- 命名規則は MUST プロジェクト全体で統一すること
- ファイル構成は MUST 既存のパターンに従うこと
- エラーハンドリングは MUST 一貫した方法で行うこと
- 新機能は MUST 既存コードのスタイルに合わせること
- テストの構造は MUST 一貫したパターンを使用すること

**理由**: 一貫性はコードの可読性を高め、チームメンバーが迅速にコードを理解できるようにする。
予測可能なコードは保守と拡張が容易である。

## Development Guidelines

### コード品質基準

- 新しいコードを書く前に MUST 既存コードのパターンを確認すること
- リファクタリングは MUST 機能追加と分離して行うこと
- 変更は MUST 必要最小限に留めること
- コメントは SHOULD コードで表現できない「なぜ」を説明すること

### レビュー観点

- [ ] シンプルさ: より単純な解決策はないか？
- [ ] 整合性: 既存パターンに従っているか？
- [ ] 必要性: この変更は本当に必要か？

## Governance

この Constitution はプロジェクトの基本方針を定める。

- 全ての設計判断は MUST この Constitution の原則に準拠すること
- 原則に反する実装が必要な場合は MUST 明示的な理由の記録が必要
- Constitution の変更は MUST バージョン管理され、変更履歴が記録されること
- バージョニング: MAJOR.MINOR.PATCH (SemVer準拠)
  - MAJOR: 原則の削除・根本的な変更
  - MINOR: 原則の追加・拡張
  - PATCH: 文言の修正・明確化

**Version**: 1.0.0 | **Ratified**: 2026-01-04 | **Last Amended**: 2026-01-04
