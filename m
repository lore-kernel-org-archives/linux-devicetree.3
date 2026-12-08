Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730128;
	b=JYIbIutP1Jnc6gkxo3KJXeU9ECfUVe8J6ejcIGFwD/Qa+r8esjRMWFlPyagfoiPDRibF
	 YT9vqYtco0DRUVigkFSWGtaotVQrO+HRXqqYdGS3byiZ9TPmgk0dDBinjcIb/F88uUYOh
	 nIw1FxQaVJGXpiFZ4xFSBLsPSyXAnJ5UwYuN9XUteGgykMZK0CtmigFnyp0uoM+7O8RyY
	 ARv9GHyrrSZbcPk3CcGGvcZ/GdpXDHryPdg75M/mEUyS+sGfZKWIcT28KSwNy7aoJGxl4
	 GcnowY+tUXzqNlueYwOcEfN+UZWwrwcnRZydNgpdoFHa6eCAQHuUAROA3KIUbQ3kJfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730128;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0UDF8nLPqi2cM/0kfMxDpm5ywLJuAZl07QbKGMCrAJY=;
	b=dVU9bxWzG9RuY12R1XkP36W89T0z23cwV98YML0tmGDyvxDLUrOEBX7GU050ZVCAopVv
	 9Ekmji1Uzqs0nsv7iQUEsljwMVYb0478ixaSyCjifEPoSb+9oobrMcEbCeTYxKMZ6kppl
	 F2T/ajZ19DP0NsZLmXtKSjmBDQnoBK7LBcmmzVjdUi8mxAJc9MpFFLcyjnQWAO2AxryI7
	 8cz/rUzncPR3o574sDySGIDWnMcHBBXw1u0piD23fvIFj4n/SFb8GtQQWntYHHvW5Mv3F
	 fXbqylPlp4PTRS327njj18Ac5B2PBPlc70j3GzQeuSPSn13GLXNGilI6y/u5C8iCkMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l64uBdfY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cm3i8Pfe;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A966606A330
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 11:42:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A966606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l64uBdfY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cm3i8Pfe
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8BQQ9g2056017
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 11:42:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0UDF8nLPqi2cM/0kfMxDpm5ywLJuAZl07QbKGMCrAJY=; b=l64uBdfYU2KUUQOR
	kp5zmhmROX/fXYCgmqnmQV7cadaI36Djyq1LQZ+QzGAOxeLeq9IakoZOYRFcxu+j
	QiKdkcGZFlqizVBN5e2449JPSVGFgFdC9SLe30Xe7oR1eu+ouJwtcilKqeYpXXyX
	n6gfT/znOEnoRA4xmljqUidX+u5cJgiziMByNN9SP5FD3JepWInL7jbuxBFZe4gs
	aV6+nSC+bVa8EOJE9PIE+KnJHA/RzsXikPLDu5gptIgWnvdBvjg0lB0Hqp1xQzTD
	gW4S6/K/HRctRHgQNfpgfqDGUId/nNlNe1lEXuxvRF6Z+IKPYO8sAn90ZPfgYsYD
	yiLQWQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jebea9dc1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 11:42:06 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e18bcbd9d7so1741381b3a.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 03:42:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796730126; x=1797334926; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0UDF8nLPqi2cM/0kfMxDpm5ywLJuAZl07QbKGMCrAJY=;
        b=cm3i8Pfe/D8SdYwuIB+afYa7dG0UV+/qdXHvV1pCPwuStW9QYnbk0TtAjqwjpLOXz7
         d5L62bFDvNSu07yvZhxYZHApdoTVHP9LZLgWiCe6e5Q54sAQTwn5iUluaJ5p0MZfcLQV
         +3YrXBuDliK0WLk5KwoWOSC9RGMPUVnehrLQQCLe9MnGs5bCGUDEjXurdc2DDJzNvhWk
         k4ws+5d9nFc+rrqkNZUchD6nMnbEP1EsOg7TH2AlaT5ZkEomhS1zVYYA7ZXerptb94TR
         MlKWF0lE0ziVjBwSde3gK3yg4IbgaSK+hAGYWyRNkjLyURlRN9oqKREQgbZ+01MnO1bi
         I/lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730126; x=1797334926;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0UDF8nLPqi2cM/0kfMxDpm5ywLJuAZl07QbKGMCrAJY=;
        b=ZWOn8LdJpycRwAF01A0DMYIh7TLZz2ekFEKkWnmdBDVtjpMU9TsgKoPF6+59wBX7I/
         bQHn54ac+WOb2c9200CF+f5l6PR3y4L6AtqZtI0iRmhiRLWid8OKxSk5gEzi0Mg9n821
         /0J+DT8CXDJGtqlTE69LZ8L9tUGSFULDpuk4NJXOcpPGomg7b/Ub6AldSJQkaFHzNVkB
         ds+z/8cP8X6ImfRl4/sV120fGf2+1wyjAidzl2pqab60lusNeDtrSRCsIItPI+rzPExB
         kVgmMlhAOsT8SGMHZdmm0raCLAgPU8lIjDnifiIZj8qEbyYDirB8t0XLyj7szYiF1//N
         OKWw==
