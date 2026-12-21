Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B2E606A332
	for <linux-aspeed@archiver.kernel.org>; Mon, 21 Dec 2026 05:09:40 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jt5sZ5mGnz2yf0;
	Mon, 21 Dec 2026 16:09:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797829778;
	cv=none; b=TZJ4Q6CXnEa+iUNxtkNplsG7G3UCK1OBaFM67b9RCoVKfHPBMm58RWM4MwLXnlbiTy/WoW0DTypmxAV4D3gIPNDF2+BxxG7lTU92p6F+isivm61tXEwRhCXnu8bEBR0BUC2Rxq5KmrdJvSYef6oa4hytgslKuzk2TBAgrj9RsIIymeOdBCsdJOCd/SvYFmNyEeaDhZicgndXnQ/s7oZju64yLwXmAkhY/bRx3E/nuSQvdev/EDyPlp3TBm+U8/9fiL6g66TDCu6NVjY0HvqpjyvSrmVgc2Vv0z/vC7sUCRYeZy8PnDVeJQp7K0ghLBCjxpMvCM0XXrR9HcjdmZVm1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797829778; c=relaxed/relaxed;
	bh=EuT1PCVB1w4X6GqXOftIKJq8qLWxX23TcrCYBiyqL+0=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-ID:References:
	 In-Reply-To:To:CC; b=k5n5DmwPxjeNtEDBsibGLrT3n/37PbVACcplkh+UwpBTlaGG+PqWuG5pHYi7D/wIPmRme/fmUUZHJTY75j24SECewJhl7npdm0SK2ckcEHBsNm+9DHZlnxGSP3s2K3pLyuKCsq774O+qLcem7vpSUOolg3wLNcqLiPlh4/Usf3fufDCwMZ/bTTLcGX1V6tBeJ4aTvQiPPKuGZdsYqquN+qpzRrDrXPnwcfIyBq4t3fFlOWNXdI/5TFPhXvjgUTpg3TvVZtIgJbAck0RS9TyIzyTyJDirWi1CaWb66c6HCH0lPVICrLW6vrpKFE9KKf1bLnYgNWDcDgUUfS0sZNHmfQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com; spf=pass (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=jacky_chou@aspeedtech.com; receiver=lists.ozlabs.org) smtp.mailfrom=aspeedtech.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=aspeedtech.com (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=jacky_chou@aspeedtech.com; receiver=lists.ozlabs.org)
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jt5sZ1M3Gz2ybK
	for <linux-aspeed@lists.ozlabs.org>; Mon, 21 Dec 2026 16:09:38 +1100 (AEDT)
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Mon, 21 Dec
 2026 13:09:20 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Mon, 21 Dec 2026 13:09:20 +0800
From: Jacky Chou <jacky_chou@aspeedtech.com>
Date: Mon, 21 Dec 2026 13:09:19 +0800
Subject: [PATCH 1/3] ARM: dts: aspeed: ast2400: Drop redundant
 faraday,ftgmac100 fallback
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261221-b4-fix-ftgmac100-compat-v1-1-a29287f9f764@aspeedtech.com>
References: <20261221-b4-fix-ftgmac100-compat-v1-0-a29287f9f764@aspeedtech.com>
In-Reply-To: <20261221-b4-fix-ftgmac100-compat-v1-0-a29287f9f764@aspeedtech.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, "Andrew
 Jeffery" <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>
CC: <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-aspeed@lists.ozlabs.org>, Jacky Chou <jacky_chou@aspeedtech.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797829759; l=1851;
 i=jacky_chou@aspeedtech.com; s=20251031; h=from:subject:message-id;
 bh=3aq4OMXlhpaABTq2fvgzcaAgD3fhRG6wxuO2UCno4zg=;
 b=lsM8HJlDx/+VvvEpBzLgugexcf0HWdv3mT+LX40ZD/NwpMfsdYwfMiclP43YUwMFtXAwq1KKR
 qs3fZnmGc4dC04CR+0gVOnLZWnCHxrY97S5V3sSayBGT5uWhqkZUj5P
X-Developer-Key: i=jacky_chou@aspeedtech.com; a=ed25519;
 pk=8XBx7KFM1drEsfCXTH9QC2lbMlGU4XwJTA6Jt9Mabdo=
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The two AST2400 MAC nodes are still declared with the generic
"faraday,ftgmac100" string paired alongside "aspeed,ast2400-mac".
ftgmac100_of_match[] has had a dedicated AST2400 entry since commit
03a2aba50b2c ("net: ftgmac100: List all compatibles"), so the fallback
has not been needed to bind these nodes for a long time.

A pending dt-bindings change makes each Aspeed compatible standalone
and drops the two-string form from the schema, since it also adds
per-compatible clocks/clock-names constraints that cannot be expressed
cleanly while straddling the generic fallback. Once that change lands,
dtbs_check will flag these nodes for having too long a compatible
list.

Drop the redundant fallback now so this file stays clean against the
new binding.

Link: https://lore.kernel.org/r/20261208135455.GA3751271-robh@kernel.org
Signed-off-by: Jacky Chou <jacky_chou@aspeedtech.com>
---
 arch/arm/boot/dts/aspeed/aspeed-g4.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/aspeed/aspeed-g4.dtsi b/arch/arm/boot/dts/aspeed/aspeed-g4.dtsi
index c3d4d916c69b..201982055113 100644
--- a/arch/arm/boot/dts/aspeed/aspeed-g4.dtsi
+++ b/arch/arm/boot/dts/aspeed/aspeed-g4.dtsi
@@ -129,7 +129,7 @@ cvic: interrupt-controller@1e6c2000 {
 		};
 
 		mac0: ethernet@1e660000 {
-			compatible = "aspeed,ast2400-mac", "faraday,ftgmac100";
+			compatible = "aspeed,ast2400-mac";
 			reg = <0x1e660000 0x180>;
 			interrupts = <2>;
 			clocks = <&syscon ASPEED_CLK_GATE_MAC1CLK>;
@@ -137,7 +137,7 @@ mac0: ethernet@1e660000 {
 		};
 
 		mac1: ethernet@1e680000 {
-			compatible = "aspeed,ast2400-mac", "faraday,ftgmac100";
+			compatible = "aspeed,ast2400-mac";
 			reg = <0x1e680000 0x180>;
 			interrupts = <3>;
 			clocks = <&syscon ASPEED_CLK_GATE_MAC2CLK>;

-- 
2.34.1


