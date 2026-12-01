Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D231D606A31A
	for <linux-aspeed@archiver.kernel.org>; Tue,  1 Dec 2026 02:39:18 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdlTK1cB6z2yCP;
	Tue, 01 Dec 2026 13:39:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a01:4f9:3051:3f93::2"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796092757;
	cv=none; b=HQq35ohtcLjj2+TdruPDuUQ6v5wZnQikcwxBjkX2qQx3KeGDfrmZkanpgRsQ+PBSXq7enngiJniRZzZmSIYAkDf+52HTFiW5r8CWq0AtKqI1KRvbjJ5ET4B81wuS2Fp2R8SFuKVU46nUFMt0gfhKdaUhShaHh5+hjsubk4AHegwtaMgzCqiGWXm9HWvMUhojQkFCryxbbd1X5K6mAyWbDxfYwn9evU73AWyy5CHzs/HG29JmI40eHMl/JAhfRKsMgEi7QXsbYEHF9OFBLwgGo1ssTa+kxbR5MxWfHGHc9LBTBPIwFLBTAVQ+slRDXHaefDz2i1fSGeT6l3pZ/VQpOw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796092757; c=relaxed/relaxed;
	bh=T3op7Tog9qvlmYSJHXnyR5QMPB0GS18TtuJfE1+UgJw=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=WKVtEQ0qV+x1pNlh7wpJKb2mjhKbzKGwMyJ1VCFxsOEGlO7fIa8vjCQvutZ3C1GwsgrlEi6Zm9AJ3DfP3seNXIpplBszd8V0MemWH3ZHjeaPlFH+8hHOpVyTai4nHBnUtL9/DqLjWAQSf3ExEtgrejtVKHWtkj6iUumIqJz28rARsBicAmCY4jEjs1XbAH6QkdO0zRjE7B9ceR5JCHWy6lyMmMdtKjoApCsi3PfS9PkK5akWhd/1so7FTZ+phlY5iA1nEowM7dvrt/g5FjtQM0nzUPhcb53rrGFaulVHfoKcoy0fQS4QonmDF+jgPzUW2NZcodAL0gNwpvv0yOyJjw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=alien8.de; spf=pass (client-ip=2a01:4f9:3051:3f93::2; helo=mail.alien8.de; envelope-from=bp@alien8.de; receiver=lists.ozlabs.org) smtp.mailfrom=alien8.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=alien8.de (client-ip=2a01:4f9:3051:3f93::2; helo=mail.alien8.de; envelope-from=bp@alien8.de; receiver=lists.ozlabs.org)
Received: from mail.alien8.de (mail.alien8.de [IPv6:2a01:4f9:3051:3f93::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdlTH5BNRz2y1W
	for <linux-aspeed@lists.ozlabs.org>; Tue, 01 Dec 2026 13:39:15 +1100 (AEDT)
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id ACC3A40E01E1;
	Tue,  1 Dec 2026 02:39:07 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id IfQ4HqojRNlv; Tue,  1 Dec 2026 02:39:04 +0000 (UTC)
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id DA05240E0140;
	Tue,  1 Dec 2026 02:38:49 +0000 (UTC)
Date: Mon, 30 Nov 2026 18:38:46 -0800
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
Subject: Re: [PATCH v7 01/10] EDAC/aspeed: Stop keeping driver state in
 global variables
Message-ID: <20261201023846.GAaw4zNheOnmaP9Y4T@fat_crate.local>
References: <20261130-edac-v7-0-3aaf6d243f07@aspeedtech.com>
 <20261130-edac-v7-1-3aaf6d243f07@aspeedtech.com>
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
In-Reply-To: <20261130-edac-v7-1-3aaf6d243f07@aspeedtech.com>
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 03:24:28PM +0800, Ryan Chen wrote:
> The register map and the interrupt number are global variables. The
> following changes need to keep more state for the device, such as a
> lock and the chip type, and adding more globals for that is not the
> right way.

Change that commit text to:

"EDAC/aspeed: Add a driver private struct

Collect all driver-specific variables in a private driver structure, like it
is usually done for EDAC drivers."

This is much clearer.

Also, what is "struct aspeed_edac"'s name telling me?

Your struct names should be descriptive and say what they are. For example:

struct driver_priv or so.

And then declarations like:

	struct driver_priv *priv = mci->pvt_info;

make perfect sense.

Same with:

struct aspeed_edac_chip

which appears later.

This is not an "EDAC chip" but an aspeed memory controller chip, AFAICT.
Right?

So "struct aspeed_mc" perhaps?

Naming is sooo important.

And so on.

Other than that, I cannot spot any more nasties.

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

