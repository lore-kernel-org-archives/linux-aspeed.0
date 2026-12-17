Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3E4A606A323
	for <linux-aspeed@archiver.kernel.org>; Thu, 17 Dec 2026 18:15:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IfQS0gKN
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqzTZ3Xwyz30NF;
	Fri, 18 Dec 2026 05:14:58 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1348"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797531298;
	cv=none; b=j5heMNoXnOJy9FyS3g3aOFyJqAZH55EO3/6YxLc458bkYChqP7k47ApgA3G2bCq4e5p2sMyt9WM5z3X5l52U/xpi5kqPfMP/Vwp7P2BJe23hxklU4Cz9SQmy3pVBSRHemAoduAO3ucnma5Q53cyOU3UrEMG3Zr/2BatM5n2XXisS4pIlqwl6QppAePI52H/76kfUdto/ZGa0/laDMeMoEThLGOU0JGNURPISrY1SLVqmkTnYCbFY1jkNltM4mSi9nlnUbD8u6CiP/dQvCIaNRSZpZq/U7EFBPFMau/jvshXFO8WGzk2Vi52wUIKa0VFZiK5vtl+1vYi/s6wT514xRA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797531298; c=relaxed/relaxed;
	bh=lINHMherXUlrRH8LSZBatFDhjc+s7zDQ3eALAJyg8jw=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=OB5nWdwV7jsCvIGE8UXU1yzTU4fr47xQg2deeEwEU4rdRdrBSIXpq7Io/gL6pUE7B8BzlTqs54gCrhOEUNjCqFOL4qwmOWrL3qnTwJ5aNbQxyDzbms0B9PpXaSsPN00jS9d8jI1SYrArGYxubNmrMbxMGK86aT7w3LolHunO38dPZTTm4kWLEWU7aXNGhAqjr3T+ybqUOdIvYtgFx3lN96aEeGlFg9HmctJQ6MgSH9q7F6zH1cDlj0BTz+CXQR116KmSswo1gI0PHX9IWfL7aPL8/Q3kaRF0FYmSAveteeW95RBtBXy/yMowekb5CgK0rBpXOadoSP3B0rkcxeAVxQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IfQS0gKN; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1348; helo=mail-dy1-x1348.google.com; envelope-from=3niykawgkdnsbi87aovjdlldib.9ljifkru-7pmbbaifpqp.lwi78p.lod@flex--elbadrym.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--elbadrym.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IfQS0gKN;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--elbadrym.bounces.google.com (client-ip=2607:f8b0:4864:20::1348; helo=mail-dy1-x1348.google.com; envelope-from=3niykawgkdnsbi87aovjdlldib.9ljifkru-7pmbbaifpqp.lwi78p.lod@flex--elbadrym.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1348.google.com (mail-dy1-x1348.google.com [IPv6:2607:f8b0:4864:20::1348])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqzTY3qZyz2ylm
	for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 05:14:57 +1100 (AEDT)
Received: by mail-dy1-x1348.google.com with SMTP id 5a478bee46e88-386a65fca25so1252550eec.0
        for <linux-aspeed@lists.ozlabs.org>; Thu, 17 Dec 2026 10:14:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797531295; x=1798136095; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lINHMherXUlrRH8LSZBatFDhjc+s7zDQ3eALAJyg8jw=;
        b=IfQS0gKNUNpnaMxhx6kxSI5Om4asH/SP5J/hKugCKRqiewxqJ8vkh+zlI0rLERZuVu
         ujyExlJksH1BvQcmOQd3PxQhZBz4cupekELoAmt8ICAMa/550shAejaNbyi3wIobGjLX
         BFinKSDIEel3I8ZshtSoBWgcSN9jUAgUooRGbK6yao6wLQcpMbLRNnfIzoqRwV1Q6B+H
         Nt+5cECtJVIYkgaYykMpzJfn1y4dVOBYPT256zyt+3tVh9z7m7uhnmNp4fRziSUllARJ
         RmpZBemC4pgODrCKqsK8ARsHrkHmsiwjXLcloINgAxe5xnwPdvHYybuyQ6gkidVgPAxw
         Arew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531295; x=1798136095;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lINHMherXUlrRH8LSZBatFDhjc+s7zDQ3eALAJyg8jw=;
        b=Tkgpdk6uCilwigZY76j+Ic0aXKzp1wMH30ZNfa2ilbh8pysHspDiVE8JbiQD6iMIvO
         HFGLtgPBbcRNzun5yX/fkSmfzuOpdX1FJ6bo63lOa6gXlbjtfhRf18GmLalvjDqs6PuI
         xKlCuxuThDuTVAicVQW9PK6Egy48ez9HNsIGblojWyQMW4ftePqHu3RPQnW5jr4lGJbk
         Rb2YLaWJV0lpp4icsV6ETYhyUl70ZHSTfInFWgdgXftZ4XY8ajfo7fnS4HG6aeKhLfJh
         ZIWaDAOGE3qFfWCv9B2VuKvZLEpXP1qvIVV9SF04U7sR4eZzuxCtvOjpqg5Cq75lCd/Q
         awcQ==
X-Forwarded-Encrypted: i=1; AL+hErF2FhUtXaAkIk1g1yg7iTIogRKwqhjepBeH+kAYbIONxqrPMbuKjcJtP57H7Ys0WpnZl3Kprbfy9fJeOGM=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uE0JZdfrKZDmVK+xJP7h9KutBlGRKN3lhFe18zc5TL0daSRKgoM
	VsBcgtJL+thAX7CdqvY1aVl4Cb9Pvc94/3O/S7a8fMy7p8XNoHAC2/Iui4sQ5zbPDc1ur5byGut
	XFqTKLPQbiY77Kw==
X-Received: from dli21-n2.prod.google.com ([2002:a05:7022:295:20b0:1b7:716d:d4a9])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:6da0:b0:38a:3d57:ac0 with SMTP id 5a478bee46e88-38a71e5709bmr3666232eec.0.1797531294822;
 Thu, 17 Dec 2026 10:14:54 -0800 (PST)
Date: Thu, 17 Dec 2026 18:14:52 GMT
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
Message-ID: <1797531292.series_1_spi_aspeed.v2.01.elbadrym@google.com>
Subject: [PATCH v2 1/2] spi: aspeed: Iterate HCLK dividers from fastest to
 slowest during calibration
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

aspeed_spi_do_calibration() currently sweeps HCLK dividers from slowest
(HCLK/5) to fastest (HCLK/hdiv_max) and runs data->calibrate() on every
divider below max_freq without stopping once a valid timing point is
found. Because each passing divider overwrites best_freq, calibration
performed on slower dividers is discarded whenever a faster divider
succeeds.

In addition, both aspeed_spi_calibrate() and
aspeed_spi_ast2600_calibrate() initialize fread_timing_val to 0 and write
the entire timing compensation register on every trial. If a slower
divider passes and a subsequent faster divider fails, the faster
divider's sweep clears the timing field that was just calibrated for the
slower divider, leaving the slower divider active with a zero timing
field (for example, on an AST2700 EVB at 200 MHz HCLK with
spi-max-frequency = 100 MHz, HCLK/3 passes with 0x9c and HCLK/2 fails,
leaving ctl 0x406c0e41 (HCLK/3) with timing 0x000000fd instead of
0x00009c00). This affects AST2400, AST2500, AST2600, and AST2700 alike.

Iterate from data->hdiv_max up to 5 (highest to lowest frequency) and
stop as soon as the highest valid SPI clock passes calibration. If a
faster divider fails calibration, the loop continues cleanly to the next
slower divider, preserving fallback behavior and avoiding redundant
sweeps.

Fixes: eeaec1ea05c0 ("spi: aspeed: Calibrate read timings")
Signed-off-by: Mo Elbadry <elbadrym@google.com>
Reviewed-by: Cooper Huang <cooper_huang@aspeedtech.com>
Tested-by: Cooper Huang <cooper_huang@aspeedtech.com> # AST2600 EVB, AST2700 EVB
---
Changes in v2:
- Refined commit message to note clearing of the slower divider's
  calibrated field across AST2400-AST2700 (including Cooper's AST2700 EVB
  example).
- Added Fixes: eeaec1ea05c0 and Cooper's Reviewed-by / Tested-by tags.

 drivers/spi/spi-aspeed-smc.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/spi/spi-aspeed-smc.c b/drivers/spi/spi-aspeed-smc.c
index e9fd9f3b5..8c7bdf24e 100644
--- a/drivers/spi/spi-aspeed-smc.c
+++ b/drivers/spi/spi-aspeed-smc.c
@@ -1408,8 +1408,8 @@ static int aspeed_spi_do_calibration(struct aspeed_spi_chip *chip)
 			     golden_buf, 0x100);
 #endif
 
-	/* Now we iterate the HCLK dividers until we find our breaking point */
-	for (i = 5; i > data->hdiv_max - 1; i--) {
+	/* Iterate from fastest to slowest HCLK divider and stop at first pass */
+	for (i = data->hdiv_max; i <= 5; i++) {
 		u32 tv, freq;
 
 		freq = ahb_freq / i;
@@ -1420,11 +1420,12 @@ static int aspeed_spi_do_calibration(struct aspeed_spi_chip *chip)
 		tv = chip->ctl_val[ASPEED_SPI_READ] | ASPEED_SPI_HCLK_DIV(i);
 		writel(tv, chip->ctl);
 		dev_dbg(aspi->dev, "Trying HCLK/%d [%08x] ...", i, tv);
+		exec_calib = true;
 		rc = data->calibrate(chip, i, golden_buf, test_buf);
-		if (rc == 0)
+		if (rc == 0) {
 			best_freq = freq;
-
-		exec_calib = true;
+			break;
+		}
 	}
 
 end_calib:
-- 
2.98.0.rc2.307.g244b56dba8-goog

