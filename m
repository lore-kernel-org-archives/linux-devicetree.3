Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829215;
	b=piwGvSxHJTv4u5dIVf1g/dQJLPFcybvXLzuwGP9hwVVvMWEtMCNrECGlFle5YafKqCQv
	 gliG76qkebFR71JfMy4i57ZMUFyDWdV86DPalGR0xtvrhMCXPLMHCtMqNJiW8tPaZvOO/
	 uPVAb9pR9MsamTctC0ZBPtDAUQ5UQDp4Ef3Lw7f22KKzxl4GvmLyb0x3uyu6guCLEJZkG
	 Vmji1SibnAE/ZOlojZLpW1G7d/GAh3ukf4pSDhqevcClbFS6jhv4OtdUviK+RgHudFadE
	 Q5ZTbUXU7Tl+sL7gLUr5mvFV6tZwRUZdH7BeK7gd1YFY/VI4H9KELsezi62hgcWivZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829215;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9m0hjYx/YJbyvJ2DLxqgiGT60m3lBaBTi/3mh9XcK6U=;
	b=MDI1kp6GtOdZy79K94PDi3zIQzzs+eCLTFlH19qyuOQH5ybo+3RPidCWWFlUcN23xOUN
	 iKBRB6aga/FMOP0xH+X8UvsF39Zl6rbMdQ+oqfIBiKbKPTiwZYQ/DMt9llymkrOk+X+j/
	 YprrDJSZ3OyYhCYuiapj7MQ9IbifpxmY8dt420pgzJlCMfcOuuK9Gn03KO1kuKX9zjKXb
	 M+fGildzP4Ov5QbGvA2vNTqpLNaa8LtO0JIItExP7Mg9NGV0VE84WiDNTHNH1dUMkQKli
	 1liZslJa1I79tZlYefG9+m7uFCNa6Rh+jQgVjqtfRyuyk8Cm5PmU9obzAdaAqf7t2sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="PmH1jtH/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FVVxD1HS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F03C4606A32F
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 15:13:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F03C4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PmH1jtH/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FVVxD1HS
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9BEqZL1063631
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 15:13:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9m0hjYx/YJbyvJ2DLxqgiGT60m3lBaBTi/3mh9XcK6U=; b=PmH1jtH/8xLaE0AA
	4Wilt6S0NlepT9LgzlRdSINOwLERCcx8PqwuKBFg8/CJ9tq3JPpZ/R1rocjbJL2M
	ITN5IDHe7CbM/i48z1xxbmLJfOw0BfDTzMvVjOFBjppzwf5N6AV1ghUBhTqNutFt
	YR3zuzNoxmwfnes+IzuZGu4kj6w3gWv84oCNIoB+AClWa5XogXEgTWyAarhy6euw
	vPfC6BWpwOdACxgz/c9Pde8ths3UP0ujoAz9+oRXEem/3n1QXseO3EAiK0Rtljs2
	FsllZ6EwvISZdDfNCbGgFepVn2y6ok/ByHTfPhR/QqthNigUBnCusggc+ZyzthM+
	Mr6xjA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqs39h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 15:13:33 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2efe8f2bdc0so10164335ad.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 07:13:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829213; x=1797434013; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9m0hjYx/YJbyvJ2DLxqgiGT60m3lBaBTi/3mh9XcK6U=;
        b=FVVxD1HSlmaWjjRdMGPHSvKz7BNkLtBHzWnAe4w+Tf3ieEUPmI3KY5rw7vzlDgS9IP
         hJY47J42jpIaoHpSI22RJXuM7Mg5MFRxE4KB+eM2uFBLa+W9RI2mnfZOCRsv9G7rfujJ
         ibuTjGxkWYCaemWcx3DB91Xjx5ryCpeWe5WA5LjMCqcL2vAS623wIU2ybxWBKi6wun7b
         0bJBIN67e8Wivf9qY1s4RFsWIj1Qs9qOivEsTBl9pfW3+lC3ocEgH2LwE38yACt48qAx
         ml2mq+LoHffgKofW7qwfz/UkQiezMycnC7Vx8oKWhriWsXf0J2NqfwZVKZOQBbLox29u
         kkPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829213; x=1797434013;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9m0hjYx/YJbyvJ2DLxqgiGT60m3lBaBTi/3mh9XcK6U=;
        b=hxZVAqqvGeTEJO7rzGC+++TwFybypxFiDnKezAPD8LL0/yyzmoRLFm63tauEWtQsuy
         SV0rGqReWBAlt5XiAGMejPPqclzkHBLWpNiFN0cDX4PlFdeef13ceMG6Sh8TaEpVY5Vs
         +NgNW/pDpQwWq25iqHuiBRiRegPO7jpnYh2BCgaLUjCsx7PsWG/OiZq4q3aebJWlbRR4
         NpVq/M4wTV8IVYgi4zWU0bszw96886rIKmztSyxVpPQTKXieaKw+jFHtsIU5MOF/KaHm
         9uP6lLqHB5gK/+/lCJ67l2j+dM8AP3k1viCqd/Hbauqzd+yESCmXAlGcKZNhTND094e4
         17mA==
