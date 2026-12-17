Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD52F606A31D
	for <linux-aspeed@archiver.kernel.org>; Thu, 17 Dec 2026 23:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=wxUntNt4
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jr6Fj5p1Dz30Ng;
	Fri, 18 Dec 2026 10:20:09 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::52d"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797549609;
	cv=none; b=HuZoFxu7/o1/jDjR2tvy8E8607GYkZrhlrYaWbwxQgK0QvoGhR3YRWO3XwKBQpafn25AmbXbXlWdruj9RHdL2hYGkOzNpvIZ+h1XX3w220FOU045eScNsH/gCrUF58wllsl9QLrfn08rzRP56HwpYEcpFvg1CVrtxFERG7nZPcsGyTs1alflpaYHNDV9OiZyXPc/yzUzPTMU87RLstSef0Ena1ZzVlkZStBcGBxNrTC+9BqG4m44LGG6sMnP980r5myzokomzI0dZE+s5Y89sHQ8hj0MWRrl1SI5smh8p8QEih+3LTK2Vo0avP410aGwyntR/2inK/NYrjaKyBdzAg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797549609; c=relaxed/relaxed;
	bh=xuUFpJDHXH2ehD80kKhpUhH5GuctBTBtWmLw1D5bmJw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=EjZ6atWfz7R0Y98qfjM+hSmPZFcXQnoZGRohBvMJeLPhhELqlxxW/ptdE383Y0pb1roIZi1uq6fe82ZRv9yVwjn7ueopqnjdlsjZ5Ggu57aV80ELz/mrufnkJJnohBzOMbTHbTXxyJmqTczHSdgyddMvxrX1vFlxPFVS6X/CZf5vxJbsX8rzBXfkm+eB4jb+iXTp/hnD8ZkCO0VfCMvUd6FhHwga0KfrM3BeeWWTKLvaKglYOxuW4NjZkmQoMxQzMHzepBWjRVDP3CWIrqa1WPbzANIui8hpf+QQQTv7FMkNlKNBT4t5ZhedoYeSlhCf+Bo9wKxK0sw3mutSQ1lDwA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=wxUntNt4; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::52d; helo=mail-pg1-x52d.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=wxUntNt4;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::52d; helo=mail-pg1-x52d.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x52d.google.com (mail-pg1-x52d.google.com [IPv6:2607:f8b0:4864:20::52d])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jr6Fh3LNwz30DZ
	for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 10:20:07 +1100 (AEDT)
Received: by mail-pg1-x52d.google.com with SMTP id 41be03b00d2f7-ce3fbd1c7a1so465783a12.0
        for <linux-aspeed@lists.ozlabs.org>; Thu, 17 Dec 2026 15:20:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797549604; x=1798154404; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xuUFpJDHXH2ehD80kKhpUhH5GuctBTBtWmLw1D5bmJw=;
        b=wxUntNt47I8YXZFxAepYlffB5MfoWi2nP+SqL6QW9UeyUD1o2klADWHgZ3gn0P9mBk
         Z+SxEIVYKtouXgfXS8SIjNE6AJToTFFJE+t27MVrVRbXXbdZwoaYmjpa5M9CLeEFKxlE
         qQz112uvUdUyjYjs2ep5zCs8OLlenE+IvvoBeEraSxHhTkFVh3CgHmhYEF+rJEVJozpA
         rRDYue6mRa4rWm9MLOEZ820yBP4O/ciGrDiHHlgQlQM2dy7qLx6yhj8KAPxmPqSiO7k0
         nzzD7QjQy1F5qDfdudnx9WWXzv+CyVV2nLvZKc4GbpkyG7vwU3N+yFYZ4rRpvLisGdmR
         pEXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797549604; x=1798154404;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xuUFpJDHXH2ehD80kKhpUhH5GuctBTBtWmLw1D5bmJw=;
        b=roK/aNzZwTfH2z1vSMKQZa5Dr55SsMUlCqSyfC+1KjXl/pALUNdLR+AE4cG/qzGxb6
         VeCdmiYN3JKaCmd3wa/D6eeH1LzUEsmw91nysyoUH6ZX5zC21JJbbhSlB+f/bPiTUpxW
         5kRmipaJAqCEoQD3fHsZWQiUSzrRLdrZZeBtodGXx7Hums+BSmPF2WCTprPh+9vipLAD
         6y6xkFHr8ivj4scFwdsFX3KAs+pXalDwBsprKMwBthJY4z0a5zecNhw6VU2JN7DfoPmu
         cCETwNk4K3bJlis8EOM9EkVrZWoCHJUFaeXKL/azgMCYdWbGT/mgz90Hc+2+oC/gablv
         gH1w==
