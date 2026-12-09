Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825429;
	b=0sEsL0/LGKZsfRtXp8SykcZJzUvUtFGrxKtA+hoUi+3Dfw51suIZrcNz6d2msjnFwi7N
	 pyq3pP6Seywg5Gd9H1fEzM551REy7KFeXHe/UUI3XDz6RTBDete8+kUlat0AF2AZuKuOW
	 NJk41oTUiDL1Zzn8MYR0UAxTz4QSfih5X1J6RkDB2N/PFT/WfXOhnGGi/PpLfmHnhj8ds
	 h4zXfTgg0ZLe+UDFEdNDFzy92ds5ehwjTTwdS1DvqyJb3XZiKGjjDCQNwv68ypiwKALqv
	 /gzsvDPt6gHHF+DL0OTBkgw058VW0z1L0KQnX8smI78Tpyn06hhblT4YNxciLiTG8gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825429;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nBUmnIlgyzU+yPIXs+AWuE2oFImy+c4rJBr3ZaUYEpw=;
	b=llSSiuaXnXgI02EakGuHMLvzmJw/I1pK2R9fD9Cj/X/BNPo0V6Tqki9gxMb24M58aJTB
	 b939ojIBlm/EsIbgPMGT0z5H4wl3IbMM3h5XPhXUNxFiGZ9FF5EY2UG6RqG7JsPsz3nl3
	 0jbp1pJ9SBEqj37LSTGasOeSd4vudi1YgFvGBHPLaAXZtkiLimQPfElo6F7SYqoPR026D
	 vxT7AazaYhf3piUzvwZ1e6QX/GqRhWpBGnvxr23WyNlSJ2XYM4NF1vtT5/hgqyex4dFJT
	 lq78ZQZzCH2DP1N2zqkb3EeCaz0JvJNpuJUwVhiKLlFpzpg0i4Bcg32nZQ5KcuFZ1ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FxOOfpgQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bbe5VBdY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC3BE606A32D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:10:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC3BE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FxOOfpgQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bbe5VBdY
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASk872234392
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 14:10:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nBUmnIlgyzU+yPIXs+AWuE2oFImy+c4rJBr3ZaUYEpw=; b=FxOOfpgQ/2rdBc9N
	Y6uv4RUULiCGGJlZQi4uYY4TTsqwF4cTAqgwTvnFsrvBs+C90HhPNlJycxQT6h6R
	eZrfcJdK9gMdYoE9DGDP8Jtw0B1gp9WJpPSnxC5P/8G3jfhZRX7RbzAI2KOgR3im
	RepExwXMbjIzzLmzKCvXVkhqkVyDnbKo+2xkhOlsM9Ee/sOaVrKmYy18mRM1lEZI
	B21hzN1bIzLIF9f2B51noj52RYx56FCDwLNB9qJJ/TGyfdvoypB0x04Cfs5Qgek2
	mudc3naN52TzsmbX8G2rpf6PHXFaApwNfvgP6DaxrTGmzuvglLd27f2dwRZ3ULfm
	4cTuDg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcjmyn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 14:10:27 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-77f133855b9so43253137.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 06:10:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796825427; x=1797430227; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nBUmnIlgyzU+yPIXs+AWuE2oFImy+c4rJBr3ZaUYEpw=;
        b=Bbe5VBdYGRAQ+XSBAiSsN7gMtqBvhu5NfM96FAsOTWdiRcRlh8ndlhyuItoM8pTG/Z
         MuXeYmnW6vSfrsDdisJXBU5lHoMbO8z16lWwKcf99x6q9a/a2L37e0WQB4xIWtg/NLHk
         D07Izq5V9HotKYnAw2x826O574sthtTSSu4sLyff+0qFDz3BP163LxnCd40lVWrg8oQK
         B+8LSvwmDytrBsL+oEq4zhYRk0dOLIW8EnrB4Tb6xkNIy5XElkeetNrvCmRU0QkmLDYG
         J0avco7PYc4umj2WrB6Go3VQSz7+tsFneHZuQ7RRcMJyPYQ4UxaUCYzlQKOxBfnvr/sG
         y1Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825427; x=1797430227;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nBUmnIlgyzU+yPIXs+AWuE2oFImy+c4rJBr3ZaUYEpw=;
        b=d+zXFD7I7ixR3QkNLjT2q9WX3OkX6MOjks89vlp/qMyptupIqdUx82s9KZYhiJ9k0W
         nVkrXTR00OiTdRP6HQmouPlI9NM7wBlA6pjHAY+66/h3dxw30yB3TJoeOaHyIXXD690l
         xwLzv+xtU1eQqeof0QWkG54rSvI3XBxJ9X/CpkUj7nNBiRQR2LbZPoAsf0ODD8rsgrnF
         1hDyjsvG+hVmVRUi+B1pRDoGLD6DNJGDsqHg0RqusnfN+isilJqF5aEi5NJ0Dvb7VFGn
         WpWKZE8nNbVPGrDkaA4d3JHNpNM5ztDi531043b5ouBV3X+YD3Z44RIx/AIhKizytmlk
         yWWQ==
