Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A17C606A68C
	for <linux-aspeed@archiver.kernel.org>; Fri, 18 Dec 2026 08:42:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=WKK/2bsl
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrLkS1zjRz3bZf;
	Fri, 18 Dec 2026 19:42:24 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1030"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797583344;
	cv=none; b=mKUiOmPqwan+YGdeKi6t8UW5thDSQtIPgditLpvvac0xvI0hXFUY2L0JKVbdmSctszQxbmttI3guucZ4eXyE9Mf+N4aTOWI3pVNbJv9vKHVcoxhlgIn2EAUNOpOiMdGSyyXK2sCSgOxxW0e++RHXLD09l9E5IvnPC98gaBaT429CDfBCC7EbYamwHAhMyid05/jMStXY0N2vZ7zrPKRRxStEJ3wTXNIJXAChyHF7JIhgHIM9joirYB6cBQgMywT8+0q2aXpu7C95Y48ts+vs+iYR1TdnuTIb513TAV49N511oMr2ImcCE6cuvOF4OcPC+rOTaKi9rIla9/i4GwhopQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797583344; c=relaxed/relaxed;
	bh=oEFmce/FIm81bRcuvhlXn3iv8FgFhfj/d921j6JPtHs=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=aY5iQksXZAztaSkhE/ltFnrZfE/ISLP9aoVFulJ0uWxeIufQdwdk8UCC0NuSkMyclDk2+4rwO4+rSkgqC+Y/7CujZqQf3WjDN3g4j2ChBXpUFe4goVe3jqbLQ8PLtMnmXwFlVc0wzA1lz4VXdRpFysAanmBZq9lpqJae+d8KUiMePdYR8Myc0QhGDWLGHoJRSx/0JQSkgh/RxoKQXuW4I8+IwzOlCP26dozqyRw+INFgqQOOqTtx+9kI241C3mj1cqwO38DdqHndvMmD1I94uvWwBwOdkA0zd4jFHWqtoYpXkTpOmjrtmXyhfTDhTMqbt53tmuxPAwSRHj+Y4r/1RA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=WKK/2bsl; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1030; helo=mail-pj1-x1030.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=WKK/2bsl;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::1030; helo=mail-pj1-x1030.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x1030.google.com (mail-pj1-x1030.google.com [IPv6:2607:f8b0:4864:20::1030])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrLkR001hz2ynW
	for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 19:42:21 +1100 (AEDT)
Received: by mail-pj1-x1030.google.com with SMTP id 98e67ed59e1d1-3b95ca1837dso735484a91.3
        for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 00:42:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797583339; x=1798188139; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oEFmce/FIm81bRcuvhlXn3iv8FgFhfj/d921j6JPtHs=;
        b=WKK/2bslvuWlLWP2naSjUTBfAMmQhaohjbzNg7Aa8xfIfxmcna0KRdbmPCWpB78mAi
         SOz0jub7kGX1TgXhjvWHU0P/jaTVOFneV9jDoV/DKsX27ZdQo+e4r8JDMF8LGAor/esX
         sFeS4iJhBUcv3ogsbmh36fDk1WOtRIQ2zt5j0TfXl4BkzUlBasu6gZdCudCsnytK5Zxf
         /IiT2+bgFU0AdazSWXOs4J8lXOBMCFNXwm7bBgQ/v6FdMTZC1UwbYfL8tlgMU7XNI8aS
         CDtRXJ4UtshqAzHKWhyyZa5je6JlRjSVZ13l3c7iDNI8v8yJMXBCJm25LXgSkAFr/C1w
         4xpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797583339; x=1798188139;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oEFmce/FIm81bRcuvhlXn3iv8FgFhfj/d921j6JPtHs=;
        b=zUIGXkuiBjpa0mf7SiSDWmFuIa93wsDOnx/j/nXgZUicA5A+3PqzjhLWfuPaPxjDXa
         wGxtSuCGk36NdV+m1+dhJ51h7QJxcCPGhklo13cXktBcv1uxPvPHCgJaqDxm4lZgLkl7
         Kvlixb6bAKMNGExC3GVWuAGSpVU9gveaTExcFK6WjwEEnUo3E6ljaoF7293gSCm1HpKX
         CeUrCSV1LmS/mWqma00wk326wv7OXGvHJ7PpMDAtM9fIly82NkfvDf4wTwyopPsjxMdj
         +erTMcIIWpMR+ZgPWThhj1k9RtQS9J5NkGad50S+Wxzo7UM5T7l5zk6+bszjlR0fRYgJ
         BfeQ==
