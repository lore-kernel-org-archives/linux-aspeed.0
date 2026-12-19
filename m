Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39ED6606A32F
	for <linux-aspeed@archiver.kernel.org>; Sun, 20 Dec 2026 00:31:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=oRMteelc
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsMlH5x48z30hp;
	Sun, 20 Dec 2026 11:31:39 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::102d"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797663710;
	cv=none; b=KekIm2LL7xsr3HDviZuD2S86WI2yFBVJq9Ths8mv+RbmYd5zgx0+Y07eKON7To6B+U/DV8TTZikE5ZytdTG5H03o39JJArh6M2XPMd8yNpB873U674w38khBhyNe3LxtQRm0uOhlwHQJYej3+0i4yrT2VKFr4V5d6mDU6zMbZlo5fcj84IXO625YgO6ocMQAXT9ehhCuIV+yoFsgiQuYCklXp+HFB8zPsH10J4GBlzHaDT+0U4W+3VOqE75rgSiBQu9ZrxtFRIC2bdlutyfZwrZcSsAEdH4fZ1w1lLQ1r8MNxWbOrRve+Xaan53Exp0xMbNt4jxJzgguupPhchWXjA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797663710; c=relaxed/relaxed;
	bh=dIjLSxT2emYjMprY6PdSA6PT6btN3X4rUx3SQsCcRdM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=IfiaMKUbf/nnSUgZ+qjeMSdIyxQfrYdktSd6i/FNWZXNrcPR3l+0FN7kh4MOKZ488+rgWmvPAehn22GlCNsAnIp9bP7fqzdTfwf4kTUyH1PYf+TCcUV3PoOf+XhyVI2515PQl0gq25mUlfSbVbJ7tcwojtMHrPxOhPPXfFp/cb9pOcLUUjJ//7CZ1bhAscXo40oD9VPMm/g1zwBksKVKFAdK5ieUh16sAny1UdyvEaoUeptPrqqCjSBsf0f60hHTI/xud+gKeNzjoDUwRe9Faqvsai3R7JLzG+CygJ2tqa3FbX1BM3pRGiEnYq+6EyMuw1liy/dpIEf4WUZsjdyPbw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=oRMteelc; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::102d; helo=mail-pj1-x102d.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=oRMteelc;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::102d; helo=mail-pj1-x102d.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x102d.google.com (mail-pj1-x102d.google.com [IPv6:2607:f8b0:4864:20::102d])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrwRx2K7Tz2yRM
	for <linux-aspeed@lists.ozlabs.org>; Sat, 19 Dec 2026 18:01:48 +1100 (AEDT)
Received: by mail-pj1-x102d.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso1381881a91.1
        for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 23:01:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663706; x=1798268506; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dIjLSxT2emYjMprY6PdSA6PT6btN3X4rUx3SQsCcRdM=;
        b=oRMteelcLMg6s9sHGxrh9QiEyIIEVLFh8UiHgQEJ6Sq/DwXaYfhTGle6BrrJWJLpM6
         KBvfjQdj8g1Agc3VrlfwltSP8FVvaIFmCP4QrlqPMi/AW1z6nBQxPYYOfSSqUkreHszW
         3Lt3TXL+o/9UO5oszEnOsRL7F+60qd+SFNN4o8u3lYcyx+c8HvuiFP1sqrJRsLB8KeVb
         0ExuXIwf17lFxiTcIJnMSC3PG2/Z+Vvh2ICuTLe+zMB1fGa7mhWrx2SUxtI+a7Mv0CVA
         ZGw4BeM6SgI4H198eeGAkQXt0q1Ku613JYIIJAdvMLmHklysgXmCY4EHkvrjlZaXdpPb
         WxaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663706; x=1798268506;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dIjLSxT2emYjMprY6PdSA6PT6btN3X4rUx3SQsCcRdM=;
        b=cs1CBuIyPjTJufHJhgCGrZIiEak19GJAkg0HjxmUy2GcmnEFWDwRotj6tev1WDipfq
         ynK3lcfLY6Ass0eGU1HdBt04Y3w6ofttwE7wLtyMn8DvXufRs2gKhJhyjXpoSaSZ3jCJ
         hPQNQPF0z0tSxTOFKWz6XZmZqA7KPR6KeE39aOPiAG1rIdtAqCxEqRNqS788ERKd0HBa
         VP6LkvDm4FXbnbycfA5Alp8u2v2UKSFzUX1TJgAxTUVe7rMO2BCnwZ6XaiBlg8YUTUL1
         azjThhb8LHBlxq2KXDh8MIgt2or4YFCGHEOfcN7VOMugpbUrRqVLK4jTqd+4AXdYlhQi
         Tbyw==
X-Forwarded-Encrypted: i=1; AL+hErGeZzkhfcejJ/8O1IAqi2fS0Bq9WV56KeSJsr8eVibMIEpcAFzjNJApKqQro2+h80KcdaGF+6IZvogq4v4=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGwJHfc/PmJQ+gS+I+S39Z5rmd2DfLwd+RrJ241yRKKf0LFIpuw
	Iu3GAltSWzGNWUR/jrqvOKBha0ZNu3FgKAfFk+XL2MjjqUTZnxdPZIm1KZHIuadNs+Y=
