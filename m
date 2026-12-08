Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730294;
	b=gg4K/4MypOmqFXdrhUbKecpsFo9XMLnMItdV1WMSv/C8aq8ZVoJDTCvzhO9NLP2+66hl
	 4o9hTH95hAiOIw5MEEPHAtoT8EjAUrkHPg2HBIY0xL0eW/mXpkhsnAuJsm8mlpH93i1SD
	 wJYGQ2zc5Le9/M+xSuYGf62l/Av5AqsQPQV2eLubC9/Qnsx/T23FnA/iyIZVLcssPCosu
	 fG7WcTPPSFzFkLm4PydC+o8jNnumV+OhwdTbsm73gYG89EMh6efGln405wvFc45po+gtt
	 SX6EZawAeeD4R9Jdlofp3M5QLWw9YgWjMg0QivkQHKInTqOZUBTAt0c6pgPObKdc79Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730294;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Dk81+PARqw5tqE4Cke9oaoytKtmw9KTDSxpxchGGvXw=;
	b=yNnZBooFOyQe4hTH0ILDtR46AQVOnH3tMDC0lROpZT1H1qQsa5I/qSf0R/UB8XUvi6qp
	 gIxzx/+ss+N3YT2yoL2C9y8N9KcjpjMvPWEadhZS2ORu5ZtprRfy/YWc9QbTgh26daxQg
	 3Ky2vXcLzBCa2hKTMpeRi5gopIY0TeZffSID9rat/qtsAk05e4cG6thGB5wfxah5MrzQR
	 l/PFUpQfeDNO8k7M4klQMSl/cU7plIyBHa8VVprRwtemV0Rqblww1mnc0eutb6gXi114g
	 kLP7tCX/EBxfUPyFiweDVc2rY4WL7hNSDiuetTyG9iEzj8nVVeSERsY8H0rfGFHQbcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OBiZlQbr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bivz0Nqa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2195606A32F
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 11:44:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2195606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OBiZlQbr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bivz0Nqa
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8BQMCn3327619
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 11:44:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Dk81+PARqw5tqE4Cke9oaoytKtmw9KTDSxpxchGGvXw=; b=OBiZlQbrKfxTnh9X
	fLanH9BAQ9NVfDAngpyJVRYcZf5XQdK+zmNrWs46XkwMXODHfqH9EQkIdbabYIGo
	04r0yOumU7mbm6HJ6C3oPVMRrya78g/27PKflTRYbiHI1TdTjLpkpFwrbYhFYTxp
	q77aDOatwJaoAUj77ilYlkvYAdmX96XI64G9FmRQi6grthcDV3LliHbSeyeAkJq6
	Fm9BJSMqenLcv/zIux/bqhYIg6lXY6QXzgjkAWWqkJYJK5bRxOXSAHZUHgsVyoqG
	0S/bjNGKo+q6oLl+cWmktXyf6nArDJpw6m+IPwkdadWm4qe2tKsfGN2uLqjAe3be
	1KbN5Q==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3n8r9a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 11:44:52 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b45655b428so6180641a91.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 03:44:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796730292; x=1797335092; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dk81+PARqw5tqE4Cke9oaoytKtmw9KTDSxpxchGGvXw=;
        b=Bivz0Nqawr3j8B25CApt5KPryv5BWFv5O3mKjjr2PyCAm1cII4VQBgl8/KJZaKm3mq
         nvY8MDYRwz15i6fazax1KfyseLyaxjqnBCs2/nC1sXkWtQcbXeSVeYqJPyVKFRqxkKlU
         dmoNCXn3UbA+s989rbD0S/KcGvNotfCQliwRspLzg+tknJPZcfeJShlNH4x8005aI2Wz
         2BjaPuFL7jLO7k0uAkcMFZ9i9lxjeLekTuakuGXUQtOXaKZJpvag0SA9sHWgHfood9ud
         Y4ktxnBicOEEfxsB9bCyzOzWfj6G6Z8ozw7u23TTwm+wIpC2c0bHUSqpOk7gSaAOc4LU
         frWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730292; x=1797335092;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dk81+PARqw5tqE4Cke9oaoytKtmw9KTDSxpxchGGvXw=;
        b=vedcwoNPqUP7uFVqlsWxReun4uOS+4GTWrRuy14ohhKOBt11B3PkgWs1ZA4zQ2XUvw
         uY8ROUzvY/WmBWzAJSIge3CKDrb8hCKNDfg+toioHRxuj+vNRu7Vr7JAWzr38k4T6Gka
         6XG7C4upoYGUQdd+YlHPGOnhqzY7bPWYEEoKA5o9VkIAYIbXmx9HrJyfS14Nj4LYL+QR
         II7SefqiZCuWTGl+ToiI8xBFI8qDg5UbA52JrCQr7SzlKMN93juGWJW5J0Ictulr7zpo
         TUWPJTUK+X0NuuRBYq9ZhE8yl0A5OEZvlomvuXvon9UAlFWy3ctgbR+zviDkijcNTBBF
         Oy0w==