X-Forwarded-Encrypted: i=1; AL+hErFW0afHnt/ZkBKC33M6TRnqSWJFUqMTOZTqwfi3kCM7W7RlLSxTvKJi9rCASpMleuxO2/1pCaKHMUeO@vger.kernel.org
X-Gm-Message-State: AB4q+uGrTxXHnaBwVcMRzbYVxn1DKjl8ORqIfNHs1KnRvL4XVzQfiurV
	N7KhqaGYDebqHp4FwAWxp3/69ivLoaR9T+MhE6oKX1qSQJX580PRXUwRIN4i6AGfh4p7ObxJxE/
	QVO+kVXL+ysFYxoSNznhUmzZgp2B0Hc6c6+cqmp/6Xa2CElLpH5NWIibRp9L2s1oL
X-Gm-Gg: AZFdTZfE3/OMms43phO8iTtU6sfi95WUlVU9rPhGJvSsHVYzoaNEo00nwgq1LpHoAEM
	+MB+khlLCTKlq6JHNeCmMDos9UhBSHiPvwN9MFVcKu+0QbbMf3wg8M9tQ6hyYWrsrHibjgPUfRT
	rPJceIvXh45MjL2qprqpqbU3DPcdLFPUub8Nsk22A+GhMQnm4za7K+l2aDp/w1PHuZBezzPSzFA
	epdM6cZnT2aLGXym3EYJEXs0fq9kUXzNZvHtor15o4TrcK0SGr4wYvfCLXK6eWBb26Xni7zfNaY
	KsY+5s1Y5kePTVRYXBmXptq2PUGOH9nciJaOS7K5q4gZkuDajonbfLnuloXlCtyzaO/u5oxlqlQ
	k+RhpTMJN8kmqg9Wl9vfMsrMeFY3j9l+lK5vdQhZVsXNrQVUTdCnZvvfDlwluMEVXAOXvsYu3
X-Received: by 2002:a17:902:e886:b0:2eb:1dd7:3aa4 with SMTP id d9443c01a7336-2f42c58085fmr30858025ad.34.1796829212611;
        Wed, 09 Dec 2026 07:13:32 -0800 (PST)
X-Received: by 2002:a17:902:e886:b0:2eb:1dd7:3aa4 with SMTP id d9443c01a7336-2f42c58085fmr30857555ad.34.1796829212031;
        Wed, 09 Dec 2026 07:13:32 -0800 (PST)
Received: from [10.204.104.211] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3e40e1sm18508545ad.54.2026.12.09.07.13.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 07:13:31 -0800 (PST)
Message-ID: <8a74ec8c-75d5-4a68-9d07-10cd8220701b@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 20:43:23 +0530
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
Subject: Re: [PATCH v2 0/5] drm/msm: Support for GPU in Nord
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, Shivam Rawat <shivrawa@qti.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Aastha Pandey <aastha.pandey@oss.qualcomm.com>
References: <20261118-nord-gpu1-v2-0-8d6d9908b7c5@oss.qualcomm.com>
 <av7SLvRI48ZfOqU7@QCOM-aGQu4IUr3Y.na.qualcomm.com>
