Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58717606A334
	for <linux-aspeed@archiver.kernel.org>; Sun, 20 Dec 2026 00:22:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=I5+OPx76
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsMWd63V4z3bWn;
	Sun, 20 Dec 2026 11:21:33 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797663727;
	cv=none; b=EpenKKTsSF9251qfc2BajufVpGuR7JAr4VS//Sgo6mTTnprc4+uuOHZHhDqYam80W5T7xEvCtJsJdcsws5bfqbIUIrx3VYzp87ZXuOh/fhzgquGMg+zCgkH20l0lYQJ+/mZTM4bXmQVLueMFuNMYoFjs9G/AYpIIShYBe4eSufHpAoTcBA/3jtx4kzc/SFq2lkZ5aixoaEARZ5NOyjdhbVMIg/OmbUnnL0YxOMdP/HhFZCJzzYquHgwhTB0MpVlaNEs2GR5BsRGw/XHw6V44wJLfvwx8q2np/SobX2W7n9zcI/zF8fl2JC113b22xIW07na4iIH/3gdaJQB7PjfgyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797663727; c=relaxed/relaxed;
	bh=ZeFrXB8+K99iqEe9l5jao1YWLFY5awO9yn+v5LJxr9A=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=l4YeWMizZEu5+183L4b+/R/6nfuMqB9y9QmBTNH81koL1w/hxuSknN390AMzfjf0TGV+FEbCRz5TUpAampMvk5yLyGCEWBBDSS2X01QdU2pTMSc7mM5iKFrJXcdrMTHaUTZt0bvRRsVPbB9HYumHbjJt/BtLXIc1CExobm5YBW8KxUWflXlIwWqSg3a7rUJ9sNw2dOISeu6GsZwMB2gQxVksClbFoWFuvGs5jUhR1sI4os1cVewT+Yy8Y6gkSaC5qJ47mlmL3PeWYC7fA9/oSlI/XzjBCzV6xMU52EOa4dvCaau06oJZGHLCrYUSy6aX/EK7S3Fo2v+iDelLuKGeoA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=I5+OPx76; dkim-atps=neutral; spf=pass (client-ip=209.85.215.173; helo=mail-pg1-f173.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=I5+OPx76;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=209.85.215.173; helo=mail-pg1-f173.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrwSG2qXRz2yRM
	for <linux-aspeed@lists.ozlabs.org>; Sat, 19 Dec 2026 18:02:06 +1100 (AEDT)
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce3f051738eso1559158a12.2
        for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 23:02:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663723; x=1798268523; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZeFrXB8+K99iqEe9l5jao1YWLFY5awO9yn+v5LJxr9A=;
        b=I5+OPx76JSAFFwxlbsUg5ktibqwcxdqbjAGaI0Hd3AfdMOaXQgo70d6pGSD/u5OfNV
         ol/6sVT/g36ehBrnGjwQl08NNuffvK9crsDVR3TdKfrQBgDLd4CxxHqIeo4O9jbhn6+h
         g9aO4n7kEu2w8cix+m2Pf/Mv8jJyI6naSMEeVamDpZKhqq7cqYdDvrmYO1wZgb7fYBr+
         /NXRH+ocF8Lb55Kh0HhFsgvphRtL5RSgSfp59wginBafrH3qHBEvluvAHpcmWvqRf8+x
         zrDx+XwDnvgYJUar7IJWnbcFPvTL+7sq04VolqbjKB83oLIgpgLB/7QB/hXQUy/K/koR
         1/jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663723; x=1798268523;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZeFrXB8+K99iqEe9l5jao1YWLFY5awO9yn+v5LJxr9A=;
        b=eV8OIjfGzhR/yo/f6Tri1E1SUC2GhTINFQ/REziZMeVDpAlaCfQkiRCmVgEXAb7NXT
         gXKUxWVGfRy7/wJx4XKsAEkK1OXZRRstJYohz1jRPng19QaDqrGZSfljrpvw6OD3CwkX
         cUMtWK7fim0sbwd0p84QHsmvYmKQIC9Xt2UYgz4cCydDbMxwIh63WqCN8IG87geOCJxz
         ixpjVtP4p5jkwhdx61bkhVX1EDyYSVmCNsiV5u0HwGGm75dWPn2xz5OH4yz5u22RB81s
         ESoy9bkYTY9M0NA2uYX3amp4IpQy3sc/ppL9FdTF1FBEDPuTUJd5ZQm9nipubV0A0dmL
         hKKA==
X-Forwarded-Encrypted: i=1; AL+hErH3ul+uIzZWDnA3hretelTlx5Yjhvt34HIdvqieHyFAhHKlWOkWk0Xf13QDue0vZGLHwFIgNCa6nPCgMRs=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uELv1KpBye/jE7I8leVfHLgNZKGERcWXfRKacIY6J4khmDz47wK
	YUACcLx5KqYCY+nIjkMncPGPg8/KKi9k87K6f6hxSbkr+vX1GtVtIIAY5ptUkx7AwUc=
X-Gm-Gg: AZFdTZe4/J1lzfcbm8Edx/1Fp9KAXjPIVa5D8g09uvblpxVNIzwjZgvxLRJqdWJds+/
	xyxz1zpRDXocPluabbzsVKW2uZqHrn1RXsnnA0Vyna71i4uOjLDapVgpc3YeiA+vNKAXE1GhhFZ
	fQwn1rkXgMpIPV5xid7T1a15lUWVgsG5qEsjFJt6CyUuS06hfa7OWaWHyE6GuzewD9gQ4DSiGFw
	QJ5GvkC3OQ7Wt7HV1Fg+iEvmSQvWmRPHqSSrWNbMSPlkvGa1pFzPdmaquzLhyrb1dM/5SmwpjBR
	Fk9WjnY5WrNz1jsjEdL9bvJOzu8dX+jeRDPo1wLoxJ31JZCBOnNmj8UsuC7ExwNBg5nJ0aVG0OA
	H0I0vZ3xx+ZzgBJxIjmneBQVYyEq97tuj/OKUqZW2ffFqP/5gp+VHumN7pMi9eKiByXiD1Emthc
	U0IxVypZmEbcrUJuqt8nW8h4YsYw2ghMQCQ3jIwHJopw3uEPwF+9QfyGqnFxGNFZ3kX9rrpzZWn
	3UXfHN8zuzXkOKsbk+4HNcw0c/8XBSGaKrQlBF2123hj2kPPoSKcYd5eD8P66AW2MsSKZ9f2HVC
	0Ha2PTFmlrIsE0XscqDlM/kpJX4CRnspCnN4HNF8j1A69npdWcVwjq7MtFPOFT8fmoccVUKmyar
	9o+QK9QRsql2jaKO6ZutvOB7vjTjmDA73jCw=
X-Received: by 2002:a17:90b:2643:b0:3b3:b5b4:e4a9 with SMTP id 98e67ed59e1d1-3b9b654a842mr685463a91.3.1797663723572;
        Fri, 18 Dec 2026 23:02:03 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060bc78sm1549924a91.6.2026.12.18.23.02.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:02:03 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Michael Turquette <mturquette@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Philipp Zabel <p.zabel@pengutronix.de>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] clk: aspeed: Add dummy read after reset deassert and clock ungate
