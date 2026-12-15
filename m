Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D3C0606A31D
	for <linux-aspeed@archiver.kernel.org>; Wed, 16 Dec 2026 01:26:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fQqMo88Y
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpx8766gkz3c1D;
	Wed, 16 Dec 2026 12:26:15 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1245"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797369985;
	cv=none; b=ViIEUp//fIgUNuOLZ4KsdKaBICA4CpOjLjSObZxVKTfyfN04AK33okXftwW3mX5JtOgEHqm+K2M0yGm3Un4c2jHyEVhl/dI4N9ZVkxnqHESkUrVYK90zNnDDKwCoupaXHa0rAX3PTfRRjBH5Ds5DJTTzAtCYQD6fzQQYTMKRwBEnpgMmpQIB/zEp7C7bVrkoPOtHRbE81s7e1pILgn97wSOYh9Z4a0w2W0ZgVH7u3QqCij8CLwoVxC1vH9Jl8EtDHEt04uFi3nke+zAKceJuMsij+OdNQ3/ertPbpF0mI/+WsDDMG6Iuvs3aZrVkTpoPxmJHf3xNtXGUmBNriAQBwA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797369985; c=relaxed/relaxed;
	bh=sm6z9EJBRCgsykuHniBTjaWcd23KtExxrZnyxK4hTlw=;
	h=Date:Mime-Version:Message-ID:Subject:From:To:Cc:Content-Type; b=g7owWk0H+gaRNd/aUVxkCutNCNmUMuLdHHUQjaBtaH0YZZedD8ZFH+RhsW2xtBh49RFxx+OR9tNH6BpyjDLXiSGlFrofAxXpeLdJrXQqkBpJUsL/oHIgcc8QRDLUtd5ThTGxgPVQGqEgL1zvBYamxcbroURCMopW604T9VNZB9A7jWmztqMhbeJtGpjFhaDTIE3pHEAMv4kE6JdT0wtwAAS3B6MUUx95EDm8++hrNpnqLmXlnAROcGQvzQUI7qiW1e+LQaabEr/J4Ygx8L24aLL0s6lWWdwC4SHQibYP2BR/cGtOmeC798qAlJpdghSyNJsE8tOjaD0R8QXtB3Blnw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fQqMo88Y; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1245; helo=mail-dl1-x1245.google.com; envelope-from=3e7ahawgkdmimtjilz6uowwotm.kwutqv25-i0xmmltq010.w7tij0.wzo@flex--elbadrym.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--elbadrym.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fQqMo88Y;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--elbadrym.bounces.google.com (client-ip=2607:f8b0:4864:20::1245; helo=mail-dl1-x1245.google.com; envelope-from=3e7ahawgkdmimtjilz6uowwotm.kwutqv25-i0xmmltq010.w7tij0.wzo@flex--elbadrym.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-dl1-x1245.google.com (mail-dl1-x1245.google.com [IPv6:2607:f8b0:4864:20::1245])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpqqM1j7Qz2yf5
	for <linux-aspeed@lists.ozlabs.org>; Wed, 16 Dec 2026 08:26:22 +1100 (AEDT)
Received: by mail-dl1-x1245.google.com with SMTP id a92af1059eb24-1b56c696405so3230260c88.1
        for <linux-aspeed@lists.ozlabs.org>; Tue, 15 Dec 2026 13:26:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797369980; x=1797974780; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sm6z9EJBRCgsykuHniBTjaWcd23KtExxrZnyxK4hTlw=;
        b=fQqMo88YBKk45wn+LbhMbA/P597Pkl8BC3tX8hmHScnzbiw0XETCQuTYQzL+P1FrJ2
         HB+N627ICDkus/FK16Ah4dP/jZNuw/nuoPUNu9pCqoCjraJO3+J7RrEL9aQ6E2gOqPXh
         Z/db2a5eAGwMoM2vYFkOgq+yzTuWJxtt2JX0UMFrddtqvay5nKfFrlr+pNVtvev56vwn
         QcFVsC/YHwf8/y7Panw/yJal0XSegr88SHvgCY/Bz5y3asR2o5YXz/BJcGaN8v0ZnWkF
         e7Fls/I2RJMLcpKhrQVlchn+mrBySe0iQbw3ocVE+YQGwZQBMpIKW3+VexCkGO6f+zPx
         9T4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797369980; x=1797974780;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sm6z9EJBRCgsykuHniBTjaWcd23KtExxrZnyxK4hTlw=;
        b=SyGFvVUc6I7beup0PH8vSwYTBIL89VqdrPbDtsurOK8gUOtFpzHMWOuS6KIF2IMI8S
         SEGy6kFwikDZb7heEqji8B7opZT06GQPjsaqgZrqrv6+Zmbue/88TkqC4YEgJ9wnlj9A
         i3SJvwUFvNHXkfcG5hdDeVj5Mvu/tgsr9cY5Zbh4hevSLfZjRSLVm3XQ6IopE2t0FtGR
         xV25eDwAKvfO5xn2JauURwUvScG/FxB/pOVAn+cjjRWqYNEjQ0/czIpoClmI2NDpf+E4
         Amr1QN5JWxxAfNMvIXQCLgc3ebsYMp1zobB1y490pHB7XkPiThfV+7UKx1ExIcHyQYXc
         E2mQ==
X-Forwarded-Encrypted: i=1; AL+hErExmzzx7CduKRlg2H8BPMbn1H4QDuhZqIB72biSHTDT5KNtGDZSczckOXJYmgkfwK8O8GH6QifDTzQDd3c=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uG9v/a1P3ORZ6jXkxqwFtF120C4A6UdbImc5eCDoZ2fO8BN4Tq9
	LwCxgAOV9Wa2jAuFUEMjpcG27Vvs4JbfBhGeHtMelKw9kMQVXqWfOrukQrypcvenoG63Z4HCK4r
	JufAfyymOjDxwlg==
X-Received: from dyp21.prod.google.com ([2002:a05:693c:65d5:b0:378:1191:3e95])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:3249:b0:385:774:fb23 with SMTP id 5a478bee46e88-38a545dce11mr771624eec.6.1797369979366;
 Tue, 15 Dec 2026 13:26:19 -0800 (PST)
Date: Tue, 15 Dec 2026 21:16:37 +0000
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
Message-ID: <1797369397.series_1_spi_aspeed.cover.elbadrym@google.com>
Subject: [PATCH 0/2] spi: aspeed: Speed up SPI read timing calibration
From: Mo Elbadry <elbadrym@google.com>
To: Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>, =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>, 
	Mark Brown <broonie@kernel.org>
Cc: Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	linux-spi@vger.kernel.org, linux-aspeed@lists.ozlabs.org, 
	openbmc@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This two-patch series reduces the synchronous SPI NOR read-timing
calibration overhead in spi-aspeed-smc.c during Aspeed BMC boot:

1. Patch 1 reverses the HCLK divider sweep in aspeed_spi_do_calibration()
   from slowest-to-fastest (HCLK/5..HCLK/hdiv_max) to fastest-to-slowest
   (HCLK/hdiv_max..HCLK/5) with an immediate break upon the first
   calibrated divider. This eliminates 1-3 redundant divider sweeps on
   boards running >= 50 MHz SPI and also prevents a failing faster divider
   on AST2400/AST2500 from clobbering the timing register of an earlier
   passing slower divider.

2. Patch 2 cuts the AST2600/AST2700 2D (hcycle, delay_ns) calibration
   sweep from up to 10 x 16 KiB AHB MMIO reads at all 102 grid points
   (up to 15.94 MiB per divider) to a 1 x 16 KiB scan per grid point
   followed by the full 10 x 16 KiB verification on the chosen midpoint
   (~1.75 MiB per divider, ~89% reduction per divider and 94.5%-97.3%
   combined with Patch 1). If the chosen midpoint fails the 10-pass check,
   its entry (calib_res[hcycle][delay_ns + 1]) is cleared and the next
   best window is tried; if no 10-pass midpoint succeeds,
   TIMING_REG_AST2600(chip) is restored to its pre-calibration value.

Testing & disclosure (per Documentation/process/generated-content.rst
and Documentation/process/coding-assistants.rst):
- Base commit: 9e74372f2d5d (torvalds/linux post-v7.4-rc7).
- Cross-compiled cleanly (W=1 KCFLAGS="-Werror") for both ARM64
  (aarch64-openbmc-linux-gcc 13.2.0) and ARM32
  (arm-openbmc-linux-gnueabi-gcc 13.2.0) under both CONFIG_PM=y and
  CONFIG_PM=n, verified with Patch 1/2 alone and Patches 1/2 + 2/2
  stacked; scripts/checkpatch.pl --strict reports 0 errors, 0 warnings,
  and 0 checks.
- Verified calibration invariants (112 x 16 KiB = 1.75 MiB pass count,
  unstable midpoint retry/fallback preserving valid 5-point windows and
  rejecting sub-margin 4-point windows, register restore on total failure,
  and 25 MHz 0-sweep bypass) via standalone host ASan/UBSan tests, and
  boot-tested backports in QEMU on emulated AST2600 (25 MHz flash) and
  AST2700 (50 MHz flash, exercising HCLK/4 2D sweep + 10-pass midpoint
  verification) targets with clean SPI NOR probe and rootfs mount.
- Not tested on physical 50-100 MHz AST2600/AST2700 silicon (no physical
  BMC test bench is attached to the build host); physical hardware dmesg
  calibration timing logs and timing-register comparisons are not
  attached, and Tested-by reports on 50-100 MHz hardware would be
  appreciated.
- Problem analysis, initial patch drafting, and changelog drafting were
  assisted by an AI coding tool; all code, calibration invariants, build
  checks, and commit messages were reviewed and verified by the
  submitter.

Mo Elbadry (2):
  spi: aspeed: Iterate HCLK dividers from fastest to slowest during
    calibration
  spi: aspeed: Avoid 10x repeated reads per grid point during AST2600 2D
    sweep

 drivers/spi/spi-aspeed-smc.c | 65 +++++++++++++++++++++++-------------
 1 file changed, 41 insertions(+), 24 deletions(-)


base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


