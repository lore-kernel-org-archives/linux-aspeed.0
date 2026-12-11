Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D94B606A31A
	for <linux-aspeed@archiver.kernel.org>; Fri, 11 Dec 2026 00:21:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qRtE6b5S
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlqxz42rlz2yYs;
	Fri, 11 Dec 2026 11:21:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::62a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796948503;
	cv=none; b=Q5GGl6mLafIMvrRE6n9rWWtrwcy7OVf520c2czJLZKwPSa9E/9HE/QPJfL8dmX+5sx8LYuMhZqG/CH/pXR2Ysgi2QG7Hd1cEPdYFJmxWCuiJ1dw5p2RZqg30b+BNiSAQpD4JD9w5M0ULiXtN/FbS0F6IRKZP+73w7DHCvtWCYXhLLDm+eekXcfUSBKTn0YC5BH4buk3hSj1rrz12kU92D3SHo5cq7aDGvH0dkhEdSe2Wn/L+Uu9eLPpFpMONitowlrxc50pNYHs9Gt8Xt6vvC+U/O5ToKJsZJs82bBo00I8KAfygcrqAM5TB8HcjcMFEHJjkRBLq2GpwKuDHnNbOsA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796948503; c=relaxed/relaxed;
	bh=3Bb4C8uqQZ0s5w7sxirLap+C+vNbQ0SoM4rzOThr+No=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=BQ/RRNH7VjnA8dfAtJQGlHt7nkd1QXb1JbL/zXT7eGhaf7KM72Zg1uh7b8Pu8iAZhWhdXHCcbWOFkwmVUz1RvNbe886UZOnObuDSNFXDbutuTxsgrT+dB7gsi66mK1ibE2rQZvk7zSTuxfQAR7wVmywe6I+TX8aV9YbGtCgeGtfY4jh6n+Mgyvwrdzs3544reZ104epnM5rk9AvWS5YvStKv2eo354zAqKNx/xM6RaX86jX4el/XTfA/i+Ot1QiH/9dvh/lbDSBApl2IUzSJUW9VMEl9IQA2t0YTJsur9Fdu8karf3MhonfBESepaVJBsgKcdGxVQvl8otesqftDuw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qRtE6b5S; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::62a; helo=mail-pl1-x62a.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qRtE6b5S;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::62a; helo=mail-pl1-x62a.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x62a.google.com (mail-pl1-x62a.google.com [IPv6:2607:f8b0:4864:20::62a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlqxx23JDz2yVP
	for <linux-aspeed@lists.ozlabs.org>; Fri, 11 Dec 2026 11:21:39 +1100 (AEDT)
Received: by mail-pl1-x62a.google.com with SMTP id d9443c01a7336-2f402a5e13bso2010445ad.0
        for <linux-aspeed@lists.ozlabs.org>; Thu, 10 Dec 2026 16:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796948497; x=1797553297; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Bb4C8uqQZ0s5w7sxirLap+C+vNbQ0SoM4rzOThr+No=;
        b=qRtE6b5SBD1KR4CQY+DJxOWkD0by1XaoIRSCn1paDdj8sS0kbIvQ/GF+Gbtq+s9n0b
         96ENRVg17uto7h7CZ/Uf8JUEzTjz4pdGcSzZfiuXrP6XHJCqaIOaW4YMwVpyiwdzfgAM
         8cyHBXDywAzwv6g+7ACkswBI77tHQ4O9YC9wEgssXrm0oQ0BVFXUCOjREOSwQvBjAyA2
         jOSa9WT8gnagTUPyJ0z4scLAh3p99RJttXrgw5C243d4tbuSDO1FsYycbTT00t47geb0
         DcqoU9WsohPwvoqnr2Yzl5glaM4ihxBd6+sDNj7bLwo7VIgyIj0dxFT6fBLh7PQiiNuI
         vz0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796948497; x=1797553297;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3Bb4C8uqQZ0s5w7sxirLap+C+vNbQ0SoM4rzOThr+No=;
        b=0toUc6C9e+LW1iMdnuuKiz8waHQYySDf+SRD4dzNmdrSx3jEauGLNPXXkNapbqt7z1
         IGK2QYJssNRlEnDD6rjU9MEIU+ZlXnyynz42F3BhlvU91zo8PgKd/xCiLcrq2KTJrdEF
         iS1xy+mGroCiS5k3OS8GrzOcoFj65PFIu5o6eVwFF4GGlnhKOYMSRZD+9HrIh+Zsh3xu
         ZuDuiksxxOYI+KK1SRMlUH/jzQe8qzZEBmfV5apXOs9022fzdfxFUqBubWE4r3UftCmt
         f56PSZ7SmTqIeIMC5BHuBN4sVVJ/+muPOmUQcQHnlzwgh05F0XycT+HAZzoapR5PhHzO
         Kwmw==
X-Forwarded-Encrypted: i=1; AL+hErH2S1iHJJfTk8e8z/TzaWltb2Kw6xmxYW+V/M+36P6N4op0ql4rqJ2OMbOMYHV8kPQT1JerAsEHo+fvL+s=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGGr89ZtXjnEDmStfMlXJo7sy226NYiwFNMDznZ1QkI35KAC5Ug
	cE7wArhFU5mW/mueXRBc8GPtPQMcdWNVEKZJMqaNWbT/rxcMFwxcXERfRetbLEMKz5U=
X-Gm-Gg: AZFdTZccoLrn24ieaC3fEYf80Ojg+bu0jpz7xOWRp4yO5G95ZQMOqC4iVYXrXuTzZCg
	AyFpEkj94oiuNwjZhfG0DNPDb0F0L58hRDY3VqyH7pi/QTNQy1OSE0YGQToy/V90JlJ+Ec8SZM/
	3uPf05yDLwYYzW26duyH7rwTjrDK6mQXEwq+iyFc/ptCvOtWCWgfoMJIT9FkWEYwbJnuQTiAAF3
	F/8hOFSvFteGRypfAeUbJKFJm7ybE08cEkL/CpCwVqvUysjuqZWTgmWHgDkmUQKR10KbKit8k0E
	IMk1Wa69kR0qd5S4NZdAfK4rcnMocYXJvXh+vqAqrC8g5Ki0XxallH421QXOhz91sPhH+86hkCo
	rZ49MUpPAoNVA+3A0eoX9hcGAvGjXhpcbuCiQggRXOsa4NnH7xnw+TOr7z8G97gEOBnQ3QPTseB
	TYKtSFwlZIGIrVaxb2cnA6sQyguPsVZoJMXBxyCuf3/v5LES/m65Dv30JyfyGoCigUUSrkmdNcG
	RM3JIZzphvYsr1x7O7NoankDxlkFYEZWpYEsQuC/Bw4knBZEl+9w7CLy81Gqo45K0ag7ANY4sYx
	F2KcuNY9jh94DUUFS6GGjF5ch6TDC0hs6T3JxdddntoZXJkJIN+fe/Sz6ERKrcpQfiUGsvFjh6R
	kg+5i4ag2NlOhzA==
X-Received: by 2002:a17:90b:4c0a:b0:3b3:ec88:72a6 with SMTP id 98e67ed59e1d1-3b8ba1c6724mr694945a91.3.1796948496844;
        Thu, 10 Dec 2026 16:21:36 -0800 (PST)
Received: from wak.c.googlers.com.com (246.21.127.34.bc.googleusercontent.com. [34.127.21.246])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d8d04d7sm3523245ad.7.2026.12.10.16.21.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:21:36 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Corey Minyard <corey@minyard.net>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openipmi-developer@lists.sourceforge.net,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 5/5] ipmi: kcs_bmc_cdev_ipmi: Refcount state across open files on remove
Date: Fri, 11 Dec 2026 00:21:35 +0000
Message-ID: <20261211002135.154006-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <axlSj8mIi4w2cTBb@mail.minyard.net>
References: <axlSj8mIi4w2cTBb@mail.minyard.net>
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
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 07:07:27AM -0600, Corey Minyard wrote:
> > +			pr_err("channel=%u with too large data : %zu\n",
> > +			       channel, data_len);
>
> This should probably be rate limited.

Will switch that to pr_err_ratelimited() in v2.

