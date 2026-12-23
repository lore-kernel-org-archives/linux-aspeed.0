Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3374606A31A
	for <linux-aspeed@archiver.kernel.org>; Sat, 26 Dec 2026 04:12:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIo9fRQV
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jx8MW39WVz30Wg;
	Sat, 26 Dec 2026 15:12:39 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798012096;
	cv=none; b=FHyH9+NksBczijlvbqSpd0bC3jkU8/JYRBquIRADK7gNxFym6kZURLZpNCAaxuynY1rimb1tsd0cVCsn19giDES/qBh40y8/4rhDjfw4s7yXq/aRn6omAAOUp6undcGMazdReAoNuxR+qmRTZfoTWmq52gKL2jxS775qAT8a+d5O23MiPaeen2VTuJOQljEn1FO/a7YgGiCOM4+cEEwd5H4J97v8kDk/2FaaW1HX0QzxcSbDT3e9IuB6j4YEGlbxIOeaMuSTFa/9fh07v7sK2gb+v7iQgeEEe49wVDGwvJB5aYxpy99kVCea/x+zfEmBEgXJ3We7SYLMW3JOzfq9kw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798012096; c=relaxed/relaxed;
	bh=hC6r2X+5K9piE+5ORY8u1PonXC7nslSDdvknpkwShHM=;
	h=Subject:From:To:Cc:Date:Message-ID:In-Reply-To:References:
	 Content-Type:MIME-Version; b=hSULfgdqwCAhs6wKs/My112oiFX8rBd9u2CownP4gUOQYioTHTEFT8QHHLZynJhBCfb6L318pls9kUEC9JYV+BZbEf9jZIRRtXQh+4gzE6ul6A2OE2nMWojveNsKbqQs+KuULKSqkw/mojNHl5AbH57ty/qhn9p0Ff6lJHSfTzi5wbgr8EW4y0pzfPqch+/8LjcR/L5BIAES1inME/zR8wKniLqitkOh41r2nn9ggrtctHCbBvHl3rFx2r9cEKSpzOkDb73YxxojeFqrmyO46fCNe4v3B2Qbq24Ggp1c5WhxHiXpHe2tVbW16+J6v6HNbG2Cd/5fIiZHNzzFxvf2KQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIo9fRQV; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIo9fRQV;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvPHg32Snz2yCP
	for <linux-aspeed@lists.ozlabs.org>; Wed, 23 Dec 2026 18:48:15 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1387643947;
	Wed, 23 Dec 2026 07:48:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25DBA1F000D9;
	Wed, 23 Dec 2026 07:48:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798012092;
	bh=hC6r2X+5K9piE+5ORY8u1PonXC7nslSDdvknpkwShHM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=GIo9fRQVexSxb3Rfcui5bmNtb7xZSsHfzGdtAxwrEl4bVCtvl7IYaFzIwoKGylbTQ
	 H9uND50zbRexQUOTDUq4FezNUtHiv6iftAPZODdaCg1IPRqjkyVSfOvMJ3DEP2JKG5
	 ZPLnXGkUxJrrw4aOeeazxOKlllh8+wn0Z65nEyRIL77+ftijmKL8mCs4HqKAB/18c8
	 LY3KZj1bf9/cU6skqlBWP+CanI8Ui8/CqrcfRDOP+EnyMsj0peTSdXFQ5MbqQ0tIji
	 zj4L4qwcdbxMS7CE1n8KBxFBAb4dgaqDGxWBFZoKaAVD3vz27SYYNcArB0nRM0RZru
	 wLYgk3OsH2QYQ==
Subject: Re: [PATCH net v2 01/13] net: ftgmac100: Program AST2600 TM register
 in ftgmac100_init_hw()
From: netdev-bot+sashiko@kernel.org
To: william@wkennington.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org, joel@jms.id.au,
 andrew@codeconstruct.com.au, ryan_chen@aspeedtech.com,
 billy_tsai@aspeedtech.com, jacky_chou@aspeedtech.com,
 benh@kernel.crashing.org, linux-aspeed@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 07:48:10 +0000
Message-ID: <179801209067.179043.7696626707497671758@kernel.org>
In-Reply-To: <20261219070147.2228631-2-william@wkennington.com>
References: <20261219070147.2228631-2-william@wkennington.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message and the Fixes: tag point to different
  causes, and that affects which stable kernels get the fix.

--

net: ftgmac100: Program AST2600 TM register in ftgmac100_init_hw()

This patch moves the AST2600 FTGMAC100_TM_DEFAULT write from
ftgmac100_probe() into ftgmac100_init_hw(). With that change the TM
register (MAC58) gets programmed again after the SCU reset that
ftgmac100_reset_and_config_mac() does on Aspeed RMII interfaces.

> When
> ftgmac100_reset_and_config_mac() pulses the SCU reset line on Aspeed
> RMII interfaces, the entire MAC IP block resets and FTGMAC100_OFFSET_TM
> reverts to 0.

[ ... ]

> it is programmed once on open and reliably restored after every SCU or
> MAC reset.
>
> Fixes: af350ee72e9d ("net: ftgmac100: Add optional reset control for RMII mode on Aspeed SoCs")

[Severity: Medium]

Is af350ee72e9d the right Fixes: target here?

The commit message says the SCU reset is what clears TM. However, a
comment in ftgmac100_reset_mac() says the MAC soft reset clears all
registers:

drivers/net/ethernet/faraday/ftgmac100.c:ftgmac100_reset_mac() {
	/* NOTE: reset clears all registers */
	iowrite32(maccr, priv->base + FTGMAC100_OFFSET_MACCR);
	iowrite32(maccr | FTGMAC100_MACCR_SW_RST,
		  priv->base + FTGMAC100_OFFSET_MACCR);
    ...
}

In ftgmac100_reset_and_config_mac(), only the SCU reset is limited to
is_aspeed with PHY_INTERFACE_MODE_RMII. The SW_RST is issued twice on
every call, whatever the interface mode:

	/* The doc says reset twice with 10us interval */
	if (ftgmac100_reset_mac(priv, maccr))
		return -EIO;
	usleep_range(10, 1000);
	return ftgmac100_reset_mac(priv, maccr);

This runs from ftgmac100_open() and from ftgmac100_reset(), before
ftgmac100_init_hw() is called.

Suppose SW_RST also clears MAC58. Then the probe-time TM write has been
lost on the first open of every AST2600 port, RGMII as well as RMII.
That would be true since commit 137d23cea1c0 ("net: ftgmac100: Fix
Aspeed ast2600 TX hang issue") added the write.

In that case, should the Fixes: tag point at 137d23cea1c0 instead? As
it stands, stable kernels that have 137d23cea1c0 but not af350ee72e9d
would not get this fix.

If SW_RST leaves MAC58 alone, the Fixes: tag is right. The "or MAC
reset" wording would then claim more than the patch actually fixes.

The code change looks correct either way. Could the commit message say
which reset actually clears TM, with the Fixes: tag set to match?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219070147.2228631-1-william%40wkennington.com

