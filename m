Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5279606A31D
	for <linux-aspeed@archiver.kernel.org>; Tue, 15 Dec 2026 23:50:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B4943SsO
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpv261Fbtz3cPp;
	Wed, 16 Dec 2026 10:50:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1245"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797378654;
	cv=none; b=G+t5eV9qFqHPSgvXt8YbvCiYuKu/qJe1uJ2s4pJnC4xxUkC2298PbpNjvuYsOmEk/U3/3vBwdKUdCBYfD+g4hSJ2CKTcBi++MNAD3UghjibrQabynAVQidjKrRIjTIKl5CjGppLZbwlQyJ/emeo5KJUIlljI8MuwlS/XkULb6FcJooM4x7BsV88qRr53NUseXZr7zMmZu63bOiuMLBM6XLQ7dFSZihkV9zn1tyG1H1wbqgF5j5MwshoJra/5KelUV/s7ZzsGAMb6kZKwV8s6QF9vkGeuplcWv0RSkdLplGlIABZr4bzOOu2WV+Fi3v8RBO+IlMH77rAy8F6B5R+6mQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797378654; c=relaxed/relaxed;
	bh=bayGcAu5WaLVhCLKdRTE+JWgsVk760Y37+xav8XnGf8=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=oiiDIV0+6W7Vlu8UT1q+eeVjJqadfa/23VY7A16+UvxDsXaYTXuWSsHo0kAKfqcZAN+qxYFHIkmoQWGIyic4baKDNshtqJzIMohO17Gmgx/bUlXnXDMb2KgJ/AjgjE/2rvDNLSRXeEXzRW9gZyw5ox9s2Ci6Oedcs2Ob7W1Z6fRvloekbK9r/13Eh2WEA56h99shRGZIzUTFXX7nTPg1XuERRf+FuyuXmM8rvoI+GbzMXLSj64LbYGHLxpzaX09MBazmqCiWJvZTzJjN3kUzwOTGPIXfH8RDQvZIJf/V7ZW78ahQmYQLYcMoEHdNvxlcDSOfeODxYEE6BaIJ3cloiQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B4943SsO; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1245; helo=mail-dl1-x1245.google.com; envelope-from=3wdihawgkdoqkrhgjxesmuumrk.iusrotad-gyvkkjroyzy.ufrghy.uxm@flex--elbadrym.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--elbadrym.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B4943SsO;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--elbadrym.bounces.google.com (client-ip=2607:f8b0:4864:20::1245; helo=mail-dl1-x1245.google.com; envelope-from=3wdihawgkdoqkrhgjxesmuumrk.iusrotad-gyvkkjroyzy.ufrghy.uxm@flex--elbadrym.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-dl1-x1245.google.com (mail-dl1-x1245.google.com [IPv6:2607:f8b0:4864:20::1245])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpv2451k0z3cPm
	for <linux-aspeed@lists.ozlabs.org>; Wed, 16 Dec 2026 10:50:52 +1100 (AEDT)
Received: by mail-dl1-x1245.google.com with SMTP id a92af1059eb24-1b5fdc87a7eso1495477c88.1
        for <linux-aspeed@lists.ozlabs.org>; Tue, 15 Dec 2026 15:50:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797378650; x=1797983450; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bayGcAu5WaLVhCLKdRTE+JWgsVk760Y37+xav8XnGf8=;
        b=B4943SsOEcJr8jEYoba0RdBeVp0uA7WDKt2y3Uj7mtaoL45q3gb3oXP0dws6WK7PiE
         F7JfxFbqT70KRCbHQFF5//dvWMw4/L7+frugPzKLtceP9czqYEv9Fx87ekr45mEff0/B
         EC34V255heSPQnfNWDvwRAvP2M0mVvqrC3hHG/CQCsQ4vGbFg2Y9xsG+g6wXzf5miOtl
         K8RSvXP3bwLDHXHU7RIrXixBILtIPFf+yOfJv3xV2miXyxf1XxAxnTR0opZG4tx1m9HI
         4TLsoMxAkYHXSFDzCKfw9OvN9r+m73/7aGc0QawOdJwGcqNxp+nKWTGHNTVGqm2tIzni
         qthw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378650; x=1797983450;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bayGcAu5WaLVhCLKdRTE+JWgsVk760Y37+xav8XnGf8=;
        b=Ry9tGyFOLgQFJIjnO8t7A0M93epLZMGV2l5hxPcAG6zxYUY8u5HWQkr5QvBjq/CM1M
         kdBY0gEevoCvbkABFC8bBJB0zNKE+tMnCQyUcKiDmeoeO2Mld7wzWZeQv/30A49+3Mwg
         ILSQ5zH9Ve6rZv3684MTNTNtoaHgFocZBGZyVoM17TuGs9fItzOM50wU1wCQLOXfvL9U
         ETE8wpWFH7NN0YUJvjtexbB90OKzjKJ3X2tIHaUHhEiaT5oGZBDKcDXx2PD+P09+SpTS
         OI7YSVRrafItOlxUjwf1oSYKdoaHrCrD4h0Ax0pdOTj91WPYZ4JUqiGkNqtOXBlkp3Ng
         6cHQ==
X-Forwarded-Encrypted: i=1; AL+hErF1vPjMwneKSQrfAHBwDstKcTtG+EwcN9Ybhi26BJx9j8F+7m57ttzHoN3aoTfsOADMszhzlt4MRytf+HA=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGi/9xpxUbB1Nx6lvz4Y4sU2QPneeo7SQoZInGcVwAlBJ5Rs/Gy
	JggVEtLe1X20dqgglXVHKG8sSIZP0aWjQkRb5x5lOolWrkSU31Uz/fZRdy7WZqiWWnppYnhMaWy
	9/wjVuMz22QmS1w==
X-Received: from dlbdm31.prod.google.com ([2002:a05:7022:6b9f:b0:1b7:761b:f89a])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701a:ccd4:20b0:1b2:42db:8a1d with SMTP id a92af1059eb24-1b8ee5b7f8cmr329695c88.29.1797378649537;
 Tue, 15 Dec 2026 15:50:49 -0800 (PST)
Date: Tue, 15 Dec 2026 23:50:48 GMT
In-Reply-To: <1797374303.series_2_clk_ast2700.v2.elbadrym@google.com>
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
References: <1797372954.series_2_clk_ast2700.00.elbadrym@google.com> <1797374303.series_2_clk_ast2700.v2.elbadrym@google.com>
Message-ID: <1797378648.series_2_clk_ast2700.withdraw.elbadrym@google.com>
Subject: Re: [PATCH v2] clk: aspeed: ast2700: Fix orphaned BCLK and MAC clock
 gate parents
From: Mo Elbadry <elbadrym@google.com>
To: Ryan Chen <ryan_chen@aspeedtech.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Billy Tsai <billy_tsai@aspeedtech.com>, Yongbing Chen <yongbingchen@google.com>, 
	linux-clk@vger.kernel.org, linux-aspeed@lists.ozlabs.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

Please disregard v1 and v2 of this patch; I am withdrawing it. Sorry
for the noise, and for sending v2 so quickly after v1.

Problems I found after sending:

- The changelog says PCIe and MAC drivers see a 0 Hz rate. I could not
  find an in-tree consumer that reads the rate of bclk-gate or the
  mac*clk gates, so that impact statement is not supported and the
  Fixes: tag is not justified as written.
- I have not verified the SCU0_CLK_SEL1[22:20] divider (parent and
  divider table) against the AST2700 datasheet.
- The devm action added in v2 unregisters the bclk divider while its
  non-devm child gate is still registered, so v2 is worse than v1 on
  the unwind path.

I will only resend if I can confirm the register description with
Aspeed and show a real consumer. Ryan, if you can confirm what
SCU0 0x280[22:20] selects on AST2700, that would help.

Thanks,
Mo

