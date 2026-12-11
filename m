Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9C2B606A684
	for <linux-aspeed@archiver.kernel.org>; Fri, 11 Dec 2026 10:30:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jwc0mtqm
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jm5SR4lTMz2yYY;
	Fri, 11 Dec 2026 21:30:31 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1029"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796985031;
	cv=none; b=Oa6HiYxfj1lfJiGCuzpMDfCAeFStITpTJVDv9KEshgH3PU4bOrLDupMbJxxZQm5lkAjoQt9yuD3g3A3KpX4UH+nfaF/n2bLQf6CD5W0nvktrgWXrJdLF5gQT/1vj7K/0+gkb3Kbd7wXG2/sZJzKw1956VJngF/ONfZanqYAiqRzPYNYckJBgnRADbIJ/8nLiuq+Ph6kgEIj7duZ10nc2F19nS4VlBtTU8Z/WP2VFbYGvA7gKvwRYXY7HewTs/1cPL4v2DkGBbdl5l6L4L0YhVri3Q97MsDd5QyHEO0eUShdtEAHmUmtHKRWa6/zgmuqWa7AMM4P1FRGfhyGf0kZhVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796985031; c=relaxed/relaxed;
	bh=L6QynAhwPm/ehpLhj7VQkdz7m9cvcrtkubdZZGH+Gvs=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=dhfIeEtjl99bieVc9FvMKsblVtIDA0UxNR5JyjJw0V/xxzPuGze8fI0TLBxJ7/mnOE2f1WF3mqDSusW85tU4l3a7dGaYJvzjkD4JktwDPPWmtLPzScLkVJMHlggO5FGhDVeJMaP8FyZH5Sf2qgvrl+Ess9rKtZqflZCPowYdOd7idgGwIsC9upU0YS8+4DCFYkgXJ1cKoWeGMEahyrLpiX+9r4aQjFggDyZoJEPa01aQoKR0hV2d2O3x5X77oslJ3z0Pgk8L/0NJsrTIXV4T0eWGonNMoG+g0Tr1dOsZtjHSktKzCyCamloquKyZhT/O04GJ+NfX5avI00O98Tvodg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jwc0mtqm; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1029; helo=mail-pj1-x1029.google.com; envelope-from=peteryin.openbmc@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jwc0mtqm;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1029; helo=mail-pj1-x1029.google.com; envelope-from=peteryin.openbmc@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x1029.google.com (mail-pj1-x1029.google.com [IPv6:2607:f8b0:4864:20::1029])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jm5SQ0lthz2yVF
	for <linux-aspeed@lists.ozlabs.org>; Fri, 11 Dec 2026 21:30:29 +1100 (AEDT)
Received: by mail-pj1-x1029.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so530079a91.0
        for <linux-aspeed@lists.ozlabs.org>; Fri, 11 Dec 2026 02:30:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796985027; x=1797589827; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L6QynAhwPm/ehpLhj7VQkdz7m9cvcrtkubdZZGH+Gvs=;
        b=Jwc0mtqmEzH6KwjdbTcgzNdK9RyejzT2087X/Y5c1NZS0dIEKcZZZOnfyRppDWBDWk
         c5pxz4Wl/bdBpBFI7E11oZ/YWh+4EostEYNwzyQfRUu7pxv8egJOUXikZX2xpOTaVuFl
         qlbLVQzPz7LV99wKVr2k6e9OV3qALki2zeSOIIblFL7qy0GYpZq54IhGBKZvMZ/ZXk+d
         nuE+QwXSDRkJts7rqa0hpwOy+EVVMuU++Ph+R6AlEPE2dpWhdnqw1uFYlU7gx0GH2d31
         i0f69HvdcJV0AAaSIFb0ri103loSSRUxn5385+D8xtOHkcXE/UVY/jYpgIgmzu2+72qG
         k8Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985027; x=1797589827;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L6QynAhwPm/ehpLhj7VQkdz7m9cvcrtkubdZZGH+Gvs=;
        b=UW/cbPA110MmIEAllddjDslN5qwuEyJJPV6kxDr64V2QKVqLPnBEXGbohUst/7Bi9n
         D5WyuT0raU6vkLZ6q6yjgwMuP47zFOjR3eKim3RKC+HG/7UGiZN9RpvxuwvNRvLTMQLE
         XjE3adnXVeKWsq8BHlBlf8hBFfRo45bLdiAzp8V8GIp+JJHD7P87qKfGytO7Dmyk1X86
         sBzRJI7o5+op2T8TO1guPl4fNfjQHNnWj8V1qViXcDONuVZ6uF/GqPiqv0wCPTk3HruE
         GLHJRYPIKp9Ve0WEoKPD8Hy7y2NtxiSUlF6Sfg0e9jHkCQ1iShetuDyQtyaHrWvQb8zy
         Amkg==
