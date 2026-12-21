Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE5F6606A31A
	for <linux-aspeed@archiver.kernel.org>; Mon, 21 Dec 2026 23:10:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=a2+guTtN
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtYry3RXjz2yl0;
	Tue, 22 Dec 2026 10:10:42 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1334"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797894642;
	cv=none; b=Aod/L7/vgRHoJ3m2/V/eWFdK3DPFTWGLjMuIrX3UlqP/5ZumNxHxMOBTP+bM87MAnokFNI6q7ZWvH85d+QIDhJoXuJGmUH79Htu6SlqGYVb5Ipx8W2zAfD6fwA6vvxe406cFQrZfvHlIZg5ZoyBiecHSx59uCsnHYy6FT6xhJBh9G5n7oVxKJjNP1HojBC0gkUDIKqBo/y+/OjL08B9xSfCth0KL9TprZC4rjE4kLlZuVtsDtzuSIs4eetMR1ITufa546Ffb0r7EWeO0dCbuQdwcqt0+VLo1GHSdS3PDvZNUj9B6uqJ60wR/8G4bflGjLXA6DevuvrwZk6bE/vCyPw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797894642; c=relaxed/relaxed;
	bh=0n5OOAMnZQWdQTp4gzkaxcLUgz1FCdIS0BQ8PXDIH2c=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=T36dwmVyJtbi+lDbU+CZqeb0f73LJHIyo/CNkszGh9QqMnyMOZuFLuWTPoF/3u9A0xj7wdUrFC5t9GVzUtD41PL+y8ckAiVGtD+XxxxAKp73UhFcX/bKck2hcqVfoQjevVe1fz7Vq1vQJNYiRt70DJ9smBWGAzjgGsBr/G/b+JK8YvNSaf5KJHJBoCRe/LPzBdNCUB1kDQ8CZGOsnRJwczOoohcfT9Bef8mbJ9lkb20U6qxx7AqECsj+HIa+F8JZi8oy/u9RCCjpN/5eqy1IvWa8BkbbJYMmvQTm2keP/gc+cYT/IfeskI/Qisphzqt370Bv6ORiVELMO0elS0G9oQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=a2+guTtN; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1334; helo=mail-dy1-x1334.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=a2+guTtN;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::1334; helo=mail-dy1-x1334.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1334.google.com (mail-dy1-x1334.google.com [IPv6:2607:f8b0:4864:20::1334])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtYrx2yqZz2yfN
	for <linux-aspeed@lists.ozlabs.org>; Tue, 22 Dec 2026 10:10:40 +1100 (AEDT)
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-38adbe81e8dso151763eec.1
        for <linux-aspeed@lists.ozlabs.org>; Mon, 21 Dec 2026 15:10:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797894638; x=1798499438; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0n5OOAMnZQWdQTp4gzkaxcLUgz1FCdIS0BQ8PXDIH2c=;
        b=a2+guTtN/uea5iI+02YE+dzUbFjGilz6ngdJO5H3XCpUQ+Up4rR24JA96yLb3kqzMt
         G+qxeQf4dtStMDkUqa9ureUi9Zh53ncXKEaOq0FdaXQFsvA3YY0pBAukka11yUHRJTYs
         KcMRiZhEoAecum3kf9xc2qRAjiMLEBb3EtQ9Ix6YFiQsFYn6326JJcysOM/SQLSl1lhD
         /HeZiGRpGFOGhPfWb2XNmIg1zJbNT7YVcHThTNB01VJtiuoi/8u80efspAov3aFrxJS8
         Avgg90HVJXTU4LgN0slFhQy6K+Ee1mFt9VVUlYdKCcyQqDM5uw4XsDOFOPbSlD/IQWjr
         Mtjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797894638; x=1798499438;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0n5OOAMnZQWdQTp4gzkaxcLUgz1FCdIS0BQ8PXDIH2c=;
        b=HBKS4LUGEh+9LXevWc492/3bIc/OmYx000pPQ63UNbI1CqJ1YmDwNVIkU2vSB7KxzY
         hS7tvf6zzTpi6ZpuwyhgzUCw5lcz+3j7phv8YAlqxzjSZkN+HUy4mIv36eqQKgFu/tQP
         QndbVoQFSWxvZysxEDQ4xozt3KMP7pGb8yogAVSHQOcdBuRGPS6PbeRBWdXvI1HXhHy8
         lcyBVCz9kWkKoWfBGCerlgtPTNAPs+eP5ojIbdJM6cBdNbDPfqpJ+d2IkUxnvXPW710t
         lcgbzNTV4kseuueRLTv83YSBrlSDP1atz2o938hma7ed09yD+3U+IW9zZTwbuQZcNT+N
         H4/g==
