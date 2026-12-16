Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420385;
	b=JEJsoJQ5wzgXjYeiWhBzSjNxCP0ysNginQJbITm+KCKOgz6mvbN0m+ASpWGwM1bAKJWA
	 9sgiqsASCc8hoDvGDyYpNK9CNihQFuKbw1O1U5j8ZTLlicG80/5LBRXCpm2W3YDIaHU4r
	 SanYO9zk1xhy4MHVDHa4kA4wOVuKy22Me7n16e+BDVMnlZlmw/tP1v/f9kZlH9PbOL/rn
	 //iTkM9qUGRLYs/v2OdY6O5PvOwefk6ARsbzvz38ahoxMnhfUU40ekU1s4zb7pxegag2F
	 8N71XGdBdCErF1+gk4xEyPimuvUpQVx0+wYc4+UCtRxhP6koPgqHVnUzOTUrMfE4IJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420385;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bfxpo4O6AVFJSaNYxz/+Fzy7fe+jCJHyJevHk4P0A0Q=;
	b=dpADOSf88wT1tS8XnHKiygc4lZEpKHxEo89c7f1TCT3WiKn5dhju378oA0BQkk9EQ0XQ
	 GtHm1UE/CXNN6q40VgWnHgX+3A5V+JB+HQG+x/oGklXbhquWz/ITb/A3Wg6Z5CsPLcHHj
	 V9qpPRVWmonhs2sha/60z1gEcBUEyO4jc4G5TFFgvujIFcY7oI1m2GaszfXQ+YEyecSn9
	 X+nGBmV+bqitRTgonbaxlnMNGOpZ5XG62hy4+aIARoWQN81oIcfr7aB4aTqmuQ7JhsR7e
	 UJrZNJPXRwYJbv5CaV734gOpv1Ycc0j4HRmYofVMxjsbK/tbzshaAFmJp37ojfAGOzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Mf/2Vyno";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="KMWfZ/v5";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 182B7606A322
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:26:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 182B7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mf/2Vyno;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KMWfZ/v5
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8B73H3805165
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:26:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bfxpo4O6AVFJSaNYxz/+Fzy7fe+jCJHyJevHk4P0A0Q=; b=Mf/2VynolSQDF6gE
	zkMxwLIwOptMQfcfV3UMKAg5QtpeEiBoBze/Zryj5++A4VM0yxnqIxfu+LGGtMEO
	QYTByRynwhRJZ+BuCCNekxka8ZEYoa8t+iaGWXcFeRvOyqLNm4Vs1PzP8zw+jmDX
	RvJPs2RaT8qgPyVezgPTEty1spyscCHdFugN5b3IcbLxZRJjzUhrd8MK9SkVU17A
	DdMY+MEHD9V1YdMJie/D6oiOArudBQjM5WALoHtU6qQXZS/yzDNUkS19PlpGEjQJ
	H2vb4J8xNoEvHPV1tWO2GAwrQfVwcMJvi0gBl9PrDnvZCz2RDLq7+JGhDxIvecjR
	X6yc8g==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs2cxc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:26:23 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-56033a7dc23so2239291cf.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:26:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797420383; x=1798025183; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bfxpo4O6AVFJSaNYxz/+Fzy7fe+jCJHyJevHk4P0A0Q=;
        b=KMWfZ/v5Zf5PvTeKlPV83PlX70IzeUApR/LUuilMHrWC5aDiuTC4H8OEzsJqGqX3SZ
         JRopoMNWGEjB2u1pkUtVnGyvNmSUFgfZP0vwOfauu0MDiaGulCmh8QDCUPQ0hs3yHgGS
         PHR3E8jnGcn3/hDNw01wVdit+L3A6Qy747NiJYXg7AHOe9X4WEyhuJObthj3fkSHO9Un
         oqOu+fkqU8pyhhMK+jLE5UOjLcw51HpPxgDc62Mt5hy2Uf9ZDMwf1+qxr94CimGZmmOe
         q0SCBENd9RUWx+8hTAnVWj2stW24W61rDFHfbabMDY0l7221jajhJvVj07mQ7R69sV/7
         JqhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420383; x=1798025183;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bfxpo4O6AVFJSaNYxz/+Fzy7fe+jCJHyJevHk4P0A0Q=;
        b=KGcQUAD1T/JEF2YQlb2woxG81A2u2+zTiNwBmmBrGXPh9tfWB0A5Z1Rv2Sv07TA/67
         10onhGixMUsHGah//mVagWI87fCx79B6iyWeMylmcClmnSOogEGTx/pXt4sOTE5wCfrP
         MdVlYL/+8DcjTv/MUnvff6OxyNo9k7kOOvzhmbSB7zye2Pdf3TU2FRbkJOCAQYG3QjPI
         tXra+QwTu1zQIf49Hl8Aii9fJ9HIKDx7BxloMZwnU5BxxIuK4p8ZS4msImuRdnTA5iAP
         80wISAqqeT2raCMr/voEeXYMyCKc7DUHO7lmVzkMG89XFGbv5JjiUCiQjvv/PdyX55Rk
         TOsA==
