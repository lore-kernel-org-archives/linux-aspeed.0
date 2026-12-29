Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF547606A683
	for <linux-aspeed@archiver.kernel.org>; Tue, 29 Dec 2026 03:55:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=oxc9BRez
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyzrK2kZHz30Tf;
	Tue, 29 Dec 2026 14:55:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::533"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798516529;
	cv=none; b=Kp80QlvfahYo2a1luJ8QNsDS7JsjekLZz3rqvc1cdtKbzbZlW3Y2lQW+9RD5nlEwMei4Ywwd0keEVomYddSBCA5C61b3EzwcAI8lB573CU1B2s901+ITvckLk9VmV6Oqpe+9oqU3j089DUBOTzoi5amS+P+L21ThNRXku4ZpiOjvwb7BdqqmRalhavjaN1ok4S2HfZmQEAPWNMg7/ZA4kqJsfOOQWF8HQPx3+p2QNjUGTR5p6maFOHcIT8IvRcoQpA7iSbp4NMsQV0KvXYMqTAp2RE/lev7hfrCs0jHtkuRF9V2yqLspZ6zfIulgN/MITxomwT8qB95wvYOPyB1LPg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798516529; c=relaxed/relaxed;
	bh=WL3ZxlgwzQ7LmdQPltJPaQywZwLeFR1YDB8VFps4wmc=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=SDCYX7ugUrFTjGvbAAMb1chnKodwRGI/1g69ebE4FXOpjT/j2nH9Fx8ijLg0w0BFplpOrYboyyw/gqlUPvWN0r7awf9JRMSjBAqKVPUaEvs2xKE6NitPL5EVDzgecOMZXFLwT0UzZ2SoAK7StobOPbdpAmjRaVgnV+mdG227K+aPbIzioJje8RfsBvTKoOTxAAALXSqIkfI5SxuhPCiylN16wvOTYRoAeupQeJGtlbXcmkWxDA/iHPHg7u1W7IPVoeLXp302DwH3MkkEXPxp/DWw2SrnMZQGgZpRvevRWnz5zihQW19mpKtcqUrdjMF7D92xSLV+8MgBms6dYPwi0Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=oxc9BRez; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::533; helo=mail-pg1-x533.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=oxc9BRez;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::533; helo=mail-pg1-x533.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x533.google.com (mail-pg1-x533.google.com [IPv6:2607:f8b0:4864:20::533])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyzrG4mPSz30Ng
	for <linux-aspeed@lists.ozlabs.org>; Tue, 29 Dec 2026 14:55:25 +1100 (AEDT)
Received: by mail-pg1-x533.google.com with SMTP id 41be03b00d2f7-ce1b324c772so3237438a12.2
        for <linux-aspeed@lists.ozlabs.org>; Mon, 28 Dec 2026 19:55:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1798516523; x=1799121323; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WL3ZxlgwzQ7LmdQPltJPaQywZwLeFR1YDB8VFps4wmc=;
        b=oxc9BRezVVRgdZaVbTKNRumsP0tcEwUQo2KsgAcxCCazy3FwJLBSjus4IU0djgTwcM
         T9gwHRpowwWalKK501ZeZASnRgt4KMB7EXeWbgRQfhQ+Z44c1mD7upEN61vez00CkLe9
         XOwbizwPxqBI79BxDAzlFoBH8fkxG2r8mIQLaoyO8UnUT2BRkvJm/Y53CLwaC8LarAz2
         Gu+VoI2UaoTGXD7yinrhzZzi1M02zGJziDJAiWHVP+oVDR4ODZyyegA4tGrL0CBMW2Zh
         rf320+lqLXcXkRq9+9rRdpZ9KTEka6UYVFXzj1MyMSz0pzTAkNu7iCMEaPXBZ7MnRO/U
         GHyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798516523; x=1799121323;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WL3ZxlgwzQ7LmdQPltJPaQywZwLeFR1YDB8VFps4wmc=;
        b=oUEbgYm6qpvxJJCege6aDuVwe2MW0fwi+KRh899Pvh4NA3iL5v62cxFhenwM1vxObE
         dQVdX7XqMco32lZF08HDXJ3RW+x5zlvorWhph7RLSfVKWbddliDhvuchJvjJjunSgreZ
         tWNXYMQPNe0xdL2c0Y+WSbl1cuSjRUM2ULBTIfDjcEEdrbm43A32WwyMUDKAEmWhLo4n
         /jyHSQyxwN2tyRCmC2jN+haLgsT/Ig0WNN9Rn1nruh7FdWE3BKIQ3nHoE5EOEaVdfW0k
         ZHP88HRx91gOHYjlRC8/Thfnus8vWJv64QgIUVthLJzyG2QxSfQ6l4o9+yshUa3iORlV
         RZOw==
