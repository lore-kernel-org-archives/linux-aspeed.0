Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C1F5606A31F
	for <linux-aspeed@archiver.kernel.org>; Sun,  6 Dec 2026 20:07:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=V7aFt4ni
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjGVh2vjDz2xGr;
	Mon, 07 Dec 2026 07:07:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a01:4f9:3051:3f93::2"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796587660;
	cv=none; b=ko4rv1NycQzn1phU6/qNHlTaYCsy5XkqCfVDA661fpA+/0xmmiOpfllakhSBhdMWBPS0Pst5k1nHCXmj05ckwUYk/BIU02bPJvKgnV7BWs5N0ArSx7SXW6CwG6v/0PcxLlY2GfhIphkHwcVCyTiP7TtmcxpzZQ/tyYGQMSwfmnUK/5IyZHTEMf2oYjVdV+3psVHIokjIWhV9aLkntYVaI6ikb2/plXQm1pbCoJrduNh81euiSEX5ax9trYpmPbn8oGs1Pv6usmL2Vc4F06mjZikpPNjqf8ojVCgySmI/mZSM4GWeu3S7qSpBymZ1b0vBbUveOrePuXJRyT7CapMo0w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796587660; c=relaxed/relaxed;
	bh=ibO1KLSVp0TV2Nte6DHk/vbvBTopAQHp5jYdzVqmnHQ=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=FI1KvWS03sg2zqpLGzu710Zo9+QjGxIuXbz1ChFCmJXxauGf1Q6+1UpufWA/cBjLULHnvyajsPYwGzoJilNDha7Ou3oDgRTIu/tvWYM2wVUlASNq6B02OYguQuSBcx49DEUz2rmTHM6sGE++h32w1Rf828WH8PauZQdOY+up5UPAdBjc2qasP1bei4MASIITB/axjI2IjXYjUleKT63xYimNrH7qNnt9TiPge31H5zYrNZ5F954WXQPo8px9ORwRMjAmEwN8+3lpPdeSSSbKVRFCfHZObvTRkn/b7yBQ8E+c1qFfiYW/JdVZPJURA/W9SCxjw3VNYHlzPsfrDzsF+Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=alien8.de; dkim=pass (4096-bit key; unprotected) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=V7aFt4ni; dkim-atps=neutral; spf=pass (client-ip=2a01:4f9:3051:3f93::2; helo=mail.alien8.de; envelope-from=bp@alien8.de; receiver=lists.ozlabs.org) smtp.mailfrom=alien8.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (4096-bit key; unprotected) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=V7aFt4ni;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=alien8.de (client-ip=2a01:4f9:3051:3f93::2; helo=mail.alien8.de; envelope-from=bp@alien8.de; receiver=lists.ozlabs.org)
