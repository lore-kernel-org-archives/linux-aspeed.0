Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8C86606A329
	for <linux-aspeed@archiver.kernel.org>; Thu, 17 Dec 2026 18:15:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g/akp+Ho
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqzTY4QzVz304x;
	Fri, 18 Dec 2026 05:14:57 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1248"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797531297;
	cv=none; b=FDDIQsdf3DFwh/x8ORd/6UoRFIzZD045UXsM0b0I3mUmE/C4VfamveA2XJYEtklcI5cOV23KT3pjm0oqG3aAhKFHeQlKVsdVfBLnG0KYufGhWUJEvbtTpI8uHxeB/+cJe8UihD5LRDCoIwiQMhUd7ousxy8aCXX4NhgszJp4BeTvTo4uOQvztaab7zqbewnuO/LJkpYcpqKcpNooHOUCc7v5Pi5Cil8IkgnHfmwiOMHHfxirt97rMncB4UI65YZpxH0hDqv9CXxPbyd/Ou6d1jAGsyEYR+NkCGUcPANwZcg2E13E/mWDAppZjdMcQXPoiBe7Vu/3e9GbLg5pg5Q3dA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797531297; c=relaxed/relaxed;
	bh=pTQ7gztaTwoSNok6J9sU/WYVv/xG7xewx6Yizzy3LTA=;
	h=Date:Mime-Version:Message-ID:Subject:From:To:Cc:Content-Type; b=Y4EDuQVRGYj2mE2zCPN2tNKWVijfL04N5DOT837gooJNMpspMh1q26MqmnwKhjbPEuhdeaAHKtKkNJNup0H0QqW44OQLrQWi+2/2g+Ic0WdirBKRijOblEQ7+DyyBR5yeNrwPZg8pA9GTwpmazaMsaZzR62G+CpcGxnesJsRhNAH+Tu30QoQGSbtN5xMoXSdgmfj+ro7A4pmPVBzf16trxQUeiPZNRtc4K5Z/ZjHj93Ib/R3KnzMNbftTQoYjGYL5IkLngW0YY9uc8kOiXYJat3nRZIHA7/RRiEEwfoHta9whg1gt4KoSw1IW6k6kgfCmLqR9LZ2UXR0p0E8nYQ0xQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g/akp+Ho; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1248; helo=mail-dl1-x1248.google.com; envelope-from=3ncykawgkdnk9g658mthbjjbg9.7jhgdips-5nk998gdnon.jug56n.jmb@flex--elbadrym.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--elbadrym.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g/akp+Ho;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--elbadrym.bounces.google.com (client-ip=2607:f8b0:4864:20::1248; helo=mail-dl1-x1248.google.com; envelope-from=3ncykawgkdnk9g658mthbjjbg9.7jhgdips-5nk998gdnon.jug56n.jmb@flex--elbadrym.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-dl1-x1248.google.com (mail-dl1-x1248.google.com [IPv6:2607:f8b0:4864:20::1248])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqzTX1jgBz2yjs
	for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 05:14:55 +1100 (AEDT)
Received: by mail-dl1-x1248.google.com with SMTP id a92af1059eb24-1b5d6036854so2650055c88.1
        for <linux-aspeed@lists.ozlabs.org>; Thu, 17 Dec 2026 10:14:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797531293; x=1798136093; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pTQ7gztaTwoSNok6J9sU/WYVv/xG7xewx6Yizzy3LTA=;
        b=g/akp+HoEzBNvKRdmKjrMT8axBVivX9+jPSP7NEo42ZXd4xiXoWDU84Yh2ULoMI9Kf
         dyHr0UkSok1jeNW/umCI6KcRjQKqCxKBnXDFYvvN9+W35EdbpDIIF3eiauKOC4xf2hCh
         y0gdwIwrYRkQOlahsV+txfMcZakpGJKHkvmhfbzU/tG+wNo/e+zguvaXo5Pjl3epm8M/
         X8QAEuCDYAVRzOU5Syle/teehh7i1xiJNB6o/O5GOZmxwKisgDOwK8VIa7d+26l+mb43
         o9FbKLIPb2IF5UGjJ3CtHIfgwX+8MEJ4/oKBFtnEfPUoG1J7YPnFLCOs1WZ7V1ObE9f8
         yEQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531293; x=1798136093;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pTQ7gztaTwoSNok6J9sU/WYVv/xG7xewx6Yizzy3LTA=;
        b=DQZqgYqEU0YDIX30ytpWCd/owhN4Gb6raKcqZ0x4P0e1BqtfwQJcJ3xKjffY9494nY
         A28XlG5BdKUOh76H2VUY63D5R0m0rYKiUNRxNBiZEOQ/6tpIDlkuf6pcLs2Qa+I2qiok
         xfTJzSXmNH/34vpYdM6+uOr2fxCG51/JFIp1SYvKlK/GlPamgayUHyHzruUmVeW0iw3T
         S0rX3cafGiSK2KMpBDJEi9Vou2ZEyRpMOfcQGka1ChN5X3HzEvW9ndwYPm0iD4w8AEAY
         28qlZyYDNPtRPuQ1gYR9a9SfL/ieDILQucoIU3JLNXru9v6I74V+fHG5SVyoPRlvhtmd
         BOOw==
X-Forwarded-Encrypted: i=1; AL+hErGiZwiQSw+YIr4h6SCSZ7ZI8VBNdU6472Rn6tpNgKrbe+3VXOTE1aEvJNAEFzwE7r4/e1QKey5UJyt3U34=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGFDcoVUrYdmhSSSIeLjcaQfnrMqWXsnsul29Yio1YZLYQAgp/M
	VvuZdWBvprt7ypwzJSdgqhmc74plwo4447YE5Ls7ja5R8dAnt65o6TugOuV49QSaKnC5vI2Vz8Q
	KORO/hE2DnBvjmA==
X-Received: from dlea1-n2.prod.google.com ([2002:a05:701b:4201:20b0:1b9:56c:17f9])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701a:cb8c:20b0:1b7:78c9:68b6 with SMTP id a92af1059eb24-1bc0acc866amr2410931c88.12.1797531292874;
 Thu, 17 Dec 2026 10:14:52 -0800 (PST)
Date: Thu, 17 Dec 2026 18:14:51 GMT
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
Message-ID: <1797531291.series_1_spi_aspeed.v2.00.elbadrym@google.com>
Subject: [PATCH v2 0/2] spi: aspeed: Speed up SPI calibration and avoid wiping
 slower timing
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series updates spi-aspeed-smc calibration to:
1. Iterate HCLK dividers from fastest to slowest and stop on the first
   passing divider, avoiding redundant sweeps and fixing a bug where a
   failing faster divider clears the timing field already calibrated for
   a slower divider.
2. Use a single 16 KiB read pass per grid point during the
   AST2600/AST2700 2D timing sweep instead of 10 consecutive reads.

Changes in v2:
- Patch 1: Updated commit message per Cooper Huang's review to accurately
  describe clearing of the slower divider's timing field across
  AST2400-AST2700, added Fixes: eeaec1ea05c0, and added Reviewed-by /
  Tested-by tags.
- Patch 2: Added Cooper Huang's AST2600/AST2700 EVB calibration timing
  and grid comparison results, dropped the verify-and-retry loop per his
  suggestion to keep the change minimal, and added Reviewed-by /
  Tested-by tags.

Disclosure: An AI coding assistant (Gemini) assisted with drafting and
compile verification; all code and commit messages were reviewed by the
author.

Mo Elbadry (2):
  spi: aspeed: Iterate HCLK dividers from fastest to slowest during
    calibration
  spi: aspeed: Avoid 10x repeated reads per grid point during AST2600 2D
    sweep

 drivers/spi/spi-aspeed-smc.c | 30 +++++++++++++++++++-----------
 1 file changed, 19 insertions(+), 11 deletions(-)


base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.98.0.rc2.307.g244b56dba8-goog