X-Forwarded-Encrypted: i=1; AL+hErH+r5Bj/TNCfkuVbmhyGjD3UpmclD41V9oGujxDAkuVlTwSk0O4wShdicHEo2Rzyz8KjunO3NaEk/DF@vger.kernel.org
X-Gm-Message-State: AB4q+uHXofwUnbLuopLXtb9CsAozOrj6qQB6SBOaoL4hCoLGNKNnXxjU
	/HHASR3/IPBVs7G4WYjfgm1GY80NIJRId4ppo/zD1fCouuxLj2GTWHIfXNvctdNMiziG4qvZba9
	J0yHzixT1KU8b4q1fP4fZKGnOocRKM4lzzGlrayOaZGCvsr/xQiVNfDHwXyzMhvzx
X-Gm-Gg: AZFdTZd/NGxlPHFtdDDy4kE53wYo+yMAmAsvn8lV/QqJBgL57/r093ioxWPJuv76pOD
	bV9syq/tNWmfotXMFvMzPmsXXNdjPddYkijSo/odrEIJTjauwnAIjRjDpPQRjelL1k6EpwKXctu
	FeLQQSgseuUpX9aVu+wHAiiOY0SV8TNqr5a/K4OKJQHj6xbliv8HrWKMEFHRIQrg8r7ssByllEA
	3QkOdGeTfSNib0y7vKNSyQsPieZ8QLrV6APhJOiLzFcPWBpQ2BV26/3GcA05L/BXHfXVuJ9PSta
	wCN4JoI9vxn5ijcUy1fHAg4CGXZNp5Oxc96Et13Fix7B0FsuvEnueCS+WL8cZcZuu9p890aHDzo
	gSgOvHlPXvucMOKrz8UXVYaMk1BkoIQV9CD7y1YqRQJr1OgX4Ch2On3bb9zAifXXckweFfC1Yhn
	A=
X-Received: by 2002:a17:90b:1843:b0:3b3:bb55:d9c with SMTP id 98e67ed59e1d1-3b5e054cad6mr12227941a91.2.1796730125786;
        Tue, 08 Dec 2026 03:42:05 -0800 (PST)
X-Received: by 2002:a17:90b:1843:b0:3b3:bb55:d9c with SMTP id 98e67ed59e1d1-3b5e054cad6mr12227924a91.2.1796730125267;
        Tue, 08 Dec 2026 03:42:05 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f846e2fsm1820677a91.3.2026.12.08.03.42.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 03:42:04 -0800 (PST)
