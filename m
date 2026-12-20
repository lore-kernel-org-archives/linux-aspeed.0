Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A79A1606A31A
	for <linux-aspeed@archiver.kernel.org>; Sun, 20 Dec 2026 23:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=jnD8acsW
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsyrp2qPKz2yk6;
	Mon, 21 Dec 2026 10:53:30 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::432"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797755652;
	cv=none; b=NcFGv94t3RV9Kzk/PizrxevTAT/BQ0rWWWbguZrN6zc42Yfhz0NZv2MOpiAMYj3yhS8eV4k2mXXeXY0S2eN0T1ZWam7hi/j2DOiaPyuatqvlwkclomeOJQcWtcC1TGsi5xvYdS7bbgKuaoygSJep1BzseJ+RCeLHg3v80NDGSZ0hBXU+MIELfgaxMI1+odyybDh+6l/SxZ6qopjvk2jjF+jhTknCNqzoZCsUCy1VBispGHaxpyyvTq2o332XOLfpCbv7Rrhzof3PpqzEkxlOjiqjh4iBfLQ5X9rVA7+FHFNx6Ver1UhfuDqZOwd32zIxWduFiBB3lLu+VyGUFkRyhg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797755652; c=relaxed/relaxed;
	bh=UoO14sel3ONy3poMnc0tVaL4dKQSL38wScSJ4wl/45Y=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=NCqgiYC8xrvUMsHc94Yt4tEyV9jZ1iRMySGF+NVcTkKfO6Z5hIUXDDU//TYIG8MGQxqIGbMVwpYFVImhMtmYZBkbCvvh1+7rrtMretN43CK37mzJEnpbafVPSGUaIP3AI/84Ca+qZUXD1AxDfueIr1QTLbXpsAh9fEjjFpheaTo9lXBcnGl8wpaqJ1F1+5bQYyLj6dr0oMv2H0jhOre1NzxxHyxqq3OtjJiPrdDhoMSjec4th+alSz5k/nYdznxdYAlVCJ/1o14dQWlbTrYXw1d7JYr20uzXL05doVQ3zf44vnEoRwvfaQbZDcDcPQeU/oPAYw+C+xnxTAyd3LFfmg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=jnD8acsW; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::432; helo=mail-pf1-x432.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=jnD8acsW;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::432; helo=mail-pf1-x432.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x432.google.com (mail-pf1-x432.google.com [IPv6:2607:f8b0:4864:20::432])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jsZS31Ffwz30FB
	for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 19:34:10 +1100 (AEDT)
Received: by mail-pf1-x432.google.com with SMTP id d2e1a72fcca58-8f242854902so899801b3a.1
        for <linux-aspeed@lists.ozlabs.org>; Sun, 20 Dec 2026 00:34:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755647; x=1798360447; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UoO14sel3ONy3poMnc0tVaL4dKQSL38wScSJ4wl/45Y=;
        b=jnD8acsWBTn/hYaHLZE9tf3/xBw9juSPXNMgy2O1CQwLFBNowo6Kr3ofj9MECWJbQ6
         WVT44+3mBVZtHh7WDzQWtwv/gzHo0Z3fCWxKgOUKEOQ/YMvghLKVyhnm0F4nzTu7L6ZI
         A2DSPBANr7C4wFuzueyBOa3v6QfhFeYPXchdhWlRIC30E5pMMCW0YyHv8UoM83fbEJBD
         MWVbscmhWatQ/5tVvyDUCOftljc0WSIMvsBEkmC4IEvcwBu5s1rZLVb9w1ah7K+K72zt
         xET4iGgoBSKy8SIjtmvhFdnhS7d4XmqTUEskl5q/J/g5TMoaIhKtsgujJT2Iit3uq3uv
         LAVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755647; x=1798360447;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UoO14sel3ONy3poMnc0tVaL4dKQSL38wScSJ4wl/45Y=;
        b=BplUTesWKYhkQK0LOxoCYnoGkRjIpOdN3tLTPXroo9uX4U4J2cvcofLK638pONFbkN
         GimsuyXAVLUDLNcWPVmRiOEfoMzhRRhwA+0S0BQcIqJ9jMVtw5D67che1GSMklU8n4Kg
         jRj4yQSnlCM0lrYXAEL9mV6thSLDV6tn+rKyKGWOsr9wlrc7edVbowyZ5WOw7K8zMAKH
         h8gxjJbDWaIggCjdVVjdm766s8OJcOWMnfSnWRYzBl8H/UhbWV833xVr8tFmlNJ6A08y
         Ma6oNgUM4x1UqN6ljVXFxJe3Y+s5Sw1k1mvTJUuPoVcnymzSHK4cDadWve2CGdTRBI7P
         MtSA==
