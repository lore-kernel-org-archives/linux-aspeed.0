Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13132606A32E
	for <linux-aspeed@archiver.kernel.org>; Thu, 10 Dec 2026 00:34:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=MDv3pUX6
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlDHN5ZqFz2xwN;
	Thu, 10 Dec 2026 11:34:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796862880;
	cv=none; b=ApIa6OCjiIurFRT+82VykpOLieQfJ4g+piIEY8ENX2N1myTsJVDL+0KZ4qaHdvTBcMRTJnIOVh67UN3x85L+O9Zn1NwRdHNbbpQ/ILDOXVwOjDoA01LWUGC6FqKmS5X6aQ1zK5+XqUO9BxlY9aAdOkAvfTTuYTliHabA5cjq3F/EQtd7NZOAhGQ5tRcP8hp9uyVzeIN6NsU4DwkDcqW9qCRuJAAU6nv74hZpuIXGop5oyh6VOwEuqtmQ9G0Grdh6m8D4YcJKFIL+DqbvcBeHvtSqX+5xJ3Xy8/l8BCExhc3ivZE/DKHQlmXyuxLMjgMGG7QWHTsPqS4Yyb37E3o3mg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796862880; c=relaxed/relaxed;
	bh=pR6uL00irN0P/qYViO46HzxVK2aWcEMH9LkAg6jB76Y=;
	h=From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type; b=USqOJGmZ89ieHhKkstWTcPU+6IleIVnOdhVs6clwYIucZ9aVKn7aijnTnrAE8uSo2CG6iKnDHiqS0OaKdyTvcQKEICFk3rzvRol+mdQ5yr1ffwoouriQFVvy+Se1EP9TVn7+tOftba85fsXgE/eHPwH3BlCnzBDUHphNobkxzFdzssZ8yJBZtPSo/sKmUwG6FLEVkVxZpBUWBLwJ4Wt1S+OaEIdlCxEwrafOUrWDQSKXD7x7LlC2fBUz28VxocxG++m1WUPhMwjztg42drX973Aept3rV1BIrxJy2/+1G9hDatehvNAD0Jivf2PnUXF+gabw/2A7exc32iJvpXfXPg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au; dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=MDv3pUX6; dkim-atps=neutral; spf=pass (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org) smtp.mailfrom=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=MDv3pUX6;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=codeconstruct.com.au (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org)
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlDHN0XCxz2xnW
	for <linux-aspeed@lists.ozlabs.org>; Thu, 10 Dec 2026 11:34:39 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796862879;
	bh=pR6uL00irN0P/qYViO46HzxVK2aWcEMH9LkAg6jB76Y=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=MDv3pUX6UsGdevwD7vRwbQKsgbhW4IB3mf9ery5SUZJwFpl3iOzb1wc1PCTG4Egq/
	 WO6y1WItnwWOiRJFay6PnoiGiLRwyMxj90qZDm3XnE+VPhnmHAh7WWmyA3p/xlqCN+
	 g/SDwAWDPKZY9VB5aAZN8tL6EstiyTy+7/lSGaAdYa3QJ84rVVMfJwVUNsG6RNnuAn
	 66yqGKX1qRrV7KSquGwJjzgnoQ5GO1CA9nbJBG0/MxJBumSMZ8AM454671kU6bxJFm
	 0VpEnjkWR2e5AkW1GCpeyXGfMeDGoYXgU2kQrWofHBLQkLbbE3tp8hoMZC3xrAlS11
	 urg0JEl5amYBg==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 391B86017F;
	Thu, 10 Dec 2026 08:34:37 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Jammy Huang <jammy_huang@aspeedtech.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
In-Reply-To: <20260723-upstream_g6_dts_uart-v2-1-4951ae6b4ac4@aspeedtech.com>
References: <20260723-upstream_g6_dts_uart-v2-1-4951ae6b4ac4@aspeedtech.com>
Subject: Re: [PATCH v2] ARM: dts: aspeed: g6: Add missing uart nodes
Message-Id: <179686287718.2075584.716685275384052627.b4-ty@b4>
Date: Thu, 10 Dec 2026 11:04:37 +1030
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

On Thu, 23 Jul 2026 11:48:34 +0800, Jammy Huang wrote:
> Add nodes for uart10/11/12/13.

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>