X-Forwarded-Encrypted: i=1; AL+hErEFFd619N0NJ6UD5HhhwxGY2QIWud5xOcLhDKOVWNK5dcXydw3kAjNL+2/K/dQ/cxvPUVRD9vuuq9YY@vger.kernel.org
X-Gm-Message-State: AB4q+uGhRoSO/XDJt/jAz2gDkNk8XK9QO+iNHXhpzuU9i3wEj8dK8Ut1
	iDVzEXdG+Qho3gOeP3uhWLLQL5+sNvOrKp7ECF214A0JgKi26+y2QaJHkBluzatcXQ5s2imuxsc
	uDiQhmcTi7IExf04St57YhDcEdYkaUzazK3u+/bKIjPFh395sgOx8BfNIRcWUUGJZ
X-Gm-Gg: AZFdTZd/SOaKGYUT1lx7JVXF7OYcvWZbfmXg7zPaLxCuuSBHwcdQl4YYJ5p7Q7ec6Vb
	V9JoCvhZWC2Yn50Bn19KkLrOdByaYl2p//+ICPCYK+UsuaNzo3s9gV3Pf2TBhVe76xaCaoRvxgV
	Q4EYoI5uLRmAZvE4v62sfzmXk8OdWETTFVXhODY21tA4LcXRRHnhRadmEI3jz4KGV5NNTs5wUXh
	Fhr5A37Qb+BYDiAslo5XOJ+0YbvKhMB3Q6tNTH3tFg04Lsa/U4fUamrYaZFosTT5ljwwuYuP7EN
	y8Jm8nG0JXckpkYlUCqYV6+cw7dbuMX1uYkWqua49QYSF6ynOr7zWRf4HgnjhBQ0YE8P99o5vA7
	k5iTWbDnT7Ecd8xygTIvWpW921qj02v9W1XfuRdHeBeB1rjjEceif+G8=
X-Received: by 2002:a05:6122:290e:b0:5f0:4bdf:8088 with SMTP id 71dfb90a1353d-5f0566112bbmr557301e0c.2.1796825426582;
        Wed, 09 Dec 2026 06:10:26 -0800 (PST)
X-Received: by 2002:a05:6122:290e:b0:5f0:4bdf:8088 with SMTP id 71dfb90a1353d-5f0566112bbmr557239e0c.2.1796825426052;
        Wed, 09 Dec 2026 06:10:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c11437sm83284066b.53.2026.12.09.06.10.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:10:25 -0800 (PST)
Message-ID: <401a7b81-8ac0-4be6-84d5-5011ef35cb16@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:10:22 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sm8350: Add Xiaomi MIX 4
To: alex.andries.aa@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261129-upstream-sm8350-xiaomi-odin-v1-v1-0-4711c4fec4bd@gmail.com>
 <20261129-upstream-sm8350-xiaomi-odin-v1-v1-2-4711c4fec4bd@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261129-upstream-sm8350-xiaomi-odin-v1-v1-2-4711c4fec4bd@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: WULFE7dP2GOkwcMdvnUtDcvVU9DRYSw9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfXw+CCBkoNm+Fm
 J9dMmUt13r5060q60mYLtsr3IC5noIeuflbMtNNuD/YVKpkth8woxyizV9Se0Al+qc2tOPfMKEU
 /+9XHIjwA2GwxLpOFlxePj4waQ/XZL4=
