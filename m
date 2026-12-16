Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438672;
	b=SPP/nQYo/LySBnkRmZ4DTI+iDPhZQySEhX6y9OthvKV4gzv/SxvsDclkwM7XHcpk0H2y
	 gGhNXCF7P9LH00DxlBEBft5gxFyxyEqKoP3lVkZZpo4ARvhy7p9bJ9MsjLSkS6Mi78W6J
	 Wwq+9h6QdrROA8jEIpY4v8i/eRqZm7+R5jRSMu0/hg1Zau6jAqCDHh0S5HQdMBlSkJhCV
	 dpGebvylUkfLmpx/zLqo0RgIvG0tk8DTZRSV5GXUUcITeLBSOZ1GxLsLF89VRsuu+j4lv
	 A4d0TVRdA+lP+Z6LW28hFoMBjhRQIRHi7OB2Mv/xn8I/XHY6WNZmxlwNukRJIi1s46g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438672;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HHVsIj0RuOxwXETWW41IJcBf/CmGBVbThWHIQXVA+GM=;
	b=f5ctSzHIgdA5UKQff3zFQA1BP7CAGwQGj03Pexd0xi+y45ydpHMLKnz9MEPmcHAt36No
	 qIOPTs22uU7/AKGV3qS3hshjqk/URICcyMiRev7rHTut3y4UuGV/f4+7nXvUDLc7ecxWu
	 N4O0Kmqj2om4xBWGsjoyVFzzGu8e+QPJ8RK2kZHjUeVTDl2VRY1v2CwAZWK5n8WXzhDHp
	 q6zG9lG9ka381VhOyeGBfucj/lUDSqciz2WKqUdHRsUIWHU8CNpmgUudCqTnFCTutICeq
	 UWejBl0r+SaPfpLEtZas3JUuXp9a5y1gUezEMm7lWsd5pv+zXYtKJToIgqJBzHclVgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TsEGKovY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LSA3BNOa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ACB6606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ACB6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TsEGKovY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LSA3BNOa
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpI2P2594318
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:31:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HHVsIj0RuOxwXETWW41IJcBf/CmGBVbThWHIQXVA+GM=; b=TsEGKovY9/Xm6m1A
	i2JiOISWewXTveW2GcAdE6t9Ibk6BiULAbk0ja2FycKJZyr16NUcukwqnsnzXeCu
	e6hSqZ92jSI6euhveeKRaXS7oNq01QajEwoFmDEgHIZ1Hp9hCw4UDq18vgoSO9JY
	ajGF398wU0gyqGRYjaiQX615ZVCiAcdqAVWR+t3xF6sbX5dBn0Y9J+3kgRJVoWhJ
	X8OGq+cMyvvlTf96CnWc9dy8zdI5n2TxprX3Ls7fcehvx6URPX1ZeIcLl9H0VkVu
	vu3fwYt1RSweeFbaCVvq6a+YivbGN0d2CM+EJb6nlu5q0pZvCkbgcgI/Nnuoy9pf
	mehVpQ==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjkd2j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:31:10 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f01662579cso158885e0c.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:31:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797438670; x=1798043470; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HHVsIj0RuOxwXETWW41IJcBf/CmGBVbThWHIQXVA+GM=;
        b=LSA3BNOaPpGNbY4ej5Dh2aSxNu6UO2LWAE4ZDZqPcdFH23bblbFW838+cbP4WLMkt5
         dfcBD+0u8LC9BftTn6Vi56TXE6EM+8ZAlGZGAbTU1RxEypClRcibYjYPi0fy8q0I9SsP
         FWYo+u7K8AAkqvfQQfVPy9eKRok7iWtjnX6XZhB9bzclxttdDzRVOE0QdRbHSMoMZmeI
         YQx6bXLzdW1uRray8hEPP9eOV/hbS4sVkrwDFF0m4p1cTW7LG0Ipl1MuMIBVzkhh0P4F
         yG5Dll9EaWSONlZo3D/ydHMiOvQDvkTca2M833MuKKr4rZTVbtsJc8Zj4i8NAFQ7RUhu
         /OSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438670; x=1798043470;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HHVsIj0RuOxwXETWW41IJcBf/CmGBVbThWHIQXVA+GM=;
        b=Sn2mI6DrHgw8wjaZjjJ5aAoTKx/wMamLSBEzLuw6BZ0TO+w8quZPp+5zy1feXY7DDp
         mBwOE6ZL5UDJXX/aeKw50miGz1iRPbIdcT/H2NG7Ax8spLRxZyjScIxdbn+lQtK6hwug
         2IWn1DOer5MjrggMRDPYIbOrVOkcRPTdM+RjPVqiw0Enzjzr7PGsvQoKRTbCQi83XYKb
         mYgTjUUxok055BkNv8yTyZZdOXHkvxd1noah5OBNjeZ4txMFn/6RAqicvAbfyTfhHvOE
         To55LtNWc36vZix2DdYXE4Jo6xWaotr8ar2cAe6Ulxx/nPNN/b0ntIFKf5o/mHIE2+4Y
         ZP2w==