Content-Language: en-US
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
In-Reply-To: <av7SLvRI48ZfOqU7@QCOM-aGQu4IUr3Y.na.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b19701d cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=DU9_st1KpjK9hhvE3KsA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX25Lz2Mqzroac
 VPrx1fqKjAkYuevpsiALJCiFvpxEQmJsEGlacJkMnAZ2GbItC4WTqOmHl8UKICpsv39o7aMeq4v
 hQsQ8TgQWnCwJMGOqaXMALi6TTnyyO4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX2YJuqdU/cNXh
 4BoUJ5tR6a6fZSyBMUflB1I0JKWCkuExluAv8JwlbrfP4/dP0TfGypiFzOJpZqaV17thhuuC8C6
 1SzYsBsPEVOrcWEpDM6Sm/6hD38PYK+JyFxT49j4MAm836Yym5bHhoP1bEqXQwGOPPVmalz0T7X
 4fFHcUW0eUrE7LvLArIILBaWcXI0xlWMuaaUhHQ0tN0PmS/aFnqzCjAbx0p1lFRzVeml6vdOe+g
 08uu0M1FVaH2isKwE0HFExGnngmYnUveP/nmw7DxEWocq6KgYBaNcnnLiTnaW23nbjkGuuKmk7u
 wieLYwu/XED/AFiX+cyfQv0GdzG/2yfGR6iReG0kTQ+dDL9E5fRaCdjCEz9rwFOgvJpubkO3s9k
 H3ZNxGJomBoXXthUVfrm96qLsD5JyF/j98ASG+cgvZSqXWjJq1NYrf5bt90DRU9GN3LEnW+G+9S
 NVgbtgptsfvdaj9vJzw==
X-Proofpoint-ORIG-GUID: QJX6aMbYxV5S8IBvuu6T1fnAON8sv2rx
X-Proofpoint-GUID: QJX6aMbYxV5S8IBvuu6T1fnAON8sv2rx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090057



On 11/19/2026 4:10 PM, Shawn Guo wrote:
> On Wed, Nov 18, 2026 at 04:30:03AM +0530, Akhil P Oommen wrote:
>> Nord is the first Snapdragon chipset with 2 integrated GPUs. It has
>> an Adreno 753 GPU which is very similar to the existing A750 (SM8650
>> chipset) and an Adreno A735 which is similar to the Adreno X1-45 GPU.
>> This series adds support for the A753 GPU. A735 support will come later
>> in a separate series.
>>
>> The driver and dt-bindings patches are for Rob Clark and the devicetree
>> bits are for Bjorn to pick up.
>>
>> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
>> ---
>> Changes in v2:
>> - Rebased on next-20261116
>> - Collect trailers
>> - Split the GPU and GMU nodes between nord.dtsi and nord-embedded.dtsi to
>>   match the existing Nord layout (Shawn)
>> - Moved the GPU cooling maps into nord.dtsi alongside the thermal zones (Shawn)
>> - Fixed the GMU OPP table to match the clock plan (Konrad)
>> - Link to v1: https://lore.kernel.org/r/20261009-nord-gpu1-v1-0-a06a6c57bde7@oss.qualcomm.com
>>
>> ---
>> Aastha Pandey (1):
>>       arm64: dts: qcom: nord: Add GPU cooling
>>
>> Shivam Rawat (4):
>>       drm/msm/a6xx: Add Adreno 753 support
>>       dt-bindings: display/msm: Document Adreno 753 GPU/GMU
>>       arm64: dts: qcom: nord: Add GPU and GMU nodes
>>       arm64: dts: qcom: nord-rrd: Enable Adreno 753 GPU
> 
> Akhil,
> 
> For the future posting, can we split driver and DTS changes?

Shawn, for leaf drivers like GPU, isn't it better to post both driver and dt bits
together? I try to combine them whenever possible as it is easier for reviewers
to see the whole picture. Also, personally, it allows me to track fewer series in
the mailing list.

Bjorn, the driver/dt-binding-doc patches are now available in next-20261208.
The DT patches are ready to get picked up into your tree. fyi.

-Akhil.
> 
> Shawn
> 
>>
>>  .../devicetree/bindings/display/msm/gmu.yaml       |  33 ++++
>>  .../devicetree/bindings/display/msm/gpu.yaml       |   1 +
>>  arch/arm64/boot/dts/qcom/nord-embedded.dtsi        |  79 ++++++++
>>  arch/arm64/boot/dts/qcom/nord-rrd.dts              |  12 ++
>>  arch/arm64/boot/dts/qcom/nord.dtsi                 | 220 ++++++++++++++++++---
>>  drivers/gpu/drm/msm/adreno/a6xx_gmu.c              |   6 +-
>>  drivers/gpu/drm/msm/adreno/a6xx_gpu.c              |   5 +-
>>  drivers/gpu/drm/msm/adreno/a7xx_catalog.c          |  35 ++++
>>  drivers/gpu/drm/msm/adreno/adreno_gpu.h            |   5 +
>>  9 files changed, 361 insertions(+), 35 deletions(-)
>> ---
>> base-commit: 38c8be16846f10f3a710351357e4f4ace7254c8e
>> change-id: 20261008-nord-gpu1-7e71a91ae653
>>
>> Best regards,
>> -- 
>> Akhil P Oommen <akhilpo@oss.qualcomm.com>
>>
>>

