Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68E32606A32C
	for <linux-aspeed@archiver.kernel.org>; Fri,  4 Dec 2026 16:05:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fieIW707
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgxDY3MGHz2y2J;
	Sat, 05 Dec 2026 03:05:49 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip=192.198.163.11 arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796400349;
	cv=pass; b=PIe+m3Sp+SVIeuh7qCupJximmtxWIQiVd8nDEw9OIMWfCoRVAWVNT1AqYxiihHaiVu7eR9Lfseu/zyuxllpccQVL20nyj1bPu9+8I0GsI+DHi1LGty/lLYWytYg5eISORYs099oSLJWTpWnmb3fK+OAHkYtPBLjYIQNPYQyXZWfV80vm8Dl/D7OHYoOOggZDckEoSvJzy6+iE81Wphvrt4EpdsEtgP4L9MNfJeqhVJljWkfFzLNOL8zJGsvmQ8+Hx18kSy0GNGF+IRBslv+38avW1E+o7KnXu3qYo89FRaVx59WgtfpHJalvzbCcOIM3VjKhh8K3mFv8pqe7F5Ar2w==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796400349; c=relaxed/relaxed;
	bh=ugRCiAvg0wNpCojrMISJxzldjHTzoeROk5RcwwOZ46c=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version; b=mV2ChxfRKStkxk1BuahBY23q0ALvn8XthvMX8tl9WuKarXRutRSGjP5dx93gSyZkodne7GoQpzfxHPIP24VY/EXF+h47uy3sY9x/yQYiDDz8l5LQiZYBXoe1uSfVTHGa0iPfohDCgxoksjSc4QH6tBgwj4dgly4SQQIlbEFUH3J7+c5fhzWVBeuxoT5k/LhUOd8U1pnzsE8B8IJkon9TZdIZQkwB40oJUL1+ZwznHgpouURqI+bXH94dZOzOWZoZKfTFGke/s37QChvV4UbyR5DG36Nbj0xIxHYZPDfsXlQttILjC/MdXbvrHtO/qqgYCWYaP8YHiHagjONIL1L+Vw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fieIW707; dkim-atps=neutral; spf=pass (client-ip=192.198.163.11; helo=mgamail.intel.com; envelope-from=tony.luck@intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fieIW707;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=intel.com (client-ip=192.198.163.11; helo=mgamail.intel.com; envelope-from=tony.luck@intel.com; receiver=lists.ozlabs.org)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgxDW08q2z2xL4
	for <linux-aspeed@lists.ozlabs.org>; Sat, 05 Dec 2026 03:05:44 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796400347; x=1827936347;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=ugRCiAvg0wNpCojrMISJxzldjHTzoeROk5RcwwOZ46c=;
  b=fieIW707B2Q732LGGtX8gDk7L2S+ZBT9qXrdDQ+jAqD9/01ugM6QKgcW
   gF4uNEZ3BaZE1AfCP1aDcbl0mjZ8OVvVGo2JaYXoYLXUGnnNnRfvaoLyo
   6Y0XMTN5Pd9cKzEEZwIIDiXmDFbb5Q/4y/9RcKtxDs+3YNLrZQmYXg0Ay
   YEueNpnTqLUF7VuCQAjVSmOPgGHTTr6Ot3x48BsAgk2BUwwBtolwxkemM
   0wYmYR9KIaO6+KieFAqGi/JG6dxfQBv7h2gpyz6vnQdPk9HRH/kek/vTR
   aDUwA6Q0Avrg3JXhveo39BtLEQ/VOK3XaNsHvDIHZnBidYixUwheToF2c
   Q==;
X-CSE-ConnectionGUID: ZGwqQe6hSCeMViF0hgZA7g==
X-CSE-MsgGUID: KZV6uPYfQwCSLKGJtvtmYg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5292332"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5292332"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 08:05:41 -0800
X-CSE-ConnectionGUID: 60pOa2I0SEmko+QcpBji+Q==
X-CSE-MsgGUID: 3k2FsFI8SDmrs3jIZtYq1w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14016691"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 08:05:40 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 08:05:40 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 08:05:40 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.17) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 08:05:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PO9MoJHssCcF5KO5Zl1llUlAvTmlvsvVCOlK/GtQuETmJqExSD4kLzGhXjoHr5Q9ZYxqTPIWzAv2R79RqB84UzBUpscV/t0wMgZC9gHkXSsBZtuCk6jMA8QVUsJOZ1msXpMvOslUyX/7+bwhsd955D9mSCksNL40tZGOmVc+vmgsp85jF6o45rOk1l1fDgZCraXXntAlT7UuBM5sxUug/vQ306im/Psv1LOoSXeVtp6OIhpMa1eO9RBYAu194cT2+hbwhu2KJDGam1qX6nsZxmq2zxwFvTUnvF0YuPm0M9c7MxbRA14HDQ/1Za8ZJVBaQv+OjtvtpBvmD6jOpZVk9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ugRCiAvg0wNpCojrMISJxzldjHTzoeROk5RcwwOZ46c=;
 b=DeeXG5ik6SYloanzxrsM500VIO5kPxWeYIEN607ycy4SYTz99+gBRa4pYpcID8+Lh6r6y3Kd1tgDhzST14zFNUM9A/J+cW9NPLGtHGD1bHCR4OJjFwWluqRemqoVdAqApKDsIYefxqzvdIBpCVYNJagBSIGZM5jVWSSijgMA66IvvQpgoRZdIJEPrJDfSTBgJ6omBJt+/wlIUeo4qhxcMATL0Z9jR52AKVNe0uXZrv1mOfxx502FdqBzNFnroXmxSIXllAVznxj2Orwbz3AuddH5BTrZuHEnLKEMdDukJbUZvQ2vxW44hJ0i5k0qwWtZ5KfQbcFNvWPs6KIBoojtaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH8PR11MB403433.namprd11.prod.outlook.com
 (2603:10b6:610:32f::10) by DM4PR11MB5279.namprd11.prod.outlook.com
 (2603:10b6:5:38a::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 16:05:36 +0000
Received: from CH8PR11MB403433.namprd11.prod.outlook.com
 ([fe80::b087:96e4:50ea:b5de]) by CH8PR11MB403433.namprd11.prod.outlook.com
 ([fe80::b087:96e4:50ea:b5de%4]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 16:05:36 +0000
From: "Luck, Tony" <tony.luck@intel.com>
To: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>, Stefan Schaeckeler
	<sschaeck@cisco.com>, Borislav Petkov <bp@alien8.de>
CC: Joel Stanley <joel@jms.id.au>, Andrew Jeffery
	<andrew@codeconstruct.com.au>, "Chen, Ryan" <ryan_chen@aspeedtech.com>, Billy
 Tsai <billy_tsai@aspeedtech.com>, "linux-edac@vger.kernel.org"
	<linux-edac@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-aspeed@lists.ozlabs.org"
	<linux-aspeed@lists.ozlabs.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v2] EDAC/aspeed: do not fail probe when ECC is disabled
Thread-Topic: [PATCH v2] EDAC/aspeed: do not fail probe when ECC is disabled
Thread-Index: AQHdg4p3ZZQhA9iKYEaRiq+fLgyRy7dNCn5w
Date: Fri, 4 Dec 2026 16:05:36 +0000
Message-ID: <CH8PR11MB40343352584477366613868821FC4A2@CH8PR11MB403433.namprd11.prod.outlook.com>
References: <20261204005637.2354401-1-ericyunlinchiang@gmail.com>
In-Reply-To: <20261204005637.2354401-1-ericyunlinchiang@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH8PR11MB403433:EE_|DM4PR11MB5279:EE_
x-ms-office365-filtering-correlation-id: e15869b8-db75-45a1-08d4-08df52206f1e
x-ld-processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|7416014|376014|1800799024|18002099003|11063799006|22082099003|56012099006|10067099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|38070700021;
x-microsoft-antispam-message-info: ZI8TEsw0pTidc2mAtRSTA4rCrbPqfDcAkPuOGtNHEab7M66/P0So0wv0GZ+GT7/Gc3YrNKpvTTbdHPg30beQMvOlZoZWpu/2rofupNFtc3XsZkym6OQc2Rgzh2b2Ytk1CC4dr9oI/oV5aS4H8cdgEFPd22PJh7vHdUmtbUCoBVo/x026I/XElySdE6jneoK8/vBXXEUy5r7CxpKUA+TiyzDfSslkRxolDHhV1kVsSxYdL+XGmmjHl+8sTEXr6TaNIB+aXcAGa9Myv7ljYkoJF437Ssve3ApOFuSrHT1SI8H7a9hDJU5D/HfWsWd8jExnOflUcu0bra20nFSRudhGmXFUy04usxtS9OikQN4hUYVV/1icolXmjIC/stml4BkzDpR9ggjCAkAzd/a/m/SPIo/7fWxO9n66qkXyF9FA8bgcrbx3kYW4u07B4R4Z0K+sGHRkT/w9sscEb4lQ0pUDglUv0i1v4FfXsMv4xtCmwBh966CSOeb+YRlX4NhyVKE5IgeoWEOcVPnrnXpgpvLp+CtnPcQDe8YkGrj4iaUoohpdF/loq2qYIKATYjyB1R6jj5Ug+XicAbrRM7BTkSP53XvRSd1zBN1FJY3dIeI975qCCdo8csVZuiOGLlozl45kaLTHIfVqgWQcmcTy6FcRD4KMCYBpuO9FRCIt8JZvmIDCmUbS+xCf0cnkRCUl4FDlPOUQhAOZUWxvAvrIt64oTRZac6wH+inuS8cmazhrg1M=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR11MB403433.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(376014)(1800799024)(18002099003)(11063799006)(22082099003)(56012099006)(10067099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?i7h/W9Qw2moN+dFwFhFd9ezTSyB3k9GOJqSHMYrTff26lzbaqfLkbL9v257W?=
 =?us-ascii?Q?I0990Kk8xk2BWmGMFHnIw5Is8TyC8sK9+HwqHvR3K5DffUB1AFgt/qfExkA4?=
 =?us-ascii?Q?qrmG80SkwRegNf2fwePOdtTUTgk+2bw4inTWUBf9AP0Yb7gK/xsV+JZTZwH6?=
 =?us-ascii?Q?0JsZHMFdl5zomt2vsPITvIg/GFOIpzqPHK5tw4yCAxlSZImheONKR2Rn58Dx?=
 =?us-ascii?Q?U9jof1f3QoP+Z11b7TnMGDmFVdDUcjXRVmiXC6qNcAOsajXy/h8fF3WEXu0m?=
 =?us-ascii?Q?qJZf6UYGwaz/74IlVtHSdWhFOE63ATqWJQsDLvSP9lPaKC0Fx/GkrB5V9Mjl?=
 =?us-ascii?Q?YEV8yUwZUxkBDZ4O0BW2z7wryaF1cjBcy2mIeWHJpOykeN6tTJ213f9Y3bbi?=
 =?us-ascii?Q?pq1RbCVdz4I6uO1lj7Zwbuy6lvPpz36XZpEr01v1r9UvY7EjU0IbvRzNdQ6o?=
 =?us-ascii?Q?01smUdTGlw1Dz9JudDBNd7C1yiPYEJIveypChyKzjck7zmsimh+GmZNKRHzE?=
 =?us-ascii?Q?EUtNdAm4b1pgQSoMqgsXCiOc5OFl9zVUt3JXqGKTBx7u0agTO2iV6zwh2h2K?=
 =?us-ascii?Q?z2X+j3u/FRI6M0HndbOmZMgvuNUJYMG3y3z/rVsC4Yc8XJOhRMTDCfzJCSBn?=
 =?us-ascii?Q?QxaWVpTXuuPOm8CUVMgwMo04pvO9I03lC896Pji8BIu0nE3HvrgpRwWD7Z/J?=
 =?us-ascii?Q?hHwf8NbzBi8/7JswSrs1zqoCVLlNghfcMCYnDa03WcNPuWcNLHIg9iXk+bgu?=
 =?us-ascii?Q?8Bt1UjUueO5dJS9yeyw0pfqJnk8g7FHFguEbou+PM2lcbrp4lFh4nNSelOEF?=
 =?us-ascii?Q?MMTZBesP5zSxmeAici9BBzW6sQvnwh1ZqvOnddkc5Pmum4DWipnwQBo2+hOJ?=
 =?us-ascii?Q?vk77ii663YnpYKeHclRLOPxMCzjHSEbMheIc9EQWQxZBBwBkqlEsvWQaK2i4?=
 =?us-ascii?Q?PYIh0CujuPQlsce04hK8+4Dwiex0kFFjxFO2Ohc65tFDa14r/NMy2AfzxZhK?=
 =?us-ascii?Q?/NM/6EKvEXyzmIj9zM/fR6Pmpyapn6uYZ0f40VAdU17lmgk2YDWwHeuE+XXZ?=
 =?us-ascii?Q?kulRvQWhd7ugKMQcaOc3kKIU+ixJ+v3WGyTGJjQNIiecxa+Sn2wibPGrRV/k?=
 =?us-ascii?Q?GIrEdAOqWQO4Paa2ewzKXjru90GurjRfiUPRpeZcWUy8PDRlUlPY9briCObH?=
 =?us-ascii?Q?kya2FFQsBm4qvUcTkrRLpHBDKx8dlx7ZMWjO9E+xmiXMNdp05Rc7RPXhpNhp?=
 =?us-ascii?Q?1wRzNRuvN6jmCs+kZCzdxnPALjVxhKKbINGjoCffUPNpiY9EBa1/3pPPDwYe?=
 =?us-ascii?Q?a/nf4o5HjvuxflX8IRL22+JBWskSBzO4jnKX+NRRDwKxKQlwRWK7iLtQgdFo?=
 =?us-ascii?Q?QMaN7PdYWlo7yZpCNb6kbyqw+GK9uP2LfF/oZU0sMDdS4lq8ySbQ4ouBv0oy?=
 =?us-ascii?Q?CwAxROm1wRwqgBOkYhGjVWqn3k/WrQdfdXxVKPOQNMxxzKhD0BcVL3YtK5cB?=
 =?us-ascii?Q?9CCjR50PkueXDr/B1giX8NfJMl5ZKu4J9CXi+LS6T9pkOs+SmM0PNN25UeRY?=
 =?us-ascii?Q?v2Z6ywqSqKReA5kElFwLBbKJNkJZIKIOGumRxQ/EAbPFjkNBvaQ8L4MjIjsC?=
 =?us-ascii?Q?BRLodBLR5RJN0dLA5gxHKpFDuBFQhG/80jICFXodMz+Tl/8Li7nmjRSjPCyx?=
 =?us-ascii?Q?kj+8FzwcSbZFiRpoJUp3yzYBylEHKxInt/FgMMY8fLevUb/x?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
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
X-Exchange-RoutingPolicyChecked: jZ23q2vV318N1oSA5EKd40qwz7xibckV0CCFhgl137Z6U3WfnMCeM9toa8unA9vhrLzhrZQ0DXEQIctDR3Uj27M9Z9QvzQQKLg8BPYWLJZviVBieb4HxQgP2WtjxmAYayoaGcJDBtUvoA61xKzh0VrQ0VXtXee3bNePAIBqnPCYhoRUxqQlTW2EWw9Bke+HUVlJddFgXZT8FB+zzeb0G6cmCPceU2OtML5XsshviZmzDq3PovsogPHl9qPa5ELa7x8CkT6kQCX1tY5Jvb8g6Idyc/kbLNTI1ClpvBohn9Z8e2y0KCSNeOgGUR0yA6CUMR8PlIgwbNLL8iTbTzZIwJA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH8PR11MB403433.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e15869b8-db75-45a1-08d4-08df52206f1e
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 16:05:36.5999
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: uPVNQmSMxLaheX6nTA9ZOXvXdji52mmUA3xl2ITc+edpo30g46iPDS0RBeWb4ANo1+qd9nPQTfPiWkFluXo+kg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB5279
X-OriginatorOrg: intel.com
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Running an AST2600 without DRAM ECC is a normal setup, but
> aspeed_probe() returns -EPERM in that case, so every such board logs
> "probe with driver aspeed-edac failed with error -1" at boot.

What's the use of an EDAC driver on a system that doesn't have ECC enabled?

Checking that ECC was enabled was an original goal of the "Bluesmoke" commu=
nity
project that spawned EDAC drivers.

-Tony