X-Forwarded-Encrypted: i=1; AL+hErG0+W/TlFU+sBnb7ABUXOR1gNkp1rgTyds54ycuJCXT/KfsteDXTqWpXeGsi+4Pw+kEQPmtV7nj2awsejI=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGSMPMLKVB+rSRMfA2fLLIGrYKxy/qTdulQsCBj8354rPtu8N3m
	sVl/jU9+27JtC1C1XbfBhsq3tEiVKBN9QyQDgy3v6SNCDC3unPFKI8c2Hx3WhHp9PJ4=
X-Gm-Gg: AZFdTZc2Z1TmTcf/OLkYpLYnjyEs4CH8XSp9WBn8EcD4JECV77EbnoBR4fGNuYSwCoS
	boPg9jdnImQEaPkHyKsuimOIfah1GJ4CUvrquy8+mzgMvS66ATBU/Z4pW0H3bofWzV4NHRL7eWu
	iyIJpYngxzVg5cRwj+QJKba3ZK/3TFFPnhVDAOeUrxT43uCcKK0qbpmEkyPeaNIQsYMb6urhfwa
	yLiYEXU605Gn/9zO1wQnL9qn5aoocxbbB/e/K3Qin0PzslaqaxtySVhLOlk1sXsYlsQnsXDq+iX
	jGGIyAfIVddaszxWxF0YhRLsgApslx3yyGd/rK/ITDbDCZi9vh9YcrMIlBfhYBeLwaXEAvlBJU0
	R0CFAif7nUlgUYFEWHmo/nhUS6MYrXkRYfVjdBHNVy5iCXMj2lSrv0RzlkHLjC3xmfNsDL8M+Pc
	3crsySVWv5BqyiWn0gnuf3E9eEVQYrMpwXlJfkWPKo7nsnqTpmpuGNOw51QEHuciNye91zYtwPS
	lKsTazrK4NFSrzJY+GszNMSOUyBEqLfANCGvcXBZwvQOFNj1NId8HwTuoneP5NDA19Ra7o0zA+J
	NNlv3wo6Oo2BeVTIVzvm91dlHt44HuMNwzCHs6Rxxx3EiOQ9WyvPSHuz5JrdPRvRBKBIt1uUlY4
	mEzafBr1llMnM8N4yLhUOG6I7A4IXrkUEEBI=
X-Received: by 2002:a05:6a00:4b0f:b0:8e1:5e28:e062 with SMTP id d2e1a72fcca58-8f246de9971mr2819792b3a.56.1797755646978;
        Sun, 20 Dec 2026 00:34:06 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm2674379b3a.10.2026.12.20.00.34.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:34:06 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: "William A. Kennington III" <william@wkennington.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 11/13] net: ftgmac100: Preserve pause frames on NC-SI fixed PHY
Date: Sun, 20 Dec 2026 08:34:05 +0000
Message-ID: <20261220083405.3011830-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <a4d6cf6c-5aea-46e9-9670-252529b6593e@lunn.ch>
References: <20261218085656.3904602-1-william@wkennington.com> <20261218085656.3904602-12-william@wkennington.com> <8425e305-fbce-405f-98ee-9e3b1d1e3f76@lunn.ch> <20261219070145.2228505-1-william@wkennington.com> <a4d6cf6c-5aea-46e9-9670-252529b6593e@lunn.ch>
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

On Sat, Dec 19, 2026 at 12:02:48PM +0100, Andrew Lunn wrote:
> Which i'm not sure is correct. You say in your reply the hardware can
> do asym pause. You might never get it via 'negotiation', but if it can
> be forced, then you should declare the MAC capability via
> phy_support_asym_pause().

Makes sense. I switched patch 9 back to phy_support_asym_pause() for
v3 so it declares the MAC's capability consistently with the other
probe paths, while fixed-link still resolves symmetric pause on
startup.

In the net-next phylink RFC stacked on top, use-ncsi drops the dummy
fixed PHY altogether and handles its 100Mbps/Full RMII link and
ethtool -A pause settings directly in FCR.

Thanks,
William