Message-ID: <525936a3-60c2-4dc0-acfb-3edfc7820eff@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 17:12:00 +0530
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
Subject: Re: [PATCH v4 05/10] arm64: dts: qcom: hamoa-iot-evk: Add camera 3.3V
 regulator and CAM1 pinctrl
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-5-dd77cb623734@oss.qualcomm.com>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-5-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzOSBTYWx0ZWRfX3j62Oibb+IOg
 TBvhs19g+qV1lzJw+95+3IWkb0IAkt54u/avuoSPfYcdXYgWUaWgmeb62SMP/s9nX+tx6WSOge3
 rLW5R+8LWIjVrSWsysoibB1V2KNeWg+eChYFHpuHLg7wVSjUYHldatHDGRYLmYsAquYwXOGLH0z
 02g66WNBUgxcEeq7me7mBvCfTNMrLnXWVM2Lh4vVXzb9XnnOZ/KSS03S61x7LYxwdRryxIiMVm0
 UYYEwYoyCqYy8pe2AQ2+Qe4msPPcL7qvfX9PBFm+wTpXgLrbM4Ut2ZUdBdRflxPezBYSToJBYvi
 32vFHB6P3hjg02bPCeZkfsY9t1cgIB+49Whv5ng+T8X17EQ2TbXnWaJCYsOTONw3BwYOdJvWybJ
 rYgiEOwOa3YTV3uGm+un4PLAg4FFRmnBsVcArPLhlXmsgnAiMtZ3zS6opYXfRMvqPvFIIT1765y
 /kqMLJe+YM5RDfg+w/g==
X-Authority-Analysis: v=2.4 cv=UePE26SN c=1 sm=1 tr=0 ts=6b17ed0e cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=cLPPZ3JT43K8JVzKFdkA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzOSBTYWx0ZWRfX8A6DHFu7bm4u
 po5DOg/2lxgQJ8A5M+jiUbQJ+GZ7OTsyLLJxOVqdNvb7szj4Ca0Fp9kBjQ7GV0FONHBIHYcEdgM
 EuHE3QcdSnPq4CGF7iV6V/uB9NPj2q4=
X-Proofpoint-ORIG-GUID: 9eDo66Kg2PrX792_vs9iIzUP86iD2BIZ
X-Proofpoint-GUID: 9eDo66Kg2PrX792_vs9iIzUP86iD2BIZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 priorityscore=1501 phishscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080039



On 08-12-2026 15:53, Wenmeng Liu wrote:
> The Hamoa IoT EVK provides a 3.3V supply for the CAM1 connector, switched
> by TLMM GPIO19. Describe it as a fixed regulator together with its enable
> pin state, and add the CAM1 reset pin state, so that camera module
> overlays can reference them.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts | 29 +++++++++++++++++++++++++++++
>  1 file changed, 29 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts b/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
> index 561d16b64213e180a375b1f73a7590a827f60909..86f1f86d633b5d9aba1e0638694c0fd8a88ae50d 100644
> --- a/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
> +++ b/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
> @@ -221,6 +221,21 @@ pmic_glink_ss2_con_sbu_in: endpoint {
>  		};
>  	};
>  
> +	vreg_cam1_3p3: regulator-cam1-3p3 {
> +		compatible = "regulator-fixed";
> +
> +		regulator-name = "VREG_CAM1_3P3";
> +		regulator-min-microvolt = <3300000>;
> +		regulator-max-microvolt = <3300000>;
> +		startup-delay-us = <1000>;
> +
> +		gpio = <&tlmm 19 GPIO_ACTIVE_HIGH>;
> +		enable-active-high;
> +
> +		pinctrl-0 = <&cam1_reg_en>;
> +		pinctrl-names = "default";
> +	};
> +
>  	vreg_nvme: regulator-nvme {
>  		compatible = "regulator-fixed";
>  
> @@ -1251,6 +1266,20 @@ right_tweeter: speaker@0,1 {
>  };
>  
>  &tlmm {
> +	cam_reset1_default: cam-reset1-default-state {
> +		pins = "gpio110";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		bias-disable;
> +	};
> +
> +	cam1_reg_en: cam1-reg-en-state {
> +		pins = "gpio19";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		bias-disable;
> +	};
> +

Can we keep the entries sorted by the pin idx?

Rest looks good.
>  	ec_int_n_default: ec-int-n-state {
>  		pins = "gpio66";
>  		function = "gpio";
> 


-- 
Regards,
Nihal Kumar Gupta

