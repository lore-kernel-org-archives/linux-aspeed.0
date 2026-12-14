Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB3556087819
	for <linux-aspeed@archiver.kernel.org>; Mon, 14 Dec 2026 09:08:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c6dbaXaz
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnvTs5hNMz3c89;
	Mon, 14 Dec 2026 20:08:01 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797239281;
	cv=none; b=AjjRdY8DVODJLxDW7koTEeOEi+ArnJwBREXQshVWPB0+/NrCui3HEYS2szboAoRrgOl0uZfEHdRfosD2OSvEOLbNnrkI4Z1huf1cbc/94rwReIQtbqaOA07f9aRwKYfpxD6BAOqTXC1R5mSaLNNvP4GDX18RDrBoQbrn7Bq7wWKHto2wJYJLY4Ldesbes+PtKfDdlp84rminrLNepYxF2rtAJMNG3sx/EddfWZnFGm8LzCyEChlSJhU+WAmUSrSFIWhWRCLlL+kWd71u82W9iYXE/ZmOsGk54GmhRRc0lp94xHx8qPk56PtbpRT0swheaDQ0cPz61cTGhNN5W0dEag==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797239281; c=relaxed/relaxed;
	bh=5I4aVrCJ3T7LmrddE1Q/SaZz6aPtwz5w6Q6bz2+U0I8=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=IxzQnSJ/zysz8pBPMrn6yWPzJ6/bMKYFw+ePZB4eZ/T186MfJQAAHzDl3RJqpnyKYPV7j1unWt0tUvyr1n8GQkkkt/uU0CEU0q8sAyxV2v+0RDPdEZToaACo+BNuKouoMEW+rriu6K9FMXtPxMQ/zDWTcIs3vcrHnJ0Fa6pfG8eoRv1JUiW0sydIMliQm8ouoL6NaOdM7uw32NeSO3q+zqiyFw88tZsl+Jf/boekM2za25Djb92mcdLIn0MLaEf6AVWcBHFoCDGx814965DphjUqsB4nhFQILc+kcJk3ebQJURHikTsecQ4vOSCgqaHb2kWW6UubV4XG/C7MfHuR1w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c6dbaXaz; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=krzk@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c6dbaXaz;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=krzk@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnvTr4ccpz3c6n
	for <linux-aspeed@lists.ozlabs.org>; Mon, 14 Dec 2026 20:08:00 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 94094431F5;
	Mon, 14 Dec 2026 09:07:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCB581F01801;
	Mon, 14 Dec 2026 09:07:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239277;
	bh=5I4aVrCJ3T7LmrddE1Q/SaZz6aPtwz5w6Q6bz2+U0I8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=c6dbaXazNY7d2Fh1dAr2EHI+WkV8/e2mz8JYETIdb5IpAJrteWN9EW8EIMd3zVcQR
	 S3rWhFC3FWhmsVSIwJCntPJNgVJQ6lx3lJQfw3SQyBdzm2dUMyqC6NKCFmfDRIhpDj
	 1Ee+G2ReS3ACdkWWkTmhVuoUkrbxwPBvazzqzA/Hu0bxRt3HdNzk1pmlVIuBwXHfNF
	 K5vi7bYR9wiRR2tFhWndzoHP0KrdbKJpmio9/s71kc1goYoioZyRh+VSHHTjHyfU96
	 sCpyEYeLMWUUC8EDPE/dnCdGy9BDjkL7PPaDEArfki7wDVn2ZAovdrQV1OaYt5lBGx
	 S1fieE+8/R9cQ==
Date: Mon, 14 Dec 2026 10:07:54 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux@roeck-us.net, linux-aspeed@lists.ozlabs.org, 
	linux-hwmon@vger.kernel.org, andrew@codeconstruct.com.au, 
	linux-arm-kernel@lists.infradead.org, c_mykolak@mellanox.com, linux-kernel@vger.kernel.org, 
	ryan_chen@aspeedtech.com, joel@jms.id.au, stable@vger.kernel.org, 
	billy_tsai@aspeedtech.com
Subject: Re: [PATCH] hwmon: (aspeed-pwm-tacho) init cooling device before
 publishing
Message-ID: <20261214-tan-hornet-of-fragrance-f1ff4b@quoll>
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
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212041915.2913945-1-yuanfuxie@stu.pku.edu.cn>
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 12 Dec 2026 12:19:15 +0800, Yuanfu Xie wrote:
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
> ---
> Tested on Linux 7.4-rc6 (292ac9b693fa, KASAN): with the unmodified
> driver, a write to cur_state during the probe window crashed in 3/3
> runs with the null-ptr-deref above; with this patch applied, the same
> trigger succeeded in 2/2 runs and no splat appeared.  The window is a
> few instructions of driver code on real hardware, so in the reproducer
> it was widened to 1000 ms with a kretprobe module on
> devm_thermal_of_child_cooling_device_register() and the device was
> injected through a device tree stub; the target driver itself was
> never modified.  The patch also applies cleanly to torvalds/master
> b83b037f934e and to the mirror master e844957d (no runtime test
> there).  A reproducer is available on request.
> 
>  drivers/hwmon/aspeed-pwm-tacho.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof





