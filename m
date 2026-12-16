Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425193;
	b=vK+jBjaSpaeHlkyV0tAl27TeQROQHOxMoWi4wrqx2LnlcntTsoARHof5Kt8YVIq1jydD
	 uVGTvkV9JIBHngb3uuff3nCuM2yuINAXu2xIjuYCVAfv9zeOkLLRti+GhQwFd2xTL3xYz
	 Jry35hyhEgclMkaKB697XESh3BcT3rzmRWQsndkjcoJZx6tugE9kbiqVGqIZbDPDgelIT
	 CcTRwQaoYhEmdHD0hqloLO3bx2svZuU5hlCNBC3VvPdlUU2SYwg09unTu/dd6afgpnDzF
	 cjRAdXaCrSfQaEh0T9FIbxpmMSvDnThJM+fqvWPHkcYwfN11YYJjEaAJIZfmmSWsnhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425193;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=S2F/rXbdS2cdxz+vbMmTC85P+0MnlVYg58TSRdZziFE=;
	b=CFe8umoR1HCeO35e5Hbj3Qi7XVfwVtC9VO+GJGZ1LKwwfqdt3GtvGfdSFB95+2CUeNXd
	 TzYmj1jYK9lH7+Rp7voGCLbLGnp4rN8ge7PJFwqRbSG2IHVlyr8NqHfwMjt3oLZIcivDx
	 SJzPqSjfjCbVxuez5t1joDdrWDdfuhex4QwqVTPBkLvVu0m96w1O9RU16B4aVLQuadiyO
	 7ry8av0MjrWGgH4hkH5nERUbU6vcVDB3C//yYk1iQqB+VytVVxxHedNuA8etoCKiAC1rj
	 6jcaZenHxk1DW0rfk5GBjAca/raZ6fFAnZem1KlCBX08NzzRaI/l1Pdkoy1krkXsxZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M2BJgORB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S3JrWIKY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11985606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:46:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11985606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M2BJgORB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S3JrWIKY
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbGPo3909926
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:46:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S2F/rXbdS2cdxz+vbMmTC85P+0MnlVYg58TSRdZziFE=; b=M2BJgORBHEod1VfD
	JCvKpS642InM74oMdDq5QLRelyRmPJY5J04A+cKvz/hnui94/dIzFhzlcxdrLvpO
	Qn7Z6H0SPCbJDkK4W2fHftWbDrbEe0WOGDiO8hGYrDwmjC6K4fR+WFY+ftiN5cvF
	7GgwoZt3nYHNEoMKw3CTnAyjmHSchywdgp5lSuyqJloxsevkQyWa4dVNFWQA1h8S
	YyjJ0RyBvIdU8q+lnjxMQfv/Tr9JLI9ZA3nlJBM2P8Rrh6MSgQljW+cngqF3aoG+
	iAIaED2tOwNCqjzOGgZyVvA0rjt+zQ2Qz1HBRCRZTAAq031NsbBgj4Oy5ncvmHVa
	OTs7Lw==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh2rh1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:46:32 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f1a52f8cd1so102391e0c.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 04:46:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797425191; x=1798029991; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S2F/rXbdS2cdxz+vbMmTC85P+0MnlVYg58TSRdZziFE=;
        b=S3JrWIKYEN6hzu+ScUUnzHSH1PEsVQJ04oEIqD2h3yhBr31aFOGPZOxePNXplKGCSg
         R3w+xbyqz54/7mv9xTOSAfmUVbEa95pLDIS2a/DtztYnkWt5avCri3xgyF2Ame3Kb0Hr
         jKAxiddvaegSXXWKku6VsdbO2gzvs+YW6sEYcdMHzNvgfUONgL0lS8zER546zCZzf56S
         tuQibCXeWOwQmIhwjlKjxdi76fiIBZ2+FQRmykmMQJHLWiXv6ILsz7ybmg8sBQ1FZ72p
         vjJSXB+Zji3icT4HhXCw2RMiZLQ/6vNHwWS5xFv2dG2nf1C7GoeTnUP+MiIz/s+SarXR
         iKeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797425191; x=1798029991;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S2F/rXbdS2cdxz+vbMmTC85P+0MnlVYg58TSRdZziFE=;
        b=MY8qTq61pQJR+1VOKo/0WigEzoazytYds1UZcf/7ctEDXi7mCXuxk8uZmwWYJ3jftP
         jto79oHyXR4m1QX0CxmNrtsia2wNVqmZP224zMysMhw1wqGDx/hcqXerTA2OSgkY3biB
         uChEFJWuQXE9myqURpW2HleUFbdsN2clxwGYuZCWF7YaZILf+VCiEX+jP7+4JP7pwIKa
         abSNcU4bnP/2y7NKhms8811Mne5HppIXCpmfRherYRu7kBd7laLf/c4/mjGBUYqBvZzc
         2eoQ2lsTnK4CxgBYUV2cTli2u3kyr5pDDTkfwE89fudHxWoOULU/jYNn0i+Nlm3wzghh
         x6MA==