X-Forwarded-Encrypted: i=1; AL+hErGn+u27xDttSzdz05gYPVXClvcQmuEMqQ+nHK/IUQr6Hj0wRph641YekekSwTHegfD6jWv77tq3xT3I@vger.kernel.org
X-Gm-Message-State: AB4q+uF7x+XwaAL5hNrcTOiz8iVxcgD+2U72LyZQuO/fb31p41J4spy9
	oT4CgSvX92Y9sFNM23eHfN6spBirp3JT7gBILqdewmQr+0iSyk+lm6bmtNJE4c87LSB1EUplzza
	rPYUg17/CDoUuw14G8Vl29MmOeKnu5rGqMiJiWCxOIx9k0yGzx4h1llKGr0LBTpND
X-Gm-Gg: AZFdTZePEFKnw8shJ/nY9pQ7NmFWX54FPtwzxFeRn+qZE/kUUgyZ4ZM91vmr6pm9ZkR
	gjHkKdFAIldQXBXfJZc5BkfrHcrFTgmjMeM+p2skB0p+pdC822gqh1Q2XCUnxhKYlHxfUUULwFp
	4NhjjwHe9PI5osxq/H0iYpvGlhojqEl2+Eq3EuJtP15nv9L5Q26Klv8eNYJ8cnEhfeFpjbcVs3H
	AIgFd7XaPamqgF0HfiBwDW5XDsxjxVoCNZ1u0Y4hmj5yTTioN1knB2dwKxZLwOtQiAtl3jiWTqb
	GN+qXmZ2PoPnlAVLwgIo5mjOo94TUMPJbFlggcS8Cv8R+CiHbp6fx3ek/2T149AHt2H3moKY2N/
	56FT8vfNgkrw0AjzWYpF/Oboj0Uh17QGvtqzGNTwiEkohRtjSygMTfIF9KR3m1VYmShatyCBd4I
	+Zisfosw==
X-Received: by 2002:ac5:cdb2:0:b0:5f0:3528:df2 with SMTP id 71dfb90a1353d-5f1ab6c0712mr1815229e0c.5.1797438669668;
        Wed, 16 Dec 2026 08:31:09 -0800 (PST)
X-Received: by 2002:ac5:cdb2:0:b0:5f0:3528:df2 with SMTP id 71dfb90a1353d-5f1ab6c0712mr1815190e0c.5.1797438669135;
        Wed, 16 Dec 2026 08:31:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e901f1sm95425766b.19.2026.12.16.08.31.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 08:31:08 -0800 (PST)
Message-ID: <1501f285-5ac7-4c6e-82b6-29e6e14a7d42@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:31:06 +0100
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
Subject: Re: [PATCH v3 2/2] arm64: dts: qcom: add ASUS Vivobook S16 S3607QA
 (X1P42100)
To: "Ingo A. Kubbilun" <ingo.kubbilun@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261205224621.950012-1-ingo.kubbilun@gmail.com>
 <20261205224621.950012-3-ingo.kubbilun@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205224621.950012-3-ingo.kubbilun@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: jGUJs_cjColPcK5WBH4cOlw1SgmJmllB
