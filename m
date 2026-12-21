Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D688F606A333
	for <linux-aspeed@archiver.kernel.org>; Mon, 21 Dec 2026 05:09:42 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jt5sc21w0z2ygh;
	Mon, 21 Dec 2026 16:09:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797829780;
	cv=none; b=ZqFoT8W0cmLjjUL8X3evti1gs3eXqWaOpsk8KkUr0pjiuucZICYCNiw7vax+jStzcVGhQl7gv/ZTwJEZOucPepT1YQvjMJrebu1I2h0x0jCrejwjD6DnKCg9THnKhEegxIocpY3QLi0pkvvql/gIGVxtps2aFa2kmPPApjP8lGV2Ff9BboKPjf7BcxtjPLeRmiQBbRbMiqONzjbKYVnq2h9kkYEq1YCJJletH6b9GBMYyfipFiZu3jSc71qpumrhh76QxBPhizsrVA9OEbFKrmm4is3QVIgIxi0rj925QBFszKlaXrGKDZlHAR10s3mjyrl72uxh1BFMrgTzBsibpw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797829780; c=relaxed/relaxed;
	bh=SZNandrzA1bfeWC4Dgn+vgK9v3+0z2YPBmcJzw1Sgs8=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-ID:References:
	 In-Reply-To:To:CC; b=dcOWekwf7CG0hBPWP1BsII+dxHh5AZw1ctyZ3ivTEerXFQmVZ4hxYF1J9KKowRr9clhbLsBBs98w00W+Kw/JspnQfq9nUb/zrHEUytOmEckGsVeucvvTagx8Xocqc3AxNYA352KT+COrINdaY6+jCwd409Dfobi+2dheQS5D9OhBabejyHpj2TMUI8/kV12PPrIlU4q9s3Na6Mo3tU3ZhOkUE7uBGHM+OcpF47ZDMdeUIvitjU009ely4NDZPvIK6m56rQjY2F9YbP3lUryMxjDitR8NUNkM3LLXU+Pl4Yp+mUlmxhF41/fGiR7i7mB9MkFgPcMJove/MMCAk48zWQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com; spf=pass (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=jacky_chou@aspeedtech.com; receiver=lists.ozlabs.org) smtp.mailfrom=aspeedtech.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=aspeedtech.com (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=jacky_chou@aspeedtech.com; receiver=lists.ozlabs.org)
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jt5sb503bz2ybK
	for <linux-aspeed@lists.ozlabs.org>; Mon, 21 Dec 2026 16:09:39 +1100 (AEDT)
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Mon, 21 Dec
 2026 13:09:20 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Mon, 21 Dec 2026 13:09:20 +0800
From: Jacky Chou <jacky_chou@aspeedtech.com>
Date: Mon, 21 Dec 2026 13:09:21 +0800
Subject: [PATCH 3/3] ARM: dts: aspeed: ast2600: Drop redundant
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
Message-ID: <20261221-b4-fix-ftgmac100-compat-v1-3-a29287f9f764@aspeedtech.com>
References: <20261221-b4-fix-ftgmac100-compat-v1-0-a29287f9f764@aspeedtech.com>
In-Reply-To: <20261221-b4-fix-ftgmac100-compat-v1-0-a29287f9f764@aspeedtech.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, "Andrew
 Jeffery" <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>
CC: <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-aspeed@lists.ozlabs.org>, Jacky Chou <jacky_chou@aspeedtech.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797829759; l=2537;
 i=jacky_chou@aspeedtech.com; s=20251031; h=from:subject:message-id;
 bh=4MqwRB06kxgT4VbLQ0OUeGRL0tRKavEZJPsg2IHQwag=;
 b=Dm5DPhSP09sncgBQk1KBb3FIk+CO0Xc1e8Hk8sOh4DTG+ojrPzvshQ0D6C2VUAF4oJfPV+D/T
 /pztON0ra1rAk8XFvIoeIuYOJ/fSO+vk1uU6aSDk8iILFgO1w9VVuxm
X-Developer-Key: i=jacky_chou@aspeedtech.com; a=ed25519;
 pk=8XBx7KFM1drEsfCXTH9QC2lbMlGU4XwJTA6Jt9Mabdo=
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The four AST2600 MAC nodes are still declared with the generic
"faraday,ftgmac100" string paired alongside "aspeed,ast2600-mac".
ftgmac100_of_match[] has had a dedicated AST2600 entry since commit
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
 arch/arm/boot/dts/aspeed/aspeed-g6.dtsi | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/arm/boot/dts/aspeed/aspeed-g6.dtsi b/arch/arm/boot/dts/aspeed/aspeed-g6.dtsi
index edf4b74f5aba..0deb5f379604 100644
--- a/arch/arm/boot/dts/aspeed/aspeed-g6.dtsi
+++ b/arch/arm/boot/dts/aspeed/aspeed-g6.dtsi
@@ -240,7 +240,7 @@ mdio3: mdio@1e650018 {
 		};
 
 		mac0: ethernet@1e660000 {
-			compatible = "aspeed,ast2600-mac", "faraday,ftgmac100";
+			compatible = "aspeed,ast2600-mac";
 			reg = <0x1e660000 0x180>;
 			interrupts = <GIC_SPI 2 IRQ_TYPE_LEVEL_HIGH>;
 			clocks = <&syscon ASPEED_CLK_GATE_MAC1CLK>;
@@ -248,7 +248,7 @@ mac0: ethernet@1e660000 {
 		};
 
 		mac1: ethernet@1e680000 {
-			compatible = "aspeed,ast2600-mac", "faraday,ftgmac100";
+			compatible = "aspeed,ast2600-mac";
 			reg = <0x1e680000 0x180>;
 			interrupts = <GIC_SPI 3 IRQ_TYPE_LEVEL_HIGH>;
 			clocks = <&syscon ASPEED_CLK_GATE_MAC2CLK>;
@@ -256,7 +256,7 @@ mac1: ethernet@1e680000 {
 		};
 
 		mac2: ethernet@1e670000 {
-			compatible = "aspeed,ast2600-mac", "faraday,ftgmac100";
+			compatible = "aspeed,ast2600-mac";
 			reg = <0x1e670000 0x180>;
 			interrupts = <GIC_SPI 32 IRQ_TYPE_LEVEL_HIGH>;
 			clocks = <&syscon ASPEED_CLK_GATE_MAC3CLK>;
@@ -264,7 +264,7 @@ mac2: ethernet@1e670000 {
 		};
 
 		mac3: ethernet@1e690000 {
-			compatible = "aspeed,ast2600-mac", "faraday,ftgmac100";
+			compatible = "aspeed,ast2600-mac";
 			reg = <0x1e690000 0x180>;
 			interrupts = <GIC_SPI 33 IRQ_TYPE_LEVEL_HIGH>;
 			clocks = <&syscon ASPEED_CLK_GATE_MAC4CLK>;

-- 
2.34.1


