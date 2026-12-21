Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9BF8606A330
	for <linux-aspeed@archiver.kernel.org>; Mon, 21 Dec 2026 22:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=BP0YW5x2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtYQQ4T5Yz30WX;
	Tue, 22 Dec 2026 09:51:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797893470;
	cv=none; b=WwHsnT4QzO4ArVbXvuq+xh4nf3/a5Q5q72q044A9C5DgK2OGd7Cp1fuN61DfrrZbt/k9CvxF3pGkFarD3Itt8VLkmlN3C1QhbmCVEPiLiaIeQ53EkzxXOsDze5NaJROB+upexR4j5YF7m3Km7BQV6HxF00516K67lZsEN0QbJAHwEQAFeOmxc4wHnAHvCXYfsVftup0RpkYBrZp2Kf8yuJZLi/QloZU3seryNGZ2TWO2dvu7EyNpBGyouoDTRVFBXYbNsLXuZNQ363Q2PSJwhYPujRJsMo+b/1zwDyoXtjz2n0tvg0UQeoT6O4c5Y2nupo3ZNgpSHQEkOIM45E+Brg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797893470; c=relaxed/relaxed;
	bh=43aMetjvu/Qopzu/5DBRBiGqSif3UiQMR1PX6EMG5x8=;
	h=MIME-Version:Content-Type:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id; b=lx77/TUw2LF/m2RvRbdgeb2zofOttB+11e8RTSvy4AyHgrBD/Qn3h+zUhLoLhI8YHkmCX+f0VnL9gTvjV56jRLpkY2Zg++OGkFK6/KmuFOVGfZk/YXCYozRGK5lIYq9kC4VxN7lb9ZC5ic5MnQGp55IXourRTDiPDtqYBwSCF+G0LDdf6UsxeUkbbclk1mUjmD8AMKwESh3DHE/uZ6BENdOjfxtq4yvcCenvDzlh9KyFyHwLUSEapua+WHFUh8kA6bzpDUSCuyAEaVQTZwXheuAcLceeWfpCLNfp1kvohr60exuFMtv3oxfvzL63zb6voD0+ZBEUsAqrjXne+EVzzw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com; dkim=pass (2048-bit key; secure) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=BP0YW5x2; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com; envelope-from=tan.siewert@9elements.com; receiver=lists.ozlabs.org) smtp.mailfrom=9elements.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=BP0YW5x2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=9elements.com (client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com; envelope-from=tan.siewert@9elements.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com [IPv6:2a00:1450:4864:20::42a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtYQP5nLRz2yfN
	for <linux-aspeed@lists.ozlabs.org>; Tue, 22 Dec 2026 09:51:09 +1100 (AEDT)
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so75312f8f.1
        for <linux-aspeed@lists.ozlabs.org>; Mon, 21 Dec 2026 14:51:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797893466; x=1798498266; darn=lists.ozlabs.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=43aMetjvu/Qopzu/5DBRBiGqSif3UiQMR1PX6EMG5x8=;
        b=BP0YW5x2/bQwZAnfADp9kwDiLkFV63g/1g2b32QtG1UVnXss0q/x+yKSYGCTdDC0ls
         eqQHLQHFHXEX6JeqUeDGu+zxB181nM90cvZcSpCm/mUl38iEorDmhH3GzOEdWq4B84Xo
         YAcknMtj8nlvgU9+NDr5B9QfPEbVquzfGe1i8K73sGyl76voz4vo35Ur4ASNgLcorOjt
         fw+PyaMvNE38KFQ+Tt2S6CjF7blm4hHVaEXHp1PB1BZmolbqigkvgcHP4st37CjBQxxQ
         Rbn5ZsbwGTZ00Ku8XdnvaR3TVUpYIBadOhpCayj7s7QY92Taq/tnSIAJoBAAeX10SLXy
         ssHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797893466; x=1798498266;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=43aMetjvu/Qopzu/5DBRBiGqSif3UiQMR1PX6EMG5x8=;
        b=S7vQkjbFmenENzYIJh4ONllvwIM9p1Dn+4/qKY/qMjzMZR8lSBZq6o3pOZjxhYbPCd
         h69zI9izRefq0gjtnG/OELH1gDAyhbFzndJ+m0IH+o99c4R1w/MxP7KfRuOx/i1v7fki
         7dYhTs2LsYTbp7hEyMaB9RnHZfNTgl6iw37lNC2bnzkEd0gd+2LQqGGf0sQ+gn6zPVTP
         B+u0ZILPpKzuwqDdsIc3s6vjVOdpGB0WW5m9noJGJPm97ZXGUTL+K3P2Gdm9SdIbfiSk
         DLuFyVTB44/WlG41000TMHN/huQKBhcChoIRpLxmTUSC5rknFDdjA1w0pee2+y8dKA8d
         f5Vg==
X-Forwarded-Encrypted: i=1; AL+hErEWINvdZS0uvVWkb/AYKsOxbGagetDDyaGEfrDqaTX4++pYeZpL/GS3OrI4XyukEhfkDgL8DwGhVAx9i1Q=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGlWyr7pJrbItaAavfFpbJeDGWANinVHFh77GGB/AMsVbVL5ICK
	sMC7IFWuikOLxNBk8WqGzeDcH8IRy42MTKrIf+5yZnWhuNYKam4smIjQI3jNSKy2qbw=
X-Gm-Gg: AZFdTZebUPSIkCd+FGHkvMH9ylO0B5unRFauMVltZ1MxCkts1cJURdZy1QgWaOaWze/
	wX44AqIwGg8C5BTWOMcKC+1Ugts68E9AJ/9XuJBPJp497Xg//O22t/4ugAZyYVAk3DkCnqkIDr3
	TW+pG+g1gzqAHagBd/oA4CrT6waj39OORdQd3dGTVjwQsIZW88T7HRYygl2NVddWjzSPdiCS2u9
	Y/o4X8Uo8EJO7t3plwDpTFVLlqf9oGS1fVUtOSNaExf4YRGUtG4791amrzulv/o1Qvo5/TMZkMk
	izti9WlR2oIfIrjMJyneFbyDtZ6Y7jcfiBEb+S6LBB9wh758ys9CnY4KSZ0yIE+evgGYpBrPic/
	o8e+w3m9P88ruR0FVplmw//00bboak8OBIYp36UhFARDmpTF8awbgAq/3Q56Yqb3z4xNT6ChB6o
	SK0HlCWEo92B4J6C3UdUriWVZTDDTMYql+OGWMMxuhYWTaQjkwCrkgBe9MDR0AcDnn/3xvF0p0+
	KVx9CK2GaE4Srmbl7lNw1nCv8AtIL1CJz+eLfjZQ5F738YOqqJmElfWd/VVTUKFQxRZFnMaPZQP
	Hhzknn59yox/VNNm8+Yf+MBh66jcxsd3949RQkmoqQ6RT3GByLJG3DqCeufI2cAIfpLyV91kcQ9
	FSDdOLC7OJFMysx0=
X-Received: by 2002:a05:6000:41c4:b0:4ed:781b:658a with SMTP id ffacd0b85a97d-4effbcc016amr238675f8f.17.1797893466177;
        Mon, 21 Dec 2026 14:51:06 -0800 (PST)
Received: from white-mocha.local ([2a01:599:840:8f3d:afac:ae99:bc64:4585])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm12087928f8f.37.2026.12.21.14.51.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 14:51:05 -0800 (PST)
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
Subject: Re: [PATCH 2/3] ARM: dts: aspeed: jncrp: Enable video engine and
 USB virtual hub
From: Tan Siewert <tan.siewert@9elements.com>
To: Dawid Glazik <dawid.glazik@linux.intel.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
 linux-kernel@vger.kernel.org, maciej.lawniczak@intel.com, 
 Tan Siewert <tan.siewert@9elements.com>
In-Reply-To: <81e0bb10a1db226ab0b0f08d24c249b8ed14835c.1797890769.git.dawid.glazik@linux.intel.com>
References: <cover.1797890769.git.dawid.glazik@linux.intel.com>
 <81e0bb10a1db226ab0b0f08d24c249b8ed14835c.1797890769.git.dawid.glazik@linux.intel.com>
Date: Mon, 21 Dec 2026 23:50:53 +0100
Message-Id: <179789345360.504257.3190608037502649634.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797893455; l=320;
 i=tan.siewert@9elements.com; s=20260527; h=from:subject:message-id;
 bh=39SU0qHRdhW0h/lFf0PWn6EdDeOGJcYR39SE98p/hB8=;
 b=RZAaGBcw61ikmVCgdjsKkHNQwNdZQ4ABMX8ExUzlliV4jVUeu8JzRWrijxCtBoYT1EI+wr2hA
 77rZEOHG78uBZLMIogIexYumxzhz6C2fVVORDCeyq8rKjXeFVbOlcT4
X-Developer-Key: i=tan.siewert@9elements.com; a=ed25519;
 pk=ORQd/zQf+LsAvJGXP1CjQwVO6t6iEOGq/eGUsmRVTG4=
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026 23:09:27 +0100, Dawid Glazik <dawid.glazik@linux.intel.com> wrote:
> Reserve 32 MiB of CMA memory for the video engine and enable the video
> engine and the USB virtual hub, used for KVM over IP.

Acked-by: Tan Siewert <tan.siewert@9elements.com>

-- 
Tan Siewert <tan.siewert@9elements.com>

