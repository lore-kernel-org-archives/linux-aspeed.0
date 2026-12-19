Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B35A606A32F
	for <linux-aspeed@archiver.kernel.org>; Sun, 20 Dec 2026 00:31:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=E8fOQ1TP
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsMlJ2F1wz3bSn;
	Sun, 20 Dec 2026 11:31:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::632"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797663710;
	cv=none; b=g/3OcB047Qa5fm1lyWtwKjiKVIrmnQHo6IHexuYQ/rmFqeropnjL1ZXdxh1GfcuJXegs2FhGE0BQg8SxA6s0Ihs9omNmscPsdCULrJf7yunIjNxRZzUrp6azvCOpzDoZYcXbma8LmCkJAUsP5Zxnxia+gJ1Rqz3OYyIQMDXwuscVzvFrDaFgZJPDV1Wy0wgL4WSea4sSB37R3OfYP+KbAay/puUFwjvI6IW6TLjNWClJMkdb2z1cr+Lj62N6TlPG0gWD47c0IZNtoNmuiLYbcA8iThFVRm0jExOgMpjKvEPY6u4Q4lJx4qw6BaSdIfcpi5ofWm4EPn4qcj+g0YZLCg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797663710; c=relaxed/relaxed;
	bh=MVnOLOM9MtrCclYXogFhVdOfBP8wny5LpEKBIcxhWUo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=QY+6S7Scx07GH3sTEkoIL9qGcuV3Ki1nVaOmPcYHqbCS2bAizYFsGzC2V6I1mg//CNGOdP71kGwkSIqTIMvBXIeyDTFZVTcLINe48QoqWWS7GuFqpl9XeuJE5iv3TQq4EbqkCE8cJcrWLaJjvvonC4Kbw4daueKDK0z/iUr7nhMK7HxINnp1omPTGwOnTBxl+9vuXZZ8atTB5/eHzcfOBNgozb1Zz2I/XaWewtT6dVLNSPAOFK9PSOCHcSe7zfYB5XdAbUzwGnIutvldn7kOWnO/+uMcIdQKtD8nxTLDoGUJQWQof6UCcmUlcquLzWdjtMjTUJQ2lYL/Kx0fo9YShQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=E8fOQ1TP; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::632; helo=mail-pl1-x632.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=E8fOQ1TP;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::632; helo=mail-pl1-x632.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x632.google.com (mail-pl1-x632.google.com [IPv6:2607:f8b0:4864:20::632])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrwRx2Jlwz2y2f
	for <linux-aspeed@lists.ozlabs.org>; Sat, 19 Dec 2026 18:01:48 +1100 (AEDT)
Received: by mail-pl1-x632.google.com with SMTP id d9443c01a7336-2f47a86637fso14959785ad.1
        for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 23:01:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663706; x=1798268506; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MVnOLOM9MtrCclYXogFhVdOfBP8wny5LpEKBIcxhWUo=;
        b=E8fOQ1TPu/yEcXchjJvwM9cDE/Jyqs/HuEV//P9B1tiNFZARH5kV5W0CCRvv0HYN88
         XMjEoekiHiWyzbqZfKyzy/+wa7xgxJuodKBMlNskUCA9rn1CAAJdylv/poLVOlIVn2p4
         eBsNWavU8O7FfkNTDLrEksW/tvu8oBZ4ndBa8+wDPnIocD+I+TbznSAMZ2Q+WkQGHV/0
         phHbiOZqCNrcQfVibVJ0dF4HnaQTh7r3fRNe1ZDKt1fJYK7iIWSU3krlvQdBTLIFd0Wp
         1MeHedzqA2bveWC/j+8BAx4w5R/DrSVlYHA93sXKatAPG7gn23BI+OuqBQ3FqDXTf2zj
         HVeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663706; x=1798268506;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MVnOLOM9MtrCclYXogFhVdOfBP8wny5LpEKBIcxhWUo=;
        b=vMgJfqk5cC0EJpHe/yMIsZe6wryTWlHx3IwAocREyGvCknRFQ3np9t8Oprvc+Pgb2o
         YDhf8K6TNl3M0phoe7A6h5b95f4XAylvmXMJR146XuRHi9K7npq4fnAWhIilQHqzyMRc
         4yhPT+kj/2wg+tXoaB8QUPltgKxlNJJfo3cjKTVSc2Nv2kBdjKQq42i/HdbYcYmLlrCe
         W+BHZXCM51Ora1LKy5qOOfDak0hIUY7f6qPbd7yvvL6oLhe+hc01IwVXn++zYSXhMwA9
         K4ZjvSHw/D5ZxgGyCq7YWY2IGyR0wYbspi/NR7usdlEDUYlSc+zH6gMvXY3ujKWA7ylh
         FPDw==
