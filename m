Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73CF3606A31D
	for <linux-aspeed@archiver.kernel.org>; Mon, 14 Dec 2026 07:48:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SMBc3RaV
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnskV17zHz2xNT;
	Mon, 14 Dec 2026 18:48:50 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797234530;
	cv=none; b=PnzK+qOD+NNYKJDaqM7nHJtaOLeqcsZ3AA2gxHS+Wsxs/WGJdvqwVxwEDvzv1gE76DcciUF6QvXMR4JtwZD2iHZxpJMdSmK2Y5JkzOtvY6VIdwYGPK3EsU7zZ/8u9h9Dcr3MoNNkygGkXRXcZhTP6AZVs+mlaObPIXhnHrGvWATR56ynLCk62hABTc0bDJYPR26L4V1m28DlynRBN7YGnzG7N8KAqYmVlA5aFnXLSDM0K2yqKep5E3uPfF85Nd5HkI6jfCpdZACmADD//6DO9eEnc2gjOX3rX2FCCtK7OqfOvmfh11VSLD+Cl8wVes095WpytRUvNOvu3qFQ0UnUNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797234530; c=relaxed/relaxed;
	bh=mwhGZAMx309bpVYslsu7ydKmGFyD2IvFSabV860zJTQ=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=Sb7UAEaXK0M3rKjlfmMI/6l1lX+THqvoU90OZvA634QFVM4YzRPp4zVS+bDVCntjqO2aSiWChdJBRD5V6lj4vCAEVhHThoSSNIyWSlmT+gudSFsOr3sfqe+w2poE6mnhTv2euMg0X0zm5jG8on5Hvoi1dm/5Anku6jTrucgje8eXD844JscAmFiQPuIRy468JqAko94aCt9pPHxv3mrOU7SDFYdiLiyhNtadhwunUIk6/TJyP+IaudIMDvZ/tKNMgdEyVFbO4mFiH3DnT3T7dgXm+dkhRsvmlXdND0kz6UGM/4gh0AyDDNixGfcPqLVLhn39cy69SfrFMsIfMmkpqQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SMBc3RaV; dkim-atps=neutral; spf=pass (client-ip=192.198.163.18; helo=mgamail.intel.com; envelope-from=oleksandr.shulzhenko@linux.intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SMBc3RaV;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.intel.com (client-ip=192.198.163.18; helo=mgamail.intel.com; envelope-from=oleksandr.shulzhenko@linux.intel.com; receiver=lists.ozlabs.org)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnskR4mWHz2xM9
	for <linux-aspeed@lists.ozlabs.org>; Mon, 14 Dec 2026 18:48:46 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797234529; x=1828770529;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=mwhGZAMx309bpVYslsu7ydKmGFyD2IvFSabV860zJTQ=;
  b=SMBc3RaVUEkLACwKA+ZM8vND2n02fuFlPwJZlXhlusTcsEaInSau6BU1
   fnW/amAWfIFG2mv31hwxsnOOSeQWHOtBgAqRCUtiCYib59RPNd20Mw/2V
   ntKH8ERSGf7EIx0gWKtZgKmTxft3PuQoaXVk1wQPkGyD2RxH8jSq52dC6
   /2FcgMPJ5louWtjlg8Le4lmqYYCe7JH+kGxK3AOMxTeqQw6fe5ZSpgBhe
   KmK8UDH0Ks0pfrNd5eQeoIGFjvOmTgVvaiwJdm6MjYLUI3qjwpmWZuc9g
   BxzFsWzODkZOWSMnk5WWMD8KouEYrX7NMjvlpNR6KBoZ1v2Bcq6lzZPkH
   Q==;
X-CSE-ConnectionGUID: atrhIy95R+KQ9o0SjfyFnQ==
X-CSE-MsgGUID: FCWS/P0tQVeGBOB9u54P/w==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6240409"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6240409"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 23:48:45 -0800
X-CSE-ConnectionGUID: TU1MH6lqRCmdQI00uk8jkQ==
X-CSE-MsgGUID: SpYN4mjTT3220rQZb7UsPA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16717291"
Received: from linux.intel.com ([10.54.29.200])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 23:48:44 -0800
Received: from [10.245.97.97] (unknown [10.245.97.97])
	by linux.intel.com (Postfix) with ESMTP id D7F0520B8CD1;
	Sun, 13 Dec 2026 23:48:39 -0800 (PST)
Message-ID: <ca2801f7-7335-436d-a9e5-f3b53d8b2229@linux.intel.com>
Date: Mon, 14 Dec 2026 08:48:38 +0100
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
Subject: =?UTF-8?B?UmU6IOWbnuimhjogW1BBVENIIHYzIDAxLzEwXSBkdC1iaW5kaW5nczog?=
 =?UTF-8?Q?i3c=3A_Document_generic_bus_timing_properties?=
To: Frank Li <Frank.li@oss.nxp.com>, Billy Tsai <billy_tsai@aspeedtech.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Ryan Chen <ryan_chen@aspeedtech.com>, "tbevis@amazon.com"
 <tbevis@amazon.com>,
 "linux-i3c@lists.infradead.org" <linux-i3c@lists.infradead.org>,
 "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
 "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>,
 "linux-aspeed@lists.ozlabs.org" <linux-aspeed@lists.ozlabs.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <20261203-b4-i3c-hci-ast2700-v3-0-e8b9553560ed@aspeedtech.com>
 <20261203-b4-i3c-hci-ast2700-v3-1-e8b9553560ed@aspeedtech.com>
 <c8c02595-f61b-419d-8f71-3f540e3299ee@linux.intel.com>
 <OSQPR06MB7252AC140445A0B26107E9DF8B532@OSQPR06MB7252.apcprd06.prod.outlook.com>
 <axxQKtm2ZI6FIpPs@lizhi-Precision-Tower-5810>
Content-Language: en-US
From: "Shulzhenko, Oleksandr" <oleksandr.shulzhenko@linux.intel.com>
In-Reply-To: <axxQKtm2ZI6FIpPs@lizhi-Precision-Tower-5810>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/2026 8:34 PM, Frank Li wrote:
> On Fri, Dec 11, 2026 at 10:45:24AM +0000, Billy Tsai wrote:
>> On 12/11/2026, Shulzhenko, Oleksandr wrote:
>>> Hi, would you mind submitting this binding separately?
>>
>> Sure. I'll post it on its own, with Frank's Reviewed-by and the
>> description style fix he asked for, and Cc you. The AST2700 series will
>> then depend on it.
> 
> Needn't post it single one if not other person depend on that.
> 
> Frank
> 

Hi Frank,

I would like to submit the patchset for implementing the same properties 
in the DW master driver. Since this particular binding was reviewed, and 
HCI submission may take more time I asked Billy to submit the binding 
separately.

Would you prefer that the binding remain part of the original HCI 
patchset, or is submitting it separately appropriate in this case?

Thanks.

>>
>> Thanks
>> Billy Tsai


