Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3360A606A32F
	for <linux-aspeed@archiver.kernel.org>; Sun, 20 Dec 2026 01:15:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=GXlCl3F2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsNkP3Tgqz3bVW;
	Sun, 20 Dec 2026 12:15:57 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1236"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797729357;
	cv=none; b=jHJUrw8PC6TmLPqhAHyEabK+WfyB2NiB2a8vsUN6isFL1arQC4098V/hxpTR/Qd13XPFaNDc/xZgK1PksmblBHGvRagT2OEV8wK3m58cQxRbE0G14XJCJqKXdm66fbb+YCpHrtu9xc8R+2PFeiGPPeFgJ4ZQQVdq6fKAXtF3F9/6UYXpl/S16D5mLD2H8b2TgMBtxi/ryxjaaC9vipDaVxiKdz3Gue5O9OfWma7qIKQIk42RYT2pJCzEqbpeiU1VNw5xxPCmCUFrgGWD2e7k+GE9hzHHbAGTKEgOyi7XlUJA01UvVoT08cs8tsiR2bSrgAiMoqpRKLXhEVlEUYuLwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797729357; c=relaxed/relaxed;
	bh=Y1WFlALqahlBhXMZimiw5VKdasMpLin9yCptNageYfs=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=SwE4Xn3koMqdW40uELtvz3rs7woaR2msA5gFoYF/W0Z0LhCzYGtxJlmYK4V+ar8JOX+SLc7zciNpBmLhuIn8lGvIyEawWJw2ZUSlox0IolhjN4jl877kOg3kg5hl9+ZEK1VLGetLzjzp+DhvXZ31I/oHdvZ+LKN79SR5DayuIRuG8Ph3ZRTfQT+pZ2YK7vJ5KeQaPkO0t2oZQgaC3MacrtcsMA7tYJ9wvj2ZhvpT3f0/pFC7tSaAUrjfGGoXDIZkr4OWlquonWj3CHzvynjlA6NoubsJNI/6DoPC2Iu/c/vtLlBcQjZCeZZCs7ckhsS9uaqsaBkqFCnyvDdgSh1aaQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=GXlCl3F2; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1236; helo=mail-dl1-x1236.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=GXlCl3F2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::1236; helo=mail-dl1-x1236.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-dl1-x1236.google.com (mail-dl1-x1236.google.com [IPv6:2607:f8b0:4864:20::1236])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jsNkN1ksKz30WX
	for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 12:15:55 +1100 (AEDT)
Received: by mail-dl1-x1236.google.com with SMTP id a92af1059eb24-1b5ffcf1681so4137388c88.1
        for <linux-aspeed@lists.ozlabs.org>; Sat, 19 Dec 2026 17:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797729353; x=1798334153; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y1WFlALqahlBhXMZimiw5VKdasMpLin9yCptNageYfs=;
        b=GXlCl3F2RVDT0eIawqk93V6EoLKajrL03PTwEmR7QQ++D/PW4viCz8K2LQU+4wy7ij
         Zk+y0UoIdL8n8AEC/t5r3dDgv1xqYnxWaxuXc3wvzW8QZOaiua0CpLc3Q3lgKUSRKCx4
         w5fclEQyrIQZ7RZ1gaxbJma2BJVToX0UUYWdDOC//zVPwOaAkRWWsezWpT6YmmtVxwcZ
         E7NQK7AAaQm4s9zafGygnYDOZM4oCs+RtZNbflg8hpITG1O13puK5lKrNB+gVfDpuxvv
         e1idqHsYBCnT7VzdYTgIDccaI69Nppvrk4+6Cb8FhqGeyaR0jNFMDnbxxlLUniufsUKJ
         X+fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797729353; x=1798334153;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y1WFlALqahlBhXMZimiw5VKdasMpLin9yCptNageYfs=;
        b=S5E717DtcmKF9fiSq1NfV5u+nfrnS4EgDJT6TlX/mwSOX+aZRuxyKhp4kocrTw5cN0
         y/ZEPuEgD/s5/MCXoG61h2VregygX7vS29Ol2Q/EtUn2mdc8eJh1F3zbKeHNHY5ywdrd
         uaunqUMWw8U5XKY0u0VmsqUjwj299oYLq6J+QAurQ3b0gOQ6gXIRR8/ohrtoAvxwKhYW
         WE92NsZao1gwZpGLLai+bTgSU70YVcLu6FM66CEGQAFS6UdQ+QxzEk+S+GYFu8NqFyq/
         6mDANSMQKNzTpPQcHNl4/1TqhZdjoFCOMsXMhXjNW0nmcnbr73Gyltr7nPWe64NwoMcE
         Cwyw==
