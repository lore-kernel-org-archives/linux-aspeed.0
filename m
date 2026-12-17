Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2ED5606A323
	for <linux-aspeed@archiver.kernel.org>; Thu, 17 Dec 2026 18:15:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lspOOCaI
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqzTg0Fd3z30WF;
	Fri, 18 Dec 2026 05:15:03 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::c48"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797531302;
	cv=none; b=bqFcZtuKw4Rql/QhNJF8OAdxpHQ7Xrtq7szjJLk8GFV/4MCzQ5Not1hkQ8psI+R6ARwp7cJgEo0G8/SRTFtNPuTxXx8YkZeAfzN1Aim7zjyvluF0oO45MQbBFgtAcJWJSYKt3R0PHa4xRQrc/6zhtGzrw1RsryFuWKPIToKZ2NOg0v4mSwT6s/HrbDEeX7034oYUveBo3fxHOhByBME8TeuzmllBntGqCzm5bSivFEvxMSJw4PI4GNJTrBq5VFgdq8gzN7SYpUnTWnx0pnQAkARfxBtxCKBM8WDKxmTUh/8qcgMhM5wApKmZar1fHxI+0coH7SCTQ95W09NKggMcbg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797531302; c=relaxed/relaxed;
	bh=k4zPzD4Ob7ObbnV15yMyZnp1/1yZ0OG8coR94iiSCjc=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=CkuooUXCG2lwMpjjcszpamHaOsVCnd4cBjz35y6tk7lvWZKVohSP1gDIAbFSTMCiAxNrX4kRyEiNW24y8dSXHT5jU+7PYUIoFZxxxyoQDsO9ppvHVRGHEzZZepNhPt39S5bWy6j6nZVSjFafbSdicZUejjfTJAZoI227BoH7sF21DOoHrt8x+DzB7Ci9vhCXxK326TIRmB/BI9fGR9fd21zcx1x44qgr5a9f1xfJgkV6XSfZZJiRlp3zQcdIbargxz8sk5hpqT8OJoDZEaGO9z7StSVRyE1paWshIQ+Ffij6P5YGcvXu1h152eRHBXlV3GTB4WKvvP3dcNOQ4qHigg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lspOOCaI; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::c48; helo=mail-oo1-xc48.google.com; envelope-from=3oyykawgkdoagndcftaoiqqing.eqonkpwz-curggfnkuvu.qbncdu.qti@flex--elbadrym.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--elbadrym.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lspOOCaI;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--elbadrym.bounces.google.com (client-ip=2607:f8b0:4864:20::c48; helo=mail-oo1-xc48.google.com; envelope-from=3oyykawgkdoagndcftaoiqqing.eqonkpwz-curggfnkuvu.qbncdu.qti@flex--elbadrym.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-oo1-xc48.google.com (mail-oo1-xc48.google.com [IPv6:2607:f8b0:4864:20::c48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqzTf2R8wz30VQ
	for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 05:15:02 +1100 (AEDT)
Received: by mail-oo1-xc48.google.com with SMTP id 006d021491bc7-71fbd0db145so1240470eaf.1
        for <linux-aspeed@lists.ozlabs.org>; Thu, 17 Dec 2026 10:15:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797531300; x=1798136100; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k4zPzD4Ob7ObbnV15yMyZnp1/1yZ0OG8coR94iiSCjc=;
        b=lspOOCaITpwlYTMiq46Pjz4z7ZJ37SbJ9PJ2bWqiHh1Zxw4JtBFy35URfX9xlWlN1E
         Q9O3SgbWEa+cICW6qS+FmkT+mPtofAaKT2lwdCZki+07mL3lGLaVB83Xx4W97CJfMXU2
         dmvcgPj0/FL+qh//qMlqrh3lSiEL999758JASQt5FveCcUVVvKl+xXEO3cukWaLI8Q+P
         ybAcovxhwWwFCetWgwLhyQp7tc0jvLKUREBsZk5Z7PMItWi0U0dfY+ojBrwg0zmTWlQE
         mS2ebHe2XXOwb4c0MO64DjwxKEkp/YgSX9oCEoY5huW1m1BFcw9b/bQyr/HPH20VvQ1m
         JZ3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531300; x=1798136100;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k4zPzD4Ob7ObbnV15yMyZnp1/1yZ0OG8coR94iiSCjc=;
        b=NGX/fFA6tWl22EfV/YREqV8/OrdMtqvRBgjOVhjate7QK7oHP0a3ldTd2svNYtg8bg
         Xa2lJfJmTg6Sqm1zqKdbHxqrJnMUgISPXbjRcL5CZLBRvLP2316MkKnEMm8hV9OCRuPT
         hxhPWDGqBgkSUDIaleHdMoCu2zfVqMq34aJTw/MNizR27bz6WKEc4O6BZuM5T2xaZysf
         Q8pYbG8BlWUmOnnjzsU7dr2g+4/Uk3XRifzsvq97yTL/t4V6zLmsAWp03BOxeo5EkR0x
         mfqe9KlSKjYMp421+qGRcAGZYfunFmRRX4hOSkca629rj1cNPrB3ltQDJ2EegZ3JaU24
         KZYg==
X-Forwarded-Encrypted: i=1; AL+hErE2qBf1k6yTO1VQYz2Hyw9WyyaQ4OU7ojI9nd9u8+6QlgBqWzrN142/Tq1VeOixbaQOz/wIdzt/qfQxSyA=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFZuJZ99gYLDoqrUU3MzUDZGbRBGRwWTIopxuQfnDJCKd+U7HI2
	y1yl99L/nLLcrrvsnAgL+rPMo8n2ofSPWM829UJHn4WhubSi+rp5C/FD4GD9G9Jr/VnJaxO6uTQ
	XFoHXjOskWyHTgg==
X-Received: from otnl4.prod.google.com ([2002:a9d:7a84:0:b0:864:acee:74b4])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:16ac:b0:71b:c1a8:d01e with SMTP id 006d021491bc7-725d7a843c8mr2097279eaf.48.1797531299518;
 Thu, 17 Dec 2026 10:14:59 -0800 (PST)
Date: Thu, 17 Dec 2026 18:14:54 GMT
In-Reply-To: <1797378648.series_2_clk_ast2700.withdraw.elbadrym@google.com>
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
References: <1797372954.series_2_clk_ast2700.00.elbadrym@google.com>
 <1797374303.series_2_clk_ast2700.v2.elbadrym@google.com> <1797378648.series_2_clk_ast2700.withdraw.elbadrym@google.com>
Message-ID: <1797531294.series_2_clk_ast2700.ping.elbadrym@google.com>
Subject: Re: [PATCH v2] clk: aspeed: ast2700: Fix orphaned BCLK and MAC clock
 gate parents
From: Mo Elbadry <elbadrym@google.com>
To: Cooper Huang <cooper_huang@aspeedtech.com>, Ryan Chen <ryan_chen@aspeedtech.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Joel Stanley <joel@jms.id.au>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Yongbing Chen <yongbingchen@google.com>, linux-clk@vger.kernel.org, 
	linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cooper, Ryan,

Following up briefly since we saw Cooper on the spi: aspeed thread:
could you confirm whether SCU0_CLK_SEL1[22:20] (0x280) selects
MPLL / ((div + 1) * 4) (divisors 4..32) for bclk-gate and
SCU1_CLK_STOP[10:8] gate SCU1_CLK_MACHCLK for MAC0/1/2 on AST2700?
We have a clean v3 rebased on clk-next ready whenever you'd like it
posted.

Thanks,
Mo

