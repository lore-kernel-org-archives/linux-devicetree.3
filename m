Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222898;
	b=QMOZqgfNEctKSURo0SbfUbNnb2eF/QFkDyxy2262k571e903NM4OT9JxOavwSMISfL4k
	 cKGExK8IJT5+oIkR3rj5AmnmIuarFAxGaHDVChhV4nyIyc/AQ3y6f7SlEV+y25FS6/KjW
	 44mojtMAofXMsUosFlLmqUg8oDngHhYiSX9vMyeTm+G1msXzizA3Fd8050IcJfSyfLeBS
	 tNhmM2eMZNLnWdC5SyL1pVRhFYoY6zxSInA5ueFY9DBs/THhEvyUcgb5grclmkKpWr4MW
	 TLwiAaI63VLZ9qKu3D1osLsaiLyk8NpBh1EovbweTnUt0rXkbiDaRNKyO/51X3cl8aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222898;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+P8LLmcp1lzuzc0PevBMLagQ1xWe8u2mqkzqZVZxJTk=;
	b=t4VMh7cHNt2X9VVDoUYOyHYoZxCC4E4s4HESG+IU9bHbkHDnGuF1fVXcCQT/w0V6Mpne
	 7SE8dgR4a6eQBQIaZMiZ17Xoz4r5HS6Fcao5jTcoPoonsG+P9vDiNUAmjjDgGkChSSVfy
	 a0Dyq+jzvOJy+pTLoojELtjXFTU57STiKv/BS2R26/Zm8R/Cdi25IVqD9mB7+w5OdtO2m
	 SNo4af4nz0nRm0jsK2Bb7MHWOwiS/m3G1Ikx+yXhucWVVIdI3xdBGq4EsmyZTIsU4FSK4
	 7paQT2J/NGmPcTTPPEpQ4XhgYOm2JUoTwlDoNPb10+Xy24MP0f4C9rrWZajBF04VGdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iu82m7AK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kdUlJXLc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C714606A327
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 14:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C714606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iu82m7AK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kdUlJXLc
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQCvJ948806
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 14:48:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+P8LLmcp1lzuzc0PevBMLagQ1xWe8u2mqkzqZVZxJTk=; b=iu82m7AKywUyZYHQ
	AsamMxDfEORJC6FJ8L8vvqHsa3SPgLpmbh0W6i2L0tAfOSyR4ZRxQ2ChuoU2eSvC
	Uvl9qvRTD0j8xiPnFMNLQ0IR+NA2TIhF9p2XS958cSxzVtQsJthcsGrYG5M7ZJ6t
	1VHiCIwANVQwzI1lR58yi2MwNdE2VObkKlBtTHf15WS+r+Phr/b+oESnZxqu9UNK
	htQyeYh5ylF6UUCeUqtN6MV7xj1rJCr4NHGNyKq3Bq+mrF23XUTsYW1QaUnU6M0P
	wSR881skuFbvRk7w6pBz0GDPZVSpRa6ZXvM0c3gqjwYcxEbuwuSnJ33tp5BZm5CD
	T1Uplw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahwjrxe8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 14:48:17 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-73a1cf1638fso309401137.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 06:48:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796222896; x=1796827696; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+P8LLmcp1lzuzc0PevBMLagQ1xWe8u2mqkzqZVZxJTk=;
        b=kdUlJXLc3aHLi036eWef4KrGydxvD+/uGUP6rfNpa3mtk47GZuDNTPRLTju0fCktRr
         7rtqShsar2331eV54GRumxI1SSBDecuMSIi/HdcZlMnA+TR5JtQlOHEagxe0AgkUXoDh
         3+N14I4PsjI71X1AfgiDp83pz/nA9YeZPoiN9YkkqCPigwTBSClHQuP4STudcaGqumA3
         kDOOOuoiKesgLiaDrbNQ6+/XVoqhAJeLMpUk51lRCPgsjvNSl/A9e+/BWBmjJrvSXYJC
         oSTLEVquiR0afVYdp54G/RXKl3XSS25gWfgropEnyr9U9YbU3bCYhtcWp4xJWAvrgJF9
         Db/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222896; x=1796827696;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+P8LLmcp1lzuzc0PevBMLagQ1xWe8u2mqkzqZVZxJTk=;
        b=WzTwiGvqfX8vC+q23AZilYIaPUqo5fEz7KkQrhWLUAlrSAkOTtEpCxgCxZIrhCOIND
         /KrF5dxa5XPDwzrTs99iA0n8BB0pqN7OTvWCaAxX3vHPZEk14Xmtux31KObVVoOPz8Rh
         OZE60tYoAg/Emhk3f4t0rrn8yphjQe7e2CYEy3pr727cppZ21JyD6ndyq6JZCICPNADu
         sGWIjepL5pu5fg5EyTfXH1w3b3s4T1Vtk8agzEP9lpFQRAuBpCDHeFVDX/HEpHdFueWc
         rdrOiDdPXSnOJLsNy/67ltRiEhB6t8tYo8kLN3Fof3GmIefUOUCBQnjqEbgWS4c78Ljf
         44hw==
X-Forwarded-Encrypted: i=1; AL+hErHmaGMZXAZPCObF4KYa3OnHJql7XK9sMklNK+Ex7h/0lxyQbeKNzyspk+R1giTTyhCz4OLbQeYLLiDE@vger.kernel.org
X-Gm-Message-State: APuU4Z+VrR9KR6LziUw6JE1e1FmSJRKWskfQW2ftUIx7eZJVmmndEtqJ
	WmPJR7GeL9VGh6DlHZ5A5J+BVCmidvuvL3wGfgdIiLpJLwXabQa9bU537H1aERlr8KQo/FG76dq
	aLdNjv/Ola+4uki8l10RIi8HIo44at/eTdEEuCtiTlHvijhZkeMmf2reVtMhQvWvn
