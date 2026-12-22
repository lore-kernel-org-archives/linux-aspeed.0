Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2592D606A31A
	for <linux-aspeed@archiver.kernel.org>; Tue, 22 Dec 2026 09:57:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Up8wxnPG
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtrBw28prz2yVP;
	Tue, 22 Dec 2026 20:57:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797933432;
	cv=none; b=Urmc6G6EatmHfm3H1hx8s8MU2oQYkuSWIQx2RK5lhC14+lleZzKW0CDE5DOptVjhBrSn9MMMgrue8xRXbv4IEcIcGmZCtVYO7ibBg9CuYzxSws/2zSZ1I82FUAg316kURSvoPVhX89D5a/AggmX1ZQLVwW/T3ZOIWAsi/GbKoNUDEHMOzkbt+z9Ritou///dt3ARLeQacsknTjBilBvYQbU7vQzSEt8hW+JCSFWA78qX1ZhezPtdn/u9YdLD5aAkq1gL6G5DujCf41oybXMAYuvukTdRg7ShND16tI9zGP2c8LvgDv84boemiJuNK0I/gYPg2nu/YrfUoBdRYIdTFA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797933432; c=relaxed/relaxed;
	bh=RBpTdSISXyfuXIQFGxoha1BWg/Yxh1QBE32bVPBfXJM=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=KPmKSyGKpZRNoQJKTNXQNg1gpxhW8TydrXqvuH2/ZjjhNbdnlOrBPbKdHoac76i3pTmlrKlFaeDsbEIF6shDFHY60yxeQvdpE1qZZ/knKnTUadWI7NWgL+lWbhOTW3oBus0TOdJioks8eTc33bNmQx5aonehNsoA25UGUPydNz1ScvCUGJw7qR73T220azma6M8gk082rEFzy7qf8rTXkReC97CuCXMyiNegso89kixkmYA7VB3956RzHxN07QJX5HyWOGQtmBJy88deeURxmIbvI5JtJCDWVSehDlA4nY8DB/qRgV3hWhzm8Bew8L/HE8r043RLrRAANV1mXaSNOA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Up8wxnPG; dkim-atps=neutral; spf=pass (client-ip=192.198.163.14; helo=mgamail.intel.com; envelope-from=dawid.glazik@linux.intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Up8wxnPG;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.intel.com (client-ip=192.198.163.14; helo=mgamail.intel.com; envelope-from=dawid.glazik@linux.intel.com; receiver=lists.ozlabs.org)
X-Greylist: delayed 64 seconds by postgrey-1.37 at boromir; Tue, 22 Dec 2026 20:57:09 AEDT
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtrBs4TK4z2yTH
	for <linux-aspeed@lists.ozlabs.org>; Tue, 22 Dec 2026 20:57:09 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797933430; x=1829469430;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=RBpTdSISXyfuXIQFGxoha1BWg/Yxh1QBE32bVPBfXJM=;
  b=Up8wxnPGPxP5V36CJuJno4QJ/BDnms/hhi85Zx5z0mP3AjyMGJek6ZuV
   kVM0jqRhBRUU0/bktoW5lPdaOqIlRMMLPBWAvIE5AvK/xQ7DQlG2HlvYr
   J23cMza0Ta5BesT3mGq2oA9tF8Fk8AcJ5QLueIevQMePDS8evviinCBwb
   ryUvAWwdE4W9BqNpVomUE4FLgIa4JvH+qwhogCYneA63EopLE/fJpo3XF
   /OKG8TmFNXYwjgqy1d9btxE0+MDPz2Eeb5bUysAYtK0aVGmzWSj3gSccm
   kBZjoe1rR94wgX3KJdb3LEpBkARF2TaL+3YVgz3kfKu4CN5j5pQ37NuZW
   g==;
X-CSE-ConnectionGUID: rKVO9loFQa633b5dr4VTIw==
X-CSE-MsgGUID: QIS2seY/QBuv8QUCYGAHVw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7009519"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7009519"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 01:56:01 -0800
X-CSE-ConnectionGUID: BVmGLOZfTamp9+2K1PWlFA==
X-CSE-MsgGUID: 85qZPNhHSZuvRu8P4tI5nw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="18934880"
Received: from unknown (HELO [10.102.89.42]) ([10.102.89.42])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 01:55:59 -0800
Message-ID: <1b767cb6-d8ff-402d-819a-c8cd01400a1e@linux.intel.com>
Date: Tue, 22 Dec 2026 10:55:56 +0100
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
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] ARM: dts: aspeed: jncrp: Add host BIOS SPI flash
To: Tan Siewert <tan.siewert@9elements.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>,
 Andrew Jeffery <andrew@codeconstruct.com.au>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org,
 linux-kernel@vger.kernel.org, maciej.lawniczak@intel.com
References: <cover.1797890769.git.dawid.glazik@linux.intel.com>
 <ecd44fd4b62a07bb0d34b5c580cb1820fd4f50b8.1797890769.git.dawid.glazik@linux.intel.com>
 <179789345360.504257.2224707241935657841.b4-review@b4>
Content-Language: en-US
From: Dawid Glazik <dawid.glazik@linux.intel.com>
Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173, 80-298
 Gdansk - KRS 101882 - NIP 957-07-52-316
In-Reply-To: <179789345360.504257.2224707241935657841.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/21/2026 11:50 PM, Tan Siewert wrote:
>> Describe the host BIOS SPI flash connected to the SPI1 controller, so
>> the BMC can update the host firmware.
>>
>> Signed-off-by: Dawid Glazik <dawid.glazik@linux.intel.com>
>> ---
>>   .../dts/aspeed/aspeed-bmc-intel-jncrp.dts     | 19 +++++++++++++++++++
>>   1 file changed, 19 insertions(+)
>>
>> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
>> index 8eae2b91feac..3cdb90ff999a 100644
>> --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
>> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
>> @@ -300,6 +300,25 @@ &sgpiom0 {
>>   	status = "okay";
>>   };
>>   
>> +&spi1 {
>> +	pinctrl-0 = <&pinctrl_spi1_default>, <&pinctrl_spi1cs1_default>,
>> +		    <&pinctrl_qspi1_default>;
> 
> You're enabling QSPI but then only set the bus-width to dual SPI? Are they wired
> to the BMC or not? If not, then drop this pinctrl set, set the bus-width to 4 or
> explain why you can't use bus-width 4 if they're wired.
> 
The flash is accessed in dual I/O mode on JNCRP so the QSPI1 group isn't
needed. I will drop it in v2, together with SPI1CS1 since only chip
select 0 is used.

Regards,
Dawid


