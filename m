Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210693;
	b=25AgypOSOwRyjfFYUt+VgrdwcV9KiFUE2ifB/D0cpWf9gbrRvEKyDCL6Znweo1TobqLu
	 4oY1Uxv5gUJ3gGsa+E7DEfzVdCmPua1tVpbtU2DRjRlTCpsGco250np1Dzy3mUzvKbRBM
	 WO0IYeZYYwhgWmgVlx66qk2enQNXWPh2QGtI5mBVna1HVeYc9QWYUjXk2mDW6yQU3+QYw
	 QobkxTNkAZsKmeEaZLBGaPCE3RavDWNI6zvKdaChZ5hvsj60Svovscfrewc3NqPMI1yTQ
	 DtycY5qz2GKauUrEGJBsw2VbfcH85ZMNhPW1xGiHf4BlbPrjbOasNPuQY/L5wY1PgrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=vwsPQAa5dXv8NDVwWbsvo6jL30bVaDm/6B4sx/1QvHM=;
	b=cSe/dUyyDHIDf4zGitQo9/29NtRFZrchYEBT5NIngNfn7xGH1XJGKPDpAo1QxJvqVGi1
	 P4zDVplVOREuEOcpiBnoUzmWpM1zQHLx3zFkWlJ8Bn1fbwNPE9Rh8PKh9E9e5zqIwy8Zv
	 s3GVKqv2/pfAK8vXbuYCGA82aWwtQ2XSFrDQP+t0T44RV/icKyfQvM/lX0gzTCvRtsJsx
	 uP+rs913OE32VcXLkuHa8tTn/DVWNdvIuB5tpOQCoxTf8agqVMJnLhlc3WqO/+NCFuycf
	 UR7v97YTpBARBkzWW90zfYX3sh2ju7qmNpCQVh0Q+geM4k5vda682O2x05WtvV/pMnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=avtSUJXF;
	arc=none smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 569D6606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 11:24:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 569D6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=avtSUJXF
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3adef2bf7acso10120581fa.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 03:24:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796210690; x=1796815490; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vwsPQAa5dXv8NDVwWbsvo6jL30bVaDm/6B4sx/1QvHM=;
        b=avtSUJXFlhLm+zYzUqX6tLIiA/Jzw4dQbbVXnkbg86dqRIzVk4mTmZqrJHKXeRoxOa
         bR4yr6z45e9FYgncY36RU1Ypku2CZ8IgCd6VrGWt1q0MOfATeesQt5adbs1EQNxv2NKE
         Q1YkT/4BTP3SgptopgFU/bPqruHdQb/a8o6wh1Xyh78ij+FNjGqUTm8dIm8XRNVOsD+i
         piQ83pc3/nFIp76CmDJDIfuHDPETlGmytyz8ZqQpIFEgOqLM/TRSJVUiO7SJhLV2CefH
         eS7QLB5UBxXwPAKcfjK9cD1uOAuSlhbp2GOpT7qKR3UjHlvKDzOIMFYi+tWfw6qvQFXB
         XW6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210691; x=1796815491;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vwsPQAa5dXv8NDVwWbsvo6jL30bVaDm/6B4sx/1QvHM=;
        b=xFQfdEpWjWI9R02f0yv0dTd7m6MC2APs13Az5mS7VwT6C/4ZBcBCRLCFdaJ9k40HiY
         vIWGOKeexiUJ0PKHf7d9wtlbIRSAjGxv5fufU83qN4FHhyZfVFpddNYNTywrGgjmJl0L
         uxOUGyOM0q8RfrXWYt8iZ+UUVghSP20WIa9b7XlHhEjq02T2QHBAFVG1efW85/kPRxbc
         9yD0JMXaAvi9kRaT61zbilBvdsfQYrfp0Uc6LjQ+UVdzGdXfg4V82d5lVbWbspmUWXK9
         AMWrNa7sfNjVhdOnrCO0o+fiXAXKbC6l94K667l3FF+qY1rLzkyb5t9GEGdUqqLQDkBy
         jbjQ==
X-Forwarded-Encrypted: i=1; AL+hErGYqRrgZy/gpyVmpYLsw5yy+P9IKPd7OMWGqGx/08bL+5kSPpfPQV8YaKT3GPvgDkGQpmUjagFLd+Oh@vger.kernel.org
X-Gm-Message-State: APuU4Z8XSRUGuondQeTQUsWD+kTtHbWzjwmpZpHXizSvIKQOc/kQ//ST
	XUyiHFb7pY/W/0zcspAqEnF2RzpR1sLswFNqCp2Srfrkq7ZM8Mg1JGFoM7AcI71ef0c=
X-Gm-Gg: AZFdTZdNo/WUcP3BtjK84aT+7eblGvCDpHnIFv85xXtFE0n9s2+45z/adoc9XUR8Nbq
	EVrMfdqr3u1lMIOHy8WkGukWzgw7TUDPEQUszx/a4GsN3TFdJl4c30F5xbMSGvcY49QsD3LWszH
	XpQor6dx5ntyZ5Dt4hHXslgwVbykmRftqjAFb20ey474EMTYB07QBzDuKx68mqzESdATDS9pfXc
	Ri1Kv2LdHI+bPRng5h/o6J6BE+473A58rFFWI8EugZrpmkPnMmjkaxf+HPeuRam44LcdwvVPSPx
	9ajY/JBJY6lFm7Jn+Q7WB7rTg50RKkL/xoDUE2I0L9fY5Xwq9H2P5HRSFdIP0wsTczyMcMWyPYI
	ynK48mt9DHo761rmcLG9IYYNYGWF0+56jYlNmsydZO57gs/39ZTZP9qD4cqebirStLFxovkpTEY
	5KIcni1RRZxGrRpiW3+M57cEFkkY38kqCUz1FHYPHKUiplXnfj3qabkdIVwC78OMvuLIV5MZ48I
	WVKVa/7fJwsKViGG91piJzZwD6v5FvZW+OMfq/UYCDXVyg7GaAZpA/KGNz7lGQIAZBHRhqob6Pr
	P7CWvYci8jcKmYfg4Tbinof08px6pfvCAKVzDhhpczY45ye+ElD8Mmf+nY4ezhaTUYrZ/scSOQo
	Ea6E19vuFXKzzbgc920JaupUd9mo=