X-Proofpoint-GUID: WULFE7dP2GOkwcMdvnUtDcvVU9DRYSw9
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b196153 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=pGLkceISAAAA:8 a=PNHPhgqjvf9PDK3cpxEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX3HLXHIGplEtU
 P136tco7PWCCmfXDmd1sP9f597nO7ukgT5sAQJdbNd5i2su+rfgRzZSzYDyrVWf1uQnAoQ4Lev6
 rjMADEIORnpcYzasVztlK+3YbIxcWi0ruLW7nvE6wWRcrxGjP+M04efrmmKoworHhcmMGXxfwCx
 WwmrFRuiMcX3w5wNEeihMkhZq4rgIhjln51oz+GKItu5ygCCLJvqACES6mOnSwzICm1mMIuV7YR
 yJs8FBzC0WKvRHRz00l4h1uOhuYBCEDo8wuSq/yXTdcoctULt/LcbirmyyzQkPEOzxmbOUuZSqG
 BSWDtDMm0MlnuS+WM/ypHaKb4Fd9D3GwNmtdGCVLxm+kD2w85hXZlp7prwASAaIcqzHn1jJ0n1I
 Nf21PGhUoCWQ4sKm7M0UzIjm7A/SQA/PmW1bTY0r8X3Gs/GJcoeSZx2Hfb/g7537mfTETGdts3Y
 AmLoPEKb29S7R3THIeA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090053

On 11/29/26 8:17 PM, Alexandru Andrieș via B4 Relay wrote:
> From: Alexandru Andrieș <alex.andries.aa@gmail.com>
> 
> Add initial devicetree support for the Xiaomi MIX 4 (xiaomi,odin),
> a smartphone powered by the Qualcomm Snapdragon 888+ (SM8350) SoC.

[...]

> +&crypto {
> +	status = "disabled";
> +};
> +
> +&cryptobam {
> +	status = "disabled";
> +};

Hm?

[...]


> +&pcie0_port0 {
> +	reset-gpios = <&tlmm 94 GPIO_ACTIVE_LOW>;
> +	wake-gpios = <&tlmm 96 GPIO_ACTIVE_LOW>;
> +	aspm-no-l0s;

This smells really bad.. is it necessary?

[...]

> +&pm8350_thermal {
> +	cooling-maps {
> +		map0 {
> +			trip = <&pm8350_trip0>;
> +			cooling-device = <&cpu4 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> +					 <&cpu5 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> +					 <&cpu6 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> +					 <&cpu7 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> +					 <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;

This thermal trip comes from the temperature alarm, which is very
much not what you want to use for throttling - probably something
like a skin temperature sensor/thermistor instead

[...]

> +&rng {
> +	status = "disabled";

Any reason?


> +};
> +
> +&scm {
> +	/delete-property/ sram;
> +};

Likewise?


> +
> +&slpi {
> +	firmware-name = "qcom/sm8350/xiaomi/odin/slpi.mbn";
> +
> +	status = "okay";
> +};
> +
> +&soc {
> +	/*
> +	 * 0x14680000..0x146befff is TZ/HYP XPU-protected OCIMEM on Odin;
> +	 * only 0x146bf000..0x146bffff is HLOS IMEM.
> +	 */
> +	sram@14680000 {
> +		status = "disabled";
> +	};

Yeah that's expected, what's not expected is anything triggering that
at bootup

[...]

> +	wlan_en_state: wlan-en-state {
> +		pins = "gpio64";
> +		function = "gpio";
> +		drive-strength = <16>;
> +		output-low;

Drop output-low, the driver asserts it

[...]

> +&usb_1_dwc3 {
> +	dr_mode = "otg";

This is the default value

> +	usb-role-switch;

This belongs in the SoC DTSI

> +	maximum-speed = "high-speed";
> +	phys = <&usb_1_hsphy>;
> +	phy-names = "usb2-phy";

Is there no superspeed / dp altmode wired up in hw?

Konrad