X-Forwarded-Encrypted: i=1; AL+hErHfmvSyljgK6OWKk/ovZWAz+pBHI+OYVJriwngfKhAIJx4aIF5ALFkrsX8cT4t7HIPbtWx0/bovOCkX@vger.kernel.org
X-Gm-Message-State: AB4q+uFZ178oEOH90AtmN4tDbXDw24ACcFfXvmq5EnqprNqHwe7m9Wkj
	79CpxAgpHmkjg7XQdGW8fl6ar83rJoyZJKgShMfLWCSKiK8BHivuWjEhTv2DAI0JLouitjyLiG1
	55poZGsWzhDyRf+SpMjY0qmAV5CgJ0dbmkdNvTJ0Al7SeJuAZHFV1vIqqOVuPe0qDlKC1lK6Y
X-Gm-Gg: AZFdTZeUeWUc1UNwnBtn8tvwjMuhN55a9oh4heXNT6LTcwgXExuhqMEGCbBOUeNN+bj
	prikhXZU54r8eWSx8Zw9UmNeOTMp+jqW9ihbBEy4qheShAi80JtrjCLzcjNF0DkSTSVPl6lYpAV
	j14m04A3vTmuQomelmDIEQjs54slr2IV2l+UovMD5NhAaUfB52bSAIzOwZk5js5kCVAeivpl1YD
	hzT04k6Ks8hmepcZh8IP8CMLwTDPy7GRM2qnkRhm0/tw/+6jOD42uq9pNLET2WvvjbMbkTwwNjN
	OlMHhXy1SSZ0THobziOyCR64bhyUJtmkC8VuAqxGtfvGr7vZhJxo3f9eJhBQioxrbvP9GIP50EW
	NXsz/nJrh3B9CXLpOgdiRhC2kIbJUKrmloKCZ4teewZi9cZXIKAldgZMcvHnBdQMak0q0DQ53bI
	fo
X-Received: by 2002:a17:90b:4485:b0:3b0:b556:ba9b with SMTP id 98e67ed59e1d1-3b5e0653e51mr12255598a91.23.1796730291709;
        Tue, 08 Dec 2026 03:44:51 -0800 (PST)
X-Received: by 2002:a17:90b:4485:b0:3b0:b556:ba9b with SMTP id 98e67ed59e1d1-3b5e0653e51mr12255570a91.23.1796730291234;
        Tue, 08 Dec 2026 03:44:51 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd406afsm4145546a91.12.2026.12.08.03.44.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 03:44:50 -0800 (PST)
Message-ID: <4f271333-3797-4cd0-b7e0-47bf3bac5c51@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 17:14:46 +0530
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
Subject: Re: [PATCH v4 06/10] arm64: dts: qcom: hamoa-iot-evk-camera-imx577:
 Add DT overlay
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-6-dd77cb623734@oss.qualcomm.com>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-6-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: nZifC9dCmxXep7U06CB8GMGjbOWV_GkI
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b17edb4 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=V9x7WgY4WYd3fa2gO4QA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzOSBTYWx0ZWRfX1zRD64nm3ZuY
 zgRwUpr8Fu4/aphgwXGA2z8W/jnwSut+Esr9ME6k6sQtEfwU74t3n+p4w4OrXZdRxwN7ZpjYAAA
 HI/0MIBJwBEAC+vdwWnPYthrXiExsJY=
X-Proofpoint-GUID: nZifC9dCmxXep7U06CB8GMGjbOWV_GkI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzOSBTYWx0ZWRfXzqqPmSXGLhb0
 SWkDXQ5r9kmN/4awpUBkTRre7b0AFzGqjV/6KIl4sIhQKfpbVB05TGmFemfpelO+Nj29Y7VJ47v
 xcbzfcHTEIUwTQ1/sd6ZuBd7jB+56cbr/l5oTofCmF+WqRHMlEHYPzwA6M8rbnYmUiNgj35lUkR
 TIYUb7YBlL0nleFehDKwor4q/9TwUOJsNOeqn47G7BRcWDMF9hTvzzl+cLf6Jw4++oh8xiDkuve
 k/GTuzJKqGruAwWs7O0YN1I8FyDJ8o9OQHvI7xufWtoySSgUquc0/e22hp64ot6gBXK4YS+fyIS
 s7+vCySOZcs7mnALU5p4VJbPOj81oYF0gF4yrSmu4EYYRikwUzqhJboFW7GUTF7JFEXZ6BVeYvs
 clThN1fJt+ueUyuN8Gckc0ABjfGGuIQ9EU7o3eC5ijfWtDGlaWiibVTaaO6cE7/1EfA1bJs2+ye
 e5o/WuwOIBPSs/p8Xtg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080039



