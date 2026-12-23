Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B2DB606A31A
	for <linux-aspeed@archiver.kernel.org>; Sat, 26 Dec 2026 04:12:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eXb0KltE
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jx8MT6mBrz30Vm;
	Sat, 26 Dec 2026 15:12:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798012098;
	cv=none; b=boeA8zkCp/FCoW6QlTz41IK0GgvRxH2JebxdQdNfYCk/2QmF3gReXkST4Ih4/qlpvFKQYBgj/XnLor1ZqodpNaRGetwZKK/DKFczPZgpUNO1ytQ7QYgivtUnadtFN/JCwvbNb4YSYG7WwbRHwVjqs2y11ouKJOuv/wnageBrtWDCNlHQ87/NSjjiIF/hXKmH0Bdbnsawo5KDAuTf2ylJ/fIpYmgP5uXTl7/WIr8S1hnrB/jnmgcBhSANQVQZOZ3siS02aQPnZPC0UPIXse3lNX9rp+THipO6A+VepTLZ77XslK+Ef+KapvnlehHI+TBNcWJC9XOL0gsLMXnMPf6kBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798012098; c=relaxed/relaxed;
	bh=sWXhMnuJRSKj3TLG1y1VxH6m9bLcT2E+I1Tb/0bMT9U=;
	h=Subject:From:To:Cc:Date:Message-ID:In-Reply-To:References:
	 Content-Type:MIME-Version; b=USXSVQlkdSMBnOeWc8UEHz3knzA2i8z6vQ2XUSbeLRHqRzJxsIoie28N9V7yXEuM2nGzC3f/wUM55yWVMkbf4gc2UYAm6GZo1E+DbbTIz8ovZW4BbCQAmrtewR49OLrdNX1TZhXdX/72BSfyJrTzcf+D1rQ+PYn4aXNcHjx6CrycDNFb2oIQkDfHeK98OrkSU1mWxAcbDFhuvn4t5K8w3luqXk0puthZkAUMzHV2svg5JEO7y1IuWhZvmJwoJvn+2OLftrATcZYN1rQLg1xqsRDIbGoDUe1gL6EzfgyWzVqFkKWh2mrH4x2pm/EU1eq2T0YsS3tVnHxKmecP1xYorQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eXb0KltE; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eXb0KltE;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvPHk04nWz2y2b
	for <linux-aspeed@lists.ozlabs.org>; Wed, 23 Dec 2026 18:48:17 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F1A9061432;
	Wed, 23 Dec 2026 07:48:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA42D1F000DD;
	Wed, 23 Dec 2026 07:48:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798012094;
	bh=sWXhMnuJRSKj3TLG1y1VxH6m9bLcT2E+I1Tb/0bMT9U=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=eXb0KltE+eKKgYdjH3wINL9KjV/VWTKx47fVP8jHWUy/cKOZWNCvf8VnGpTOtAQTs
	 UmCrNdyLKY0t42w7mWxw6bYPTMXnpBbRtTjd/fOM4JpLbuE0/KJuMGCsqheLdO/HkC
	 ZV0JX9PD6cUf0faRdEkiKLTu8iN1Z9H08uX34yhjJ9A+MUPVuB3uyW+mzHZxwx/l/N
	 JrsCULwd/zeNWhgVV1TNh56wUgGdjdG+GuH7ORD58mXQImpBBAZJVw0OPgaAPrMOKP
	 lxXr5qU5Mn/JQZOHXLHaLSh4hrk0TWD5jItfWCW3F9hfS/h/LvDzbbznp0XvNskCLc
	 A0F7sUVbrpKFg==
Subject:
 Re: [PATCH net v2 08/13] net: ftgmac100: Remove obsolete ndo_poll_controller
From: netdev-bot+sashiko@kernel.org
To: william@wkennington.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org, joel@jms.id.au,
 andrew@codeconstruct.com.au, ryan_chen@aspeedtech.com,
 billy_tsai@aspeedtech.com, jacky_chou@aspeedtech.com,
 benh@kernel.crashing.org, linux-aspeed@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 07:48:13 +0000
