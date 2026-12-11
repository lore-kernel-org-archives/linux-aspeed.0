Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58F12606A686
	for <linux-aspeed@archiver.kernel.org>; Fri, 11 Dec 2026 10:30:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hFFlxCW+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jm5SV0Q6Jz2yYs;
	Fri, 11 Dec 2026 21:30:34 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::102d"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796985034;
	cv=none; b=LBYGgPR34MPwl4xHP/7OpOwkiy8BQKUHDkxbXBdsPqYCFsWOOH5GurNjCC2J6GHO/ION4ipj9FjDDYHFdvyq6YwmxnpNffWOVmm6IcMhEharPq41SSZgSNV2O9RG6MK0EsOF6xgHGOKTkBQj0tMpivtKqyhQnJAwy5dMn6I4tXNzLET3sW6MWdEo2/uk6YsJq57iDSEYJeNZJYqGdU3REFjlkcUHVYc6zpa6x5Wp9ODzfplkEPFcqMj3L4BoypJVaPynIA1R63hTOUBErPUHsD1kXkq+P062YUHuVt7P9EYUdPH5G1fSUEz8CN38cT3Y3fS5mIGoJO0QtzO7l4RhEg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796985034; c=relaxed/relaxed;
	bh=3iuZo7Z4pWe3s5hKNE9om60Hgfk9YJD/8EdcDmY5c8Y=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=ou1L1qacZX/hOrRPlzq4pK5qaXoJxtEkcxCh/pc8xupqx5dAHmVOIaf/lbEWy+vSsRtT+foScNlDcE6bX4kCM5wwEEWoau2zb2xpDOS6miV9CzRD+onpjr01fLObRyeNEsITmV2xwZwQk2yzxTHRc77m+LkVLyn9MLdesYeGkCqR9mo3aTT8ZQHN4VBzayNVNeOqNKUjekJnqzl05G8vkyXqXpU56aspzJauWNPbv9S3pF4LqHR89LruHL/cVOap14aG3q2xZLtRmW+bl0uf6YVRxeTnP9R/djMpvn9sgCXaME2Pca+EAtwoi/WMu+BCOmdYPI0PpDGRKJUrndp13Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hFFlxCW+; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::102d; helo=mail-pj1-x102d.google.com; envelope-from=peteryin.openbmc@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hFFlxCW+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::102d; helo=mail-pj1-x102d.google.com; envelope-from=peteryin.openbmc@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x102d.google.com (mail-pj1-x102d.google.com [IPv6:2607:f8b0:4864:20::102d])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jm5ST1LrBz2yVF
	for <linux-aspeed@lists.ozlabs.org>; Fri, 11 Dec 2026 21:30:33 +1100 (AEDT)
Received: by mail-pj1-x102d.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so512133a91.1
        for <linux-aspeed@lists.ozlabs.org>; Fri, 11 Dec 2026 02:30:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796985031; x=1797589831; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3iuZo7Z4pWe3s5hKNE9om60Hgfk9YJD/8EdcDmY5c8Y=;
        b=hFFlxCW+QdbUwCFZ2ZJiGCTSbaNXRy2tj4e48rPg2YR3l0aVOflR0cVoLDNcGFitlf
         2GsbmkEykKwX7Xl3i+f2Es/YslR+stzXBzp/iQOe9cW5CYbl6zfEjML3bfCpt82ikr+L
         C/+S39csSbEikGpnzq60f206gTchrp/ZvnMSmVhd3Id+BuJvInjj4mN0CRH9ulsD8kzH
         f7xdKo6WhOg4uy9EQWyb63HU1EZ14lwGAOSf0eNwvIHeh2NOP5sQyeQEur5rmNTsOMng
         tFbTFznRYsSkNfLoAHYekC8+wOWURn4lMZxOBaxruj4FgZCJ5edIs/gZIod+nDGszmmH
         tteA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985031; x=1797589831;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3iuZo7Z4pWe3s5hKNE9om60Hgfk9YJD/8EdcDmY5c8Y=;
        b=D9eaFzVDBYYOlf5phM89RhPMFPUvoVM3U4x2IyJFjLNjbhoquCpeW3ngYWGlO2m1Ai
         yoti57S85/u3XQI4799vXgYD25p+IAXM6pZJGqwbup/bVXMR8iboPXjSOXqqKH6i/LVM
         yzuWXM685IwKHIZn1djYNrUV5n4GaaMXWDW9mDcAT1OF+e4yxSJKTwQw7rGflK2VOGvg
         zwE/f1a5MhF9yZHosuxwdr2fJFib8pPRNTwhu2GWwosDpZehmIqgPDMkX9KorKnW032K
         kdRnrAfkSWkK89PP4g+x0i99S9i1F+D9PdeeWXrDGcA2VYvUcCe+yuEjUsKFKik1pm/e
         zSZQ==
