Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEA63606A31D
	for <linux-aspeed@archiver.kernel.org>; Sat, 12 Dec 2026 17:24:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=vBG4lj0h
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmtbN73dGz2yf5;
	Sun, 13 Dec 2026 04:24:16 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797096256;
	cv=none; b=FvwnVRY6+iek1FyKxKNVK2mPMOL3xCBR9oShvqudISYyUa+dAr/8hWU3troUFmslr3aRmk3JEPd7Ga5/QYnKlf4rY13PEyixWMgjjEdm+JSsFkyjvC+iNXeTgPWQbwQS9imVvzgwJBrr8ow+P/DzNeZoKFI3d+CbtVhdgCAcoXOmhsE3m3ACBCLzVgTTZWQgsIC6dCLEAgwh1fvA0nXhlV5CA9X+uePHHfSipwfBxcvn1vmAlAKBJlycNmg/RqR8m/2yCjo4HGbAiwXpy5dmsObhzaYaJDheiz9MWtm6bfZ1m34llCwUEuX3Ef5v4PvAaaHYCIB8NJgG4p2SrJxDPw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797096256; c=relaxed/relaxed;
	bh=QtAkpu8HlAeM/a/SZwckEh2m7h+PuXOr6rKLxXKkxY4=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=F3LAHnU/qbCsIuSgn2+2/trwwTqZJDOQq5OJLwPhUQs6zDqceqR6Iu2ALVIQy3XjTRZgjRDCu7jXlSOFDMM9cKq7c0DOABY/nScGsyJT9zoHeosf/a75BefA57aR475vNGIoIQKATNce3KjpI5P+QdxpjQvUCj3Rh3g3KalT46HAgPeBuf14dHbpBqHstUfFIjdXjKHtTcZFSvgztnbGTR9X60WijLnhNfFa0dK+b2elt47dGZvXQvbEfy0UJ6bKLlDdIsXvBHIIQkZENLXBwAUuz9b7fjxMOFsLSvP1C80DJqtelkFmeaTw1kcYclU8AOpVEeHlnvwJo2/TuDWBEA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=roeck-us.net; dkim=pass (2048-bit key; unprotected) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=vBG4lj0h; dkim-atps=neutral; spf=softfail (client-ip=35.89.44.33; helo=omta34.uswest2.a.cloudfilter.net; envelope-from=linux@roeck-us.net; receiver=lists.ozlabs.org) smtp.mailfrom=roeck-us.net
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=vBG4lj0h;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=softfail (domain owner discourages use of this host) smtp.mailfrom=roeck-us.net (client-ip=35.89.44.33; helo=omta34.uswest2.a.cloudfilter.net; envelope-from=linux@roeck-us.net; receiver=lists.ozlabs.org)
X-Greylist: delayed 339 seconds by postgrey-1.37 at boromir; Sun, 13 Dec 2026 04:24:14 AEDT
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmtbL5vHSz2yFC
	for <linux-aspeed@lists.ozlabs.org>; Sun, 13 Dec 2026 04:24:14 +1100 (AEDT)
Received: from eig-obgw-6003b.ext.cloudfilter.net ([10.0.30.175])
	by cmsmtp with ESMTPS
	id cPXmxxWKPAR1icQiUxDe2L; Sat, 12 Dec 2026 17:17:02 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cQiTx2OGFXduOcQiTxlY6w; Sat, 12 Dec 2026 17:17:01 +0000
