Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305888;
	b=fdzI+Rvl0k0SVYw7baHcvz6WStCDEWwPwGzeI9F1edcebZwRLV9D7XEpkehmfgjFReST
	 suqrmm4cHP0YAW22otpXyH51V6WKy7/7k9QW5zhESRZsnRSCWNeVtsfYqeacTvT08nr2j
	 g5BwcVQ8gO3k/f8wVegkQTAhHh8KA1ftMwsHSY3U4T+w4flnZzVB52UeT2OU700D/05CV
	 B9f6GX9mW/ulRkM6FCf/Ur/KrgM87vJRYOB+v8BrBQUwUIPy5dM9f40IdlgbI+eacfFIg
	 VJxPamoWs2/x03DKlivzvSm6qPiwNtATRDh5AKCN6VgN/v0Yo2szM8IU2MzmYXyHriQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305888;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8K7AvuqcCxkCeDXPb8MGZR4zWu5W6zE4eb1oFF83oZU=;
	b=4UL0RFOeaP3C03IkqkwTIYFJK8KTI3gdNn5eeehly1jQwcgYgKO8rIJBn7JPvEp1TEQ5
	 J3g0IPKehVr3PxrwocGjcUrdjSMSA7O3gG5II70GzCWNSok3AtE+znkRFIDzmYyKh76+a
	 E3cSHwGgT6JKS6EqsQZo8qY4QaiWlZuvb4dUeYqjiSZ+4K7qBVPXGq6+oJJO7NeZbD5Pg
	 Zaz14DsQM8T+5qRlmGCBaRUpT9xlEfscrfj0LYFdXtkk/UvvTNCQ18yufPes3zhIMG2E0
	 yEZDQNlmXO27zJrnsA3SsreHlbkeEtivYVS472xp/vgT7SkohKdNaT4E/LSOnotJPZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TObB53hF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K22jfGtl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D43E606A32F
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 13:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D43E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TObB53hF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K22jfGtl
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DmTTJ3557481
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 13:51:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8K7AvuqcCxkCeDXPb8MGZR4zWu5W6zE4eb1oFF83oZU=; b=TObB53hFgU7g79x5
	d50n0+tYMVEaJhpST24cgPXFebkjgb1VLFk4Ncz+s6ufWIxALao0txhJRUhqhF7T
	d4tB/rkbl4O7lA8BJS3NK4c5oyZsASrUiAqPLVGy89Vx+9Gb2z7zO/KGFJWVeiDX
	AUxTQO/szwHQn1yw5ze8mYXWH98KSUIs38m3UsKfjqhOpf6pS3IJhLBARxzRHq+m
	VkhkUYujJlLUYc70nALd63ujjEJxl2JDI5hnVT8FNXc4Ztc47aN/nE+KR1CHFgfT
	BdYDRalTVzpxxckBHvUaCJSutxOGcbXhHHkaX6uADRCa8crfl4Kc6jZhkBNS2WHL
	XJJJZg==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g41rgg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 13:51:26 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2d1f86515so611027137.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 05:51:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796305886; x=1796910686; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8K7AvuqcCxkCeDXPb8MGZR4zWu5W6zE4eb1oFF83oZU=;
        b=K22jfGtlbTRwaY5wtb2UP9SlYB50au7vSbJeO5mVcbXtZMT516wc++u51ma1v4YrNn
         OzsrKNIBeYwWlqChdwGzCsucdSSiGaQByjqUy6i5hubLzVhmtggowSSmNZbfOH4YLImh
         NmpSJDAoLmw1Dk0MOHi1Mbo9kJ3gOu3xqAnY5ddrlUGazQrpZfMRBinA/n9UziGbqf68
         UCxFD6vs0ddh14ekd3HLhH65q79ig2NpPPJapUpHd6+JBikvSZ9MgZG0pTgWUa8ivbDU
         FTeO8/xWWPmmyt4Q/PoaXybeppIyX/5mIjhCsZP/HjRkXLfslpDZFO9t0S7Ny+ZzUgtq
         n9YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305886; x=1796910686;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8K7AvuqcCxkCeDXPb8MGZR4zWu5W6zE4eb1oFF83oZU=;
        b=ISgZdcaqEF0/72sH4/vbVnYsv3jKTC9BGJzt5Z3F1IrEobHzv9W2J7+uToyqmGtarZ
         z8edvbZP6GMvV6L5WNa4qgcBFinsQAue0wbsTalkJraoGhIgjd9Xg+Zc2Vz1wyzKGTsc
         zgIeBDkz1QU/Hkvm9yiy4iguhUftw7pM3eIjmmRwCvaq4L25PgMNZ5WfROMSzpoIPezB
         duIF2ovfOUu6a6zgHQs3gf1s+vd8kTexQxJnP6lJ2nJGq2QZrG7ItFghg2jjV0pua48I
         HJyfR3CPxDFyadyXzPF9QQVhRpo85BVdGXLmqQM2u6MKbVId19IC+6BSLIMLhqcTNFZk
         sHzg==
