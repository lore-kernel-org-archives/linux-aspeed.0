Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B673606A32C
	for <linux-aspeed@archiver.kernel.org>; Sat,  5 Dec 2026 00:54:04 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jh8y129hBz2yqN;
	Sat, 05 Dec 2026 11:54:01 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796432041;
	cv=none; b=NrOpjMzYVi0NmaRYe2a3I0T6c73iSHNFe8/wxFLflOxtAiWYuY9qtfynnL6CAUL17R2Ft/KndgVd3yeKnqPJU2Pl8y4Gqy01pei545LTeinRzs7d0EBuAGUtWme/drsbbpXSceN3tkiW/Wc5Kvlv3DRSxruu1RrdjuSlNMWaFfLd+SKefd5PEEB6J3hYtWVvBGHjbYuk850cAOuf/9bT5nPTZxUpfRGL6aJgIPUmfou0ntggZBT66B79nHT15cBtax+QnEU6X93BnlXflD6jc7UJoChzYAVSb222GKeXrHZMJcueQw+GFgmrEcb6Qqa81V6Vcad+8AM+WOp943iAww==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796432041; c=relaxed/relaxed;
	bh=4oCQWbX4/oI3de1qXDE3spl/otcg7eAjuxGXq50JaVU=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-ID:References:
	 In-Reply-To:To:CC; b=PcOcnbNmChSFEAfp92axIr3RPJNfoWOcZdg67B23TTg//3piylvXdia8Y6+Pd/b3Npl5jTk2830AX74nmjUtjOTmGbWdsRCF7e42mCYaJGpa7vx8hW1jV3JbpmHkI/TuWbzpgC1sBRNbwYU75Pf4zwo71ae9yOFydAEZuD4/1Ax5b7n/AMRB8+9zh62Q1JoHH28S2U9MvYD20esLgGQAsCx7zRDNpQkBo7fIoPW9yBLhNpyNsFMrrWqXMhrUur2/YomIOq4ghrBB54pHsWMo3lWBDrs06uswbnoDKON0Iwd+BdHyJXQOgIW6NSnKSvxyHsF7p1xKq6C8r0A4uFRxJw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com; spf=pass (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=ryan_chen@aspeedtech.com; receiver=lists.ozlabs.org) smtp.mailfrom=aspeedtech.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=aspeedtech.com (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=ryan_chen@aspeedtech.com; receiver=lists.ozlabs.org)
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jh8y03rSsz2yMk
	for <linux-aspeed@lists.ozlabs.org>; Sat, 05 Dec 2026 11:54:00 +1100 (AEDT)
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Sat, 5 Dec
 2026 08:53:35 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Sat, 5 Dec 2026 08:53:35 +0800
From: Ryan Chen <ryan_chen@aspeedtech.com>
Date: Sat, 5 Dec 2026 08:53:38 +0800
Subject: [PATCH v8 06/10] EDAC/aspeed: Allow reporting an error without an
 address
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
Message-ID: <20261205-edac-v8-6-8a27981a6053@aspeedtech.com>
References: <20261205-edac-v8-0-8a27981a6053@aspeedtech.com>
In-Reply-To: <20261205-edac-v8-0-8a27981a6053@aspeedtech.com>
To: Stefan Schaeckeler <sschaeck@cisco.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>,
	Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>, Billy Tsai
	<billy_tsai@aspeedtech.com>
CC: <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-aspeed@lists.ozlabs.org>, <linux-kernel@vger.kernel.org>,
	<linux-edac@vger.kernel.org>, Ryan Chen <ryan_chen@aspeedtech.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796432014; l=3813;
 i=ryan_chen@aspeedtech.com; s=20251126; h=from:subject:message-id;
 bh=cmpNaA8PV+YGvcShBA80H26SWT7mJzfcP6gMP9tGpqM=;
 b=Gl2K34OuIQvTiMpTpTHD6fhq+Tn9Fuzn+bbyk/fRm5tv9SMg5imJRRcINc9Ji8/MWwtOFGICC
 BcxA7R6A/RICmn4ntn0PNa4Jw4nHtULk55rvkexCZjybUG5JiPUZf2c
X-Developer-Key: i=ryan_chen@aspeedtech.com; a=ed25519;
 pk=Xe73xY6tcnkuRjjbVAB/oU30KdB3FvG4nuJuILj7ZVc=
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Prepare for the AST2700, which has only one failure address register
for both corrected and uncorrected errors. When both happen at once,
one of them has to be reported without an address.

Signed-off-by: Ryan Chen <ryan_chen@aspeedtech.com>
---
 drivers/edac/aspeed_edac.c | 38 +++++++++++++++++++++++---------------
 1 file changed, 23 insertions(+), 15 deletions(-)