X-Forwarded-Encrypted: i=1; AL+hErGa+w9GQKxdDAIRgsO2mVKZooPEk37ooKMhzSB5WalE726eq/ts/wwT7OJ7rNgtBUw+ZGcM608ejgVI9xY=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHsVhGCuv0ENxKr+M3hkmH+uYjdb+L8rDhsfJ0eP6k57LHDExl6
	wvV7qKTrn1YUXgWNiWXupQUsqWnXYkLwaEEw+6gEdRzJ76SWkHE5lvAstAqRj1bKs0A=
X-Gm-Gg: AZFdTZcRf/D3QEjFvrwTP/ehqmVPyhrbb54zLWkpBZIbptFFNmxaZHxNvG0wtiohJTg
	NiRKggmyUjrfnfctt1OmxuVsrrYkaagn7EX/dSlOEWFnPzbKEXNInxG2DsN3KqoD0kNqiLPXvHM
	Hnnoc4RVC0mp4DetwwFtD7tHdsA1Xb+Aa9NKlaiK6AWyJx/f/uzV3GJrB+0Yk0hGTfwEB7Z6XVW
	AobW2M9I16v4l1MJrNQEyFuS6Dxe7fhb5jhDbi4cuallYKRuTFPs/FMvXL45qeUDh3DhfMrNv9t
	Dk/w0qqIuQ+fXYjuu8Kt1Eksx7P4FIXurjPfys8doFTQAoHMXQXLFAEEEyH7p3hDRWvlflpXCZx
	eWikm4xVbYzlN8gq4OzFiPyH3L57QxTG0sZ5KjyLwCnfx1UYhUI7MM9ToDG0pmkZFomITZTUZnM
	wuiIJHawORX6XYigl31UKcxk0PsEig1uMCITHg78jUmz27Ug+ghOj/MOxtqkt+j22Vv0hKaVPVV
	eU8ZwsjDkCSmbzzajzDv1GtYq5etvVNsH1wVI3S9aGFNrUmJm0go2FgJwF8PoyS5h84uCoo3RDj
	hxy4XhACneFDeuKrG+Mtm4CjteiKufk+8tR163cIEdKilGnffthlTM+7ogvfArXN65o5nYcXOfB
	DZ/+sP43MHxvD1nayp8TGGZS7AZji2XTOaYMk
X-Received: by 2002:a17:90a:616:b0:3b9:7106:285c with SMTP id 98e67ed59e1d1-3b971062986mr2751635a91.39.1797583338955;
        Fri, 18 Dec 2026 00:42:18 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm20416895a91.13.2026.12.18.00.42.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:42:18 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] clk: aspeed: Add dummy read after reset deassert
Date: Fri, 18 Dec 2026 08:42:15 +0000
Message-ID: <20261218084215.3874832-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

aspeed_clk_enable(), aspeed_reset_deassert(), aspeed_g6_clk_enable(),
and aspeed_g6_reset_deassert() clear SCU reset bits via a posted APB
regmap write without reading back the SCU register. Immediate
peripheral AHB MMIO writes issued right after clk_prepare_enable() or
reset_control_deassert() can race with the in-flight posted SCU write
and be dropped while the IP block is still exiting reset.

Add a dummy regmap_read() of the readable reset control register after
each reset-clear write in clk-aspeed.c and clk-ast2600.c to ensure the
SCU reset deassertion completes before returning.

