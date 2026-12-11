Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F97F606A695
	for <linux-aspeed@archiver.kernel.org>; Fri, 11 Dec 2026 12:57:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=DSVzp3KG
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jm8jq5g3Jz2yYs;
	Fri, 11 Dec 2026 23:57:19 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796993839;
	cv=none; b=PdtDi1/JAHKrZ0XQP6G58NRvyT0cq42mopUymMsFdp5OaMYlJCFxVhKNNAJe4AgKJc5LkLqsfpenxPOCgm+lxL6kyEWO+iTaR/Rree5P654G3uj7gd+/nlXyNWVM4WC0HzkzlWXDoXS+lCNdkTn4BoTVv1363vqb0HqnCqnPZv3jLEiogiO8zD5DpH9nzvvjTtLonu8lmEwMaDSqhNdAtSnAQRlq9y5x0SqECuWx3StZO3SmauIW1wbqtGMi1GrskmGsENuvvZ/KBCenzyQQwGM3HX1sRKc5aCnv+9vuzpL+448tmHvIupoTik0KhJ/QKzglhJnlPe/oeVZKTWL5vw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796993839; c=relaxed/relaxed;
	bh=ZPasZtmAdPDWEwNBaOmmo0oNxHgWHJNemHlDFW6vGCE=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=ZCUXAU5dkwix4TrZpsaxMwnla2mI6KSBNn6Y1e7d2cP4LhsNtIbf6aqV8ZXsQwUGs/U37xRQadIecgdcv9zE346KWi74zQ9ZyHVoMTvhumEoYUaBq4h3D6yznAoyO+lu3V+La8U49FJJZxPcikyJSM477pwQE8rUXNV8Ue3BC648R01vVVPVlEjbA8Uin0mogQQc0uFdPSLfkepDsyrmsOlNI31Mb96BcGSKA98mBTiIHOzWym925w/khrPQkOQWnIw5dzYVhMu0o7c0YaoiWW/ZVBn9uC5lOMJ37eXcFmwgTujcWLNDGLuaYlwrAO2pxt/Ula8oGQZwy7ZecuBSQQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au; dkim=pass (2048-bit key; unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=DSVzp3KG; dkim-atps=neutral; spf=pass (client-ip=180.181.231.80; helo=abb.hmeau.com; envelope-from=herbert@gondor.apana.org.au; receiver=lists.ozlabs.org) smtp.mailfrom=gondor.apana.org.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=DSVzp3KG;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gondor.apana.org.au (client-ip=180.181.231.80; helo=abb.hmeau.com; envelope-from=herbert@gondor.apana.org.au; receiver=lists.ozlabs.org)
X-Greylist: delayed 1952 seconds by postgrey-1.37 at boromir; Fri, 11 Dec 2026 23:57:19 AEDT
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jm8jq1Vthz2y2f
	for <linux-aspeed@lists.ozlabs.org>; Fri, 11 Dec 2026 23:57:19 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=ZPasZtmAdPDWEwNBaOmmo0oNxHgWHJNemHlDFW6vGCE=; 
	b=DSVzp3KG4jPueqJOU5/pdsEzmunBVX6dAOVLmYkBUJppq3v1xloigQS1NgGTZHl6EOl84vIRr6t
	NqSfHur34i+PzDD4gUSiHJU/J5BKez2kSfwDBLS0mv+RHfY+pPr6lg92FBZ0281kmiuYfRtehalwa
	chglmVB2JMwXooMsepFB4PBGUN2WNOZfPAYmDwvK4A5NAVheHr/HD4xpZhNc1LcUfbUCH1w1if1jy
	NGTbF4yISbqHF8eBEdtPMBBfIyZgrw7nHOOKwd/2s1vWhXfKJ7tQ7IbfCtbGjIWuqWs4PSI8hJetz
	V+WTMib+rYcI2o2PXEnlA2NBrWwZPPcyU9kg==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xbzg1-000000082wA-1xVi;
	Fri, 11 Dec 2026 20:24:42 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 11 Dec 2026 20:24:41 +0800
Date: Fri, 11 Dec 2026 20:24:41 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Pengpeng Hou <hppiscas@163.com>
Cc: Neal Liu <neal_liu@aspeedtech.com>,
	"David S. Miller" <davem@davemloft.net>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	linux-aspeed@lists.ozlabs.org, linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>
Subject: Re: [PATCH] crypto: aspeed - fix debug Kconfig guard in
 aspeed-hace-crypto.c
Message-ID: <axvriaOIG0zhMsew@gondor.apana.org.au>
References: <179635036578.74470.16637355587084242712@163.com>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179635036578.74470.16637355587084242712@163.com>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 10:12:45AM +0800, Pengpeng Hou wrote:
> The Aspeed cipher debug macro tests an option that does not exist. The
> driver-wide CRYPTO_DEV_ASPEED_DEBUG option controls the corresponding
> diagnostics elsewhere in HACE.
> 
> Use that option here too. This changes the diagnostic path, not the
> cipher implementation.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: 62f58b1637b7 ("crypto: aspeed - add HACE crypto driver")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---
> The original patch was prepared with Gemini. Codex assisted with this
> review and revision (Assisted-by: gpt 5).
> Built aspeed-hace-crypto.o on x86-64 with GCC 11.4 and W=1
> (CONFIG_CRYPTO_DEV_ASPEED=m, CONFIG_CRYPTO_DEV_ASPEED_DEBUG=y,
> CONFIG_CRYPTO_DEV_ASPEED_HACE_CRYPTO=y). No runtime or hardware test was
> performed.
> 
>  drivers/crypto/aspeed/aspeed-hace-crypto.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt

