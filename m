Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72093606A31A
	for <linux-aspeed@archiver.kernel.org>; Fri, 11 Dec 2026 00:21:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RIWe0c1K
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlqy00dQXz2yf5;
	Fri, 11 Dec 2026 11:21:44 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::42a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796948504;
	cv=none; b=easqLPpNGwwUnhb8BIXqfIKP7yibAgoXOfJgnBstAxGZUsEneufu3XhNNNFE+hCEIJl40ZoJ+ILb9k+BagtrgfHADb6U4nBMaGgmPeuOlgXRECZb7DUvXsmJR1/P8BaVq1p1dumBjIrKxJyx4o9ykduXlSwcLtHX+6ATFwybMtWVaBiNeUJWMm7DYt4g+ZtGaLcbRYNqk6VK/O3rgLy3oxG/9Zt3tFhryOmQKvmeCwmmbEdaP67EcL5dIlGWhDiXcVqSc+TXNZ1sVPMZPGw71sm0IcCb4s/NVamiK7AAas1aWPuLUAo832iG8rGLhdEgk9fnRoN9TZjAzsIqv5oRpA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796948504; c=relaxed/relaxed;
	bh=MQq7P0Jzkcm8nxwrmyeStGo/184uefedAAnSlXPVymo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=bak+eshDkbm2FUcWmqFx3lBUzpbDpnS6UTFGA4ujU/eMzBAj6G3kRAfakmtuy8eDjd/rrbYjm4jDLQZm+2679B4p3Qg3xGbk38ywhrgSyCIjkehiAO9jahnvx01QQgLe6PjYTw3Ad/hkimDpoqjqXgsr2RzVMPWUSP7lnFcSPJzNzSnAFNpULg3dkS9Z/oTFuc6wrNC2N0JzgwMj2cQDV7R4iL1Irh+w18Bp8fXYRUBcQ4kjEzmvRl+usemMoULzTibafc1qf8awPst2+hvGisrGm+vChIQn/eTOTcQiesWl0hhZ7l3ba/qqpBFy1H7xfjs5depn+JWDZB83RXonDA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RIWe0c1K; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::42a; helo=mail-pf1-x42a.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RIWe0c1K;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::42a; helo=mail-pf1-x42a.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x42a.google.com (mail-pf1-x42a.google.com [IPv6:2607:f8b0:4864:20::42a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlqxy5XNTz2yXj
	for <linux-aspeed@lists.ozlabs.org>; Fri, 11 Dec 2026 11:21:42 +1100 (AEDT)
Received: by mail-pf1-x42a.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so121818b3a.0
        for <linux-aspeed@lists.ozlabs.org>; Thu, 10 Dec 2026 16:21:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796948495; x=1797553295; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MQq7P0Jzkcm8nxwrmyeStGo/184uefedAAnSlXPVymo=;
        b=RIWe0c1KMkqDNojVB1Y8xOhBJMBndskc7I6oUlQKpdas3x2P6YmU8SkdcdmaI2FA7X
         zgeiDWq0EJX2VyGvlPY/Dey1hccnchx8hLq71stQ5FpjbqRcLhKJy+4zZe7OsBcb136I
         6A1cq/q7r1Q6TixpPnvTaeJjxDsgBVQi0a/dCes7M3Ysdw4S2SJYYdc8lg8avvFLJCou
         jjuycLumtfSNbCOXxHSsVL5am0g4MAT9yJeEL3e8e9KMGGE7m8kp5bPpI1bVf2IqWIWO
         Aiqkgu/6su+nAfsUhyZcvYXWeXQSn90HSp0LVIVOW0cot74HXQ83B1ikyT8pv9gEkDTM
         jHXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796948495; x=1797553295;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MQq7P0Jzkcm8nxwrmyeStGo/184uefedAAnSlXPVymo=;
        b=fM/Cr7oNpd9QyGaKnoOhWQqJMigqGSGLlcPZCuTFVYw7gXoZXiKYd0I1WAiqKiUoAr
         HmNRysGf6vrzD1Y/9xdFAf9IoJ07Tk54hgxaGo5RRTFxSXkuXeXkkegAGyzs9h5BXQ3D
         9MxBylUEWtGyUI0awR/Zo4vcIshhwQpCpjLgDa2OFDQlR7/fCts5oolRMVR1fHR+gmVI
         8/ZT6P7MIDnx5SXQMD/oigjQfhM1xAeOp+rDVfNiOKyrLQs62f98ZzOejYO7yVQMXtwd
         /5NXa/36x8td/szVdNoPsFuE62hZalnQ17JGg7eVtKdCSbe3ocLaELzXOBQECGlhUYjt
         FPkw==
X-Forwarded-Encrypted: i=1; AL+hErGvv+ZGCwQJWhjLRNZCUQU25eftIvPuCAJOPU28BYX1mlGJmN50YbsE0nc2mui61mr+vdBpDojs1FjCm7c=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEct6OL+PIvKJt14xJ9CsWdrzur9ZGM8Vst2N+W/ktlJBXVBL2b
	F+jx9LCxMU5A0K1TibsTDmkw0jn8i2T+P3eWZQWPO2SGcf/C/FIojOvIAErgsM4zT5o=
X-Gm-Gg: AZFdTZecAjq2m4CwLaHPlcFnGph2B1KUKDRlY+PNu9Oy5EiVsdo3EYERMc0Z4ycMUHG
	Z9/BdXu+dAAIUv0bkHAQ0VM9qn5hB7dfUaeXVqK3YnLWDiOgDHcekmbKHDmcPQXikXepIQtauY5
	Q7GjKvXbOMp+SqtLIHTPw0l1ElQiMrKJnKnqDJD0rvoa5VP9wYiSO0XH2AJFYxvYUXAZgeO3Q+Q
	CUnvjMoBvajRIRzR3AgfOCF4KMG+At4IRgsANWMbnezJk34vR8Y78BTD+asLGEumdqUyLEdKvOp
	Ig4nHvoW+8qczb9hPlVTM+kYdIZj300ayFUXkEuyvLR5fddpTJY6HyKb9CU51h0wz8QoWAIuUN3
	ifO/AtuQy9Qc+Xdk5U6cJiTzfYxPUwcVIWv2sDNGVBTlEguw0uGUvlgxEY584zzSyELsHwKEq68
	eGgaLh+tFmUc0CRLNnT/nkGUP2h0nCkzRF9LpMyswDCSsuxNTqlrJ5tcfW2Cpl5LQA5iMyXrXOa
	hsuYaAuNkrO0bBPuH5q56H7lTHN4+f8vvLR2atsiwg7koCbUWbHwaoUX/pec6WJG7qSlAPbGdF7
	74PJTjZtRw864VkFiE0CcTZYi1E4+kwXxAoEpOBaSPbFx5dKd8al9SooVR+PlSJ9rtB22/hNCjE
	chW24+5AdTM6x8Q==
X-Received: by 2002:a05:6a00:b44:b0:8e0:467b:9b2a with SMTP id d2e1a72fcca58-8e7c77cdfc6mr1142008b3a.25.1796948494875;
        Thu, 10 Dec 2026 16:21:34 -0800 (PST)
Received: from wak.c.googlers.com.com (246.21.127.34.bc.googleusercontent.com. [34.127.21.246])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f1f781bbsm365007b3a.29.2026.12.10.16.21.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:21:34 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Corey Minyard <corey@minyard.net>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openipmi-developer@lists.sourceforge.net,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/5] ipmi: kcs_bmc_npcm7xx: Quiesce hardware fully on probe and remove
Date: Fri, 11 Dec 2026 00:21:32 +0000
Message-ID: <20261211002132.153845-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <axlP2-sQbThun6WQ@mail.minyard.net>
References: <axlP2-sQbThun6WQ@mail.minyard.net>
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 06:55:55AM -0600, Corey Minyard wrote:
> > +		npcm7xx_kcs_hw_quiesce(priv);
> > +		devm_free_irq(&pdev->dev, priv->irq, kcs_bmc);
>
> devm allocated resources are automatically freed if probe fails or on
> remove.  So this isn't strictly necessary.

Right, I'll drop this in v2.

