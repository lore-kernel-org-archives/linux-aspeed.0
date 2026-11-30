Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F14A606A31C
	for <linux-aspeed@archiver.kernel.org>; Mon, 30 Nov 2026 18:39:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=VZ4CAiYz
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdXqr6V1Qz2xnv;
	Tue, 01 Dec 2026 05:39:36 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a01:4f8:201:9162::2"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796063976;
	cv=none; b=jGZpYH97CA8MQyWv4tJhxySqaY6XhSnLAaXDCHudTeRoMCKvxOsuDf8HFQ5RWDFrjjUqObHEl/PnvBfyflg9ewJqSD8CPMGhEXvCMFTyaBE9fE2qW9CYbC52Lb5wigwcppCrSuSzYgVGuIHowbt7V2mmOfKEUnEYi45v9kc1GZ27jFC7cPEMFf57mb+SDRNPp7vXvYQrkU/wzgDNvmQ7/IDD6UPgCzPZ6z0wWWBSxjTesXN+rMppCAnnqxY8TLCOPDiR/nqaygThAk7TF361/ePW5xHUqPNhEDyUl9XLuMmmGNZTPtxologLzhrmG7JTWMdGVIqDaayoBF7nzkRCpw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796063976; c=relaxed/relaxed;
	bh=O5rr0hHaL9FbyHSxlhuzh6O36t565UC85sJy1SQoIRI=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=OcogycVKAmcY+IjtqfdOX8GmawmmizGZWNgCKeaecqkBqX06ldRAUjN1eGDh7mCVsJz3kO3Sd6TnlG4pOpcGmXzXWeZmAiklI1i5h+g2+nVCJgybBHbDkM/PYg6POIz3z8R2FvIa2egCrhwaOtKbZKD6avxwGOBWvWISO1mqMBbFbsu50/SJE1tVk9IIlhDprvG55u2ysDEbwBSriok6T/TV7CQnaXDksuBgl0Ix9PlLWc2l4AobIj1hLV+AHVqC4ZJjPtAhQOkWCN9EwGRe20vGWeLVb0LLyBoDQlUJs7u5fIOXvG4dH4enJGsi0W1YBBnVYBHOP9c4gnPdfMVZyg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=collabora.com; dkim=pass (2048-bit key; unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=VZ4CAiYz; dkim-atps=neutral; spf=pass (client-ip=2a01:4f8:201:9162::2; helo=bali.collaboradmins.com; envelope-from=nicolas.dufresne@collabora.com; receiver=lists.ozlabs.org) smtp.mailfrom=collabora.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=VZ4CAiYz;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=collabora.com (client-ip=2a01:4f8:201:9162::2; helo=bali.collaboradmins.com; envelope-from=nicolas.dufresne@collabora.com; receiver=lists.ozlabs.org)
X-Greylist: delayed 504 seconds by postgrey-1.37 at boromir; Tue, 01 Dec 2026 05:39:35 AEDT
Received: from bali.collaboradmins.com (bali.collaboradmins.com [IPv6:2a01:4f8:201:9162::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdXqq2BpHz2xL5;
	Tue, 01 Dec 2026 05:39:35 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063465;
	bh=VgapIyMcSEB9jqoR/CzcotryKSjo+WjI79eMBcistCs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=VZ4CAiYzs2pYI0Q+FAQdC8t+RtJoon6siSaCXDMvmfrLBB0bhLZbYrF8OA6u3xhCB
	 kh3k+St3RnDinzf5RtWKVzzbovpgb63SnbClpDWfOAQbbIzOuNIeKdFH2azksHYB4e
	 yeTwkgjFFh9lIVR+KKK4EakrHl5SI709g0dLo000RuJNJo5ltjJg1uSIan2Fm75O0k
	 HQkjjI2h4RiqdQsmn+rfKcEr2Pwgf0wKAetlUMWvn3rfNaJqmnYslZLVLZFy3T4xXr
	 P/r9dtGpSnnT7qhXcbliAh9OFFtgcEG1ZDq0fr6MsKJC/WlUJmctciVhSLTKN/TgXk
	 0zSy6odRTxVeg==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 9553C17E151D;
	Mon, 30 Nov 2026 19:31:00 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Daniel Scally <dan.scally@ideasonboard.com>,
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Eddie James <eajames@linux.ibm.com>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Minghsiu Tsai <minghsiu.tsai@mediatek.com>,
	Houlong Wei <houlong.wei@mediatek.com>,
	Andrew-CT Chen <andrew-ct.chen@mediatek.com>,
	Tiffany Lin <tiffany.lin@mediatek.com>,
	Yunfei Dong <yunfei.dong@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Joseph Liu <kwliu@nuvoton.com>,
	Marvin Lin <kflin@nuvoton.com>,
	Dmitry Osipenko <dmitry.osipenko@collabora.com>,
	Maxime Ripard <mripard@kernel.org>,
	Paul Kocialkowski <paulk@sys-base.io>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	openbmc@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-mediatek@lists.infradead.org,
	kernel@collabora.com,
	linux-staging@lists.linux.dev,
	linux-sunxi@lists.linux.dev
Subject: Re: (subset) [PATCH v2 0/6] media: Use devm_of_reserved_mem_device_init()
Date: Mon, 30 Nov 2026 13:29:44 -0500
Message-ID: <179606297686.348956.5101815177909265989.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260902200703.2016410-1-mukesh.ojha@oss.qualcomm.com>
References: <20260902200703.2016410-1-mukesh.ojha@oss.qualcomm.com>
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 03 Sep 2026 01:36:57 +0530, Mukesh Ojha wrote:
> Several media drivers manually manage reserved memory lifetime by calling
> of_reserved_mem_device_init() in probe and of_reserved_mem_device_release()
> in remove. Drivers that fail to release on every error path between the two
> calls leak the reserved memory region until the driver is unloaded.
> 
> devm_of_reserved_mem_device_init() was recently introduced to tie the
> release to the device's devres lifetime automatically. Convert the affected
> media drivers to use it, removing the manual release calls and any wrapper
> devres actions.
> 
> [...]

Applied, thanks!

[6/6] staging: media: cedrus: Use devm_of_reserved_mem_device_init()
      commit: 0948cdb2ebfd7359f9f670341e003017a7323ce5

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>

