Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26BFB606A329
	for <linux-aspeed@archiver.kernel.org>; Thu, 17 Dec 2026 15:10:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCqInghu
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqvNx6GTvz3bmR;
	Fri, 18 Dec 2026 02:10:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797520241;
	cv=none; b=Y+PpRK1jt2/L/DyCx8+IxRRlqMQ2nLHgjCrpy4paSrb4w3EykW/G93oFBhCM32IwYtTXqwZuF8Ipz7aXygGDbVMXC3qLFVsXsmaTJGjMHyvzlPu3DAhQZaHzCmm2/SvRCCIkA1bABn4V13b3sv6WYwZDy0GXTG/NSO7tHhm6WAlFYf2VHuTsxd2l8qW6D8ob0IwLTds7W6XMVPSdGOmayv9hz5NpDoYK4Yp/ny5umjpM43ifU0Iqx3f78DB+CjnLPaWvgvx/zibVw26J3O6ibjf8rLHdJ7YoROyYfdfrobKGBaXaAFmnsc1GVU8zK4ky4+Fls/a83b7SWmODSgokWw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797520241; c=relaxed/relaxed;
	bh=2Wl1TBBhl7qB0JxZD6bPakwqvjQuPgC6KoRWRIdr2bY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type; b=C66zYknaXbcEtuVKcQoO9KRShEJd8CNVxiaH4r7iO2D6hWNQEGmmUt62coFP92/m4vrvTJG3SaaCrPSwELXfX4VwC4eniteEXCGe+LM8GwHSgTiCC51HFhuIZP/GnRdUFciL/nI4dKafvzumSUFLEMzZi3TjmifAjyJzishV38EWe8q9IQHob/MS3OQYJV+S+v1mMWrDRlV7EeiVz1GBCjP0iJBGVYYp2FWNdME3QzgDothTy2WeA8SGgwI3UgEO6iqVu2oBhKiuZnURXn3eLJ0IR8mP77g3cBad9C8HitW2tivGRZUzWpfhrRM9oyKfFfrNTMYfV3DG28QNPxwWiA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCqInghu; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=srs0=8p9j=ke=oss.qualcomm.com=manivannan.sadhasivam@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCqInghu;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=srs0=8p9j=ke=oss.qualcomm.com=manivannan.sadhasivam@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqvNw3Vrkz3bmM
	for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 02:10:40 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 45A62465CF;
	Thu, 17 Dec 2026 15:10:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3679A1F000E8;
	Thu, 17 Dec 2026 15:10:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797520215;
	bh=2Wl1TBBhl7qB0JxZD6bPakwqvjQuPgC6KoRWRIdr2bY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=TCqInghuzdFRYYRYdSJ0798dIimQ2+7QDoIf23nnISMsatVZGaE9h48z5S9GVt/rU
	 L+l7/a9PkZ6+UCcZKnRKGU6ylcQWhMhiz85xkDtjS4z5wEk7vsZG8hOx/PBi8PivFd
	 YDuH426IlWQu31AgXZW6Qk5NZluf2iNAO7Id4tAWSLxw4TbqsKAm9KwlFwLdHZ0VGZ
	 Fefp5gcP62DNTnIG4owuISp+nQdeSQ+UlNRehWyK6hswvyu957uh/KX/AQVGrBMQB3
	 nss+w9rfdL5nvATfGg6PLue1M9xJtXjoW4U3vBYAMDfajPreER/kwjGNhrwVVzrFs0
	 0+shQT5b8L1bw==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Jacky Chou <jacky_chou@aspeedtech.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, Mo Elbadry <elbadrym@google.com>
Cc: Rob Herring <robh@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, linux-pci@vger.kernel.org, 
 linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <1797369397.series_3_pci_aspeed.00.elbadrym@google.com>
References: <1797369397.series_3_pci_aspeed.00.elbadrym@google.com>
Subject: Re: [PATCH] PCI: aspeed: Use fsleep() instead of mdelay() in
 aspeed_host_reset()
Message-Id: <179752021079.121130.9480164579357896223.b4-ty@b4>
Date: Thu, 17 Dec 2026 20:40:10 +0530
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 15 Dec 2026 21:16:37 +0000, Mo Elbadry wrote:
> aspeed_host_reset() is called exclusively from sleepable platform setup
> paths (aspeed_ast2600_setup() and aspeed_ast2700_setup()) during
> asynchronous driver probe, alongside msleep(PCIE_RESET_CONFIG_WAIT_MS).
> 
> Holding a CPU in a 10 ms busy-wait loop via mdelay(ASPEED_RESET_RC_WAIT_MS)
> wastes boot CPU cycles that could run concurrent asynchronous probes on
> 2-4 core Aspeed BMCs. Replace mdelay() with fsleep() so the thread yields
> cleanly during the reset assertion window.
> 
> [...]

Applied, thanks!

[1/1] PCI: aspeed: Use fsleep() instead of mdelay() in aspeed_host_reset()
      commit: 8a7feb3ed69138f56962513ae57a1438819558c6

Best regards,
-- 
மணிவண்ணன் சதாசிவம்