X-Forwarded-Encrypted: i=1; AL+hErG1zJOAtwdnV3Aa8yVonqY6g9ueRPKzom+l7VcWPdJjHwXer077MIAZefyfSPN72zqjr/OfkaKbCYwe894=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uE8Fe7AtjZIWncKnZ+BaBSixRlF6edJItJaK+otBO04Wxm3MpJw
	elIa9l63zsNemGQIIyAop1H7RBpw95NMoQdsU6pjsnbSD58fEYPFiluiGlPUwFbbD/E=
X-Gm-Gg: AZFdTZc0qN/5xAK4ramd2KaKCKRfYO6NxITv49+8GE1ryq0+15h1by25QrGNnjItxqX
	mt9McdVKTNu1frqCogyNmXZbLIDHLXzcQeSlzOdElSDv6fZppfTLbFr1EPaJp1/LWFBLZUASRHz
	7TAA3leIGrMZfciFeheRRWxqQpAgLVsBAGTULPt+K9jfPEiR1IEcI3QCxC8sFxw7CZ/r4CuLCTF
	hR8eE1wYqzErXxdhU9T1CRlMYjEade2oa8b3w3UnAx/OmVLhL+V5HIJQitKsnkVLJ71dxWZGkQ8
	m4rzNJinBgtto7p9rdaCB9J5kbOUvXNORzSbhkIH3LmZ8/NvIvuiIVlmPkLA2FchpamFZx6tSaN
	V050CEbOoOWOVEr+X1dzqII7EflLs3LXeEbyTXNf3PsQx0SwI3ev7eRXPgMxDtKq/MueE0Aafla
	QCXIXtjKyjhzSiYcCI/SFTcFPZ6Y8wsRyRRJgGvlXWSOlVd/Zp1D/SvVIKfMvqHLssFThJjvAOa
	9oODqO4OhZqFCQtuOBpFV4MyBJ/xozBKve8X7LMQ0yXP0fNrQ/nOUP9Tf4eBJEIflM1gID3X9HG
	U2oMq13EnCFNZmlQ/qtr+fQRRv31y/rFrNetmdrz+zjOyCLQnchbQeK2Fv/aj/AfDjBCd+KY/if
	li+7C1ZPotn9XiF8xkxhy5qM0id5FS7gFwkk=
X-Received: by 2002:a17:90b:2782:b0:3b1:832b:bb3d with SMTP id 98e67ed59e1d1-3b97000dc7amr2454551a91.57.1797549604136;
        Thu, 17 Dec 2026 15:20:04 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f8337sm9662121b3a.21.2026.12.17.15.20.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 15:20:03 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Jeffery <andrew@codeconstruct.com.au>,
	Joel Stanley <joel@jms.id.au>
Cc: Corey Minyard <corey@minyard.net>,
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
	linux-kernel@vger.kernel.org,
	"William A. Kennington III" <william@wkennington.com>
Subject: Re: [PATCH v2 0/5] ipmi: kcs_bmc: Fix probe, remove, and unbind handling
Date: Thu, 17 Dec 2026 23:20:02 +0000
Message-ID: <20261217232002.2324723-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <cover.1796936388.git.william@wkennington.com>
References: <cover.1796936388.git.william@wkennington.com>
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrew and Joel,

Gentle ping on v2. Corey mentioned on v1 that he wanted feedback from
users of this code (especially patch 5) before picking it up, and patch 3
(kcs_bmc_aspeed) is still build-tested only. If either of you has a BMC
handy to review or give this a spin, I'd appreciate it.

Thanks,
William

