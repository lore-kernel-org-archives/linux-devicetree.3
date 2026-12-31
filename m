Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721961;
	b=xBo/+E2icQ+T1gxJ25RpdifVT7gyKiYg6uDfEwYxnTc2Ok4qaTZ2G7BdWisxU8GQGapI
	 q0QLvEnvezpAKDrGm1C9btFsYxH8Ewm5lxoosOcbyBxY0zUZaRpLMI3OctQm31gn+2WnK
	 ZFDB6TPtL6rLxmRCbkmWIDvXUPVXONRtJ0B2rkH61N7x3Qt2zPxj1LH3hf6x5W73vSP+M
	 dFev3v0R4DbzdRBm0VVP1tUX6nQzDjXDMgTIw0v53czY0Dz3fg1YsIF734cMoDfsFK2de
	 QYcZhTf21VehkpcWaCOxNbvCkeJrfokGgkfuuENSpdC7nJLtU0DpdIuZlqRoGXLOuww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721961;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LcfZvPaW4dTguUou//eyln2kS+s4uJ3Ayl/PEkeDPR4=;
	b=Xm0a9yOg+FRdezYPCxzkkbcQXFfH5LUOWyoYdEDuPuHNS448PDJotZfftSLgMeUqGrTj
	 AyV3r6cigoX+/UgjHv7IGRV244AMbtc/c6u22u8WtIZBPy18f0QVcoFt+rJVjhmJi30Nn
	 exP4LhiHKPGdPLlfcWaQYJ/ZfVwEB7x2wbIfVJK12fn2zoxPhnZU+HffOfhf6KYUdtrK6
	 t76hVWTqRjHwpb+KkuL1XHC1nGUpXfZTKspsv4NBcoxRekPOilIWniA1NtjyPrpxSEoiJ
	 uywlDP2RbPT1HDEhDR1agHIiTq5ytd2ZRVJeWyGum7QLLq2YvoszQA7dJb1nCodn27A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dbmhjefz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I0c+sTYU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F582606A31F
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 12:59:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F582606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dbmhjefz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I0c+sTYU
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCgS0i1996076
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 12:59:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LcfZvPaW4dTguUou//eyln2kS+s4uJ3Ayl/PEkeDPR4=; b=dbmhjefzxSrsOZO8
	C5wBRmhtnw/fYA8uQ4KJ+fie0gTi4XcqdDW5Jm8gi2K9rTy8CVOcv2dbslbjdqpQ
	2W+O4unXai/1ViLFGLjfDzsToucEVW/oUAWHIguO86RrI0Kf/X4SJNssPNLibWfo
	KxECs1BnNweeTlgho4rWUD6Y9cGI2Ksw+EAzIrCCAmBx2MFl2unAfDxCz2ysQOLc
	bjqiv4tqLAZID8X6gqVVbWA1N/KI6z4a75JS/6k2AdWDL/Ig3WRI1e9nQlqOW547
	eYPtq8hvZSEc5R/pm4io6q358nuAp0wV7AUWM/96bgcCo8hmqNRNIBD9yAoNqz/r
	EeXrdA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m3avb6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 12:59:19 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f400b34631so114567785ad.2
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 04:59:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798721958; x=1799326758; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LcfZvPaW4dTguUou//eyln2kS+s4uJ3Ayl/PEkeDPR4=;
        b=I0c+sTYUO29ZgAVYTvZsl3xY06C4ph1/FXzckJwcbLr6LWD+CtMq2zme97nyX19slm
         byWNuxtbSNMLtJNA3vcgiBgAhH9GTzHYyovFStEUJQjrPrv6OABP7bHWFHtofiCUm0D4
         PzkupdrLdlKV3NJdCm8D9CY5i/Ikd/0M8RflCL2d/uHHBBqMn21VFhHGgk31v8cAcPGH
         F1UpoQFgNHoRAuFde3bQ2nNntE4OSAuKNFrknpcnJnv6lhyEsLJXZ1k2IYkPGZN6XWin
         wYII4d5ZrpOyAmB7O4mZwM64jkp4LSEFo/OSES2Vw96ukhJKq/v4X146Vc0EcnjkPjvx
         athQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721958; x=1799326758;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LcfZvPaW4dTguUou//eyln2kS+s4uJ3Ayl/PEkeDPR4=;
        b=FGQUPe5umGCeG1/1FSPAy4Fz3ieV/6UlW8cpQ20RFDQpTJNI/CYmRuVche7KHvBJ3v
         kbuQCb644nkaBlw+bOfOYMxrrf5QJfkkUGfex5wK37xQ81GpP20Y39zy2SX/ODav5MN5
         VmSsi448B5dmTKMWkcDoi5T26sx/2ET0eFnJD7RccwSBhceRO44i1CWhTrS3Z6BjinVa
         8vnEzkH6F36N4DIMSAvuKdHENCdcsxPrYUC1Ib4MU2OtbnXGhGj6DRH42hoJNeIpwazK
         ua67Nj5id3LMSlcA4AETa3Gh+Xo4ntAChNHvh9sTYb4nmFixnZ0y4ZAN9KbB6ASEHo5z
         F0mw==
