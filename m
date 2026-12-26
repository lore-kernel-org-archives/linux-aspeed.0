Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F905606A31A
	for <linux-aspeed@archiver.kernel.org>; Sat, 26 Dec 2026 13:25:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=DEUxBYjL
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jxNdj6z65z2y0B;
	Sun, 27 Dec 2026 00:25:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::62a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798291545;
	cv=none; b=G+u2u/VeRAEi90VPDB5L/auq5VrWeQRl4BIxZ+KlFFNvbqZ7G8KwZgk/PxbBscUG+m5w4aW5B3HexZgjSTuTCE5aZcD9KnfgUsKAFSgZDxxqJhZ9rggQeMuQVRgy2nhqXzoWaAVv14XS4yts7BT5uWM+2PvmupwfCc9Azt+apBQsKPIS8xEgtrMheyt8PjCZdtYKmjvur/kEBPoL5mXlJZsN9CILMTFBJ6r8YNBP4NLpCoJPNanj2laHtwk85hAYm9SesxZHX1MkAbRbdGq+dDhOCSePGYTFoyfnuoLiwY/yduzXPPxYRyTPgTMYVer+fenw+WZvdG+keYMMqSARaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798291545; c=relaxed/relaxed;
	bh=QSMXBie7ffA+D+xY3eDl5K+4QIv+/x1/UFd9aCDmYic=;
	h=MIME-Version:Content-Type:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id; b=TzflicGi5ll+dC7rZPqmvaLGJrtqCokFOBBEWhdW/SwRzE8kVKvUc1TZhwvrem6j7SekP/BZfj18M8+wsrBBIQrAepuGU0oFrWCGQ/WSm0FuLJbYiSvUyJwi22/fxsseT+N0zGDSdOvZ6ji6sbC5zVZful2lwcEC9vGJ9sNjeGTQApx6lYlpzvdyoGsefB/w6pd1jJBcRkv3n/CQHp2vQITK+ozYG2yqKXVypU84WE0JGdIy+W+00v44O3jtnzqzdG5AlNA8tmYrDUkOkF3gERJy3pcQOMwwuNRrbZmjZEYoCEertr+OYP1XWDUAt+YgiiLcE8/MtPIEa5grNxliyg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com; dkim=pass (2048-bit key; secure) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=DEUxBYjL; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::62a; helo=mail-ej1-x62a.google.com; envelope-from=tan.siewert@9elements.com; receiver=lists.ozlabs.org) smtp.mailfrom=9elements.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=DEUxBYjL;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=9elements.com (client-ip=2a00:1450:4864:20::62a; helo=mail-ej1-x62a.google.com; envelope-from=tan.siewert@9elements.com; receiver=lists.ozlabs.org)
