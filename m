Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19579606A334
	for <linux-aspeed@archiver.kernel.org>; Wed,  9 Dec 2026 13:07:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=RmaAuWZS
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkx2d58lyz308Q;
	Thu, 10 Dec 2026 00:07:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::232"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796821657;
	cv=none; b=lMvnRpaWQoL26eFKR7NdSfRMgGrSaa3CtDyVax3usY45TocVDRfqx1ZylfFIkOSXBwG4OcJFb68a+kYtyuEfyG8pHbaZ15jh1TzmQpBwPd7sLq+u4pT9JijlxXVt3LIQHAJuCZTVIUIAzwUW1dhZ5rRg2IMQyB0TAa5WkWP/WTR4qNQsQxl8hOHTag0Ro4TIpa6Qj1OdozUsIZ0Pjr+LN6uTyZtRmi84+ZCNTcLUSpo0V0N2G0CFUN4h+puZWXrjWaxbBDIwxdDpENjMAOXjEYZG15aiRA1+AleC3LsOyAxZwBTLHKXB2UP8yowx+PH8+Foy8VQ76w5RbB+WeDcjxA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796821657; c=relaxed/relaxed;
	bh=7DqVj5otsZISfRTbhvi1R7W3tgjCmMfXVFpyPbo+oyo=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=AKllnvHE8wMLMsswFt5jey9xOnxnUmoDrornZjY99mCDMthCcpnmIHB2V3TMGHCP/o8ioxIuH/Ku3wMpBmMqyifcM9GdBfz0EXM9zoSia/Yb7n6Mx+2+UtvhvYFSkGtm49TQ+Ho3Mz6VHB00fhNuGVOR/Pvmlxil88FGkXdnnI3098wmQOMlX/Hu7MlcRWgAKE6lsxFjHlk2lXOX692CnT08hNJen0+FAricuHfQOUehAhtuNhTHUjU3JEwarlnnuPaVKffMx3ouVWQ5ZW2prvZgYs9rLGIwpL5C6Oke8HXvscBrzM1Db8GU1iay2UEADpsuJVTjVOnOh+jAPlCJsA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=minyard.net; dkim=pass (2048-bit key; unprotected) header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=RmaAuWZS; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::232; helo=mail-oi1-x232.google.com; envelope-from=corey@minyard.net; receiver=lists.ozlabs.org) smtp.mailfrom=minyard.net
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=minyard.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=RmaAuWZS;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=minyard.net (client-ip=2607:f8b0:4864:20::232; helo=mail-oi1-x232.google.com; envelope-from=corey@minyard.net; receiver=lists.ozlabs.org)
Received: from mail-oi1-x232.google.com (mail-oi1-x232.google.com [IPv6:2607:f8b0:4864:20::232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkx2c1WL3z2xnh
	for <linux-aspeed@lists.ozlabs.org>; Thu, 10 Dec 2026 00:07:35 +1100 (AEDT)
Received: by mail-oi1-x232.google.com with SMTP id 5614622812f47-4a451915d8aso583567b6e.2
        for <linux-aspeed@lists.ozlabs.org>; Wed, 09 Dec 2026 05:07:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=minyard.net; s=google; t=1796821653; x=1797426453; darn=lists.ozlabs.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7DqVj5otsZISfRTbhvi1R7W3tgjCmMfXVFpyPbo+oyo=;
        b=RmaAuWZSPAHye99AbEHwdbbUzOcXYzXEY+dBfHi4fESyuQIIc7XsZPxP4O4AtBRzaA
         Une/YENjritWOQ3G5njktEkutjiMYF2PlarGEzNXPJ0qyzzf5sZkvy9LH6JWAMn8+iuO
         gnqPtNsxUWTGATgWsHG0dhwTW0sRp8XEROcr+uITmZevlu1PDrGBOEna2OgRwd8Nh8eI
         u2/Dj+Ri9lUBwybPGDdwzAkkMkPn1uE4JY0qR92MzZwHG2qZGDVnRSmYfa7Nm6VXgFIt
         fFuEqo7fgYwv8YsmfKA3F/c+YPUngPRzLvQV2sR1mjxYFPRQhIAH31U1p2SrN+8csIDF
         cPXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821653; x=1797426453;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7DqVj5otsZISfRTbhvi1R7W3tgjCmMfXVFpyPbo+oyo=;
        b=ry3UORcTZE1fVBWVVgQTo0ew2KcJzD+t7N78wOX787DVTt0MtPOak/Pi55y/jaWXn4
         9aMoARR0CKifgCe+PtO/zsz/eENlRWtuBlBW7HbJf4S2RRFB9kYLKDLiYp/fhoF1va+m
         +2/fjRVDeOk90iahfJQu51TGqNqO48CuN/0N+UpLbCWYznRqLSQwO8sbss4YfvzI7nEf
         VkNAhIRWEaWCXSWFsN/kUIXP6YjEcE2fRRb5TcFp0UtCIJ6c9NFARp3P0ik8gKWqvLRW
         Hpyq8MSFIwECsCXYlyL0ar2vOnNgCaPq6xZqjFwFPeAUo14IxUQAd6EyLDQj81Ybid/H
         X6uQ==
X-Forwarded-Encrypted: i=1; AL+hErGNewZPgKdlzM+ma+mO/qcDcY4JfmI20xg6V+OGjkWtiiXa4TvR9gKGCAoyFM5Ifk2bymVFv6+uHHvH1l0=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8g6WzdH7euzOK1zGhFvZpAri3sqNbi4rxep4zwhlTStB+RPnFL
	IZd5Ro7Sy7fXl1RuXwr0+O5A4Y/ZpR0URGfzP2R6LBHFvRZAyDu72dzDJF/zJjlP+Eo=
X-Gm-Gg: AZFdTZd/A807slAzddjJdoqSENAouTZSGsxwuXSBlsFf00lURlU/SQO4YuH9Vud2nEp
	sgSGd3QOtaITA7Vi5+eeBBebaPdgpojOYflX8Cx1adfXB42YkKvIK4QLWK7/rY6T8XOl+0fa27T
	X2EF8KZBdn/5xDFPGeHwydhs1k43OL5dn8CHSMciLb2fSAC45m4jPyxcJ7wH+pWlc5LwSlXEWSG
	pBtI4hCoyxWKzsPS76+UotoU+dotr4GtknjDUfdv0lztWEGBw44gJyD1RJRX2fg10QhInp5+Q6L
	VYThbMRD8trE+yo7M78C/tcUH9Xxq8Dqv/NhEP4Q6woz0nRJY6eJjRyx9aaqTsaUNBxy0GhrO35
	9k+FiUqtoyJg/EkqBvbx0L6jwFP3l8j0l1VRuG9Hkzp906U7J9yFg6FPnvpzgu/wZcofR+6JZY7
	ApT3IIRBPBgZZYkMo0UHeZ6GB05UU0z6sp+eNfGW8KAaLKrc62Idna+rAIlnSQs5MCJMKQIh4Za
	xaypl+w+n8a03OumB1dpflx7Y1E6JsDI7bpp0V6Hf+DqSYGRIMgpsGKnm6SX/Km7UCnrvo3l4CT
	6HwTCN/e7HXXZeFVxpoFzWEZkRWvjNusVoeNRr2Z4KYR9DLJqyxFRUuFPa5qVqtSXHxsLY2UF2b
	LVQBO3IYuEdcF+Sgf5K5559IQ6giSvg9MQHfzItpy6+IwZAlFNu5IPlapwyXp9oXtQUSPLg==
X-Received: by 2002:a05:6808:4f5f:b0:53d:55e9:246e with SMTP id 5614622812f47-57f93f3e89amr2282732b6e.61.1796821652921;
        Wed, 09 Dec 2026 05:07:32 -0800 (PST)
Received: from mail.minyard.net ([2001:470:b8f6:1b:57d3:3838:9e09:fdde])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f95dc185esm1638367b6e.2.2026.12.09.05.07.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:07:32 -0800 (PST)
Date: Wed, 9 Dec 2026 07:07:27 -0600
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
Subject: Re: [PATCH 5/5] ipmi: kcs_bmc_cdev_ipmi: Refcount state across open
 files on remove
Message-ID: <axlSj8mIi4w2cTBb@mail.minyard.net>
Reply-To: corey@minyard.net
References: <cover.1796754196.git.william@wkennington.com>
 <e1c268bcf82e2f12dfa9994609fb1a45c5eda4f5.1796754196.git.william@wkennington.com>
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
In-Reply-To: <e1c268bcf82e2f12dfa9994609fb1a45c5eda4f5.1796754196.git.william@wkennington.com>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 06:24:04PM +0000, William A. Kennington III wrote:
> kcs_bmc_ipmi_remove_device() calls misc_deregister() and immediately
> frees priv and its buffers via devm_kfree(), even if userspace still
> holds an open file descriptor. misc_deregister() does not wait for open
> files, so subsequent read(), write(), poll(), ioctl(), or release()
> calls use freed priv memory and a dangling kcs_bmc_device pointer.
> kcs_bmc_ipmi_release() also calls kcs_bmc_ipmi_force_abort() without
> priv->lock, racing with IRQ handling.
> 
> Move priv, its buffers, and miscdev.name off devres onto a struct kref
> acquired in open() (serialized against misc_deregister() by misc_mtx)
> and released in release(), add_device() error paths, and
> remove_device(). Serialize open(), release(), and remove_device()
> hardware teardown with a dedicated dev_mutex, and gate IRQ event
> processing on priv->active under priv->lock so release() aborts under
> priv->lock and remove_device() clears priv->active and priv->client.dev
> under priv->lock before kcs_bmc_disable_device() releases exclusive
> kcs_bmc->client ownership to peer clients such as kcs_bmc_serio. On
> removal, wake blocked readers and pollers, return -ENODEV from read(),
> write(), and ioctl(), and report EPOLLHUP | EPOLLERR from poll().

On a cursory review I didn't see anything wrong, but this change makes
me a little uncomfortable.  I'll let those who use this code comment,
and I'll do a more in-depth review later if necessary.

One comment inline below.

-corey

> 
> Fixes: d4e7ac68f771 ("ipmi: kcs_bmc: Strip private client data from struct kcs_bmc")
> Signed-off-by: William A. Kennington III <william@wkennington.com>
> ---
>  drivers/char/ipmi/kcs_bmc_cdev_ipmi.c | 157 +++++++++++++++++++++-----
>  1 file changed, 130 insertions(+), 27 deletions(-)
> 
> diff --git a/drivers/char/ipmi/kcs_bmc_cdev_ipmi.c b/drivers/char/ipmi/kcs_bmc_cdev_ipmi.c
> index b303d5929..345c8099a 100644
> --- a/drivers/char/ipmi/kcs_bmc_cdev_ipmi.c
> +++ b/drivers/char/ipmi/kcs_bmc_cdev_ipmi.c
> @@ -345,14 +409,22 @@ static ssize_t kcs_bmc_ipmi_read(struct file *filp, char __user *buf,
>  	}
>  
>  	if (count < data_len) {
> -		pr_err("channel=%u with too large data : %zu\n",
> -			priv->client.dev->channel, data_len);
> +		u32 channel = 0;
>  
>  		spin_lock_irq(&priv->lock);
> -		kcs_bmc_ipmi_force_abort(priv);
> +		if (priv->client.dev) {
> +			channel = priv->client.dev->channel;
> +			kcs_bmc_ipmi_force_abort(priv);
> +			ret = -EOVERFLOW;
> +		} else {
> +			ret = -ENODEV;
> +		}
>  		spin_unlock_irq(&priv->lock);
>  
> -		ret = -EOVERFLOW;
> +		if (ret == -EOVERFLOW)
> +			pr_err("channel=%u with too large data : %zu\n",
> +			       channel, data_len);

This should probably be rate limited.

> +
>  		goto out_unlock;
>  	}
>  

