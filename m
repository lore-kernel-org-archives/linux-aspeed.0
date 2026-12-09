Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45E12606A31D
	for <linux-aspeed@archiver.kernel.org>; Wed,  9 Dec 2026 04:04:04 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkhzQ4VPKz2yjV;
	Wed, 09 Dec 2026 15:04:02 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796789042;
	cv=none; b=E0+hbZqXYQnc9CGQxre/tHvyMapgcFglALV+yvW+rFdBWC0CS1v3u6KJMr8i0rh7Gp0LaopkF5NBc2KecMbElg8i264dWviDprKYT2lGnIA8Z8JsEktOIhq+g464x023vPncrApnPwcF9ik4TaDAARyTZR1/rOTIc5TxHj7cLv51R4sqJ95I7anr5swXkRn+WSJaZ7vI8PMIBl0qpJXrEANsdAxElv5/oT8f8p0I14yZSe6tbkDc/FOFMgPlkVJ5Auvx+/tpuXCaqawL/smyzo0Yd6yNCJJUyWkjr+At7e1MB0+iv0SkJvqqKlWyDsz8I/xBQTU2WkNoxqQF+if2gw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796789042; c=relaxed/relaxed;
	bh=46dlLtL7dGtVGCFycjcY3BZ+QtrUJMa46nKD5e8FBEo=;
	h=From:To:CC:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=ZtvRejFhJ+FUUsP05c4MF45RxZKzcyXnAJ5LsYlI5xqTt0SnLvNdXUnHAlh9IxFrH5/ez+RMsOY7WRtjf7hPxHqfyluHxyh37UlyCv/mqbHtq8g+p1+uUJ0Z354OY377AjSSOhv62RnFhFJSK1nM/WaCxhy8VNJ9Lz2FxpvHWEKtSFeSxJg0ZafW1OtrOOoDFZC2Ael1/B9xue6Q9N99mAUmoXMwSFKr1rs/8cpqWKsBAmXUZfmqgIT1jCVLdMTohf45Aol7vMWy8UF1bbdVNxT0onsStPk6EXgvVMo9oOkzD79XzLrdCFuIaOGkRYAmPb84EJx9oYFSNtB/NZqeHw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com; spf=pass (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=joe_wang@aspeedtech.com; receiver=lists.ozlabs.org) smtp.mailfrom=aspeedtech.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=aspeedtech.com (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=joe_wang@aspeedtech.com; receiver=lists.ozlabs.org)
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkhzM1fQqz2y7W
	for <linux-aspeed@lists.ozlabs.org>; Wed, 09 Dec 2026 15:03:58 +1100 (AEDT)
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Wed, 9 Dec
 2026 12:03:34 +0800
Received: from mail.aspeedtech.com (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Wed, 9 Dec 2026 12:03:34 +0800
From: Joe Wang <joe_wang@aspeedtech.com>
To: Liu Chao <liuc63@xiaopeng.com>
CC: <gregkh@linuxfoundation.org>, <neal_liu@aspeedtech.com>, <joel@jms.id.au>,
	<andrew@codeconstruct.com.au>, <ryan_chen@aspeedtech.com>,
	<billy_tsai@aspeedtech.com>, <zhugl3@xiaopeng.com>,
	<linux-aspeed@lists.ozlabs.org>, <linux-usb@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>
Subject: Re: [PATCH] usb: gadget: aspeed_udc: fix u16 truncation of descriptor lengths
Date: Wed, 9 Dec 2026 12:03:34 +0800
Message-ID: <20261209040334.1677933-1-joe_wang@aspeedtech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261027024029.1310175-1-liuc63@xiaopeng.com>
References:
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
Content-Type: text/plain
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Oct 27, 2026, Liu Chao wrote:
> -				    u16 tx_len, struct ast_udc_request *req)
> +				    u32 tx_len, struct ast_udc_request *req)

The u16 truncation issue looks valid, and widening both tx_len and
total_len to u32 makes sense.

However, as pointed out by the Sashiko review, this change exposes an
existing DMA descriptor ring wrap-around issue.

I would suggest limiting the maximum DMA stage size as follows:

    descs_max_size = ep->chunk_max * (AST_UDC_DESCS_COUNT - 1);

Could you include this fix in v2?

Also note that according to the AST2600 datasheet, the maximum transfer
length per DMA descriptor is 4096 bytes, rather than 7680 bytes.

This has already been fixed in our ASPEED SDK:

https://github.com/AspeedTech-BMC/linux/commit/09b74a8c153ce122213dd8a121a5f25fa1ec1402

This should be addressed separately.

Could you clarify whether this issue was observed on real AST2600
hardware or identified through static analysis? If tested on real
hardware, please share the test scenario and results.

Thanks,
Joe

