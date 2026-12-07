# Changelog

## [2.5.0](https://github.com/studiographene/github-action-workflows/compare/v2.4.0...v2.5.0) (2026-12-07)


### Features

* add to test dvelopertest in fuze ([f69bbb3](https://github.com/studiographene/github-action-workflows/commit/f69bbb38a5bb7adeb22c79aade253836d7b8faf8))
* added pulse technical jobs to mobile ci ([ebc63d2](https://github.com/studiographene/github-action-workflows/commit/ebc63d20f1c57d8cc81c57309c2ea8be2ec10e66))
* added pulse technical jobs to mobile ci ([#100](https://github.com/studiographene/github-action-workflows/issues/100)) ([8c50497](https://github.com/studiographene/github-action-workflows/commit/8c50497022f85457eb16f61149b43b65213c3fda))
* added support for custom image usages in devloper tests job ([7359bf0](https://github.com/studiographene/github-action-workflows/commit/7359bf063626ec104da61f9d485aebb3ad4cc430))
* added support for custom image usages in devloper tests job ([#102](https://github.com/studiographene/github-action-workflows/issues/102)) ([e78d2c6](https://github.com/studiographene/github-action-workflows/commit/e78d2c66e09ded945f1821ab9f944a5d8b8a81d5))
* **DEVOPS-0:** add opt-in Node image inputs for CI and security scans ([7927b1f](https://github.com/studiographene/github-action-workflows/commit/7927b1fe142924ea9deca23b9c53a7180107a849))
* **DEVOPS-0:** add opt-in Node image inputs for CI and security scans ([#120](https://github.com/studiographene/github-action-workflows/issues/120)) ([560d4ca](https://github.com/studiographene/github-action-workflows/commit/560d4cac95f3330e1649497a3496c4dd821b9de0))
* **DEVOPS-0:** switch pulse SAST scan to semgrep JSON output ([7d7d25e](https://github.com/studiographene/github-action-workflows/commit/7d7d25ed4d58221166198c4a199df6c3061bb71f))
* **DEVOPS-0:** switch pulse SAST scan to semgrep JSON output ([#111](https://github.com/studiographene/github-action-workflows/issues/111)) ([9d23774](https://github.com/studiographene/github-action-workflows/commit/9d237743a22079aef7f79fd2daad134e8648acc8))
* **DEVOPS-220:** add sharded developer tests workflow for nodejs ([3c9543e](https://github.com/studiographene/github-action-workflows/commit/3c9543e0a73f5e20cf13fd1a6942acff9254bd0d))
* **DEVOPS-220:** add sharded developer tests workflow for nodejs ([#121](https://github.com/studiographene/github-action-workflows/issues/121)) ([f40c5a4](https://github.com/studiographene/github-action-workflows/commit/f40c5a42e16086527d925a98b9278f72ce44fd74))
* **DEVOPS-220:** support jest in the sharded developer tests workflow ([bc95ca6](https://github.com/studiographene/github-action-workflows/commit/bc95ca69de3f7d6023a08241b0a97c601aa4f68c))
* **DEVOPS-220:** support jest in the sharded developer tests workflow ([#122](https://github.com/studiographene/github-action-workflows/issues/122)) ([bcfff84](https://github.com/studiographene/github-action-workflows/commit/bcfff84409618b7d308bb499ccd0ba8bb10e2852))
* **PX-3961:** add a code-based fingerprint to each SAST v2 finding ([38319c1](https://github.com/studiographene/github-action-workflows/commit/38319c1a7b19eac8a868bac27a7e88382675004f))
* **PX-3961:** add scan metadata and raw semgrep output to SAST artifact ([588e9a6](https://github.com/studiographene/github-action-workflows/commit/588e9a6177dd61cdd1d2bc564ca747698c55f0f5))
* **PX-3961:** add scan metadata and raw semgrep output to SAST artifact ([#113](https://github.com/studiographene/github-action-workflows/issues/113)) ([89f626f](https://github.com/studiographene/github-action-workflows/commit/89f626f1d80b878379b533f0824c10ba162b063a))
* **PX-3961:** fingerprint secret-type findings with an HMAC ([c89055a](https://github.com/studiographene/github-action-workflows/commit/c89055a197c67f727635fd65f3aa138baaad5598))
* **PX-3961:** record whether a SAST scan is on the dev_test_branch ([a974f29](https://github.com/studiographene/github-action-workflows/commit/a974f29de5b0927a8ff0ae5f4cb53dae25f8110a))
* update ci for external repo ([25d551a](https://github.com/studiographene/github-action-workflows/commit/25d551a4cd9d7752351052104100308efcf9735f))
* update ci for external repo ([#106](https://github.com/studiographene/github-action-workflows/issues/106)) ([a81a2c7](https://github.com/studiographene/github-action-workflows/commit/a81a2c7696f67c31513088d8699b5b9b41850c46))
* update python ci for external repo ([8f435ab](https://github.com/studiographene/github-action-workflows/commit/8f435ab816790a4c6b3a73e5aade31866a1c9b31))
* update python ci for external repo ([#104](https://github.com/studiographene/github-action-workflows/issues/104)) ([8ca52c0](https://github.com/studiographene/github-action-workflows/commit/8ca52c0c1b4feb9487d731099e2af9099465f361))


### Bug Fixes

* add JWT_SECRET to fuze developer_tests env ([7d1c219](https://github.com/studiographene/github-action-workflows/commit/7d1c219031deaaa8e83977bfdbb1d2fcb7adbfa7))
* build TypeScript before running migrations in fuze developer_tests ([3aadf7f](https://github.com/studiographene/github-action-workflows/commit/3aadf7f8f77d42df4ae30296f46423d3dbe41155))
* **DEVOPS-0:** align mobile lockfile artifact name with security-scans ([f581e8a](https://github.com/studiographene/github-action-workflows/commit/f581e8a5f330067b499fff382371393ddd6ce1eb))
* **DEVOPS-0:** align mobile lockfile artifact name with security-scans ([#114](https://github.com/studiographene/github-action-workflows/issues/114)) ([d812bf9](https://github.com/studiographene/github-action-workflows/commit/d812bf9b6a5645c9f4b1675600e077c86bd6ba65))
* **DEVOPS-0:** close Gitleaks scan gaps found in review ([8d1885a](https://github.com/studiographene/github-action-workflows/commit/8d1885ace1eda3b0cc9b622ec7875ef75652be15))
* **DEVOPS-0:** fail closed on octopus merges in the Gitleaks scan ([74ead37](https://github.com/studiographene/github-action-workflows/commit/74ead3747a2c116ba31f6be8d65a13bb14b54b3d))
* **DEVOPS-0:** make the Gitleaks job actually scan commits ([0996e65](https://github.com/studiographene/github-action-workflows/commit/0996e654c5d7bc5f3088f127997c0bca45521e24))
* **DEVOPS-0:** make the Gitleaks job actually scan commits ([#117](https://github.com/studiographene/github-action-workflows/issues/117)) ([5aa2c72](https://github.com/studiographene/github-action-workflows/commit/5aa2c7208b19457a5167d54ab29431006913ad18))
* **ENB-0:** pull CI container images from GHCR instead of ECR Public ([#108](https://github.com/studiographene/github-action-workflows/issues/108)) ([4f57d6d](https://github.com/studiographene/github-action-workflows/commit/4f57d6d18f0e9f79d7347f52ac988dcf6650318b))
* **PX-3961:** point the SAST v2 job at master before merging ([4de75fe](https://github.com/studiographene/github-action-workflows/commit/4de75fedbe7e25fecc9ab1af711a1cb7d9bdacf4))
* **PX-3961:** point the SAST v2 job at master before merging ([#118](https://github.com/studiographene/github-action-workflows/issues/118)) ([6cb9507](https://github.com/studiographene/github-action-workflows/commit/6cb9507c37591d9c54bc3cd21b5c95a573668552))
* **PX-3961:** update pulse_security_scans action reference ([8a4fbb5](https://github.com/studiographene/github-action-workflows/commit/8a4fbb56440e869006744109478741779b9f4a1d))
* **PX-3961:** use merge commit and merged-PR default-branch check in SAST artifact ([62cc5b5](https://github.com/studiographene/github-action-workflows/commit/62cc5b59901d49657e0c36449254beef99ebb468))

## [2.4.0](https://github.com/studiographene/github-action-workflows/compare/v2.3.1...v2.4.0) (2026-03-30)


### Features

* added oci builds support for container scans ([efe9bb3](https://github.com/studiographene/github-action-workflows/commit/efe9bb3fe1d76032d5748bee4f30810b17fa5f90))
* **python-ci:** add optional Garak job ([c9de09f](https://github.com/studiographene/github-action-workflows/commit/c9de09f858c5140a701cc711db275b529e5f0389))
* setup python-ci ([1ffb997](https://github.com/studiographene/github-action-workflows/commit/1ffb997d94ed08ed6f70b3e5f8ce74562130f15d))
* setup python-ci ([a51cd74](https://github.com/studiographene/github-action-workflows/commit/a51cd74c819eb62c289c5f7b7a2a6b5541aedddb))
* updated matrix strategy for trivy ([7631cc5](https://github.com/studiographene/github-action-workflows/commit/7631cc5d71ed27552621696348c58dcbadbfa90b))
* updated matrix strategy for trivy ([#98](https://github.com/studiographene/github-action-workflows/issues/98)) ([0a7b81a](https://github.com/studiographene/github-action-workflows/commit/0a7b81adc415f2753b3b67685a1c5495b5eba9f5))


### Bug Fixes

* **trivy-container-scan:** scan docker-archive tar; validate tar and prune buildx ([2daf472](https://github.com/studiographene/github-action-workflows/commit/2daf4724329823309e1e119fbf70c80892bd4a7f))
* **trivy-container-scan:** scan tagged image only ([275a97d](https://github.com/studiographene/github-action-workflows/commit/275a97d05d5f313826896ba59ca6ea9dafbad85d))

## [2.3.1](https://github.com/studiographene/github-action-workflows/compare/v2.3.0...v2.3.1) (2025-11-18)


### Bug Fixes

* semgrep git issue fix ([1bbdbac](https://github.com/studiographene/github-action-workflows/commit/1bbdbac6820034f25a7d8652146df1e8e9d50da8))
* semgrep git issue fix ([0f05cee](https://github.com/studiographene/github-action-workflows/commit/0f05ceef72e2628c8c071d819e81adeb1dfbf97f))
* semgrep git issue fix ([1063238](https://github.com/studiographene/github-action-workflows/commit/106323874822a956d39dbc926410564c3ab9624e))
* semgrep git issue fix ([afa00c8](https://github.com/studiographene/github-action-workflows/commit/afa00c85879be49665ed67a80143eef87416ebc1))
* semgrep git issue fix ([3061546](https://github.com/studiographene/github-action-workflows/commit/3061546b6dc7a4114c781aefb311deff1353f13c))
* semgrep git issue fix ([8fe997f](https://github.com/studiographene/github-action-workflows/commit/8fe997fcdec5854d1e9ae5f6786d492e1e7267e5))

## [2.3.0](https://github.com/studiographene/github-action-workflows/compare/v2.2.0...v2.3.0) (2025-09-03)


### Features

* **ENB-83 release-please:** outputs added ([f929537](https://github.com/studiographene/github-action-workflows/commit/f9295372323af43d8956075ec6d4f50097063b51))
* **ENB-83 release-please:** outputs added ([45e6d5d](https://github.com/studiographene/github-action-workflows/commit/45e6d5df51bdeec4a98a363e554d563ac817929c))
* **ENB-83 release-please:** outputs added ([#88](https://github.com/studiographene/github-action-workflows/issues/88)) ([71e3347](https://github.com/studiographene/github-action-workflows/commit/71e33476bdad177b94573225cd2ad578463d157f))

## [2.2.0](https://github.com/studiographene/github-action-workflows/compare/v2.1.2...v2.2.0) (2025-07-30)


### Features

* **ENB-830:** License scan license additions ([9d5c3a3](https://github.com/studiographene/github-action-workflows/commit/9d5c3a38758ff42cf4c9d7d43adfa26ea9e2a9ed))
* **ENB-83:** License scan license additions ([#86](https://github.com/studiographene/github-action-workflows/issues/86)) ([5f7da01](https://github.com/studiographene/github-action-workflows/commit/5f7da0149d168e3210c430141acd526ab8178ecf))

## [2.1.2](https://github.com/studiographene/github-action-workflows/compare/v2.1.1...v2.1.2) (2025-07-22)


### Bug Fixes

* **ENB-83:** Security scan failing on max_security score is unkown. + PR check ([#85](https://github.com/studiographene/github-action-workflows/issues/85)) ([0adf330](https://github.com/studiographene/github-action-workflows/commit/0adf330a6f47f1bf66aa1d9e1d4c0fcbef7a123e))
* Updated dev test job to have install dependencies and cache hit/… ([#83](https://github.com/studiographene/github-action-workflows/issues/83)) ([2351a00](https://github.com/studiographene/github-action-workflows/commit/2351a004b88e1ea6863aecf2b4dfdf6d2532cf2f))

## [2.1.1](https://github.com/studiographene/github-action-workflows/compare/v2.1.0...v2.1.1) (2025-07-01)


### Bug Fixes

* **enb 83:** pr check now skips merge commit which would not have conventional commit format ([#81](https://github.com/studiographene/github-action-workflows/issues/81)) ([26ed82a](https://github.com/studiographene/github-action-workflows/commit/26ed82a15b946783f1b18e18bbee67a7b3761542))

## [2.0.1](https://github.com/studiographene/github-action-workflows/compare/v2.0.0...v2.1.0) (2025-06-30)


### Features

* **ENB-83:** + PR check workflow ([#78](https://github.com/studiographene/github-action-workflows/issues/78)) ([05f8169](https://github.com/studiographene/github-action-workflows/commit/05f8169aca588ac30ce55cc0852c96f563d1c562))

## [2.0.0](https://github.com/studiographene/github-action-workflows/compare/v1.15.0...v2.0.0) (2025-06-24)


### ⚠ BREAKING CHANGES

* **ENB-83:** split step to jobs, monorepo multi containers scan support, dependency scan moderate failure ([#77](https://github.com/studiographene/github-action-workflows/issues/77))

### Features

* **ENB-83:** split step to jobs, monorepo multi containers scan support, dependency scan moderate failure ([#77](https://github.com/studiographene/github-action-workflows/issues/77)) ([e968aba](https://github.com/studiographene/github-action-workflows/commit/e968aba4aafb75d4126f839a40da30899827771d))
* **PX-2965:** uploading artifacts for test coverage, sast, dependencies and work breakdown ([#76](https://github.com/studiographene/github-action-workflows/issues/76)) ([1975137](https://github.com/studiographene/github-action-workflows/commit/19751379a2ee9c9876d056a94712049b0054f8e3))


### Bug Fixes

* **ENB-83 TF IaC Scan:** install TF runtime ([07e8a41](https://github.com/studiographene/github-action-workflows/commit/07e8a41eb4ce9a7d3a42b4962ba73db4a6e21a7c))
* **ENB-83 TF IaC Scan:** install TF runtime ([#74](https://github.com/studiographene/github-action-workflows/issues/74)) ([f9243b0](https://github.com/studiographene/github-action-workflows/commit/f9243b0e70902196f3c70af97f1879108a7313e1))
* **enb-83:** echo typo ([d68155f](https://github.com/studiographene/github-action-workflows/commit/d68155f21761938bbb3e053d1ad86768622fb83c))
* **enb-83:** install commands change ([b9132b9](https://github.com/studiographene/github-action-workflows/commit/b9132b9858b4b0b3d263a20a6986652ceadabb5d))
* **ENB-83:** package install command correction ([ee454d5](https://github.com/studiographene/github-action-workflows/commit/ee454d50a2d0fc00f0303320eee110cf8ec5fb68))
* **enb-83:** TF fmt - change in gbp key creation ([7cecf51](https://github.com/studiographene/github-action-workflows/commit/7cecf513b15dc6b6e927cc62516025ec699f079e))
* **ENB-83:** typo ([f30c9b5](https://github.com/studiographene/github-action-workflows/commit/f30c9b57770e621fcac931be0755c505c169bc16))

## [1.15.0](https://github.com/studiographene/github-action-workflows/compare/v1.14.2...v1.15.0) (2025-05-08)


### Features

* **PX-2418:** added script to Pulse: Workbreakdown ([c0fbe0a](https://github.com/studiographene/github-action-workflows/commit/c0fbe0abeaebf7090331def61d5d339e45b3aa4c))
* **PX-2418:** added script to Pulse: Workbreakdown ([#71](https://github.com/studiographene/github-action-workflows/issues/71)) ([cde75a6](https://github.com/studiographene/github-action-workflows/commit/cde75a61f19c1f3608228ba13c9edaddeb20b3a3))
* **PX-2418:** Changed branch ref to master for Work Breakdown action ([48bfcb8](https://github.com/studiographene/github-action-workflows/commit/48bfcb8367758765fa3e7f61db5bee5418393bf3))
* **PX-2418:** Changed branch ref to master for Work Breakdown action ([#73](https://github.com/studiographene/github-action-workflows/issues/73)) ([986204e](https://github.com/studiographene/github-action-workflows/commit/986204e2fa3590321285d05d888f8c2db885e878))

## [1.14.2](https://github.com/studiographene/github-action-workflows/compare/v1.14.1...v1.14.2) (2025-04-10)


### Bug Fixes

* **sgeblg 367:** container scan fails on vuln detection post reporting them ([#69](https://github.com/studiographene/github-action-workflows/issues/69)) ([1c42680](https://github.com/studiographene/github-action-workflows/commit/1c42680c8de9b511cce6ad5b20a72194a14e7a45))
* **SGEBLG-367:** container exit code is 1 if vuln found and step fails ([4367ca5](https://github.com/studiographene/github-action-workflows/commit/4367ca5340ebc2f53e5514298c4de7d1f6f1878d))
* **SGEBLG-367:** container exit code is 1 if vuln found and step fails ([eddd633](https://github.com/studiographene/github-action-workflows/commit/eddd63367c690a1b0a5e7b52ed62b9b447cde383))

## [1.14.1](https://github.com/studiographene/github-action-workflows/compare/v1.14.0...v1.14.1) (2025-04-10)


### Bug Fixes

* **SGEBLG-367:** container scan report template format ([2f86d16](https://github.com/studiographene/github-action-workflows/commit/2f86d16da2beb20073eb2eed2187b58b1661f1d3))
* **SGEBLG-367:** Container scan report template format ([0e4a40a](https://github.com/studiographene/github-action-workflows/commit/0e4a40a74b315706240007e0a7a181edb30b7bb5))
* **trivy-scans:** scan report is now commented in PR for vulnerabilities ([#60](https://github.com/studiographene/github-action-workflows/issues/60)) ([316f9bd](https://github.com/studiographene/github-action-workflows/commit/316f9bd0155414e1d8ab53d492b8ab882473ded1))

## [1.14.0](https://github.com/studiographene/github-action-workflows/compare/v1.13.1...v1.14.0) (2024-12-06)


### Features

* **release-please:** +target-group input addition to release_please ([5034c5a](https://github.com/studiographene/github-action-workflows/commit/5034c5a8f7f588e21c41f7426dc8dd07329deab0))
* **release-please:** option to define target-branch for release creation ([#61](https://github.com/studiographene/github-action-workflows/issues/61)) ([456cd72](https://github.com/studiographene/github-action-workflows/commit/456cd7299c423f2998ad9740cc0f118b599f72af))
* **release-please:** option to define target-branch for release creation ([#66](https://github.com/studiographene/github-action-workflows/issues/66)) ([7982c9a](https://github.com/studiographene/github-action-workflows/commit/7982c9afa4bdb98aeb60c80dde51c5b0151283fe))


### Bug Fixes

* **release-please:** release_please job condition statement ([16102e2](https://github.com/studiographene/github-action-workflows/commit/16102e2c8c50964e53dd4f23b71dfb2f9b775030))
* **release-please:** release-please job condition removed ([244df71](https://github.com/studiographene/github-action-workflows/commit/244df714a20f133785401bb0a293a4e01518f0ec))
* **release-please:** release-please job condition update ([df7ea12](https://github.com/studiographene/github-action-workflows/commit/df7ea129952df807c0cfa49d8509991426418435))

## [1.13.1](https://github.com/studiographene/github-action-workflows/compare/v1.13.0...v1.13.1) (2024-11-22)


### Bug Fixes

* **nodejs-ci:** made PULSE_HMAC_SECRET as non required secret ([#58](https://github.com/studiographene/github-action-workflows/issues/58)) ([66c748f](https://github.com/studiographene/github-action-workflows/commit/66c748faeea2fc3753fa40541c96fd274bfab3e2))

## [1.13.0](https://github.com/studiographene/github-action-workflows/compare/v1.12.2...v1.13.0) (2024-11-21)


### Features

* **PX-1850:** Composing and Sending test coverage report to Pulse ([#53](https://github.com/studiographene/github-action-workflows/issues/53)) ([9a50a18](https://github.com/studiographene/github-action-workflows/commit/9a50a181880a8d1ccd5942f90ceb43766bd7d135))
* **PX-1850:** finalized ([8b5d383](https://github.com/studiographene/github-action-workflows/commit/8b5d38383a007dcd504e0843c6770a1960be4696))
* **PX-1850:** fis ([675190c](https://github.com/studiographene/github-action-workflows/commit/675190c3df96bb7a8256d644d0336060b26826e8))
* **PX-1850:** fix ([44e030d](https://github.com/studiographene/github-action-workflows/commit/44e030d058a19fefbd6dcd82553138b6e8e97180))
* **PX-1850:** fix ([7c47f5c](https://github.com/studiographene/github-action-workflows/commit/7c47f5cf50f208a45e904f958546150e3289a820))
* **PX-1850:** fix ([3ee2f30](https://github.com/studiographene/github-action-workflows/commit/3ee2f30ed98f5559e583066bb337a5e9a2034f7e))
* **PX-1850:** fix ([58f159b](https://github.com/studiographene/github-action-workflows/commit/58f159b2fe49588e0dfd7ab187e69e048b01ad37))
* **PX-1850:** fix ([4b14a73](https://github.com/studiographene/github-action-workflows/commit/4b14a73a0c5b7a72a932796645566343d5628cdf))
* **PX-1850:** fix ([10e347e](https://github.com/studiographene/github-action-workflows/commit/10e347ecead47fe830166c0dfdd614e094f11112))
* **PX-1850:** fix ([a2b0dd6](https://github.com/studiographene/github-action-workflows/commit/a2b0dd66f8db1cac1332b4b330ac5e72572d2ca5))
* **PX-1850:** fix ([d5e8481](https://github.com/studiographene/github-action-workflows/commit/d5e8481f0a5609efc86cdcd709d6eadc7e84a7d4))
* **PX-1850:** fix ([ef42ce4](https://github.com/studiographene/github-action-workflows/commit/ef42ce435c4168676964575acf2f591d3e4388bc))
* **PX-1850:** fix ([e024ebf](https://github.com/studiographene/github-action-workflows/commit/e024ebf9b93100d566a7df4f39dbe120d9c789fa))
* **PX-1850:** fix ([bba6f0f](https://github.com/studiographene/github-action-workflows/commit/bba6f0f738af099a28f0d994b936c10afc742742))
* **PX-1850:** fix ([8806540](https://github.com/studiographene/github-action-workflows/commit/8806540a5f474aeb14229a7881de9254b82d91ff))
* **PX-1850:** fix ([b2e0537](https://github.com/studiographene/github-action-workflows/commit/b2e0537a1f6d95a0789a7baa3e69f514e230f594))
* **PX-1850:** fix ([3140022](https://github.com/studiographene/github-action-workflows/commit/314002288e450eab720260b2c5e3b3bd46b7beb9))
* **PX-1850:** fix ([e01f2f9](https://github.com/studiographene/github-action-workflows/commit/e01f2f96744435415f2a7f10c67cc42ab223890d))
* **PX-1850:** fix ([4f52ae4](https://github.com/studiographene/github-action-workflows/commit/4f52ae4ef1ce9268a250f4ef4032a94041115752))
* **PX-1850:** fixed type ([7a6c5a6](https://github.com/studiographene/github-action-workflows/commit/7a6c5a63265c4a698b06a22a0f1b51c0bdd0ca4c))
* **PX-1850:** small fix ([1cd24a4](https://github.com/studiographene/github-action-workflows/commit/1cd24a44e64185710d3c57a7c6002a0a5d8bf424))
* **PX-1850:** test coverage report input from caller ([b844c48](https://github.com/studiographene/github-action-workflows/commit/b844c4890fa15af3c1686527ff3dfcf6662aef99))
* **PX-1850:** updated readme ([dd8a820](https://github.com/studiographene/github-action-workflows/commit/dd8a82078b22533bfd6da289b83b04a76fe8b11a))
* **PX-1850:** updated readme ([702f030](https://github.com/studiographene/github-action-workflows/commit/702f030c3e0a005db6f4e41168046b81f88c2b30))
* **PX-1850:** updated readme ([eb60b19](https://github.com/studiographene/github-action-workflows/commit/eb60b193db4a1e35e2e617d856478f5810b02aef))
* **PX-1850:** updated readme for nodejs-ci.yml ([f695871](https://github.com/studiographene/github-action-workflows/commit/f695871b262381720c1b401e9a5cd68b468e7746))
* **PX-1850:** updated variable names and container image ([18a6869](https://github.com/studiographene/github-action-workflows/commit/18a686976794989025e7330122e6fde6f1f6f0d0))
* **PX-1850:** used input instead of variable for Pulse URL ([9380cb3](https://github.com/studiographene/github-action-workflows/commit/9380cb32435ebe90381e5f0fa45a92409b2e4386))
* **PX-1850:** using secrest and variables ([9b92434](https://github.com/studiographene/github-action-workflows/commit/9b92434e25f66841682a93a285660bebbc9894be))

## [1.12.2](https://github.com/studiographene/github-action-workflows/compare/v1.12.1...v1.12.2) (2024-10-04)


### Bug Fixes

* **lock-file:** fixed the convert lockfile step ([36e7eb8](https://github.com/studiographene/github-action-workflows/commit/36e7eb863a5dcb573e445c27857b44c76ada828b))
* **lock-file:** fixed the convert lockfile step ([#54](https://github.com/studiographene/github-action-workflows/issues/54)) ([78a84eb](https://github.com/studiographene/github-action-workflows/commit/78a84eb4c1509ec18d7568f8067b452137fbd657))

## [1.12.1](https://github.com/studiographene/github-action-workflows/compare/v1.12.0...v1.12.1) (2024-09-02)


### Bug Fixes

* **release-please:** tagging validation step, hotfix tag name slice: error basename: missing operand ([#51](https://github.com/studiographene/github-action-workflows/issues/51)) ([f759e36](https://github.com/studiographene/github-action-workflows/commit/f759e36f603cfca37304b20a436e1fcca0e04515))
* **release-please:** tagging validation variable name SLICED_HOTFIX_TAG_NAME ([cbbdc3c](https://github.com/studiographene/github-action-workflows/commit/cbbdc3ce0abd531a5c8920e856ef6f6a9dd46c2f))
* **release-please:** tagging validation variable name SLICED_HOTFIX_TAG_NAME ([86a4651](https://github.com/studiographene/github-action-workflows/commit/86a4651451778d5dc7345eb8c3efccbae799c668))
* **release-please:** tagging validation variable name SLICED_HOTFIX_TAG_NAME ([121a9bc](https://github.com/studiographene/github-action-workflows/commit/121a9bc4ef411a1701980f50da1782427cbbb7be))

## [1.12.0](https://github.com/studiographene/github-action-workflows/compare/v1.11.1...v1.12.0) (2024-08-20)


### Features

* **NodeJS-CI:** custom script to generate report and coverage threshold for dev tests ([#49](https://github.com/studiographene/github-action-workflows/issues/49)) ([fe99c86](https://github.com/studiographene/github-action-workflows/commit/fe99c861a891fef3e73e046fcb5fef25c3178aab))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** custom scrpit to generate report and coverage threshold for dev tests ([0caf176](https://github.com/studiographene/github-action-workflows/commit/0caf176b4986d8029031ee7247f2125e5eb83c68))
* **NodeJS-CI:** updated node-20-buster-slim image version ([ee55371](https://github.com/studiographene/github-action-workflows/commit/ee55371866d2dfbc5ad37d192283d8033917e09c))

## [1.11.1](https://github.com/studiographene/github-action-workflows/compare/v1.11.0...v1.11.1) (2024-07-31)


### Bug Fixes

* **NodeJs-CI:** NPM_TOKEN now takes inputs from GitHub secrets ([4ff9854](https://github.com/studiographene/github-action-workflows/commit/4ff98540e0c14a4848de63e1ee0b8afe92342ab8))

## [1.11.0](https://github.com/studiographene/github-action-workflows/compare/v1.10.3...v1.11.0) (2024-07-15)


### Features

* **release-please:** set RELEASE_TYPE default=node ([#46](https://github.com/studiographene/github-action-workflows/issues/46)) ([559d80e](https://github.com/studiographene/github-action-workflows/commit/559d80e072719758041602317cde28ba92130ebd))


### Bug Fixes

* this repo release-please relesse ([75715da](https://github.com/studiographene/github-action-workflows/commit/75715da2f12e5d24cb0a52b223add2975ac8760c))

## [1.10.3](https://github.com/studiographene/github-action-workflows/compare/v1.10.2...v1.10.3) (2024-07-15)


### Bug Fixes

* **IaC scan:** deplicate input directories removed ([2e9c0e9](https://github.com/studiographene/github-action-workflows/commit/2e9c0e920886ef1b0ae68aab21a22c0b15c6e05f))
* **PX-1602:** Pulse SAST branch env arg value ref ([#45](https://github.com/studiographene/github-action-workflows/issues/45)) ([808127b](https://github.com/studiographene/github-action-workflows/commit/808127b4d21a03900849ba87efaab3eaad33b61f))

## [1.10.2](https://github.com/studiographene/github-action-workflows/compare/v1.10.1...v1.10.2) (2024-06-27)


### Bug Fixes

* **iac-scan:** vulnerability report step getting skipped on vuln. findings in container scan step is now fixed  ([#41](https://github.com/studiographene/github-action-workflows/issues/41)) ([b7bce21](https://github.com/studiographene/github-action-workflows/commit/b7bce213747ac5f833e353d4b473d66de22a6c12))

## [1.10.1](https://github.com/studiographene/github-action-workflows/compare/v1.10.0...v1.10.1) (2024-06-24)


### Bug Fixes

* **all workflows:** Job ID and job name are matched to facilitate automation in GitHub checks mandate config ([#38](https://github.com/studiographene/github-action-workflows/issues/38)) ([ab85afa](https://github.com/studiographene/github-action-workflows/commit/ab85afa7bb56b8c7013240094fd26ed391482c58))

## [1.10.0](https://github.com/studiographene/github-action-workflows/compare/v1.9.0...v1.10.0) (2024-06-24)


### Features

* Depn. scan, SAST custom exit error message ([d74a5b6](https://github.com/studiographene/github-action-workflows/commit/d74a5b69f9ff616f21d85928fda88805d282fc1e))
* **iac scan:** terraform fmt run on all dir and commits the change to source branch in PR ([#37](https://github.com/studiographene/github-action-workflows/issues/37)) ([9183b94](https://github.com/studiographene/github-action-workflows/commit/9183b9419caeed86228a3c71ce1941872b4908d6))
* **release-please:** Security practice,setting vuln context as ENV ([5d9a4b1](https://github.com/studiographene/github-action-workflows/commit/5d9a4b1a9fd360dbb3a3d66c32b1ecb9997f4cd2))
* **unit-test:** added unit test config ([#25](https://github.com/studiographene/github-action-workflows/issues/25)) ([614bd81](https://github.com/studiographene/github-action-workflows/commit/614bd81182a3392d2eaf188070b9f7a15b14c8e3))


### Bug Fixes

* All the workflow jobs permission revisited and set to minimum ([#36](https://github.com/studiographene/github-action-workflows/issues/36)) ([397b352](https://github.com/studiographene/github-action-workflows/commit/397b352a5945fe7d333b703505fe13a7026af61b))
* **release-please:** HotFix branch name can follow hotfix/ticket/tag ([ba435b3](https://github.com/studiographene/github-action-workflows/commit/ba435b3325a92eee5d4bf2b0d569e81e0db38eda))
* **security-scan:** custom error message on Dep. scan,SAST ([2799a7a](https://github.com/studiographene/github-action-workflows/commit/2799a7ab022d51944020f359977b1cab2494cd38))

## [1.9.0](https://github.com/studiographene/github-action-workflows/compare/v1.8.1...v1.9.0) (2024-06-15)


### Features

* **release-please:** Tag naming automated for HotFix release & regular realase post HF release ([#34](https://github.com/studiographene/github-action-workflows/issues/34)) ([0d76393](https://github.com/studiographene/github-action-workflows/commit/0d763939a9f692c4374f413f389eaef8f0f9b921))


### Bug Fixes

* status check always-&gt;!cancelled() ([7430fb0](https://github.com/studiographene/github-action-workflows/commit/7430fb0e3f677167ec3b6a1d67e73ca7ee39cd19))
* status check always-&gt;!cancelled() ([94ac73b](https://github.com/studiographene/github-action-workflows/commit/94ac73bc81944501260c353d05058169e81d4b8f))

## [1.8.1](https://github.com/studiographene/github-action-workflows/compare/v1.8.0...v1.8.1) (2024-06-14)


### Bug Fixes

* **dependency scan:** report to display suppressed vulnerabilities when there are no vulnerabilities ([#30](https://github.com/studiographene/github-action-workflows/issues/30)) ([3481816](https://github.com/studiographene/github-action-workflows/commit/348181691de4e04ed760143bfa84b6a983c399c2))
* **osv suppression:** config.toml file created at runtime, config file from Dockerfile is deprecated and has issue ([#32](https://github.com/studiographene/github-action-workflows/issues/32)) ([684bd9c](https://github.com/studiographene/github-action-workflows/commit/684bd9c6d4b134edd800632d04a908a1f26781db))

## [1.8.0](https://github.com/studiographene/github-action-workflows/compare/v1.7.0...v1.8.0) (2024-06-14)


### Features

* **Dependency scan:** Suppressed vulnerabilities are listed in the report ([5012c45](https://github.com/studiographene/github-action-workflows/commit/5012c451144e7468ac31974d3777cb6e21294cb9))
* **Dependency scan:** Suppressed vulnerabilities are listed in the report ([4ca41a4](https://github.com/studiographene/github-action-workflows/commit/4ca41a4d274c2a4d1e4efdaf7b6397a92607e2a0))
* **security scan:** OSV suppressions are added to Dependency scan report ([#28](https://github.com/studiographene/github-action-workflows/issues/28)) ([6e65e29](https://github.com/studiographene/github-action-workflows/commit/6e65e299223a1cb472480fe21af8b10431c9f2e2))


### Bug Fixes

* **dependency scan:** step condition ([87198e1](https://github.com/studiographene/github-action-workflows/commit/87198e18f82a98e793bc6307d6801a761dafaa93))
* **download-artifact:** deprecated action updownload-artifact@v2 updated to -&gt;4 ([669b0ef](https://github.com/studiographene/github-action-workflows/commit/669b0ef1de7ae4be127bdeb286a80bfa6192af4d))
* **upload-artifact:** deprecated action upload-artifact updated to -&gt;4 ([58c0a10](https://github.com/studiographene/github-action-workflows/commit/58c0a1009b7bc99361409e70aa728b22c98342f5))

## [1.7.0](https://github.com/studiographene/github-action-workflows/compare/v1.6.3...v1.7.0) (2024-06-06)


### Features

* **container scan:** step to setup Docker Buildx ([8694b03](https://github.com/studiographene/github-action-workflows/commit/8694b034bb918f71e179f77b2249694d6ab3871c))


### Bug Fixes

* **container scan:** report format ([#26](https://github.com/studiographene/github-action-workflows/issues/26)) ([8694b03](https://github.com/studiographene/github-action-workflows/commit/8694b034bb918f71e179f77b2249694d6ab3871c))

## [1.6.3](https://github.com/studiographene/github-action-workflows/compare/v1.6.2...v1.6.3) (2024-06-06)


### Bug Fixes

* **container scan:** report formatting ([cdfd7e5](https://github.com/studiographene/github-action-workflows/commit/cdfd7e527db0a3b0514e36c36a57ba6527df30c2))

## [1.6.2](https://github.com/studiographene/github-action-workflows/compare/v1.6.1...v1.6.2) (2024-06-05)


### Bug Fixes

* **container scan:** NPM_TOKEN input as docker build arg ([#22](https://github.com/studiographene/github-action-workflows/issues/22)) ([e0ac31c](https://github.com/studiographene/github-action-workflows/commit/e0ac31cb75f290d1b4a24fd95b06882dd5ea6f5b))

## [1.6.1](https://github.com/studiographene/github-action-workflows/compare/v1.6.0...v1.6.1) (2024-05-24)


### Features

* **license scan:** license addition: MIT-0 ([97151af](https://github.com/studiographene/github-action-workflows/commit/97151af59eb0e39deda607dc42ad24f2e8d9bcf0))


### Bug Fixes

* releasing as v1.6.1 ([6460790](https://github.com/studiographene/github-action-workflows/commit/646079033850db79a30ab650701e42aa16a12d04))

## [1.6.0](https://github.com/studiographene/github-action-workflows/compare/v1.5.0...v1.6.0) (2024-05-23)


### Features

* **Mobile-scans:** Added mobile scan and centralised security scans workflow configuration ([#17](https://github.com/studiographene/github-action-workflows/issues/17)) ([82cf1e5](https://github.com/studiographene/github-action-workflows/commit/82cf1e523fdf7e3b7ff63f2b3eaef17684aee7cc))


### Bug Fixes

* **License scans:** updated the list of allowed licenses default values ([#19](https://github.com/studiographene/github-action-workflows/issues/19)) ([51814e1](https://github.com/studiographene/github-action-workflows/commit/51814e123ee135b945a78ab77d46515efd11810b))
* setting release verison to 1.6.0 ([#20](https://github.com/studiographene/github-action-workflows/issues/20)) ([10c1fa5](https://github.com/studiographene/github-action-workflows/commit/10c1fa5916efae5bf59ee83e794ffd2162c76f28))

## [1.5.0](https://github.com/studiographene/github-action-workflows/compare/v1.4.0...v1.5.0) (2024-05-16)


### Features

* added osv scan suppression config and json report support for semgrep and osv scans ([#15](https://github.com/studiographene/github-action-workflows/issues/15)) ([f913912](https://github.com/studiographene/github-action-workflows/commit/f913912c3fc15d72f4007d08532d37c4270b6b25))

## [1.4.0](https://github.com/studiographene/github-action-workflows/compare/v1.3.0...v1.4.0) (2024-05-15)


### Features

* **release-please:** deprecated workflow updated to googleapis ([#13](https://github.com/studiographene/github-action-workflows/issues/13)) ([f8bec34](https://github.com/studiographene/github-action-workflows/commit/f8bec34a53ba5b109b61eca53e91b47ddab8e5de))

## [1.3.0](https://github.com/studiographene/github-action-workflows/compare/v1.2.0...v1.3.0) (2024-05-08)


### Features

* **php-ci:** new workflow addition ([0a4f553](https://github.com/studiographene/github-action-workflows/commit/0a4f553909a26b4cf5872fb7fe06fd62e926b0e7))

## [1.2.0](https://github.com/studiographene/github-action-workflows/compare/v1.1.1...v1.2.0) (2024-05-08)


### Features

* **container-scan:** add report  only if it is PR ([44894dd](https://github.com/studiographene/github-action-workflows/commit/44894dd4ce64f7d52651302a3bf9e0331f1d010c))
* nodejs ci, and Pulse analytics made reusable workflow ([#10](https://github.com/studiographene/github-action-workflows/issues/10)) ([95c43c6](https://github.com/studiographene/github-action-workflows/commit/95c43c66c80105666a12c2ad36d6de4dc2621a42))

## [1.1.1](https://github.com/studiographene/github-action-workflows/compare/v1.1.0...v1.1.1) (2024-05-08)


### Bug Fixes

* **container-scan:** scan report job condition ([#7](https://github.com/studiographene/github-action-workflows/issues/7)) ([cd187bc](https://github.com/studiographene/github-action-workflows/commit/cd187bca0aa146e550ee0a1a720c1cd7f330c84a))

## [1.1.0](https://github.com/studiographene/github-action-workflows/compare/v1.0.0...v1.1.0) (2024-05-08)


### Features

* **container-scan:** trivy-container-scan workflow addition ([#4](https://github.com/studiographene/github-action-workflows/issues/4)) ([525b3bc](https://github.com/studiographene/github-action-workflows/commit/525b3bcd1cfee954cefb2c4ca9a76ece3d27e30d))

## 1.0.0 (2024-05-07)


### Features

* **auto-release:** release-please added ([69e2359](https://github.com/studiographene/github-action-workflows/commit/69e2359fb740cc2c41fe02b24b31fe92e4e7ce65))
* **iac-scan:** CheckOV IaC scan workflow addition ([#1](https://github.com/studiographene/github-action-workflows/issues/1)) ([a33ec19](https://github.com/studiographene/github-action-workflows/commit/a33ec19bc08c733c222dd34250f011b1f1889542))
* **pr agent:** Codium PR agent workflow added ([#3](https://github.com/studiographene/github-action-workflows/issues/3)) ([2e9ec5e](https://github.com/studiographene/github-action-workflows/commit/2e9ec5eb9106161903335192661b1f06237406ec))
* **release-please:** feature added newly ([50c717c](https://github.com/studiographene/github-action-workflows/commit/50c717c6fee76a257243165f8b9ab6ff9c6f956e))


### Bug Fixes

* **pr-agent:** Bot event filter from trigger ([b04e0fe](https://github.com/studiographene/github-action-workflows/commit/b04e0fe9a7997eaf92a52fbba0136d3fa31c79e5))
