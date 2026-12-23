Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D520D606A31A
	for <linux-aspeed@archiver.kernel.org>; Sat, 26 Dec 2026 04:12:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AVhRuWjn
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jx8Mb3xW1z3bQm;
	Sat, 26 Dec 2026 15:12:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798012096;
	cv=none; b=aI1qikOE7h0AFTTH++WVbMGhreVxOG/dDjGk78GvE+suX2rcybv3l555rBQA1gP/l6ujTeBeQOOizcO02xN5dYJp614xj/o93wBF/G1utLR89zv6tesLU8wRxy7uiSylQYfZ/A/H2GzS02ebqq0Zysk92KSPzi8U1N/i7itWx3FywF5M5QY6Hs8rPmVXwxQlAfCvgzDaPvoMwd2yIJQE3/eKzjfIN7Fgu/TEJPMcEZUV1tgi9DZcXIo76jFITyFdJWET865MXNZMdtwdbPFVJxOKiVp2HNXTmG4N0rDQenhqSt6/fl/bS/XJjpCpQ+p3pNDHcm3tfkzq37E7z8Vqfg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798012096; c=relaxed/relaxed;
	bh=8psReBuZ2+9bJywXLp8hDMHdzGslhoCBb6dQDxvFJMg=;
	h=Subject:From:To:Cc:Date:Message-ID:In-Reply-To:References:
	 Content-Type:MIME-Version; b=PrAlnZLl9j3S1/eKL+WeqxCHknnafvV/UkUUvqH/fv+yQmQVx4m6+EqrlDNmpo9XZdRlrBDQRtSvYP8NyRkL14t7ZYSpB/aNequXUDADLgZnyfZX+CRf4YMUrvJcstVbvlw5O8RHd7hHfzL5lCpMqTiCq8T/8h7r3EuU0ReAPXVXkbVQmQY3A8pjfaNjWzLbSlrdJ3ONxmxf7HW7Ds3qrGYj897K5XDARGyb9bk3gEzRHmEbl+zwlR4GphKDk+A0UCsZqMBiYvbnqqftNVAPSp5tI3SLYYcr9JtLH6yqRAsFOGC/2RxjnpvvSv02cb2d5/pdrdoeP1E8Mwd/9xRTBQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AVhRuWjn; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AVhRuWjn;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvPHg1Zh5z2y2b
	for <linux-aspeed@lists.ozlabs.org>; Wed, 23 Dec 2026 18:48:15 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 616354238D;
	Wed, 23 Dec 2026 07:48:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88EE71F000D9;
	Wed, 23 Dec 2026 07:48:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798012093;
	bh=8psReBuZ2+9bJywXLp8hDMHdzGslhoCBb6dQDxvFJMg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AVhRuWjnh8dp4uJjdPF46TLsR4/sW8lBBpYkIL4e60kgWrSt52TlWTqqPvy4dKfSP
	 hZdGa8rIkRcjLWbXh7q17Birqfxgwc1HYGD9v163ttNCruikJtpIcN86tXKqw8aUP5
	 KDjsNfC5kgxDD7icThB6OBfEOX6lzsEtsXayRkFrawvWhE95jyf1Hg0A45/oJpNCoy
	 yM9mlJNAxfpXSXIX+V6Utf66EBwcO8ZN9guCX9hxJPcxM2iP9wIwkkggt50kp6QSpf
	 Jsny2RIba/N6O9oea0Wmz5EgQKM2C/8PJCv0w7c/APQSSVcgahHk1q3/rQCNNMAY8W
	 j2JSfIthTDb5w==
Subject: Re: [PATCH net v2 04/13] net: ftgmac100: Reload nr_frags after TX
 checksum preparation
From: netdev-bot+sashiko@kernel.org
To: william@wkennington.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org, joel@jms.id.au,
 andrew@codeconstruct.com.au, ryan_chen@aspeedtech.com,
 billy_tsai@aspeedtech.com, jacky_chou@aspeedtech.com,
 benh@kernel.crashing.org, linux-aspeed@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 07:48:12 +0000
