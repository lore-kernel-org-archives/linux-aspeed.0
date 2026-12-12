Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14BAE606A327
	for <linux-aspeed@archiver.kernel.org>; Sat, 12 Dec 2026 06:52:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=a4KoZCHD
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmcYx3ClXz3bY7;
	Sat, 12 Dec 2026 17:52:05 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797058325;
	cv=none; b=cg20qL3L3/k7KoPqjyNSgJludEEXOuE6HOvX8JmiAIIMNWkBgN7lhlet5yxZBxW3gH29yt8TfIogsqVVsN3IowmjEN5Y0fwcyrklqhqpTQjL6v/bxhnZnNc96CDJ88WVpMSRTlS7Rv2AtucJeHoy5pSAfOK502R2jFpp8IByKG1S9+lbeShVvjv5dwKha5zfxEbDU5ISdtpn5XhNeM7bhcQ5t2MGbsMDJWe69v2kLUmUFKcyK/hvVqVfLxseRPGhgKepTAnET9s6V74tsTgimgd7VaRatQ0wsB+Xgk3VgK2ekrj4biqekkNd1+K1xDBZAvHKkzvWhZRjuhIJGpR6+g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797058325; c=relaxed/relaxed;
	bh=TsGRCRQvKUVSPH9oYMPeJOZUKz4TzQ0tm0YGa7v2keo=;
	h=Message-ID:Subject:From:To:Cc:Date:Content-Type:MIME-Version; b=I4S7u3BPxyAPgwDctWAg9ES2BiDJYZo5iq2Kj4ChqZi0hUFehETAcw2dgI0f/mIIvMKeQ5xdrCIu1EhzXf0u9H66eh596q55N9fgefuXC9/wqPq7d8KxNgvDokq/amHdprkBybhzlxjJGwiiTPIDglQFzJEathgM5YNGfPkjUjHE6JTMGihETdmOY8j4c+2Rd3Wjpof0YmjDo2MdgijlkZ5LBgWSipB/gt9z4AmXCnDxWUjHWfigKeY7FsABsnwW+DCBmh3dC6JQHkMfeZdecJcFd3pNA3t64dwFyFyFof0BNVvIcEIObvwNQ+ZfqDNJAnVChdCdB+sd/oTl8FYtHg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au; dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=a4KoZCHD; dkim-atps=neutral; spf=pass (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org) smtp.mailfrom=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=a4KoZCHD;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=codeconstruct.com.au (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org)
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmcYw5KW9z30WF
	for <linux-aspeed@lists.ozlabs.org>; Sat, 12 Dec 2026 17:52:04 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1797058324;
	bh=TsGRCRQvKUVSPH9oYMPeJOZUKz4TzQ0tm0YGa7v2keo=;
	h=Subject:From:To:Cc:Date;
	b=a4KoZCHDDekjUMqkTIrqlVBRqUJIi1vcNgGAPoghosDMWY4AZ/fd4idIJveG4EooV
	 Aunp4elIMS0LTgVA/mixAyWvrGQ82zFvEdcN7qZIRzu2WiVHc7bplH9+sTuWAsPOo3
	 i8y83xaDIuvmTHzE2wu2qGxobrJmaHzhAcfelkEr3I1x9Lc3xHEMET3na2faEUdTlt
	 3UHDFbo0aOPwXCeA/SaEBXJFBqyCBrPXPspid1hC/6PAS+LypIqLijzHFYKH1/YOWv
	 KqPp98dz6u3lxO9GTVsb1rq1+X1YFKlAcrRtJgNwAmvksAsGBmEtyveD7rA4MvhIGs
	 /qGrwpwPR56zw==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id CD1B860866;
	Sat, 12 Dec 2026 14:52:03 +0800 (AWST)
Message-ID: <08cf881529c9edc4797efac85cc5f627b7894ef1.camel@codeconstruct.com.au>
Subject: [GIT PULL] aspeed: First batch of driver changes for v7.5
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: soc <soc@lists.linux.dev>
Cc: linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, Joel Stanley <joel@jms.id.au>
Date: Sat, 12 Dec 2026 17:22:03 +1030
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello SoC maintainers,

A small one this time for the ASPEED SoC drivers.

Please pull.

Andrew

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4=
:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/bmc/linux.git tags/aspeed=
-7.5-drivers-0

for you to fetch changes up to d44af30861244de025488fc7f56f54b6006caffd:

  soc: aspeed: lpc-snoop: Switch to __nonnull_args() macro (2026-12-08 17:2=
1:12 +1030)

----------------------------------------------------------------
aspeed: First batch of driver changes for v7.5

Just the one tidy-up, adopting the __nonnull_args() macro in the
lpc-snoop driver.

----------------------------------------------------------------
Dmitry Ilvokhin (1):
      soc: aspeed: lpc-snoop: Switch to __nonnull_args() macro

 drivers/soc/aspeed/aspeed-lpc-snoop.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

