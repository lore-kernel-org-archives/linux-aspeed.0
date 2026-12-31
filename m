Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98EA1606A69A
	for <linux-aspeed@archiver.kernel.org>; Thu, 31 Dec 2026 14:15:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LO/oAne9
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k0TVJ4yr9z2y2b;
	Fri, 01 Jan 2027 01:15:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::102b"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798726504;
	cv=none; b=O56BFc8NAgdhUDwjlZYdUAwPv4LCGwlibgd8j9+5lPuGr1peKqwjtiI16yIZ4OasvXSh4/6XOzttzUusFSca8RXWj6tFAihUtmZnDpomR9ECL0rwXKDcmM6MJNriJqX/Yh7kk+MCDC2vg0d8SXWilDUvj1mk2Eb/4gq4WG44XKyeBTK+R+me0wtQXzVlfoCkLKJ+EuKmSo22V4ZOl9Ojqbt1fP4Tmestagu4owRU0bWTixnhyIWUkFVZtogrLdoRbQA2qjPhNfBVc+mKb0hDWNuhoh1PROg6paZ8OjkIfqHrwOWx4vJ9iTskUGO9wg5R1YZhxnkqZS0mYZr/s3VSPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798726504; c=relaxed/relaxed;
	bh=ERPqsCnjbbCfiUGk2TMymEExOjMLJF4vHo8/F7MKvmw=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=AVl/R1nPMY6lnLVWZhbuRPTklPj32bwGj9Z+rXdwSUiWhhbCWkWwXnU9VhbIeHowxlitTFdI1CsEVUF66E6b8HqmGUypwE8ZRNX8Puc5Nvycmnu7zs+sDCfZ1te/D9aeEC7Ug3hySpjHoDm9WsEwo4xJNn4o6A3AwDOfdG/dsm8g2qU0YvzCCOnjwutfmXtRSGQNAVrdOfRyemeg/rwxlfv47dezOBxcCo32mavHFCM322UJ3oLRwW9gY9y28GDjeW+A6zumCCvSBXcoNyY0ubVz8qAm9DNCbxxHundq0rQ8g5jC0Ahsho9SEpRUkcHsQH+j6w7mYOlJZgQxbj8erg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LO/oAne9; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::102b; helo=mail-pj1-x102b.google.com; envelope-from=peteryin.openbmc@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LO/oAne9;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::102b; helo=mail-pj1-x102b.google.com; envelope-from=peteryin.openbmc@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x102b.google.com (mail-pj1-x102b.google.com [IPv6:2607:f8b0:4864:20::102b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k0TVH4NYXz2y2T
	for <linux-aspeed@lists.ozlabs.org>; Fri, 01 Jan 2027 01:15:03 +1100 (AEDT)
Received: by mail-pj1-x102b.google.com with SMTP id 98e67ed59e1d1-3bba3c1e0ccso3501094a91.3
        for <linux-aspeed@lists.ozlabs.org>; Thu, 31 Dec 2026 06:15:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798726500; x=1799331300; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ERPqsCnjbbCfiUGk2TMymEExOjMLJF4vHo8/F7MKvmw=;
        b=LO/oAne9YqvBiskLGyV8hGelgBo+59/ggw6xr9Vju8EtPdcvzanOR9IxROSHYTOIyd
         aU/0VFvMkocikL4agXfCWiwZ4o0Mb89EtLQ7XVXyRV56wucSGk1xvLfXW231w3+oj0zJ
         SLmhiX9zMyYHXQQCBrk+HXvcZr5Xk/JAdevKryt7ZX3cpBUbtratQwOvdF6fvZcveOz/
         7yCYEezjmQZrNmWx/bCtn+h/9FizIWzVqpflnapoAbklgI3lWwMDSkviovbl9NaMBVA1
         DpEpqMPAjc2uzdb8vzyJrw8eRgfo8JNAA7hHecuRtXS92BrJPF11K1IeW/bmbeGi7eSF
         8uSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798726500; x=1799331300;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ERPqsCnjbbCfiUGk2TMymEExOjMLJF4vHo8/F7MKvmw=;
        b=rgA1YZwH8scfA9AEHFrhIvqKP2qFzqMDU5jgjm5NDuufQGPCQq9seLFE/Cqu5JegXR
         dXgpGdxpGAR9C2C8x8PLFxhqaPsbKtfxepYsW422cqLpjvpGTeQa8/tDKKLewuY1IxyC
         duDP49YC5ZjgTXyJJ9kK8qsXFY1CGUOjzWr/hVD3I+pNGVAkPs0tq9lYXs971DdKDefT
         HL0a/jJPyGE2LT7A0rXUOjkIb71lV+WHm4D2fykISganBDy/Pjl3BgAFEa+v7JK5M2Aq
         E5st0mfrgubMwKU02qW7VMTZE39SLIEpnIJEa/NDj+MvvPKiPP0RL0ZHsZ93PVbDtzOu
         sM6A==
X-Forwarded-Encrypted: i=1; AL+hErH+7poUdnDP1YhAPei+RWMQBUf98mpfv+kz7KLYFIbaKntRlpwcocoChXgjIsMCp7Pcp1OjknITtsYf62k=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEgP+sgQ25ECFZwdLtYkdnisakfKM0tJne0vV3oKoGaabJBZxSd
	IFfwglyMe45kuZn3uGWnBJ81XqaZ6/qkmrUsg6es8Vb5fUpZ6T8MA8UT
X-Gm-Gg: AZFdTZdxWnjClyjLURXscUoSfWhKQomu81P+gG102zkKi/8af9goFqr1DPtoiWMAwK2
	Qd283Q3evmJr9SSg4onkA1EZtTCAqpsRCr6mduWLznW+ZeQTHkBjoiAb66/Eo7LXIus4r4CFzvX
	OHfWSVeMwhxd4/y97cv7wqfq7dS/SPvF3qpeprhvmNesGSVSvqSDCnxzRgEgvYnhDbRVaDWLmxf
	37BHCfSYl6mIHXBH1Nkvwy/d7wnYGF3nAx+d0BGQNIcMz7UajiSWBTx56XrKhNF/XXWaEdBbLfR
	f9rTQ4FHo+ZWrSx8fDF2uxbibHanm+T8mzrRb69B32F0dDdgsUglLbH4D9h1/sIdKmuo9ZJSB9Y
	pD/DbIRyEtuJnCvZK5aesvtL3T+HgITEOvPCIfykaWYIowhWomFqsnZQA5z/pOyyvxBx2V35Eme
	eHY2ErpL+jHx4W//SgtYB6yGyHKc59ng3if6+Oz2yWtAw9G6l2yXyq2NS28RG/U9hERP+on/tGE
	XpEJOFAxBSm3mlwqZTo3ISdtHPdJ5V50aCB8TGwAqLN1Oy77DBdE2p2CsUWnbgeSaNtHzbStUOu
	f7AuN9E0v3dbVrmPh/HfvAPOOxm5LnS64QPPj8uyTwQfoOTFU0zNUnR46lZj77romB355jaAZv9
	qGjbKoWR9G0sNM5CIEI6iuT7NOOh5VfsGZ21iSYQlkR6Pfw==
X-Received: by 2002:a17:90b:5210:b0:3bb:ec78:d09 with SMTP id 98e67ed59e1d1-3bbec783a45mr19302486a91.36.1798726500070;
        Thu, 31 Dec 2026 06:15:00 -0800 (PST)
Received: from peterbmc.dhcpserver.bu9bmc.local (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm58087308a91.15.2026.12.31.06.14.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:14:59 -0800 (PST)
From: Peter Yin <peteryin.openbmc@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Tan Siewert <tan.siewert@9elements.com>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Peter Yin <peteryin.openbmc@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>
Subject: [PATCH v2 0/2] ARM: dts: aspeed: add Facebook Baliisland BMC
Date: Thu, 31 Dec 2026 22:12:52 +0800
Message-ID: <20261231141254.3381544-1-peteryin.openbmc@gmail.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds device tree bindings and initial device tree support
for the Facebook Baliisland BMC platform based on the ASPEED AST2600 SoC.

Changes in v2:
- Patch 1/2: Add Acked-by from Krzysztof Kozlowski.
- Patch 2/2:
  - Drop redundant max-speed = <1000> on mac0 and clarify rgmii-rxid
    comment and commit message per Andrew Lunn's review.
  - Rename standby-power-regulator to generic regulator-1v8-standby.
  - Remove unused mac2 RMII3 node and conflicting GPIOC0/GPIOD3 names.
  - Switch i2c1-i2c15 clock-frequency to bus-frequency for i2c-aspeed.
  - Add mctp-controller on i2c4 CX8 NIC mux child buses.
  - Drop idle-state = <1> on i2c-mux-pdb to avoid mid-transfer NACK on
    downstream linking board CPLD.
  - Add linking board LTC4287 HSC (0x46, 100 uOhm), FRU EEPROM (0x56),
    and two Delta Q54SW120A7 bricks (0x65, 0x66) under i2c_pdb_linking.
  - Relocate fan board and linking board I2C aliases from i2c20-25 to
    i2c60-65.

Link to v1: https://lore.kernel.org/all/20261211102821.1874867-1-peteryin.openbmc@gmail.com/

Signed-off-by: Peter Yin <peteryin.openbmc@gmail.com>

Peter Yin (2):
  dt-bindings: arm: aspeed: add Facebook Baliisland BMC
  ARM: dts: aspeed: baliisland: add Facebook Baliisland BMC

 .../bindings/arm/aspeed/aspeed.yaml           |    1 +
 arch/arm/boot/dts/aspeed/Makefile             |    1 +
 .../aspeed/aspeed-bmc-facebook-baliisland.dts | 1245 +++++++++++++++++
 3 files changed, 1247 insertions(+)
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-baliisland.dts

-- 
2.43.0