Message-ID: <179801209344.179043.9943219468797079723@kernel.org>
In-Reply-To: <20261219070147.2228631-9-william@wkennington.com>
References: <20261219070147.2228631-9-william@wkennington.com>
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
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

- [Medium] After this patch, netpoll services ftgmac100 only through the
  NAPI poll with budget 0, and that path still frees TX skbs in a way…

--

net: ftgmac100: Remove obsolete ndo_poll_controller

This removes ftgmac100_poll_controller(), so netpoll now services the
device only through netpoll_poll_dev()->poll_napi(). It also changes the
RX loop in ftgmac100_poll() to a while loop. It also skips the MAC restart
when budget is 0, so a budget 0 poll only cleans TX completions.

> diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
> index 0801fade5ec29..41b6a5e5e4dc6 100644
> --- a/drivers/net/ethernet/faraday/ftgmac100.c
> +++ b/drivers/net/ethernet/faraday/ftgmac100.c
> @@ -1320,15 +1320,17 @@ static int ftgmac100_poll(struct napi_struct *napi, int budget)
>  		ftgmac100_tx_complete(priv);
>  
>  	/* Handle RX packets */
> -	do {
> +	while (work_done < budget) {
>  		more = ftgmac100_rx_packet(priv, &work_done);
> -	} while (more && work_done < budget);
> +		if (!more)
> +			break;
> +	}
>  
>  
>  	/* The interrupt is telling us to kick the MAC back to life
>  	 * after an RX overflow
>  	 */
> -	if (unlikely(priv->need_mac_restart)) {
> +	if (budget && unlikely(priv->need_mac_restart)) {
>  		ftgmac100_start_hw(priv);
>  		priv->need_mac_restart = false;

[Severity: Medium]
With ndo_poll_controller removed, the budget 0 poll is now the only way
netpoll services this driver. The commit message says "netpoll's budget
== 0 calls only clean TX completions". Is that TX completion path safe to
run in netpoll context?

This is the call chain:

netpoll_send_skb()                /* local_irq_save() */
  __netpoll_send_skb()            /* lockdep_assert_irqs_disabled() */
    netpoll_poll_dev()
      poll_napi()
        poll_one_napi()
          napi->poll(napi, 0)
            ftgmac100_poll()
              ftgmac100_tx_complete()
                ftgmac100_tx_complete_packet()
                  ftgmac100_free_tx_packet()

At the end of that chain, ftgmac100_free_tx_packet() frees the skb with:

	/* Free SKB on last segment */
	if (ctl_stat & FTGMAC100_TXDES0_LTS)
		dev_kfree_skb(skb);

dev_kfree_skb() is consume_skb(). The comment above dev_kfree_skb_any() in
include/linux/netdevice.h says kfree_skb() and consume_skb() must not be
called while hardware interrupts are disabled.

The TX ring holds ordinary stack skbs, so consume_skb() here can run:

  - skb_dst_drop()
  - the socket destructor (tcp_wfree() or sock_wfree()), which can drop
    the last socket reference
  - nf_reset_ct(), which can free a conntrack and use spin_lock_bh()

It can also trip DEBUG_NET_WARN_ON_ONCE(in_hardirq()) when netconsole
prints from hardirq context.

netpoll handles this itself in netpoll_zap_completion_queue(). It frees
only skb_irq_freeable() skbs directly with __kfree_skb() and passes the
rest to dev_kfree_skb_any().

Could budget be passed down into ftgmac100_tx_complete() so the free uses
napi_consume_skb(skb, budget)? Its documentation says core may pass a
budget of 0 for netpoll / netconsole, and in that case it acts like
dev_consume_skb_any(). Switching to dev_kfree_skb_any() would also work.

The dev_kfree_skb() call is older than this patch, but this patch makes
the budget 0 TX completion path the driver's only netpoll mechanism. The
call is still unchanged at the end of the series.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219070147.2228631-1-william%40wkennington.com

