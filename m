Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8F85606A31A
	for <linux-aspeed@archiver.kernel.org>; Mon, 21 Dec 2026 05:09:40 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jt5sb3x0Sz2yf5;
	Mon, 21 Dec 2026 16:09:39 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797829779;
	cv=none; b=hkLkMPd4uwBPhZLpDHla/4Z2WkW16ny5rMoZNeo0nLw7DP01aA/1IzR7rtQa/t3/2Aw+VbMEr7Xtna6dsiOGgRZm+Wra/NWZ+pmpxEtjZUuxuqjThHUCEKR0Ba+QLf6aY+TtgbpLAfPf/QYoFEL55E8V9GfSF8YKDWzrU48n9HQVDM4/zRgy4gqFEpAvbouzWSTLB0JR86/XiZLvzq9qSmSMtBE8z8xYSKR0GdwMUuV4C//gAHBe6ZL+hQr7QnmMZMDR47BsNR8tU1nUBjOAmcIO58ro6kI9vf/Z4yW5dCfaTSLTSAj4aqdmXvoYq9IWDJNMxRJ6Wvs+fC7Jg6BpnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797829779; c=relaxed/relaxed;
	bh=uOXNJ9XxtYbBoA+Wp5vwo56m+ViN7553MrlwdjY6Az8=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-ID:References:
	 In-Reply-To:To:CC; b=BB/Y6slTwifdcQLgNskfwLWOtUOv5m6i8KN7VMh6kjvbHqT/uT7VAF8/5DkeyaE//gxfb4O3YxasBogS5GpaNJtG0SR3yO+vAXgTXMylw3rMzEpSuAwhO6QhrDAVf6UnveGXOBlFJFhTgDXz/IIWXZREEfdwT/mwWYpawauaOW60j/ynNNvRNTj6nmyYV8Dyx84wCPJtK/jdQS1IvHrV8QKhsmTSC9PvK4fc9ymgUc4Ttmi6ucuYaCGZieyjEu1loEb4n+rhFaAtD+bvl1D479BWCt2nQZe/8UYJemP9OGjFmFGPRJFKS6/Fur2JRJqigrhxJEPd3pFvGArDikRNqw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com; spf=pass (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=jacky_chou@aspeedtech.com; receiver=lists.ozlabs.org) smtp.mailfrom=aspeedtech.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=aspeedtech.com (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=jacky_chou@aspeedtech.com; receiver=lists.ozlabs.org)
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jt5sZ6gX6z2ybK
	for <linux-aspeed@lists.ozlabs.org>; Mon, 21 Dec 2026 16:09:38 +1100 (AEDT)
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Mon, 21 Dec
 2026 13:09:20 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Mon, 21 Dec 2026 13:09:20 +0800
From: Jacky Chou <jacky_chou@aspeedtech.com>
Date: Mon, 21 Dec 2026 13:09:20 +0800
Subject: [PATCH 2/3] ARM: dts: aspeed: ast2500: Drop redundant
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
Message-ID: <20261221-b4-fix-ftgmac100-compat-v1-2-a29287f9f764@aspeedtech.com>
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
 bh=jnJnnTHBeJShwGJRv4A4AIQhIukkcgwVKp8eOCGSadM=;
 b=a6ZkJXMb6nkWpnwvZ8EWPcBqPLtBjOVD+La8RmzH2JxeudEDBWyNFKW5TRrl5qV+O2PXqbHgS
 a1d3lrFMU5cDGqkbSQQ45k07m5KFOdeaKXcScEO8yyJ/XNlE8YQKOf4
X-Developer-Key: i=jacky_chou@aspeedtech.com; a=ed25519;
 pk=8XBx7KFM1drEsfCXTH9QC2lbMlGU4XwJTA6Jt9Mabdo=
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The two AST2500 MAC nodes are still declared with the generic
"faraday,ftgmac100" string paired alongside "aspeed,ast2500-mac".
ftgmac100_of_match[] has had a dedicated AST2500 entry since commit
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
 arch/arm/boot/dts/aspeed/aspeed-g5.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/aspeed/aspeed-g5.dtsi b/arch/arm/boot/dts/aspeed/aspeed-g5.dtsi
index 39500bdb4747..bc301fdb5b59 100644
--- a/arch/arm/boot/dts/aspeed/aspeed-g5.dtsi
+++ b/arch/arm/boot/dts/aspeed/aspeed-g5.dtsi
@@ -147,7 +147,7 @@ cvic: interrupt-controller@1e6c2000 {
 		};
 
 		mac0: ethernet@1e660000 {
-			compatible = "aspeed,ast2500-mac", "faraday,ftgmac100";
+			compatible = "aspeed,ast2500-mac";
 			reg = <0x1e660000 0x180>;
 			interrupts = <2>;
 			clocks = <&syscon ASPEED_CLK_GATE_MAC1CLK>;
@@ -155,7 +155,7 @@ mac0: ethernet@1e660000 {
 		};
 
 		mac1: ethernet@1e680000 {
-			compatible = "aspeed,ast2500-mac", "faraday,ftgmac100";
+			compatible = "aspeed,ast2500-mac";
 			reg = <0x1e680000 0x180>;
 			interrupts = <3>;
 			clocks = <&syscon ASPEED_CLK_GATE_MAC2CLK>;

-- 
2.34.1


