Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FB2D606A320
	for <linux-aspeed@archiver.kernel.org>; Tue,  1 Dec 2026 06:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=WNbF+Zqh
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdrlt61CZz3bpd;
	Tue, 01 Dec 2026 17:37:14 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c405::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796107034;
	cv=pass; b=OkeM7G7+7ut0srSFj2hapNwz5MVDcskWtav4IneCQYUxxsB/NyiZ1wpnMQI/W7TPQaWmU6+SS9yxjKntU6X7+WyQ8Ye3jr1Lu50WNtRbcQ+04Niu8Wn1/FApCX9Xv1EeBXdl961dlDqxv0Am0h4N+M4Mbh4Cl5xpnn5X6qNHHCCPk9fUY1QlywWMEqqw1LaYMg1nf4NH7jVRNCdlKbZzJsjDL2fGeLmTJcY4SBRj/jLerisQr70HX12dwFV3jiUw9s1AGUBnZfMFP0H552t7xbeo1wA65hmbXEN0JV1/YmoIXd4TbYCcEGvfrlmNI4/yFPc6lEv/NEn3RAr6U/Kc8A==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796107034; c=relaxed/relaxed;
	bh=pHN0LaMB9NHjj2Hs3vEdfCL0WEQK8Tso8o9/lbLtsUw=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version; b=Gwm2h0duB6y4vkBnnJnyQC/M2K/2TekVgqDno2Kt3JNiyLhebTQW3JDO4tw6twvnROJGLhKgORc4bixLxL+NjiLRcAj3LVKzr3M+VdwRE9DwmEpMfDMzxZOCTx/iICj9W/WPnN7mTahn5XbGvBfUMVb7p5RGtmXWiI+k94dur/3jySFXfHryv0ITVQToVBTPoZW41pssaGGGBrV6dPZh8tPlvXynUy3GSRNZsoyKoD+1sN2KQL8x1NRBZxt+sB2w0q56JtUOsHfVgRtOaxorSF1J2WcBQInIEsXIk+2k6DwlOBYKzsRO2Vks2gnLJ98B8r5+dT7nxC/triwZrRXbWQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com; dkim=pass (2048-bit key; unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=WNbF+Zqh; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c405::7; helo=tydpr03cu002.outbound.protection.outlook.com; envelope-from=ryan_chen@aspeedtech.com; receiver=lists.ozlabs.org) smtp.mailfrom=aspeedtech.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=WNbF+Zqh;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=aspeedtech.com (client-ip=2a01:111:f403:c405::7; helo=tydpr03cu002.outbound.protection.outlook.com; envelope-from=ryan_chen@aspeedtech.com; receiver=lists.ozlabs.org)