X-Forwarded-Encrypted: i=1; AL+hErEDl2yVeaXNkYoK07a8OPe5PoVElT58A7xcZsXZ4t31nKEr9l6Jzb1K7mbu4rY5ZVZ9Cb5GMV2XfXz3@vger.kernel.org
X-Gm-Message-State: AB4q+uEs2f64OAILGPtLmCznuyWG9UeIT4pjUu9RbMB9BtZOWB0Q1/3o
	pdbWlXhmXb60j8Wl2UfLw/8lw3q/gqOvGKTZnl9cnUmUta922YA0rVrp3rjMsd/QAu9bm6tZlTm
	fbDtR7D/3+0Iw8Wd30u9xhOEJ1TX8ADhTdzVm1NF1LbVRt/gwTHkTpDzeGlZ4RgKn
X-Gm-Gg: AZFdTZev+W7I0lIjZU/qWypypCAOEzdfOWmHrf5Pl1VDUKiGqEgkVaFKp5eRWmsi+oj
	mdEdKl3rDCarms0c365vwuB7mfefOWsb16zMxTe9H8nEPmmeCak/woIprRgrT4rDkEpM4KkOHwl
	SlB2e/KZRmSVO0QAb6ZSIFs6P02vDhQ7nUpRnO/gVAlZhiBtbeIDir6ZlliT4ju4H/lIDxdMcBU
	2oe3l2jSGn07ETAX7v4AWoCpu+hDMvfcUFfIo0gtQ2omoW4NLkxGAofXPlSv+ShvTbeZU09AiU4
	oEPc54nX3qRLu+4m4I4TVoZdCs/q0g6Zdf40z9AYmLa6hTvL8W8pk4vfq/+AHV7yWJJP3SQM1ll
	MnMqPU9Dzo2yCNJRZb9i5Qmeu/aubUx7D4mGhjeVX4en8CHiS+E1V8xI9RLTRmD8ULU/kYqkQLY
	qvjEHNsg==
X-Received: by 2002:ac8:140f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5603dda30dfmr40102061cf.3.1797420383241;
        Wed, 16 Dec 2026 03:26:23 -0800 (PST)
X-Received: by 2002:ac8:140f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5603dda30dfmr40101741cf.3.1797420382764;
        Wed, 16 Dec 2026 03:26:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed40aesm68258966b.65.2026.12.16.03.26.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:26:20 -0800 (PST)
Message-ID: <38d22867-839e-4f51-969b-9a208d0dcc63@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:26:18 +0100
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
Subject: Re: [PATCH 06/12] iommu: qcom_iommu: support non-TZ-managed instances
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Luca Weiss
 <luca.weiss@fairphone.com>, linux-arm-msm@vger.kernel.org,
        iommu@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com>
 <20260809-msm8974-iommu-upstream-v1-6-87f5cd492560@oss.qualcomm.com>
 <08bc7c0c-4e15-4e76-8ed0-34dbee36a6ce@oss.qualcomm.com>
 <a2fy6smhao73nr4od6wo443622ym5exlj6qp4nb6wdfzgx7nkb@35a3nyftkhur>
 <zxkhd3uytuswubndlqs6racplzss42ri22schi43moeyhi5y74@mlgaoepn54sl>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <zxkhd3uytuswubndlqs6racplzss42ri22schi43moeyhi5y74@mlgaoepn54sl>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b22755f cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=SXPox4hB-qmAgDONS-MA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: 1khtEDXRQTadJt-MsnN9hE3mNvqoMpzH
