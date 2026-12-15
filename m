Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 192E8606A327
	for <linux-aspeed@archiver.kernel.org>; Tue, 15 Dec 2026 21:36:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GRJlp87L
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpr3F5NThz2yjm;
	Wed, 16 Dec 2026 08:36:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1348"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797369994;
	cv=none; b=YXaBBVc3SgQisWMduWSzZQHoNXQdEStBYcgBn8gOhUnLjyc83nJpu5+QYw92UTfoZzoCxFGKdfzKs4fTplk79sFZBtgiI7sqb2iXwuLr8yRq8gjAaDzk/kFJCTMxxNEXlaKbY43JEOElNLq9PohAqwxb3HRj3v75/2meucIneajUdCokAbqIwOJvVwrEAUvLiOAVN7RGbLzcO34tgjlS64PxwtQjFmUxJZ3qrnQqVExATKeZOciecdAtcK5/aFI9Yd0FU4puAW/J0hc7TD4BRAQH/V6x7euaajYe3nhQo3ygVcaRmDYqcu84exQXBcBsf2UWRKxcYi/zZP2paovH1g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797369994; c=relaxed/relaxed;
	bh=N4FSjjjsrk/3AQlQlzYiJy5APTVQmzDXr/mODN4vjVU=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=c9wN8/eRIxDluTq5Nu//ec89ZgOzwNCFRSYQFzMKX+0EGHqsfQN43z+Uwl2bQ7x0F6CtyG4uv9lAvKDcyNxc6sDwz4k3ziCHQJ8dh2CgaDzPH6WWzAKhy317alvaimioXOO4v0vrmqJLUV0cbwv2Y6iV0zGAcefBI3OmsjewZONWWD6FyRnJdlZv/VM2SjMwvONs3wz01BUVYEafzga7pyO2MM17e082IYzwTQowqxG829Iud2U9lCHTcLn4UJ6nO/5qy0GL3fcGVQSByvr3SwW6/EpD06KgCcyNxtk4DWzIK7Kp9VJuj3ne62kltoJx7jptQMNDbyZFOGVd5erGRA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GRJlp87L; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1348; helo=mail-dy1-x1348.google.com; envelope-from=3h7ahawgkdm4y5vuxbi608805y.w86527eh-uc9yyx52cdc.8j5uvc.8b0@flex--elbadrym.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--elbadrym.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GRJlp87L;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--elbadrym.bounces.google.com (client-ip=2607:f8b0:4864:20::1348; helo=mail-dy1-x1348.google.com; envelope-from=3h7ahawgkdm4y5vuxbi608805y.w86527eh-uc9yyx52cdc.8j5uvc.8b0@flex--elbadrym.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1348.google.com (mail-dy1-x1348.google.com [IPv6:2607:f8b0:4864:20::1348])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpqqY6W06z2yf5
	for <linux-aspeed@lists.ozlabs.org>; Wed, 16 Dec 2026 08:26:33 +1100 (AEDT)
Received: by mail-dy1-x1348.google.com with SMTP id 5a478bee46e88-30bcb065bfdso1454317eec.0
        for <linux-aspeed@lists.ozlabs.org>; Tue, 15 Dec 2026 13:26:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797369992; x=1797974792; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N4FSjjjsrk/3AQlQlzYiJy5APTVQmzDXr/mODN4vjVU=;
        b=GRJlp87Lmt/tJCDmmz3+gKusQ3OIwSqF9SU8iQxbeVlEyQGzCR44PM6AIzW1AB8j1i
         TkRGb4Jp5eHNZSpUz3sg7MGnb0MDzVFj8kTY+cx5OVQDMDODP54H3bENqNYjmUoNXswS
         8jD7NMsEJgq4JcXHSALUT4BM4cchzCz52sHoIMBVh8dhWTSA5ydyJJgFwmdRT/Q4d71v
         oihYmv7TlsPDtFfep6UIAAzm8HNrqGelXPFX7tlvGlrfimyjyKKT1maMjMRckKfEi26m
         7HiN+saM8iPaL04Xwsx5Vnove/JKgogduWz7nq7hk7/cXMnH5N/PhX1xnC8eBclBChXM
         I6ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797369992; x=1797974792;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N4FSjjjsrk/3AQlQlzYiJy5APTVQmzDXr/mODN4vjVU=;
        b=LCTDcJWIWPT25Pf4Hfp9q2hSLGWdWCkMoYNYvgjJzUx6WQoP7S7PykKn7dB6lqO/p/
         nLCXzzqqwab1LkG0pj11QnTE/+Ez74utet8TKyc4GbCPD1ztAaHabGYN/jjMXvRoWimC
         7LuV5ES5wx9iCXsmeSlGqyaqnT8BRyVX96Lurqfu8m1CFnL7cgA/K6t8ZJozmrQocP8t
         bmmzGV5DTBYpejHr64905XDgizBnViXsang/6gQF/P1pWMIrIwDUpNyCDvpdxw+ye5yE
         UFJ9/4LrtxVx5yb/cCj2yeh4zb+fQGwrvBVzZdFOP6s3sk5sUnhnGl9KK7YMCRdamh4X
         mElg==
