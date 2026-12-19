Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6B56606A32F
	for <linux-aspeed@archiver.kernel.org>; Sun, 20 Dec 2026 00:21:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=nfKeuGv8
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsMWb3y1Wz3bSn;
	Sun, 20 Dec 2026 11:21:31 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::535"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797663710;
	cv=none; b=fkNnO13F0q+p/jQXZJDgdmz8V1Q+MtnciCjUAmIWmZJJcFGCyY0WzcTVCwbLeT5FMWzhu3uVfaSq4hqf/xl1OlxBB3zF9WOM5SdQWHiGgDV3N7vhmW3EfflETF9Q8ok46YRou0t2EHiGB1cfubScegotpiWBw11eGSEFytItgMTF37a+dQc1Pveu6odbGTYYyfxBLlQHPjh+waGZntDcxYCj4zwJNMoL9rTnpmKpSUOAnT1cylWd4SJCzRhEQgVmLqknjIOCYw5zDRVZW1c7d89IHTiyajQzintsQwFs98oAH1J3XBhKj8Be7u5Q4G2ehx+ksiZgQAELh5ba/7sXNw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797663710; c=relaxed/relaxed;
	bh=AO1Q/0Y+Eu9jc6lV/K6FIHM+I7z28dpgsT56olMZmhM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=IHEKIXBPZa+UOvyWMEQLRMNMLVIKDiW4lR8wssnYm8OnvvqMlF266sNfSdmSVMDgiRdVjfbGsKAIcGR4NskaI8l1cLQCd7gTEO5W1lw4ZiNT4LRNe1YyztWmF5Dff9CiJ2kOq2FfzNcrwEJQrx0Xc9a+phvy+/LHQ3MfC5d9zPXQlwzynmDrj/gfDJnCy1m6WzyvoVW62Zr0UNXpkEd4F6wo7awWqf5PAJoglZABp5GHC2LsVWYlBF6CYKCK4feuuDW5uIS3s6bKHbNTPdhSFcUdMhp5frISD1aicqcIuARpCAJUxwhJsnEUcMORnpOctQZjJTIB6RNRhoNzAn10DQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=nfKeuGv8; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::535; helo=mail-pg1-x535.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=nfKeuGv8;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::535; helo=mail-pg1-x535.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x535.google.com (mail-pg1-x535.google.com [IPv6:2607:f8b0:4864:20::535])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrwRy0TNmz3bqZ
	for <linux-aspeed@lists.ozlabs.org>; Sat, 19 Dec 2026 18:01:49 +1100 (AEDT)
Received: by mail-pg1-x535.google.com with SMTP id 41be03b00d2f7-ce3fbd1c7a1so1146479a12.0
        for <linux-aspeed@lists.ozlabs.org>; Fri, 18 Dec 2026 23:01:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663707; x=1798268507; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AO1Q/0Y+Eu9jc6lV/K6FIHM+I7z28dpgsT56olMZmhM=;
        b=nfKeuGv833k6ykUrvp/1c16HGsxILorkTuH782Q3shk3/AOIf5rewTbJpoBv0RxCuA
         TKeKkU5hmC1sSZvhgBGN6P5RpjLFUkjFBWuig9QDIbP9rV26MUrwpJ0q5n8uTmdj+j3k
         YkzlKn/ic5eQV7fQXRzGd96wKY/ISGc0wg4WZ+i4dDLi4nWKY6NNNRrps/LRpA+lJRz7
         4BpfCaCSlFEHx+upobksIGQZ+/SyGGC7qQFBp2aRiynMxUsJLlZ4DOH5Jz2ai9Ihm0qV
         wP09/Dax9RgLn6krq/Qn2zXzqsAsIo6VqPmQ8vvzNxyeWjpKB2VxwCaH2iyECrcKIb2t
         upMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663707; x=1798268507;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AO1Q/0Y+Eu9jc6lV/K6FIHM+I7z28dpgsT56olMZmhM=;
        b=NlufhB5lSvg0St83EVzjPoFsGO8BN77V+LH+afgHGVnq/IEBHRma6jCu7orh49RT6J
         RcS0V8BwsJO2YtxOZtlSxpBeEkqlNWvVvnms0AvXhxQaCUrTznWB+cDo0GpAZSGGUkXt
         Ug0RO79kXIHmiVwbiPJf9OJSm2sQDLZ8b+S3vstcuqALkAArXbonziNoIR6EIasmsn/M
         R00sIB64P1VhNhL4TX1jEDpdK3AriI8HIJr4+u9JU6CqG0WdIYOfm5kvlywnGDccimcq
         gcdqnJpA5yKk5lTuT/TKTj524+5XDK3vWwupcFXlPIrCGnD9mNLr+J8VkX903yndjOka
         roCw==
