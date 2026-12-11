Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62EC1606A31A
	for <linux-aspeed@archiver.kernel.org>; Fri, 11 Dec 2026 03:06:41 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlvcF6b7zz2ygL;
	Fri, 11 Dec 2026 14:06:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796958397;
	cv=none; b=JfRcQ0s7WcnGMNCzNqx1sAzwK2xqFO7yX6qCu10AF8DKDd+f4bBjAMZS9rtB1kHNrMepTEXLCJAjpY+lOsu2rBOsZGlNjjq4uGZWQsqpcpMYyXQ1pcVZM7lj4lUhqLcYaO/vmD7dlu5aRVj0k4kwY9O3Xy8h81zbnAJLh6DPQdDZzRY3M0saF8ZPrIRfwVVgp+As2tQ7cQKpunET8AIqVhxy5Wcgrs+chxJGRO8f1Jul15AaJ1YfcKSiHH/72aJtrm6FjlDZK9ZM5klHzRedd+LYH8D6LBYOit5f6KK89QsO1hJnT6QDfWfKUF0l+HowYNdkLufOLFlD4+F/2ZZNCw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796958397; c=relaxed/relaxed;
	bh=aWz9N87SZOCh/0VmZxZMeUaL6wsbiVB44Oi3ADipJUc=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-ID:References:
	 In-Reply-To:To:CC; b=XHqTbpMy0fvwZqoNdxep1vMUOys0XRpuGEuciH5CfJxqJe73DewLImi00tHYO37pj3XQBAkZg57QJHcs0PZg4DnlH5UCsJdsQifdZYoPah10fv8bsITXAYXXhlyOTztsbI4oouQeG875Dlwg1Vn4nWFszK5MdASttTiZyWvVRQ16dQSxBKHzyuX8u2hV5rYpmsKnUI7jsUn+C0CqeNDvRPeBY5QAHiqyQ5I8EJdU1ItnfpcTXSuz3taunz2fOcQ1JwKrUssfdoAf+6ahhoURsIJ+EE1gH3JfmzLKq35c3tYI9lnOH3ihxwL8gheJxXuSPjvxu/o4AyYf9+ZWdSbaUw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com; spf=pass (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=ryan_chen@aspeedtech.com; receiver=lists.ozlabs.org) smtp.mailfrom=aspeedtech.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=aspeedtech.com (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=ryan_chen@aspeedtech.com; receiver=lists.ozlabs.org)
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlvcF21hMz2ygJ
	for <linux-aspeed@lists.ozlabs.org>; Fri, 11 Dec 2026 14:06:37 +1100 (AEDT)
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Fri, 11 Dec
 2026 11:06:15 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Fri, 11 Dec 2026 11:06:15 +0800
From: Ryan Chen <ryan_chen@aspeedtech.com>
Date: Fri, 11 Dec 2026 11:06:18 +0800
Subject: [PATCH v9 06/10] EDAC/aspeed: Support chips with a single error
 address register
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
Message-ID: <20261211-edac-v9-6-c8fa9101bb42@aspeedtech.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796958374; l=2519;
 i=ryan_chen@aspeedtech.com; s=20251126; h=from:subject:message-id;
 bh=hWO936OQW7rQBwCwiCBclAeLT6UkaaJDDd/peznkdSY=;
 b=fut9Ot/rUk8mCdtHB5sSTTTkfsrvSEsz4aPziQW/GZiKc6kgYuM18mobepRLYN6gSr3wPHcMZ
 zn3p5qA7R25ALyRfG3ZEU9iKM+HMo/AY2Skb+Llek0PWnHy4svbsTyc
X-Developer-Key: i=ryan_chen@aspeedtech.com; a=ed25519;
 pk=Xe73xY6tcnkuRjjbVAB/oU30KdB3FvG4nuJuILj7ZVc=
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Prepare for the AST2700, which has only one failure address register
for both corrected and uncorrected errors. When more than one error is
pending, it isn't known which one the address belongs to, so report
them all without an address.

Signed-off-by: Ryan Chen <ryan_chen@aspeedtech.com>
---
Changes in v9:
- New patch, replacing "Allow reporting an error without an address".
  Use a per-chip flag instead of a per-call one, as suggested by the
  reviewer: on a chip with a single address register, report all errors
  without an address when more than one is pending.
---
 drivers/edac/aspeed_edac.c | 26 ++++++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/drivers/edac/aspeed_edac.c b/drivers/edac/aspeed_edac.c
index faec30dffbcb..e3cfafd7f078 100644
--- a/drivers/edac/aspeed_edac.c
+++ b/drivers/edac/aspeed_edac.c
@@ -39,6 +39,8 @@ struct aspeed_mc {
 	enum mem_type dram_type[2];
 	unsigned long mtype_cap;
 	bool unlock_needed;
+	/* one address register for all errors */
+	bool single_addr_reg;
 	irqreturn_t (*irq_handler)(int irq, void *arg);
 	void (*set_irq)(struct driver_priv *priv, bool enable);
 };
@@ -138,6 +140,27 @@ static void count_un_rec(struct mem_ctl_info *mci, u8 un_rec_cnt,
 	}
 }
 
+static void count_errors(struct mem_ctl_info *mci, u8 rec_cnt, u32 rec_addr,
+			 u8 un_rec_cnt, u32 un_rec_addr)
+{
+	struct driver_priv *priv = mci->pvt_info;
+
+	if (priv->mc->single_addr_reg && rec_cnt + un_rec_cnt > 1) {
+		if (rec_cnt)
+			edac_mc_handle_error(HW_EVENT_ERR_CORRECTED, mci,
+					     rec_cnt, 0, 0, 0, 0, 0, -1,
+					     "address(es) not available", "");
+		if (un_rec_cnt)
+			edac_mc_handle_error(HW_EVENT_ERR_UNCORRECTED, mci,
+					     un_rec_cnt, 0, 0, 0, 0, 0, -1,
+					     "address(es) not available", "");
+		return;
+	}
+
+	count_rec(mci, rec_cnt, rec_addr);
+	count_un_rec(mci, un_rec_cnt, un_rec_addr);
+}
+
 static irqreturn_t ast2400_irq_handler(int irq, void *arg)
 {
 	struct mem_ctl_info *mci = arg;
@@ -171,8 +194,7 @@ static irqreturn_t ast2400_irq_handler(int irq, void *arg)
 			ASPEED_MCR_INTR_CTRL_CLEAR, 0);
 
 	/* process recoverable and unrecoverable errors */
-	count_rec(mci, rec_cnt, rec_addr);
-	count_un_rec(mci, un_rec_cnt, un_rec_addr);
+	count_errors(mci, rec_cnt, rec_addr, un_rec_cnt, un_rec_addr);
 
 	if (!rec_cnt && !un_rec_cnt)
 		dev_dbg(mci->pdev, "received edac interrupt, but did not find any ECC counters\n");

-- 
2.34.1