Message-ID: <179801209213.179043.15576374230151614809@kernel.org>
In-Reply-To: <20261219070147.2228631-5-william@wkennington.com>
References: <20261219070147.2228631-5-william@wkennington.com>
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message and the new comment describe code that this
  commit does not contain, and they state the trigger too broadly.

--

net: ftgmac100: Reload nr_frags after TX checksum preparation

This patch moves the read of skb_shinfo(skb)->nr_frags in
ftgmac100_hard_start_xmit() to after the ftgmac100_prep_tx_csum() call.
The reason given is that skb_checksum_help() may linearize the skb, which
leaves the cached fragment count stale.

> diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
> index 8994c06cd8d2e..86aaeb0b46a1e 100644
> --- a/drivers/net/ethernet/faraday/ftgmac100.c
> +++ b/drivers/net/ethernet/faraday/ftgmac100.c
> @@ -775,17 +775,17 @@ static netdev_tx_t ftgmac100_hard_start_xmit(struct sk_buff *skb,
>  		goto drop;
>  	}
>  
> -	/* Do we have a limit on #fragments ? I yet have to get a reply
> -	 * from Aspeed. If there's one I haven't hit it.
> -	 */
> -	nfrags = skb_shinfo(skb)->nr_frags;
> -
>  	/* Setup HW checksumming */
>  	csum_vlan = 0;
>  	if (skb->ip_summed == CHECKSUM_PARTIAL &&
>  	    !ftgmac100_prep_tx_csum(skb, &csum_vlan))
>  		goto drop;
>  
> +	/* Read fragment count after csum prep, which may linearize
> +	 * or pull fragments from the skb.
> +	 */
> +	nfrags = skb_shinfo(skb)->nr_frags;
> +

[Severity: Low]
The code change looks correct. Do the new comment and the commit message
match what this revision actually does, though?

The commit message says:

    When TX checksum preparation falls
    back to skb_checksum_help() (which linearizes the skb, for example on
    IPv6 checksums or non-TCP/UDP IPv4) or pulls header bytes, nr_frags
    shrinks or becomes 0.

At this commit ftgmac100_prep_tx_csum() does not pull anything. It reads
the IP header directly:

drivers/net/ethernet/faraday/ftgmac100.c:ftgmac100_prep_tx_csum() {
	if (skb->protocol == cpu_to_be16(ETH_P_IP)) {
		u8 ip_proto = ip_hdr(skb)->protocol;
    ...
	}
	return skb_checksum_help(skb) == 0;
}

The pskb_may_pull() call first appears in the next patch in the series,
"net: ftgmac100: Validate IP header before reading protocol in TX csum".
The same goes for "or pull fragments" in the new comment above.

Also, skb_checksum_help() only linearizes the skb when its frags are
shared:

net/core/dev.c:skb_checksum_help() {
    ...
	if (skb_has_shared_frag(skb)) {
		ret = __skb_linearize(skb);
		if (ret)
			goto out;
	}
    ...
}

This means an ordinary IPv6 or non-TCP/UDP IPv4 CHECKSUM_PARTIAL skb with
private frags keeps its nr_frags, and the old cached value was correct for
it.

The stale count only seems to happen with SKBFL_SHARED_FRAG payloads.
Examples are sendfile, splice, MSG_SPLICE_PAGES and the software GSO
segments built from them. These have to go out over IPv6 or non-TCP/UDP
IPv4 with NETIF_F_SG and NETIF_F_HW_CSUM enabled.

Could the commit message describe the shared frag trigger and drop the
"pulls header bytes" wording? The "or pull fragments" part of the comment
could also move to the patch that adds the pull.

>  	/* Add VLAN tag */
>  	if (skb_vlan_tag_present(skb)) {

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219070147.2228631-1-william%40wkennington.com