X-Gm-Gg: AZFdTZdiYdBm6hm19yHBYjAJUBM0KjtJLkFVqrpZOpWUkqHNAq1PxSFcc1yPdc/efKG
	2oSxjRxcvpvxys7DzUacFBwPTv7OXSKtzmsIjAAA+9QmaMM//DJRY7LMt3Aozdms3msl7VbXSpI
	ptdAiWvAWTxisuujC9+7YG6r0GLEvqbNybDpev529AaeV70J2oVWSwLN4OrY0OdgShhr5eKzs7O
	0Etu5HaLyloPUQN8C/56cA4QPMszSV2++dOdSE1PD57R3KJEw7vHKshskosQk2CsY94k9CIIRV4
	iHCy4sL+xsgzN0dp/WrFTORxSeXgrUMBWXymshJhgFaZ43tK/bTnJ0wNSgW6zSHeBkxLO342qM9
	lZc2NhRxDI2SMZufgPolyuwOSY0J1ZT4BF/i8mvC1XsZ6TA2lNb9bCAIQafUiLpL8xclJ0A==
X-Received: by 2002:a05:6122:4a01:10b0:5ef:d97b:2867 with SMTP id 71dfb90a1353d-5efd97b3b39mr15544529e0c.0.1796222896421;
        Wed, 02 Dec 2026 06:48:16 -0800 (PST)
X-Received: by 2002:a05:6122:4a01:10b0:5ef:d97b:2867 with SMTP id 71dfb90a1353d-5efd97b3b39mr15544483e0c.0.1796222895757;
        Wed, 02 Dec 2026 06:48:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370fc020sm16157150a12.25.2026.12.02.06.48.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 06:48:14 -0800 (PST)
Message-ID: <e16f2dbd-b7c3-454b-bd0b-42985ae66432@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 15:48:11 +0100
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
Subject: Re: [PATCH 2/3] arm64: dts: qcom: Introduce Seca SoC
To: Yadu M G <yadu.mg@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <cover.1795517711.git.yadu.mg@oss.qualcomm.com>
 <d92391a0b2ec19bd4d8ec0c4eb988cb0c8176b28.1795517711.git.yadu.mg@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <d92391a0b2ec19bd4d8ec0c4eb988cb0c8176b28.1795517711.git.yadu.mg@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: l_J7CTTLweXrwt09FVnn0DEU46Ubg35c
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX3sNruwx5GTDb
 lbIdBxKAEx92T3uRazbnIBh8B1q34OZJbnYCAfkMYUFbZ0q/EH+RHVeoxou9/B0zUZmectA3iBN
 EHAWwdES/mYxF4ya5daHhglRxa0XmVY=
X-Proofpoint-GUID: l_J7CTTLweXrwt09FVnn0DEU46Ubg35c
X-Authority-Analysis: v=2.4 cv=JLuuIMKb c=1 sm=1 tr=0 ts=6b102fb1 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=y6ohNTB4ITQ3M9P_CM0A:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX4Mf01OEy7+l8
 VKF6XEp9+7eVmyhRG8Rq/3NtdLKfRYHdaG3CeYyJ2dr5Rx90r5sgX/As6PpCrjSuwdEA63sGPh3
 uNgwMrwN5HPy3Gn5rqDp2S2bINUOYWgHCwYmKbNruRyASZ0QRxWOewALXtaMag2CzYVuyLREZAw
 jQbt0DuwDS2U6zlmDijJDNj5HtfxkB1i4lnlRr0hFyD12jCK3iuWVYHIWcLTCvc8/AiL6xNK1lX
 GwcJdryoWVTS1qE3sGI8JCnL1Zi4KlHZeQZo9bJPdQV490kPDLfENCAiIYg5IKPSL9LBNqrRjkR
 wsW2mRI9t2odguJh+pl8a4KdNZ0HzzVM1AJewoxICoFlc5cO0wDEimFXKwDpMIgvQrABY82OWHH
 VgzwcaXbOiH0Dt0/H6dst9zxIJVGcrC1t3oG4ZMHndfM2Zhaok7UAAu+5CHQrY6ZD1R6Jt4R8Id
 jgbyzFJhpgtKFaTV4EA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020058

On 11/24/26 11:55 AM, Yadu M G wrote:
> Add base device tree include (seca.dtsi) for the Qualcomm Seca
> automotive SoC describing the core hardware components:
> 
>  - 12 Oryon (qcom,oryon-1-5) cores in two clusters, with PSCI-based
>    power management and CPU/cluster idle states
>  - ARM GICv3 interrupt controller with ITS, and PDC
>  - TLMM GPIO/pinctrl controller
>  - 6 TSENS thermal sensors with thermal zones
>  - 3 APPS SMMU-500 instances and a PCIe SMMUv3
>  - 4 QUPv3 GENI SE QUP blocks
>  - IPCC and CPUCP mailboxes
>  - PDP SCMI channel and mailbox for CPU performance scaling
>  - UFS host controller
>  - Watchdog, TRNG and TCSR mutex
>  - Reserved memory, SMEM, CMD-DB and firmware SCM
>  - PSCI, PMU and architected timers
> 
> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> ---
> +			uart19: serial@894000 {
> +				compatible = "qcom,geni-uart";
> +				reg = <0x0 0x00894000 0x0 0x4000>;
> +				interrupts = <GIC_SPI 584 IRQ_TYPE_LEVEL_HIGH>;

This should be 587

Konrad
