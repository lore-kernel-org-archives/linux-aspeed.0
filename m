Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E12BE606A31C
	for <linux-aspeed@archiver.kernel.org>; Sun, 29 Nov 2026 23:31:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jB2OhFnb;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=buyHQ1tj
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jd3Lw17Cmz2y8F;
	Mon, 30 Nov 2026 10:31:20 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip=205.220.168.131 arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1795505882;
	cv=pass; b=ZYQzP0Pw/EzMLeRmJw5J1q/D6F6/D/UxWQ7x1IzD/RZFQ5FlHygxyXrfHjSRUiv9NDm420KFYUit5xZe7F5hGxCkG8w/MAI8b+01V/kmPQ6IIABSK3Ga0usKeuhUrr8LeIxSZZnX5LGNJtXYzgJtffM+DZKHWwMTKor0i9dJHN8jVJiIYaWUmSOu0E9gSw6vu3ooxtQtxZpy0j7gdbxWES0ADhLBdB89LZEGf3j1OrJw+iqTk19NsqUVi+03Hd4mWK0lVqcE7z3rbbslm+8rUCZZg4xgQfQkvBA/QyUy35LUcnpaxwwJh0h4ppigx9iemqVERWxIu3mXXCj2DiGAWw==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1795505882; c=relaxed/relaxed;
	bh=WLDBCseQttjsh+YgjaRZ95arQzmquJXtwPce4pg+uuw=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=a5IHzzjOmq+p9/0RKARzckPsuY558gFyDQBqxbwl6eRhFd+kvs9UYhiXIXockaKmRpjqhs0tqyN8yx81rJfy7BQYKZnblj1WJ0gLUZwetwfh+FQbRCv/mpXV5IX3x+ep4BV+YjUt/CDjpeN/iYgjoDj2CdxAlKFAi1HZXfAruSdhbzuEYtlv6WBX5UdGaL1BGALmDQJvJFXlw5ltTvljimdFZPr2iu9yUKqT5XCl2EXjVFh4IdhDCpg0E9wn9cBFGyNpG8SW8ycCOWaHO9LPtBBZwZfJL9A/7rbxsitW/CUtqraSHh2m9/dzxa7tqUiS/3vGwp9bmMfx5Ws5ZMCkdA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com; dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jB2OhFnb; dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=buyHQ1tj; dkim-atps=neutral; spf=pass (client-ip=205.220.168.131; helo=mx0a-0031df01.pphosted.com; envelope-from=jens.wiklander@oss.qualcomm.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.qualcomm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jB2OhFnb;
	dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=buyHQ1tj;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=oss.qualcomm.com (client-ip=205.220.168.131; helo=mx0a-0031df01.pphosted.com; envelope-from=jens.wiklander@oss.qualcomm.com; receiver=lists.ozlabs.org)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jYZRD370hz2xNT
	for <linux-aspeed@lists.ozlabs.org>; Tue, 24 Nov 2026 18:37:59 +1100 (AEDT)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AO5lxDr2848259
	for <linux-aspeed@lists.ozlabs.org>; Tue, 24 Nov 2026 07:37:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WLDBCseQttjsh+YgjaRZ95arQzmquJXtwPce4pg+uuw=; b=jB2OhFnb5kcQJfBh
	9PooZCIYHGNUVjDcGwumXONQT2rphRiM+HKb+Z5rBcfoZ9URBb6HmUCKyU398p1z
	0DE3n1unAJCPGSKA9qHqDKxoWrwnFiNfWRaB4F0mZuQ+gIyw7qVkk0rFFWIT+hr0
	xlGvD+nbKD4m1GM6eRm0zn5N+zABS6NWAAQ4zM+xLUUTfkXPLcKrmGNQSuaj6NVk
	LSMFCUkYtOrVzKgsE9JjRJp/p/+NgBxqv/l5UGfpSyCfsEnsySH6HhHWtAFvnFTH
	QiJHfUK8nig+0y+RvbrdRu8nHxWlPz45JWmVSfVxj87VvZ9rM/3qatNGi8g/YvkN
	LVZ85g==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j54rh8cej-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-aspeed@lists.ozlabs.org>; Tue, 24 Nov 2026 07:37:56 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b37869f851so68902087b3.2
        for <linux-aspeed@lists.ozlabs.org>; Mon, 23 Nov 2026 23:37:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795505875; cv=none;
        d=google.com; s=arc-20260327;
        b=Ahwxo9vJqANfd93RYtBDRUGrLG/yHsjvr90vXG6rK43xzMxqaM2Hw5xd9TpF/+du3O
         eLxYCbp+JK8+QYGHQ221ZutPykLZ5Kax2V5c7fTo39V9a35EMwsJrslX80fZ5+WKKz0G
         jI6H6vJDFyfgg3HADzL0ll/J3jOm0kql1/GBJMomNnANrm9ZMAuHGDwLbG3mYy/ThCXV
         WnAR9l18+6QkVKUTBlKYFxVR2IE6Fuher+I2Xap+aj6OBRyDOmAnv/kchGXjUx3SQpcH
         zHO7+PHEezUO6IGK1RxISf+N92L6gBLCKuygSl0lplU9vm2IdpjBicBQvVzplqk7Q+j1
         MOzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WLDBCseQttjsh+YgjaRZ95arQzmquJXtwPce4pg+uuw=;
        fh=Bmycg8kfUGd5LFRmKNhELDTUtU0uSXw4CChY1d3JMDU=;
        b=AmLsCPspvsar8EAD6kKy6mKEI6IVRYxVK/MHiQCcLpbUHCzrMyHD0Cqsb1lNqrWmDX
         1gIMyTaumyMeGz+FjGqPjPM+mk99LNR5YLNUpUDL1RQlQM7aBI46b1BnQGXLFD6cnLYg
         37lZjDt8uNI2EgokilDWmWR9rKD6jBZ6MPuQ0j+APd8sVVsdaJHGL8M9tYggyD99utr9
         C/v9foiDU3uwyrTvxg0iyupLPEx15DKY3vOxqRKJzsRqg7VVSU4KNqqxs+1vCWzCBmwi
         3FLuK4U3WN8LoaP8QNoIMrpqAN+CpBt5+EGN5mbmfboV+ImLKYdjez0lF5fSgebSMU/e
         tDeQ==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795505875; x=1796110675; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WLDBCseQttjsh+YgjaRZ95arQzmquJXtwPce4pg+uuw=;
        b=buyHQ1tjKg56x2TeWYiS2NMpODyLl3+d7S0MLkApi3Zq54rcs5UqYc5pCcrICHMA7Q
         7mC8ZoCHBIWIcYtC/WeJGvy7G6ZB/A/Dv+RPcpYweOwdoSXdbtYKTARd4udNi/p7PJdF
         WTLBVDhJhetF/KOw+jXiWUkJD9eoGzozSfD50BWeW1PaORJttm4bTGLnkQ6GBC14+6RK
         Puh1JsZRjy0Ivz965D/EwfO4+JvPGBAEuaDgda2DIRe4y8v/y28JdvV25Tv62CfD1mwQ
         wwxMuLsMky9o0cWAUGc9nyfLt8haJGmSKRmINiS3aiv8C8GPC1+WqPbetqc0t6Zw8Mx0
         iI9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795505875; x=1796110675;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WLDBCseQttjsh+YgjaRZ95arQzmquJXtwPce4pg+uuw=;
        b=ivQP31hAUESDMTzguDFyliL0XtvqLAfRYXJOUW2w7uY/nbrqeaVrmC3id7e33xrKLS
         yYi37zmjmWvBlq7jvR6iKlq+RzCiUNWBdAS5aMT8DRpe25S3y9TNnZwteSIkCl+zM/DR
         l+DorYBA/b29Og9cUihBVN708//BsZjQY0jvqaa6ChvnHB85MdSgEt+M+Iwk4pYDGXfe
         AIB1NmFHvilFzwg8qZwjbIfQXCzpE7j+az0nSsJ3ptuoyhqQ6X3NcDXNvepR5jP6C2Sd
         BgV72+y/vM88IWU/Pe0d354WuMNfcpg+phC7MWowaOigbfSKowW8njDXGpwQQBClJYYM
         PS6A==
X-Forwarded-Encrypted: i=1; AL+hErFeCmHvcu9IelZY4DJKnio3XU+53f3P8CLQmdKogKfypBJu2AsliZ+KC2qoHrUpyOK1qzab2h/dHIWjK2w=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8ctzRhpIK9E3G5GkNpij3dMuFudQHplqOFtSRpQM7RV64h5hZ/
	PA6ndSa/S2Vn5lvQrBPQ5vD0FpqjDgaEeP20FIL1HS5x0GQrQLHl874VcyHu5W3YaFHcEkhji48
	xuVOEstcGj2h9wS3RQJTg7zYKnLLBMcyCooz/quoFizGZr7waP5LRDT2pNdvf8q/YZSLvNGHN+X
	Rx3DZcjxIGp0IBN/yIB3/nfey+AB3qdRcxw8MdZeSzvPw=
X-Gm-Gg: AZFdTZcP0vr5RSOCxYGC6gs9J4L5QfJqWGd6LgNNagiggK7quH+PrEQLHr/NB02iRiK
	7bGxSD6yHIh0EDuMmM5sBVeqJIERmbWyAgbxU/luMBFDlksAlUSqyHHiLaFivOsS/mK9HEIz7gK
	g8jewHN73wT6d7GdbMxvk9JEEwRLNGBipdhZw8qbF2G+MrqYu4r107D0LtVm9DG8pDKdeEHDge5
	a2io7kAxOfPfpyoD0SOTYmF/oPpvE3UWEHX/8qU
X-Received: by 2002:a05:690e:450d:10b0:677:cbfc:be28 with SMTP id 956f58d0204a3-67df447c2b9mr2926888d50.75.1795505874973;
        Mon, 23 Nov 2026 23:37:54 -0800 (PST)
X-Received: by 2002:a05:690e:450d:10b0:677:cbfc:be28 with SMTP id
 956f58d0204a3-67df447c2b9mr2926857d50.75.1795505874551; Mon, 23 Nov 2026
 23:37:54 -0800 (PST)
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
References: <20261105-late-2026-mmap_prepare-v1-0-c56aadfbab8a@kernel.org> <20261105-late-2026-mmap_prepare-v1-11-c56aadfbab8a@kernel.org>
In-Reply-To: <20261105-late-2026-mmap_prepare-v1-11-c56aadfbab8a@kernel.org>
From: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
Date: Tue, 24 Nov 2026 08:37:43 +0100
X-Gm-Features: Aa3M54q5vxZ2pH5GHxV6_gcu1Tnc83EBXhtYw1pJ9H77Fl7U3CQoqAKpEumRrbk
Message-ID: <CAGgiveX=Z5gS7iJWBanyysVUStDRbgTnVktQwJySXw_-xL+sUA@mail.gmail.com>
Subject: Re: [PATCH 11/14] tee: convert shm mmap hook to mmap_prepare
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Juergen Gross <jgross@suse.com>,
        Stefano Stabellini <sstabellini@kernel.org>,
        Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Nicholas Piggin <npiggin@gmail.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
        Dexuan Cui <decui@microsoft.com>,
        "Michael S. Tsirkin" <mst@redhat.com>,
        Jason Wang <jasowangio@gmail.com>,
        =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Jarkko Sakkinen <jarkko@kernel.org>,
        Dave Hansen <dave.hansen@linux.intel.com>,
        Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
        Borislav Petkov <bp@alien8.de>, x86@kernel.org,
        "H. Peter Anvin" <hpa@zytor.com>, Jan Kara <jack@suse.com>,
        Paul Moore <paul@paul-moore.com>,
        Stephen Smalley <stephen.smalley.work@gmail.com>,
        =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>,
        Joel Stanley <joel@jms.id.au>,
        Andrew Jeffery <andrew@codeconstruct.com.au>,
        Ryan Chen <ryan_chen@aspeedtech.com>,
        Billy Tsai <billy_tsai@aspeedtech.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Jens Wiklander <jenswi@kernel.org>,
        Sumit Garg <sumit.garg@kernel.org>,
        Scott Branden <scott.branden@broadcom.com>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Richard Cochran <richardcochran@gmail.com>,
        David Woodhouse <dwmw2@infradead.org>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, xen-devel@lists.xenproject.org,
        linux-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
        kvm@vger.kernel.org, linux-hyperv@vger.kernel.org,
        virtualization@lists.linux.dev, linux-sgx@vger.kernel.org,
        selinux@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-aspeed@lists.ozlabs.org, linux-arm-msm@vger.kernel.org,
        op-tee@lists.trustedfirmware.org, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=BKkmP1QG c=1 sm=1 tr=0 ts=6b053ed4 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=97S62Xg_vF6B0O42EdoA:9 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI0MDAzMCBTYWx0ZWRfX60Nn1vbaVPj8
 A0uFhOrDjesuWzs5/HEI722qlw5l5WSP9SMkGDEn/9JiC9FaOuPUX9Ogn11uBrdFOJ/F7J1l+4m
 DSd5tlN+lGEHnOFPOc8V6pR+x0ctsFQ=
X-Proofpoint-GUID: Yi-LGCbKMRPD-REL6c8lvJySkYh8rTW6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI0MDAzMCBTYWx0ZWRfX75NsDWG/Qjf9
 TG7G0ZJb29v8NSyeq1yQF4sdIodN2nEEU8kZ6MOcZg88JagJiaQKU7ZClvx/Q51frMG2T1aCpby
 nnU7Qr7oU7IwL0Y6pnJQhEoKcoHSUmkm4O680Gtg1CG+aPb9p0ELCDtp/WmgIiJuj4C8KhnXuPV
 2u9HFL1HisLTw7icUzVr4Rn/IOmZPebH50CppCHo1SeyZHLXuVDIYe5ArlSDhGuRf8wisCTil6u
 2rabyAg48EP51BZukdfgifSr86Ha1hCsiNM0aDxERAJYzHBCJkJn8tEvk/p6Ubrx5jyCZoCaSQ8
 IMAGl49Lu0M68Wb//ONLBIfdI+8dPkXoJu0/0ekglJ712mawUO8PWE4iUCXKXIWQjJc8nOyhcVP
 eXhcLQOL25lrkOTMH9K1qS3LdQBWaifQNksve1qL9dJ47nyIryc2gEDtQb+5IL2XfLHJsS42u4+
 +DwsNmm5+pboqXIeyUA==
X-Proofpoint-ORIG-GUID: Yi-LGCbKMRPD-REL6c8lvJySkYh8rTW6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-24_01,2026-11-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 clxscore=1011 bulkscore=0 adultscore=0
 phishscore=0 spamscore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611240030
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 5, 2026 at 10:08=E2=80=AFPM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> Move from the deprecated mmap hook to the new mmap_prepare hook, using th=
e
> PFN remap mmap action to map the shared memory.
>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
>  drivers/tee/tee_shm.c | 14 +++++++-------
>  1 file changed, 7 insertions(+), 7 deletions(-)

Reviewed-by: Jens Wiklander <jens.wiklander@oss.qualcomm.com>

Thanks,
Jens

>
> diff --git a/drivers/tee/tee_shm.c b/drivers/tee/tee_shm.c
> index daa4af1e089e..8fcbf0232aeb 100644
> --- a/drivers/tee/tee_shm.c
> +++ b/drivers/tee/tee_shm.c
> @@ -567,10 +567,9 @@ static int tee_shm_fop_release(struct inode *inode, =
struct file *filp)
>         return 0;
>  }
>
> -static int tee_shm_fop_mmap(struct file *filp, struct vm_area_struct *vm=
a)
> +static int tee_shm_fop_mmap_prepare(struct vm_area_desc *desc)
>  {
> -       struct tee_shm *shm =3D filp->private_data;
> -       size_t size =3D vma->vm_end - vma->vm_start;
> +       struct tee_shm *shm =3D desc->file->private_data;
>
>         /* Refuse sharing shared memory provided by application */
>         if (shm->flags & TEE_SHM_USER_MAPPED)
> @@ -580,17 +579,18 @@ static int tee_shm_fop_mmap(struct file *filp, stru=
ct vm_area_struct *vma)
>                 return -EINVAL;
>
>         /* check for overflowing the buffer's size */
> -       if (vma->vm_pgoff + vma_pages(vma) > shm->size >> PAGE_SHIFT)
> +       if (desc->pgoff + vma_desc_pages(desc) > shm->size >> PAGE_SHIFT)
>                 return -EINVAL;
>
> -       return remap_pfn_range(vma, vma->vm_start, shm->paddr >> PAGE_SHI=
FT,
> -                              size, vma->vm_page_prot);
> +       mmap_action_remap_full(desc, shm->paddr >> PAGE_SHIFT);
> +
> +       return 0;
>  }
>
>  static const struct file_operations tee_shm_fops =3D {
>         .owner =3D THIS_MODULE,
>         .release =3D tee_shm_fop_release,
> -       .mmap =3D tee_shm_fop_mmap,
> +       .mmap_prepare =3D tee_shm_fop_mmap_prepare,
>  };
>
>  /**
>
> --
> 2.56.0
>

