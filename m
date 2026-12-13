Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4FC9606A329
	for <linux-aspeed@archiver.kernel.org>; Sun, 13 Dec 2026 12:46:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sJ5PpdJf
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnNN66djkz2yY1;
	Sun, 13 Dec 2026 23:46:14 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1330"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797165974;
	cv=none; b=Y2jDsCrSpbkwopVPLTrChuPFHMp+vi/8zFQl1Ee/bvEEzj5pDiZOeTV+hdXuHY9fowWyEm0w23BaJKPt0e3gTOE5Ms4Si+bUo1bPAiHDxMdYzQXPwCyxXaQUNoAk7rgGFFTVrAa5ogNeoLLWfNQEPE9pvkoh87mhb/U0ZcMn6WPkTvDEOoSRsAuzBNLnmolJcpwjK7PNbzqYRvq7XrvJOPKbJdKrloJqqWUQ3K1jdYdH6Y+IIjXyIMviTZTqpIx1gdvdGB7oPi5qE7F+Mtx8jlIj4tWu/3K5bcGhT0tTG80E0phcfgarCnAAFf9FibFIS4+y9Hh/XlKjTqZ/EYeTbg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797165974; c=relaxed/relaxed;
	bh=uLBRR7pa7VWC8fNrKO6UXFo21imzAW08WqrcWPZrmHo=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=CtlDYDD4Uj86580ZIlDcJr+blXrc/q0HkYAjKXMV99BxLV7mDvmquebWIIPgRms/akqhFTOS2zWfyPOsduEHOuAKE/FYCn6HaHXvp3DD8Drcx8R4ZQFSYdiN8t/zNaKp5/X+FXNwDUW9HI43cBp8R+E/2zlJQp0ZE75K/uCX95MEpahXR20wQVJLhe11VVBRJHaNJHyT0tA+LFbd5p4q0zLMjHotyMLBC04ev/ycO00ierKwuWvOL9zuBcPKshAU0aZTPldUeOPKrcyI/RoMx+qFSZM7GFhM+RLG1MNulOBsztjE+6qB629ijVx1j64n3HfkMHBD22OWZF7jCMCXJg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sJ5PpdJf; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1330; helo=mail-dy1-x1330.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sJ5PpdJf;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1330; helo=mail-dy1-x1330.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1330.google.com (mail-dy1-x1330.google.com [IPv6:2607:f8b0:4864:20::1330])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnNN359Djz2xfX
	for <linux-aspeed@lists.ozlabs.org>; Sun, 13 Dec 2026 23:46:11 +1100 (AEDT)
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-3869f03af6aso2670533eec.1
        for <linux-aspeed@lists.ozlabs.org>; Sun, 13 Dec 2026 04:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797165969; x=1797770769; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uLBRR7pa7VWC8fNrKO6UXFo21imzAW08WqrcWPZrmHo=;
        b=sJ5PpdJf0mU+gsNr6xpV1yDKndCwoyXy8qscLKEMTM3OPEYGgtNWPYM7kWmpL/rCAn
         0vyQHcM9OKTqrgOVOQv+azdKjj6nDXxiB+IeS0MbZ3rYfchJ2kdIp0YLGFTyYKeIFnzg
         Ik3ZgqKtSr3U01SRl61H+Y2ITOSaXrBIrEPPPhqzDTiHCvAy4ccf8CgWXIDd4Hxo+T4D
         sG1K54IQTgu7+rQZzF5njoyJFFmQ1YQvorniomUjkeURt5X0m1P824gRtrG+30CFPAhs
         4agDVG1fSMPN8V3w2dHb9CoVcszhrlynFY2nSgSR7b028+ZHcUdUVjjWp3il7WDUPHTQ
         SA2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797165969; x=1797770769;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uLBRR7pa7VWC8fNrKO6UXFo21imzAW08WqrcWPZrmHo=;
        b=RuWZVdjUyOm+AUk23eXn9p+ARel1Ox+VHtb52UjSXJ89dA244xyl0Tz+lflFpbPNgQ
         mliBW6oFsKhObYrQ0yOKw5kVDKq7vvVA1AeKBAgMKg/IrGX1l6HDdQzOg61r5NOui8fB
         FLN1a40z1f9BVYqhTIAV2kCHCF01Fxf+eVN+oYp+tXx5C3SssWfDHxkK14NmnGZFHEjf
         47zIoVarxrxYlm5Ae3l+EOXyPWORdDHj6tokZoaFWwZ2SLgNhgYp1tkB+Qt8gBkHsq6U
         TwOKjcnVOpP/98PcddwyLE+K3G4bFLQjt1lG6RpZKs3xL1DiZrOdBCSq+Dy5St8UPg3M
         BI9A==
