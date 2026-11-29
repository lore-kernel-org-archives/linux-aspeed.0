Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6279606A31C
	for <linux-aspeed@archiver.kernel.org>; Sun, 29 Nov 2026 23:31:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gADmWPBL
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jd3Lz0dYFz2y96;
	Mon, 30 Nov 2026 10:31:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1795969427;
	cv=none; b=UqFzBVE6hvWah2mJj0OZHGNXJLqU14ilGyWjOvsQN5FEDgnfz81k1GWgAe3D2BlPWsSlIwMT+Dad6DCAA0zIaEB1f8yt/6QcQoS62alDn6CuP+bw7ZAsQJxkM8npdsEYF1zOgCiHv64Qv7QePjyvttVZMZv7gA5JcSGtlj0/PkBYDHMne1vbLFXzcBDSoLC7ypyBvElct5iBpHszzoCcFKs9EgCJIvKIJEj00nGcVDnhXu8fR/AbfpLazOxkNwd3BJdzt+pLyn/cTxJJO/Ik0f53vML3D8RGu+RVg/oz1Hb2HgsB8ct90IMtm7EeYw0LxZtqvbmlnC7j4iS+l9uvog==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1795969427; c=relaxed/relaxed;
	bh=6G0q9Fx3chmEsQ+E9jI4mZL4BNuAnDBl7kdkKeu25nQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type; b=MufjvCCbHiCMptjGvOVTstx6Je5Fghx/h8khrE5r4J0raB8o7ezGoZIIuHYd2nS8z9kjEObC38NekPPu7DNe6WKnptxVDqVn8YWspnFz+XRxukcJD4iL5v6w2J8nW2ssHtAdamRIQdfyrqddpW6TsdwW/ZTcVQiVHHcgihOpZmlPV9d8tp9EU0DrJsFRQJzPq8T0rfOsPUlp9Dc/N4EAcqMwFzL9xOy6TJnmxKcQClJEGICDnI017RAAV2A8clslqI9dwyFhB7ZykuovoZt/4+wrUyCBzAJEU2wozrrRxmZ9MVYFCoxNFKW/hgtEKMxI5Dl0OroIYmMst9GAQ/7P1A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gADmWPBL; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=srs0=tpyi=js=oss.qualcomm.com=manivannan.sadhasivam@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gADmWPBL;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=srs0=tpyi=js=oss.qualcomm.com=manivannan.sadhasivam@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jcssZ426vz2xGF
	for <linux-aspeed@lists.ozlabs.org>; Mon, 30 Nov 2026 03:23:46 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4C85A41291;
	Sun, 29 Nov 2026 16:23:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1CF91F00897;
	Sun, 29 Nov 2026 16:23:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795969424;
	bh=6G0q9Fx3chmEsQ+E9jI4mZL4BNuAnDBl7kdkKeu25nQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=gADmWPBLUCXpX1e1IU6xMCsiMKTYKJ0jQPS6lR8UscYTAXH4YQsVzh7xTw4uK3P5Q
	 LS+OVpl7GaoTryxm1oPF9i0wzrf/1G5vIdf/b1VDAyvx5IAuMQB7L2NeDtHjWrt6Dy
	 QlO5jb11aZALk8ziIw15VgkbHFli3rdxlzJ0tDZAoakkwjEhjIURP/RdJTVG8yvuns
	 icoX6yzWYjwlGh6jOkQAx4j9uf3JV0ZrMDHO7Mb/eR8VIXgZzmb8ZmrnHEF9obwySg
	 tU+xe4P/IqbRMyntnKjEGpU2EH/aYRmmk+0UFD8OP4D1PxIfgl9rWC0Eh8jcuH7+Qo
	 gzHzOk1ZkO5GQ==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
 Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, 
 Jacky Chou <jacky_chou@aspeedtech.com>
Cc: linux-aspeed@lists.ozlabs.org, linux-pci@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261109-aspeed-pcie-sync-probe-v1-1-71cc9e718623@aspeedtech.com>
References: <20261109-aspeed-pcie-sync-probe-v1-1-71cc9e718623@aspeedtech.com>
Subject: Re: [PATCH] PCI: aspeed: Drop PROBE_PREFER_ASYNCHRONOUS to fix
 enumeration race
Message-Id: <179596941934.38991.9685777776951105684.b4-ty@b4>
Date: Sun, 29 Nov 2026 21:53:39 +0530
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 09 Nov 2026 19:57:44 +0800, Jacky Chou wrote:
> The ASPEED PCIe RC driver opts in to asynchronous probing via
> PROBE_PREFER_ASYNCHRONOUS. This allows the driver core to probe it
> on a kthread in parallel with other drivers instead of waiting for
> it to finish during the synchronous probe pass.
> 
> On boards where a PCIe endpoint driver is bound early (e.g. built
> into the kernel or probed from an initcall that runs before late_
> initcall), this races against the RC driver: the EP driver can start
> probing before the RC driver has finished enumerating the bus, so the
> EP device is not yet present and the EP driver fails to bind.
> 
> [...]

Applied, thanks!

[1/1] PCI: aspeed: Drop PROBE_PREFER_ASYNCHRONOUS to fix enumeration race
      commit: 39cedf243a0fff9b3374506a03d37c9502161889

Best regards,
-- 
மணிவண்ணன் சதாசிவம்



