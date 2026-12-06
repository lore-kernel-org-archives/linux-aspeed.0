Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 999C9606A684
	for <linux-aspeed@archiver.kernel.org>; Sun,  6 Dec 2026 18:24:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XTac1Y8w
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjDD92Kf4z2xLq;
	Mon, 07 Dec 2026 05:24:57 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::132f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796581497;
	cv=none; b=C3etMZL7RmG4UPTYvnHJ4WxSYou116AfS99dWnGcmHaB/+V7Hq/wah3zgcs5Nssd2+PhQkng2bmLn5alwpoiMf1CNTt9irJ00JzXFxNtSP2r+DbgIygiE+hnPpj/weo8wZ9tSikXmQwWqFACCCkro/qabYwQ7MRuhoyPqUCSQYbV0kUJ3CvxFBYh1RJzMvAh1gm6uxWVTGIS3I9QyAb+35z1CicjlMa03xiHRDt4970s1SWVxyOUxzt7qFD697EKfmGxeRwzArIralVOo+7BmK53oYjESu/ACJghPtllX7EowLwwzVIvVsoF0yqXvQ+vdyTKTeSs8HiOuADxLLNHyg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796581497; c=relaxed/relaxed;
	bh=b1qCBNpPrF96AVUvtYxlcpCaDnSRQF9zaJvf4DR4msg=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=VO/4A6bVo+8INHuaRrb9fMe3p/IjaWISYGCeGsNTGe/NaaYBd7cxrnbbUT5GvbQy6LMz/l+KIzX43+hdKbktfZgAfa+N5Uk9VBZfoaJVj4dgKE25aTYiQ4e59ceLto+OhUIUDWOyl6QK74lC/EAnjjnzkT0R7c+BKS4bpNFCe1NO5k+YU6NMe7MleRGshSXiE9RHiZmhkku15aOTdUHqD470b6wJ0Hp9Mt++LSTHX86rmbVXkWy7IHBV84jrwSy+SQCiyCLODvdBgyDgL7UajR3JexYNpqevvVXkdEE9iJX+/T/OqTxPR8ltYa3NorBC2sG43yuS+/zXlYUA8LJMRg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XTac1Y8w; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::132f; helo=mail-dy1-x132f.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XTac1Y8w;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::132f; helo=mail-dy1-x132f.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x132f.google.com (mail-dy1-x132f.google.com [IPv6:2607:f8b0:4864:20::132f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjDD847hHz2xDD
	for <linux-aspeed@lists.ozlabs.org>; Mon, 07 Dec 2026 05:24:56 +1100 (AEDT)
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5789065eec.0
        for <linux-aspeed@lists.ozlabs.org>; Sun, 06 Dec 2026 10:24:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796581495; x=1797186295; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b1qCBNpPrF96AVUvtYxlcpCaDnSRQF9zaJvf4DR4msg=;
        b=XTac1Y8wjMZXEOYl9kP9vEhyRBrrddkQja+etsy7Kf7AAtgj+FEBEyoYxG7geSWFK3
         eaxN0NtkYXteLrhaFb1B8107c8IpG7NrrvYFK+j2Dm4mrsNcQHh545lUKN7lfViRUP/m
         rBEkZS3SMWQ7WRuvqqQmxB28P2OVPTcyG/ldYHhGsTtdhHlLe1HthYRxtJaN0Q9uXnJ+
         0Yt9LrjxFQpWHFOdKcutVQc4Hm0aWtlkCaMUhuuXhZwIch3JJP1FJ2TGWLF3hHq1O7ok
         CAFluiht/v1gcxQT8FRtVzNMaT5a024Cjqlzg3H6CVVniu4W8h/PZay1+3v6TI47mOD8
         l8Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796581495; x=1797186295;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b1qCBNpPrF96AVUvtYxlcpCaDnSRQF9zaJvf4DR4msg=;
        b=ScQ+5AvF1KgpmVBCO3x0xVlQ7KeNSZfndD1mSM/8CvFl+iK7L2LpqkfAAtQWoxmE6z
         E+LKqUhw2t1kvNFKBPuKSradhrSyF5y/aiRk1QKA4RxqakSwRvbXO2ff/dC5svT04P8G
         orBMWWiddRgI4cNhj+pva4KP9qOiHK7mhrDPQUZOEqjrIGD8aGLyKxeAE2XWNIt42C5G
         EVzL2RKN6gvRqmE1PSgppJYtGkCgWVelsa5Vz/VhMnlGMjEqR1heYyRzmWZq1Zz3fHja
         JC6xIGcRtBpvKn4P52YqicASnq3c+rXUyFKxNzwMI1I9fASqZIY2H/sCRGkSfy0v9jFI
         MKbw==
X-Forwarded-Encrypted: i=1; AL+hErHWcNKgdudN/q8OH3mS46MqgYemd55QpFkj4JHiFioQ6rcs7eL7HC+/lLWLmu+Ck68Nw5TguWMOz4hEABk=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHtNn4sSV+Pf733VI5mh6IT9vO5BG0/wTHzECVSxZxYOt0SMJvo
	5IlQQi9tBwmFwlWeEWGXogZQRqzMFGNnNL+qbC7yp2lzFGbHuyAgV7/V
X-Gm-Gg: AZFdTZc/b/OEu4VNFZESor3MhGmc2RGOHDZKilTfkzBqp2izQpkmD4eRGMlOZTbMrIv
	ju4/eCq1RvS2l0qniV0j0dAhDoS2Db8N3OVjo9E4A74s4HlqwYQmtmGVPl766hEMNLaCwOXcw6L
	/Fp87yVL/I72gDC+bIU4OdYOPdqgU5IyKaY/L1zIjhg9iZKJgIdPFmpBNbpu39KiVDCEstK8cw3
	pUTELxlJtIpwSrVf4ywkrvjnReaxkUQvJ+ZYk+S32OR73Pyan94A2i3cZitzH6voHO/K3ayKZt0
	DXsGThMn4/+oMTvb5tkuBchSFfw0yLW1BSDIJio6O8HKB3U9wg2ZktpFVj8gDhpH81O8rslNT86
	tqcz+IEyr3iiQrGq4PuzIT6Xy5hOzj3vxB1vYLJR8AMFzLY8+CrKOqzELVokXiEafWMICOsoNG2
	znYyCrSmrmh2IT3Dw37IwTGY0l8YVyWDEqAWVXIF6xNdrSXB3an0sMwFbcZIbJa85XhVVD/qu2+
	DsRPCuKZIrdkJScnysiArF28B5vKkZqRBxI/Z9rkhDrhHBEIX94gWWwRCS2y9kC17RWP1i0Mr47
	OxRxgz7NbcyLw17uj25asN7CSqruUGryJN9+cHn2jkPm0dQ=
X-Received: by 2002:a05:693c:8843:b0:381:c532:3d88 with SMTP id 5a478bee46e88-3875212ff71mr9425800eec.23.1796581494501;
        Sun, 06 Dec 2026 10:24:54 -0800 (PST)
Received: from debian.prasanth ([103.175.135.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm33301315eec.12.2026.12.06.10.24.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:24:54 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: linux-remoteproc@vger.kernel.org
Cc: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Shuah Khan <shuah@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [RFC PATCH v1 6/6] ARM: dts: aspeed: Add opt-in B650D4U SSP lab DTB
Date: Sun,  6 Dec 2026 23:53:04 +0530
Message-ID: <20261206182304.105150-7-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
References: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add an explicitly built lab DTB with a dynamic, no-map SSP DDR
reservation. Keep the search window below the CMA ranges observed on
the B650D4U and let memblock select an available base.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 .../aspeed-bmc-asrock-b650d4u-ssp-lab.dts     | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u-ssp-lab.dts

diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u-ssp-lab.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u-ssp-lab.dts
new file mode 100644
index 000000000000..c4f96953fa3f
--- /dev/null
+++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u-ssp-lab.dts
@@ -0,0 +1,26 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include "aspeed-bmc-asrock-b650d4u.dts"
+
+/ {
+	model = "ASRock Rack B650D4U BMC (SSP lab)";
+
+	reserved-memory {
+		ssp_memory: ssp-memory {
+			/*
+			 * SDK window size and alignment. Keep the allocation
+			 * below the live board's video and graphics CMA pools.
+			 */
+			size = <0x02000000>;
+			alignment = <0x01000000>;
+			alloc-ranges = <0x80000000 0x1c000000>;
+			no-map;
+		};
+	};
+
+	secondary-service-processor {
+		compatible = "aspeed,ast2600-ssp";
+		aspeed,scu = <&syscon>;
+		memory-region = <&ssp_memory>;
+	};
+};
-- 
2.47.3


