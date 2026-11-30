Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040853;
	b=T+Yc9k9seLNUrCk8MOI/88ZO9vxp963f4Eir67OBf1lux1qVmae+Lvcd/zlbfG8jg/hi
	 IkehqHSzdUDLcOxXFaHmalasv2RUQVIqjDok08NgY8rgemsGhw8lEqlBT4rMImch+j8Y1
	 PMkotkX2sipTa1Zm4LX80nDvEIVXddTo8N2R4/SpuNADIgFp5Lw+wZv5dFFwWf4Ddt8OK
	 HD5wDrn5UjJ0GDcKGNsqEkVNB4JhEM9EX4Q+iadRvYNtsRkcqk9rYT8xVk442JWp/Uswh
	 MqC9FbwaaiLBZJsGas1Rnpq9U335IAsN1t2uzwYlcqzA8Ib9fY/wk/qWkGn7FshQo9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040853;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Z9SXU0k7rJYyzrAVj/dj9g62YQFxIz28yY9123VrLzg=;
	b=qAx0FhBcJcxDSN73u0EIpd8gAU9MoMhJ3a6yIMB3M2ZtQnnPY9N6AAblbFFLlBGpWJCJ
	 trnngsD+htChTs4eCU35VVVCK/4QEpqXS7X/2b5XZKmnUv9yeAa1pS7cnFmgv1R6HcBY/
	 BF8vrD4vI6om0wbV9SFdIGBwJRBo9Xp8d9ygUr7uYUKRR2DZ+NCG+I5ocLUQRQfDupJ/R
	 ev5wdZZP8ESqHoimx++dFBG3nl3KHgMdRqYfMUD2DNiVT55Qlah/smQU7lDKpj9vUUO/Z
	 wlL8NxfN/yGH6uN67qNz3bkvx9MUzoOWx9AGeTJ4ns67KigxAxXVZwaHXOdO+4g5bZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="DubQsx8/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W4HO42Lc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E551A606A31C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E551A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DubQsx8/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W4HO42Lc
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUA3iZp1431384
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:14:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Z9SXU0k7rJYyzrAVj/dj9g62YQFxIz28yY9123VrLzg=; b=DubQsx8/6MpTTGmA
	RfQOAuzalMmnLxxjDSkgJUKjNkmhvOHVd4x1Uu17MFe49Ipm+sNJlNPKSLvIS20g
	X9w5ptlXFH5fCNXrtMiEdZCEurAGeijzyvMPf/Z4onjcMa5qR11+Am4ghylDZh4J
	LNyixh9Xc/jEfjeLy8sQh8MJMBP9afyxd1mOiZl8h5YqBdOTrz8S7GAlUdQI4/+T
	qKy8bOAoYZREanPC3xcoKayE7YGoAothb3LlnU3RJwBHE8OltU92ynK5zvmI8U8o
	sdY2Ft3v6hrxyhUUsNEhu91QDvn+Y6qZmwV2lvoSAvqS5xbeMOXDSmSaQX0T91/b
	5VLwAA==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972drfyd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:14:12 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5ee433ab272so433448e0c.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 04:14:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796040851; x=1796645651; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z9SXU0k7rJYyzrAVj/dj9g62YQFxIz28yY9123VrLzg=;
        b=W4HO42LcDSTx1RRYb6szuYpmck5H9TB1MCLDEvxBsHdx8S6n87nO0190J8UcJlc8qw
         hWnXz7ayV+EtRbA+Woj46wCgCSl7HM2eztDXD1nEQ7RF4NNrZgPpv0f1zyqpyHxKZE22
         pprqQ3C4xWcju1HDk41TSSQ2CGexrHXws2Us36X4tX7BntD623FiunQj+JV2InmkHDvi
         8J5o0cYs4oVk2GdjVP7J6HWNWmpWiO7oO2qN7T3Shwx1kupIYPkId0BbGsHIzuSBbIxr
         GhOVUWEx9hLcJusEuqGztgl+kEtJ0WX1oYyoLMc9pEXhu7PD10/kDOTHti12TICdEJVg
         pY6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796040851; x=1796645651;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z9SXU0k7rJYyzrAVj/dj9g62YQFxIz28yY9123VrLzg=;
        b=aPLXWDJKxyejigE16FDyr1JjDAicNd8bWG5w97QCT4f8l2e/DxQubis8pnTXHsKFl4
         hdQADSWu6b762ByvrP2njp5mkPrBY+U0ESuW1w1Z0yqh0XsoUf6MATy3Ue4HLCYDD+sY
         RlNa4O+oeiaFbA1xlAO3mh2yMqctLqKJPR8m/e5d0vgQ/ELUFdU1YLYCV0FEBTrUt5YE
         5EynOWtBMoBCPNieKtnLPVBagcX8yogpzA5uGxnlsyN8ea4hfx7fHqNPUaMptlYAuqdM
         K5AY4cvPWtqY9TzPwI/aeHrdVrbYf6XJ0oMOKenVw04yIS2FIEdkp2VNxF/tm21IRl1z
         vSsg==
X-Forwarded-Encrypted: i=1; AL+hErFT/tkFG474aRUR2Y/zxYZAspLeTOzZzSNT5vKZn3QHrx5vS+R0UEmewsD5i5VXvvgPU9r8XCbSOxBn@vger.kernel.org
X-Gm-Message-State: APuU4Z/S9Aua20LgJaKHocSHyE0B0Jm1S5KnofLhmltNYpIF4SmIqt5b
	de22T12JSsZbncOfJYh804C9gUwjuXVUeGxkPM3Txj9x9AbYRf4GFReTTW4S2ozLRBBwmlHgmJT
	ZtapAHVwd51Md9dCVIcJmzjuSNOWVIHKfWxsMLHt9uGdVRXcYJA66QFeDH4a4m0YQ