X-Forwarded-Encrypted: i=1; AL+hErEwHqOAo2xkZwjL1Vx25TnkRoSpzWwDSaKJmyh2oGQLSx6qO08FOXXstGnRwjZp3DhgVON684L00SpWVEw=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHoDPEd6WdOMDQQumH9BJbFERE2IGBAcfaD7N9a+sOo8+7/U3FH
	vU/ndr1g5klXONP+4eBXcI1D4wHsKOv9THtFuDQpSxBWYM5N+AMI6Jhn
X-Gm-Gg: AZFdTZdYN7rGWDRDfTe8gpkVs0qnnVIYWKU9HYn7XcvLWKTmK8crX+yjqZ7LszZsrHc
	1tPF4hWMFZ3MSZs17e3JWg9kp2kw1NwXAzm1iC3toPyfw2ImcEThbnlu+a8USrMt05xp70YDzGq
	a0vhgsnep7p7zKeEJAqxnUrcTVPZnPlM1/nYf+DYnRI5V6UM/Kn/sjWK11WGMOhPKyAO9W7mH3j
	av826kw0pL4+icn8wPx1Li3zqZeuocK0CX/UBlq4lTJNVaV/XBFehTXu6auc7z5y2ZeAhEH8y/4
	haerFk8iO81VgRdCLt8t9+878Btmc4mJnrw5GyIFZh0Jr2pqSrrcX9N0QAj5mHwRojgb0OzfIN2
	DIxV7TxTfsSmA42FlwzDHNkjLJI6mM5DxXPMouEJGtZivvv9c0mmSs+d5dZsyf1337tf8M99b+K
	H+c6HQGPpC4lB2JmIzii/E7l4vtaw4Z1vqEf89sAVSU5gF4gtVA21TNU5maSOV0BaYb0rxVEtBT
	BjoTN4ykTjt1Fvlq7CHBzQTdPACHc8mQHvPujqR21DQmXCwdBnb/bwRsYORk3UeNErqny/ArWai
	LenVZVFRDBB6Dxh80t64FfWUI2vaZ1HAsZi9fhqmaBvcUUoAGh/TZDhs6Iv+hCnTuRZHupFeL6A
	5kKK3EkZvjTXE6KGmRZ7b7aBbcTxgGoXxTDH9mZo9A9JyhQ==
X-Received: by 2002:a17:90b:4ad2:b0:3b3:fe22:2745 with SMTP id 98e67ed59e1d1-3b8ba80dcecmr1890612a91.45.1796985027345;
        Fri, 11 Dec 2026 02:30:27 -0800 (PST)
Received: from peterbmc.dhcpserver.bu9bmc.local (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3f2333sm1953004a91.3.2026.12.11.02.30.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:30:26 -0800 (PST)
From: Peter Yin <peteryin.openbmc@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Peter Yin <peteryin.openbmc@gmail.com>
Subject: [PATCH 0/2] ARM: dts: aspeed: add Facebook Baliisland BMC
Date: Fri, 11 Dec 2026 18:28:19 +0800
Message-ID: <20261211102821.1874867-1-peteryin.openbmc@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds device tree bindings and initial device tree support
for the Facebook Baliisland BMC platform based on the ASPEED AST2600 SoC.

Signed-off-by: Peter Yin <peteryin.openbmc@gmail.com>

Peter Yin (2):
  dt-bindings: arm: aspeed: add Facebook Baliisland BMC
  ARM: dts: aspeed: baliisland: add Facebook Baliisland BMC

 .../bindings/arm/aspeed/aspeed.yaml           |    1 +
 arch/arm/boot/dts/aspeed/Makefile             |    1 +
 .../aspeed/aspeed-bmc-facebook-baliisland.dts | 1232 +++++++++++++++++
 3 files changed, 1234 insertions(+)
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-baliisland.dts

-- 
2.43.0