X-Forwarded-Encrypted: i=1; AL+hErE/wxVK7mlraWXrcT0FFzTKCXaenXmx86h5m2jkzG82KgEWdHg/tsIohbOQ9VpWkylqP7/74dsoVZnv@vger.kernel.org
X-Gm-Message-State: APuU4Z/4SrpUss4Id99UGnI7RfMJXeykDbHsGL4taiy7k84v7qqz/EYn
	U958Gf/C4VdtsyfYhJFI9zRjhsQ2wn2D10g6stommyivU2F5bqbxy4/55GKWXlsD+GUjMilcQ4x
	OnFu6Fa2tbVC7c2bBb6J8B10Anr5JfBDU+pWh6AnfFj95lY+jc78W9UxFgKrA302g
X-Gm-Gg: AZFdTZdtz86OjQoUq+56Q4LtKUR30hUOnVU0hzOlMxtKInwORnxSDLiDf3s1sDP3Wt8
	hKle795N71xeK4xTg/FG4qnVROi1nOPum/imqo1dAsfZj9ptWK8mVLMlScQpiq3r11jhiOYkoNx
	M674ETpdCEalfvTHIAVMS2sgNRmJkh1niRU/R9ccplgkuTQqoAEc/ip3gpvR5OVwxWts3+iuS0E
	+7oeW9ATO2MgWx1Ncqiq5nbkVb112nc4Uo0vIuxAdYywEN8Rc5BQ74tZpgwAVqNfV7hYlWh5z9u
	jlQFbRsJI9M3Gjb+XDUkrdPMoxz6kMk1sbl4VmO8gp7cIh9G/0XuMeRAvzG/LdZ1P5Jyq3DF577
	PLSW1esFRhkceIcuJ1DZSKOiZMV6md8+M+7Kwbk77+zStrPsFD7q4jklkkMyI+LkidD1+xQ==
X-Received: by 2002:a05:6102:30d3:10b0:7cc:174b:f7ca with SMTP id ada2fe7eead31-7dad8af9edcmr1006906137.0.1796305885511;
        Thu, 03 Dec 2026 05:51:25 -0800 (PST)
X-Received: by 2002:a05:6102:30d3:10b0:7cc:174b:f7ca with SMTP id ada2fe7eead31-7dad8af9edcmr1006861137.0.1796305884934;
        Thu, 03 Dec 2026 05:51:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e35641sm17415239a12.1.2026.12.03.05.51.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:51:24 -0800 (PST)
Message-ID: <0ba83394-30f2-4b1c-b13c-725b7ff3a4ac@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:51:20 +0100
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
Subject: Re: [PATCH 4/6] arm64: dts: qcom: Add sm6115-motorola-common
To: Val Packett <val@packett.cool>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
        Michael McAllister <me@michaelmcallister.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org, ~postmarketos/upstreaming@lists.sr.ht,
        linux-kernel@vger.kernel.org