X-Forwarded-Encrypted: i=1; AL+hErGRDFfRVQuvm2gsEUWF+h0uwwin4qNLPxOGAkyfqAJzUXk1W63p4WVXBk0sO1AaWYzCErq/76QKJsWO@vger.kernel.org
X-Gm-Message-State: AB4q+uHcAZ3O2khPzykLsH7Zu5WCUhYM3jww/jMaiR+kNbnf5o62Z42U
	7a4jvdER/wR4eXvD0ynTgYKlATXB+0/2I0+Cg3isEsg/SBLX2jb1fb21OEJOej6tkYyRkhwW12p
	hosLy/TAHpW+koBsViIhJ/2Y10h5asPoKd4LD/hX+wEfA3DBGGL5IR3ISQ16/3XXq
X-Gm-Gg: AZFdTZdggSTIe6W5lXW820kJ9d1CA5nmvKG4eHouuE1gs7r8try5Gz9yxkMbXuOy7Q/
	tktV2rxlYAEhCXTRlMqMX+8RLK0ENnKswkPcknx4fREm7mKaN+RFC1zHjEWflaF4B6g1/lR2Ma8
	4EMb0FoFhGN+AhpTM0GmD+1YO8sNb44Xw/BH3BuzyXb22khLHXXjrCSabL8I0fPepReIv4ZjFZe
	ddWM2HQWKGvLlF/mJbzoCa4jo72s7sZu2IPIXOdWJdrNNFf5W8HqQMgCbKbQ00K2212Z8iRPGRH
	VJmyP9NTc7PBEL1/FUW7SayR815bZ0c+cLfKnvgZRWQXJ5beXjumGeow48CQiltACGatzAQ/OMl
	upnioBom0OY6TR8LEkKbAGe1FTg+pPqeuEWm9gHwPmkoFgo8XTbmrHILiHu9yLoOAAGVQmrjHjJ
	wYUBMNAw==
X-Received: by 2002:a05:6122:860d:b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1ab6ce068mr1491209e0c.5.1797425191176;
        Wed, 16 Dec 2026 04:46:31 -0800 (PST)
X-Received: by 2002:a05:6122:860d:b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1ab6ce068mr1491182e0c.5.1797425190700;
        Wed, 16 Dec 2026 04:46:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90741sm76285866b.29.2026.12.16.04.46.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:46:29 -0800 (PST)
Message-ID: <71ba4285-5b03-4cb1-af69-842e500fdac9@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:46:27 +0100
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
 <38d22867-839e-4f51-969b-9a208d0dcc63@oss.qualcomm.com>
 <CAO9ioeV9V1h=Lb0=C+5aHa2w8ZzuLvX8z66Qjg=-aJxS2N6qRQ@mail.gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <CAO9ioeV9V1h=Lb0=C+5aHa2w8ZzuLvX8z66Qjg=-aJxS2N6qRQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: bXJ9WP8psNdXQvxXoAGPTpyhBBthlpk5
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b228828 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=tmxNvHPr3OEICiotEFMA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-ORIG-GUID: bXJ9WP8psNdXQvxXoAGPTpyhBBthlpk5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MCBTYWx0ZWRfX+4vzb6mZQQ1P
 VVLm4bOJUyV0hDLUCqweJcs8wqXKpTkIv9I8NFYTo+4/95Y99MMEtldyc4jNMcRQT1/GIUO/9w9
 k5lXAv4Whk2pe5tHWXeIUlwPgbIpZvQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MCBTYWx0ZWRfX9wTLaAStvyUC
 FifAdSeyo9y4szfxBrf0Wd9CRWSLbwluvpc1UTcoeR7it73kazm36dJ70m5keNrF9fPOdG6u1SU
 paTlhIRdHadn5T+yAA+9F7SvhDIMM5VxcmCEIocwqaOu8nlWhbALx36L0bkk8vfUqSaRK13jP4e
 Ck5Rf2vyeYH5sx+PJ88MbArikXfzseo8BpmW2Z4jvCg9t6Jc2cBzS9M2lB2i/85GdSytRBt5VPV
 dw0Cegg/BjPsOTEW3reJR95cdGlgzrBECPxszJDuu4EG4ciUkjYZ+RMH2qALi+yC5O/5iYavwSW
 zvfm1rc/xej8lnSIHqKWa1jAEM6PbFuIuyrDSZmSifBFIudGtx9pA8R+p0aIqW58inZ2uOTcVXb
 zhPT0gu0sqfA0foiK3aZPYVFtLlNfpHul1uJ9ytmLLZxRN5vSpmKEtOsceZklU3VJfSzpaWosMk
 h5l/y+MrNXpOQHzj7sw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160050

