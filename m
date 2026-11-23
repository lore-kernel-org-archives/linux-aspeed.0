Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B93AF606A31C
	for <linux-aspeed@archiver.kernel.org>; Sun, 29 Nov 2026 23:31:25 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jd3M0068vz2yDc;
	Mon, 30 Nov 2026 10:31:24 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1795395038;
	cv=none; b=SQuxSJCJZITmppXzerUuUZUZpsmtFE1oT51CVlVeKeGrxtqvxrUwFq8I0Ak9iArOPC5esOyK8Tp6BQhZZOqerFipWOl5vAYHYU9dNVL4nJph6+Z+lyeELp2x6ZPosYuddaYAvACSi8ZT0jKcKoc5jYkQN2KKAuo9NA/jnGA1q8TndmFcX6mVP2KlMUd/+8cJ/MscsjEMiCA3xZ7uvmbWIcjjG2mzbQSXgI/An77q5AF22VLyLTJoYDDuKzORfGPNmk3MERAro3QKNzhtsTgiIN3rs670Yt7Mge/HYY9iHToCkswJFbNHuwISaEmiGMGVr8EXFsfWUDMO7u1OPX2rfg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1795395038; c=relaxed/relaxed;
	bh=xLiURntbB8itC3uur3jIvo2tuZtCt2Zw/8T/g6JuAqk=;
	h=MIME-Version:Content-Type:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id; b=JkPCeEW5tmU0U8DDZ4JiXVAdFCF/tOvUncmAWn7dOnylRVLh4lmBsHtYsDGRDtQ4adIZkdkkCN2FTcg/ByL1wdRFGOWE0H+Kj9oaGcszDw5p1wY9cCu6ayhETYjq2mxLCvWQXLzgszFRwoOxlE2Gv46VR+dJJOwliXcn81JVGR8F+m/qfNMlJXHFJYO8x3rM3mmy91cgWpmJY730nwNUvgnM99fnC2PbygQMV4v2OWqj2psFDYMxUD1oDG/8psQWmizoZPLTW87dnXodNStfbau8K6ZDVJ0G3ziLQEwXq9Brhx6lqrCA16PDUlt6g6kbzI34yqMPPqfyd7p5GIXPRQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.qualcomm.com; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=srs0=ma/n=jm=oss.qualcomm.com=manivannan.sadhasivam@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=srs0=ma/n=jm=oss.qualcomm.com=manivannan.sadhasivam@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jXnRd0sdCz2xlf
	for <linux-aspeed@lists.ozlabs.org>; Mon, 23 Nov 2026 11:50:36 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 60A78601C7;
	Mon, 23 Nov 2026 00:50:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83BEC1F000C6;
	Mon, 23 Nov 2026 00:50:29 +0000 (UTC)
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] PCI: aspeed: Drop PROBE_PREFER_ASYNCHRONOUS to fix
 enumeration race
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Jacky Chou <jacky_chou@aspeedtech.com>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, Joel Stanley <joel@jms.id.au>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, linux-aspeed@lists.ozlabs.org, 
 linux-pci@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261109-aspeed-pcie-sync-probe-v1-1-71cc9e718623@aspeedtech.com>
References: <20261109-aspeed-pcie-sync-probe-v1-1-71cc9e718623@aspeedtech.com>
Date: Mon, 23 Nov 2026 01:50:25 +0100
Message-Id: <179539502571.13869.8848645925220262755.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1131;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=TUk7JwOeN0q99/GxC4Xg0mmPj1Aqg/FZ9HNmXrA4qOI=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrA43Us9oJ7ZXIyO+S+kymUsQwcKiqhJZfXHGKd
 8M8PwVTvwCJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCawON1AAKCRBVnxHm/pHO
 9SfLB/9nn19XlJtmFtdKt3Vu7v/k9x9HL694oHFSO5sj5JJZvXuf4+QftYrPbGYdsoMmJa5cvpi
 gPRQ/NT+dAdYwWOKaZIsFNu3xu6hfI3wCCXMQIrHtsB/xhFF0kBvt9qmt3Xi+O0jPFqD74cstHq
 oYM1LQe7ZSemE7lvLDS+1ATDY6on8ABshw5qOO6iKJsSHImE6E22d2agTgfrOkGeeS+Gewm3ghT
 GNUriDPaWDHz+98MK4yiok9qWLavrRQYGgV8g8V/B6gv9C1sNRJoedhpUGFI2YhPISBU5jf+0XZ
 jiLlY/FCRJVgQdwJeRVrQNixqNvybgNxzEvq2voAEok6h9jo
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-09 19:57 +0800, Jacky Chou wrote:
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
> Remove PROBE_PREFER_ASYNCHRONOUS so the RC driver probes
> synchronously again, guaranteeing that bus enumeration completes
> before any downstream EP driver's probe() runs.
> 

I don't understand the problem here. EP drivers will get enumerated only during
bus scan, which depends on the RC driver's pci_host_probe() call.

Are you saying that the PCI devices are created before RC driver probe and
gettting enumerated? Not sure how that can happen.

- Mani


