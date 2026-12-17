Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E854A606A69E
	for <linux-aspeed@archiver.kernel.org>; Thu, 17 Dec 2026 09:29:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=BYqUfBy2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqlq93WJXz3bmH;
	Thu, 17 Dec 2026 20:29:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c110::3" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797499765;
	cv=pass; b=f+5mm+2SN1BIgG18lCLMzanJbDFUd+gUZZgTgdWAK1ItjQsakMwXyJitvYDzU4yC0cYnKPplhyxZXpxPqgafQpXHv5V8b+9FFlJ+bZeSMte3Kq2J2bCmHHgXQe2Dg5ZfVyGTa495fUTm7L9dI4ZC52YPGa4QFNqwsbsuna/5D+0WuTcphCDwf6K/WBBexDhGK8g7jNm+bPcffZvBaIfaWduT+vD7LFH3Svrz/6a7sBqvDueHA4sfuPSex0XgkixGTJpCTypYPiEDLlXwQFkpIL5/AiAFtD50tVKxlLqemyie1ZkEOicHjGzH7zLT8CRiChFlNY5NguuWwyGhQWpylQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797499765; c=relaxed/relaxed;
	bh=m/3qTXtUz7TKEvRuGTrlZh/vskq9UPegxXxM5Gm9gzg=;
	h=Message-ID:Date:Subject:To:Cc:References:From:In-Reply-To:
	 Content-Type:MIME-Version; b=h1oNZn1EAa0ZxiofljtMFD6w6wOHyRYSXl43atydG7vXaKudQ9mb9GXzcvH2YEnEhaBm5Ea9m0s6+OR3rrZ/QoHdpStvpSWsfmaB1mGEq9ROIAGA2B8+vW+XFNFPrXhFiHcf7kOj3EqcHuMnUlfF+k6hOBkz3XS1DmMQrq+s2Rw/+LzS7oY83nJHPsPj21KEkcTETAWaE+H4gOutT+dcSZE16eHK22UniU9YwQMYUQ2GxswsPB/tIFM8YNH0pa6Lw2BTDV1LXaUaYaIPo7eSrpozhY8NEgL7swL+GWdK3QzFWgipoukyQTr/U8sqPA8OHc0z2I3NSkZcui/LhAVZJA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com; dkim=pass (1024-bit key; unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=BYqUfBy2; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c110::3; helo=bn8pr05cu002.outbound.protection.outlook.com; envelope-from=krishnamoorthi.m@amd.com; receiver=lists.ozlabs.org) smtp.mailfrom=amd.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=BYqUfBy2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=amd.com (client-ip=2a01:111:f403:c110::3; helo=bn8pr05cu002.outbound.protection.outlook.com; envelope-from=krishnamoorthi.m@amd.com; receiver=lists.ozlabs.org)
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azlp170110003.outbound.protection.outlook.com [IPv6:2a01:111:f403:c110::3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqlq70vb0z3bcy;
	Thu, 17 Dec 2026 20:29:22 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Izn+xzS8QAT7cvbJUz9M8Vkcy8vu/MZ6/KQyrg8vzcHyy/IzJm41asmtwHoG1dHegDc1qdP9pQk+zaF5XnMkVD9JlHYJY0soxlPLklTmy4dZMvoh7LaNpcrDdweZJMgubfd1ayjVoPusvpSxazRTl4/QMcPx7TGEJdTMbu0R1dIZuojc7B22HP8VbYXvRgaCg2ngGtGNSQuvKB9ci1ms7SPl9GJPYKGu64Az3jlpl0bzdzDHSD6R7f2L4Jo43Boqr3noXecYEt8w/aBowXteY543WIIBHIuLf9yRESW1YaeMIHyPv1g/PoGsb18VXFi08LCi7d4yPdTWA213ecMjgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m/3qTXtUz7TKEvRuGTrlZh/vskq9UPegxXxM5Gm9gzg=;
 b=qA9sgNPtqrS3y3ux26f/eWXQQwpZxCcTPMI+8dxrdytrvSb6uEdNN7vGz8foVr4/rDVBMOvsEBHBK67QCnNJFHz99s2P8EAVcyjPmw/pAJY+f3TjMkIpL58vKVgYXvXIkN5W11gvTd8c52F1RTs1bymYKjVCCYru51MfDeTZsE9VXnPuF9kUBvvguqVVr5TGIPPOepg9kt2u7kI76WRckS3EJILP6NwieUeZXwgUnXeViOLMLsx2qJe9//xBRWAkrzOY/n2SyV4G9YZf1IuJFfHD/EXkxzXBGGI7hdA+kAH24qD3BtEMbghT/1nqaGeC/RkDrXZuLPm8AiZJGAxkjg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m/3qTXtUz7TKEvRuGTrlZh/vskq9UPegxXxM5Gm9gzg=;
 b=BYqUfBy22PPw8h7h3522UkwLGBDcK/iESMZKnii46OtjaMNYtrfQMJt28bM79YaIdQv6C8tObrfWort20ycWOLbtq9VXghrHQZVVEJ9nMhFAP/Oiyhu4JLtzbc9VXnRVc4d2Qf0LyeoISPkNZbeKrVMmhely3IOkGHfO9RJZwUQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB9733.namprd12.prod.outlook.com (2603:10b6:8:225::13)
 by CY8PR12MB8338.namprd12.prod.outlook.com (2603:10b6:930:7b::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 09:28:58 +0000
Received: from DM4PR12MB9733.namprd12.prod.outlook.com
 ([fe80::aeaa:23b5:1d59:602c]) by DM4PR12MB9733.namprd12.prod.outlook.com
 ([fe80::aeaa:23b5:1d59:602c%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 09:28:58 +0000
Message-ID: <fc08b0f9-feba-4635-b029-f1d865f0112d@amd.com>
Date: Thu, 17 Dec 2026 14:58:45 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 0/4] espi: introduce eSPI bus framework
To: Gou Min <goumin@linux.spacemit.com>, Greg KH
 <gregkh@linuxfoundation.org>, Mark Brown <broonie@kernel.org>,
 Arnd Bergmann <arnd@arndb.de>
Cc: linux-kernel@vger.kernel.org, linux-spi@vger.kernel.org,
 chrome-platform@lists.linux.dev, linux-acpi@vger.kernel.org,
 linux-riscv@lists.infradead.org, devicetree@vger.kernel.org,
 linux-aspeed@lists.ozlabs.org, openbmc@lists.ozlabs.org,
 spacemit@lists.linux.dev, Benson Leung <bleung@chromium.org>,
 Guenter Roeck <groeck@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor@kernel.org>,
 Aurelien Jarno <aurelien@aurel32.net>,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 YH Chung <yh_chung@aspeedtech.com>, YC Hsieh <yc_hsieh@aspeedtech.com>,
 Ryan Chen <ryan_chen@aspeedtech.com>,
 Akshata MukundShetty <akshata.mukundshetty@amd.com>,
 Maciej Lawniczak <maciej.lawniczak@intel.com>,
 Wang Yang <yang.wang@deepcomputing.io>, Yixun Lan <dlan@kernel.org>,
 Chunyan Zhang <zhang.lyra@gmail.com>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>
References: <20260804115259.4065638-1-krishnamoorthi.m@amd.com>
 <9FBAA501C911673B+20261209141920.770591-1-goumin@linux.spacemit.com>
Content-Language: en-US
From: "M, Krishnamoorthi" <krishnamoorthi.m@amd.com>
In-Reply-To: <9FBAA501C911673B+20261209141920.770591-1-goumin@linux.spacemit.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0006.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:176::6) To DM4PR12MB9733.namprd12.prod.outlook.com
 (2603:10b6:8:225::13)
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB9733:EE_|CY8PR12MB8338:EE_
X-MS-Office365-Filtering-Correlation-Id: ec126e77-52f7-44aa-65b3-08df5c202d96
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|366016|7416014|376014|1800799024|22082099003|18002099003|10067099003|261021121427099003|261021135927099003|261021130227099003|261021123027099003|261102123227099003|261009223027099003|261022115727099003|261022113327099003|261028144727099003|261026121527099003|261022105027099003|261022075727099003|261026140227099003|261026130827099003|6133799003|4143699003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
 LQ4MBwdzTuX9qf86ZplhpW8lXzkDQvbynS98Hg/I2gObTnWUA4wP5rA0lctK80Sj6yNV2KTQxCuSJzlyhpLLZATfy/fjCfl28+dCpvEmp7qr5pmMKYY7QhBk+h8zkA9BPDdt8w4HicJlhO7UUITi44vjUJzKQAfUfRdydWr6DDn4H1Hr3ULhX4doyHbpZKAompZmF5NF7XXriCniD6mDq3Hc1RJdefEATY+/cJ6Y6fOFYFakvdVLFlTiO2WJJUbP9Au4PeW3iSZb/I7fp/Q93Oc75O3EWlu6G4WpcLWFoWYqkoLC0xvbcywpsdcRDq58eow4In0s7uc0fmjRayhHh5Oo4V3DqaFCwbQO+c8w66aQHmuJrYBZG0834RrX/t/yzl+K6AOkUYGKcotztMhekgRUKM0B1hQZ35zhBguzuUITLt1rLKSmsdiR9L1f4R01oLPDnmvuk2H/UyfRBRyA6u5BboLC4Pj5vJgCjvwRb3gSwktJzFrz2XP5OEotq2DU5+KbEm70EX3Hx5+n2q5x26ufHQB7aoCXTj7xA3MuimiHdxH9YtYIG5s03RxauTnCNf6sjbp31OmLxGqo976yP4UFwFfMpnABdlkZAgqMe0hdtD7SDbkfLxgq6+48lgzmVzcAqSPhcUQu0wPfq7P2FyXcfCh+a4KOnfrZjFtmxVI=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB9733.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(376014)(1800799024)(22082099003)(18002099003)(10067099003)(261021121427099003)(261021135927099003)(261021130227099003)(261021123027099003)(261102123227099003)(261009223027099003)(261022115727099003)(261022113327099003)(261028144727099003)(261026121527099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026130827099003)(6133799003)(4143699003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?R2ZMR0g1eTJJcHpLckJyeGhEbjVBazg0MFF0TWpFbHIxOHBGRHRTemtHYTQ0?=
 =?utf-8?B?UHRseGtoajhzK1loQUtvZFFxVHh1Ym8ydEdNT0h3NTRIbnNxS3kzRXFkMUo2?=
 =?utf-8?B?R0hQUmlpMFNSVUNxY3ZsQW9XUlcyV01IemxWOEF1WUI1RlRzakxnM29YdXds?=
 =?utf-8?B?ejdMb3pCNTZsRU1wY3IzRzBxeWxpdW0ySXBvdVFTQWV0K3VyZE43eVJxb0o4?=
 =?utf-8?B?L2N2OHNDQmhsaWhIMXNmZVNxbGJDYzVzWDBlT1NVZS8yeW8xbGJCZytMNTVN?=
 =?utf-8?B?VGJIbm9pb0E3SnEvSHJ0UldTeHF6NlpkUDQwYnFJQS9YQ2dqNXdscWN1cWV5?=
 =?utf-8?B?bUhKdUd2cithNnZlWU9kb213MlpDNHBta0E5a2RUNkRQRDN2ZzIxTVBiTmIw?=
 =?utf-8?B?UzJGR2JiaFNpVXkzVitEU3dYRnRNSGdxVzZuZ2JxemI3YXZYM0FERFVKVlhD?=
 =?utf-8?B?dHdrY0NibGNWa0FjakJ3Z3Q5Y1cyRGJnRG9ZY3BOV2dGZjUxTlUzUU9GdFdU?=
 =?utf-8?B?bmk4YXNkVXlaR1ZUK1Vudm5McEYya2RaTEZsNldlbVFRVVhYK3hRSFIxUm02?=
 =?utf-8?B?OUNtbUdaaFNkblJtV0JjVkFrcmpjamk1OXUycnRhRTJCZUh0blpIR0hrR0lh?=
 =?utf-8?B?cWZJckx1eWx6U0Y0LzJyamMzUDJRVXNSSWFyamUxMnBvYXUySjJSMHhsdzV3?=
 =?utf-8?B?YkJmMTkyY3BpSE8xb2JxWUxWTTY1OHE0NjUwN2Rzd0ROcHpYc3BQYWROWDlo?=
 =?utf-8?B?dGlsQi9CR0h3VkZoUVB0K2IwZWRqbHo1cTBvcDRkRTdxeVdrbmdRbC9WWU8v?=
 =?utf-8?B?b0RrSjdiemIzUGpENjk2L29Cb2hZaklBNFpveEl0MVdkaWc3VG8zd01Yc2FP?=
 =?utf-8?B?OTgrZitzRGRrcGVQRkpPakRDVmFuYTYxQ3lnS3pGT2ZRNHd5eEg3ZldVa2VK?=
 =?utf-8?B?RXlGMmw3MVdTRGd2VzloRVpZRDViTjZMaHIvTEhQTVVHemVVV2FYamU4ZlFz?=
 =?utf-8?B?blNwUlU2b3llOW9pQjFQNmNIamwvZjduSkdvQ21vcVcrcWY5N1VzTDFyWGhL?=
 =?utf-8?B?QUpRNElLOGI3eDNneEtrZVZRK2xpMC95ME5FOVhXOFNZdUREV3pEM2pXS01n?=
 =?utf-8?B?eEdtUTl6N1k0WEQxKzU2ZE9oSGt6SUtFUFZxTlJQTEZuVGhmbXh3SUVEU1lZ?=
 =?utf-8?B?NTFxOFZxcHJmcjBzU2Fna1RnKzJuWGViSFN5dGw0UnJtdzY1QVhycVh2dXAr?=
 =?utf-8?B?ODY0dk1QRzJoMWhVbTRRT2lILzRwSiszYmxRcnZ0dzVlY08vQzJJNitpRjVm?=
 =?utf-8?B?c0lYZ2ZUQ3BKdmRHRHk2NDZDQTJheStXQzE5UVVkVjhtTWkvNGYyWk53enhZ?=
 =?utf-8?B?b0p5OUVhOXdLU3YvVXlQbDdPeGFhbnZKRXVFZjdxVVI5bEFlbkRnN1MvUTBz?=
 =?utf-8?B?RGphak5aaFozWk1PSTRxMkF6VEpld0M3NENPNktMU1NGZVZGL1RlbjVwcDUx?=
 =?utf-8?B?a1RCbkNjV093L1lxei9QNVlacVBHN2cxOEp4cUFqMGtFUG5CRXp5dVQ1NXBr?=
 =?utf-8?B?OWRkVjdudmpXakkrREhlVTQzQytoNWhlMmpBNzcrT2dvZmtha3YyMEJUQzBk?=
 =?utf-8?B?aTdsUWh0UUFxZWJ3MDRMSzkxUU5tZmNoRVlzOGNVb3B4ODI3L3dQeUdCOVFP?=
 =?utf-8?B?alZhYXUrWWc0cThSeXJFdTF0bjZWNEhBVHZzTCtMdVdUT3Fodms5LzVhVFZJ?=
 =?utf-8?B?UnZ2Q05zSnExQWxGVTlmVGV0ZTNSQlc1T2JpT0R5YnZRc1VkR3dacTVYNXFM?=
 =?utf-8?B?ODZXNmRENDh1TGFCcFljRkRYRkdva2VyZG1lS1E1bEZnK0xENURQdFBtazVP?=
 =?utf-8?B?Ukpwd3prbENzUkxhYWpkZWpVTURBbkxTcSt3Q29PK2QyWmxpL1NnM3pOWEJp?=
 =?utf-8?B?WFhwaVh5NUZtbFI3Rm1JVmJhdFlMeXRNZEpJRFJKVGxCS1FsUzhKM0NKUWRU?=
 =?utf-8?B?VWVaekQwaUJmUEl3cFYxN0wxVzJMeEFOejUrUXYxWkZ5QW5CVms3SEpRWC8w?=
 =?utf-8?B?MWpGYy9RZzJnK0lmQW41U1E2djkrRGY3ZUtSVWhHdXlnNmR2MXlSTnlGQTRH?=
 =?utf-8?B?cFFXSGJYVWlTbFNBOFpzRTFIQ2tjZlhNRFFlTmVCQUhmSWlyUHp2T0x0ZnRQ?=
 =?utf-8?B?bmtJb05FOVdraitjK0tPUk5ZcC84QmU0QXZIN1ZsMk54eUloTzF3K0lGb1JN?=
 =?utf-8?B?U3czak9HbEdVL0RCRDRyVTV2SmVQVmxBVEVpaVFMK3dvZE5BbDMxS1JFb3dl?=
 =?utf-8?B?dzl5bW9KSXlvVndIelo3RFBLdituT3l2dHByYmxSUXdEa3NTY1hYQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ec126e77-52f7-44aa-65b3-08df5c202d96
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB9733.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 09:28:58.5065
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Cb6PstAQQebZPdTLK3ueR45c4RZSfXuauJsR54kKir1xjP61u2QuaYpOxxJSwA+x1BPSlTch3vGXgcunkLMh0A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB8338
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Gou Min,


On 12/9/2026 7:49 PM, Gou Min wrote:
> [Some people who received this message don't often get email from goumin@linux.spacemit.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
> 
> On Tue, Aug 04, 2026 at 05:22:55PM +0530, Krishnamoorthi M wrote:
>> Feedback Requested
>> ==================
>>
>>    1. We chose a dedicated bus_type for the reasons described above
>>       (capability negotiation, four independent channels, asynchronous
>>       ALERT#). Does the community agree this is the right direction, or
>>       is there a strong preference to extend the SPI subsystem instead?
>>    2. Is the blocking notifier chain the right mechanism for event
>>       delivery to slave drivers?
>>    3. Any concerns with the ops table design or the -EOPNOTSUPP fallback?
>>    4. Naming and structure of the public API in include/linux/espi/espi.h.
> 
> Hi Krishnamoorthi, and maintainers,
> 
> Thank you very much for posting this drivers/espi/ bus framework RFC.
> 
> I work on the eSPI support at SpacemiT. During recent community review of
> the EC keyboard series for a laptop built on our RISC-V K3 SoC ([1]),
> Conor and Aurelien kindly pointed us to your Host-side RFC as well as the
> ASPEED BMC Target-side eSPI series ([2]).
> 
> After reading through the threads, we would very much like to align
> SpacemiT's upstream support with a shared community framework rather than
> maintaining a vendor-specific driver under drivers/bus/. Because an eSPI
> link typically connects to a multi-function system companion (such as an
> EC, BMC, or Super I/O) spanning several existing kernel subsystems, I
> wanted to share two real hardware cases we encounter on RISC-V, note a
> few practical differences we saw when trying to map K3 onto this RFC, and
> ask for your guidance on three questions.

Thanks for the detailed write-up and for considering drivers/espi for
SpacemiT K3. A second host controller on another architecture is very
welcome.

> 
> 1. Two practical use cases on our RISC-V platforms
> --------------------------------------------------
> (a) Client case (SpacemiT K3 + Chipsea CSCE2010 EC, Host Linux owns eSPI):
>      Alongside its configuration and command registers, the K3 eSPI Host
>      controller decodes Peripheral memory and I/O spaces in hardware into
>      local CPU-accessible MMIO apertures (with hardware rules such as not
>      crossing 64-byte boundaries in a single transfer and strict access
>      alignment).
>      Above the controller, we have explored two upper-layer paths:
>      - Device Tree path (on the public K3 Pico-ITX board and the partner
>        FML13V05 laptop): running the ChromeOS EC protocol and feeding
>        existing mainline drivers including pwm-cros-ec (cooling fan),
>        i2c-cros-ec-tunnel (smart battery, etc.), cros_ec_keyb (keyboard),
>        and cros_ec_dev MFD cells.
>      - ACPI path: exposing the same EC as a legacy PNP0C09 ACPI EC (ports
>        0x62/0x66) and PNP0303 i8042 keyboard (ports 0x60/0x64), handled by
>        drivers/acpi/ec.c and the input/serio stack.
> 
> (b) Server case (SpacemiT V100 server BMC model, firmware owns the link):
>      On our server platform, low-level platform firmware completes early
>      link initialization and hardware decode window setup during boot, and
>      UEFI exposes standard IPI0001 (IPMI KCS) and 16550-compatible virtual
>      UART devices directly as pure MMIO (QWordMemory) resources in ACPI
>      tables, while display runs over independent PCIe. Under this setup,
>      Host Linux does not load any eSPI controller driver and simply uses
>      mainline ipmi_si, acpi_ipmi, and 8250 over MMIO, while the peer BMC
>      chip runs its own independent OpenBMC Linux stack on the Target side.
>      We mention this mainly to note that a generic framework would ideally
>      allow such "firmware-managed link, no Host OS eSPI driver" server
>      platforms to coexist naturally.

Agreed. Firmware-managed links with no host eSPI driver keep working as
today. The framework is only used when a controller driver binds.

> 
> 2. Practical differences seen when mapping K3 onto the current RFC
> ------------------------------------------------------------------
> Comparing our K3 controller and upper EC drivers against the structures
> and espi_controller_ops in [RFC PATCH 1/4], we noticed three areas where
> we were unsure how best to fit them into the current interface:
> 
>    [ACPI EC / i8042 / SIO]   [Generic CrOS EC]   [IRQ / GPIO / MCTP / MTD]
>       | (atomic inb/outb)      | (sleepable)                |
>       v                        v                            v
>    +------------------+   +------------------+   +-----------------------+
>    | logic_pio ports  |   | Window / IO API  |   | Shared alert / status |
>    +------------------+   +------------------+   +-----------------------+
>                \                   |                       /
>                 v                  v                      v
>              +-----------------------------------------------+
>              | drivers/espi/ Host core (controller / device) |
>              +-----------------------------------------------+
>                            /                   \
>                           v                     v
>            [Command Host: regs + FIFO]   [Window Host: MMIO aperture]
> 
> - Hardware MMIO decode windows vs. command-register interfaces:
>    periph_mem_read/write in the current RFC primarily targets controllers
>    that issue each transaction via command/FIFO registers. Window-based
>    controllers like K3 translate CPU accesses to a local MMIO aperture
>    into Peripheral cycles directly, subject to 64-byte boundary limits and
>    becoming inaccessible while clocks are gated or a link reset is active.
>    Handing a raw MMIO pointer to upper drivers would neither work on
>    command-based controllers nor enforce boundary and reset safety, so a
>    lightweight controlled-access wrapper in the core (that does not block
>    background link reset recovery while an upper driver sleeps awaiting an
>    EC interrupt response) may be helpful.

Agreed. v2 has software-driven peripheral helpers 
(espi_periph_io_read/write, espi_periph_mem_read/write) backed by tx(). 
The window accessor API for hardware-decoded controllers can be planned 
post v2.

> 
> - Coexistence with existing drivers on other buses behind one Target:
>    On Device Tree builds, once a generic drivers/espi/ exists, ChromeOS EC
>    fits naturally as a SoC-agnostic transport reusing the shared
>    cros_ec_lpc protocol helpers extracted in recent patches. On ACPI
>    builds, however, PNP0C09 (ACPI EC) and PNP0303 (i8042) are already
>    enumerated directly in the ACPI namespace and issue atomic inb()/outb()
>    calls with interrupts disabled. Beyond binding dedicated espi_driver
>    modules, espi_device may therefore also need to act as a background
>    resource provider (supplying logic_pio port mapping, irq_domain, and
>    optional gpio_chip resources) without duplicating devices already
>    enumerated via ACPI.

Agreed, drivers/espi should not duplicate PNP0C09, PNP0303 or IPI0001.
The host controller acting as their resource provider looks like a
reasonable model: I/O mapping through logic_pio as hisi_lpc does for
its ACPI children, with the controller providing an irq_domain for
interrupt resources.

> 
> - Shared alert handling and post-reset re-negotiation across channels:
>    When Virtual Wire interrupts, EC events, and future OOB/Flash traffic
>    share one Target chip, status registers often carry read-to-clear side
>    effects, and IN_BAND_RESET or system suspend/resume resets negotiated
>    target parameters back to defaults. Coordinating single-point status
>    reads and post-reset re-configuration in the core would make multi-
>    driver operation much safer.

Agreed, these belong in the core. Can be handled post v2.

> 
> 3. Three questions where we would appreciate community guidance
> ---------------------------------------------------------------
> Since our familiarity with other architectures is limited, we would really
> value thoughts from maintainers and patch authors on three points:
> 
> (1) Follow-up collaboration around drivers/espi/:
>      From our use cases, converging on a shared drivers/espi/ subsystem
>      makes upper-layer reuse much cleaner than keeping vendor controllers
>      scattered under drivers/bus/, and we would be happy to test and
>      validate the core on RISC-V K3 (window-based Host + EC) as a second
>      architecture. How do maintainers view continuing in the drivers/espi/
>      direction? Also, Krishnamoorthi, do you currently have plans for an
>      RFC v2, and would it be convenient for us to collaborate on top of
>      your series?

Yes. RFC v2 will be posted shortly and I will Cc you. It reworks the
series based on the v1 feedback: a per-Chip Select# target with one
device per channel, a per-channel tx() boundary with channel semantics
in the core, and a direct ->event() callback in place of the notifier
chain. Collaborating on top of v2 for window accessor APIs would be very
welcome.

> 
> (2) Coexistence between espi_device Targets and existing bus drivers:
>      Earlier discussion in this thread explored creating four per-channel
>      child devices under each chip-select Target. Given ACPI platforms
>      where PNP0C09, PNP0303, or IPI0001 are already declared on existing
>      buses rather than bound as espi_driver instances, does allowing
>      espi_device to act either as a parent for sub-drivers or purely as a
>      background resource provider (while keeping Host and BMC Target driver
>      models separate, sharing only wire-protocol definitions similar to PCI
>      controller/endpoint) seem reasonable, or is another model preferred?

Both look needed: espi drivers where no driver exists yet (e.g. CrOS EC
on DT), and the resource provider model above for devices ACPI already 
declares. ACPI-enumerated PNP0C09, PNP0303 and IPI0001 do not become 
espi_driver instances.

On host vs BMC target, the direction discussed with ASPEED earlier in
this thread keeps one framework sharing the channel layer and wire
protocol, with the role (requester or provider) set per channel.

> 
> (3) Supporting legacy I/O ports on non-x86 ACPI platforms:
>      On ACPI platforms without native port I/O instructions such as RISC-V
>      (where mainline CONFIG_INDIRECT_PIO is currently ARM64-only, RISC-V
>      ins*/outs* helpers bypass logic_pio, borrowing a real PCI0 I/O window
>      risks low-port BAR overlap, and an ECAM-less virtual PCI root bridge
>      fails with -ENODEV in pci_acpi_scan_root()), getting legacy 0x62/0x66
>      and 0x60/0x64 working cleanly seems to point toward enabling
>      CONFIG_INDIRECT_PIO on RISC-V and extending the indirect-I/O host
>      matching in drivers/acpi/scan.c (currently used for HiSilicon LPC
>      HISI0191) to cover eSPI hosts. Do architecture, logic_pio, and ACPI
>      maintainers view this direction favorably, or would exploring MMIO
>      resource support on the driver side be preferred?
> 

This is for the arch, logic_pio and ACPI maintainers. We are happy to
adapt the core to whichever approach they prefer.


Thanks,
Krishna



