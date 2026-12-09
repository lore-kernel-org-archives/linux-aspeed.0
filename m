Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B381606A335
	for <linux-aspeed@archiver.kernel.org>; Wed,  9 Dec 2026 01:28:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=m3dh/nw0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkdXR47Rzz2yjV;
	Wed, 09 Dec 2026 12:28:55 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796779735;
	cv=none; b=bO+3CXVHZZrTdSse0WBdrEV7Jp2I9IVeasNvt+AEZYgdcQGgyfrlT8QpfZr0t+CW0YgukImNMOd34+FdcZYUb79Z3Avfz40DJJvvOAulfMdU9Z34kacrfyhixK0KjkkmE43O503PSZcX9Z2Y9yBpWb/Yglp4/3u9bnGQt3v5fK1NZr6F+YNZa45SO5hrc/thNKvgirVotSZRgs74l22HyVb21ok/Xav1PtFF2b9ijRxOwrepDDURhhZS+9GJGe/M5IjKFv9Bxa4U+pt27dZPjNg5HjJo1AEbZk75soOYNDtmrlLMPpriOOe8CDuDEuxuIB92z05UNkbJc3MJFgFpsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796779735; c=relaxed/relaxed;
	bh=zRLjQqktjZ6Kzr1d60QFDsKXxakm02BhbMWd8CvQFXM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type; b=Xj7ehURShSEkxjXT7dJiC5qE3f/b1p9gqkieqdi75X1nKmQKql+yYHsUqS3d3Q/t8tU8VNaWh6RyiFWibcCRRyKRlWjNOcjNf/OSp+ExrQaH680Oz372HqSmh4egKdsd9m7Y6BUVSREE5Dr386u1HjJfcIIZUauOqKh5lWqN+Irun11luM4m6il+8rmlD12aIwlCGfYmflNfTgAg1TKzUZBcFN6GqFg/KazRAve98GCtAtY6PBDd9IwVTVWCxxRti4SBOxVWCYkI6tuTRkmRYxWawBQM7SKMKxcRi/PXzIZ4XrqlqitB842Sh+RWHKNJtF08Inr7bhkDdkJVb9OlsA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au; dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=m3dh/nw0; dkim-atps=neutral; spf=pass (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org) smtp.mailfrom=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=m3dh/nw0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=codeconstruct.com.au (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org)
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkdXQ35l1z2xyj
	for <linux-aspeed@lists.ozlabs.org>; Wed, 09 Dec 2026 12:28:54 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796779732;
	bh=zRLjQqktjZ6Kzr1d60QFDsKXxakm02BhbMWd8CvQFXM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=m3dh/nw05vzawHpjjtDHvbTR8C+6s72pFLTaeIWwuoGbOpjv4Bbgiv8rEJfySFGYR
	 KV+IAGBVFJ7Mm2S/wEi5tNifMtLlXMyCw0PaRh1AtAmdO8hz4fi0CTxFt2dOaQqtc1
	 K/LJPmsnP1HKRUha2PK9zD2ArV0fhmD9KShSH2wUvCbLKmQ7ej/X72tyJRMRxICR4T
	 B7vwR3pp5abBCZGq4Bd3BG6gHkKiF+CSqDv/imqXZSQI1kh4+AO/5r6H4zOxHpqpsT
	 6qunHyqiLJRqCo5Q291yNUzCEgr/uNTJtrvmn5nv3CuEie9FaaaO6HCaqKsrpUAPSV
	 5ItPSuJ4hbm4A==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id E7F1D607C3;
	Wed,  9 Dec 2026 09:28:50 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, Arnd Bergmann <arnd@arndb.de>, 
 Jonathan Cameron <jic23@kernel.org>, Billy Tsai <billy_tsai@aspeedtech.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
 linux-iio@vger.kernel.org
In-Reply-To: <20261021-ast27xx-adc-dts-syscon-v4-1-4fab164f10b4@aspeedtech.com>
References: <20261021-ast27xx-adc-dts-syscon-v4-1-4fab164f10b4@aspeedtech.com>
Subject: Re: [PATCH v4] arm64: dts: aspeed: Add syscon phandle to AST2700
 ADC nodes
Message-Id: <179677973089.481200.2235095180225965931.b4-ty@b4>
Date: Wed, 09 Dec 2026 11:58:50 +1030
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

On Wed, 21 Oct 2026 10:09:39 +0800, Billy Tsai wrote:
> Point the ADC nodes at their own syscon1 so the driver can correctly
> locate the reference-voltage trimming data on AST2700, where syscon0
> and syscon1 share the same device-tree node name and would otherwise
> resolve to the wrong SCU.

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>