X-Gm-Message-State: AB4q+uGDVNAB8eU+l7ZoTQLXMcY3J6F1Hvi60a84c6bKtEupSqoWVO5b
	SlTqI2DkZAi8cjMM1+99g4ExoRP2SZY7DQ6Orqr4xMvMLLmwxOZrbbLIxwu0DaCISD6/ltPvK/K
	Yly8PepSLRO5N4B+moac+6liE4Mx4RyZe2Jgh+Udpjm9YPy5kYXMmf3CgZqy4P+8V
X-Gm-Gg: AZFdTZckB+p3Cf/aZiodsbJQc9Ax4g9wXbfOY8vu1OuFSAlaD2TxC+UGAGfZXhGv3of
	QL8W3dqD0gDvNcr1InC0gbyCJX4/mcRSxWsTmmXTN5Orc5WPo+VLV1Hqm4bTz3gVrFW6+/rCVa3
	/mqNKqHhAu5gtzx0cBxWDkSfXgSyvsTHUuVtBy3O5meMMhKqyLCEG2PfQk1aBMMSBlM/ymCacmb
	vfou3feaWygN96ENI24d1Bqi3aPx8rl327DjLgSGzHgD5Pjzat+nV9h67nKLWh8nOQvR7KuL7mo
	lMGye++7I7YBVtSbv4utxLEOBHSyqAvQU6D23b2oqJ4AiUL2JI4JVgu/8WLqUrPrLyqPD25qd0a
	9hHQ6P+bjfyVThkWdChCNcI8wEDgmFRGBdINbyhpNaZcJq2AfxFJ7WETkEIFLFtSG7zNrcX2uk2
	E7TCADisw8q/3Pz5jftWpr5D6vvEaU0yqlqBcgVFqD7GdeUS78H3RWzp34JYqHCCqF3c6GYQ==
X-Received: by 2002:a17:903:22c1:b0:2f5:4c9b:7041 with SMTP id d9443c01a7336-2f77238d778mr273564015ad.50.1798721958289;
        Thu, 31 Dec 2026 04:59:18 -0800 (PST)
X-Received: by 2002:a17:903:22c1:b0:2f5:4c9b:7041 with SMTP id d9443c01a7336-2f77238d778mr273563675ad.50.1798721957837;
        Thu, 31 Dec 2026 04:59:17 -0800 (PST)
Received: from [10.79.113.96] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f594cb6e6fsm248230795ad.30.2026.12.31.04.59.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 04:59:17 -0800 (PST)
Message-ID: <5a107457-3df3-4e00-9810-fa4908728516@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 18:29:11 +0530
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/8] dt-bindings: mailbox: qcom-ipcc: Add RTSS client IDs
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        linux-arm-msm@vger.kernel.org, Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>, mfd@lists.linux.dev,
        linux-kernel@vger.kernel.org
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
 <20261230165239.3626774-3-ram.sargar@oss.qualcomm.com>
 <20261231-nimble-amigurumi-cat-b6a736@quoll>