Fixes: 15ed8ce5f84e ("clk: aspeed: Register gated clocks")
Fixes: f79898398238 ("clk: aspeed: Add reset controller")
Fixes: d3d04f6c330a ("clk: Add support for AST2600 SoC")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/clk/aspeed/clk-aspeed.c  | 11 ++++++++++-
 drivers/clk/aspeed/clk-ast2600.c | 11 ++++++++++-
 2 files changed, 20 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/aspeed/clk-aspeed.c b/drivers/clk/aspeed/clk-aspeed.c
index fe9058edd9e8c..b3c658e74b578 100644
--- a/drivers/clk/aspeed/clk-aspeed.c
+++ b/drivers/clk/aspeed/clk-aspeed.c
@@ -234,11 +234,15 @@ static int aspeed_clk_enable(struct clk_hw *hw)
 	regmap_update_bits(gate->map, ASPEED_CLK_STOP_CTRL, clk, enval);
 
 	if (gate->reset_idx >= 0) {
+		u32 val;
+
 		/* A delay of 10ms is specified by the ASPEED docs */
 		mdelay(10);
 
 		/* Take IP out of reset */
 		regmap_update_bits(gate->map, ASPEED_RESET_CTRL, rst, 0);
+		/* Dummy read to ensure the reset clear transfer completes */
+		regmap_read(gate->map, ASPEED_RESET_CTRL, &val);
 	}
 
 	spin_unlock_irqrestore(gate->lock, flags);
@@ -294,13 +298,18 @@ static int aspeed_reset_deassert(struct reset_controller_dev *rcdev,
 	struct aspeed_reset *ar = to_aspeed_reset(rcdev);
 	u32 reg = ASPEED_RESET_CTRL;
 	u32 bit = aspeed_resets[id];
+	u32 val;
+	int ret;
 
 	if (bit >= ASPEED_RESET2_OFFSET) {
 		bit -= ASPEED_RESET2_OFFSET;
 		reg = ASPEED_RESET_CTRL2;
 	}
 
-	return regmap_update_bits(ar->map, reg, BIT(bit), 0);
+	ret = regmap_update_bits(ar->map, reg, BIT(bit), 0);
+	/* Dummy read to ensure the reset clear transfer completes */
+	regmap_read(ar->map, reg, &val);
+	return ret;
 }
 
 static int aspeed_reset_assert(struct reset_controller_dev *rcdev,
diff --git a/drivers/clk/aspeed/clk-ast2600.c b/drivers/clk/aspeed/clk-ast2600.c
index 5ae7b775812f5..4b7abb4237a3c 100644
--- a/drivers/clk/aspeed/clk-ast2600.c
+++ b/drivers/clk/aspeed/clk-ast2600.c
@@ -342,10 +342,14 @@ static int aspeed_g6_clk_enable(struct clk_hw *hw)
 	}
 
 	if (gate->reset_idx >= 0) {
+		u32 val;
+
 		/* A delay of 10ms is specified by the ASPEED docs */
 		mdelay(10);
 		/* Take IP out of reset */
 		regmap_write(gate->map, get_reset_reg(gate) + 0x4, rst);
+		/* Dummy read to ensure the reset clear transfer completes */
+		regmap_read(gate->map, get_reset_reg(gate), &val);
 	}
 
 	spin_unlock_irqrestore(gate->lock, flags);
@@ -383,9 +387,14 @@ static int aspeed_g6_reset_deassert(struct reset_controller_dev *rcdev,
 	struct aspeed_reset *ar = to_aspeed_reset(rcdev);
 	u32 rst = get_bit(id);
 	u32 reg = id >= 32 ? ASPEED_G6_RESET_CTRL2 : ASPEED_G6_RESET_CTRL;
+	u32 val;
+	int ret;
 
 	/* Use set to clear register */
-	return regmap_write(ar->map, reg + 0x04, rst);
+	ret = regmap_write(ar->map, reg + 0x04, rst);
+	/* Dummy read to ensure the reset clear transfer completes */
+	regmap_read(ar->map, reg, &val);
+	return ret;
 }
 
 static int aspeed_g6_reset_assert(struct reset_controller_dev *rcdev,
-- 
2.98.0.rc1.299.g237ac43ce3-goog