X-Forwarded-Encrypted: i=1; AL+hErGbn7qDZ75afAGcMblMCg/NM6BjcF63eOiRxKTbyLEqxCVpwCpwBQk/GZ9qQ/GGddTdBbroEWot+9fDoao=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGWfz7CsH8lhcoRxFbE+/+7xpAT60BCY3v5xWS8LMHX5F7rEzUg
	I9cZk9Tbyo/q8a3m/+SjoLNmoYfa1WXdUy/QhX/gnpq0MNAvD8j7DkZ66UKQZzKHv2c=
X-Gm-Gg: AZFdTZfigF3EUd0BikE54BnZPwuKbfUeVSP9DcA0D9RuUELY+HmMGaOioMLOT9ZV2gF
	rywK3ODMI+DtktLYUk3S/fEripOLBH41qZ1Rp+V7XsGVPA9+/vSqYj/Er5XREHYwGyPGo1aRI/I
	Q4oqTA/eCeAmeDFErSQMlc+eUC+nGJsd7dz8rjyEM0fzYcynSTXO81swlz2MxuK8gYNshIBOfIH
	OOaw+LfmDHn5KRIbfKsDAzeUbELpwHYaNLZm7tQZxuLTRu+sS/CnjGRxbc5XuxH4d0fHEnO1P4m
	Tm1o/Look9DaH769IA6XC5dIyL7TGI2eLxAOgzZM5qnZtwJQQs1Ju81RaTz6Jh0zf1JMb+xlE4u
	tofFBtHVQ4/krgSNdDv4WoUnqCRksbNTwO3OAgMbdbuRcaK3P6OERZqdETiixvvXQccUsF51Fe/
	FqueZcdrFicXn6thDbUI0W4JUU1rrm2tYYOfbDuXfGWnPNwIQxU9bykbM5hMohXQamAjpXX84Kt
	kTgEKOfXdlYpUy+lcc09a61FzwtF2Z4YXQ5GrbPWqmE6s+XbTdRnUev1I4nSByyollRLYU6YXXG
	aqoA/a5ElL25635ByVu0w9BgFvaUBRacxsrBiPJ9gBeBI6AJ4NQCCDL/IicAR4gOgtckeM0cmt8
	IdtZnGOYLRrQGEuzxwZAgsN8ORG4rPJYxFD1q
X-Received: by 2002:a05:6a20:7346:b0:3fb:2086:9060 with SMTP id adf61e73a8af0-42cb5eaa931mr1086970637.12.1797663707389;
        Fri, 18 Dec 2026 23:01:47 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm767512a12.11.2026.12.18.23.01.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:01:47 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 12/13] net: ftgmac100: Guard optional SCU reset and handle reset failure safely
Date: Sat, 19 Dec 2026 07:01:46 +0000
Message-ID: <20261219070146.2228524-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <c20629ea-e5f5-4b8e-add9-ada37a024065@lunn.ch>
References: <20261218085656.3904602-1-william@wkennington.com> <20261218085656.3904602-13-william@wkennington.com> <c20629ea-e5f5-4b8e-add9-ada37a024065@lunn.ch>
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

On Fri, Dec 18, 2026 at 02:24:56PM +0100, Andrew Lunn wrote:
> > +	err = read_poll_timeout(reset_control_status, status, status <= 0,
> > +				10, 1000, false, priv->rst);
>
> This seems like a reset controller bug.
>
> /**
>  * reset_control_deassert - deasserts the reset line
>  * @rstc: reset controller
>  *
>  * After calling this function, the reset is guaranteed to be deasserted.
>
> It is pointless to poll if it is guaranteed to be deasserted.

Agreed. I dropped the read_poll_timeout(reset_control_status, ...) loop
from ftgmac100_pulse_scu_reset() in v2 and fixed the actual reset and
clock controller drivers instead so reset_control_deassert() and
clk_prepare_enable() honor that contract:
- Updated the companion clk-aspeed patch (v2) to perform a dummy read
  after every reset deassert and clock ungate in clk-aspeed.c,
  clk-ast2600.c (both reset_idx >= 0 and reset_idx < 0), and
  clk-ast2700.c.
- Added a companion patch for drivers/reset/reset-aspeed.c to perform
  a dummy readl(reg_offset) in aspeed_reset_deassert() for AST2700.

Thanks,
William

