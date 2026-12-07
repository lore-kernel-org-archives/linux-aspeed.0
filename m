Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A503606A321
	for <linux-aspeed@archiver.kernel.org>; Mon,  7 Dec 2026 05:11:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=YuPBOaTD
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjVYz5mJdz2y7r;
	Mon, 07 Dec 2026 16:11:19 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796620279;
	cv=none; b=T55h6jmH9XR4Z+Bxm9TjPFFlxlDcM160c5R1wawQ399QPWzvuEtxZvs5e2/8pBu8id929ZmZqbo6NNHSNRV7Dc7kjxqykOo//RMShBmTkOhv/D89AemaxCvPhOxW3vSB94R6c3dd5RfQBIqHkIR+iJn21qPKrdUoHNOWPgxwh8NAO4mtlo7JYAyU2ONAcG3fbuBpYWRKYHGDgMEm6l+SOZJ+heMiMB5dMUj7gbzIP8a1U1nmgJo/sfvXCMi9xAwQ/ii/ypvaa/9qbnwCh5rSvcU7NbPkPT8/LLhoWDbsF8KshZc6pkduIN4XwTucu6jpvZfAoNhd+oeErBbv/7qhXg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796620279; c=relaxed/relaxed;
	bh=NNI7zkmsbdRB8Xl9l6AbTLAUr2g1NAGlw8xcVm3RbdM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type; b=fZDLi06rCOIpgE3ng479I6sKNUBFHWAG0Crv7bK82r5+CfHBhakU8My3k3V6dSccsliz75mEB9EfU7pmPK7Qsk5xS1yY4j+xrw4/6u0tNGxp7veIAAhB21/vjWruZB8gIyZytx4ParD9L+84X2vDJLmpudkwEO8Z/lYjrHzax62hBZw8hd1UZzJh4/2xrYy/JpHXRaDCSzDcSXcjymbr2LktxuFL8h5OPBZ9/wtT2WD8idhUUjOrH92ZuSsttE0ZFfG3iLYD4s3rvgyJLoKfh5CFkbQLdiijuiSMBhD31+ZQYPBHrD5S3eNorWyhrPTIFLophzVDMK2GkY6aOOKwIw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au; dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=YuPBOaTD; dkim-atps=neutral; spf=pass (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org) smtp.mailfrom=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=YuPBOaTD;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=codeconstruct.com.au (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org)
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjVYy73Gdz2xlh
	for <linux-aspeed@lists.ozlabs.org>; Mon, 07 Dec 2026 16:11:18 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796620277;
	bh=NNI7zkmsbdRB8Xl9l6AbTLAUr2g1NAGlw8xcVm3RbdM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=YuPBOaTD7Yi8jc22b7D+QKV1yFEfZzRq/EFq7HRtrO4lTPJfIAssnf/28GjxWt0DC
	 EJBnyEhxnTR+oBIbuGl7x4kd+IbfL8h4HtPrLVwD/yB3qgkf0N6PKIZV15wRsWeCv9
	 8SaX/YXhOALvglAb3VBAicFuBMK0TYbgC20lupDCnDmuV1VXOWWOMKbBbZpqWbG3b9
	 WbzuLtrWMY2BSBIGU2MEhzxBue3kZpl5Y9SrcKeBzsih1JMyYKYd3vRKuXRCGEvweV
	 z9oJityWjqcNUOrctoENAEO0hoqpDW6AkjCRu/Hwd8+pcLBOfMQJjmWFPHvpC2Qoqr
	 huYZWOTDUWnrg==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id DFAF3611FA;
	Mon,  7 Dec 2026 13:11:15 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, Carl Lee <carl.lee@amd.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
 colin.huang2@amd.com
In-Reply-To: <20261118-arm-dts-aspeed-anacapa-remove-unused-eeprom-v2-1-ba49ad6e1e25@amd.com>
References: <20261118-arm-dts-aspeed-anacapa-remove-unused-eeprom-v2-1-ba49ad6e1e25@amd.com>
Subject: Re: [PATCH v2] ARM: dts: aspeed: anacapa: remove unused EEPROM
Message-Id: <179662027489.3218992.7393155729840827312.b4-ty@b4>
Date: Mon, 07 Dec 2026 15:41:14 +1030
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

On Wed, 18 Nov 2026 14:47:53 +0800, Carl Lee wrote:
> The HPM board ID FRU EEPROM is shared between the BMC and host, but
> is not used by the BMC. Remove it from the BMC device tree to avoid
> unnecessary BMC access to the EEPROM.

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>