X-Forwarded-Encrypted: i=1; AL+hErHepWGosejiU8egdTU7LfzW5zfKZSAKrxmaYVn+DUUUZmx+G/DpNXfWSuM/4emvfo5YjPp0vLowUlM0nS4=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGDnfF4EjsVcKm0owt/0gH9KBUSFu2p+WBBS2/vfhdeK/vp+pRO
	qid2HvhG6BObvNWEDipXFi3ypFrGtOnDfTY5nUbvNBCAyO2F3YkWQeeKtMorEMaV8EqYgTIvrhI
	3HJEQ+HSyaO5nDQ==
X-Received: from dycmc26-n1.prod.google.com ([2002:a05:693c:221a:10b0:387:48a0:a074])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:72cd:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-38a543485c7mr874693eec.30.1797369991663;
 Tue, 15 Dec 2026 13:26:31 -0800 (PST)
Date: Tue, 15 Dec 2026 21:16:39 +0000
In-Reply-To: <1797369397.series_1_spi_aspeed.cover.elbadrym@google.com>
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
Mime-Version: 1.0
References: <1797369397.series_1_spi_aspeed.cover.elbadrym@google.com>
Message-ID: <1797369397.series_1_spi_aspeed.02.elbadrym@google.com>
Subject: [PATCH 2/2] spi: aspeed: Avoid 10x repeated reads per grid point
 during AST2600 2D sweep
From: Mo Elbadry <elbadrym@google.com>
To: Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>, =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>, 
	Mark Brown <broonie@kernel.org>
Cc: Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	linux-spi@vger.kernel.org, linux-aspeed@lists.ozlabs.org, 
	openbmc@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-23.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

aspeed_spi_ast2600_calibrate() evaluates all 6 * 17 = 102 combinations of
HCLK cycle delay and DI input delay, calling aspeed_spi_check_reads() at
each grid point. Because aspeed_spi_check_reads() performs 10 consecutive
16 KiB memcpy_fromio() reads (160 KiB per point), a single HCLK divider
sweep reads up to 15.94 MiB (16.71 MB) from SPI NOR over AHB MMIO
synchronously during probe, adding hundreds of milliseconds to boot time.

Factor out aspeed_spi_check_reads_n() taking a repetition count. Use a
single 16 KiB verification pass per point during the 102-point 2D window
scan to map passing intervals, then verify the chosen midpoint with the
full 10-pass aspeed_spi_check_reads() check before accepting the timing
setting (~1.75 MiB total per divider, an ~89% reduction per divider and
94.5%-97.3% when combined with descending divider search).

If the chosen midpoint fails the 10-pass verification (for example due to
a transient single-pass false positive skewing a passing interval), clear
that entry from calib_res[][] and re-select the next best passing window
instead of prematurely discarding the entire HCLK divider. If no 10-pass
verified midpoint exists, restore TIMING_REG_AST2600(chip) to its
pre-calibration value before returning -1.

Signed-off-by: Mo Elbadry <elbadrym@google.com>
---
Notes (not for commit message):
- Cross-compiled (W=1 KCFLAGS="-Werror") for ARM64 & ARM32 (PM=y/n),
  validated calibration/retry invariants via ASan/UBSan host tests, and
  boot-tested backport on emulated AST2700 50 MHz QEMU target; not yet
  tested on physical 50-100 MHz AST2600/AST2700 silicon (Step 8).
- Analysis and initial drafting assisted by an AI coding tool; reviewed
  and verified by the submitter (Documentation/process/generated-content.rst).

 drivers/spi/spi-aspeed-smc.c | 54 +++++++++++++++++++++++-------------
 1 file changed, 35 insertions(+), 19 deletions(-)

