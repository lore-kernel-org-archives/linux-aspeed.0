Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4EAE606A32D
	for <linux-aspeed@archiver.kernel.org>; Thu, 10 Dec 2026 09:15:48 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlRrg0HJLz2xdR;
	Thu, 10 Dec 2026 20:15:47 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796894146;
	cv=none; b=bwFNT2N07mslpmkwTPcgsjC3Q5M8Jmc6Y8RRj/NBIx4yVUlgy/Tf3C7izzQbw/G8Srs88+9IuX1MG1tLvUMvA28bue5++B0bYPfBvg7yDhR6Jy6GK2fpjX3+9qS9TZ2aE6zcTMYQCqS0vgm/GGSqh6cvX0jieAhmptf0frO0t9en/ss9rRGMffwC4iun8xboF7jzllxwcO1/mLjBenwfcVEVS08WV6Q3/eAqIZhi4jTmW3btjMFQGip7pOwZMt1KgDEoYYW9hO3LkYnchLLd6xTK5d+bJ9hHLYc4hLGioB7QOId6eMN7YsRL7+OuP1TTegKHPvMSAFaX6zSnn+pfbg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796894146; c=relaxed/relaxed;
	bh=6L4umiUEEryzIlrFangp8UxwFNFMYKqJBtz4yAOlg6s=;
	h=From:To:CC:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=cRB/5DZbtTm2xYhyumG/JrUM6FTvCsQsUq0GM9/Ck4VqUClnRjZnag0pebQciLGdE7wuUsdwY061pv/+0ZKpW6i36/INko5YfDRKh1EpLQ97oK9Wzh0RWeAtL9lMTvN9pbbSb7GPBWa9Uq22f2d7CHqz+i4kQydzkgPB0ENC64uZnSt28MQBicNvqVMtbN0TXNDVpH0Z4sTPftq2tPK2p3Dy5Esq5wXMusSgYHW6dV4OKs4hmRnL3qEpd8pTbaNLzk54K4gF3ruR0VqSc8A/EEhFCXJ7kBeqkYgU5JztFpYhZQv/oYGYL59QZCvNAJXng6fUcFXxavWC5qh4eHXEfw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com; spf=pass (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=joe_wang@aspeedtech.com; receiver=lists.ozlabs.org) smtp.mailfrom=aspeedtech.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=aspeedtech.com (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=joe_wang@aspeedtech.com; receiver=lists.ozlabs.org)
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlRrf0hhyz2xNC
	for <linux-aspeed@lists.ozlabs.org>; Thu, 10 Dec 2026 20:15:45 +1100 (AEDT)
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Thu, 10 Dec
 2026 17:15:28 +0800
Received: from mail.aspeedtech.com (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Thu, 10 Dec 2026 17:15:28 +0800
From: Joe Wang <joe_wang@aspeedtech.com>
To: Jiawen Liu <1298662399@qq.com>
CC: Neal Liu <neal_liu@aspeedtech.com>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>, Joel Stanley <joel@jms.id.au>, Andrew Jeffery
	<andrew@codeconstruct.com.au>, <linux-aspeed@lists.ozlabs.org>,
	<linux-usb@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] usb: gadget: aspeed_udc: fix probe error cleanup
Date: Thu, 10 Dec 2026 17:15:28 +0800
Message-ID: <20261210091528.215924-1-joe_wang@aspeedtech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <tencent_6E0FD0F7F7BD32B33EACC80AB25B97C26905@qq.com>
References: <tencent_6E0FD0F7F7BD32B33EACC80AB25B97C26905@qq.com>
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
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jiawen,=0D
=0D
Thanks for the patch.=0D
=0D
This issue has already been addressed by commit 97cee53a94be3=0D
("usb: gadget: aspeed_udc: check endpoint DMA allocation").=0D
=0D
https://github.com/torvalds/linux/commit/97cee53a94be3bd4fd8fbed6071bd2f32d=
ad1ab1=0D
=0D
Thanks,=0D
Joe Wang=0D