X-Forwarded-Encrypted: i=1; AL+hErHCx8YHa0RMj6nt5IHgu94rjCdqYRbcFUANUxPYnUo/3tCqdhsBuUq3DML9k3Pw6ZaJT+54Y13WGm2L5RY=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGsaLXMawZGelEvRieSrhPACeQHSsBQc2MqIGBLpMGG1/5dGDl3
	DgOMSKDzvlkMGvqnG/LqnNaRGkBo537aAS+PInmAxiInGwImYeN3LhwxEDLNNztfNKB+Cw+Pk1t
	DMSZg1/s=
X-Gm-Gg: AZFdTZf7jKreD33xHSseI2z9bRu7Cp2Wi+1bwp7W+JQZ5wtLP4BT2jPzjwdITktDeQj
	2BIz0M0WLrWAkyNUTx9Vb37g+qzVYuM1Cj3ZT/1+IurULWqiLV7Zy432CbCxpQPqOeXr3EyK4ho
	Op9YlYdw7MwduV51R/1LDal6VW6q0JDP3FRE6TX0BEjhji4Xh/MV3rlddv7Xndwav3DfmC84Iag
	9UlSIpiK96cKiGQDYS1jgmK2zhoPAuPtnL/Zkt/JsXFs6MPLjA49sw5c3eyq/Kps8Pgq9Bg+PMv
	itt7b4ydMXyUevRFQgMrbd7aM1p2rikbbvY0RqFRBcUqLtzvo8wDmQV7vgoLJbaxOWRnrWoH+N/
	+1YMbEIaCWhvPa3xiRCdygbsEmFyCg8/4dF8jPoykRdM5u4jkv5U89H9I6CFGKpADgNDL4jjDAz
	DHTwuzHk9gqbliTfz68tXvOCXzafHSzfGfV0xYYAzcBivbJC5B7UNOubWTMdnTC/McV1iKuuLQx
	MXJqal+ZUlEszT28K4HCPreG0F6VP7GwegoTU+HxedbRWZuqiC2+nYjmcB2+48rPBEcaKz594/O
	mZim86nAbIPxSfPp4hAVm2GDRhRduBQ62sBXuDhaQwymox03NljR6IZaLpzQzZo+Xmzk4wITGli
	Z9sB4rQxhfEH/e5VWWzPZ+qOrCiayLORzevm1M+kPfcekSCspYjB1vWTNNokoPCTQDLLHNk8tux
	twVTVPmBC9Bh+0LWhl6zdyvGw+bw==
X-Received: by 2002:a05:7300:2d15:b0:389:a95f:28ed with SMTP id 5a478bee46e88-38b18345f18mr116681eec.11.1797894638237;
        Mon, 21 Dec 2026 15:10:38 -0800 (PST)
Received: from ?IPV6:2a00:79e1:2e00:d201:edc7:af68:274e:349f? ([2a00:79e1:2e00:d201:edc7:af68:274e:349f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99cd3e62sm26854572eec.0.2026.12.21.15.10.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 15:10:37 -0800 (PST)
Message-ID: <4d70450a-03ad-4818-8844-2f9b89330891@wkennington.com>
Date: Mon, 21 Dec 2026 15:10:36 -0800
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
To: Tan Siewert <tan.siewert@9elements.com>, Andrew Lunn <andrew@lunn.ch>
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
 <dba3052f-66d0-45f9-a80d-509a59a64fe4@9elements.com>
Content-Language: en-US
From: William A Kennington III <william@wkennington.com>
In-Reply-To: <dba3052f-66d0-45f9-a80d-509a59a64fe4@9elements.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/21/26 3:01 PM, Tan Siewert wrote:
> On 12/21/26 11:50 PM, William A Kennington III wrote:
>>
>> On 12/21/26 4:07 AM, Andrew Lunn wrote:
>>>> One step ahead of you :) I posted an RFC conversion to phylink (along
>>>> with locking, page_pool, and 64-bit stats) for net-next here:
>>>> https://lore.kernel.org/netdev/20261220083900.1-1- 
>>>> william@wkennington.com/
>>> Cool. I will try to find time to look at this over the next couple of
>>> weeks. There are some interesting corner cases in the driver with the
>>> aspeed hardware. What variants have you been able to test it on?
>> Right now it is tested in the 2600 and 2750. I don't have easy access 
>> to 2400 and 2500 unfortunately, though I might be able to find 2500 
>> in a lab somewhere...
>
> I should have an 2400 board somewhere laying around in my lab (A 2500 
> system is right on my desk).
>
> If you need hardware test assistance let me know!

If you can build and test this fix series and the modernization series 
linked (I'm about to update it again) that would be awesome. Ideally you 
would be able to compile HEAD with these changes for your board.

I think you also need some ncsi fixes I listed that other contributors 
have been working on. They become more exposed / problematic after the 
rewrites.

>
> Tan