On 12/16/26 12:28 PM, Dmitry Baryshkov wrote:
> On Wed, 16 Dec 2026 at 13:26, Konrad Dybcio
> <konrad.dybcio@oss.qualcomm.com> wrote:
>>
>> On 12/16/26 12:24 PM, Dmitry Baryshkov wrote:
>>> On Tue, Sep 08, 2026 at 04:27:52PM +0300, Dmitry Baryshkov wrote:
>>>> On Mon, Aug 17, 2026 at 01:40:43PM +0200, Konrad Dybcio wrote:
>>>>> On 8/9/26 10:15 PM, Dmitry Baryshkov wrote:
>>>>>> The GPU on MSM8974 has never been usable upstream because its IOMMU
>>>>>> cannot be driven: unlike the MSM8916-style instances this driver
>>>>>> supports, where the secure world owns the SMMU global register space
>>>>>> and the OS programs just the context banks after a restore_sec_cfg SCM
>>>>>> call, the MSM8974 GPU IOMMU is not managed by TZ at all. Nobody sets
>>>>>> up its stream mapping, so attaching a domain leaves every transaction
>>>>>> unmatched and the GPU faults on its first memory access. Verified on
>>>>>> the APQ8074 dragonboard: restore_sec_cfg is only accepted for the
>>>>>> secured instances, while the GPU instance exposes its ID registers to
>>>>>> the OS (IDR0 0x78034404 / IDR1 0x10000003).
>>>>>>
>>>>>> Add a non-secure programming mode, derived from the downstream
>>>>>> msm_iommu-v1.c driver. When qcom,iommu-secure-id is absent, reset and
>>>>>> program the global space at runtime resume instead of calling into TZ:
>>>>>> clear sACR/sCR2 and the global fault state, invalidate the TLB and all
>>>>>> SMRs, install the per-instance stream mapping (SMR/S2CR/CBAR, with the
>>>>>> downstream MEMATTR/NSCFG/VMID/IRPTNDX values) and enable the SMMU with
>>>>>> fault reporting enabled and stalling disabled (sCR0.STALLD, matching
>>>>>> the downstream terminate model). The stream ID map is per-instance
>>>>>> configuration data since it is not discoverable from the hardware; the
>>>>>> SMR index allocation keeps ASID == context bank index, which this
>>>>>> hardware requires (downstream msm-3.10 commit 4d92ea10aac3 ("iommu:
>>>>>> msm: Use CB index as ASID")). Also set CB_ACTLR to redirect cacheable
>>>>>> requests to the L2 slave port, as the downstream driver does for every
>>>>>> context on this IP generation - on MSM8916 TZ owns CB_ACTLR, so the
>>>>>> driver never needed to touch it before.
>>>>>
>>>>> At this point, would it make more sense to retrofit this atop
>>>>> arm-smmu-qcom.c given all of the differences vs 8916?
>>>>
>>>> I'll take a look.
>>>
>>> I gave it a try. The GPU SMMU works with the arm-smmu driver. The only
>>> concern is the VFE IOMMU, which can be either OS-managed or TZ-managed
>>> depending on the firmware. But, I guess, if we ever get to that point,
>>> we can let the board select the "hardware" compat string.
>>
>> Can you share some more details on the "either" point? Does that
>> depends on the SoC? Or maybe on revision?
> 
> 
> +               if (qcom_scm_get_feat_version(QCOM_SCM_FEAT_SEC_CAMERA,
> +                                             &version))
> +                       version = 0;
> +
> +               /* Old TZ does not manage this instance despite the sec-id */
> +               if (version < QCOM_IOMMU_SEC_CAMERA_MIN_VER)
> +                       qcom_iommu->non_secure = true;

I tracked it down in internal Gerrit. Dated around the end of 2014Q1,
well past the release of msm8974. I doubt it shipped on this platform
in practice.

Konrad
