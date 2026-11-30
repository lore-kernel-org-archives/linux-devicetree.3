Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032217;
	b=uJ1efGPt8KodTDVHjSPTZVrwwzNxgt8jyshZV72VdeVSW4EgN8aNCF5dqzvoMjBEsdLT
	 WuPKF5dsbjYPQtcMBVHfeoP1MhMXgur2lP4MIcpOtR2RSQ6i2pBlMKqjfjmIETGyC6Eyx
	 NYhLkBvJ8AF0ZNyD5QLnSPzQP4BCU66/LKXOX5di3r7WFJMdBPLCmJ6pPeOYbmcAVnXYu
	 kK83VK9Ez8QBQMze30LDk6zi69GwCurNrUIXbtK+PbrXs3UiglF5o7fFPZVsehqdvYsgm
	 X/UfbwkxmXtqDA4/c1U4BXM+P2JC1RMl8PVK6U+lpmte4n194NB+JRjXYgzMgXg9YQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032217;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qR7MP+f6fWz9xJCrsgzDyoCBoLWvdz+nuayap1+WnBg=;
	b=GnIFfk/rzUIGf79vuDRX+FQ1sUxX672V1tGykYpl5BC3RhOxnTwsmrLeEkdRgehdgjHm
	 rqxOgt1OMiXtF27rjLYAOgWjUtwV2ib3eyZ1NwYA6lXFVXUg2AgPz8rWtvt5XVLwPJ/NE
	 1TKZpiByTYGEgQE2nBJXCNVtyXN9yP9Sfht5CYnDZ1oFgnJ5dIFY8uZtzWWr0gYGzeWhC
	 v/FDDG6Y8Dl2Hcmg8ZGgC3Z4jm9d918uO5cmxiHZjwtu/RO/gIZeI3grv/RC0tGFw4us/
	 aO1nBE/CWUNcMHnpZrf5h6TyujT71luF/KUsRyqsXyo0fAc9z/KaMOZ8USQ+nejx3mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q4R8wtGI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CL+AJn3+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC5B3606A327
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC5B3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q4R8wtGI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CL+AJn3+
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V8PO3018160
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:50:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qR7MP+f6fWz9xJCrsgzDyoCBoLWvdz+nuayap1+WnBg=; b=Q4R8wtGIt1qYrtZd
	IUw1BXcWLZXz9XixFaLeNoXZQCjq68171H8wZD0hTyoEYywAgKFWKVshd1s5J/+J
	3vZD4JJhAF4phIAuqJU4HnsocgNqeloA5uNWorbqzHld3BPCtf66dUkJFRof57Ap
	xG5BSQ4KTZjpT1LW7jxesCJ/KFb5miMC01LX06T4KMpNH41002ilbW0D0YdbuW4C
	llL+boznebQ0j8P1MC2s6xhzC1wgL31SlGFi4xNm2Z/+oviunGgUS3w7ZWgrC3Ti
	WHjkn4CZ6qAvme6HLdsN8uqiNRDFoMgE2W+sr3ZjMqe5CDzZKeJyg2+DkPDP5ROj
	DUiPOg==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qph1u9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:50:15 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92137a5944fso13401146d6.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:50:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032215; x=1796637015; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qR7MP+f6fWz9xJCrsgzDyoCBoLWvdz+nuayap1+WnBg=;
        b=CL+AJn3++6SwYpXhwuzOE/wpv0UtRFhr4GVQ08CvXDMDvIt0jSCXfDjhjF4aHYRyC5
         KCkjzhKpi7QFXMF4uiRdiEy2AID6IFRsLEEKUR1X6yAko/jvEasY/SyloMMJusbuc0eP
         agOA9yLZhk+ExOXxwUsyCQuv2oWiHTTB10e48LtaGJ5zRG2gcHOIbovybloHh+EgRKic
         jfVEpFHCGpI2S12l+3GuqmA1EFqttcbEr+N1c1k0NqA2TgPpNivBx3Y56J/ywvipEi/D
         9I3mjFXSH/PA/YwOWUaBbTCg18y8CxoP7El4RyxT+Y71Fx8bNY3G45402jQhJMjvWAk8
         voEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032215; x=1796637015;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qR7MP+f6fWz9xJCrsgzDyoCBoLWvdz+nuayap1+WnBg=;
        b=k4wG1NNUTSYBHUTAq7/F3mHzf7v0nGN3pfhkdqX/JWe92Gj6bReYkMF7Ytjs/58HsC
         Q+q3Pnz23pOs36pBYmrHEhfAiE9JhIB2a0QeO5Y5jasfYXZIwc2TJdZ6695Hz626ic3d
         Z4X5s9l0btprMUCjjYU0gsDARgXAO6cNi9etSXjRSHedXujKTMPOrJtmOgqoSBgVK5mD
         ExfZkLsF4aKGm9CJqLb3gRm4+dMhY5JWCUtIhx0hjGFrtMg+I1couuz4/Y8sNl+7lIhp
         GyDPy1EHHvGJWNjKBVsxH7hELLkrLgzejHl1rOykhTQp7EsGa0cHdWOOHs7GK10d5xhX
         wOug==
