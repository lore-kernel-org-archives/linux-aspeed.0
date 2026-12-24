Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 396C2606A31A
	for <linux-aspeed@archiver.kernel.org>; Sat, 26 Dec 2026 04:10:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MJJksVtf
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jx8KR6Y8pz2yMn;
	Sat, 26 Dec 2026 15:10:51 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798104003;
	cv=none; b=PvqlHE//P9NjUA+C61QtASFlApbCQ9a+xOsoRdgt849lMedIWWSp9ORUXl9wmAWj8o7hor6rrecTvTd5soUl8578gu3+fP65x1eYFG0vhdgvvD3Iq4PdlR9LmpuGBNsQnNXbZpAPTv62PwApbBvyfs6bjDAzmcTmVpWErv67YfsgPEZZgbXNYgShziVdqrVXOeNC0EI2KqMKF35AYHyw8duPW+xuZVURQJmM2GoKvGBCSZBYTN1jOQIx19nEyf3JYXouMs+g4AlyLK9uJ0YpYK0KhTqs3VKvZ84Fh9TsoI33bd3423AUQ91BDfp0DE/Vci4rT3ytNwCo1o26MrlsfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798104003; c=relaxed/relaxed;
	bh=mISd4ODUiWs4we678bJu2SCeYHr7nLOK56t4wWWZL/c=;
	h=Subject:From:To:Cc:Date:Message-ID:In-Reply-To:References:
	 Content-Type:MIME-Version; b=Atu1x2YjbuMQJbb2qaAfvFdOj8/a4Qi2i6sZ8amQ+ZoPvvLmJxKh8URRBERwI7TAKmJYT/F5H3AK63fVlGBO4vMowHJT4jX4+G1E8mH3Nxii6wlnRP0h1qe6YyB32sjO2GZTG2tJU9/C1N3gazmwR3KRzjilygow7lS+egi18tByWfE8PMZRwrRIA8ZgtxIq6y7z+tpBEGi2TIsTzBliQjmqeH+vNTQNSHeqfJWYUe/7AKK0ArlqZHIHwewaySbSULnlINqx4r+HeG911GuMLVzziDjjN3QTGiYGvSufVNYxLyLVklVvijLApvOhRpVm8HAMJndhnjoN3Id3tzPbug==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MJJksVtf; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MJJksVtf;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jw3H72K7tz2yhY
	for <linux-aspeed@lists.ozlabs.org>; Thu, 24 Dec 2026 20:20:02 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 20E706146C;
	Thu, 24 Dec 2026 09:20:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC1651F000D9;
	Thu, 24 Dec 2026 09:19:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798104000;
	bh=mISd4ODUiWs4we678bJu2SCeYHr7nLOK56t4wWWZL/c=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MJJksVtfsXpeBOGXNkKW4Hp1C4f0jlC093sGuJ/QcD2cOYrK4idROUeMpC8SvsXli
	 3Duv0pyji3rvbwbFEh2FfTWnZGuChDcdnWLXAe9DLGy5PnAus/Wat/JLmTKNI2krAw
	 0XYofOujOP6yrsJeepU+Hq/M9Nuu2tG+0AMK9lrPdiM7sO65QozprFoGsAIBe9gwRF
	 V1iLquXU+K6ZMB0SIANW4Niq3H/lOwu6PJo+0Q16+Vek3L1TXfNMjEWrmVJKDqOYGW
	 edyNj62Ddcoi/ivJ7o4+m5GXNcSnc/sVO9IF9Z36cvFYiuweubxZTKuUU220lIL+c5
	 iI52c2Hj/Ozyg==
Subject: Re: [PATCH net v3 07/11] net: ftgmac100: Reject TX ring sizes too
 small for TX_THRESHOLD
From: netdev-bot+sashiko@kernel.org
To: william@wkennington.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org,
 joel@jms.id.au, andrew@codeconstruct.com.au, ryan_chen@aspeedtech.com,
 billy_tsai@aspeedtech.com, jacky_chou@aspeedtech.com,
 benh@kernel.crashing.org, linux-aspeed@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 09:19:59 +0000
Message-ID: <179810399935.179043.14365476921101400231@kernel.org>
In-Reply-To: <20261220083800.1-8-william@wkennington.com>
References: <20261220083800.1-8-william@wkennington.com>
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

- [Low] This patch makes the real lower bound on the TX ring size depend
  on the kernel config, but the MIN_TX_QUEUE_ENTRIES constant still says…

--

net: ftgmac100: Reject TX ring sizes too small for TX_THRESHOLD

This commit makes ftgmac100_set_ringparam() reject a tx_pending value
that is less than or equal to TX_THRESHOLD (MAX_SKB_FRAGS + 1). On
kernels built with CONFIG_MAX_SKB_FRAGS set to 31..45, a 32-entry TX ring
would stop the TX queue on the first transmit, and the queue could never
be woken again.

> diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
> index dde3ebe055627..0801fade5ec29 100644
> --- a/drivers/net/ethernet/faraday/ftgmac100.c
> +++ b/drivers/net/ethernet/faraday/ftgmac100.c
> @@ -1194,6 +1194,7 @@ ftgmac100_set_ringparam(struct net_device *netdev,
>  	    ering->tx_pending > MAX_TX_QUEUE_ENTRIES ||
>  	    ering->rx_pending < MIN_RX_QUEUE_ENTRIES ||
>  	    ering->tx_pending < MIN_TX_QUEUE_ENTRIES ||
> +	    ering->tx_pending <= TX_THRESHOLD ||

[Severity: Low]
This isn't a bug, but the minimum TX ring size is now defined in two
places, and MIN_TX_QUEUE_ENTRIES no longer gives the real limit on some
configs.

The fix itself looks correct to me. The constants at the top of
ftgmac100.c are unchanged:

#define MIN_TX_QUEUE_ENTRIES	32
...
#define TX_THRESHOLD		(MAX_SKB_FRAGS + 1)

tx_pending must also be a power of 2. So with CONFIG_MAX_SKB_FRAGS set
to 31..45, the smallest value this function accepts is 64, not 32.

On those configs the check against MIN_TX_QUEUE_ENTRIES just above the
new line never rejects anything. Someone reading MIN_TX_QUEUE_ENTRIES
would assume 32 is a valid TX ring size, and on those configs it is not.

Would it make sense to put the threshold into the constant instead? For
example, something like max(32, roundup_pow_of_two(TX_THRESHOLD + 1)),
or an equivalent compile-time expression. That way the minimum is set in
one place.

>  	    !is_power_of_2(ering->rx_pending) ||
>  	    !is_power_of_2(ering->tx_pending))
>  		return -EINVAL;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220083800.1-1-william%40wkennington.com