X-Forwarded-Encrypted: i=1; AL+hErHuJkoLpMHL/tbUoqemeGNP29/WdCzZWz0kfkVEFdocRjZ/LPxzjLLHhZ24TxwJJLWCBz0lwrTxOQWV/3w=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uELp1+Vm90luoEQ0ZewEKKE37WIjUDp+w+XvEL/0IzZG8OnBTRx
	a4wPRN5HPCHgmODZdl6uOpv7iQiZEMjyfZMqgqvkDvan+5WfpMdznuao
X-Gm-Gg: AZFdTZeK6I5haVlEgEvH11Xw2rnRK/ae/U1zcgTyuafMFFSHeTv1q9iiZH2pZCHma8w
	cTaHCG8n3Tx7Gd3/D4ZfjuuLwU3TS9u9dtA2+1p1jzbPIx97x8WZnth4yl2WDWV6Lud/Ihj0/MH
	KvIwWwFkkkKQjuVbF4HOXop8DEhBGySoPQpvq/QPYyz71BTPapsZh7B4UvTSJWTCVqZVha8F3AU
	8nfmZVptC212UK85Rq5ArpPXV3ZLl7TmwywaxA5EeA2BfyGPxndwlzvPCvl0xrAHXN8NBbjP2/D
	Ykmj6aQGMZwzdNoPD1/TXuDdLGZ8f3Ob9LRJaRrRSOFiRacG3aJXd/5iUvE1mVtPf5eprISNXdH
	UqDA633tn817l/X9bh3R959HcgQQALao8g6TYqFrh6L0Cmy6b7nMdKJkvDSPb3C2Ks6NkLfztxE
	LTTjHyzSA+OjrCYNBjiw4Mxrn3gAKNZh0LIwPYcoPl/jTVG0zLMhG97HbAPxrzvvDE5vgSxHemu
	MeEeWZh0bBAxAffLrf/DxmUGWac03oLsibhxMb0KwmlEUEwNHNBXF5B7AaCMcIHrteQ+rGDavD4
	ybVLFvqu7rn1OFQde088zU71q03BgG0hosA8fc3Q2rnhgOI=
X-Received: by 2002:a05:7300:7307:b0:387:632e:ab64 with SMTP id 5a478bee46e88-389f4d9d7a5mr6324183eec.13.1797165968716;
        Sun, 13 Dec 2026 04:46:08 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm19881855eec.26.2026.12.13.04.46.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:46:08 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: Rob Herring <robh@kernel.org>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/ASPEED MACHINE SUPPORT),
	linux-aspeed@lists.ozlabs.org (moderated list:ARM/ASPEED MACHINE SUPPORT),
	linux-kernel@vger.kernel.org (open list),
	Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Subject: [PATCH v11 0/2] ARM: dts: aspeed: Add ASRock Rack B650D4U BMC
Date: Sun, 13 Dec 2026 18:15:39 +0530
Message-ID: <20261213124542.127482-1-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-aspeed@lists.ozlabs.org
List-Id: <linux-aspeed.lists.ozlabs.org>
List-Help: <mailto:linux-aspeed+help@lists.ozlabs.org>
List-Owner: <mailto:linux-aspeed+owner@lists.ozlabs.org>
List-Post: <mailto:linux-aspeed@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linux-aspeed/>,
  <https://lists.ozlabs.org/pipermail/linux-aspeed/>
List-Subscribe: <mailto:linux-aspeed+subscribe@lists.ozlabs.org>,
  <mailto:linux-aspeed+subscribe-digest@lists.ozlabs.org>,
  <mailto:linux-aspeed+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ASRock Rack B650D4U is an AMD EPYC 4004/4005 and Ryzen 7000/8000/
9000 server motherboard with an AST2600 BMC for out-of-band management.
This series adds upstream Linux device-tree support so Linux and OpenBMC
can use the existing AST2600 drivers on the B650D4U.

Link: https://www.asrockrack.com/general/productdetail.asp?Model=B650D4U

Changes in v11:
- Rewrite the cover letter and DTS commit message to explain the platform,
  its use cases, and the motivation for upstream support, following review.
- Keep the v10 device-tree content unchanged.

Changes in v10:
- Restore the binding Acked-by from Krzysztof's earlier review [R1].
- Place asrock,b650d4u-bmc after the aspeed entries, as in v7/v8.
- Use the inherited serial4/UART5 alias for stdout.
- Consolidate the root node and address DTS-style feedback.

Changes in v9 [9]:
- Enable ADC0 and ADC1 with 2.5-V internal references and pin groups.
- Add the sixteen-channel IIO-to-hwmon bridge.
- Rebase onto the Aspeed ARM DT maintainer branch and normalize GPIO
  comma spacing. The binding Acked-by and compatible ordering regressions
  were corrected in v10.

