Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032301;
	b=KtjREdHmR1XuUz6LA7Gl6qSn07AITHH8VVgYCNSIjEpOAECzolQi+zLL3dWeUAElAD9l
	 L46eKynXIa4Ilk6mW2HdaOBcAISslbuwDIP+t/XlRt+kgNQjaZP1lmveJsTrHj8tfn697
	 oGRhLXsyp+K0yMsohhTTKUdWTe0yK3OTJCfDp8XFdSAWmFLqKkNHIXaNht4AUpBKOAKSv
	 9mbNZHRz7oNmz7DyKzWdlJNaeqLWfe+faY/f2Ov5UXefR1bfm4fnMr20KAKtnbxKY/p16
	 JKiSOrb+R5UmTXrjQgKHEaKfU5oEvd8pICViTtwE8UhPzV/ZLol7rn4sRi8qF3tzMtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032301;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oGSlXhRjAhothb4d3mAETAxNRZUDRLXpMmiY7FZoocA=;
	b=LqStcLY3vPQUUOacYGHajTWagR4u+bu/JbcXMwM1rpDLJox2jhPLndozgQtUpl4ohAJc
	 nJVZ+8q0r5raRyhc3i4SKVMvi71Bj0biJaRJBh6nJQmrNT8B5XUWrAZwLtwCYu3H755sC
	 rMCfV+/044Y9khKXZXEWJljFKP8xlGx4Y5glcErJgxVuI7TrgGbAVsowkSnyhZ58noQVE
	 sSutB7V19cA8+CuklwSGiP6RQKrs/q9q1WW0C30NCBydfiq3k1luX8JTWbTJD6pGsE4I2
	 Cx9qhEWjUjUgaVc34c2Yrbr/E9bwuDZz1bIXJMHOomQA0ZXVxPfiuFrdRAtNQZwF8aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LwkAD5tD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RrLPG20d;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEAF6606A33A
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEAF6606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LwkAD5tD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RrLPG20d
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Urmn2375765
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:51:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oGSlXhRjAhothb4d3mAETAxNRZUDRLXpMmiY7FZoocA=; b=LwkAD5tDIhkpvi4h
	wvfxEefBUihk8ci/75IE4XwDJIi38ZHp+60Qb0Lbk1g/TdBEFNSBrpmIF51b/tva
	V6nIWB4nnBWRVcjFNIw/0rsOwCcGvxNlyrhlsL+hzrOu/au2oXJTTXnexjCGC+dT
	o7vfMOZ42D3TK7unnDKuIYFf2bT0a74ysPhDc3182t0YqK7E8tvPiKIjBdd0ktnk
	JAOoW5L3VwddkEci+BCqoGLpu0mvee7KoWC2Z5hMtSVpiYj5sR0K4vXFRyhOXzkJ
	dmlVr+dRU2hAdhsGgs/9KtbQu9tsyTJWW4EYgxAJBruwfRWE258HA37u8S9RriYl
	Y2sZOA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0r51h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:51:40 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5360b8cf8f5so22399331cf.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032299; x=1796637099; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oGSlXhRjAhothb4d3mAETAxNRZUDRLXpMmiY7FZoocA=;
        b=RrLPG20dhWwRFfJ0FI6VGhTOstsHwTqp+xaCN2kxdGX2lu5u5TdQeDsp8FTsCelBZg
         FDWzGeczts7WPfPH3vBuKmFRBEXwt7m1rzoCFH/r3Ioe/I8HUt9VusSCMF0KKpLbvl9L
         /xpaUVZCjomumgZqNITriXeZCjSI0XosEaYaK64PCKDrAD8tREJisSjVCAHkQ1JXMf+a
         k3w7OAdNBHRG4atNRwWoGUJxpPAFRtcfQhdzp9ZBFOrycXpSGeo7bdwOy7swgrTT4IMQ
         WOcsR1fjZJw28o0+vm6wVLHYsOn60FBaqPoFrojRTLvnlc0cJ7Zc2aR4KQtrhDl4K7ZT
         LGzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032299; x=1796637099;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oGSlXhRjAhothb4d3mAETAxNRZUDRLXpMmiY7FZoocA=;
        b=ky8o35ANCSf4PEMXeXMWKQf5UsQX9lUZb29Jkl9NLpS3uNxQOPsNOB1jXvKjW3T258
         tu/PxRwrxiDgGhNGkeK/tFqgN9IkocoZuGr8GQZf2Ndej7GQ3h/DaMrOUiio6RsPNncN
         /j5j6rb4+wjLDo7eIRCFKDnKd8GA1g6ZqGNftW+oLNFBa4sGFZQdNariLWI/Ds1DeMAt
         nZcASosqg7CC3eDkKVMw45uv+e4YX/qL4/Hnw3ihXWBzassO5nJmLc9Uc/ZSxF5RVdHW
         V3lnD29LeMdNgWzCF7CRFEbCZrTVkeYutriJkqNWCm1MwU6b9xBmh4VrO8rQtNiriRTq
         doxQ==
