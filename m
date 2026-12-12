Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63992606A32C
	for <linux-aspeed@archiver.kernel.org>; Sat, 12 Dec 2026 07:12:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=UZVhb8Wf
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmd1F0bKKz3bY7;
	Sat, 12 Dec 2026 18:12:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797059537;
	cv=none; b=Qt6EGQs8k6pXApE/3w+t++L4aULZTJuC+ufIksW0qWHlh2OiKZ8L6q3To+v5PXkEKF6CiXQED5qOacqaBfb8/+yOnSOAf/Rr6zmrpTmPWBhIHQ47Zcf/IhV4vC6lQ68mO5+QNVbXDS+UsAYA8mw82rZ/8ZZSiwZ5rRDW0N+T4PighSmpmod8E5s3QP1juEge5VolPIliUNGG857D0thm7+aszyiUrfJVZmoAEW8Q2l6QYEWAFUP+RRS6/BUxzA6VQUP4ImFsAN+YSVeth+BftoLM7r0QRUk2oDRx573Wil+R+rh9fWAl09DKh402jSqoqxtHwyYsHQjt4K9RPDZiKg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797059537; c=relaxed/relaxed;
	bh=z/dqgtosMv0XrjkuIdkBD+g81+62v/g97kQtm8xDDmU=;
	h=Message-ID:Subject:From:To:Cc:Date:Content-Type:MIME-Version; b=n1DiaPSss19/t/cOU0eISo/pv4zxkILjE/1x4SKfbWP9l5suz4Rr8r0w+lq1yUepK3tWpxHbNeQkm8rjhB84IM9IZHrgBMqQ/GD49DaYilGwfffTR23RkbwuY8U4rvFokZ3qtko7W0ZWCirC82L+B+ZaR52hRnaVLj/fAdNhWqS7UCMi/+sLO5OwLFZY187oTBGytB9JtO1klS59qBr/pzxSOKPEBOfd64bQ8ZflUNF2hzDMkP7FAuVoa/OYJHH/WiSmHoV95/KttR86YD/VW1oddVjwxc+uxNGHiG74zSXRx5SesfrjwGfdg2D+MWP4YvfkF4EPpGNa8/H9Ytw9cQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au; dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=UZVhb8Wf; dkim-atps=neutral; spf=pass (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org) smtp.mailfrom=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=UZVhb8Wf;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=codeconstruct.com.au (client-ip=203.29.241.158; helo=codeconstruct.com.au; envelope-from=andrew@codeconstruct.com.au; receiver=lists.ozlabs.org)
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmd1D3yfPz30WF
	for <linux-aspeed@lists.ozlabs.org>; Sat, 12 Dec 2026 18:12:16 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1797059535;
	bh=z/dqgtosMv0XrjkuIdkBD+g81+62v/g97kQtm8xDDmU=;
	h=Subject:From:To:Cc:Date;
	b=UZVhb8WfO4VgE3WSo79brZwXgJQJqk/lz/JVjdAceJEY6VxUP/dJclsWKQdmMI70i
	 bH9ZLcLUFAYu+8ejK/0TGooHBfVqy/cjmL+e4horwduxAerg2+wWVixm8cKp+6Nj5f
	 GBkX45diLzyKJWeVVLR8trKiCAXQMn/2RsAatmnXUfp8YC7pk4xLCf73ZHtUaAPEFy
	 /3avkBasM68v3vINYVswuBequsAqwyZuyxexG9tLGzU1dS8//hk2/pk+BPLbjUZPnA
	 Vz8ubEq2OkEGAgcCEoXv8Gl/yQu+bTeWaU7JQRxpH7/ijyUFCu21K3X8ljmBu3Mkp7
	 75qr7VKZVbHFw==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id B2C0160866;
	Sat, 12 Dec 2026 15:12:13 +0800 (AWST)
Message-ID: <ee005aecde9266f9887b5d85c176bef268c42e6f.camel@codeconstruct.com.au>
Subject: [GIT PULL] aspeed: Update MAINTAINERS for v7.5
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: soc@lists.linux.dev
Cc: linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, Joel Stanley <joel@jms.id.au>
Date: Sat, 12 Dec 2026 17:42:12 +1030
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello SoC maintainers,

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4=
:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/bmc/linux.git tags/aspeed=
-7.5-maintainers-0

for you to fetch changes up to 1c1c86e60e6e9fee39cac99f302e5b3f113ef6d3:

  MAINTAINERS: add Tan Siewert as reviewer for ARM/ASPEED (2026-11-11 12:24=
:47 +1030)

----------------------------------------------------------------
aspeed: Update MAINTAINERS for v7.5

Add Tan Siewert as a reviewer for ASPEED patches.

----------------------------------------------------------------
Tan Siewert (1):
      MAINTAINERS: add Tan Siewert as reviewer for ARM/ASPEED

 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