X-Forwarded-Encrypted: i=1; AL+hErFKKW55fT2eFsTcFSzIBQIdvxBF+vkY53PqaJISvqWvPXT4e8Hq2xhfVE6TQmZtJhAw/FgLM82Ry3qoYeU=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFOMRxEC9txWpWB7zolPrW5VBu3WDEocAGecDijgub8SHuezKr/
	ud/ZJTjzhYO5Sw8RbbK1bfMdW6bTFkNwzdBoxcNcYUOpxEtuvn/tDeyywuO6y08ZAsI=
X-Gm-Gg: AZFdTZdxOzprX1z81nF9uNeeQearxjHVrErtK4qE6RW5HjKY9YqQher05ULhA95MHxG
	+5wra8o+VFh47CRtn9SmS+800aI5ZeyN0P/R0jw9LmzBIa11QfmPBhRbOUDKWggreoicVO13f9V
	rRUBtfumq8xE04l3uZgDjV6fO+Qjl5KunVWCAV+HivUPVsQ410c4flzMyIqWlV6ueS1YD17OlAc
	Xt3T5Wkv4484t5MnVKDz8VFNBzJiv2Sx2RlKi0GQBY45/cKyyMxrl0uS1Pd/ddZFjjncZPRhX3m
	YvHBYFz+bYLsW39a7+t3uCrmZ0CJwYnNEJ9nptTNpFH2v7HsA2NuqR8Dfgpaz+AGaOVvgJjI7oq
	KoCdlsoFV+IxkQ8HgEhreOoIhAEcvBSZUkrddCUjfnPQQjh8EEdDleDO5Own2Qm5eS8ueVo+8Ft
	V7coRN8LyOhQn240n5SQ5GdANGwHsz2Y80+Om7gBr5NkP+0/2mlvWvZWsBu4mJcyA43iFeIpZBA
	xS/pNOYzI8Jdn8v997eroc2IXZXsUw7RFSyqhP/c2t+pTvG9VDNDwgzgjM4V0ZIkYKJ7PMmSsiT
	WaQNhuPBRrBCz4E9zgR//lhhV9REVUdiql8DtKzgkwa5SSv7R7whKee14svNU3Rf4qWTmHc48yc
	JxzqSGrbWK+LuL3oYfEYWVS1/t1otocbRVQk=
X-Received: by 2002:a17:903:32c6:b0:2f0:2e6d:f301 with SMTP id d9443c01a7336-2f590d938d6mr6750995ad.12.1797663706468;
        Fri, 18 Dec 2026 23:01:46 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ffc07sm5634155ad.38.2026.12.18.23.01.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:01:46 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 11/13] net: ftgmac100: Preserve pause frames on NC-SI fixed PHY
Date: Sat, 19 Dec 2026 07:01:45 +0000
Message-ID: <20261219070145.2228505-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <8425e305-fbce-405f-98ee-9e3b1d1e3f76@lunn.ch>
References: <20261218085656.3904602-1-william@wkennington.com> <20261218085656.3904602-12-william@wkennington.com> <8425e305-fbce-405f-98ee-9e3b1d1e3f76@lunn.ch>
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
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 02:20:33PM +0100, Andrew Lunn wrote:
> > +	phy_support_asym_pause(phydev);
>
> I cannot say i understand what is going on here, but it seems odd you
> set .pause = 1, .asym_pause = 0, But then say
> phy_support_asym_pause().  Does the fake negotiation used by
> fixed-link result in symmetric pause being passed to adjust link? Can
> async pause be configured by ethtool --pause?

Using phy_support_asym_pause() there was a mismatch with .pause = 1,
.asym_pause = 0. I switched it to phy_support_sym_pause(phydev) for v2.

To answer both questions directly:
- Yes, fixed-link fake autoneg resolves symmetric pause and passes it
  to ftgmac100_adjust_link(). swphy_read_reg() maps
  fixed_phy_status.pause to LPA_PAUSE_CAP and .asym_pause to
  LPA_PAUSE_ASYM in MII_LPA. With .pause = 1, .asym_pause = 0, and
  phy_support_sym_pause(phydev), fake autoneg advertises Pause and sees
  LPA_PAUSE_CAP, so phy_resolve_aneg_pause() sets phydev->pause = 1 and
  phydev->asym_pause = 0. That matches ftgmac100_probe()'s defaults
  (priv->tx_pause = true, priv->rx_pause = true, priv->aneg_pause =
  true) and avoids the spurious full MAC/SCU reset during NC-SI bringup.
- Yes, asymmetric pause can still be configured via
  "ethtool -A <dev> autoneg off rx <on|off> tx <on|off>", because
  ftgmac100_set_pauseparam() writes priv->rx_pause (FTGMAC100_FCR_FC_EN)
  and priv->tx_pause (FTGMAC100_FCR_FCTHR_EN) directly in FCR when
  autoneg is off.

I also updated the v2 commit message to document both the swphy
resolution and the ethtool -A behavior.

Thanks,
William