Received: from mail-ej1-x62a.google.com (mail-ej1-x62a.google.com [IPv6:2a00:1450:4864:20::62a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jxNdg6Qb4z2xyh
	for <linux-aspeed@lists.ozlabs.org>; Sun, 27 Dec 2026 00:25:42 +1100 (AEDT)
Received: by mail-ej1-x62a.google.com with SMTP id a640c23a62f3a-c566eb60272so635323266b.1
        for <linux-aspeed@lists.ozlabs.org>; Sat, 26 Dec 2026 05:25:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1798291538; x=1798896338; darn=lists.ozlabs.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QSMXBie7ffA+D+xY3eDl5K+4QIv+/x1/UFd9aCDmYic=;
        b=DEUxBYjL65aN0M5X00Jrt+ja3Ntw/g0xAiEWYTVA9jKnhOD0WwE1GAmphvBeVN+Wqs
         GCOLkwHdycq5WAS4mH3+qLy0pc8ASWgXd7LrVDdfOrDqanEQHit0tvX8iBnvW9MeOBCW
         uaWA7+2ESWOwptszEEEHuE2DMi0RD64wr3lLpcwLtDdv5XTf+e9vqBg5cdQIDNc71ZQ0
         VJqEaPE0tdpK7WpywcGF/Jk4fBcNZmHWQMmH9b69BD0k1L5r3pB4jwlggaAPHGfdz4Iu
         Wc2icQPRldTQdGIDhOWkXSy61IDpoWEFZVYPS0Pjkc4Qg8UCDBt+i9u/iAqsBPc+Fe0W
         qUSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798291538; x=1798896338;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QSMXBie7ffA+D+xY3eDl5K+4QIv+/x1/UFd9aCDmYic=;
        b=mhH6y6KplOmqvep/OdqmnMf60pBjpqFQP3iX1utMlaHrgXigjuIWZhK6FIEzDaKOLp
         en4LQB7EXGzCMaTTMM+VtWfzHDdlEcziSMhzdXt1gj4gUeR2xNt/85Zu/48xSDUtZ7r3
         Q7ZKrdMFjVs+k3Swn64VZyK9brrWUdZboo1vqsdkuNQ7QcoW/GKDx96/fg2H90wGIcLz
         Jwl4f4kWKlXdCUT0sDoHJzOXBxQmMZ8pmW+tr9gT4K8k7OeCqdCekhid7eZoYqn4vtPd
         j0MZH9w0vImJY+du4aKovhnwDFo48T6aE+Zr7JlsrDGYioIwwpClyiqLM0t6MAxbeD5j
         nzcQ==
X-Forwarded-Encrypted: i=1; AL+hErHfCmQubNTdSmvxVh0CgGy9UGd2kgg/rFDt/tFPHU9A5xbezyw1z3AAoKFBbLUuzlamKQKuKtV+zrJLyFg=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uF5rHWYw0zEKxlBRWqMY/Okejf2+7E4rC+vSNaGCbMyqgmV2XSm
	nO3aJ45xPGF+pQEhEYOimrThyunCUq3EwKTjYd0xyaWMfZaYQRArlXZDHZ4CFA9XUX4=
X-Gm-Gg: AZFdTZeUJRuvCI0NPTdZ+VRFfgm7WOnBfb4wGvY9fbh15M9A7kMd+bqu7DKpz5ZU0xS
	dbMztcyj4A73LIMdVJZMX875hW3bEX13Lg41mxOtWz1LEx6ULYwSKpuS55LZ9N85Hsl67zQGzju
	csuQmIVo71eAjBQ9M/aSHgL00F9zgBohBvDMErjAUN8f4gkjJDfjqbPhEbwkGrHBp5FwvAEjQy1
	mG+i2ZgFUTP+2/iSKPfhIKpKrOGXA8AyM7rC+s/y4kZYhyMlrde40v2Wx7SmaQltTyZLntK/MCU
	10tTWuaunPPsgkyZPTngAcKkgnZfJnR952oQ+CmiN2LVmHMw9zjmoR9wSInNu2fyv+Q7FYncZSS
	zvorOsqBELEnPV6ww5LE4IF2GQfSOkBvtnXVoT15EXTcdE9yLwL0vBq/EqcPdJ+q5bFLMiGG38a
	0Mr1f9BfQYW1CiFt3q+yP95CNAmn/NXjedtHUUUoR6GGb2WOvNWSrB1H9oankdr45KIX/cZBulW
	yN5LqlDArQQulQyGSVadwFI2c2YujUy+OQDSIt9DEgqif9T+mswHBhNCVvlAAkUaqweU3BQIYNd
	Y2BYcnNcMN5/wdh3FUZvK4YhBSC0HSgtGPjytJJwOM9IneL7CwPp6aDVYHibF2KOruOljeGT2JA
	iyisRSPe7aXzF+w==
X-Received: by 2002:a17:907:1611:b0:c35:babe:ab44 with SMTP id a640c23a62f3a-c59ea4a0363mr903590366b.0.1798291537644;
        Sat, 26 Dec 2026 05:25:37 -0800 (PST)
Received: from white-mocha.local ([2001:67c:20a1:1911:1f5c:bc97:7fb3:af77])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm584693766b.0.2026.12.26.05.25.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 05:25:37 -0800 (PST)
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
Subject: Re: [PATCH v5] clk: aspeed: ast2700: Fix orphaned BCLK and MAC
 clock gate parents
From: Tan Siewert <tan.siewert@9elements.com>
To: Mo Elbadry <elbadrym@google.com>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Cooper Huang <cooper_huang@aspeedtech.com>, Joel Stanley <joel@jms.id.au>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, 
 Yongbing Chen <yongbingchen@google.com>, linux-clk@vger.kernel.org, 
 linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Tan Siewert <tan.siewert@9elements.com>
In-Reply-To: <1798047305.series_2_clk_ast2700.v5.elbadrym@google.com>
References: <1797372954.series_2_clk_ast2700.00.elbadrym@google.com>
 <1797374303.series_2_clk_ast2700.v2.elbadrym@google.com>
 <1797378648.series_2_clk_ast2700.withdraw.elbadrym@google.com>
 <1797531294.series_2_clk_ast2700.ping.elbadrym@google.com>
 <1797617040.series_2_clk_ast2700.v3.elbadrym@google.com>
 <PUZPR06MB7874918CEECE8D6FFC9333586FF258A@PUZPR06MB787491.apcprd06.prod.outlook.com>
 <1798046763.series_2_clk_ast2700.v4.elbadrym@google.com>
 <1798047305.series_2_clk_ast2700.v5.elbadrym@google.com>
Date: Sat, 26 Dec 2026 14:25:27 +0100
Message-Id: <179829152710.6457.12737246677263988292.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798291528; l=3348;
 i=tan.siewert@9elements.com; s=20260527; h=from:subject:message-id;
 bh=IS3ci1DoOxBOPdqdRCjAa/8YD10VJ9gB3Ccbb/nH0Hk=;
 b=MVNK1yfiwxJ8UlOr5lfTpTTybnFPzEKBENJUAV1jB2y+iU3r1TMPE++LtyAMYIErjFpSWtkRW
 0INtA3cnIkUDVqYM9hS2cpssy8PrmjHd3Bl9IxiH5Dm7JTQQDchwSZs
X-Developer-Key: i=tan.siewert@9elements.com; a=ed25519;
 pk=ORQd/zQf+LsAvJGXP1CjQwVO6t6iEOGq/eGUsmRVTG4=
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> In drivers/clk/aspeed/clk-ast2700.c, SCU0_CLK_GATE_BCLK ("bclk-gate")
> and SCU1_CLK_GATE_MAC{0,1,2}CLK ("mac{0,1,2}clk-gate") are registered
> with parent_id = -1, leaving them as parentless root gates that report
> 0 Hz in the Common Clock Framework.
> 
> On AST2700:
> - SCU0_CLK_SEL1[22:20] (SCU0 0x280) selects the P-Bus BCLK divider from
>   MPLL as MPLL / ((div + 1) * 4) (divisors 4..32, default 0 = MPLL/4),
>   gated by SCU0_CLK_STOP[4] (SCU0 0x240).
> - SCU1_CLK_STOP[10:8] (SCU1 0x240) gate the MAC controller bus clock
>   (SCU1_CLK_MACHCLK, selected by SCU1_CLK_SEL1[31:29]) for all three
>   MAC controllers (MAC0/MAC1/MAC2).
> 
> Register an internal read-only "soc0-bclk" divider using a dedicated
> ast2700_bclk_div_table ((div + 1) * 4) via
> devm_clk_hw_register_divider_table_parent_hw() parented to
> hws[SCU0_CLK_MPLL] when registering SCU0_CLK_GATE_BCLK, and reparent
> SCU1_CLK_GATE_MAC{0,1,2}CLK to SCU1_CLK_MACHCLK. The "soc0-bclk"
> divider is kept internal because no consumer needs it directly. Since
> ast2700_clk_hw_register_gate() is already devm-managed on clk-next,
> LIFO devres teardown unregisters bclk-gate before soc0-bclk,
> soc0-mpll, and clk_ctrl.
> 
> Fixes: fdc1eb624ddc ("clk: aspeed: add AST2700 clock driver")
> Signed-off-by: Mo Elbadry <elbadrym@google.com>

Please fix your threading... You've sent all your new versions in reply to the
previous version which makes it unnecessarily more complicated for reviewers.
See the kernel documentation [0].

> ---
> Changes in v5:
> - Added Fixes: fdc1eb624ddc ("clk: aspeed: add AST2700 clock driver")
>   trailer (per Sashiko AI).
> - v4: https://lore.kernel.org/r/1798046763.series_2_clk_ast2700.v4.elbadrym@google.com
> 
> Changes in v4:
> - Renamed internal divider clock from "bclk" to "soc0-bclk" to match the
>   other SCU0 clocks (per Ryan Chen).
> - Dropped the DT binding ABI / __counted_by rationale from the commit
>   message; kept "soc0-bclk" internal simply because no consumer needs it
>   directly (per Ryan Chen).
> - Wrapped the comment and MAC gate table lines to <=80 columns. (Note: the v3 email reached
>   vger.kernel.org / Patchwork unwrapped, so the wrapping seen on reply
>   appears to have happened on the receiving mail client side; Patchwork
>   v3: https://patchwork.kernel.org/project/linux-clk/patch/1797617040.series_2_clk_ast2700.v3.elbadrym@google.com/)
> - v3: https://lore.kernel.org/r/1797617040.series_2_clk_ast2700.v3.elbadrym@google.com
> - v2: https://lore.kernel.org/r/1797374303.series_2_clk_ast2700.v2.elbadrym@google.com
> - v1: https://lore.kernel.org/r/1797372954.series_2_clk_ast2700.00.elbadrym@google.com
> 
> Testing: compile-tested only against clk-next (ARM64, W=1 with -Werror,
> both CONFIG_PM=y + CONFIG_UBSAN_BOUNDS=y and CONFIG_PM=n). Runtime
> /sys/kernel/debug/clk/clk_summary on AST2700 hardware has not been
> exercised yet.

As Ryan has already pointed out, please test on hardware as well.

> 
> Disclosure: An AI coding assistant (Gemini) assisted with drafting and
> compile verification against clk-next; code and register definitions
> were reviewed by the author.

The author?

[0] https://docs.kernel.org/process/submitting-patches.html#explicit-in-reply-to-headers

-- 
Tan Siewert <tan.siewert@9elements.com>

