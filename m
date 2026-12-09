Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD08F606A31D
	for <linux-aspeed@archiver.kernel.org>; Wed,  9 Dec 2026 02:45:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OXceDGbJ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkgDD3Ryyz2yjV;
	Wed, 09 Dec 2026 13:45:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::102b"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796784300;
	cv=none; b=GZpAiSFTVfO1n1n2HpziDYmXL+dHjNpLcSrhIxybTZqWoe8z8V7iu1z8SKE9clKjaQi6cOATRMuoS2h6Tssso5uufWjOOSus8f9OKQpDzw1n8c5lKrOdHTUTKVCxCVIhocH4GfbtL558zRtDIQAA0BaUN7VXgWvqRvRvO4YMlmCF7uWFIw8fDxhZ63f1kpjdHOQgl3IkemyX25HQD2YBsIADPUxvzTfqV+PgK/Nt77KiJnLzbJGJdsixW7bWKekn7mM90KOkWJVuge/u/69/32VorDv89jAKulBTJs3wNwIBeI+4CA0Vu0pXXNFIGORrJyzb5xMI4g7m6ZKHDTFn1g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796784300; c=relaxed/relaxed;
	bh=DvT3rir7z9r+9v4/zaOX4uduBmAyfOvLA4E8TYGDqYo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=kLy0YvM9YO/MF7zU1B+N8z4qvFla6K36pcmvMRz/tSM+E/ozBkd9a0PcIslUSII7SHoFz3WRpBOMtwqXe5NeYfvXwWX+1EODLy9CkXnKj91fQyK+A0Yll/SKlxDOMTHGzR3jP+Z5VIS4bvW0uy4PXDH5uXo817sFsshZZg4jy4Jvoc9ZMwBqIBl8EDOmS+bqTee93zEjPx0raNAVXPIjUIjcKEKOR9heM4PwGDR+cTRc0BRAefmMVQvzKqAOBeW62pSQTAgJKGuxmvY4Qr1Ja5OkPOoqFCyJzJLECbsSgmzlHL10bHnhEAvj5eTLLwS9exjf2QROPlgW3NEepX/n5g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OXceDGbJ; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::102b; helo=mail-pj1-x102b.google.com; envelope-from=ericyunlinchiang@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OXceDGbJ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::102b; helo=mail-pj1-x102b.google.com; envelope-from=ericyunlinchiang@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x102b.google.com (mail-pj1-x102b.google.com [IPv6:2607:f8b0:4864:20::102b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkgDB6tr2z2y7W
	for <linux-aspeed@lists.ozlabs.org>; Wed, 09 Dec 2026 13:44:58 +1100 (AEDT)
Received: by mail-pj1-x102b.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so242690a91.0
        for <linux-aspeed@lists.ozlabs.org>; Tue, 08 Dec 2026 18:44:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796784296; x=1797389096; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DvT3rir7z9r+9v4/zaOX4uduBmAyfOvLA4E8TYGDqYo=;
        b=OXceDGbJDjJJW8Jmqdy3Er2h1SO/EVXiIZ6czWVtXHi9ucQ66mZxOv/+863GOxUU8I
         RPaf3ZLOWDVWMWp/FtuleCo/zfc96KCH9GqDBVStdJKxboQzZkbrjhfOKep7yXjZPJR3
         wtmTDoXyXyZQr0ZjQO1zYVNXEuaacKk7Jd3yr5o71QcAjA+cO6G3h31CBFGHxcCbwMW6
         ztALYMsGhuKSbOMc8xNC8VWtwlx3R+twLbpWE0CYuva8Lq+CWhEY74awBN1AY+r4/vmc
         /66a3WSvzoY66V87tmaQovG5ab3mUuEfFo8Q7LW1j+H6nScI7rLbXPBj0cyINjQp8a1r
         jQ6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796784296; x=1797389096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DvT3rir7z9r+9v4/zaOX4uduBmAyfOvLA4E8TYGDqYo=;
        b=X+pX9Ldu7eaMfMReiNi89HbNOJMMC2cNMzjMGhT6FgcUiLrt87SWUEFvj/J99F9N0V
         ZkaGq38fWMm/rOPlejeBPEXlt7K3DbfAxryFME/ymIqHCpSwsnp4KKCRfJ3OgQDutqp7
         l60HNX+NRp0uhuBzIrw53dOpBsAM807Wb2sItfSa8hKWKotErwkZq/o+UTWlZbpGmUpQ
         LfNA4bGt4OemnkvEhamESIhR8QYQ4c2eGbALguC9GEVjHAGALrNMgWt1xs1jaLSaYlsW
         Y/KnkIw52c6kp1jw/6lUD2ju323n5albR3uW8pYGgqKorENnKvnI+lfowlHTFCG3PhqO
         u+2w==
X-Forwarded-Encrypted: i=1; AL+hErEZUpGyESFl+wurcrQqeOWMt74mTRMDcc425t3uo+VwPRYFfl5qqBYcWgn4ag3HsB8nqW4zjM0PY8l+etw=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGQiCzpbbwR5neVcGIWmQudYzsXpzcTzNu1x+G3H/8u+smUH9Xq
	ynCcDGnndQrEOOGM9bvV8RQYw4kfEPEPVZb4rjCdX5XbD4rYEaa3kTju
X-Gm-Gg: AZFdTZfWj21kHjwPvsFBmTaswQ5JgwB4jVz9oLT2I7O+UgLY1S5wxsALM7ZOuPb5y9E
	o6qVaWb1oJjSs1DUl6/VyaghX4ZMVLGZ5xgjVa8ngaCuLDoLDOY3AZPxdQCCDB7wS9InEoIYt4x
	hSfJ5dpz92DOmpGB2HU4eAZAMI86CnbFsxRVRaps0lh5LXKCMRDVwRR+863EYBOYHogohJuOzGC
	65mZr9yoMDClen1KwABfuS3nNXRwUWolGvK9TX3YUxlqgBmag/w9EduE9IpvqeHWkcX+mlQ+q0p
	L1ca501Msym6L72azXH2aFYl0e9KCH13DFLA0VI24jt9TFMu7u0yCZF3p0+UTaesb6cnUcXz/z7
	z+Fp+DBjcHUlN8PJDAEvrM9YDmSKTxAOuRQPuvpLIt4ANWNOk1HJxO0NxNbGIFAYaDG6J+ARNYX
	avQTkUIqXAIvOnDTDnajk7TRRQshtxRYpwYD7GQcgSvN8IQIV9D3cvY0Z8S2LBgiP1+y0V/KFwK
	/xVdR4IkSOhslQUGhVs185K+MN26OLj/N0oxASmZK1GY8H18tYk0d2+Xb8BwJ/xwhDtU5Y1BbXW
	U7GQ8qHA8uEN0kbVcFto40P+IJSgn7aYCQdazy0fVjoMLhq+FpcMI0owo+Fd24f4PMdGig==
X-Received: by 2002:a17:90b:384c:b0:3b5:7782:10fe with SMTP id 98e67ed59e1d1-3b86f7471e7mr1711782a91.48.1796784296092;
        Tue, 08 Dec 2026 18:44:56 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc7e66sm6587690a91.11.2026.12.08.18.44.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:44:55 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Ryan Chen <ryan_chen@aspeedtech.com>
Cc: Borislav Petkov <bp@alien8.de>,
	"Luck, Tony" <tony.luck@intel.com>,
	Stefan Schaeckeler <sschaeck@cisco.com>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	"linux-edac@vger.kernel.org" <linux-edac@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"linux-aspeed@lists.ozlabs.org" <linux-aspeed@lists.ozlabs.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2] EDAC/aspeed: do not fail probe when ECC is disabled
Date: Wed,  9 Dec 2026 10:44:16 +0800
Message-ID: <20261209024416.1551970-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <TYZPR06MB7920E0F8FBC963EE914CD211F2562@TYZPR06MB7920.apcprd06.prod.outlook.com>
References: <20261204005637.2354401-1-ericyunlinchiang@gmail.com> <CH8PR11MB40343352584477366613868821FC4A2@CH8PR11MB403433.namprd11.prod.outlook.com> <20261207005355.2257138-1-ericyunlinchiang@gmail.com> <20261207011509.GDaxYInVKeePRqcpkU@fat_crate.local> <TYZPR06MB7920E0F8FBC963EE914CD211F2562@TYZPR06MB7920.apcprd06.prod.outlook.com>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Understood, I'll drop this patch. On a board without ECC the message
does what it is there for.

Eric Yun Lin Chiang