Changes in v8 [8]:
- Correct the validation report to multi_v7_defconfig with ARCH_ASPEED
  and MACH_ASPEED_G6 enabled; retain the DTS and scoped review trailer.

Changes in v7 [7]:
- Correct GPIOP reset/power/NMI button/control names and remove the
  obsolete F5 reset name; leave the binding unchanged.
- Subsequent review requested the validation correction and carrying
  Andrew's review tag forward [R4].

v6:
- Prepared locally only; no public submission. The sent version number
  moved from v5 to v7.

Changes in v5 [5]:
- Add I2C7 EEPROM/NVMEM for MAC0 and select rgmii-id.
- Use the standard OpenBMC 64-MiB flash layout.
- Add initial GPIO names and the reusable 16-MiB graphics pool.
- Drop the previous RX-delay-only justification.
- Follow-up review requested GPIO mapping/style and threading fixes
  [R2, R3]. Andrew's Reviewed-by applies only to MAC0/MDIO.

Changes in v4 [4]:
- Correct memory size to 512 MiB and add explicit flash partitions.
- Report RGMII traffic tests and select rgmii-rxid; that delay rationale
  was challenged and superseded by the rgmii-id selection in v5.
- Order peripheral nodes alphabetically by label.

Earlier public submissions:
- v3 [3]: board-compatible/DTS series. Krzysztof supplied the binding
  Acked-by and requested preservation of review tags [R1].
- v2 [2]: early board DTS, including UART5 via serial4. Its complete
  per-version changelog was not recovered; the archived patch is linked
  rather than inferring an unsupported change list.
- Initial submission [1]: board binding/DTS, with QEMU console and
  board-identification testing reported in the cover.

Review tags:
The binding carries Krzysztof's original Acked-by address. Andrew's
Reviewed-by remains explicitly restricted to MAC0 and MDIO nodes;
no complete-board review is claimed.

Validation:
- dt_binding_check passed for arm/aspeed/aspeed.yaml using dtschema 2026.12.
- CHECK_DTBS=y built aspeed/aspeed-bmc-asrock-b650d4u.dtb successfully.
  It reported unmatched schemas for inherited aspeed,ast2600-lhc and
  aspeed,ast2600-i3c-global nodes; no B650D4U-specific error was reported.
- Strict dt-check-style, whitespace, and checkpatch checks passed on v10.
  These checks are not a complete kernel build or boot test.

Both ADC engines, twelve configured voltage rails and recovery after BMC
restart were tested in a custom Linux 6.18.24 OpenBMC image with the same
ADC settings. That image has separate power-control changes, a different
flash layout and ttyS0 console configuration. The complete upstream DTS,
including v10's ttyS4 console selection, has not been boot-tested.
Voltage scaling is userspace configuration outside this series.

Base: 8db593481c8669eddb8b4e21ea44f3fa11d9f030, aspeed/arm/dt
https://git.kernel.org/pub/scm/linux/kernel/git/bmc/linux.git

Previous submissions and review discussions:
[1] https://lore.kernel.org/all/20260512175019.47548-1-prasanth.padarthi10@gmail.com/
[2] https://lists.infradead.org/pipermail/linux-arm-kernel/2026-May/1129461.html
[3] https://lore.kernel.org/all/20260518033440.17569-1-prasanth.padarthi10@gmail.com/
[4] https://lore.kernel.org/all/20260830182036.284736-1-prasanth.padarthi10@gmail.com/
[5] https://lore.kernel.org/all/20260915013110.4780-1-prasanth.padarthi10@gmail.com/
[7] https://lore.kernel.org/all/cover.1790079398.git.prasanth.padarthi10@gmail.com/
[8] https://lore.kernel.org/all/20261002062933.26497-1-prasanth.padarthi10@gmail.com/
[9] https://lore.kernel.org/all/20261027034911.99482-1-prasanth.padarthi10@gmail.com/
[R1] https://lore.kernel.org/all/20260518-rustling-watchful-viper-b9c4b4@quoll/
[R2] https://lkml.iu.edu/2609.2/00630.html
[R3] https://lkml.iu.edu/2609.2/00642.html
[R4] https://lists.openwall.net/linux-kernel/2026/09/22/1982

Prasanth Kumar Padarthi (2):
  dt-bindings: arm: aspeed: Add ASRock Rack B650D4U
  ARM: dts: aspeed: Add ASRock Rack B650D4U BMC

 .../bindings/arm/aspeed/aspeed.yaml           |   1 +
 arch/arm/boot/dts/aspeed/Makefile             |   1 +
 .../dts/aspeed/aspeed-bmc-asrock-b650d4u.dts  | 169 ++++++++++++++++++
 3 files changed, 171 insertions(+)
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u.dts


base-commit: 8db593481c8669eddb8b4e21ea44f3fa11d9f030
-- 
2.47.3


