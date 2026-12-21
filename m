Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856168;
	b=lXJIDMV8Y4DB7zT7owIXHtoexCBHWRLKpSyzLgSKVWUEg+/LFNYhITSPnplUl3TWHFU1
	 SJUeSTh8ou6qm17AwuD33gmB0xV82qk3jNa6o3y54/rtci6jezk1Q4Fn6roLIHaFMFSSP
	 JEF2b3Wo97EIChuAaqo8PI8tfOJviFCr+21aod89wn6cBi59quSOMyygPeCgrwtOKp4wT
	 FYt32oHqYfWnjsb31JaZxtANiuUxQ+brDpCSBcr+lqsNp8XJCP6xpSGZdtyzkr9M1dLCu
	 Tnk4Uz+36dF8yuxiC1B6MDSXf9Km1GiMtxSrSnla3xNrzSiYbUseV38zVbjRaAYeqUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856168;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uQFK7v2toc1CLfxKTEtbYOHcjNE0nXBSZJKcOahvHmQ=;
	b=ydkdbf+OJoObAPXXcyIm4dQ0Uro+L/yb9/qqMvx5TCGXy0I5IL4W/j+D7DMV/lTVbdch
	 IghbBHmST276+05coDGWH7DZptVbftcVk1afJgkO5lTTq3ouXB40hm7D4ZXj7fEzi3T3f
	 aQ0Ginm/0ALpa4HiwS3VWAPBft5fp/JQ7tVwkRUyS7eDVCvaknWutbnE9Hen26uYwpxjC
	 7CL6os02RxsGKWHzQuhD6URaOKUC0nlYJESAW0hNWUVBSLqGm9UpESm2ARWGXfjEmkTzJ
	 V1QVg8xltTmbtQaW3GrzQm/LElXPlOyfQCkc/Wa+KvsdGMvCloIPdYBmM/LOGu29Daw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ncr31r5a;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BgiXVKTs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35805606A334
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 12:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35805606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ncr31r5a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BgiXVKTs
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV2WQ3464397
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 12:29:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uQFK7v2toc1CLfxKTEtbYOHcjNE0nXBSZJKcOahvHmQ=; b=ncr31r5aHr9GJDcd
	tePof219fmyyKfZl+S2IoeppNDYszEvFmr4sR+DQUl23D6DQ8LWSBzsCpdiedkqs
	r+421mRypjUmMAASU6OEvGJq5ZQ73y0lVisB6i/Ji1fA4uSVyGZGPF+KP/LEwi9u
	w5ojYXV6klFmPojfddxkkhUgkuWkhm/1u+6yFNcgzHrdXnqV414mnbLwZyUTp7jI
	onS51LWkDIvQzMwQDJB6uehvoTSaw4HFBP4f2croOAP14JJV7BAr2eLaZhPieqAC
	H0nwlScRB3oSz0zCLyT5rkMMeEAE2XSp6raQcA4v262RIyieP9igtqBg5BzSWubc
	sZoZAA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2wyg84u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 12:29:26 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-73a1cf1638fso132090137.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 04:29:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797856166; x=1798460966; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uQFK7v2toc1CLfxKTEtbYOHcjNE0nXBSZJKcOahvHmQ=;
        b=BgiXVKTsEt/6QCxo2mgLFVgjhsEDpu1K713RZsSpr3s2/DhhRw8zITjA/JUTWPuEYg
         Hqz8GR/NwhfnrG57IwsrHS+wxZ5VUyaQIHc+V6dCn0iFbAegEFPSSlBMSBCx8itADrIG
         RSY9xW7yN8GJFt41CBxunPLxxM2Muwk+RAJ4lwOmbndDDzs3motWMRRJoYtN9rYxK9Jh
         /rX1BqbC/99lRlBC3p5SueJmePa+SeeSPVG6IZ05rwKGIEV/K0zqA1n5z3S2UwYiU5t0
         2oJI5m67J+VERP31iv8sWn8vqzV+3kY7zTAK1I/RfiboW7z33BmQ8/F/Csjop4ZyaEka
         9Keg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856166; x=1798460966;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uQFK7v2toc1CLfxKTEtbYOHcjNE0nXBSZJKcOahvHmQ=;
        b=0R8YPtWgzLuklsfVH1zRWnnGUhudJrvJx7oAnW+C6a1WsEu0MZ1RUWQqbFgBipQPjj
         dApQ1EmakxgxQaMdTqTi3OO9YWEVQtYrvaA4HdieQrcuoa8no1q/dK1c1prSJIgUc+6N
         F15GitMJwJND+fQhh8fwV/VvBj9+KbMJ6ie6i+tKsgnavZEhxw7n6A5ISF8HSfDmfj4r
         4q+nafu1Z5SWY5USW1wxjUMl/ROUZ7n2tfP0w8LdbwRH116UNKj8cZo9ulDy6n4A2AGR
         6zw1leZyG28CK4B7I7E/xg1N/nZInwvWOZRCTF+hFU5fMuB1kbjUgCd6M1rQZ+kHkg2h
         KybQ==
