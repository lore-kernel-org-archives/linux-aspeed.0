Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE044606A31A
	for <linux-aspeed@archiver.kernel.org>; Sun, 20 Dec 2026 23:52:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=horsGpN5
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsyqw4sxDz2yk0;
	Mon, 21 Dec 2026 10:52:44 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::634"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797755890;
	cv=none; b=laUXlTtIYn+//zX6m4EwUBV+1SsX+yUv3BQj3nYBOEtb0e3k1zC8P7o4mnB96DEKn/wjabEsiV57NGtRxtthi5c14603hhES3zCxg7VViS482eJlq6vtpwMz7kwXTte7//DEU/f8BDC1M3EkCKKanRvTfh2YddPs/m2svODG3hvvSIOjZok8ON9NuUgQRrTNkx2NtAYZgInyHIpjhO0mn8Vpuo0u4ivR3f0hL6DnQpTl41cZ7iRJ3+kG0v8RMvRHN/4/VuWG4UDKmd7CDwW6kOFJUETqsc7r42arK57XuWNr78F0dSNHvlouzcT4tIi7SvLIFshXdhQOh6ohzBGqKA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797755890; c=relaxed/relaxed;
	bh=feeOLfRPlIxG3CGHzymxRHI5Ag582xjeu/alOcHM3DU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=U6mO8t8pi7BdeZmD6nEnBFQ+sP+tUrjS92xifyW2XitBhzJ4kzYfwsVCYmRwVAgrX+y6JySfOsb76q/WfsZ9/szHaQNRNygSO+Uik53k9kuAnUkqs6I8jnr28CEejj+23Are38ErkodJHVGTog2XReyqp3ESjGGlIFd3PSK5gyHB+XTalljw+GG8fQ8uPJXuBtkJT7yPKFPs91gjMU0IRw8q1DMIxmLtc/qkeJMQ0xUcquuVOSq7u+nnhaf8ziSZoq+4WZ2VjlRmCh9d3VT3c2W9FZdlcnqC6qctWP0c6+2sEPI9F57xxtg9vgkC8UlVMYbDezVGGPOrIQ87HFC27g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=horsGpN5; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::634; helo=mail-pl1-x634.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=horsGpN5;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::634; helo=mail-pl1-x634.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x634.google.com (mail-pl1-x634.google.com [IPv6:2607:f8b0:4864:20::634])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jsZXd4dDkz30WF
	for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 19:38:09 +1100 (AEDT)
Received: by mail-pl1-x634.google.com with SMTP id d9443c01a7336-2f721f49a7eso797745ad.1
        for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 00:38:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755887; x=1798360687; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=feeOLfRPlIxG3CGHzymxRHI5Ag582xjeu/alOcHM3DU=;
        b=horsGpN5VYvHIt7HDuAjIzg076hnhPXzA4LJpMp/+6NEqYCnUV2jCI5uOTcaN98Z/g
         FWCte97aLFBvxnN7yc6U5JTPgYRuvLcd4VKbOl15dR5pZf62c8vM+ThNhRsBu+rELiS4
         HYHVFQt6b6UhL/RqHFWWxK8x6xC8UfNjsj1lMQmCcCKz3kbBpVJvCpix7OWM19ZDhpF+
         mWK47dPumGZcvtyPE23cGogA0saO4Eat/he03bql0fgv5RB4ue+sUcKQy7L/MkjSGP80
         LhepF2ikEBtK7PnjzaaDeCes/TTm2OzbebcTfVPAU8EELBsbnSFa2hh3WMGX9yBT/MRe
         6D7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755887; x=1798360687;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=feeOLfRPlIxG3CGHzymxRHI5Ag582xjeu/alOcHM3DU=;
        b=YLXpAHAFCptKdrQNHDmpb/u9kdLyBZEo87dV+R/wlKV/vGMVo8Z+TIUHblq8JLfXOd
         WxqYwr9sSvdCAIho+mrbm/cFYnNqNFadHhsL2eiKXeOJEcFhwoHitnqjbtscO50RxCCg
         SJssBWj5CWb/0/1cflKZWYDctL8vnjy16TAgiHfAEh4rBsqA30KHDWTLlgo42PMxvbzv
         MTy9DB9U0HjBmOthOkPpSNJkiIxIIVDiFfyWeUt2obFbYO6+yJxRXXs+3zncEroW21ms
         gRkMhxZ8nPnY8HQZiQX608KxvFszBzLpLnuBgWREa03g6UCkqYHS9u9SjgKYVs5xVj1Q
         ihng==