On 08-12-2026 15:53, Wenmeng Liu wrote:
> Enable IMX577 via CCI0 on Hamoa IoT EVK.
> 
> The Hamoa IoT EVK board does not include a camera sensor by default.
> Add a DT overlay for the optional Arducam 12.3MP IMX577 Mini Camera
> Module, connected to CSIPHY1 over a 4-lane MIPI CSI-2 D-PHY link,
> clocked from MCLK1 and powered from the CAM1 3.3V supply.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Feel free to add:

Reviewed-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/Makefile                  |  3 +
>  .../boot/dts/qcom/hamoa-iot-evk-camera-imx577.dtso | 76 ++++++++++++++++++++++
>  2 files changed, 79 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
> index 9072da5c38485a70239c41bb9499dc505907361d..d2ca8e9ecd5d834b0d37a6585783e18205b5736e 100644
> --- a/arch/arm64/boot/dts/qcom/Makefile
> +++ b/arch/arm64/boot/dts/qcom/Makefile
> @@ -34,6 +34,9 @@ hamoa-advantech-som-db5830-el2-dtbs	:= hamoa-advantech-som-db5830.dtb x1-el2.dtb
>  dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-advantech-som-db5830-el2.dtb
>  dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-iot-evk.dtb
>  
> +hamoa-iot-evk-camera-imx577-dtbs	:= hamoa-iot-evk.dtb hamoa-iot-evk-camera-imx577.dtbo
> +dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-iot-evk-camera-imx577.dtb
> +
>  hamoa-iot-evk-edp-dtbs	:= hamoa-iot-evk.dtb hamoa-iot-evk-edp.dtbo
>  dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-iot-evk-edp.dtb
>  
> diff --git a/arch/arm64/boot/dts/qcom/hamoa-iot-evk-camera-imx577.dtso b/arch/arm64/boot/dts/qcom/hamoa-iot-evk-camera-imx577.dtso
> new file mode 100644
> index 0000000000000000000000000000000000000000..25ca2b208e49501533cff00f0d44505cf8e92fa2
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/hamoa-iot-evk-camera-imx577.dtso
> @@ -0,0 +1,76 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +/dts-v1/;
> +/plugin/;
> +
> +#include <dt-bindings/clock/qcom,x1e80100-camcc.h>
> +#include <dt-bindings/gpio/gpio.h>
> +#include <dt-bindings/media/video-interfaces.h>
> +
> +&camss {
> +	status = "okay";
> +};
> +
> +&camss_csiphy1_in_port {
> +	camss_csiphy1_ep: endpoint {
> +		data-lanes = <1 2 3 4>;
> +		remote-endpoint = <&csiphy1_out_ep>;
> +	};
> +};
> +
> +&cci0 {
> +	status = "okay";
> +};
> +
> +&cci0_i2c1 {
> +	#address-cells = <1>;
> +	#size-cells = <0>;
> +
> +	camera@1a {
> +		compatible = "sony,imx577";
> +		reg = <0x1a>;
> +
> +		reset-gpios = <&tlmm 110 GPIO_ACTIVE_LOW>;
> +		pinctrl-0 = <&cam_mclk1_default>, <&cam_reset1_default>;
> +		pinctrl-names = "default";
> +
> +		clocks = <&camcc CAM_CC_MCLK1_CLK>;
> +		assigned-clocks = <&camcc CAM_CC_MCLK1_CLK>;
> +		assigned-clock-rates = <24000000>;
> +
> +		avdd-supply = <&vreg_cam1_3p3>;
> +		dovdd-supply = <&vreg_l4m_1p8>;
> +
> +		port {
> +			imx577_ep: endpoint {
> +				data-lanes = <1 2 3 4>;
> +				link-frequencies = /bits/ 64 <600000000>;
> +				remote-endpoint = <&csiphy1_in_ep>;
> +			};
> +		};
> +	};
> +};
> +
> +&csiphy1 {
> +	vdda-0p9-supply = <&vreg_l2c_0p8>;
> +	vdda-1p2-supply = <&vreg_l1c_1p2>;
> +
> +	status = "okay";
> +};
> +
> +&csiphy1_in_port {
> +	csiphy1_in_ep: endpoint {
> +		bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
> +		data-lanes = <1 2 3 4>;
> +		remote-endpoint = <&imx577_ep>;
> +	};
> +};
> +
> +&csiphy1_out_port {
> +	csiphy1_out_ep: endpoint {
> +		remote-endpoint = <&camss_csiphy1_ep>;
> +	};
> +};
> 

-- 
Regards,
Nihal Kumar Gupta