X-Forwarded-Encrypted: i=1; AL+hErEsakCiyRsjEpNJGffBxIZQrhy7yCDSAJqYtpV4/GK7WinIEuq0ZqNnuSdUjpzqmjtEGNZiEvsMPozXyhY=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGoaimZ5ss1obcSGUG2s9Wy/sr5SkEOsiOLw67/oRtgxA9bQ98x
	+ZjbOhKXgVFYffjCb1V2GGCTVlol9rl9pZWYW+Rpoif6CObD5WJaq9lS
X-Gm-Gg: AZFdTZfOkz28gjeC87B+TKD6ITXpQz5xSwG4QcMaC408CQUst6H6owLLbSp974vS4Kp
	nTEtedD0ZuMUUldXl9CX37xpYqIqQ0lbiAZSn+o4Uc6zBlUO2JG1xLvnVBcyV0//xWRk4TpXxlY
	B8e7k3/M0FF/xuk6s+NnwDEuBkgMNKDQPHZXRijA564P4OYpX6jkmA5SBrzEfdgEo7m3b4bWoiq
	6EVp3s20PUXpV4LZhY0uPppCsKTducYn9NyzBb8LcccsVJRAfuLpkyBikxztwaq/1HrSl+A/mRE
	vdzl4vKCDoPnXtDKVXc2aPFhntZPxtSF7LhehUENYigKnoW+cWS7O6p6WYS5lsSdyFSVm8A6AbM
	I7sBOQhzk3JZvlB5p6hw7vpy4JM1Pkxz3rGagB0TDx1xM89BEHP9AP/Z3DOoamHWH0hhe3LIaaR
	Q3bWGiqtTDGNoCa9URhkMp/qCgGLjKptKgtvHOmry4TWqhAXKG4C7kNnJ8PGZTTYh2XvCBg17fm
	bjHx6iAikKOo244fzrrXoe5VDNWXOIk+2opioakK+otTDpRNH+yb9sQuGqw/o2UuGGk9WcSmmyr
	h9zhRUaL3FLkCFWKE3CSGnWawdRelljdy5PLhkaDGBIUIm9ViCEZLvgkRmP6KAbRO7aaMbyCadZ
	fXgO3DQVP+526qrY1aExFVPaH
X-Received: by 2002:a17:90b:2e04:b0:3a0:9c9d:eb18 with SMTP id 98e67ed59e1d1-3b8ba85a7fbmr1874483a91.54.1796985030797;
        Fri, 11 Dec 2026 02:30:30 -0800 (PST)
Received: from peterbmc.dhcpserver.bu9bmc.local (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3f2333sm1953004a91.3.2026.12.11.02.30.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:30:30 -0800 (PST)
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
Subject: [PATCH 1/2] dt-bindings: arm: aspeed: add Facebook Baliisland BMC
Date: Fri, 11 Dec 2026 18:28:20 +0800
Message-ID: <20261211102821.1874867-2-peteryin.openbmc@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211102821.1874867-1-peteryin.openbmc@gmail.com>
References: <20261211102821.1874867-1-peteryin.openbmc@gmail.com>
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

Add compatible string for Facebook Baliisland BMC based on AST2600.

Signed-off-by: Peter Yin <peteryin.openbmc@gmail.com>
---
 Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml b/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
index dd7996960de3..0a5df81f4abe 100644
--- a/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
+++ b/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
@@ -84,6 +84,7 @@ properties:
               - asus,ast2600-kommando-ipmi-card
               - asus,x4tf-bmc
               - facebook,anacapa-bmc
+              - facebook,baliisland-bmc
               - facebook,bletchley-bmc
               - facebook,catalina-bmc
               - facebook,clemente-bmc
-- 
2.43.0