X-Forwarded-Encrypted: i=1; AL+hErGlvVqfuQjsKcugipXwLApB3e9tBFXtKN2TgOTYBsZ4mZEKKHqLBvwiutsSlnfwYO0TkGE9Mhnx0AqFsKY=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHivWtBqj4EmyPvuLTBwvo0NjX1wlpsiBkJyYBnD7G4kKKkXzMZ
	nnNF8NyJZeVpgrAPvdQ1JhsCFuxtR6d3bpk4tsKB2q2r1L7xdRR98oEnQkR9f/ZZ4cY=
X-Gm-Gg: AZFdTZdbvIGaTBxwuDuw2hmOCNs6PBZCaOOLvTNX0DlzmadsPfN+ZyxCa0bVb0QRsg9
	2Ckt5XQgXpp5rCXUYw0GbGDXm9CE+dsWoGDHD5gR9vDoerCVrAd69qC8PiAAd3X0+MkXJhccd1y
	1IgryXKOJpGYZObYB66uMwp9qjr6AGaLTa6AUBopTCIffYezgCpmhfjx546ne21x9wVY6aBCaxA
	IxcyZtmVq0v9l71AAdpO4+fRaqEE5mgOFwfImxRze8BhQz/wDq4NWVYbBPdhHPlPeXQ5E0e0A8D
	6YAWnN6eM3YMzHZuaFOBArgci4Gl2yD5sBHzqldsN9YQ68sxkas0X5yW9wwNU1cmgGk3w6lJbhU
	J8fxABqdEL4lIl285p4ghPxZ6hZjD258udzf9AS33IvzhS/6euWrOrUozFJU6Wg3AKPlAV0wlPf
	7llwmBOJJ4Ue0j7EnNwXCyv4gQNJDavd6+FSjnTbQwgin2mPTXkieKbCA5NFweCZ0I8OreMtix5
	v5kIqhPpSfgpxxSSW0rsBc87RT0c2y7KD+DAd43oxjBVXBSKE0gHjRkDSX9C5fHxVS3YzVs6RJJ
	WPc8UyPiMR1rjaV38uUbeD49wZGgujwY/Kk+HoXDgEhG2QRntFu290XabzEYy/1X/bwr35mhEOX
	o0K3w2JQoO9CfgDxrIbzVkpOmyNZwxbT+0HM=
X-Received: by 2002:a05:6a21:8b0a:b0:3e9:27a0:e9bf with SMTP id adf61e73a8af0-430dd0373c7mr20583825637.23.1798516522931;
        Mon, 28 Dec 2026 19:55:22 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce472a28a66sm5626792a12.13.2026.12.28.19.55.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 19:55:22 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-aspeed@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: clock: ast2600: Fix PCIe reset definitions
Date: Tue, 29 Dec 2026 03:55:21 +0000
Message-ID: <20261229035521.2429642-1-william@wkennington.com>
In-Reply-To: <20261224-memorable-numbat-of-drama-f90683@quoll>
References: <20261222205600.1-1-william@wkennington.com> <20261224-memorable-numbat-of-drama-f90683@quoll>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 10:42:36AM +0000, Krzysztof Kozlowski wrote:
> > Fix the bit numbers for ASPEED_RESET_PCIE_DEV_O (20) and
>
> These are not bit numbers but ABI. You need to fix your drivers.

To be clear, because we used the same bits for the DT ABI as we did with
hardware, we now need to do the remapping in the driver because we got
them wrong initially?

Sending this remapping in the clk driver in v2.

This will unfortunately be confusing as the Aspeed SDK kernel [1] uses
the remapped IDs already for these device tree bits.

[1] https://github.com/AspeedTech-BMC/linux/commit/77459a9770ffa45af9106b257bb1938700d6e7f4

> > +#define ASPEED_RESET_PCIE_DEV_OE	21
>
> And where do you update any users of this? If there are no users, that's
> not even a binding.

I believe all of the users are from non-upstreamed SDK code. I know we
use many of those drivers in our downstream tree which is why it's an
issue for me.

Thanks,
William