diff --git a/drivers/edac/aspeed_edac.c b/drivers/edac/aspeed_edac.c
index faec30dffbcb..1324a001395e 100644
--- a/drivers/edac/aspeed_edac.c
+++ b/drivers/edac/aspeed_edac.c
@@ -75,7 +75,8 @@ static void mcr_update_bits(struct driver_priv *priv, u32 reg, u32 mask,
 	spin_unlock_irqrestore(&priv->lock, flags);
 }
 
-static void count_rec(struct mem_ctl_info *mci, u8 rec_cnt, u32 rec_addr)
+static void count_rec(struct mem_ctl_info *mci, u8 rec_cnt, u32 rec_addr,
+		      bool have_addr)
 {
 	struct csrow_info *csrow = mci->csrows[0];
 	u32 page, offset, syndrome;
@@ -85,16 +86,20 @@ static void count_rec(struct mem_ctl_info *mci, u8 rec_cnt, u32 rec_addr)
 
 	/* report first few errors (if there are) */
 	/* note: no addresses are recorded */
-	if (rec_cnt > 1) {
+	if (rec_cnt > 1 || !have_addr) {
 		/* page, offset and syndrome are not available */
 		page = 0;
 		offset = 0;
 		syndrome = 0;
-		edac_mc_handle_error(HW_EVENT_ERR_CORRECTED, mci, rec_cnt-1,
+		edac_mc_handle_error(HW_EVENT_ERR_CORRECTED, mci,
+				     have_addr ? rec_cnt - 1 : rec_cnt,
 				     page, offset, syndrome, 0, 0, -1,
 				     "address(es) not available", "");
 	}
 
+	if (!have_addr)
+		return;
+
 	/* report last error */
 	/* note: rec_addr is the last recoverable error addr */
 	page = rec_addr >> PAGE_SHIFT;
@@ -107,7 +112,7 @@ static void count_rec(struct mem_ctl_info *mci, u8 rec_cnt, u32 rec_addr)
 }
 
 static void count_un_rec(struct mem_ctl_info *mci, u8 un_rec_cnt,
-			 u32 un_rec_addr)
+			 u32 un_rec_addr, bool have_addr)
 {
 	struct csrow_info *csrow = mci->csrows[0];
 	u32 page, offset, syndrome;
@@ -117,22 +122,25 @@ static void count_un_rec(struct mem_ctl_info *mci, u8 un_rec_cnt,
 
 	/* report 1. error */
 	/* note: un_rec_addr is the first unrecoverable error addr */
-	page = un_rec_addr >> PAGE_SHIFT;
-	offset = un_rec_addr & ~PAGE_MASK;
-	/* syndrome is not available */
-	syndrome = 0;
-	edac_mc_handle_error(HW_EVENT_ERR_UNCORRECTED, mci, 1,
-			     csrow->first_page + page, offset, syndrome,
-			     0, 0, -1, "", "");
+	if (have_addr) {
+		page = un_rec_addr >> PAGE_SHIFT;
+		offset = un_rec_addr & ~PAGE_MASK;
+		/* syndrome is not available */
+		syndrome = 0;
+		edac_mc_handle_error(HW_EVENT_ERR_UNCORRECTED, mci, 1,
+				     csrow->first_page + page, offset, syndrome,
+				     0, 0, -1, "", "");
+	}
 
 	/* report further errors (if there are) */
 	/* note: no addresses are recorded */
-	if (un_rec_cnt > 1) {
+	if (un_rec_cnt > 1 || !have_addr) {
 		/* page, offset and syndrome are not available */
 		page = 0;
 		offset = 0;
 		syndrome = 0;
-		edac_mc_handle_error(HW_EVENT_ERR_UNCORRECTED, mci, un_rec_cnt-1,
+		edac_mc_handle_error(HW_EVENT_ERR_UNCORRECTED, mci,
+				     have_addr ? un_rec_cnt - 1 : un_rec_cnt,
 				     page, offset, syndrome, 0, 0, -1,
 				     "address(es) not available", "");
 	}
@@ -171,8 +179,8 @@ static irqreturn_t ast2400_irq_handler(int irq, void *arg)
 			ASPEED_MCR_INTR_CTRL_CLEAR, 0);
 
 	/* process recoverable and unrecoverable errors */
-	count_rec(mci, rec_cnt, rec_addr);
-	count_un_rec(mci, un_rec_cnt, un_rec_addr);
+	count_rec(mci, rec_cnt, rec_addr, true);
+	count_un_rec(mci, un_rec_cnt, un_rec_addr, true);
 
 	if (!rec_cnt && !un_rec_cnt)
 		dev_dbg(mci->pdev, "received edac interrupt, but did not find any ECC counters\n");

-- 
2.34.1


