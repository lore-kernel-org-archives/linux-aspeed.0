Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3503606A334
	for <linux-aspeed@archiver.kernel.org>; Mon, 21 Dec 2026 22:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=fV4lIWS0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtYQQ4S6vz30VM;
	Tue, 22 Dec 2026 09:51:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::42f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797893470;
	cv=none; b=hS7wMZ0BqHTWPxEU/XrT0T/+LHD7GqOsSJFzVTWoQxCB0uGbvC+LykOsH3I4KPEKS5Yp+r4AIpfccdXAVasd8mVkNvAnROaqqKHGScdv4cgWOdSrdFDj8oZVH6xlEYLkwWSQ+hnx5yFDIr2q/yOfWZ6WKEQdfOFogYM+A9ripGzaug4WSL6rjXLuS/cQfHtkXKDxkCdgK+31oca4Lq2D+Hl0zlVDrO+HeecijY/lVvVSGgpuysbYEuPo2xB/TkHyEll4OLsEsaUe9E18EnWGoGwNwGzwMcl7WOEa4C5UkDnVhQAjYEe43uV/7GUDoZHVVQahF7hMCwKSisNcjNPqAw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797893470; c=relaxed/relaxed;
	bh=06wDtgl8KkqF5m1q2qsASLXq8eU8P3WyyU2rtzYxFSw=;
	h=MIME-Version:Content-Type:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id; b=ZgimYQrk6BzgcaMVa6BhXZ9B23dpdpFH6vEGa1dA82Bc05kesekGjqGRiyBjzWUAchfDkljczCDRHtz2G1dyZG/VGuq2ELuDp+VP64N9KX+o0qhs7jBH8kawsYxk9u3Wx+VLCj2zfU9NyC3FjpcZw6dE3N7mEdkv2uecGSPN5KKbce/6hlpwy1NfUEf/HN1KIKnZf5YIw82THzU9Az+URRPyCXCxwG6jN/VUeYt4Sxq6Nre3NExIN2XQhsYu9tXgMY78QQb1od1x3xVF8WPNY5SgXDRXvNfeuQonZA7Hxa4Zp0vPNl0SQvVHYP2j/oFfn5SWL+vWHaKxwmZ+Eua+7w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com; dkim=pass (2048-bit key; secure) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=fV4lIWS0; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com; envelope-from=tan.siewert@9elements.com; receiver=lists.ozlabs.org) smtp.mailfrom=9elements.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=fV4lIWS0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=9elements.com (client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com; envelope-from=tan.siewert@9elements.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com [IPv6:2a00:1450:4864:20::42f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtYQN5mV4z2yf5
	for <linux-aspeed@lists.ozlabs.org>; Tue, 22 Dec 2026 09:51:08 +1100 (AEDT)
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4efb90d8790so79594f8f.0
        for <linux-aspeed@lists.ozlabs.org>; Mon, 21 Dec 2026 14:51:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797893465; x=1798498265; darn=lists.ozlabs.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=06wDtgl8KkqF5m1q2qsASLXq8eU8P3WyyU2rtzYxFSw=;
        b=fV4lIWS0R1BiOxOUlWKkG9NjkRGVMHrpcUTngRl4CYxMcDVot7Dgonj4O4VsX+I4xR
         00d1BvnUAM/TTbOl/UT16Y86Q4LNEmorUlei66xcPLb1E/WUpET0g5EbU/MRut122a1W
         +sWSkHZlX7ZasG2VAt8ikYkUo0XyVCEXXb7RO8eWCoJnmJceLyCXpLqYFpvvhPeX0eXP
         9eG6s6ht0sCbF0pCR02Y5TDI5GPlQiQBnXMkbMMFJkChwKPXRFSuok5SX+EbvCzmtd4Q
         DfWpATjfC6vtAOGj2z1wb9LKkUoxQ3VgEI0/Npfhv6kRsjWhxHdxSuldGqk/Vl/SjQO9
         nKXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797893465; x=1798498265;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=06wDtgl8KkqF5m1q2qsASLXq8eU8P3WyyU2rtzYxFSw=;
        b=Du+WM96I9V8yFzenejRULT1N9FcqQhc3JDJajIOkOoiNr63BPtYYJhSptq9ITpHxkv
         RLE60eFKa57+EsdFHBo7qo566PzV/G1jO/uT4kWpAnklf1S7zahRSg0HZttdfZNVSs0Q
         MmKjUz5oUBxjdDH+yMNo9PCzwyYcUuQlgvRJF/gXxgFAidtJ/FeKPvuCJl2igD4GllC+
         T3diNLWOuXlUVa75S4UWkojZL6+mdKK6ctdxhknDYf37kPRq3vWRtS3bz1LHQaNvXg82
         yj3eW43v2P3IeouUoP69i1GXjpabJC7JCCv0hVLCXvQTfqH4FlW5sq7mX+7mawR4j3b4
         2o5g==
X-Forwarded-Encrypted: i=1; AL+hErEYOlup02rC9F0drWXwlchQTcPjHju4FmBiGv9mTDpEvA0+tNfpQN98PEsgv+eV/zP+mQqrJod4KQG6bIc=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHDo1kYZWAlP/+EEtmpwjFh8g2fAvTubjDemsUshxnlBwI/NyHv
	HZdcuybW5yZEJ/vjDBiIFPUduIQkTaYrlqRRc5AoXRpKrwlmCL9MzeZ5mcgqOCsMYi4=
X-Gm-Gg: AZFdTZczCQUgt6IDBYUzM+H63msyTDtJmhoI9icn/41A9I0Nog0V1O0UHaJnWN9p1y5
	icBE0HkReNuPpcIX3rcWcnoEF5Z40wwF/Eqd+nu5eHH0bEGFayiNrpS3xV2PW5edCuNcUETncZZ
	UzCLi5ofJmdpgcOrprPtuZtSSkHv56YwM+NFiM9PfVCOiEfHDkBw6Dtj20mzyy48wmZOwqnqz2F
	X9GbNJ+XODn+h5xVEPrsftzCcO1BjdtuLNVfL+ZdsRPVoHU7JvswPnGocvq9EDfAe4rB5EXhukZ
	myej5QWDeef+JcTNWOI8aQfKwD33pU8mjEcaGonds2fCzH/Rcizc4tRCQl+ZiPWR3f3n35I8wfv
	7EdJE1E4fm026FzjxS1sDTEnCOZmmWIP6b7ZC/moeSmLCn8tOdGOBlyn3emDRBLHpdKHnIRTIEs
	uWefDAqngXSfShMBHUFn4oE5q4GWpYAbebBUn6CKsDqhx3HVE3UHviEIuuNMUbmXKXRDunAWEfG
	ie8hD3CvUJyGr5JKM/rlebCH7Q85WWMW/eMzV+2pwi9lucmPo7OfGqun1JWuHvE+WfqQB3QKicc
	dXe2b1FAb6/RAWFN+JsF3Y8P1J40CVVgVhhJEGbSr9dwDeS02y19eoYB7h4YPA3ZfydI
X-Received: by 2002:a05:6000:310d:b0:4ef:9836:2795 with SMTP id ffacd0b85a97d-4f008068964mr199398f8f.14.1797893465021;
        Mon, 21 Dec 2026 14:51:05 -0800 (PST)
Received: from white-mocha.local ([2a01:599:840:8f3d:afac:ae99:bc64:4585])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm12087928f8f.37.2026.12.21.14.51.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 14:51:04 -0800 (PST)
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/3] ARM: dts: aspeed: jncrp: Add front panel LEDs
From: Tan Siewert <tan.siewert@9elements.com>
To: Dawid Glazik <dawid.glazik@linux.intel.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
 linux-kernel@vger.kernel.org, maciej.lawniczak@intel.com, 
 Tan Siewert <tan.siewert@9elements.com>
In-Reply-To: <609bd8e1fb9a6d07fa8e20363652ecdd61600598.1797890769.git.dawid.glazik@linux.intel.com>
References: <cover.1797890769.git.dawid.glazik@linux.intel.com>
 <609bd8e1fb9a6d07fa8e20363652ecdd61600598.1797890769.git.dawid.glazik@linux.intel.com>
Date: Mon, 21 Dec 2026 23:50:53 +0100
Message-Id: <179789345360.504257.6516785981573255544.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797893455; l=305;
 i=tan.siewert@9elements.com; s=20260527; h=from:subject:message-id;
 bh=CcgQ198ITU1FIduUMVREt0VEQATyfuXOa9T+HCJxtH0=;
 b=oPY5pr0LYXo/sf6HYmmkgl+uJzonOId4ePDNw8dysxAzmDIYYA8Yt+rsEHAi4UfwRUmBdQ6pR
 z4k5aWqB0DmAfpDe2iCvvipddb7WTplAm3S5nby1iXFOGQFgspqtGaM
X-Developer-Key: i=tan.siewert@9elements.com; a=ed25519;
 pk=ORQd/zQf+LsAvJGXP1CjQwVO6t6iEOGq/eGUsmRVTG4=
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026 23:09:26 +0100, Dawid Glazik <dawid.glazik@linux.intel.com> wrote:
> Describe the identify and the green and amber status LEDs on the front
> panel, driven by active-low BMC GPIOs.

Acked-by: Tan Siewert <tan.siewert@9elements.com>

-- 
Tan Siewert <tan.siewert@9elements.com>

