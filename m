Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCAFB606A682
	for <linux-aspeed@archiver.kernel.org>; Tue,  8 Dec 2026 07:03:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=JHNjzgDk
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jk91Q1ftwz2y2B;
	Tue, 08 Dec 2026 18:03:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796713434;
	cv=none; b=Y7NnwSxivAQb5DmlLk4fcJa9FcZbzGsE9jdqDrBLcWBr1PagCtoehAc25eYBIUijef9FwUZvznFjkIWUJ4hYUbQ4f3iJPwLkSmlAZRkbEoxTPL92oPHUmjlZQhIMRmfcwrzm9hCFSZqCPvZkPNSqLkWOjAgFjxDKHbBtnZ6rwXjyU4ye+gjpV2Tzeq29kzggDUVTxF/jRU6Kwyac4SYJ+Uqdod/phqNZ7ZZsgQHLaRtKFPV7p9yz1/RjZv8B1Tdzk02UUHhERUTIBVUYvjfTWR5/VJWnl/t2UN+LESfy23CDMpgOkf4k1bI8KftxL0CNnd2EgZA85koaj7TKigo2bA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796713434; c=relaxed/relaxed;
	bh=iaduYdrun/EGm+MBy8fSy+mF6pzVI+MbFL/p6ha8098=;
	h=From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type; b=P/x9zDx19QPwAUi8yWIVBCXLvmofV8wBZeESakSqBryWlwkjt2XY+z1CtZHVAhpjxHI31GPWQtRHSUplPCY8RBk+53OkcuoLlkhYDAHJ9kPDUKmE+zvu1byuxY8l/wCWYWxUFcGuN4sAWZQA66qyR3AGlYhL1omshZz/oqwHug/zvhJwfwIwWF5W+9ZgvsbwshzdKfNbElbvxgms+UEgjQW+wy81rEZ/EN2v/rn/D/aob0WUt0T1Sy7vzSQelJZFku5u/fXAefDMAHM2+FcO8PmThf2qpMxE73RwzSnWnml3VYvedDJJA3AA19lyZhQ22fqGeQuYiZaMOMLsqIp7vw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au; dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=JHNjzgDk; dkim-atps=neutral; spf=pass (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org) smtp.mailfrom=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=JHNjzgDk;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=codeconstruct.com.au (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org)
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jk91P5JYNz2xqL
	for <linux-aspeed@lists.ozlabs.org>; Tue, 08 Dec 2026 18:03:53 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796713433;
	bh=iaduYdrun/EGm+MBy8fSy+mF6pzVI+MbFL/p6ha8098=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=JHNjzgDkIJax1YThjDoIkw5hdxxuMO05GlNBxAa3rRpEfpEVZxYAkgjA4oJRNLz2c
	 sqGSqnQGiApv1h9LLsmwAjTomor4RxThfYZwJhi3zOTS4lMXmEHU5uG3U/lQUUFEK3
	 EehwnTKhpEr6w1Rm1Ntd3osU/mfnnvoY+HW90tKOaGgB3onZN9SFOYqyYt//ZjDTSi
	 +R8MHNKpiDwoFqGIKIqLDCbhL5qeWe/IiV2mnViUUqVBclwapmwsN1rU0itX08bsQB
	 aV2FVw9K4qtn7ochBkhkBYQ77jAbQeToT/BVxEH1p63MigAPx3B82Xu6vG4kkpioQ/
	 1A9CUw4/7Yp8Q==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 56F056062B;
	Tue,  8 Dec 2026 15:03:48 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, Lee Jones <lee@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Kees Cook <kees@kernel.org>, Andy Shevchenko <andy@kernel.org>, 
 Matthew Wilcox <willy@infradead.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Andy Whitcroft <apw@canonical.com>, Joe Perches <joe@perches.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Dmitry Ilvokhin <d@ilvokhin.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, intel-gfx@lists.freedesktop.org, 
 linux-leds@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-aspeed@lists.ozlabs.org, linux-hardening@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
 linux-doc@vger.kernel.org, Miguel Ojeda <ojeda@kernel.org>
In-Reply-To: <cover.1793027261.git.d@ilvokhin.com>
References: <cover.1793027261.git.d@ilvokhin.com>
Subject: Re: (subset) [PATCH 00/10] treewide: switch to __nonnull_args()
 macro
Message-Id: <179671342830.3873934.8249177906384712025.b4-ty@b4>
Date: Tue, 08 Dec 2026 17:33:48 +1030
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
X-Mailer: b4 0.16.0
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 28 Oct 2026 08:19:39 +0000, Dmitry Ilvokhin wrote:
> Commit 22302af28d3f ("cleanup: Annotate guard constructors with
> nonnull") added the __nonnull_args() macro to wrap the raw compiler
> attribute, keeping the attribute's quirks in one place rather than
> open-coded at every call site.
> 
> This series replaces the remaining open-coded __attribute__((nonnull))
> users with __nonnull_args() to standardize nonnull attribute usage
> across the tree.
> 
> [...]

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>


