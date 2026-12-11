Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94EA0606A31A
	for <linux-aspeed@archiver.kernel.org>; Fri, 11 Dec 2026 03:06:42 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlvcG50vbz2ygm;
	Fri, 11 Dec 2026 14:06:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796958398;
	cv=none; b=Bg39ECrvlaoFa9R3WDvOmQGpgKwpRAS1tWcAJejMdlXWjQxHm6jTJAKlcR/OJNEnTlqsJa3cbz7YHP8wSTtVgiS0I4s6qIxOih5n9bb5xyGyoA4/4y7Xnf84KnI+XbfkL1FT7iomNRn2vD8hMOKbLugh0Z+HX6Z2sxg3LXG5AL2PBon3pz9xHkG+kPtiFiBbebusHoT1V8l7cyxqZ5dlLzjVAmGkjAN6JN4FL/GVoMt/ac0qi5ivMBKlTXpqQ7wTzl3nHlFMnGaPvo1V7LQJVBhSVDMSUwaVmdx4S0U0Mpp7LftC4v4RKmboMv3+SFFShIE8MyOJkFCIsVjElH2cbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796958398; c=relaxed/relaxed;
	bh=VRcTECC8ogBgfK8E6jBrw+7uYmy5HIi5OUyWihI/dq8=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-ID:References:
	 In-Reply-To:To:CC; b=jii06B0HV/X2pgl+A9S5K+SbcCUSVTvbtjVXSluSD3/4ZQV18mcX+tLYJSyy++J03dlxk29BhzMRwXxrkXeUEv1vr8JgnWM3PthkcOFRHWcC+c+GplK/wNYdF1JMi2w9v+KrvI7P8IUsX210f9IJx9numwwo7ayOJxwqM6KabdbIfpknoGvjr2cVrUckpOKMCVLaw6CKMFn/QmdcIHPps8k0Wqr99N1WSA8PBiQPYGQ5eh7ztDaxJW+Iu/l1LPzT8esiKPl8kvqj+rx+pFkZJSmbVlIHgKEZRumxTDwFRlw/ZB7Qjzg97PK7uaTeb9IJ1jTeVvyyq6t0t/R69RJF6Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com; spf=pass (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=ryan_chen@aspeedtech.com; receiver=lists.ozlabs.org) smtp.mailfrom=aspeedtech.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=aspeedtech.com (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=ryan_chen@aspeedtech.com; receiver=lists.ozlabs.org)
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlvcG0QkXz2ygJ
	for <linux-aspeed@lists.ozlabs.org>; Fri, 11 Dec 2026 14:06:38 +1100 (AEDT)
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Fri, 11 Dec
 2026 11:06:15 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Fri, 11 Dec 2026 11:06:15 +0800
From: Ryan Chen <ryan_chen@aspeedtech.com>
Date: Fri, 11 Dec 2026 11:06:19 +0800
Subject: [PATCH v9 07/10] EDAC/aspeed: Allow error addresses above 4 GiB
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
Message-ID: <20261211-edac-v9-7-c8fa9101bb42@aspeedtech.com>
References: <20261211-edac-v9-0-c8fa9101bb42@aspeedtech.com>
In-Reply-To: <20261211-edac-v9-0-c8fa9101bb42@aspeedtech.com>
To: Stefan Schaeckeler <sschaeck@cisco.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>,
	Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>, Billy Tsai
	<billy_tsai@aspeedtech.com>
CC: <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-aspeed@lists.ozlabs.org>, <linux-kernel@vger.kernel.org>,
	<linux-edac@vger.kernel.org>, Ryan Chen <ryan_chen@aspeedtech.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796958374; l=1719;
 i=ryan_chen@aspeedtech.com; s=20251126; h=from:subject:message-id;
 bh=6PoXsT57QRkPWiJIQyBuORWzG6kmVzLIhfHP78YudBM=;
 b=G6fv1NBW7QELPZNigOjIO1CRTdYZy+Ie2oT4AoNI4rBPqxSzX3PrPFiy3yhoepjSS/6fI2Q+r
 BnZdU9f6ZkKDtqodkuPnnFtAkHx/9cLyRZW2mq5rBaqTnBhRq2E2nvX
X-Developer-Key: i=ryan_chen@aspeedtech.com; a=ed25519;
 pk=Xe73xY6tcnkuRjjbVAB/oU30KdB3FvG4nuJuILj7ZVc=
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Prepare for the AST2700, which can report failure addresses above
4 GiB. They don't fit in 32 bits.

Signed-off-by: Ryan Chen <ryan_chen@aspeedtech.com>
---
 drivers/edac/aspeed_edac.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/edac/aspeed_edac.c b/drivers/edac/aspeed_edac.c
index e3cfafd7f078..84e7f9851b9f 100644
--- a/drivers/edac/aspeed_edac.c
+++ b/drivers/edac/aspeed_edac.c
@@ -77,10 +77,11 @@ static void mcr_update_bits(struct driver_priv *priv, u32 reg, u32 mask,
 	spin_unlock_irqrestore(&priv->lock, flags);
 }
 
-static void count_rec(struct mem_ctl_info *mci, u8 rec_cnt, u32 rec_addr)
+static void count_rec(struct mem_ctl_info *mci, u8 rec_cnt,
+		      phys_addr_t rec_addr)
 {
 	struct csrow_info *csrow = mci->csrows[0];
-	u32 page, offset, syndrome;
+	unsigned long page, offset, syndrome;
 
 	if (!rec_cnt)
 		return;
@@ -109,10 +110,10 @@ static void count_rec(struct mem_ctl_info *mci, u8 rec_cnt, u32 rec_addr)
 }
 
 static void count_un_rec(struct mem_ctl_info *mci, u8 un_rec_cnt,
-			 u32 un_rec_addr)
+			 phys_addr_t un_rec_addr)
 {
 	struct csrow_info *csrow = mci->csrows[0];
-	u32 page, offset, syndrome;
+	unsigned long page, offset, syndrome;
 
 	if (!un_rec_cnt)
 		return;
@@ -140,8 +141,9 @@ static void count_un_rec(struct mem_ctl_info *mci, u8 un_rec_cnt,
 	}
 }
 
-static void count_errors(struct mem_ctl_info *mci, u8 rec_cnt, u32 rec_addr,
-			 u8 un_rec_cnt, u32 un_rec_addr)
+static void count_errors(struct mem_ctl_info *mci,
+			 u8 rec_cnt, phys_addr_t rec_addr,
+			 u8 un_rec_cnt, phys_addr_t un_rec_addr)
 {
 	struct driver_priv *priv = mci->pvt_info;
 

-- 
2.34.1