References: <20261109221453.658316-1-val@packett.cool>
 <20261109221453.658316-5-val@packett.cool>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261109221453.658316-5-val@packett.cool>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b1173de cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=_tmC5YKXEwceYwCrx_gA:9 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX/aTquZolcoXO
 AFB4dQXH8fHekKpi/B5vT0vYHMolAVsPo3Sw6vH730XgojhBr58zb4kLMiPotmIlSY/OBpDBfaq
 xk1EeBk6JET1qBIytslHJynvyV8k4Lq96Zqnn2C3l/ILxRL3J/VNNzyqUVQ+/AxTwY/4raIKs0h
 aKcU2UHgPpNTjT5YzQW6P1OxEBSCeXZunXghZFZjpVWnzL8Z12R3AEFQRDsKlNidUXhb+nxaoDr
 gQAqxES7hb7K3JgzdW1xaEDYhtlds4kKQFPGDryGtq2F1gNjez+FpdI3OTh5mjIZ4UkdwOqCrXm
 cc3p1bPfMl/o4wYR+hpHDbGZla45Cd+WJvUTniZA+gx9kPOFJgOsr7N825rNpwwAgmtBwqkRTs+
 BIkVfdRHTXXTf3vopfPmsAVRIbB6E8UHzcdpV/FQfAiQZGpCYxHyxCjFDFuIqoW0d02t8rgiC8Z
 Ldx5fvixtBciu48nO7Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfXwLwBlZwMm6sa
 ZS3kGpUhit77MGLJ90Xhcstv9Tb7wtZ2qMhm51jngVhxic+DPD4+yBD7BW5QEWtNGzKVGl2MZ1c
 wmLRj+/jfTCBZzOnW4eD746w6k+VY1M=
X-Proofpoint-GUID: okZOpXEwBxvO2LxfVdKSkrdMIckUJeJr
X-Proofpoint-ORIG-GUID: okZOpXEwBxvO2LxfVdKSkrdMIckUJeJr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030054

On 11/9/26 11:14 PM, Val Packett wrote:
> Add the shared dtsi for sm6115/sm4250-based Motorola smartphones,
> with support for:
> 
> * Simple framebuffer from bootloader
> * Power, volume, and assistant buttons (PMI632)
> * Charging LED, haptics/vibrator (PMI632)
> * USB Type-C with dual-role USB 2.0 (PMI632)
> * eMMC onboard storage and microSD card slot
> * Wi-Fi, Bluetooth (WCN3990)
> 
> Signed-off-by: Val Packett <val@packett.cool>
> ---

[...]

> +	chosen {
> +		#address-cells = <2>;
> +		#size-cells = <2>;
> +		ranges;
> +
> +		framebuffer0: framebuffer@5c000000 {
> +			compatible = "simple-framebuffer";
> +			memory-region = <&cont_splash_memory>;
> +			width = <720>;
> +			height = <1600>;
> +			stride = <(720 * 4)>;
> +			format = "a8r8g8b8";
> +
> +			clocks = <&gcc GCC_DISP_AHB_CLK>,
> +				 <&gcc GCC_DISP_HF_AXI_CLK>;
> +			vddio-supply = <&vreg_l9a>;

Please build-test the patches!

[...]

> +&pmi632_vbus {
> +	regulator-min-microamp = <500000>;
> +	regulator-max-microamp = <1000000>;
> +	status = "okay";

Let's keep a \n before status, uniformly

[...]

> +&sdc2_state_off {
> +	cd-pins {
> +		pins = "gpio88";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		bias-disable;
> +	};
> +};
> +
> +&sdc2_state_on {
> +	cd-pins {
> +		pins = "gpio88";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		/* This is odd, but it only works with pull *up* and ACTIVE_HIGH */
> +		bias-pull-up;

Have you tried pull-down?

[...]

> +&uart3 {
> +	status = "okay";
> +
> +	interrupts-extended = <&intc GIC_SPI 330 IRQ_TYPE_LEVEL_HIGH>,
> +				<&tlmm 11 IRQ_TYPE_EDGE_FALLING>;

Please align the '<'s

[...]

> +&usb {
> +	status = "okay";

status last, please

Konrad
