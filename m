Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D16F606A31D
	for <linux-aspeed@archiver.kernel.org>; Thu, 17 Dec 2026 18:15:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G23KY7i5
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqzTc4K3qz30VT;
	Fri, 18 Dec 2026 05:15:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::345"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797531300;
	cv=none; b=gxfVzCnKQv6UyT+uzMxrp7aGN/HRv5x9PjA/rf2WF5WZab30uBi/xQdy7kQijznDSSQKTlw/+eGEB15FkjsJEI7cybeUL+tvZCf4DvBbPoKaQFJjHhdWQQKTugZaHq5mLMmOVf6gyEFNJdS5z0UJLd7hDqxKZx61WQkCgRqRfEXmLxlu6kkdjkaE34eFprniBEgbSxriV2uR8ihp075VvfIQtu9fZAWKguRGh7fTNpY9/Ju8Zcc/SfFVNaOEqK32tFZJuJKJW/oyo5EiEPzfoySkb6vVWpTQEhfoowPYa6XuVl9oBn/b+NTb0yxyjxdLdb1aTjyPPJvX2XVjdhoZdA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797531300; c=relaxed/relaxed;
	bh=OP6imk8wAZ+T75M68LvXfUVy5hs/4hYJvmqC5eMwBD0=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=I1aWFz7TPHBN+tODAPTYyo+16uAUBTnq2GiNwHnp0CZNmoGDaRQYqkEPnmG/R+aBLkKX6/NU5kbQ/LBZINHZvdHdmn/oReTUHX/ToJQULObi1CkygujjtmbRtUxCd+ZQ4na0VsbdhWFOumNIOrPO4aIlOqgmDZqFMtOM3DJ+oZJzvSyExmTvtTOmsQazivVhsIUmlugGbjvpbO6XHK8LqbCy7xoOkqsZOLHQNF9PW4rc7JhsASq3emFxUawN/T+YBiNJ/gxt2j7APG/+yhxCyiwsRr9YfTR/fvEM2C1ESDqkQ3VJvof8oZgTMx0IuOOym8fZvak8+rhkDyda0W7/nw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G23KY7i5; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::345; helo=mail-ot1-x345.google.com; envelope-from=3osykawgkdn4elbadrymgoogle.comlinux-aspeedlists.ozlabs.org@flex--elbadrym.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--elbadrym.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G23KY7i5;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--elbadrym.bounces.google.com (client-ip=2607:f8b0:4864:20::345; helo=mail-ot1-x345.google.com; envelope-from=3osykawgkdn4elbadrymgoogle.comlinux-aspeedlists.ozlabs.org@flex--elbadrym.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-ot1-x345.google.com (mail-ot1-x345.google.com [IPv6:2607:f8b0:4864:20::345])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqzTb6ZCTz309w
	for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 05:14:59 +1100 (AEDT)
Received: by mail-ot1-x345.google.com with SMTP id 46e09a7af769-8642772b78fso577960a34.1
        for <linux-aspeed@lists.ozlabs.org>; Thu, 17 Dec 2026 10:14:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797531297; x=1798136097; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OP6imk8wAZ+T75M68LvXfUVy5hs/4hYJvmqC5eMwBD0=;
        b=G23KY7i5kvs/b0LxO+cz6C2Ogg13grMwq6ZG+N73QwjqeZoRFFv85Q8Snahnd3F9Z5
         rV2fWJHk2Gvk4Xf3CSssCBHwkN1J+vYGnHCSaLdbeDC+JtbWRHjIeBxVpqxV0gm5fCYE
         /U9GM+7ApiVontho+3J6aKW+UeA2LkJN196RosJeajFGI9AauWbos0tVnCx9y28FUnY1
         6v21foTNMTvyxPLLG+v/KElH2JvqagO7SYsmltTo1Fk6D6EH0mO0Mnn7xqZ0eu4U6aUE
         UfBA4izBQeeK5Zn3MYQbBZCqdUC62ayxilAOd26QOnj2ywbX74WSMGqk9aVJ3UetH5wm
         pQow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531297; x=1798136097;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OP6imk8wAZ+T75M68LvXfUVy5hs/4hYJvmqC5eMwBD0=;
        b=tgjqrsnIj9Jo3gmcCAuJkuaKh6DvgOpW69w5kx/0avzN8RpUz+GKEMY+Z4T6qW7wTO
         OK7xlB4NEQli22cjHqH0yAEe9jukKUT8obuMLGuJaVoK7Cy/0arFEWLGw+t+hAlt7VR0
         eDGYSjdFSeucPJ1fSpnooy23c6MprxziJ4GzN5i+QDLcAmE8S2LsGJyxlhLw6GqRKPPl
         YMCuIycFTSnlCcYFocQ7Ae7G2QwB4Nev947vMBQ2bj7OeDlOzkcjH2IGs1x6pQIhkMiE
         1bBVKalZ0xwMjGG63KSUN99icpxLv4Tn+T3lH6VqbpzcgwdhXIlMLK3LF5d26UF/e2tL
         VQ7g==
X-Forwarded-Encrypted: i=1; AL+hErHYegUFnO1tMEFi84ZTorpiC6azZEztTbU7mQAmlXShablS8FRos3sQe0oamTeS5VMo3AUHjLVx+kiU7zE=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uH+mZ0MvAKNhwIHxxKvzezbB4fgnSj+AWdkLe73zRNAUJPnPiPt
	Zftj57Uhnc88XwrrWGrKcJM7G4qWkucOBaP1EdwnLhAhD2HY13TjWP75DoTzdGaC4IbE1D9AAn1
	4VLpYrd2xfrlcqQ==
X-Received: from otgd2-n2.prod.google.com ([2002:a05:6830:70c2:20b0:865:81a4:64d8])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6830:b14:b0:863:6bf9:dde8 with SMTP id 46e09a7af769-86630498be4mr1886066a34.21.1797531297278;
 Thu, 17 Dec 2026 10:14:57 -0800 (PST)
Date: Thu, 17 Dec 2026 18:14:53 GMT
In-Reply-To: <1797531291.series_1_spi_aspeed.v2.00.elbadrym@google.com>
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
References: <1797531291.series_1_spi_aspeed.v2.00.elbadrym@google.com>
Message-ID: <1797531293.series_1_spi_aspeed.v2.02.elbadrym@google.com>
Subject: [PATCH v2 2/2] spi: aspeed: Avoid 10x repeated reads per grid point
 during AST2600 2D sweep
From: Mo Elbadry <elbadrym@google.com>
To: Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>, 
	"=?UTF-8?Q?C=C3=A9dric_Le_Goater?=" <clg@kaod.org>, Mark Brown <broonie@kernel.org>, 
	Cooper Huang <cooper_huang@aspeedtech.com>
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
sweep reads up to 15.94 MiB from SPI NOR over AHB MMIO synchronously
during probe, taking seconds per flash on real hardware.

Factor out aspeed_spi_check_reads_n() taking a repetition count, keeping
aspeed_spi_check_reads() at 10 passes for AST2400/AST2500, and use a
single 16 KiB pass per point during the AST2600/AST2700 2D window scan.

Measured calibration time per flash on AST2600 EVB and AST2700 EVB
(200 MHz HCLK, combined with descending divider search):

  AST2700 EVB,  50 MHz: 2.72-2.81 s -> 0.23 s
  AST2700 EVB, 100 MHz: 3.67-3.75 s -> 0.38 s
  AST2600 EVB,  50 MHz: 2.02-2.18 s -> 0.19 s
  AST2600 EVB, 100 MHz: 3.12-3.26 s -> 0.15 s

Comparing 16 KiB x 10 against 16 KiB x 1 across 1020 grid points on both
boards showed only 1 differing point (which also varied between two
baseline boots) and identical selected timing midpoints in every case.

Signed-off-by: Mo Elbadry <elbadrym@google.com>
Reviewed-by: Cooper Huang <cooper_huang@aspeedtech.com>
Tested-by: Cooper Huang <cooper_huang@aspeedtech.com> # AST2600 EVB, AST2700 EVB
---
Changes in v2:
- Dropped the post-scan 10-pass verify-and-retry loop per Cooper's
  suggestion for simplicity.
- Added Cooper's AST2600/AST2700 EVB benchmark numbers and
  Reviewed-by / Tested-by tags.

 drivers/spi/spi-aspeed-smc.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/drivers/spi/spi-aspeed-smc.c b/drivers/spi/spi-aspeed-smc.c
index 8c7bdf24e..8f3be7802 100644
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
@@ -1514,7 +1521,7 @@ static int aspeed_spi_ast2600_calibrate(struct aspeed_spi_chip *chip, u32 hdiv,
 
 		/* no DI input delay first  */
 		writel(fread_timing_val, TIMING_REG_AST2600(chip));
-		pass = aspeed_spi_check_reads(chip, golden_buf, test_buf);
+		pass = aspeed_spi_check_reads_n(chip, golden_buf, test_buf, 1);
 		dev_dbg(aspi->dev,
 			"  * [%08x] %d HCLK delay, DI delay none : %s",
 			fread_timing_val, hcycle, pass ? "PASS" : "FAIL");
@@ -1530,7 +1537,7 @@ static int aspeed_spi_ast2600_calibrate(struct aspeed_spi_chip *chip, u32 hdiv,
 			fread_timing_val |= delay_ns << (4 + shift);
 
 			writel(fread_timing_val, TIMING_REG_AST2600(chip));
-			pass = aspeed_spi_check_reads(chip, golden_buf, test_buf);
+			pass = aspeed_spi_check_reads_n(chip, golden_buf, test_buf, 1);
 			dev_dbg(aspi->dev,
 				"  * [%08x] %d HCLK delay, DI delay %d.%dns : %s",
 				fread_timing_val, hcycle, (delay_ns + 1) / 2,
-- 
2.98.0.rc2.307.g244b56dba8-goog

