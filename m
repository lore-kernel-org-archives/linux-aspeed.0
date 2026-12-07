Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B2C606A321
	for <linux-aspeed@archiver.kernel.org>; Mon,  7 Dec 2026 04:23:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=TWBGSX4e
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjTVV4fcJz2xqt;
	Mon, 07 Dec 2026 15:23:14 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796617394;
	cv=none; b=DPQltp8odhQTTBSQiYq0Em+A/6kjNockYdjb5v9ovo7gHzNsHiADc373t6z0EMxbKaVb9aVbFL/r02DtHM1AKHYqjBn0x1BTm4sMSTnxzyW6BMThUfq+cjdxwi03h4ZzwmBiiTFk1uJm7diXKi2lyhn6bLLztujAjEZbM/jNQwPxYvudJNaybOrivKuqLB7etKS7pAnYseyjvux/48tltmVhij4TgVyrhPQqrM4G1Z1U0MjhwBpbliFrZaIWaL9D3fBiyiTs2Icwvzk1z04odOTxBdfz+41GGnC/Hf2cbKXwlTn8QCMw6SPZCGg29G+BmEWUd+il0Aa6TtIAzbH81w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796617394; c=relaxed/relaxed;
	bh=4undgCqriwwo46Zvz4jX+nAiYI3pV3sA/DHN9Atmh+U=;
	h=From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type; b=RYaT2tOSE0PEM+VGhSuzKYG1bo0LW9zy0SaIAUNFv0Om+p/qskoInhPwfN60N6wti7IRxIrDe7Kfa52gVKwhYKlvwbEAmgcPBue9kjt2npkMJftfWq8AOmMucjIGUcvcjhyC0Q2JdEPVj2qd76YrQhsP8GqutnCplXpgcqwDB2NDjv1f+traM9aM2aT3rPxmMQmM/LL1n7/mQCk0nBm5imZosjgfHoH7ojjLeZ4AoBSTgQ+7srzH3kzzCP7LVvrVtSm1GVmPJYrsTubqdXp94GzzasvJLWIzEAL+Jn6hJ7tgoKi1XBVsHJsr7vhNY/f95D845TpfVYdKIFrK/LLgnA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au; dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=TWBGSX4e; dkim-atps=neutral; spf=pass (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org) smtp.mailfrom=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=TWBGSX4e;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=codeconstruct.com.au (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org)
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjTVV0sPWz2xSN;
	Mon, 07 Dec 2026 15:23:14 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796617393;
	bh=4undgCqriwwo46Zvz4jX+nAiYI3pV3sA/DHN9Atmh+U=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=TWBGSX4eNRQ/1Aac3fn/geJHgzN1MBSONHwtVNvXuG3yPIdeNoMJ9uyYE4qZ/CdU6
	 NoD3Arh8StDZM1f0mgnPRbuhmu2NsPIJVAa/yKxM8H0UFe1aoVbPuBEdWgGMV1+u/8
	 ElR5aMX3bOx1sVcJeN6weEkN4lBEBTbHHm4gfyrqBYtONdIB/hkdkIP50B4rpJOjU8
	 mELnkW3yzoHJ8FF1BZwPEXgqjb/cBq5wQfJkwZAuG4U2dgN0XIUGv//7ltgVq+RjPV
	 HhohB0Nn4rb1ZgJkStGYcGdaMIk1NVprSMt0pqo07oV3BboWJmwwPkKmYmYkC7kcwK
	 1xgolaWQ2j+hQ==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 8810E611FA;
	Mon,  7 Dec 2026 12:23:11 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Joel Stanley <joel@jms.id.au>, Jacky Huang <jackyhuang@nvidia.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, Andrew Lunn <andrew@lunn.ch>, 
 devicetree@vger.kernel.org, linux-aspeed@lists.ozlabs.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 openbmc@lists.ozlabs.org
In-Reply-To: <cover.1795081735.git.jackyhuang@nvidia.com>
References: <cover.1795081735.git.jackyhuang@nvidia.com>
Subject: Re: [PATCH v4 0/2] ARM: dts: aspeed: Add NVIDIA MGX Vera C2 BMC
 support
Message-Id: <179661739145.3140003.16232196206215175150.b4-ty@b4>
Date: Mon, 07 Dec 2026 14:53:11 +1030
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

On Thu, 19 Nov 2026 19:16:39 +0900, Jacky Huang wrote:
> NVIDIA MGX Vera C2 is a dual-socket, air-cooled 2U server reference
> platform based on NVIDIA Vera CPUs. It provides a reference design
> for partners to build and customize Vera-based servers using the
> MGX modular architecture.
> 
> This series adds the board compatible and device tree for the
> platform's AST2600 BMC.
> 
> [...]

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>


