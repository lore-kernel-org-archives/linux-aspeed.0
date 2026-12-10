Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E4B606A31A
	for <linux-aspeed@archiver.kernel.org>; Thu, 10 Dec 2026 00:16:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=lWsPOOAB
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlCtQ2bvxz2xwN;
	Thu, 10 Dec 2026 11:16:30 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796861790;
	cv=none; b=WTJN+vTodf1Mc0WQ3nImuYefkfdJEvKGQ8TctOsM3BS1roT940AudQIZLc1mFXMNkhlMZ1eUYj1UJCkoWKpwuJBtZBGMJpe5+V0l7nBv2Wbd6hm4eGlQYAI2BSRnGkqNB5vgTjOEjJP0I89xQmP2AKJ0wAyq1NtIT4+DRmBGxwKds6H9uYSqUZqkiqIzb3vTo60ilKNHuEzJ8isGfh1pqR7jGbyiztLd2SAT3LYDTkAiGWVP2lMwgplzA9c4HtZCG9oWejrt64cToUuxOYlNFaahkXJZY7zHk5N/dXwgcOuASLJjvbLbqWTo42v5Qfwj3XyoozUoDWQeiRHza4kE7g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796861790; c=relaxed/relaxed;
	bh=WdVczElWkIExQPtwPsRs6mxgxVynygF3exje3MqePDs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type; b=FbP32mO235MFYCrxQMIBeHzFuw3sb4FxWefVJLfD8FNquS1P0gf0WFJSulFF3qWSPfauiJtzoADNrEfgCnwz0JMFbJ0ux/5oJeG91HABD7Yh4BTljgMY+ekH+4+A27KmO1NdVEOJiJMBW4RzeyNPwa2+HKKJ7t3o0SBQbBmi2rEwicjRT6JPe5QPKQSU872dRepvUeaOTFqIGoXn7v8eUvuNg+bI+yX5ev26lhaOQ8+HFi1ENrYrN0nZP44PTT5zRwrI9mCFaii9UBPHpsuhosIIQw+ZrE7IPE9iqB4zb3NwC38rdB8RV4NfHNWjhatMX+MnSoZL/nKblt31uEG3Cw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au; dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=lWsPOOAB; dkim-atps=neutral; spf=pass (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org) smtp.mailfrom=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=lWsPOOAB;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=codeconstruct.com.au (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org)
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlCtP5N6Sz2xqv
	for <linux-aspeed@lists.ozlabs.org>; Thu, 10 Dec 2026 11:16:29 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796861789;
	bh=WdVczElWkIExQPtwPsRs6mxgxVynygF3exje3MqePDs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=lWsPOOABcwQMmjE+KvMGUmut1IRUnbj9TFAs73Vqsh3qbGfr6tr13iJweFUNUp9M4
	 83p1hJJlDDBFcyku2qXLP/sLlt2hnXtuOhcIYkM7k7lgHbKU1LkBUfL0/sU9Pe2XzB
	 uuleVaGYDOhyoikPiS6ezkr/f9FrqnIMh8jEvgHE5Itapc3d9kJesYLOuzHxzmmXOV
	 i8XIeT3sImYpgygHusuBBx7vRPwGmCD8df6Ff15s+HT/XnEyZt3foLDgY16xf+byhk
	 HOnp6kj6zXDxtYABxXqNFAGGGVHeKpxrP9yJwoOGM8K4fEOqaVCZ2G3BGpH56fmhnV
	 mzuIokepkIzSw==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id A54336017F;
	Thu, 10 Dec 2026 08:16:28 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, Dirk Chen <dirkchen@amd.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
In-Reply-To: <20260828-anacapa-dts-amc-v1-1-463eb4e6a6a2@amd.com>
References: <20260828-anacapa-dts-amc-v1-1-463eb4e6a6a2@amd.com>
Subject: Re: [PATCH] ARM: dts: aspeed: anacapa: Add MCTP I2C controller
 node
Message-Id: <179686178857.1989849.1676938088511572505.b4-ty@b4>
Date: Thu, 10 Dec 2026 10:46:28 +1030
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

On Fri, 28 Aug 2026 15:35:38 +0800, Dirk Chen wrote:
> The Facebook Anacapa BMC uses I2C5 as an MCTP (Management Component
> Transport Protocol) bus. This patch enables the controller by
> adding the mctp-i2c-controller node under I2C5, with multi-master
> support.

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>


