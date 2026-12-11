Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7518606A31A
	for <linux-aspeed@archiver.kernel.org>; Fri, 11 Dec 2026 06:52:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=T3RM6HSU
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jm0ck3XWgz2yVF;
	Fri, 11 Dec 2026 17:52:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a01:4f9:3051:3f93::2"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796971942;
	cv=none; b=jG25/73ERMrQKWz+XiAz4Xo6AKyQBaYpPAQMnrdZkTIm6JkVk187jmcP8upDBTNUOxoMCnRouJLWx94wikvc4/A4Klw12G7DmJmO385rj95ZrPTDXM0yLvvmx0ZRc6rCtblZH3KuGl4u1XixWt4Vmq4y5p+mF/KxlyVxtA6Sk2cyLaqfJEDWyjnKqd0Lcy6o1/+hLzRMV/p7HehNCw8Bo9giVPv7GLHxLxJ+K5t59t88YK5R/E06P2y9m7iSOrNgUYYNwNkp2th4A7hQxVuFmiLSvV3b1c92m3zBEO6UJ5y+XrHlxpXL+8ObYSIOHfaYwxqy12BJ53/lFpZzYMIwdA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796971942; c=relaxed/relaxed;
	bh=DqoCnPUmDWq+1ekrEBjZniLIg8I7D0PjPAkBXBE++Xk=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=RIK/S1jT9tYJaADeHg+NRClU9K+h4TEmzq2FhCz75rFZzCLd8y6iu7F/zLw36h1GueNjucqBXdQBXKAlPkzqneFfI/b3VVpYz28Np9FAIw9BXK2xfeUS68DAcF6Y2Jak0RtrDhl2IP5KKP6rgZCpwHiFHM1g2yVGHOH59FQPgzBXaoZyM/eEewsAcFY2L6rDhw7O5WMQIBKAnMH6CHrBTkit3sXF4gCpICt76cMWfRbK36XK1T4GdHEe1KZpxPbmZIOVGgWpAMGqXvEs8UZLA7UsM+qiwfsCTJyRVtxDH4X5gW97qw2sUWJoP7OA6CQj6tZ/pl6fccO3OHhj6LjIGQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=alien8.de; dkim=pass (4096-bit key; unprotected) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=T3RM6HSU; dkim-atps=neutral; spf=pass (client-ip=2a01:4f9:3051:3f93::2; helo=mail.alien8.de; envelope-from=bp@alien8.de; receiver=lists.ozlabs.org) smtp.mailfrom=alien8.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (4096-bit key; unprotected) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=T3RM6HSU;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=alien8.de (client-ip=2a01:4f9:3051:3f93::2; helo=mail.alien8.de; envelope-from=bp@alien8.de; receiver=lists.ozlabs.org)
Received: from mail.alien8.de (mail.alien8.de [IPv6:2a01:4f9:3051:3f93::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jm0cg4ngBz2y2f
	for <linux-aspeed@lists.ozlabs.org>; Fri, 11 Dec 2026 17:52:18 +1100 (AEDT)
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 1814240E0225;
	Fri, 11 Dec 2026 06:52:13 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id vfHEehf7MqzN; Fri, 11 Dec 2026 06:52:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796971929; bh=DqoCnPUmDWq+1ekrEBjZniLIg8I7D0PjPAkBXBE++Xk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=T3RM6HSUZq6PtUmy6jg0QiqyFfbb2RxEUNkNf8IBt+n/W01ahQFXm3Psr0QdMDI/4
	 jdiBwXdduI4sup30bbWeZPGfLUztebBUHey74Q7XkPJUE5eZZTKYgIV2A6Jp/iNQTS
	 Z0cEidesseZIDljH5gM9Q6SFpTtpjGbEe6YXw8KihdrXBTkmCtKXP+lGqE/URZA/AH
	 ZBXtwWXhSjQ9mCLZ9WUVElzl5LnwxlrguNZc7YkeFeSHUoZ30LAed3xxag7HVDXIhm
	 kUNYgl6wQdLFxRhnuKcWBQVuqLvKpOlrrUqcNFaUuWqIK7h9yJeOOm3BRG/lFNcj6A
	 2t7BaJ4lPZgTcJhRFJ0eyUaz6CRYFqtlTyzNoG6jbO0J53qznDayfYKGsa/PUzFRJ9
	 /zimnay8Mg1q5zvIT5XJ2XqJQEmsH9k5qUaOVXGn9KO+XqgZudHqllZ11IH58FN3Kq
	 9FKXgyG+OS+mur3F9+8LWn06QeEitVW5O4Iu6BVLNxIyVtNxuwqQH8GBsWMagSxNF/
	 meIPmx6CdHlQdziLlf/6jzkfaC0puLDIfnIul+Iz63PTGwQNxaeKIDkxyHa2UaKrre
	 MZ5D+NwyXsXT1TroW2huHQ/kp5G7NEFyBreZqiWzL+MgtomThNS78JhLv6TpMpgR0O
	 /or1MOoqx22+gC/2WlkMgjA8=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id C675540E01D2;
	Fri, 11 Dec 2026 06:51:54 +0000 (UTC)
Date: Thu, 10 Dec 2026 22:51:51 -0800
From: Borislav Petkov <bp@alien8.de>
To: Ryan Chen <ryan_chen@aspeedtech.com>
Cc: Stefan Schaeckeler <sschaeck@cisco.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Tony Luck <tony.luck@intel.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org, linux-edac@vger.kernel.org
Subject: Re: [PATCH v9 09/10] EDAC/aspeed: Add AST2700 support
Message-ID: <20261211065151.GGaxudh9xevJw45GNX@fat_crate.local>
References: <20261211-edac-v9-0-c8fa9101bb42@aspeedtech.com>
 <20261211-edac-v9-9-c8fa9101bb42@aspeedtech.com>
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
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261211-edac-v9-9-c8fa9101bb42@aspeedtech.com>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 11:06:21AM +0800, Ryan Chen wrote:
> Add support for the memory controller in the Aspeed AST2700.
> 
> Unmask only the ECC interrupts and mask everything else, rather than
> trust whatever mask was left set, since the driver doesn't handle the
> other events on that line.
> 
> Signed-off-by: Ryan Chen <ryan_chen@aspeedtech.com>
> ---
> Changes in v9:
> - Report errors through count_errors() and mark the AST2700 as having a
>   single address register.
> - Also clear the interrupt of every error whose counter is non-zero, so
>   that an error counted after the status was read isn't reported twice,
>   as reported by Sashiko.
> - Retest and update the log below.
> 
> Tested on an AST2700 by injecting a correctable error with the memory
> controller's error injection; the failure address is above 4 GiB:
> 
>   # mw 12c00000 1688a8a8; mw 12c00080 31
>   EDAC MC0: 1 CE on mc#0csrow#0channel#0 (csrow:0 channel:0 page:0x406043 offset:0x510 grain:16 syndrome:0x0)
> 
> Each injected error raised one interrupt and was reported once, and
> the interrupt status and error counters read back as zero afterwards.
> ---
>  drivers/edac/aspeed_edac.c | 76 ++++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 76 insertions(+)

Sashiko has a question here:

https://sashiko.dev/#/message/sashiko-outbox-262515%40kernel.org

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