X-Proofpoint-ORIG-GUID: jGUJs_cjColPcK5WBH4cOlw1SgmJmllB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX5jUV+bGmnNkF
 6u4S2eH2laFkFhzgBQ/wErOiMstuYM0aiETDGlfFdMHiAsmBi+zgJWeNntX2YysWWYy5lDw70Ry
 BKGUcmdjnbSMEGQvPJPPvbzdJJyYoCI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX7K0a3BRlak8f
 rL0f0SQCZ/OFmZVlmIvIA682sop4hPCIk8c7dYiuUe+QtbQ7LyuH666yRG0ZfZ7YdFcDZJhDWQR
 qDMA0IdsjdsSB1TRaKAW3ZR1kulZMLGVXsAYBknBjpqRRWNAT94a5tRlEVvezLxURPCFyc9IVXL
 FHi0mwAQqU1fVggZtOoqgvoVPbu/9qxSv15cc3pj4A95GsEZRXy5Z8cLYP9GQOA4/EYz/RTfkRA
 j9FItrBn0+tmJOsA7IZp13lRgBowyvYQ0ZXly+fFtYmhKkCtdSyOXvzJzwxnPsVahe3d1KWyMOn
 lA0i9/NiJmKQC7mD6O3iumDEAxqNRwkkWLi8FUEL0XRwLrO3neFlJ6E5NgjfDSPjinY1v5zWNnz
 bf8shslJIs0OTvv03Nd7+sidxnJfjs+qpWTqncRnkd1PBlT/SSCYv//P+hQ8FOVGKrthuQRzCnA
 aSlAltGOAnP5G2TQ0zQ==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b22bcce cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=eEmxqzp-_tUZlMh8pKAA:9 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160065

On 12/5/26 11:45 PM, Ingo A. Kubbilun wrote:
> Add the device tree for the ASUS Vivobook S 16 S3607QA, a 16" laptop
> based on the Snapdragon X X1-26-100 (X1P42100, Purwa): BOE eDP panel
> with PMIC PWM backlight, Adreno X1-45, WCN6855 NFA765 Wi-Fi/BT,
> 2x WSA8845 speakers and a WCD9385 headset codec, NVMe, USB-A, USB-C
> and HDMI. Also add the EL2 variant.

[...]


> +	sound {
> +		compatible = "qcom,x1e80100-sndcard";
> +		model = "X1P42100-ASUS-Vivobook-S16";
> +		audio-routing = "SpkrLeft IN", "WSA WSA_SPK1 OUT",
> +				"SpkrRight IN", "WSA WSA_SPK2 OUT",
> +				"IN1_HPHL", "HPHL_OUT",
> +				"IN2_HPHR", "HPHR_OUT",
> +				"AMIC2", "MIC BIAS2",
> +				"VA DMIC0", "MIC BIAS1",
> +				"VA DMIC1", "MIC BIAS1",
> +				"VA DMIC0", "VA MIC BIAS1",
> +				"VA DMIC1", "VA MIC BIAS1",

see

Fixes: b49e37de8e70 ("arm64: dts: qcom: x1e80100-crd: Drop duplicate DMIC supplies")

[...]


> +&cpu0_0_btm_thermal {
> +	polling-delay-passive = <250>;
> +
> +	trips {
> +		cpu0_0_btm_alert: cpu-alert {
> +			temperature = <90000>;
> +			hysteresis = <2000>;
> +			type = "passive";
> +		};
> +	};
> +
> +	cooling-maps {
> +		map0 {
> +			trip = <&cpu0_0_btm_alert>;
> +			cooling-device = <&cpu0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> +						 <&cpu1 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> +						 <&cpu2 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> +						 <&cpu3 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;

All the '<'s should be aligned. But as sashiko suggests, you could
drop this and instead wire up a skin temperature sensor
(thermistor read out via a PMIC ADC)

[...]

> +&i2c3 {
> +	clock-frequency = <400000>;
> +	status = "okay";

Keep a \n before 'status' please, file-wide

Konrad