Date: Sat, 19 Dec 2026 07:02:02 +0000
Message-ID: <20261219070202.2229098-1-william@wkennington.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

aspeed_clk_enable(), aspeed_reset_deassert(), aspeed_g6_clk_enable(),
aspeed_g6_reset_deassert(), and ast2700_clk_enable() clear SCU reset or
clock-stop bits via a posted write without reading back the SCU
register. Immediate peripheral MMIO writes issued right after
clk_prepare_enable() or reset_control_deassert() can race with the
in-flight posted SCU write across peripheral slaves and be dropped while
the IP block is still gated or exiting reset.

Add a dummy read of the readable SCU control register after each
reset-clear or clock-ungate write in clk-aspeed.c, clk-ast2600.c, and
clk-ast2700.c to ensure the SCU transfer completes before returning.

Fixes: 15ed8ce5f84e ("clk: aspeed: Register gated clocks")
Fixes: f79898398238 ("clk: aspeed: Add reset controller")
Fixes: d3d04f6c330a ("clk: Add support for AST2600 SoC")
Fixes: fdc1eb624ddc ("clk: aspeed: add AST2700 clock driver")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
Changes in v2:
- Added clock-ungate readbacks for gates without an associated reset
  line (reset_idx < 0) in aspeed_clk_enable() and
  aspeed_g6_clk_enable().
