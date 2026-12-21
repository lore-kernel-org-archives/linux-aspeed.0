Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1993606A33B
	for <linux-aspeed@archiver.kernel.org>; Mon, 21 Dec 2026 23:01:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=Fda/Tx5o
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtYdx2fX0z2yfN;
	Tue, 22 Dec 2026 10:01:09 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::334"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797894069;
	cv=none; b=A3RVyMkpQ4cz3bXeVrs2UlbiLXgpk7sFXdm3olkO/AG6BeFyX9DS+ML+41EygnNJDHxppMJDEjLSyp6bvEi67ySbCu4GRh+mPLOSYZOjCxki+GEBxioOI4SkIbGUJcDjStypEAvMs6wXB4EDu56fXvis9sDa1U8DIAxjHDggFjd1RjuqHEObJbqyQ98VfXiGng8EQufbp4nS6Q3CLcQd+tn0o3leFi7EsYeXImiz98EqIvVc3UtH/LY1COhG+BJq6gQYdqhJ6BHdWxUHy5b4RYQWaB45Tj9JcoUDkC8do3aophHxVqXjrKHTzGy4ZPxchUbCzRdEYR4AxeVKJPGh9w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797894069; c=relaxed/relaxed;
	bh=6355OZu9EYmhieTs5TX7s7Yurk9BDA+1R+16aTA+kz8=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=cwNiBBOoANymNgzdX5D3TayILM0FVMuywaYUBnXNJ2U6WeJf6Z+eArlKgYfwceR/VV6NNjZSjHJ6qVN8EdfA9FdVRQaPB5FLvodj9STfu7J5y0X412/ZyksdhqaL1XnK0FzukxhUPd0xlR98jUBHXpuYZUxzQ8R6dFH+mK7eGOEKMx/BXoCN5Uv6s4eQXn6qBb2uvvan5lto+3QO26FvgokB1BIucK+vUhhuxC1nSUp1oeqrbNNH+AETisPHzYVMaXbsV0zOpVBlhP0pa9xSXUBJ56EsH+eBqppzPT29jnWKXq9BLHgCbYYe1AOd/20C6AW3PqRR/qrBRctLl7zXaw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com; dkim=pass (2048-bit key; secure) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=Fda/Tx5o; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com; envelope-from=tan.siewert@9elements.com; receiver=lists.ozlabs.org) smtp.mailfrom=9elements.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=Fda/Tx5o;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=9elements.com (client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com; envelope-from=tan.siewert@9elements.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com [IPv6:2a00:1450:4864:20::334])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtYdv6NGqz2yf5
	for <linux-aspeed@lists.ozlabs.org>; Tue, 22 Dec 2026 10:01:07 +1100 (AEDT)
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so2128165e9.1
        for <linux-aspeed@lists.ozlabs.org>; Mon, 21 Dec 2026 15:01:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797894064; x=1798498864; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6355OZu9EYmhieTs5TX7s7Yurk9BDA+1R+16aTA+kz8=;
        b=Fda/Tx5oKifUv+0uiRUaM3VQzwztSunMZRfJzrUkeOjllg86MKkh7ezdGQHhrnaO43
         FdrGg3vizseTb3Z1Ptb1YIPOtSUH3B06P+ihyfliz7JsHj+ehNTQ9Md5d4P1LL1e2RPm
         Innh9LQ1zhCe9kAK+/uDHsLuk8rtpiGPyE1v/LN9yRaAv+GyqMa/ZuLy2JB4Y+NpnI1v
         2AfHyYZMrg+Mc2cr6y8UbymRsxPGqkkeRO6ytnju+cWtcHPGostAcWxjsMlthK6JUjr0
         YGOb6x6blm8soocS4XNDGz6FS+BM/3KP45LH4aXF8FolBXuSMVqXtc6DxmKL+6z3XXc1
         MYaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797894064; x=1798498864;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6355OZu9EYmhieTs5TX7s7Yurk9BDA+1R+16aTA+kz8=;
        b=TtS4qqdvNg0OkQJkDKOQWL24yViX+i1woA6UaxtvJ3VFGxzeWXSDElFbXPao0ioE5G
         sOy54DJjnSDRrGLjlUi9YxQp2KM3rS6d7cOYA62iEOEBXwlBfT9ws3U5bnbw7ZF84vwW
         f5KdTaJtn+rT1/n6rVQ7UJNVSgIt0yjdSelXXjE1OKRyx1Qs8yd+LC82m2Y77cTI2Joj
         opmak3jGSneAT2XpWCIP4FBXmUcAs+4WmNRFpqTyl3WPgvxBqbuwmRKEkaC6w+MkC1K7
         eD7K3Ttzaha19ftEkuEo+JEzYlrw7Eks2mX0lfIG6zzkph5xBSqjXNSFShgqCzziU5ln
         dwBg==