X-Forwarded-Encrypted: i=1; AL+hErEoixiz/WpCVrlZbkhcHdj9ayrEFb+5oCIMc8+pO3PkVE5Nf/T3hQfvKWni6fxZueF800N7cNxFEx8Z454=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHuMsGcsX3V8da1lTkyE0aRVVN31AQaAMZEM2VHYuH3lRYMmvHS
	dq5zs2rCCkyb9Tt7yR1OkKgUbaso/g0Z4G92ZD5S14jeccM8bdy9Ul9x9hC/1csqd8Q=
X-Gm-Gg: AZFdTZfHaIhu9L7fBm/kt+JZEqXUr1GcPjXqHSkenWy6nCVLw+v7EmvIjMkrhE5HdeX
	k8e6P/ClkQUbJikCeOCWs0/f3nWeCO+4HAVEZ3pJZUbfj1L94M9/arWqEwOmTBN842JA/jhcIbR
	f0HgO61wk33WmwEyOXx0zaIu7UaITXvqilBfmgCYOu5pCBiDbclD5S/T9pcb/n/ArbPFMcyV0XF
	FL99dOn2AEw5xXI0jgXWJOnX0LJh7T0G9KtRWW35sMUteXewkJrJHOuJrLrNlPSYabBc9b1BAml
	uuaT7pHR99BawFTk6Op9uKKyZO6iMxHdH6BganxVlMxOukpYMZI5a9Q83KMZ4orFHVB6RnCUyle
	FYJwJKTPf9Wo5OoJA5r5MyzYagG+N4IpJ25N2tamLGka7+vxkcthffxcxzYRyi79dsmW+G1brys
	AuW5z5fTxdQ+gAhEO1VsUqa0SJQgSu5t46FdiQ0Km7+RYC0r+FiMZbaLRuH8UOY1FNC9kjZyCCa
	WGXFymG+LfPpLNR5i0W/sgXlqGggvpGhmIBR8OLk+Cg/SgQXmtoTzg1QBG5DZIlSwV/rXO9Z1i4
	5/AG5363hypBGZqF0apllgunt9ogvR21UtjRXLb0Zd0JwFhD0ZCf5clMfX4KkxbbduzBAAYusbw
	8tCoJBad39AQes7v7IN0GSyZqfgkuFNCTrbk=
X-Received: by 2002:a17:902:ce8b:b0:2f5:8a21:742d with SMTP id d9443c01a7336-2f58d21f4c3mr34274215ad.64.1797755887500;
        Sun, 20 Dec 2026 00:38:07 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15718625ad.33.2026.12.20.00.38.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:07 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "William A. Kennington III" <william@wkennington.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 07/11] net: ftgmac100: Reject TX ring sizes too small for TX_THRESHOLD
Date: Sun, 20 Dec 2026 08:37:58 +0000
Message-ID: <20261220083800.1-8-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261220083800.1-1-william@wkennington.com>
References: <20261220083800.1-1-william@wkennington.com>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ftgmac100_tx_buf_avail() reserves one sentinel slot, so an empty TX
ring has at most (tx_q_entries - 1) available descriptors. Both
ftgmac100_hard_start_xmit() and ftgmac100_tx_complete() require at
least TX_THRESHOLD (MAX_SKB_FRAGS + 1) available descriptors to keep
or wake the TX queue.

When CONFIG_MAX_SKB_FRAGS is configured to 31..45 (TX_THRESHOLD =
32..46), setting tx_pending to MIN_TX_QUEUE_ENTRIES (32) via ethtool -G
leaves TX_THRESHOLD >= tx_pending, so the first transmit stops the TX
queue and ftgmac100_tx_complete() can never wake it again.

Reject ering->tx_pending <= TX_THRESHOLD with -EINVAL in
ftgmac100_set_ringparam().

Fixes: 3948b05950fd ("net: introduce a config option to tweak MAX_SKB_FRAGS")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index dde3ebe055627..0801fade5ec29 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -1194,6 +1194,7 @@ ftgmac100_set_ringparam(struct net_device *netdev,
 	    ering->tx_pending > MAX_TX_QUEUE_ENTRIES ||
 	    ering->rx_pending < MIN_RX_QUEUE_ENTRIES ||
 	    ering->tx_pending < MIN_TX_QUEUE_ENTRIES ||
+	    ering->tx_pending <= TX_THRESHOLD ||
 	    !is_power_of_2(ering->rx_pending) ||
 	    !is_power_of_2(ering->tx_pending))
 		return -EINVAL;
-- 
2.98.0.rc2.307.g244b56dba8-goog