X-Forwarded-Encrypted: i=1; AL+hErHhrqX5Pb6XM1BNHi4e+B58ySapGfu20R2sdVn/kCA1Y3G5S+Z0dAb6hSRMibRehYKZEKvRADMqadqYdYM=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHjtSpE2wkGjiEUg5aotyLBTf0NdAgwc/eM/peStWoom9YnR/M8
	QTPEZJDvTB9aCXO2f5fPy+fx30t9azPl+UHT8HqjHo1pyxxuBzdd59pBFOHjbDX3iNA=
X-Gm-Gg: AZFdTZc3yWtIWNGJ1t7pjTnVfi+SiXOa59/wd8o59MSbgEbSL/uWI4p7DdP8eDq5re2
	/6PbaXS/HeWshBO5PP021QNB3UGgiSk6U9vxzwiS0lMPH3Sr0RxQQyFvLWvdyIh4Kec5sGg2tPx
	32YaZDSGKBhTPvy9zb9oLS8Z7k5uVSx7UbxfwSAAabAbcwlVa8Tp/kI/fmm+hjEsbi9MzrRWMq1
	46r5SKeYqmYx1U7agm2EEWN9W3IyvyEquw6YJrjpCPHCCvxgwNFnyJbyNCdnzMomoRDAlukQMw3
	/z34wlN+GBQMuWKphGpV6/3p42jMBCUWDmn88AfX/1ETInEsHGNkqbUOSkYlfglcm7j1C74kKJG
	Ba/e2LxQodo4T8SJhIQ+MYhl9Ff5EiCe5hC0fpVUglekNHP0dpekqlMT1gk9+/vlq/9jSJ5/id0
	5rsldpPW6WyaMy2LQD3ONIQ5iZ14w64Jj/2dkHe/RA3nN/f6C0qOuytTvNR5Mx3sZEoo3qlGQbu
	6D941nGzgvfExUfAKR0HtqBI6iXCKPju98DjuTGhAcpNK6BAZuxYnxbwC8uM+4gBsD43OS3wtGI
	atv3Mp2n1KLBdZA6GS5sLjp1W/fAQpfu1Rg7i12D71SHjzwUchfa5gkNdccS1g/bhALMVqbJkwl
	7RlH8mMQHKzR+vfDLjWHOqhPHwtTX
X-Received: by 2002:a05:7023:e4e:20b0:1b6:2cac:2268 with SMTP id a92af1059eb24-1c14fa28efcmr3136764c88.19.1797729352960;
        Sat, 19 Dec 2026 17:15:52 -0800 (PST)
Received: from ?IPV6:2600:1700:5ae0:228d:e58:7bff:fe94:34ed? ([2600:1700:5ae0:228d:e58:7bff:fe94:34ed])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm10423208c88.6.2026.12.19.17.15.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 17:15:52 -0800 (PST)
Message-ID: <a74a875d-3467-4781-ae42-031d36a0114e@wkennington.com>
Date: Sat, 19 Dec 2026 17:15:51 -0800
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
Subject: Re: [PATCH net 10/13] net: ftgmac100: Fix rtnl_lock deadlock and
 serialize reset paths
To: Andrew Lunn <andrew@lunn.ch>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>,
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
References: <20261218085656.3904602-1-william@wkennington.com>
 <20261218085656.3904602-11-william@wkennington.com>
 <09351ac9-6c31-43bd-9ff1-17791dc6d130@lunn.ch>
 <20261219070142.2228413-1-william@wkennington.com>
 <f9ddc8c7-5c8f-48b0-9575-4c72a0638a7a@lunn.ch>
Content-Language: en-US
From: "William A. Kennington III" <william@wkennington.com>
In-Reply-To: <f9ddc8c7-5c8f-48b0-9575-4c72a0638a7a@lunn.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/19/26 02:57, Andrew Lunn wrote:
> On Sat, Dec 19, 2026 at 07:01:42AM +0000, William A. Kennington III wrote:
>> On Fri, Dec 18, 2026 at 02:00:59PM +0100, Andrew Lunn wrote:
>>> I don't know this driver too well.
>>>
>>> Why are we in this mess in the first place? Is the driver structured
>>> wrongly? Rather than adding more locks, would it be better to fix the
>>> structure of the driver?
>> Yeah... this definitely is a mess and adding more locks is not helping.
>> Let me do a bigger fixup of this and send it in v2.
> We are about to enter the merge window. Maybe split off the patches
> which are not controversial, and submit them for merging. A big
> rewrite as you suggest is net-next material, so will need to wait for
> the next cycle.


Will do, let me see if I can fix the issues I had while making sashiko 
happy enough to get them landed in a smaller changeset. I'll send some 
larger work as an RFC to net-next now and then I can follow up with the 
final set when the window opens. Feel free to drop comments on those.


William


