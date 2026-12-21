Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE641606A330
	for <linux-aspeed@archiver.kernel.org>; Mon, 21 Dec 2026 22:50:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=tl7JvimJ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtYQ83R0Yz2yfN;
	Tue, 22 Dec 2026 09:50:56 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::102e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797893456;
	cv=none; b=BFwl02mej6bLc9zJr6FOqbgAnNHikpWItYw42OdLjoTfVmgP8QSD4xWm4/9q8m0ScpR/x6YExXh+gZEgSJ2OII6j8uEKY8/LJVQHaOJQQdWa2eLRjB1fiIVgyQ0plNXRjJYYjA5vyiQTHZegWYjhXWJwqjhiiFIe/kkxXGBtUFzu3XrndcBh7bBU9lmdO1qdSk+l3bQnbkBO3IF6NHiJP1wY5x+aWKfy4X4sJEuK0NtM802+2duYBpmJkkfDrDIQ6Bb461UFicDijzPWEaK35h4CNeV8z0L7AUgE0uSTzjE+Ac0V9dmhm7DnWwjuGWSYuFoxdtt6HX/cFl/8/qDVyw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797893456; c=relaxed/relaxed;
	bh=RSppUETjslzsUal3p3Dqk/+1HIYWAaht7H4dOwg1FVk=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=DuGePWXcaTPZ03+Zt2LrTPrXw7+4OOwL5dhGWGITDahlml/igb+6h+HuJab8ZmvhLFoVV+XWaI1hJXDUY3y8OKh+JMO22mtnpDU3VV7kVBCQB/3/os96c19GYpknzo9/iNniIUmzwcAbT2YGDQ03eL20ERv5ucQhlekkrghWwiG+SZ3TgTrtEJYby6ZLvdQDns8nmk9PYlUBrL33PVS9qzsSjpSOSANzl3yOL/f5jDv34u5MZJ3hChjysn3859oHuuKtGHATLZP0EF/Yw6KK+ANB58I9Pvmu77/qPcGm7aMePgMg68mtnkTsDqs+f4c4N4kLbMdiFVn4afajoDlxfA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=tl7JvimJ; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::102e; helo=mail-pj1-x102e.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=tl7JvimJ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::102e; helo=mail-pj1-x102e.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x102e.google.com (mail-pj1-x102e.google.com [IPv6:2607:f8b0:4864:20::102e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtYQ72cjhz2yf5
	for <linux-aspeed@lists.ozlabs.org>; Tue, 22 Dec 2026 09:50:55 +1100 (AEDT)
Received: by mail-pj1-x102e.google.com with SMTP id 98e67ed59e1d1-3bbb040e424so66448a91.0
        for <linux-aspeed@lists.ozlabs.org>; Mon, 21 Dec 2026 14:50:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797893453; x=1798498253; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RSppUETjslzsUal3p3Dqk/+1HIYWAaht7H4dOwg1FVk=;
        b=tl7JvimJQ/FFj5hV3UYiiIyftiYyf0P+aUC97sT0snr2FQVCRKM2WZmTeuu4PLPSFA
         Ok1hLSnC+dvzZ1r8+rq+RxZwKWbYWzDN907H4XLLW0VhDo/77q3SnEQmgrK6xKaA3ejF
         UzWTmtT1Q0nhQDPl5Dxzv/YpXSZS4seBi8cFbocHry67wWkDpeGuiWfyuJ4hwpBamTZ6
         PUqEQsqFNqEf8EzUhS44eyBNZex2BrW3ePNUp6WxX+SFrsWdpGLY5Ka8iP+63j92s6ut
         gVPhUjGO/7Gfu5VjLQmVRiIsklBQ93IUuScIlPL2eE/3gclDICsZzfYcrbckUX3APTVP
         ukeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797893453; x=1798498253;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RSppUETjslzsUal3p3Dqk/+1HIYWAaht7H4dOwg1FVk=;
        b=x9zsxQtcqfbg0cWsd8/s1IVjYR5HJuwWSlGESRo+naguwClZnY+Ln8RMFC6xAoj37t
         T5KASiRiQnIizTxGru8xXwv4nTLoe8mMcblzeSA3Kgic43fddiQXdL0oKxC9A5gwHVQ2
         q/Y6dU+IA2z0o7WJbJIjS0YGi+WmIWNMuxcB0XPSAiBjrkjkwhHwcuzRwM7HfMdR1HVl
         XNXk6VdzIJ8jVoOhSu/3BV8fLBVBi3p9+I5eo/f+iE3o853WOIz/8d8abeB7alLrOZag
         uJVsjnR2rut62fpFXBkdpw3xnLYR6DRHAFUD+NquNHeSCTLDEM4zkZENnSfR7u3kQeLT
         JPnw==
X-Forwarded-Encrypted: i=1; AL+hErHJW/dDyv9D2wFH9u+1UnE9LE/74Ig0a1ZmGkkxAN0368S3XEcoAMzozWdPu46JnOllHcNUUaFaiOoLpbU=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHU2JPIZwsPaukX6HRLlXytq1i4hyzOM5EYl9PndUFFgR8npxFa
	JBBQMj7SxhZ53eAFJFeTaciFGdxtGhznHUOwTGBILZMv6u3StRRjuaWiE33e1Ulmb4c=
X-Gm-Gg: AZFdTZd+zb+eMbbSBOhWxUNGhBdJj7BAJ8kI/WvbseL2/prXrYnNP3ctTp/4r9Sm1LD
	WxijM4zOhkV3ZTiQNCVvL6TIEUlnIHGM2gLj6ZwrXNukylYcv7LO5JLjxe9bfqhcvywhAjUqGxm
	OU5A/i8r8zzqYti/vE35aVKlUZCmrSu55WG8RC3bD/8mUtJaowem877+/d6p77Q+u+AYaCNIWRd
	lWQnNuxc84nm5bNHoSbEK4ZjPPwPYzC6enI3m0KHSMgsEYljctD4fMVfW+trouRt02eEUumEQXQ
	9XiuT8mBBbuLwd8d+08ys+dJN9nU4PtDVXYvfMYLKQx5+7dsyZj/MrNrgEtuVQRws5k5FKLJTDT
	9dVT/UQqKpXH1pxsYuiAu5OXu77bvLlXi/mbMvm/EVMm6gL7w2ATh8S4+VM2m0LZimejJGI/jFJ
	iacGj84YSTPe6HYKp+64WuWof7sotO6DhN5cpK0llgFBygsM5bX6AdZ16jMQiouhVqc1h7LrXyE
	1s1vF0WZ7y+ebbcPNm7B07mLic5XI8Y4O+woU/lI0aR0UqXQCFbZT+jPCs8D6bPhUHx1C2iUI9t
	YMBcsVHBl7DXH7pGZKXyxMS++koepfXdfySUYz2OkWn8cbDnhTLE5gKRIALXfz7wPIiSzcaRazk
	2PKllSV4MDUHPBR2L4c3OcSfhjeSOcYtomoNgV8QL4HbLPUadeK2uK2SBUCKLmJ36S0SOaA2PUz
	GO6Eo+cmBIOKhhBjRbseP0FsHTxQ==
X-Received: by 2002:a17:90a:da90:b0:3b5:35eb:5ea4 with SMTP id 98e67ed59e1d1-3bbbb8e2bd4mr256300a91.55.1797893452977;
        Mon, 21 Dec 2026 14:50:52 -0800 (PST)
Received: from ?IPV6:2a00:79e1:2e00:d201:edc7:af68:274e:349f? ([2a00:79e1:2e00:d201:edc7:af68:274e:349f])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm9719084a91.17.2026.12.21.14.50.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 14:50:52 -0800 (PST)
Message-ID: <77b9edb7-86f9-4947-a6f1-0bf2918c1e04@wkennington.com>
Date: Mon, 21 Dec 2026 14:50:51 -0800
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
To: Andrew Lunn <andrew@lunn.ch>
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
Content-Language: en-US
From: William A Kennington III <william@wkennington.com>
In-Reply-To: <ce5c4497-1fbf-48db-895a-484b9f5995f7@lunn.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/21/26 4:07 AM, Andrew Lunn wrote:
>> One step ahead of you :) I posted an RFC conversion to phylink (along
>> with locking, page_pool, and 64-bit stats) for net-next here:
>> https://lore.kernel.org/netdev/20261220083900.1-1-william@wkennington.com/
> Cool. I will try to find time to look at this over the next couple of
> weeks. There are some interesting corner cases in the driver with the
> aspeed hardware. What variants have you been able to test it on?
Right now it is tested in the 2600 and 2750. I don't have easy access to 
2400 and 2500 unfortunately, though I might be able to find 2500 in a 
lab somewhere...
> 	Andrew

