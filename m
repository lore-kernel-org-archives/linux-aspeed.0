Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B01606A31D
	for <linux-aspeed@archiver.kernel.org>; Mon,  7 Dec 2026 23:36:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=iTszmovp
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjz4z1rGNz2y71;
	Tue, 08 Dec 2026 10:36:19 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796686579;
	cv=none; b=e/DtvguzweozURlyk5zQnvo6WyS7QAQWhTj04PUfPPz5N96daCPzUwhy+qu2lO94C8xoJQUPiwAWlx4XmuupF/AqHrOBaVONhgQfo2SOPCQmvAe4WlmPH6JU/IYuStJ17DfPLJHk5gO6D96vh164bcwEaUWy/WAapMQYLlk5dVWHmyD1uDW2Sz28Eu9Nr7UOu8ttM4gWT7yv+eiy+/yRIJxeWgB4L7AyVvwsfOsnxZr8o7COJuJCXl7cgHuKIFF0mOUOXuMFlJetEUbnqwKDkIUR7vYvzow4XZvV8DfHHABgZUnnGB38IEba/61OKqQIfb+Lv9YB/jzceyLYjrccqA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796686579; c=relaxed/relaxed;
	bh=jpeUG+N236pv4R85CHcm438YIPBFOKZvFS7Sj7usU+g=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=OqPJAyOVxvGlnlMYsP/z4Gwt0ZvjGyLGzU9lCGSczynz7eBT7HtcMqyCDpxums47vrcepH0uWO1h3MIUEmTsYsHwQdoYyfYsAnCs15ICRqmRiY/igBEGKFKYU0QicnLYrH/MVuAUf1yDqgkBem/KHeUWeADa/y4OesfADGSPrJ5JPbOnlotRbdBHQbpXy5j9iDD6h0UiDhTqCOLHNdis8qV7JwyUbMXKfznj53x+pBQH/DvDnYbyyoSTCDwN0q/2Npkr3Uicj3KZNp6RUuxlNRvXKF/QUNOlOv00JsFIg0i8viWNWjR7Vn2FnZ8ErJ9mcuv0x1Qx/TkZAkkYqBOuUA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=roeck-us.net; dkim=pass (2048-bit key; unprotected) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=iTszmovp; dkim-atps=neutral; spf=softfail (client-ip=44.202.169.37; helo=omta038.useast.a.cloudfilter.net; envelope-from=linux@roeck-us.net; receiver=lists.ozlabs.org) smtp.mailfrom=roeck-us.net
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=iTszmovp;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=softfail (domain owner discourages use of this host) smtp.mailfrom=roeck-us.net (client-ip=44.202.169.37; helo=omta038.useast.a.cloudfilter.net; envelope-from=linux@roeck-us.net; receiver=lists.ozlabs.org)
X-Greylist: delayed 339 seconds by postgrey-1.37 at boromir; Tue, 08 Dec 2026 10:36:16 AEDT
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjz4w4pYmz2xSF
	for <linux-aspeed@lists.ozlabs.org>; Tue, 08 Dec 2026 10:36:16 +1100 (AEDT)
Received: from eig-obgw-5002b.ext.cloudfilter.net ([10.0.29.226])
	by cmsmtp with ESMTPS
	id agkcx7HpHV16Iai8kxnv1O; Mon, 07 Dec 2026 23:29:02 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ai8jxtMoS2M28ai8jxNGXn; Mon, 07 Dec 2026 23:29:01 +0000
X-Authority-Analysis: v=2.4 cv=ff+ty1QF c=1 sm=1 tr=0 ts=6b17413d
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10
 a=utsJVfWauTlvaXfUhzYA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=jpeUG+N236pv4R85CHcm438YIPBFOKZvFS7Sj7usU+g=; b=iTszmovphyd51RKMeghuNAPotX
	q6py9bFjPzBxfP28p2mP7Pc8bXvF8lQ+wBbnY3ZvCTJ7Jd6BtxSZPikOtFHh8qy8wu2rGvZVPO/Zj
	9+0mUzezuTYUWgUR7+8ysgDyY7tXb6GCZBGNsktl91CwnH9m0isbfqtdWjTSxvqCuGiSQeJ3emC+8
	CT0Yha7XYFmobIIIWdqH6WO9rVc+KA8RujEFjU3nTHHkqMejyB/Dvx4gLRZx93IrE5Aqllt1IcyrG
	+KGbyPeXGDU9aoLyIQ8/tU96lViq5OAZ7wl43N2n5ZGja1ycDN0TDHGuznsvffBA8AaMC7utNh5cB
	ZMfhRK+g==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:39952 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xai8j-00000000PSM-01Mg;
	Tue, 08 Dec 2026 04:59:01 +0530
Date: Mon, 7 Dec 2026 15:29:00 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Weidong Wang <weidongw@illinois.edu>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>, linux-hwmon@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org
Subject: Re: [PATCH] hwmon: (aspeed-g6-pwm-tach) Clamp duty cycle before
 scaling by clk_rate
Message-ID: <0dcae927-2878-4470-86ff-be40e4ac5dbe@roeck-us.net>
References: <20261206-kbug-l1991-v1-1-ead3dca0b25b@illinois.edu>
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
In-Reply-To: <20261206-kbug-l1991-v1-1-ead3dca0b25b@illinois.edu>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - lists.ozlabs.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xai8j-00000000PSM-01Mg
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:39952
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 49
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfLOZmJu4ny937l8QF6RSDSAZh8/xihxw2/Q+gyNNUvKMMElvBh0rTZdznzyVIwbsS5nrL3ZOnF/Ecp/qDWl5L8dsKyNELV2lPIaSaILXDb57+qVtp7zj
 LSDVjEBtmSYkYyQZzB54wIE3P6yq121YAnKrBWxNF03sKEG6Dth6jNpKrvVj70as3ffUG8INduHbJXzTtEf6wWPH7umQ015QJ5U7H7WcqsjqvVFvvl4DWoer
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 06, 2026 at 07:03:42PM -0600, Weidong Wang wrote:
> From: Weidong Wang <weidongw@illinois.edu>
> 
> aspeed_pwm_apply() limits the period to ULLONG_MAX / clk_rate so that
> the multiplication by clk_rate cannot overflow, but multiplies the
> unclamped duty cycle by clk_rate. For a very long period and duty cycle
> the product wraps and a wrong duty point is programmed instead of 100%.
> 
> Clamp the duty cycle to the limited period before the multiplication.
> 
> Found by a static analysis tool.
> 
> Fixes: 7e1449cd15d1 ("hwmon: (aspeed-g6-pwm-tacho): Support for ASPEED g6 PWM/Fan tach")
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>

Applied.

Thanks,
Guenter

