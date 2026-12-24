Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F523606A31A
	for <linux-aspeed@archiver.kernel.org>; Sat, 26 Dec 2026 04:10:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OIwIxSHg
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jx8KM40MPz30Wg;
	Sat, 26 Dec 2026 15:10:47 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798104003;
	cv=none; b=hVW6PF43z3Ww3+Uzgp+29oh23kJ5MpwJwLaNIFRF8qoNE5X5cvWx63depu+mgJtCPmquO3HrCCx42hSD+nJq1nXLiIFmQCXvDua8C7rPNH88JvwgclDeP2h1/P0Udk5T1dZ2FElj0I9TMrXSgNk7Td9Vfkew4Bty0DmzUmXEfloGX9iZc4IlKLrfAr0afsa13AkKLrzwMRG1vxP+NcBg25HXUr59EpzUhGx839rfK0YS74ftlgOH5n4aaqzcSX9TWnjS8zR1BkecmClrKA4CTbOQuYXCdI/t9KE8Neommzu6/jNUBCWDB8nt91T7puTjSY0sjzmfM9Cj57nXNs/d+A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798104003; c=relaxed/relaxed;
	bh=omP9i7JaCevaWaMFo7z+omnyAK3YTXSDmiQELOx3IwI=;
	h=Subject:From:To:Cc:Date:Message-ID:In-Reply-To:References:
	 Content-Type:MIME-Version; b=fAYFQEhMuASVX9sPQgpCeD37ofmTd99Ueej8kXAImtWWH9rr0RYJD+4cNN5WnjAQqsxytVftVqkj0GBqRLAT/tE5yl9MSYzP2h3A+3IjzH7aj2MulSMS2VR1qVu/H12Eqb7jEtQvPjgpxpiYR+bDnwA7mIHlrqF5nQrcim7UBH2cqeCMB2DAtSwFYbM0cX63urUnJ27sUikCE8BEMOJzweBDjRJ8C04H0Dadgcz3RAs8mS1tqBJUo7GEcYi/jEjNEIYWs55eqiWe2F8gzLOP+htHKKX/8knlNU7dCQD6L0rHnKiuq55WAND4NQo5tMfjuwhfBf3G0I+RSWxI2CVkDA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OIwIxSHg; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OIwIxSHg;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jw3H61hpkz2ybK
	for <linux-aspeed@lists.ozlabs.org>; Thu, 24 Dec 2026 20:20:02 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7875960E5B;
	Thu, 24 Dec 2026 09:19:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64F1A1F000DA;
	Thu, 24 Dec 2026 09:19:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798103999;
	bh=omP9i7JaCevaWaMFo7z+omnyAK3YTXSDmiQELOx3IwI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OIwIxSHg7WMTVQjdV2WGW6eyg2Az0n8gP5WzGV/N2l/tgnQiYpepgPxhci0HSKYG4
	 9GkSOMe+NGGGKFze+jFmLugXYizrDXbRRTz6Pz6iHx/7kPKzuMKavcur9IQNnPgFRq
	 BNYimpE2C4kipSJEGerLWVQjpyumLZ1SushA6C0CDdLTSh4emfCU0ycwwl31GwUmRv
	 EvNFWdBf+pYw5LSZwywCRceY5QUFl10nnxH8S/D6USSvGnO1iK1OO5HLp7MIxYIn7i
	 3KpANpVm75VV0dDlrpQi66gYyqVk9Pv+eOZAnSmlWSFeMXbMZkQ6As+tUssdRVf7n5
	 RxQ4dlNgAeEFw==
Subject: Re: [PATCH net v3 04/11] net: ftgmac100: Reload nr_frags after TX
 checksum preparation
From: netdev-bot+sashiko@kernel.org
To: william@wkennington.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org,
 joel@jms.id.au, andrew@codeconstruct.com.au, ryan_chen@aspeedtech.com,
 billy_tsai@aspeedtech.com, jacky_chou@aspeedtech.com,
 benh@kernel.crashing.org, linux-aspeed@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 09:19:57 +0000
Message-ID: <179810399795.179043.8075459546907389070@kernel.org>
In-Reply-To: <20261220083800.1-5-william@wkennington.com>
References: <20261220083800.1-5-william@wkennington.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The code change is correct, but the commit message gets the
  trigger wrong.

--

net: ftgmac100: Reload nr_frags after TX checksum preparation

This commit moves the read of skb_shinfo(skb)->nr_frags in
ftgmac100_hard_start_xmit() so it happens after ftgmac100_prep_tx_csum().
If the skb_checksum_help() fallback linearizes the skb, the TX loop no
longer walks stale frags[] entries.

> When TX checksum preparation falls
> back to skb_checksum_help() (which linearizes the skb, for example on
> IPv6 checksums or non-TCP/UDP IPv4) or pulls header bytes, nr_frags
> shrinks or becomes 0.

[Severity: Low]
The code change looks right, but is this description of the trigger
accurate?

skb_checksum_help() only linearizes when the skb has shared frags:

net/core/dev.c:skb_checksum_help() {
    ...
	if (skb_has_shared_frag(skb)) {
		ret = __skb_linearize(skb);
		if (ret)
			goto out;
	}
    ...
}

So an IPv6 or non-TCP/UDP IPv4 CHECKSUM_PARTIAL skb with private frags
keeps its nr_frags.

The only other change it makes to the skb is skb_ensure_writable(). A
check that the write stays inside the linear area comes right before it:

	if (unlikely(offset + sizeof(__sum16) > skb_headlen(skb))) {
		...
		goto out;
	}
	ret = skb_ensure_writable(skb, offset + sizeof(__sum16));

Because write_len is within skb_headlen(), pskb_may_pull() never pulls
frag data. The pskb_expand_head(skb, 0, 0, GFP_ATOMIC) done for cloned
skbs also keeps every frag.

Can the "pulls header bytes" case ever reduce nr_frags?

The real trigger looks narrower. It needs an skb that
ftgmac100_prep_tx_csum() passes to skb_checksum_help() (IPv6 TCP/UDP, or
IPv4 with another L4 protocol) and that also carries shared frags.

tcp_sendmsg_locked() sets SKBFL_SHARED_FRAG for MSG_SPLICE_PAGES and
sendfile. ftgmac100 enables NETIF_F_HW_CSUM and NETIF_F_SG by default on
AST2500, and on AST2600 when NC-SI is not used.

> Using the stale nfrags count then iterates past the valid entries in
> skb_shinfo(skb)->frags[], mapping garbage or freed pages and corrupting
> TX descriptors or hanging TX DMA.

On the impact: in that case __pskb_pull_tail() drops the frag page
references and sets nr_frags to 0, but the frags[] entries stay in
place.

The old code would then DMA-map those released pages in the TX loop and
leave the head descriptor without LTS. The NIC could then send the
contents of freed or reused pages on the wire.

Could the commit message name the shared frag trigger (for example, IPv6
TCP sendfile by an unprivileged user) and the possible leak of kernel
memory to the network? That would help stable backporters judge and
reproduce this.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220083800.1-1-william%40wkennington.com