X-Forwarded-Encrypted: i=1; AL+hErHgGcjMfAT46yD+q+64hUj6trcLuLJOPMQ/XaDin4j/kh9AFO0tyWARCk/LMORbA4GqdzsF1wfQcm3SwCg=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGlbTPO810aQEqmASx9C8OUf8PSAXuMqIL+COhcQn8rzacEjl53
	vFTSRO9v1CYd1BMtPaQzJrku0v9+6EUihbshTcmcT3+J/QddSDo53agJR4p2A5wlhaA=
X-Gm-Gg: AZFdTZdG5VZ6n9X3X1nn4APHCH1nWEpRkMYTOCuDmb8UDOPg3/9XIfSn2OsfofPQNqA
	f6ThVz9U82qO0Uecx2br7lMqG96Ip6IhiC3LeLWhhpnvv/cP8w2vPuexKlcjAlSebe4SL14mSsE
	bwnIxb96Ukl5YRH9eP0dSiQbdFHaQ6kwB2PnufYctvrOqCDs9W8wR5R0oWNp7uSTvHiu5jGj61D
	NdWEtV2+eJbsYzJI1xYQZ5uETmhd8a9zA4W8H64UcxR+YMwdUba4yQ7QlE8O7ssXAQZF8IFOZYY
	7XhHipL9SL4gUhuRBnELaq3MqnzCmtsiOFUspo9+psZLvsjbnuvzQfzs6lATY93N28PKdQiguLv
	H5c/9MRqeb3DrAqCUQc9YO2dT/Z1tSkymOgETAAoUy1buLg3tGeE88Ft45XrN+dYUJVQGDzgKi+
	usxoNo3crgtz+vyOLEZOtT+flSuDbJMSkmp9jutCb7X9TLsveBp8JA0iZDRCDjnuQ+B99x1ZXpv
	qBfZ4oOctEv306ug6eKfqmA5I9zovXSE8LXDlWX/HeJE+9wmg03ocBrXmerbP5qqIHygVpd8HQn
	1YdbyNjOMoV6WBLww8Ry9DTAxZF8jcLUJsHH6W2oxUI5zOtXk8tSQBKNW4LbQUcxj2weeSv2muo
	/BusTP1FBXeC8b8BBulL4yvlgUpQL
X-Received: by 2002:a05:600d:11:b0:4bd:8192:6e4c with SMTP id 5b1f17b1804b1-4bdcf8976abmr3056175e9.13.1797894063562;
        Mon, 21 Dec 2026 15:01:03 -0800 (PST)
Received: from ?IPV6:2a01:599:840:8f3d:afac:ae99:bc64:4585? ([2a01:599:840:8f3d:afac:ae99:bc64:4585])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm291981835e9.2.2026.12.21.15.01.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 15:01:03 -0800 (PST)
Message-ID: <dba3052f-66d0-45f9-a80d-509a59a64fe4@9elements.com>
Date: Tue, 22 Dec 2026 00:01:01 +0100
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
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: ftgmac100: Use phy_get_pause() to resolve
 negotiated pause
To: William A Kennington III <william@wkennington.com>,
 Andrew Lunn <andrew@lunn.ch>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>,
 Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai
 <billy_tsai@aspeedtech.com>, Jacky Chou <jacky_chou@aspeedtech.com>,
 Benjamin Herrenschmidt <benh@kernel.crashing.org>,
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
References: <20261220104733.891104-1-william@wkennington.com>
 <0355be12-dbe8-4e98-ba5e-60222a4f92f7@lunn.ch>
 <20261220211440.2427036-1-william@wkennington.com>
 <ce5c4497-1fbf-48db-895a-484b9f5995f7@lunn.ch>
 <77b9edb7-86f9-4947-a6f1-0bf2918c1e04@wkennington.com>
Content-Language: en-US
From: Tan Siewert <tan.siewert@9elements.com>
In-Reply-To: <77b9edb7-86f9-4947-a6f1-0bf2918c1e04@wkennington.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/21/26 11:50 PM, William A Kennington III wrote:
> 
> On 12/21/26 4:07 AM, Andrew Lunn wrote:
>>> One step ahead of you :) I posted an RFC conversion to phylink (along
>>> with locking, page_pool, and 64-bit stats) for net-next here:
>>> https://lore.kernel.org/netdev/20261220083900.1-1- 
>>> william@wkennington.com/
>> Cool. I will try to find time to look at this over the next couple of
>> weeks. There are some interesting corner cases in the driver with the
>> aspeed hardware. What variants have you been able to test it on?
> Right now it is tested in the 2600 and 2750. I don't have easy access to 
> 2400 and 2500 unfortunately, though I might be able to find 2500 in a 
> lab somewhere...

I should have an 2400 board somewhere laying around in my lab (A 2500 
system is right on my desk).

If you need hardware test assistance let me know!

Tan