diff --git a/drivers/spi/spi-aspeed-smc.c b/drivers/spi/spi-aspeed-smc.c
index 8c7bdf24e3..183b7ccb15 100644
--- a/drivers/spi/spi-aspeed-smc.c
+++ b/drivers/spi/spi-aspeed-smc.c
@@ -1142,12 +1142,13 @@ static u32 aspeed_spi_segment_ast2700_reg(struct aspeed_spi *aspi,
 
 #define CALIBRATE_BUF_SIZE SZ_16K
 
-static bool aspeed_spi_check_reads(struct aspeed_spi_chip *chip,
-				   const u8 *golden_buf, u8 *test_buf)
+static bool aspeed_spi_check_reads_n(struct aspeed_spi_chip *chip,
+				     const u8 *golden_buf, u8 *test_buf,
+				     unsigned int count)
 {
-	int i;
+	unsigned int i;
 
-	for (i = 0; i < 10; i++) {
+	for (i = 0; i < count; i++) {
 		memcpy_fromio(test_buf, chip->ahb_base, CALIBRATE_BUF_SIZE);
 		if (memcmp(test_buf, golden_buf, CALIBRATE_BUF_SIZE) != 0) {
 #if defined(VERBOSE_DEBUG)
@@ -1160,6 +1161,12 @@ static bool aspeed_spi_check_reads(struct aspeed_spi_chip *chip,
 	return true;
 }
 
+static bool aspeed_spi_check_reads(struct aspeed_spi_chip *chip,
+				   const u8 *golden_buf, u8 *test_buf)
+{
+	return aspeed_spi_check_reads_n(chip, golden_buf, test_buf, 10);
+}
+
 #define FREAD_TPASS(i)	(((i) / 2) | (((i) & 1) ? 0 : 8))
 
 /*
@@ -1502,6 +1509,7 @@ static int aspeed_spi_ast2600_calibrate(struct aspeed_spi_chip *chip, u32 hdiv,
 	int delay_ns;
 	u32 shift = (hdiv - 2) << 3;
 	u32 mask = ~(0xffu << shift);
+	u32 orig_timing_val = readl(TIMING_REG_AST2600(chip));
 	u32 fread_timing_val = 0;
 	u8 calib_res[6][17] = {0};
 	u32 calib_point;
@@ -1514,7 +1522,7 @@ static int aspeed_spi_ast2600_calibrate(struct aspeed_spi_chip *chip, u32 hdiv,
 
 		/* no DI input delay first  */
 		writel(fread_timing_val, TIMING_REG_AST2600(chip));
-		pass = aspeed_spi_check_reads(chip, golden_buf, test_buf);
+		pass = aspeed_spi_check_reads_n(chip, golden_buf, test_buf, 1);
 		dev_dbg(aspi->dev,
 			"  * [%08x] %d HCLK delay, DI delay none : %s",
 			fread_timing_val, hcycle, pass ? "PASS" : "FAIL");
@@ -1530,7 +1538,7 @@ static int aspeed_spi_ast2600_calibrate(struct aspeed_spi_chip *chip, u32 hdiv,
 			fread_timing_val |= delay_ns << (4 + shift);
 
 			writel(fread_timing_val, TIMING_REG_AST2600(chip));
-			pass = aspeed_spi_check_reads(chip, golden_buf, test_buf);
+			pass = aspeed_spi_check_reads_n(chip, golden_buf, test_buf, 1);
 			dev_dbg(aspi->dev,
 				"  * [%08x] %d HCLK delay, DI delay %d.%dns : %s",
 				fread_timing_val, hcycle, (delay_ns + 1) / 2,
@@ -1541,22 +1549,30 @@ static int aspeed_spi_ast2600_calibrate(struct aspeed_spi_chip *chip, u32 hdiv,
 		}
 	}
 
-	calib_point = aspeed_spi_ast2600_optimized_timing(6, 17, &calib_res[0][0]);
-	/* No good setting for this frequency */
-	if (calib_point == 0)
-		return -1;
-
-	hcycle = calib_point / 17;
-	delay_ns = calib_point % 17;
-
-	fread_timing_val = (TIMING_DELAY_DI | hcycle | (delay_ns << 4)) << shift;
+	while ((calib_point = aspeed_spi_ast2600_optimized_timing(6, 17,
+								  &calib_res[0][0])) != 0) {
+		hcycle = calib_point / 17;
+		delay_ns = calib_point % 17;
 
-	dev_dbg(aspi->dev, "timing val: %08x, final hcycle: %d, delay_ns: %d\n",
-		fread_timing_val, hcycle, delay_ns);
+		fread_timing_val = (TIMING_DELAY_DI | hcycle | (delay_ns << 4)) << shift;
+		writel(fread_timing_val, TIMING_REG_AST2600(chip));
+		if (aspeed_spi_check_reads(chip, golden_buf, test_buf)) {
+			dev_dbg(aspi->dev, "timing val: %08x, final hcycle: %d, delay_ns: %d\n",
+				fread_timing_val, hcycle, delay_ns);
+			return 0;
+		}
 
-	writel(fread_timing_val, TIMING_REG_AST2600(chip));
+		/*
+		 * Reject an unstable midpoint and retry selection on the
+		 * remaining passing intervals before discarding this divider.
+		 * Column 0 records no-DI delay, so DI delay d maps to d + 1.
+		 */
+		calib_res[hcycle][delay_ns + 1] = 0;
+	}
 
-	return 0;
+	/* No good setting for this frequency; restore prior timing register */
+	writel(orig_timing_val, TIMING_REG_AST2600(chip));
+	return -1;
 }
 
 /*
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


