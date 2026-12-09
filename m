Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D517D606A32D
	for <linux-aspeed@archiver.kernel.org>; Wed,  9 Dec 2026 12:56:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=L+Fnha2m
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkwnP2kMnz308j;
	Wed, 09 Dec 2026 23:56:09 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:4860:4864:20::31"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796820969;
	cv=none; b=C8sg8UqLS4gB8p8SYerILaT4d7Lr3+bHEZYgdFEX5PlqoeAta2+0gNAL/G3sQkNsLMOz6tv7yCwJ1viksnv5MLkJVzcEuIzNMUhmIga439JySIAUzJO2gRVXJtnE6LNW4MiCPUV/YBhua6kUDYFKN8bpIgDkl5zvXSaGB10BrbdLW8L5PXC4R9nPDE/Wm+hqEISlzcciHUh5c24ZKpnrbTuQdx6CCayj1cpstBPqpKp994n0uK/b6N2X5mgYntV8JuG4kDKIXbR0D/atsNLKgOla6Vro4kny+eY538hk3KhCw/AxNvQiyW8BaULlpaopAgTxAX4Brt37JxKq2gCkUg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796820969; c=relaxed/relaxed;
	bh=+jaU65r1GqCUded19RwbUjhlJEoceJP8ozSjrGnZZ9M=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=HA09+/G//Y7vm289YxRsl/K38HrPx4E+p0Imdn4YBsbDe6PQGf63tl3hye9HQ2QVGxdDg+se0QsvRc5irGLGEBjC1E+0Ji8oD7XCCtB3+axjegS/xaG1zudiSrty9mu7PJT5jLVD56ts8oR3Ux0b2b8whvNYZU+Aka01lm95Y7WjkiXUf287kILwagPz38zKF2DltbeWLrz5vlsx0kLBqK4Tbu7G50QLLMkA0jwzAhEwaocdetpVTjTnlm1a45JEbdkHaEJk4VNCfDfWicAo7hi5VeN1QoltLn8IZVUTEIxipD6so0gw53D49J/xMvzmXyxtUHVMewODXNAKMXTouA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=minyard.net; dkim=pass (2048-bit key; unprotected) header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=L+Fnha2m; dkim-atps=neutral; spf=pass (client-ip=2001:4860:4864:20::31; helo=mail-oa1-x31.google.com; envelope-from=corey@minyard.net; receiver=lists.ozlabs.org) smtp.mailfrom=minyard.net
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=minyard.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=L+Fnha2m;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=minyard.net (client-ip=2001:4860:4864:20::31; helo=mail-oa1-x31.google.com; envelope-from=corey@minyard.net; receiver=lists.ozlabs.org)
Received: from mail-oa1-x31.google.com (mail-oa1-x31.google.com [IPv6:2001:4860:4864:20::31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkwnM39y0z2ySC
	for <linux-aspeed@lists.ozlabs.org>; Wed, 09 Dec 2026 23:56:06 +1100 (AEDT)
Received: by mail-oa1-x31.google.com with SMTP id 586e51a60fabf-4bd734cf350so489911fac.1
        for <linux-aspeed@lists.ozlabs.org>; Wed, 09 Dec 2026 04:56:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=minyard.net; s=google; t=1796820962; x=1797425762; darn=lists.ozlabs.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+jaU65r1GqCUded19RwbUjhlJEoceJP8ozSjrGnZZ9M=;
        b=L+Fnha2m0+C9imku2ZCh4K0CtYwtlW/c6YEhj3Ht1ajWB+H2Tj2wogBdmC/wk6v/Lb
         gIdBLrna4zRz3pJI0Ni5culo6QJh3e+agBB+Rjd2pKW4jcgXmaOiXYTYE53rbesLHrI1
         AM5muIi6qJNvz2wEVxm7Oj7vJ2lp55nDHdJm2JxRozTEbKZjXwpNhxgdux/als7AI0Ay
         Zb7QYGoB+M6mT38vsJZfaZo0jHrp2eIL3YwCFnWCttHhFA12U7ED/X1Y1QhWUTxxURE1
         FIgysyG9NE6zT5ZYQ8GN3BtEAaIh3FlL0c5L8SDkp51ZUjLDGsrI83DCVsLRbFbwC0k/
         XvKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820962; x=1797425762;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+jaU65r1GqCUded19RwbUjhlJEoceJP8ozSjrGnZZ9M=;
        b=NZFbKWjH8LHL8z6N+JysyleiYlz3/htsJ2+yYPji3ogqJ2BzZme3r0vHdit45CgL5m
         90V5s9UTvZHeTjmc2oAV+PcCNvacsQkg3zNvMu7ci/mJwIiRtI3ABs74IcgJdx/y6tFc
         t8dH5tzXF1cqtmu69muBNU+GkNZO48YkBRwJNyiiOuR678dgeFCT9UxeWQhLF4R9CGji
         kRFmNBVf9JuC4XlgAAgu/SNAUfR9q1xEb2BQK7RrhJztTgDRfGNeWUq5WpDC/+oZ5xlH
         6cic/IAZZis0MQtBnVqFZ/cAAxFTOM2/U1Jaw0PL5/jTHd1psRVJ9aORV/HjAnjnK0A9
         5mHA==
X-Forwarded-Encrypted: i=1; AL+hErGOgGoOPU4R5qIMrKNrCtVsmN83DzXcNFdzGZ6mIiJepl9j/WGrrULbCl93AtCdmNbJSSU+L5CSNdhqOk0=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFlMQhY5OtT6EMS/lgKxxFbLa2S/kAjCBun3zQd7ruXvSMiHbOX
	4mRiFzbkQy6MStkP/jO3/6n02s62WcyhH/vrRGX7JN7BvtnM8cZnLZiWG92g5NdH5kXa5OQjsRm
	1Ne8MwDU4Rw==
X-Gm-Gg: AZFdTZchY89uyDJc3mwpsF+ZrUJwPOsAsppHbKp09fkSRAOdYZsiTtDIJZUDUttEEeT
	UVgNJ/gZcVNLRafJaY597XJT4f6Yv0hlm4fY/e1c2v23Vo0sJak0ez6Q+VCd/Ylut5V0RUv9EbK
	tH9Sq9jNdcz7ZM1PURXSDEs73sF1KV2RLRRgbq+xHpcZoDpY1hF5VYez4AIgDm0EAEzgi1s2ADi
	jz4iMUKNXD5lavGk9DDjG5joIpDyNBodb50Ue5qYg6yaZ8qa1E4qMY1RI6rHWmnYMuKS2YSLTju
	BB/FDGmcmDSRGO4nCGEDHuO6aboNxsgm4JfN+kvF0SpWJtp2zHuQOynJkmSFOupHOjTpHpd/qDh
	lEhwkbYZrv8dLo/hoxEK9PqO1sk6S+Ibve92QTOQ5Va4KnN/lGK35kmL3gmz7AkCrPmsAIsSMUB
	AwKs295lmJsZGwQi0uOWUIFnkwVIMyh3qkuONm+hJ+lU4KrEMrPDn3JqBk3xsZYrveEwEJxfn5I
	rOBa9sQPTctqRFssxTiBHhEIiXhg9GKwpMuhqdgUpzS/KrOFWDNRemZVSRQa0kXK53uj3mq5sfo
	r9biDV5OItWz/5hlH4N6EJwqxk2u5ql+ilCEfosFj0I023r2xoNsb1/PfwlK63piovwjk54ad/V
	8j691TG1QN/AEV90/1PBRqc0nvrY2MZq1vu/lzSYyXcMSBJyo
X-Received: by 2002:a05:6870:e85:b0:4e3:a4e9:be85 with SMTP id 586e51a60fabf-4f514197ab7mr1596054fac.38.1796820961782;
        Wed, 09 Dec 2026 04:56:01 -0800 (PST)
Received: from mail.minyard.net ([2001:470:b8f6:1b:57d3:3838:9e09:fdde])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c1e1214esm1892040fac.15.2026.12.09.04.55.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:56:00 -0800 (PST)
Date: Wed, 9 Dec 2026 06:55:55 -0600
From: Corey Minyard <corey@minyard.net>
To: "William A. Kennington III" <william@wkennington.com>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>, Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openipmi-developer@lists.sourceforge.net,
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org,
	openbmc@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/5] ipmi: kcs_bmc_npcm7xx: Quiesce hardware fully on
 probe and remove
Message-ID: <axlP2-sQbThun6WQ@mail.minyard.net>
Reply-To: corey@minyard.net
References: <cover.1796754196.git.william@wkennington.com>
 <211cdf480838c074d8a885d14988e6e3e5523a8a.1796754196.git.william@wkennington.com>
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
In-Reply-To: <211cdf480838c074d8a885d14988e6e3e5523a8a.1796754196.git.william@wkennington.com>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 06:24:03PM +0000, William A. Kennington III wrote:
> npcm7xx_kcs_probe() currently requests the shared IRQ before masking
> core IBF/OBE interrupts, leaves the channel enabled if
> kcs_bmc_add_device() fails, and defers shared IRQ release to devres
> after npcm7xx_kcs_remove() returns. In addition, both probe and remove
> only clear IBFIE/OBEIE in KCSnCTL and IRQE/HIRQE in KCSnIE, leaving host
> SMI/SCI enables, HSTA, direct interrupt control latches in KCSnIC,
> KCSnST state flags, and any buffered byte in KCSnDI behind from the
> bootloader or prior binding.
> 
> Add npcm7xx_kcs_hw_quiesce() to mask IBFIE/OBEIE while preserving
> SCIPOL, clear SMIE/SCIE/IRQE before zeroing KCSnIE (per the NPCM
> programming notes for HSMIE/HSCIE), write KCS_IC_SMIPOL directly to
> KCSnIC without RMW because reading SCIB/SMIB/IRQB returns live signal
> levels, place KCSnST into ERROR_STATE with SMS_ATN cleared, and drain a
> pending input byte from KCSnDI when IBF is set. Call it before
> requesting the shared IRQ on probe, and after kcs_bmc_add_device()
> failure or kcs_bmc_remove_device() (before devm_free_irq()) on teardown.
> 
> Fixes: 28651e6c4237 ("ipmi: kcs_bmc: Allow clients to control KCS IRQ state")
> Signed-off-by: William A. Kennington III <william@wkennington.com>
> ---
>  drivers/char/ipmi/kcs_bmc_npcm7xx.c | 72 +++++++++++++++++++++++++----
>  1 file changed, 62 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/char/ipmi/kcs_bmc_npcm7xx.c b/drivers/char/ipmi/kcs_bmc_npcm7xx.c
> index 7f8c8b09f..23f83832e 100644
> --- a/drivers/char/ipmi/kcs_bmc_npcm7xx.c
> +++ b/drivers/char/ipmi/kcs_bmc_npcm7xx.c
> @@ -199,16 +249,19 @@ static int npcm7xx_kcs_probe(struct platform_device *pdev)
>  
>  	platform_set_drvdata(pdev, priv);
>  
> +	npcm7xx_kcs_hw_quiesce(priv);
> +
>  	rc = npcm7xx_kcs_config_irq(kcs_bmc, pdev);
>  	if (rc)
>  		return rc;
>  
> -	npcm7xx_kcs_irq_mask_update(kcs_bmc, (KCS_BMC_EVENT_TYPE_IBF | KCS_BMC_EVENT_TYPE_OBE), 0);
> -	npcm7xx_kcs_enable_channel(kcs_bmc, true);
> +	npcm7xx_kcs_enable_channel(kcs_bmc);
>  
>  	rc = kcs_bmc_add_device(kcs_bmc);
>  	if (rc) {
>  		dev_warn(&pdev->dev, "Failed to register channel %d: %d\n", kcs_bmc->channel, rc);
> +		npcm7xx_kcs_hw_quiesce(priv);
> +		devm_free_irq(&pdev->dev, priv->irq, kcs_bmc);

devm allocated resources are automatically freed if probe fails or on
remove.  So this isn't strictly necessary.

-corey

>  		return rc;
>  	}
>  
> @@ -225,9 +278,8 @@ static void npcm7xx_kcs_remove(struct platform_device *pdev)
>  	struct kcs_bmc_device *kcs_bmc = &priv->kcs_bmc;
>  
>  	kcs_bmc_remove_device(kcs_bmc);
> -
> -	npcm7xx_kcs_enable_channel(kcs_bmc, false);
> -	npcm7xx_kcs_irq_mask_update(kcs_bmc, (KCS_BMC_EVENT_TYPE_IBF | KCS_BMC_EVENT_TYPE_OBE), 0);
> +	npcm7xx_kcs_hw_quiesce(priv);
> +	devm_free_irq(&pdev->dev, priv->irq, kcs_bmc);
>  }
>  
>  static const struct of_device_id npcm_kcs_bmc_match[] = {
> -- 
> 2.56.1.987.g2ec0ab4260-goog
> 