X-Forwarded-Encrypted: i=1; AL+hErGbppa6bHwxV5YHm43lrY5TN9ogUWjqfp0UAcIks3FhZtxqjy/FqDZoT5zU02LfjxPTlUZAie9A2fjf@vger.kernel.org
X-Gm-Message-State: APuU4Z/mA7ltuUzh89k1dvbGqufeJwsZ7pGX6RCSnSYE+R9HREtjhQTi
	b0qpvGnOtNMB5S4WxobjW1cemxWm4sDieYv9q1Itpf/CjmgDWkR3UkbDyRbl4+XlMjwTnyNHOil
	9hBGNIfDKUoESILCD7IwiajGA29nvOCA0rGVm3aOiJojX5hgjwcR2dARcm/7xXOxB
X-Gm-Gg: AZFdTZdoGxMSZEKOtjkxOLPCcWwDJO5qDMud3FhwCIy2zHah6epoE46V3p3Yjd5I3kz
	vdi90nuVaic6+8MTnVWBGOeu++CnScLISMLNZ1ZQrbD3p7+YKAwUKlBX+0b0JC6YqWXDH2PfiT3
	zfgc/7C4DNVEaFC5YGA4100yMsCQdvjskmNIUCOFJID0dUsIa2eihYr/r/e4kWGutPieD1FoPH5
	T7N0pCjdYAfebD/8dc7k5q9H8SPqzjCkmLeGen0VchA5ZFOL0ijKIZNeJDvdUNpL5M/ZK4wRTog
	X2SnJQ9NBFyMFj7BUcnipFISQdHwIH2ww4avUpByiwM8blAGL5F/SE4QNEfH3VrCBUr2GnBIxOk
	EMtD3YgZC/tfd60ldPGOyv8Vm7Fce39R/J3+mIT5ZNhMlaC6zyvWWMPPSVwfTj59z24H8xKg=
X-Received: by 2002:a05:6214:226b:b0:921:320c:bdf0 with SMTP id 6a1803df08f44-92134b88e8emr784986656d6.5.1796032214994;
        Mon, 30 Nov 2026 01:50:14 -0800 (PST)
X-Received: by 2002:a05:6214:226b:b0:921:320c:bdf0 with SMTP id 6a1803df08f44-92134b88e8emr784986346d6.5.1796032214589;
        Mon, 30 Nov 2026 01:50:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba371072f6sm14317513a12.28.2026.11.30.01.50.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:50:13 -0800 (PST)
Message-ID: <7cc58e6b-4628-48c4-a72d-845bbb272f18@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:50:11 +0100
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
Subject: Re: [PATCH RESEND v4 12/20] arm64: dts: qcom: sm8450: Add GEM_NOC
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
 <20261120-smmu_interconnect_addition-v4-12-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-12-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: CIXAnvYMmmBrIvc0sHGHLSO8P9DV9QGU
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d46d7 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=tqgAClBdF32E8GTgv3IA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX58on7hdTThW3
 bxKDl/Au68TkyXzhurC1esrRk0MWiPNccoXYIcpQJtI8E/oyjSVOm5gKg5PfWo+voEtyke97ejv
 FOvr2gdNKfQB6turEYLRcpuGnpEIrAM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfXwlsVTVuBRHtR
 anK4nDRMy2MIlNbhijcV67Hxgcem/UjqSYys9uBrd8drU/JfRoMUMVeXpcIfhW0/RL6DcplEYOJ
 +4sEJ01Dxe9uQ/kumKM93/QR6LLSjpX53Xi1CDh6S7RjWKTbzYAEAO1pPxY2d0uA89J4u94joQL
 kGU/F2JDOOkcfMdL0gPdCptSybk8K32pzUATfD8C9K/3tI/3sUVZkY6GEw1YvCoRKONr3DjuFvL
 SPBMJ+OCMaAnC4ZCyMb9acJAj+sYEwceisLNTTDM2+XAP33RA9Ja+9IVB+Z3Ib4KDoAKUuuwKPn
 LaXRXM61qiD26J7OqQ+U38aOYbJwF0fbahgwlc4+ETEdYeY6nQzrXMKoxrI/PXNBUb+EmPc3/K5
 mMiVEfhGxsGmEsLWrB5bTD8L/9f6YrLt0M1zKI+erQzoxVAbRWqSmHiIOZdWJdG9oQrBaXDNqNK
 f1TR3xPCU/xPJ2EAwUQ==
X-Proofpoint-GUID: CIXAnvYMmmBrIvc0sHGHLSO8P9DV9QGU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300038

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On SM8450 the Adreno SMMU GPU TCU is a separate hardware block with a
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