Content-Language: en-US
From: Ram Sargar <ram.sargar@oss.qualcomm.com>
In-Reply-To: <20261231-nimble-amigurumi-cat-b6a736@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=KLTPn1Fo c=1 sm=1 tr=0 ts=6b3651a7 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=kabKJ9o28pRDmjrq__YA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA1MSBTYWx0ZWRfX9mCUeAZf8v7R
 +iQvxna5FZikNmxbdc0BNiuJyjnGXPC6fXeySlWtm/dXMcmsXxhZL+Eh02KKt1+8OJuzUKu5uq+
 z5hcCle0gnlA837+pSkd5W7wViKjsJI=
X-Proofpoint-ORIG-GUID: 5_JNk0m-adXdsEL4JvKcc5VtnAx7WJCf
X-Proofpoint-GUID: 5_JNk0m-adXdsEL4JvKcc5VtnAx7WJCf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA1MSBTYWx0ZWRfXwQwY7SfklksQ
 0OrqlyWXbE81A7KSnmK7x0gGrYOL2juB8zHa78w58OcKDzGJfT0mbP7RNjfbn+Nv8/5+xq83C5C
 yDgAled+G6p1x0r8y+HlhBqyyO99nDqRcIes4mzdEpJnPDOIZzYgRaIkm+HJXBEtV5YSGCxWCA2
 HpFEsgLJoITO2+1ZBF8DYuRmanMBg+NZjodNgJpxQ3JRn3T63+EFiqbEulSQdofHD9TNWhx/9tS
 vHSnngcrBiq2kKepHmMSL7jToiFuGhJuO4m2OEMZnxa0JMYC84dmx1WMaI87sWTebcO5Wy0kxJ9
 l1bieT4CliqMmv6yenDw6sOznxcmIU4ox5ezRGXcShucznrkTU2ijSyStebh4tKX/nK1YC07OHe
 IfIEaSlXFGnbDRhwT6QBBbyTyxbOy518grtPjos+/TwTldLXxmJjdkzKdzltkBH35/VsOkPd9UD
 rUFq4WSuXLLOPqMViKQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 suspectscore=0 adultscore=0 phishscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310051



On 12/31/2026 4:00 PM, Krzysztof Kozlowski wrote:
> git grep lemans gives me no bindings, just a few filenames. Are you sure
> that is how this platform is spelled? Although in cover letter I see
> "Lemans", so even that part is not right :/

Yes, lowercase "lemans" is correct. it matches every existing
merged commit touching this platform. The cover letter capitalizing
"Lemans" was a mistake on my part, not a different spelling.

> Where is any user of these?

These IPCC client IDs identify the RTSS communication endpoints
used for mailbox IPC between HLOS and RTSS on lemans and monaco.

The RTSS mailbox IPC framework is already implemented and publicly
documented in the Qualcomm Dragonwing documentation:

https://dragonwingdocs.qualcomm.com/System/FreeRTOS/Mailbox-driver-overview

The documentation describes the RTSS mailbox architecture, including
the use of IPCC for asynchronous event notifications between HLOS
and RTSS.

We are upstreaming this support incrementally, starting with the
underlying hardware descriptions and IPCC interface definitions. The
corresponding RTSS mailbox consumer nodes and kernel driver will
follow in a separate series.

While these client IDs do not yet have an in-tree consumer,
they are used by the existing RTSS mailbox implementation.
Including them in this series establishes the IPCC interface
definitions independently of the consumer.

Would it be acceptable to retain these definitions in the
current series as part of the initial RTSS related 
hardware description?

Thank you for the review.

Best regards,
Ram