- Added dummy readl(gate->reg) in ast2700_clk_enable() for AST2700.
- Paired with companion patch "reset: aspeed: Add dummy read after
  reset deassert" for drivers/reset/reset-aspeed.c.

v1: https://lore.kernel.org/linux-clk/20261218084215.3874832-1-william@wkennington.com/

 drivers/clk/aspeed/clk-aspeed.c  | 16 +++++++++++++++-
 drivers/clk/aspeed/clk-ast2600.c | 16 +++++++++++++++-
 drivers/clk/aspeed/clk-ast2700.c |  5 ++++-
 3 files changed, 34 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/aspeed/clk-aspeed.c b/drivers/clk/aspeed/clk-aspeed.c
index fe9058edd9e8c..ecdd8b4eb967f 100644
--- a/drivers/clk/aspeed/clk-aspeed.c
+++ b/drivers/clk/aspeed/clk-aspeed.c
@@ -234,11 +234,20 @@ static int aspeed_clk_enable(struct clk_hw *hw)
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
+	} else {
+		u32 val;
+
+		/* Dummy read to ensure the clock ungate transfer completes */
+		regmap_read(gate->map, ASPEED_CLK_STOP_CTRL, &val);
 	}
 
 	spin_unlock_irqrestore(gate->lock, flags);
@@ -294,13 +303,18 @@ static int aspeed_reset_deassert(struct reset_controller_dev *rcdev,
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
index 5ae7b775812f5..05d01d3498c1e 100644
--- a/drivers/clk/aspeed/clk-ast2600.c
+++ b/drivers/clk/aspeed/clk-ast2600.c
@@ -342,10 +342,19 @@ static int aspeed_g6_clk_enable(struct clk_hw *hw)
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
+	} else {
+		u32 val;
+
+		/* Dummy read to ensure the clock ungate transfer completes */
+		regmap_read(gate->map, get_clock_reg(gate), &val);
 	}
 
 	spin_unlock_irqrestore(gate->lock, flags);
@@ -383,9 +392,14 @@ static int aspeed_g6_reset_deassert(struct reset_controller_dev *rcdev,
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
diff --git a/drivers/clk/aspeed/clk-ast2700.c b/drivers/clk/aspeed/clk-ast2700.c
index 62f490d9e188f..3fc5237ab52fb 100644
--- a/drivers/clk/aspeed/clk-ast2700.c
+++ b/drivers/clk/aspeed/clk-ast2700.c
@@ -798,8 +798,11 @@ static int ast2700_clk_enable(struct clk_hw *hw)
 	struct clk_gate *gate = to_clk_gate(hw);
 	u32 clk = BIT(gate->bit_idx);
 
-	if (readl(gate->reg) & clk)
+	if (readl(gate->reg) & clk) {
 		writel(clk, gate->reg + 0x04);
+		/* Dummy read to ensure the clock ungate transfer completes */
+		readl(gate->reg);
+	}
 
 	return 0;
 }
-- 
2.98.0.rc2.307.g244b56dba8-goog