X-Proofpoint-GUID: 1khtEDXRQTadJt-MsnN9hE3mNvqoMpzH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfXzPkfTVUn+k2P
 p1I6vDr6D0Ds5y12DQvkZmn6jxz8gDyN+MUXErJDJN00nmaLh0SOJ9JcIVI7Yr7WbgRnS693p1w
 +asA4rDz3QHIxjRlHdQ5mPP8ZLzWb18=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX0UrF72EETy2H
 xur9v/kwCurMINL2nC+d1k/Dtm4NO4ZdyZVI/eILSMswdKNki+f4/Oe+FCemZpiPyRrd3P1tXjC
 G6V4Mn61iJI4zLfWn060QUnOiAkiUJRCTG8pgBu5NLEQRDObYEt+uq6/X9SwjSd/JCMefEMdd1k
 t/RI+puT3A7ZRsGEvVSVYRTJT7XsPdBR0MzcGsnkw1b/YBR9ggRAOi0fhlJCVc74n0Qae8jvGuX
 1lvfXHQoXRgeb9J9mI+tCLM4kItyUklVpTtVL6FY87xEjVI1+N19SI1tvKVaC1GZMn6D3tTUiLP
 /2PJ93+8uaQqkyFSkrFcFx/GKaDE/jCzZeeATDGfB+yGGumCB+qlmlyBx9lwDwFT+sqBVzTJIix
 AEu0WbcPJRcxTCEudO0E8lNFWbaadW/fNVvoELwcssLEQLyMpYTEmGaCE3yOv2PNT143IYvs1AV
 gjmxfqj0oEiZi25+qrg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160045

On 12/16/26 12:24 PM, Dmitry Baryshkov wrote:
> On Tue, Sep 08, 2026 at 04:27:52PM +0300, Dmitry Baryshkov wrote:
>> On Mon, Aug 17, 2026 at 01:40:43PM +0200, Konrad Dybcio wrote:
>>> On 8/9/26 10:15 PM, Dmitry Baryshkov wrote:
>>>> The GPU on MSM8974 has never been usable upstream because its IOMMU
>>>> cannot be driven: unlike the MSM8916-style instances this driver
>>>> supports, where the secure world owns the SMMU global register space
>>>> and the OS programs just the context banks after a restore_sec_cfg SCM
>>>> call, the MSM8974 GPU IOMMU is not managed by TZ at all. Nobody sets
>>>> up its stream mapping, so attaching a domain leaves every transaction
>>>> unmatched and the GPU faults on its first memory access. Verified on
>>>> the APQ8074 dragonboard: restore_sec_cfg is only accepted for the
>>>> secured instances, while the GPU instance exposes its ID registers to
>>>> the OS (IDR0 0x78034404 / IDR1 0x10000003).
>>>>
>>>> Add a non-secure programming mode, derived from the downstream
>>>> msm_iommu-v1.c driver. When qcom,iommu-secure-id is absent, reset and
>>>> program the global space at runtime resume instead of calling into TZ:
>>>> clear sACR/sCR2 and the global fault state, invalidate the TLB and all
>>>> SMRs, install the per-instance stream mapping (SMR/S2CR/CBAR, with the
>>>> downstream MEMATTR/NSCFG/VMID/IRPTNDX values) and enable the SMMU with
>>>> fault reporting enabled and stalling disabled (sCR0.STALLD, matching
>>>> the downstream terminate model). The stream ID map is per-instance
>>>> configuration data since it is not discoverable from the hardware; the
>>>> SMR index allocation keeps ASID == context bank index, which this
>>>> hardware requires (downstream msm-3.10 commit 4d92ea10aac3 ("iommu:
>>>> msm: Use CB index as ASID")). Also set CB_ACTLR to redirect cacheable
>>>> requests to the L2 slave port, as the downstream driver does for every
>>>> context on this IP generation - on MSM8916 TZ owns CB_ACTLR, so the
>>>> driver never needed to touch it before.
>>>
>>> At this point, would it make more sense to retrofit this atop
>>> arm-smmu-qcom.c given all of the differences vs 8916?
>>
>> I'll take a look.
> 
> I gave it a try. The GPU SMMU works with the arm-smmu driver. The only
> concern is the VFE IOMMU, which can be either OS-managed or TZ-managed
> depending on the firmware. But, I guess, if we ever get to that point,
> we can let the board select the "hardware" compat string.

Can you share some more details on the "either" point? Does that
depends on the SoC? Or maybe on revision?

Konrad