X-Authority-Analysis: v=2.4 cv=Xe2JzJ55 c=1 sm=1 tr=0 ts=6b1d818d
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=96nURY37bDirP3XOfnoA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=QtAkpu8HlAeM/a/SZwckEh2m7h+PuXOr6rKLxXKkxY4=; b=vBG4lj0hR+jDtugau/2+rkfIpc
	soclzglQ3lnw0xj7QIUl4mll2H0WPMEtkdO8sf5T7c1l1GOJ2z8FRzgfTRJiyM4fbMeGmGwadxBz4
	df5qYSqSo6O6o/rNm76IS/GD0F0FODndl18HAFrTgLo8mjE80vPYbGZ3Q/Wtv3Z3HU0+IUk/bUkcx
	y0GE5jYjv6HzD/zQKIfcyuD6e/eiFaFvUfQFS/ZAH9h4q2lCPQPkVhwKwmBCoX1bw1SDRNw+DPI4z
	57s9kc7xZaJ4Cz3juMY5QdeLUFnbzDZ97Cxu9G8OFiwrZfYdjkMHPSGLWHVmX0opNwudjMNvqnpNM
	bE8c0BhQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:57642 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcQiS-00000001DyJ-2rZZ;
	Sat, 12 Dec 2026 22:47:00 +0530
Date: Sat, 12 Dec 2026 09:16:59 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-hwmon@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org, joel@jms.id.au,
	andrew@codeconstruct.com.au, ryan_chen@aspeedtech.com,
	billy_tsai@aspeedtech.com, c_mykolak@mellanox.com,
	stable@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] hwmon: (aspeed-pwm-tacho) init cooling device before
 publishing
Message-ID: <386a1f6b-ba06-4b0f-a477-00adb394e888@roeck-us.net>
References: <20261212041915.2913945-1-yuanfuxie@stu.pku.edu.cn>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212041915.2913945-1-yuanfuxie@stu.pku.edu.cn>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - lists.ozlabs.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xcQiS-00000001DyJ-2rZZ
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:57642
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 22
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfIOMlpMSiHfvQmixYU6rkAKwqk5j2i2xcKRnKBMc8ucyF6WmjxJ1Zts2MPbjZm0iFa5VFGNmV+3xz2G9unlv8ZxozZIyQ5Pc/JkwpqVuAlNpaES4ZDMD
 9SHnzwS4KSAvAOcxoEigJYYkX9zHAfvtjou0uSIuueYtpLG3CFaKpE9LWkGR5fnZtoEhVW7sadVlx+yusX8N4j0M8+YmorPXWJN5ai0k4qpuoRARSey58bTK
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 12:19:15PM +0800, Yuanfu Xie wrote:
> aspeed_create_pwm_cooling() publishes the cooling device to the thermal
> core with devm_thermal_of_child_cooling_device_register() before assigning
> cdev->priv and cdev->pwm_port.  The registration reaches
> thermal_cooling_device_add() and completes device_add(), so
> /sys/class/thermal/cooling_deviceN/cur_state becomes writable while
> cdev->priv is still NULL: cdev is a zeroed devm allocation
> (devm_kzalloc_obj) and no other assignment writes cdev->priv.  A write
> to cur_state in that window reaches aspeed_pwm_cz_set_cur_state(), which
> dereferences cdev->priv to store the fan control value and crashes:
> 
>   BUG: KASAN: null-ptr-deref in aspeed_pwm_cz_set_cur_state+0x8b/0xd0
>   Write of size 1 at addr 000000000000004e by task sh/81
> 
>   Call Trace:
>    aspeed_pwm_cz_set_cur_state+0x8b/0xd0 [aspeed_pwm_tacho]
>    cur_state_store+0xe1/0x140
>    kernfs_fop_write_iter+0x1f3/0x2b0
>    vfs_write+0x5fd/0x7d0
>    ksys_write+0xc9/0x160
> 
> The 0x4e offset matches offsetof(struct aspeed_pwm_tacho_data,
> pwm_port_fan_ctrl), i.e. NULL + offset of the array indexed through the
> uninitialized priv pointer.
> 
> Move the two assignments ahead of the registration call.  They depend
> only on the function arguments, not on the registration result, and no
> failure path between them needs to undo them, so this only removes the
> window without changing any other behavior.
> 
> Fixes: f198907d2ff6 ("hwmon: (aspeed-pwm-tacho) cooling device support.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Applied.

Thanks,
Guenter

