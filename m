Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43B5C606A322
	for <linux-aspeed@archiver.kernel.org>; Thu,  3 Dec 2026 04:11:27 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jg1Qj2pm7z2xLf;
	Thu, 03 Dec 2026 15:11:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796270484;
	cv=none; b=PqK3PD67srwGOAZ2SZ0MkY9ctm5QynUS5Lj6DG0LXp5o15Qb730hfkk1/DynnTPOrz7IbwEssL5Qxc4oiZtW40yClJAu+94Hi8LpDhTD5POxZN6nBaqtNwZXyeDJmTtHeEY5kH2jDhzT9w8X0vYKwbaaNh3pzqXc04H82l8L46Jvt2zXOArAGt6Ig56v06utjHm204QN9VodgqTcn+0tIUyfVLQ40Hv+KtiWs+i7o3ocwCLyOYYtQXNbelH7hti/o7QLIj/K1/anEJlJh50eOaWT4wlHaqv/I4Je6xvjq9v7YX1f3NlcnJC3Stdh5cr0YWyWV3FKLEZEbLc8YFpfug==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796270484; c=relaxed/relaxed;
	bh=O9ATpPrFobm3fyLixNLHXv2n7cgyWuerGxAi2CIhu14=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=BjHGT+aECU3pmQS88xDfHpkIKp1oN1a2N7KvVR2Zc0bxBt875MK5ZvWNxyJcqqGDqB+8Xm7AL1aShQ0KZRT/mWYVgzJlIrfrY6Mj3AWf3oFylmVyX+GW0vgu3ebRzk4hoqv0vbE4H2PVi/PoyL57uloxn7klt9MJFFVuIXgO6PJvbsgk+VMM1U8z1lFzWJnRXLq7eBzHgs6v0h5Vqucn35RXyZZ+lE0KPCU4/SYd5Zh8edqJtB9YPhoyCYgzld5oEfOVgtDge3ZxdXHBf7umXpATI0/ES5RHTtjKU1XMt2MYihkRDDFJBZdUZHOjVaG67Uf8s5ZzTUIhDs9C4IEcYw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn; spf=pass (client-ip=159.226.251.81; helo=cstnet.cn; envelope-from=pengpeng@iscas.ac.cn; receiver=lists.ozlabs.org) smtp.mailfrom=iscas.ac.cn
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=iscas.ac.cn (client-ip=159.226.251.81; helo=cstnet.cn; envelope-from=pengpeng@iscas.ac.cn; receiver=lists.ozlabs.org)
X-Greylist: delayed 333 seconds by postgrey-1.37 at boromir; Thu, 03 Dec 2026 15:01:23 AEDT
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jg1C75dXtz2xDD;
	Thu, 03 Dec 2026 15:01:23 +1100 (AEDT)
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowAB3hJU76BBr_tpFAg--.18614S2;
	Thu, 03 Dec 2026 11:55:40 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: Adrian Hunter <adrian.hunter@intel.com>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ulf Hansson <ulfh@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	linux-mmc@vger.kernel.org,
	linux-aspeed@lists.ozlabs.org,
	openbmc@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ryan Chen <ryan_chen@aspeedtech.com>
Subject: Re: [PATCH] mmc: sdhci-of-aspeed: depopulate slots before disabling clock
Date: Thu,  3 Dec 2026 11:55:38 +0800
Message-ID: <20261203035538.67990-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <076d773e-85fd-44ab-9665-2598b770b2a7@intel.com>
References: <20260616004953.3469-1-pengpeng@iscas.ac.cn> <076d773e-85fd-44ab-9665-2598b770b2a7@intel.com>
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
X-CM-TRANSID:rQCowAB3hJU76BBr_tpFAg--.18614S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYH7AC8VAFwI0_Gr0_Xr1l1xkIjI8I6I8E
	6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28Cjx
	kF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW8JVW5JwA2z4x0Y4vE2Ix0cI8I
	cVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z2
	80aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAK
	zVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUtVWrXwAv7VC2z280aVAFwI0_Gr0_Cr1lOx
	8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIF
	xwACI402YVCY1x02628vn2kIc2xKxwCF04k20xvY0x0EwIxGrwCF54CYxVCY1x0262kKe7
	AKxVWUtVW8ZwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I
	3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIx
	AIcVC0I7IYx2IY67AKxVWUCVW8JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UMIIF
	0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87
	Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZEXa7VUbjQ6JUUUUU==
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Adrian,

I checked the create and remove paths. The controller registers each
slot with of_platform_device_create(), while of_platform_depopulate()
checks OF_POPULATED_BUS on the parent before walking its children.
The slot creation loop doesn't set that flag. So the ordering I
proposed would not actually unregister those slots before clock-off.

Please drop this version. The placement of the platform PM callbacks
is a separate question; moving them wouldn't fix that mismatch.

Thanks,
Pengpeng