X-Forwarded-Encrypted: i=1; AL+hErGbQWGoPd1ebwF0CbhGaPirjf+8AR4o1sxsLLnmZi60EisIVM+eugtElv9sHNBE/HSmzytE2JsvtaBu@vger.kernel.org
X-Gm-Message-State: APuU4Z9x8dyc6buraqtfyYYdWSbrRxHKVNgzgs+9cDdir8SHkWoFwfu7
	73RRER86ywW3cdJumvHmNOmaKXfWPFARl2UT0luQ8UjvD3rbf/TUI3JbsMpIEqNMGVqNMrUMAmN
	XoSR0Fy0KXU1l6ltM83JsECqIQowg49pwxAzOMYgtRDI8CJiNKi36yz3AFCVfgxRG
X-Gm-Gg: AZFdTZdb1OvmXi2f9fOXgZbuMfw8PWz4tVEeCrkoH6stbBFuWqJgM3KMK92Ge27AE+l
	UPpSMeP54tGAlLOyWHqFMx2msiB4VytMLdxlxaokz9jwWRJRRY1wwtEYVLAcER0Mzgay18baR1w
	DoWXwuwcB5P3MFBK1QUjYbDGwS9zvifVkkgmE3/HQGVSf1loiLunD+zfJyP5yWZcuNL3j6swIui
	PyN03e6lvRNjN/UNh+GN4xCJhIbG1cHzcMQ4V/16p6cL2tePsbHgUSnq7UbniJGKAt/wQDUhAIx
	GuW5O9vhOjQg7r9p0ictEqYV2Q3zYwwy6986r77Lx9eTqlKz/yQ4O8aN+EBttrdmGt2bzK8U5yn
	GQsA3yRsVSFkyOwSWtktzGu6zK3Vs82aIJ6sYYM9eoqlkOWKiG38n6iNxmJHXnroTpaodcSM=
X-Received: by 2002:ac8:7488:0:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-55d76aba659mr656874461cf.5.1796032299478;
        Mon, 30 Nov 2026 01:51:39 -0800 (PST)
X-Received: by 2002:ac8:7488:0:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-55d76aba659mr656874101cf.5.1796032299005;
        Mon, 30 Nov 2026 01:51:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1124342566b.37.2026.11.30.01.51.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:51:38 -0800 (PST)
Message-ID: <e0db4580-d196-4eab-a454-93ca1ec71dfa@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:51:35 +0100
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
Subject: Re: [PATCH RESEND v4 18/20] arm64: dts: qcom: milos: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-18-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-18-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: tYFXnN1li0Xx1qdKDzT5IFQ_7BV1JQSF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX8XhxVHd8mt7S
 YQfzBzhJy5l5JLQ7uVbi/U4B4LauIyBDkcRktu7W9Yz8wBgvW6HS6yQR+huEp1F4+dTxt/KHlaI
 0SnoACduC9dPCl6aFFlPr5zu2aayMNI=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d472c cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=baR97Tkt6JAtNK7mSfgA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX6d2xKtoNao4b
 qeNBsQ3AVWVoVU+2vdMuHAHLatW1/o+NV5WxUmYMnaxzEYJpZGlcX4q2rwyoJX94zi3rBFxBzND
 RJNfAj2iMDsHxx6k3yghhilH+St2EbZp1k6mcOOxEoIy/rQ0Te5RYgBP4UW6qdIwqayw1zX9mEu
 AbAawQ98Yjb6I9AyOT6F+A2LEKnwiSpb/4egonk8XSEqxr5IjfqGRQAGT8aDSDK0y84kfHz6q1S
 b0sJUI0y8LR++SPag0rQq/+79Ci6wqW7YbEoTB3tSiWkW0NTv+5yVdZR7ZY9/Lm6wYgoP146kBT
 QrJiwpM7qG//NbHQNAen06moSB8Xy1bo4RRLJ1T6HYifro9aZJ98H88DzmxSNiNpnc2qoalwcGL
 WS2JJBnhA10u0VPaWYGDwgbdkw4zIclr5jRvbr5WqbFqk0SOBFNxwpOX5MLhRhGBdTi5crXkmeU
 KOPDF6HITXiDax33W6A==
X-Proofpoint-ORIG-GUID: tYFXnN1li0Xx1qdKDzT5IFQ_7BV1JQSF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On Milos the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