Received: from TYDPR03CU002.outbound.protection.outlook.com (mail-japaneastazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c405::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdrls0fMrz2xBb
	for <linux-aspeed@lists.ozlabs.org>; Tue, 01 Dec 2026 17:37:12 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v/LZVC9pDY40N9IWkbGys3p9A0z3HHa1sBetJPC1Q/353MYAhNjtbGSFlskub6jd487W5hN1lbU456yg0ElgO+kPFafgdH6c1JmKLTSO4xPPET4AJS9sCMG/8OBh2lTvQYrpqknm0f0xEt4PT+BFMq7PGZjYNPFL5R8hMIDE5WohHK1+ffU5G+EOED7MVtL6EirKtV5xTeEIMrvMiUpX9avmX4HC2pN5F5CyFMCjdaJA5eRClvmsXlimNDl+ZELbjGwdnFWEjxeqDE8JAfo8UqpNJvKqn+Mm5H1VbC69CWD/tSHv4OgvCwmMXoeTCGvQ9Wy8b2nxOudk9F15oCRBNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pHN0LaMB9NHjj2Hs3vEdfCL0WEQK8Tso8o9/lbLtsUw=;
 b=SQePAfgnFX3suTDUSrfVsV42JM0tv9GCnkdWzMlhrUAYy2oemFnQlRKHL3DXttTwionm/0FmMqgS4h664zQgtX4EAxIF5m0H0kbaxSsYHgFAhE/CUc4T6Gtr/yrHYbhNU2cr0HHx3nmkD8HO4huoftIa7HjhUurlCd6CcPIWgMiBVNTcZrCuoy+R0ri5BiDadE+41iHstJf7f5G/d971GTW+w0/+neBZTTYfSjU4/it5GGcVRk7vRI44ceNkwuCTEv4qxxHZqnSI37lkhaSBPo82uFeDhWIaD/kS0twl3ze3VsUXYynjCxxPDw+xUNYTxOibbPuD6j9vDl8fRBrjuQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pHN0LaMB9NHjj2Hs3vEdfCL0WEQK8Tso8o9/lbLtsUw=;
 b=WNbF+ZqhyWiiYTOZw35aif7XFOev7SUfJSywtP4qF3J2wXZMmUFvNJgCM+T9lkLXyCQw5E+6ArmvbkRoIaoPQfqQOeqT7IFOF36bOZhb9dO0wCqV3DOo3AIMg/JNNz4/IOT0XNQpeSZa9ybcEYdaV4o0iqYHFKrj4U6gDHIDXdGJ72rToAGlmyK8FnkajpjepX6i4Ia4MlJATte6vMWoB64TLM0SgPqHcEmTuFZhj7YLqIWjR6RGDxLvVVTdPDdekUWbLN/AC30CB18QVN/uQs8XyoKCkjLBmCFwYXYdYjcn3dBM4WJTlEaLSWTnwz0wxja5wQP9HIENzcsR6GJDDA==
Received: from TYZPR06MB7920.apcprd06.prod.outlook.com (2603:1096:405:24::8)
 by OSNPR06MB8785.apcprd06.prod.outlook.com with HTTP via P2P; Tue, 1 Dec 2026
 06:36:51 +0000
Received: from TYZPR06MB7920.apcprd06.prod.outlook.com
 ([fe80::f787:b04e:6ef9:c0d9]) by TYZPR06MB7920.apcprd06.prod.outlook.com
 ([fe80::f787:b04e:6ef9:c0d9%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 06:36:51 +0000
From: Ryan Chen <ryan_chen@aspeedtech.com>
To: Borislav Petkov <bp@alien8.de>
CC: Stefan Schaeckeler <sschaeck@cisco.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>,
	Tony Luck <tony.luck@intel.com>, Billy Tsai <billy_tsai@aspeedtech.com>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-aspeed@lists.ozlabs.org"
	<linux-aspeed@lists.ozlabs.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "linux-edac@vger.kernel.org"
	<linux-edac@vger.kernel.org>
Subject: RE: [PATCH v7 01/10] EDAC/aspeed: Stop keeping driver state in global
 variables
Thread-Topic: [PATCH v7 01/10] EDAC/aspeed: Stop keeping driver state in
 global variables
Thread-Index: AQHdgJvniNIn/KjT+U6tMC+R6/R8prdHePUAgABBw/A=
Date: Tue, 1 Dec 2026 06:36:51 +0000
Message-ID:
 <TYZPR06MB792052F5078AC472ED08F9FEF24D2@TYZPR06MB7920.apcprd06.prod.outlook.com>
References: <20261130-edac-v7-0-3aaf6d243f07@aspeedtech.com>
 <20261130-edac-v7-1-3aaf6d243f07@aspeedtech.com>
 <20261201023846.GAaw4zNheOnmaP9Y4T@fat_crate.local>
In-Reply-To: <20261201023846.GAaw4zNheOnmaP9Y4T@fat_crate.local>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: TYZPR06MB7920:EE_|OSNPR06MB8785:EE_
x-ms-publictraffictype: Email
client-request-id: 2ba9923b-b15d-407a-9a66-aeedd053589e
request-id: 02387db5-b301-4479-c1b9-08df4f757b91
x-ms-office365-filtering-correlation-id: 02387db5-b301-4479-c1b9-08df4f757b91
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|7416014|376014|1800799024|4143699003|22082099003|18002099003|56012099006|10067099003|261026121527099003|261021121427099003|261026140227099003|261028144727099003|261022105027099003|261009223027099003|261102123227099003|38070700021;
x-microsoft-antispam-message-info:
 N+T97ajm0r0rfFmcuqK0qKCtcVs1aheiDYabtvaZcVVC2Y9xkFw2N36MHdrrPWJ9tVzyX4Sz+vom4ZNE0qrTL/+LVwKvDbEh+GO+z29R8lFEx9QQNBsuJwQKB0QOvkwgI/E7QuyiLKX+5os0dxeqYkfCIp5/nLP9yRwClCBxgnrrFQZabhY8sra7NGaG7WRth9j5hmJbpdwmWqjqNYcb9IUNxcffaOcoxzBsTesUX9ryUjSYW/ElbpHi4apfTRJOk3n29ZWM0Wvhj+YK3wIivM72LgbvV1G0GpFgy4Ix5Q6qzg8W1LEt+3n+ak1mZT794Za0Znr8XNEp6+k5HDtOb0uvPWSUTuxlu7vtbTuSSIrBoQo8CWf4ULAQSPD7oGi4dCJ04Jn47ATEf6jGGjs+94dQxCATurW32EOaKhuG4ikz3DKCJrd0vS44CaI7LyJgL04yNGDynkd4+efsedzZV9TgmUF5OnzT6nLvBqHLwylBPslDPCuFWYTEJ+I5NGMmfI1f2ki232M138sxaoVj1QSqE902fe0Cmb6YfHedvXITmayhECdmmi6HO77B8m7/lDHrM68M94gVOoiVI6sGq21eVscKtVX6SMjeQVvTMgjp5Z5ffGI1cgCmKxgF3kiEOlHl+5uFtf9NKuzPKRoLELctjFoDMTHEZF+OjOn47o4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-tw;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(376014)(1800799024)(4143699003)(22082099003)(18002099003)(56012099006)(10067099003)(261026121527099003)(261021121427099003)(261026140227099003)(261028144727099003)(261022105027099003)(261009223027099003)(261102123227099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?NGpNakpDaHpBZ0NmSVFUelRMdFJRd05GNG9EV3FPSkM5d2RYYlRyQndmcHpk?=
 =?utf-8?B?Q2dNaHRZY2c2eVBZdllZdEpkRkhVYVUzNlpVNks3S3dKMHVqRGhDMWh3WGtK?=
 =?utf-8?B?a2p2Q2o4NDFiUnA3MDdZRXBJM2ZRNGMvbWpXZmlKMlpHYkx3bkJRZDF4bXRD?=
 =?utf-8?B?V0dqM0hQaWZXRFZxY3BoS1RvUXVQdE5Zbkl0cyt5YWxrY05sNVdUVzZ2L2l4?=
 =?utf-8?B?RkZBQWNJZFAvZGV4K1JqN1FFWEtjaThEVFh0S0hlM1N0RVhQOHkxZVB5Nzlj?=
 =?utf-8?B?ak5xam1NT291Uk9aVTNmQ3RUaUZpT0R0N2g3VzRPU3llVmVQM3duRXJxUkpT?=
 =?utf-8?B?NVQ5NENTWHZBMXc1ZGVENTVvVkV4a3VPMTIyMkN6SEVFelZmYkY4bjU5Y1Vs?=
 =?utf-8?B?NndrN3hHZDJKemJ1M2xrTGdJZ2NNaU52NjZ5d3ViSEtPWHVHTjNES2JGb3RZ?=
 =?utf-8?B?VXhFdjNCNmYzLzE2Vk0wL2xHWUUxbHk3bkRRdlhZYXNla3hjM0d1M3ZwVmxt?=
 =?utf-8?B?cG1zVGEzWHJLSjVxMnlubkNRb3pNRmFPNk5OdG1EcHFGeHA0SnE2Z3dmc21k?=
 =?utf-8?B?YlV2RlVodDVNajU3Z1RURWtDcjh1dGllTUJXMnc1cmZQSVd6NG5iOXpMTjVB?=
 =?utf-8?B?M1hiU2RYOW01d1BiVitPNnh6dlZlMEVoeStvditVY2tSUTJCTmxITEtXMHhH?=
 =?utf-8?B?N2k5N1BJL082VzM0cHliNkRielN6STB3TERsR0JlbndnK1NPRFlJUE5GcWlv?=
 =?utf-8?B?V3d1ajhMUVZ4WEx2bFplLytDL0ZvM21VSnV6ZG9ZQk1KUGFUTTlzUjFidElQ?=
 =?utf-8?B?TUR6bEZ1YW5nTVRPOU8rRkVaSjRyT1pZbFRablNJaUVQZXJ5OUYzdkJHWHla?=
 =?utf-8?B?WG9veW94V1VEd0xrSGwzcjJ3ZDZVWEg5SUFUS3Vhb25kUUJZM1h2QnlnNW5B?=
 =?utf-8?B?STNpTXQ5MFVvQmpJRjJ1VVB3WUxBQVRpQ2FFUFZFQW51L0lxVWFmcVErNTRG?=
 =?utf-8?B?YjdlV2l6aFhUbUpkdDJPdnpiMFE5cWlkbGVXTm9IbDc2VmhLVk1JMmJmYW1t?=
 =?utf-8?B?V0NaM2lwZ0o0cWN5T3Z3WE9tY29udlFETjVnNEd3U2xMQ0FKTnhJR1VSaUlq?=
 =?utf-8?B?OFpnQU52aXE1d3VsNXFkQTZsUUp2V2RzQkZmMUNpSzZoSFppRUE5Rjkzam9o?=
 =?utf-8?B?djVXS25FVWV6YUwxUVk4clAzN1MwM0pFOXgvTktYSW1hQ2JxSlk0Q2J3QkJl?=
 =?utf-8?B?ZzJDYmFWU2pUSEZUVXd0R1RWWVVva0djRXRnbmtrOXBtaWRUUWpuNElPSmd4?=
 =?utf-8?B?elg4UzhSc2lmQTlwbTJRbmNpazhQRDFSK0pZb0ZoTy9vL3RjLzFlKzNpNlRX?=
 =?utf-8?B?cWRMOTFjemh5ekw3RzYyZjhnV0Z1S0p1c0xObmt0ZFlneGYvM3VKWm4wbzhm?=
 =?utf-8?B?Yi95bWlqbG5mMVdscmtmdmVqTXVsRkE1OWE1VGtFUDZSbHAvS2xZVWt2K25x?=
 =?utf-8?B?VmlXL0Z4V3JsN1lxcXIreHdNRXlYLzBnUmJpSGVOMU5Md1hGMWU0TG1vVHFy?=
 =?utf-8?B?Nmp2bjNDcXhEUVhubUI3SERhQmh1SjMwamlnbGx2VnlYVC9oMURHYldaWEo2?=
 =?utf-8?B?MytQRUpPZ0dWLzBzQW5xVXhXeTNWc2dUSlN6b1ovSkVGVXoxZ0I5L3Z4Q3dw?=
 =?utf-8?B?d0hHenlJMVVUN1BScy9CSUwyRU5GMkp6R2hueXNUQ3VtOHdEVk96K0loZjRB?=
 =?utf-8?B?NHBYYkdYYU9uK3JwYVkrWm5aSWR0cnNBOGo5STdDcDRuMEZMaUwzUU0zWlhU?=
 =?utf-8?B?YmRmdGFqZUJiY1ZaMHZsMkJvTTM0Tk9pNkJNSStMT2Y3clpua3Nacll1TXhM?=
 =?utf-8?B?alRJZXljMFc1YzJ2OXIybGM0N0N4L0liZGhEdFV3SUs3UVlhYlU3TU5BMHA1?=
 =?utf-8?B?TU5Ya281SCtoZEgzb1huSzlwR000Vjd3VmZHRmRFalJoV2ZzWUp5TWlRd1Za?=
 =?utf-8?B?V3JEaGJIZUJFYVMwNHlFSXFtaElsRGorOTJTV0N6bUE3S3plTWlrSlViV2Zt?=
 =?utf-8?B?N0RJUCtCYlBwZXliYjRicnIrQ0xua0JhWm1sYVJaNkJuZVQ1ekpXOTJqd3Fw?=
 =?utf-8?B?NE9GZUhqZWZ6N052ZnAwUWM0U1BJS2RPS3dLS2hrUGpwSFR0TGhsWHU2NWxx?=
 =?utf-8?B?NnE2Zk9HWWpVekVTaiswWUthdHVFVTVjQkl0MFVBMmVSS1g3cGxaMUhtd3RX?=
 =?utf-8?B?S0tURVE5b0lKUnEzOFZWRWlGcml4MnNsVmN0amFFOTZCMVlxVjhvdStmQkpJ?=
 =?utf-8?B?b3U0b25qOWFNd1JNemxRcFRyendZUnJFS2NYMnF5NFh1MUFXTXE1dz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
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
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYZPR06MB7920.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 02387db5-b301-4479-c1b9-08df4f757b91
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 06:36:51.2599
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: PROHqgckU87hjpaw5+8jBSbItONPjAZXPZFPSNpqYSmJbVmyELFIrXKZvBreLz9ayzTlOYJD7pLCMsyu/utVF2r2escIA6nPBcNYx204tOo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSNPR06MB8785
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PiBTdWJqZWN0OiBSZTogW1BBVENIIHY3IDAxLzEwXSBFREFDL2FzcGVlZDogU3RvcCBrZWVwaW5n
IGRyaXZlciBzdGF0ZSBpbiBnbG9iYWwNCj4gdmFyaWFibGVzDQo+IA0KPiBPbiBNb24sIE5vdiAz
MCwgMjAyNiBhdCAwMzoyNDoyOFBNICswODAwLCBSeWFuIENoZW4gd3JvdGU6DQo+ID4gVGhlIHJl
Z2lzdGVyIG1hcCBhbmQgdGhlIGludGVycnVwdCBudW1iZXIgYXJlIGdsb2JhbCB2YXJpYWJsZXMu
IFRoZQ0KPiA+IGZvbGxvd2luZyBjaGFuZ2VzIG5lZWQgdG8ga2VlcCBtb3JlIHN0YXRlIGZvciB0
aGUgZGV2aWNlLCBzdWNoIGFzIGENCj4gPiBsb2NrIGFuZCB0aGUgY2hpcCB0eXBlLCBhbmQgYWRk
aW5nIG1vcmUgZ2xvYmFscyBmb3IgdGhhdCBpcyBub3QgdGhlDQo+ID4gcmlnaHQgd2F5Lg0KPiAN
Cj4gQ2hhbmdlIHRoYXQgY29tbWl0IHRleHQgdG86DQo+IA0KPiAiRURBQy9hc3BlZWQ6IEFkZCBh
IGRyaXZlciBwcml2YXRlIHN0cnVjdA0KPiANCj4gQ29sbGVjdCBhbGwgZHJpdmVyLXNwZWNpZmlj
IHZhcmlhYmxlcyBpbiBhIHByaXZhdGUgZHJpdmVyIHN0cnVjdHVyZSwgbGlrZSBpdCBpcw0KPiB1
c3VhbGx5IGRvbmUgZm9yIEVEQUMgZHJpdmVycy4iDQoNCldpbGwgdXBkYXRlLg0KDQo+IA0KPiBU
aGlzIGlzIG11Y2ggY2xlYXJlci4NCj4gDQo+IEFsc28sIHdoYXQgaXMgInN0cnVjdCBhc3BlZWRf
ZWRhYyIncyBuYW1lIHRlbGxpbmcgbWU/DQo+IA0KPiBZb3VyIHN0cnVjdCBuYW1lcyBzaG91bGQg
YmUgZGVzY3JpcHRpdmUgYW5kIHNheSB3aGF0IHRoZXkgYXJlLiBGb3IgZXhhbXBsZToNCj4gDQo+
IHN0cnVjdCBkcml2ZXJfcHJpdiBvciBzby4NCg0KV2lsbCByZW5hbWUgaXQgdG8gc3RydWN0IGRy
aXZlcl9wcml2Lg0KDQo+IA0KPiBBbmQgdGhlbiBkZWNsYXJhdGlvbnMgbGlrZToNCj4gDQo+IAlz
dHJ1Y3QgZHJpdmVyX3ByaXYgKnByaXYgPSBtY2ktPnB2dF9pbmZvOw0KPiANCj4gbWFrZSBwZXJm
ZWN0IHNlbnNlLg0KPiANCj4gU2FtZSB3aXRoOg0KPiANCj4gc3RydWN0IGFzcGVlZF9lZGFjX2No
aXANCj4gDQo+IHdoaWNoIGFwcGVhcnMgbGF0ZXIuDQo+IA0KPiBUaGlzIGlzIG5vdCBhbiAiRURB
QyBjaGlwIiBidXQgYW4gYXNwZWVkIG1lbW9yeSBjb250cm9sbGVyIGNoaXAsIEFGQUlDVC4NCj4g
UmlnaHQ/DQo+IA0KPiBTbyAic3RydWN0IGFzcGVlZF9tYyIgcGVyaGFwcz8NCg0KSSB3aWxsIHJl
bmFtZSBpdCB0byBzdHJ1Y3QgYXNwZWVkX21jLg0KdGhlIGFzdDI0MDBfZWRhYywgYXN0MjYwMF9l
ZGFjIGFuZCBhc3QyNzAwX2VkYWMgdGFibGVzIGJlY29tZQ0KYXN0MjQwMF9tYywgYXN0MjYwMF9t
YyBhbmQgYXN0MjcwMF9tYy4NCg0KSSB3aWxsIGFsc28gZ28gb3ZlciB0aGUgb3RoZXIgbmFtZXMg
aW4gdGhlIHNlcmllcyBiZWZvcmUgc2VuZGluZyB2OC4NCg0KVGhhbmtzIHlvdXIgcmV2aWV3Lg0K
Unlhbg0KPiANCj4gTmFtaW5nIGlzIHNvb28gaW1wb3J0YW50Lg0KPiANCj4gQW5kIHNvIG9uLg0K
PiANCj4gT3RoZXIgdGhhbiB0aGF0LCBJIGNhbm5vdCBzcG90IGFueSBtb3JlIG5hc3RpZXMuDQo+
IA0KPiBUaHguDQo+IA0KPiAtLQ0KPiBSZWdhcmRzL0dydXNzLA0KPiAgICAgQm9yaXMuDQo+IA0K
PiBodHRwczovL3Blb3BsZS5rZXJuZWwub3JnL3RnbHgvbm90ZXMtYWJvdXQtbmV0aXF1ZXR0ZQ0K