X-Forwarded-Encrypted: i=1; AL+hErGu1Y1hHnHtC10Udg0L/3yjvixLoXX13N0rlpoYYawn/seuxjo7HpSRY665d1n5StATnIECFQW4pvUs@vger.kernel.org
X-Gm-Message-State: AB4q+uFxmtERcTiJ1DOYUBmS2zivJt1aZaQWi9Eob/sjT/ugoVUoCk5f
	eB7RSnkoNsVCxPW53439UvIkuAXOfahBPs5xGU2Jvx4cWQicNOZgLzJB4w/bAccwcUOYCKiojJG
	8zsKsjokYSFnmQ7N6NWggpYXy6VvbTNUTl+I33m1b9CzqMONKMCAavIOY/aO4vv2l
X-Gm-Gg: AZFdTZdOQVaLaXhJLBqu3AJDOrkMlfzMvM3OCESR9AxFzJy9D/zNRH5w/jX7R7z/JM0
	rTjYgkeM6uMUpelCJw0UiQsA0uunNDBG6ABz0tkiJwVCY+ehCdfnmUKPv9mWdC2vTIosnKCk3ud
	SKDAv2ptALNZ9K88dz7VkaHObykMScEsO6shGK9KZJyhNjIuIfzjqm3XvfkCa9zxnuZ9XpCbpB9
	4B7UrLEdStSrpwer2/l3wZFq4Pwch8973gVIrlJ5TJkXJrObpvmwKmhUsTCwmk7DXV919r/46eG
	JrX/e+eWKdHkvwHghm3VPNQZo8EPfqXDZOUnMDy8ma4mMH3ORszAgocwDK7EOpLkwhVIpEOkOSQ
	PmTb1Wa1vtBwGNjpIdefZxTvVqx1jkdm7osjwwfl573rW/YN3OzsT7NdnrlAb4qaO/oU6IL1wd9
	hmzhTWhw==
X-Received: by 2002:a05:6102:3248:10b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dd9019a3eemr1880589137.0.1797856166213;
        Mon, 21 Dec 2026 04:29:26 -0800 (PST)
X-Received: by 2002:a05:6102:3248:10b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dd9019a3eemr1880558137.0.1797856165741;
        Mon, 21 Dec 2026 04:29:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca76bsm166756366b.19.2026.12.21.04.29.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:29:24 -0800 (PST)
Message-ID: <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:29:21 +0100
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
Subject: Re: [PATCH 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
To: Luca Weiss <luca.weiss@fairphone.com>, Lee Jones <lee@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX2D1b/ng29Wvd
 OLeBHMXKf7Pd31rZup7eB7+eTTfXIlQTgqH9NX7+pCqjh/IE/NzvpyD7ByvzTL4eC4Dr1ycmDlr
 L/VdXNLmt6/PEz+b9ksd74a0DelBGWs=
X-Proofpoint-GUID: OTxerLnoLlLhDynmBtSztcedaJ0Jm9il
X-Authority-Analysis: v=2.4 cv=Wre+otfv c=1 sm=1 tr=0 ts=6b291ba6 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=6H0WHjuAAAAA:8 a=PxcQtNsWjO9aFy6V7pUA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX2OQ9VjBMmknO
 gs0kHY/i1S1hNF/YR/8mL3w9quOu9z+Bvo9TsHlGQNCRUgEQk9QpiiXXG7wMikDbnXjuOBmHtJI
 L3OVmS/4rCzVKLhs8GM9kb9pQ1QKQnD4WpFvT2+YK5jDE2I6iADGJCI9mGBW+9EvGxMW7ZdTcZZ
 ok2WqhbHZaFKm8kBoQDrUH4OpGRZu/Xh5sgXH7b8sWlA+m9wx5N/M7/7RZOWxAYOmRyJWk4qYeG
 gKS8kj4Klrfs7lxuJ/O24sBJfcb7BmsGcHqgivjkbECSxR8slTb4XypjAhHkft6ercKT+5mKjfR
 wbkTMaa7MgkBcqyuZ8ljrSlbEXQUeqtq7kNGxkFXHU6lSkFk4kIpgxWZdtALnePZ2G6UAJPp4Vh
 8j+K1kD+8qN4pHfrUgnjr/FfXh+dZr0SC23k7clhm/9WLMNl8zclG4CswUVk081L98j+ozFl/Fh
 dhDyNNDghYmX4PiTNfw==
X-Proofpoint-ORIG-GUID: OTxerLnoLlLhDynmBtSztcedaJ0Jm9il
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 spamscore=0
 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

On 12/18/26 5:39 PM, Luca Weiss wrote:
> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
> function 2).
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
>  1 file changed, 10 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
> index 565752af2204..b846af3f5ec3 100644
> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>  			status = "disabled";
>  		};
>  
> +		pmk8350_clkdiv1: clock-controller@5e00 {
> +			compatible = "qcom,spmi-clkdiv";
> +			reg = <0x5e00>;
> +			#clock-cells = <1>;
> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
> +			clock-names = "xo";

I think we can skip the -names here in bindings

> +			qcom,num-clkdivs = <1>;

This should be a hardware fact (# of instances of this block)

Konrad