X-Gm-Gg: AZFdTZfo9ZVvaPEk2LkBEgJnarjIMRrogYJeZULviF8QsXVFq5lUzYua4djCGCSrK7P
	CNCxPXaPXUID062vFVmi/tsr80mhbGSAcTW3MXZjiT7fR1VT/yOEFDL9gBt/hStFizzslV3Fsoi
	O/k9O18cC3XALHzvcj5gkAPB+VAf1aU19Y6K3DesOw+P9FmhwI1fw4uy0oV+AlnP04udgtLpL9Y
	+C9MuOphp3NEWSmR1K37LiF5pWUVj4obhlmRYFtQ3eMAp8pomIT+ocomZ0h3e3X1RQ8o8aYNCMt
	nzmupCM2y0v3SdaPgClX4L0V4/QL8fma36VXk1h+26Zj0uVcxwQpI6pFuCWa/lLT0GkRetABG28
	muI2Q+JUw3U1gvdRGfKRHr6RIvWygjuel+LTho0kxiqkl14bb49qsMfkLjCEfizeIDmDcAxQ=
X-Received: by 2002:a05:6122:650b:b0:5ec:abdc:bb72 with SMTP id 71dfb90a1353d-5ee8ae6b2a2mr22217352e0c.2.1796040850953;
        Mon, 30 Nov 2026 04:14:10 -0800 (PST)
X-Received: by 2002:a05:6122:650b:b0:5ec:abdc:bb72 with SMTP id 71dfb90a1353d-5ee8ae6b2a2mr22217294e0c.2.1796040850459;
        Mon, 30 Nov 2026 04:14:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae6841asm1162584466b.24.2026.11.30.04.14.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:14:09 -0800 (PST)
Message-ID: <01b99f4a-9629-4ae4-8b07-43ef7dd36e66@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:14:06 +0100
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
Subject: Re: [PATCH v3 3/5] arm64: dts: qcom: nord-embedded: Raise i2c18 pad
 drive strength
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261111073121.3707030-1-shengchao.guo@oss.qualcomm.com>
 <20261111073121.3707030-4-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261111073121.3707030-4-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: tpunHHNgxbIOXXQ4c_7phHQYYq7ULUD4
X-Proofpoint-GUID: tpunHHNgxbIOXXQ4c_7phHQYYq7ULUD4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX/rtbitwjP/gw
 hITm0KfCAk8I2F3jCvSwKHPNRk3scH2hr9ouGSV5td2wgc5vgRH6ZwfxqX5QQPUti5lwmXzzOXA
 7qUTgA/jGzoyosLglXc+MRzJDx/Ey0gaI9g6ih9N0XGLaQ3bD1zud8a6GKKnZgYdab3nkRZ2Ch3
 Bhy8lDkxzPPuDVMfKfDFTKDsmdgV9oq9HqHAJLm5ieM354rITCSm2hfqPGV7TvVYE9kXYxArlOw
 OSY6K+SBvimeKHRmrkzuhAwWmyRrDmgx3SVJ9uJji0XvLesOCbgCs0LmCRI4o4TJR61W0bq7fYE
 zzfFkGQuIrBbqS1TmF6ADYZwrz10U43zYmDtQj3ZGSJZI6cdoB5hGGl/cCViaBg2unmYIiXjHqY
 dCdJXBZ1qRjOR5csGCsrkN2FZkgTG/0Q6yJ4l+Q6jMCu7pbvjEB3eAynF2LTJTg0ea6Qc/ZDCmD
 +TdiqtCDNPNLanAF6YA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX7EWBMAdmjvfJ
 6cPzCpSevDFp4BTc6WDoX82P2J8FPZzj7GDk8HnnCx5JTor0AvY0zT6bTyydTltCX5duxUhiZYF
 Itb1O2PamsOWkJJDLiwFD85ueyx5Dwc=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0d6894 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=EM5pv7IvHfzd1M2C1YcA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300048

On 11/11/26 8:31 AM, Shawn Guo wrote:
> The i2c18 pins (gpio154/155) are configured for 2 mA. That is not
> enough on nord-ride-embedded, where i2c18 is the audio control bus
> carrying the TCA6408 expander, ADAU1979 ADC and PCM1681 DAC behind
> TXS0102 level shifters. Transfers intermittently fail with arbitration
> loss and unexpected start/stop conditions:
> 
>   geni_i2c 890000.i2c: Bus arbitration lost, clock line undriveable
>   geni_i2c 890000.i2c: Bus proto err, noisy/unexpected start/stop
>   adau1977 0-0031: probe with driver adau1977 failed with error -11
>   reg-fixed-voltage regulator-5p0-dac: setup of GPIO (default) failed: -11
> 
> The failure became much more frequent with commit 8cb5c17be3a2
> ("i2c: qcom-geni: Restore the source-clock selection policy"), which
> moves the i2c18 serial engine clock from 32 MHz to 19.2 MHz. That
> commit only changes how often the marginal signalling shows up:
> reverting it, or lowering the bus to 100 kHz, still leaves occasional
> failures in a codec unbind/bind loop. With 4 mA the loop passes
> reliably at either source clock rate.
> 
> nord-rrd uses the same level shifters and has not shown the failure
> at 2 mA, but that appears to be margin rather than a guarantee. Since
> this audio I2C arrangement is the reference design that customer
> boards will likely follow, raise the default in the shared dtsi
> instead of overriding it per board.
> 
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