Received: from mail.alien8.de (mail.alien8.de [IPv6:2a01:4f9:3051:3f93::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjGVd3qVqz2xDD
	for <linux-aspeed@lists.ozlabs.org>; Mon, 07 Dec 2026 07:07:37 +1100 (AEDT)
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id AA03240E023A;
	Sun,  6 Dec 2026 20:07:22 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id kuFrBS4PxkaY; Sun,  6 Dec 2026 20:07:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796587638; bh=ibO1KLSVp0TV2Nte6DHk/vbvBTopAQHp5jYdzVqmnHQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=V7aFt4niUNXnbsjYGsLz/yvqxO3Itgrmq0F12dV4TwK06EkDfJ0K/G6HP/iF7pNnf
	 nOyawU2Ey7yao9FPk/XUWyuP9LapRBDbt8Bx+rOk33L57PlmKVeug/bOxrzXTCvD4p
	 y9lVOLMGa4Q7ttVN0HfYe7bqfeooCMX692o9O0NTFvx5VbiF4JAAR1PCiYW07cKZ9c
	 BvaZvvRTKfwxqUVmaSrWqqSmPJ892QMTJYtn2SZcTYTlKoJjIpZ8X0SGnADr2YNdI4
	 eN6vponWVytsWHO3Pq09VBhmngGHwQUp7RXAZ3eQUTXlP/OKFbD8tQgKlh0T9u148x
	 DYEENDOm9NGuu8+Vjj9kFP/9wUTLoxVUVyJQ1ofx+xxYrf0zibB9/DqjWlez4PGFkE
	 McTuKQH7hjs1nnxzdWKzGFFjzfNmYoAaOSGcffLJS0pl8NDfzeNLtYFoRlkJmweL6+
	 FU43NN3V3tNcIgdyyFfH+fRDCc7TkMOXtHXR1UagR2vcwJDXwTguIqgIMCIuy1TNNV
	 a4611i8jBsfjyyGZEKtt0hxixMSmJkqzYRiPhGFjCT+67cghe/XdOgcJ+89sFn12GG
	 Xsz7K9t2aLcufcVw0qfZL11ilMmQcQGf9ernCBZfLmXLlbSonQfwiklzQHhbAnKO4E
	 nzxZYECNUZCLTzFmApGb7F0A=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 4C96440E01B5;
	Sun,  6 Dec 2026 20:07:04 +0000 (UTC)
Date: Sun, 6 Dec 2026 12:07:01 -0800
From: Borislav Petkov <bp@alien8.de>
To: Ryan Chen <ryan_chen@aspeedtech.com>
Cc: Stefan Schaeckeler <sschaeck@cisco.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Tony Luck <tony.luck@intel.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org, linux-edac@vger.kernel.org
Subject: Re: [PATCH v8 06/10] EDAC/aspeed: Allow reporting an error without
 an address
Message-ID: <20261206200701.GCaxXAZcRS625bMHbj@fat_crate.local>
References: <20261205-edac-v8-0-8a27981a6053@aspeedtech.com>
 <20261205-edac-v8-6-8a27981a6053@aspeedtech.com>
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
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261205-edac-v8-6-8a27981a6053@aspeedtech.com>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 05, 2026 at 08:53:38AM +0800, Ryan Chen wrote:
> Prepare for the AST2700, which has only one failure address register
> for both corrected and uncorrected errors. When both happen at once,
> one of them has to be reported without an address.
> 
> Signed-off-by: Ryan Chen <ryan_chen@aspeedtech.com>
> ---
>  drivers/edac/aspeed_edac.c | 38 +++++++++++++++++++++++---------------
>  1 file changed, 23 insertions(+), 15 deletions(-)

Does that work too?

diff --git a/drivers/edac/aspeed_edac.c b/drivers/edac/aspeed_edac.c
index bc5f4b22f2fd..257d9d50cdf6 100644
--- a/drivers/edac/aspeed_edac.c
+++ b/drivers/edac/aspeed_edac.c
@@ -39,6 +39,12 @@ struct aspeed_mc {
 	enum mem_type dram_type[2];
 	unsigned long mtype_cap;
 	bool unlock_needed;
+
+	/*
+	 * Chip has a single error address register so on multiple-error
+	 * reports only one address can be reported.
+	 */
+	bool single_addr_reg;
 	irqreturn_t (*irq_handler)(int irq, void *arg);
 	void (*set_irq)(struct driver_priv *priv, bool enable);
 };
@@ -78,6 +84,8 @@ static void mcr_update_bits(struct driver_priv *priv, u32 reg, u32 mask,
 static void count_rec(struct mem_ctl_info *mci, u8 rec_cnt, u32 rec_addr)
 {
 	struct csrow_info *csrow = mci->csrows[0];
+	struct driver_priv *priv = mci->pvt_info;
+	const struct aspeed_mc *mc = priv->mc;
 	u32 page, offset, syndrome;
 
 	if (!rec_cnt)
@@ -85,16 +93,20 @@ static void count_rec(struct mem_ctl_info *mci, u8 rec_cnt, u32 rec_addr)
 
 	/* report first few errors (if there are) */
 	/* note: no addresses are recorded */
-	if (rec_cnt > 1) {
+	if (rec_cnt > 1 || mc->single_addr_reg) {
 		/* page, offset and syndrome are not available */
 		page = 0;
 		offset = 0;
 		syndrome = 0;
-		edac_mc_handle_error(HW_EVENT_ERR_CORRECTED, mci, rec_cnt-1,
+		edac_mc_handle_error(HW_EVENT_ERR_CORRECTED, mci,
+				     !mc->single_addr_reg ? rec_cnt - 1 : rec_cnt,
 				     page, offset, syndrome, 0, 0, -1,
 				     "address(es) not available", "");
 	}
 
+	if (mc->single_addr_reg)
+		return;
+
 	/* report last error */
 	/* note: rec_addr is the last recoverable error addr */
 	page = rec_addr >> PAGE_SHIFT;
@@ -106,10 +118,11 @@ static void count_rec(struct mem_ctl_info *mci, u8 rec_cnt, u32 rec_addr)
 			     0, 0, -1, "", "");
 }
 
-static void count_un_rec(struct mem_ctl_info *mci, u8 un_rec_cnt,
-			 u32 un_rec_addr)
+static void count_un_rec(struct mem_ctl_info *mci, u8 un_rec_cnt, u32 un_rec_addr)
 {
 	struct csrow_info *csrow = mci->csrows[0];
+	struct driver_priv *priv = mci->pvt_info;
+	const struct aspeed_mc *mc = priv->mc;
 	u32 page, offset, syndrome;
 
 	if (!un_rec_cnt)
@@ -117,22 +130,25 @@ static void count_un_rec(struct mem_ctl_info *mci, u8 un_rec_cnt,
 
 	/* report 1. error */
 	/* note: un_rec_addr is the first unrecoverable error addr */
-	page = un_rec_addr >> PAGE_SHIFT;
-	offset = un_rec_addr & ~PAGE_MASK;
-	/* syndrome is not available */
-	syndrome = 0;
-	edac_mc_handle_error(HW_EVENT_ERR_UNCORRECTED, mci, 1,
-			     csrow->first_page + page, offset, syndrome,
-			     0, 0, -1, "", "");
+	if (!mc->single_addr_reg) {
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
+	if (un_rec_cnt > 1 || mc->single_addr_reg) {
 		/* page, offset and syndrome are not available */
 		page = 0;
 		offset = 0;
 		syndrome = 0;
-		edac_mc_handle_error(HW_EVENT_ERR_UNCORRECTED, mci, un_rec_cnt-1,
+		edac_mc_handle_error(HW_EVENT_ERR_UNCORRECTED, mci,
+				     !mc->single_addr_reg ? un_rec_cnt - 1 : un_rec_cnt,
 				     page, offset, syndrome, 0, 0, -1,
 				     "address(es) not available", "");
 	}

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