X-Gm-Gg: AZFdTZe5WiyU/NCKyrSnCiuFjc4FWGk13QTmiFg+ozN5lfKX27Uxza5YeA9es4Wgmp9
	bu1mckhXVZr6rqamSkOHvnKxjnafp/34lfGQFp4c8edkeVWFkuHcp7QH+jDU3UosEA9mmmIWkvj
	cUavfS3cT/qSDY2CK3DyM3AA2IqLTS5Y/I1CBQtMzD97fXeKIon4Dnt21T4r7RkqBdtpSJt5RoD
	a71V2ymAMu1d4KdZxNGuHJbgVWs8DGrva4r+vj11y1IUxSWwyZVP0Hf+sPLzvQi9IbI9zgfDNOI
	hlUNYJTBth7CjobQTWl5r2l04KTYhqyM4B8k89KZ71GMKzW+c8QjXWY1NDGd5JOFkAlHpqrh0VU
	OsFTj0wuJ4O6Oxy4Kk9rZfzljwyvxkI7oLo6RBQ+RvSMxXDCY5InUbuOpQUm8VoCltia7EKuqzI
	k38FRrknjr4QZNMDuoKynyHk2blcnIAt/hxclwLXiBrVIQgk7A1D4K63I/lJFjBv2UYwS7aEdy9
	yJyKQFG17iL1wm2C5XyUA36DKO/St6E3VIgbz35fl4t8mPnzIUmVQz6UGJEAKsfuCfdNbAc3nYl
	Avm8cilJXlDtFnFFAHcGJYZafGOBci/BGvfrQprJ9uByrPBR3EOg78SLKXDBn7n+tsizCRpz0TP
	ZlhDqAa2L/CRbCjHnKyx5Hp2HHIabPm1V2jk=
X-Received: by 2002:a17:90b:5107:b0:3b8:af5a:a9e5 with SMTP id 98e67ed59e1d1-3b9b68fffeemr573369a91.10.1797663705537;
        Fri, 18 Dec 2026 23:01:45 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b5c49esm2577178a91.16.2026.12.18.23.01.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:01:44 -0800 (PST)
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
Subject: Re: [PATCH net 10/13] net: ftgmac100: Fix rtnl_lock deadlock and serialize reset paths
Date: Sat, 19 Dec 2026 07:01:42 +0000
Message-ID: <20261219070142.2228413-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <09351ac9-6c31-43bd-9ff1-17791dc6d130@lunn.ch>
References: <20261218085656.3904602-1-william@wkennington.com> <20261218085656.3904602-11-william@wkennington.com> <09351ac9-6c31-43bd-9ff1-17791dc6d130@lunn.ch>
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

On Fri, Dec 18, 2026 at 02:00:59PM +0100, Andrew Lunn wrote:
> I don't know this driver too well.
>
> Why are we in this mess in the first place? Is the driver structured
> wrongly? Rather than adding more locks, would it be better to fix the
> structure of the driver?

Yeah... this definitely is a mess and adding more locks is not helping.
Let me do a bigger fixup of this and send it in v2.

For context, the driver was built around an old "lock the world" pattern
from commit 855944ce1cc4 where ftgmac100_reset() took both rtnl_lock()
and phydev->lock even though reset never touches phydev.

On Aspeed RMII, link-up requires pulsing the SoC SCU reset line (10-20 ms
sleep), which wipes MAC registers and forces a full quiesce and ring
reinit. Keeping rtnl_lock() inside ftgmac100_reset() created three broken
flows:

1. Recursive rtnl_lock() self-deadlock on interface down:

  dev_close()                          /* holds rtnl_lock() */
    ftgmac100_stop()
      phy_stop()
        mutex_lock(&phydev->lock)
        _phy_state_machine()           /* PHY_HALTED */
          phy_link_down()
            ftgmac100_adjust_link()
              mutex_unlock(&phydev->lock) /* BAD: drops caller's lock */
              ftgmac100_reset()
                rtnl_lock()            /* DEADLOCK: already held */

2. Deadlock between dev_close() and phy_state_machine() workqueue:

  CPU 0 (dev_close)                    CPU 1 (phy_state_machine)
  -----------------                    -------------------------
  rtnl_lock()                          mutex_lock(&phydev->lock)
    ftgmac100_stop()                     _phy_state_machine()
      phy_stop()                           phy_link_up()
        mutex_lock(&phydev->lock)            ftgmac100_adjust_link()
          _phy_state_machine()                 mutex_unlock(&phydev->lock)
        mutex_unlock(&phydev->lock)            /* BAD: breaks phylib */
        phy_stop_machine()                     ftgmac100_reset()
          cancel_delayed_work_sync()             rtnl_lock()
          /* DEADLOCK: waits on CPU 1 */         /* DEADLOCK: CPU 0 */

3. Uncancellable reset_task and async ethtool ring changes:

  dev_close()                          /* holds rtnl_lock() */
    ftgmac100_stop()                   /* BAD: cannot cancel_work_sync() */
                                       /* since reset_task takes rtnl_lock */

  ftgmac100_set_ringparam()            /* holds rtnl_lock() */
    schedule_work(&priv->reset_task)   /* BAD: punts async only because */
                                       /* reset() takes rtnl_lock() */

In v2, I am cleaning up the locking and reset architecture directly:
- Drop both rtnl_lock() and all phydev->lock manipulation from the
  driver (the driver never locks or unlocks phydev->lock anymore).
- Make ftgmac100_set_ringparam() and ftgmac100_set_features() run
  __ftgmac100_reset() synchronously under rtnl_lock() instead of
  bouncing ring changes through reset_task, leaving reset_task solely
  for asynchronous tx_timeout and AHB_ERR recovery.
- Stop the PHY before teardown and call cancel_work_sync() in
  ftgmac100_stop().
- Replace the v1 driver spinlock by reusing netif_addr_lock_bh()
  (already held by ndo_set_rx_mode()) to serialize the resetting flag,
  MAHT0/MAHT1, rx_vlan, and MAC restart.

That leaves a single driver mutex (priv->reset_lock) strictly nested
below rtnl_lock() and phydev->lock (we cannot take rtnl_lock() in
adjust_link because phy_stop() in ndo_stop() holds rtnl_lock() while
waiting on the PHY state machine).

Thanks,
William