X-Received: by 2002:a05:6512:65c9:20b0:5c3:17a6:7bb6 with SMTP id 2adb3069b0e04-5c317a67d6emr6805767e87.5.1796210690485;
        Wed, 02 Dec 2026 03:24:50 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd06d1efsm10026438e87.72.2026.12.02.03.24.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:24:50 -0800 (PST)
Message-ID: <c1c0664f-b917-4c7c-9aa4-7e5b19f93c0b@linaro.org>
Date: Wed, 2 Dec 2026 13:24:49 +0200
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
Subject: Re: [PATCH v8 23/23] arm64: dts: qcom: eliza-evk-imx577-camera: Add
 DT overlay
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
 Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, Robert Foss
 <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-23-a07210023c55@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-23-a07210023c55@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 11:59, Wenmeng Liu wrote:
> Add an overlay for optional IMX577 integration on the Eliza CQS EVK,
> shared by the eMMC and UFS variants. The sensor is on CCI0 I2C bus 0,
> uses MCLK0 with its reset on GPIO8 and connects to CSIPHY0 over CSI-2.
> The overlay enables CAMSS, CSIPHY0 and CCI0.
> 
> Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>   arch/arm64/boot/dts/qcom/Makefile                  |  4 ++
>   .../boot/dts/qcom/eliza-evk-imx577-camera.dtso     | 84 ++++++++++++++++++++++
>   2 files changed, 88 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
> index 19310879349d0d9292bd48e5da54d9938ec92deb..e50c01c66e5864ba633f34ccfe6a941282b55a32 100644
> --- a/arch/arm64/boot/dts/qcom/Makefile
> +++ b/arch/arm64/boot/dts/qcom/Makefile
> @@ -16,6 +16,10 @@ dtb-$(CONFIG_ARCH_QCOM)	+= apq8096sg-db820c.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= apq8096-ifc6640.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= eliza-cqs-evk-emmc.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= eliza-cqs-evk-ufs.dtb
> +eliza-cqs-evk-emmc-imx577-camera-dtbs := eliza-cqs-evk-emmc.dtb eliza-evk-imx577-camera.dtbo
> +eliza-cqs-evk-ufs-imx577-camera-dtbs := eliza-cqs-evk-ufs.dtb eliza-evk-imx577-camera.dtbo
> +dtb-$(CONFIG_ARCH_QCOM)	+= eliza-cqs-evk-emmc-imx577-camera.dtb
> +dtb-$(CONFIG_ARCH_QCOM)	+= eliza-cqs-evk-ufs-imx577-camera.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= eliza-mtp.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= eliza-nothing-froggerpro.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= glymur-asus-ascent-qn10.dtb
> diff --git a/arch/arm64/boot/dts/qcom/eliza-evk-imx577-camera.dtso b/arch/arm64/boot/dts/qcom/eliza-evk-imx577-camera.dtso
> new file mode 100644
> index 0000000000000000000000000000000000000000..6f66fd0b68414548e4b2a9a4bcaf97257368d7c2
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/eliza-evk-imx577-camera.dtso
> @@ -0,0 +1,84 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +/dts-v1/;
> +/plugin/;
> +
> +#include <dt-bindings/clock/qcom,eliza-cambistmclkcc.h>
> +#include <dt-bindings/gpio/gpio.h>
> +#include <dt-bindings/media/video-interfaces.h>
> +
> +&camss {
> +	status = "okay";
> +};
> +
> +&camss_csiphy0_in_port {
> +	camss_csiphy0_in_ep: endpoint {
> +		data-lanes = <1 2 3 4>;
> +		remote-endpoint = <&csiphy0_out_ep>;
> +	};
> +};
> +
> +&cci0 {
> +	status = "okay";
> +};
> +
> +&cci0_i2c0 {
> +	#address-cells = <1>;
> +	#size-cells = <0>;
> +
> +	camera@1a {
> +		compatible = "sony,imx577";
> +		reg = <0x1a>;
> +
> +		reset-gpios = <&tlmm 8 GPIO_ACTIVE_LOW>;
> +		pinctrl-0 = <&cam_mclk0_default &cam0_reset_default>;
> +		pinctrl-names = "default";
> +
> +		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK0_CLK>;
> +		assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK0_CLK>;
> +		assigned-clock-rates = <24000000>;
> +
> +		dovdd-supply = <&vreg_l7b>;
> +
> +		port {
> +			imx577_out_ep: endpoint {
> +				data-lanes = <1 2 3 4>;

For instance note the difference, here the 'data-lanes' property is
justified, because the sensor supports another option of 2-lane interface.

And even here it may be removed, if there is a match with a selected
"default" hardware configuration, though I didn't check the .yaml,
if it is the case or not.

> +				link-frequencies = /bits/ 64 <600000000>;
> +				remote-endpoint = <&csiphy0_in_ep>;
> +			};
> +		};
> +	};
> +};

-- 
Best wishes,
Vladimir
