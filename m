Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209276;
	b=Ft5P9wn9/brwbqFnvJDK/GuUm53NUv5OTIcz/GnZFu/kXwH3kcF3a7whIT/ODP3L/rwY
	 VHGtkDBwFFpWIq3MorMkboq8E+E+HsXteNN8hQ6DPFLXywSY0Z9NLL+5rwp7Bcx5PfNwi
	 1ZeEo7fdjWpDTYFA/lsKMS+nxFk7a8H1mDfcy7okCtG+AwWBjIVq+va/yPAGWrC+iCE7g
	 cfKIuG5PLQYX0TsM/IY6i/ke6HiTVa5DevsMSyVaDJK+Tm0CAKRgusNB+cFHeGrkXimz2
	 GIYkj5Wu5iZ8QaVmYr6s6aWwTH/FHd85jeNToBIdnfY8csyQRPloq4/2CTvxfAMlY2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=WHSa7+OEATiomfqjRjNtAhCKi9NkLoE0McgoXDXSaPk=;
	b=x3VV6QFDTBF713suM47ALRoCJkJWv7tqlwJP0p5E8IQe4bHB5/MTt0ljuXWpJSqoZ1dr
	 oGn0m89hoA8QC9i3Bztc5mW6PeIQ0qA6slU5VkRNi+6ju/B25pB/hn8bPi984d8DJPeOk
	 Tb3ApGFtfz35E/iJRi6fLGby6/giLMEt5UFchUJ2uXqiqNO3zzbX4NwdMNH396gUHyIcE
	 pUv738KGVA99Jpf/6MWsof86A68KGPybPxQuPooggIn5+Ug1u74iTkYSr1QZdtKcb3jY4
	 ig4/sb2LFNPNAWx3ZiVRGYeXi43GM87bkBthKxvMElXItzsdF02zMFm0LaG6O5JrNbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="s+1bgj/Y";
	arc=none smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F9BF606A329
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 11:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F9BF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=s+1bgj/Y
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c335ff4666so579810e87.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 03:01:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796209275; x=1796814075; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WHSa7+OEATiomfqjRjNtAhCKi9NkLoE0McgoXDXSaPk=;
        b=s+1bgj/YuhUeU5UfKYAcsVv8hFOcEy0lPclcHqTJKJPo4BxYTqHz/op24/75XSSet5
         wItOl68X2fGBt6biVEXxhDIZSwWSav4lCfX48Baw/m6HF+f8ePLFEETHbM3Gf+TtWOFj
         JesgS7waLqVKy8FzhfrxD2M12oNlZquB0RudZbbW11kEpPBix8inAn/29H1qnvViRInZ
         xcFaGLpRhBN9vwWrv69k9zQ03qOpAOkocM0U+9YhgGrxbuVHfv8S3dNRnOWKvUMtGy+F
         GRiHm1rlXyYYTbuK55LQ+A+61Vfw+wP1g2/HKzlOkyfIT29faCuFzJbYyfz6Qwp7RymI
         KYNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209275; x=1796814075;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WHSa7+OEATiomfqjRjNtAhCKi9NkLoE0McgoXDXSaPk=;
        b=CkplhLVW0X/03GnCIbDQWccFlsfzT17Nqdx4Li8UgitLjwuWtTTn7soEAxJHJy2Nx+
         yENYDroemOYo5kYvofSYAa4fAEzCA4DRth/wV/ABQwFqdlfWVSF6FaVIiqb6bAwHiIAc
         ntxbfRkmyoVW2V2v0ktn7VDWxsvNTq0kgLZ5o0dAckOykeAQACt9cGsT0Xc9h9rMuZRq
         VotlQTYxyouGwaA7fR1TQ+rPg7XOBCR8Q8VamklI+vbdb7h1miDrRE79hAtkzuJbo3wl
         t2hWtOm2RxcyV3RUvQaAkRsV8WH5FaG39ssveg9rSP+7bN+NAuV83itsjeoz8H4L8clD
         k3aQ==
X-Forwarded-Encrypted: i=1; AL+hErHzkmiMwnzUvXYqEm2JcE3psXdSoncVez8ymdkDFzqSrFGeSNeTAsPXKYgHbpkpQ8AV2RSxTshZzAI7@vger.kernel.org
X-Gm-Message-State: APuU4Z/C3RkLVu1PkL7Ti/jcy3/4aM4zww21xjJ6AtdYJgECWUjSFwuu
	yudws/IS2PD2Mr8qMjisRoBSxT4ls+QcVO59l+gTg+8zYWMFOTA6rAM3c+lTenIbnbg=
X-Gm-Gg: AZFdTZfsfOlRWEzYE1aKamu5HVEicDCX3349HY57yjzaaj9LFYPJLqc7UH8W14TZV2W
	rOf6gO/ZpsrLpTkh60Qywjww5nRM2CxgOTcQ0dTLFJwmv/BZfYuDvrQX91YOgck5/W6X9bbIoBQ
	OkffAGQqqqrzckn76GGLEXUIqwPUe9d7XB/kNa+tHukHhxlya4FM2uuLJMOnShbOk0rTPDVns8m
	B/A/YMM+emVakZI6Y3SMGBzR1cTc3Kthb9nU4CBw837Y5Y8fozlTazqVKEMAKKzgogXdGop00uA
	HsjV3C+Ufov+iL8A+EccmOG+/S22HPWpjTjHc2bpX1AanzO58VvAGGUmBA9+gsioLMhJA8phI2Z
	amhtHkzucQpoDZ9JKAoxqR+KJfT6bvodQWbdFn5f2ZZhaOV2OLOuAtzERancvCpTUKpSTvUzFW8
	O9+d91Kv1v3ZsplQ3WAGSx6ddPjtaPNTbzPq/WRCRHbQ7t1akVZkB7G/XLpaLrH4GLbtgR4Vtjd
	AfcFeG64wR1JFd2NlMTkGiX4zHBF3XiZAoO/xzAVUF9ERayTl9SVeJdc+tQ6WzcAkREcrYaFSrk
	3EWP7sR5WAIooAzVHvcD/AEf8g8wvnlHCsM5EC1vTa5mInYo6I5Fb3EyGsZh94HcSnC9Ejg+4R1
	Pezy0i7i6PkII3EP1vyQo8zhRgKTy
X-Received: by 2002:a05:6512:2514:b0:5bf:a66f:e5e with SMTP id 2adb3069b0e04-5c1bc57989bmr14842979e87.0.1796209274517;
        Wed, 02 Dec 2026 03:01:14 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd06432asm10027783e87.69.2026.12.02.03.01.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:01:14 -0800 (PST)
Message-ID: <a623c7d1-cd5e-4eec-9bbb-9752cc896e06@linaro.org>
Date: Wed, 2 Dec 2026 13:01:13 +0200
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
Subject: Re: [PATCH v8 15/23] arm64: dts: qcom: sm8750: Add camera MCLK
 pinctrl
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
 Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, Robert Foss
 <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-15-a07210023c55@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-15-a07210023c55@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 11:59, Wenmeng Liu wrote:
> From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> 
> Define pinctrl definitions to enable camera master clocks on SM8750.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>   arch/arm64/boot/dts/qcom/sm8750.dtsi | 56 ++++++++++++++++++++++++++++++++++++
>   1 file changed, 56 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
> index 91358e5d1406144b762176e584d14ab56bddc8a4..46622f392c7f4cbb5d4b28f673167218c42e45ce 100644
> --- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
> @@ -4428,6 +4428,62 @@ tlmm: pinctrl@f100000 {
>   			gpio-ranges = <&tlmm 0 0 216>;
>   			wakeup-parent = <&pdc>;
>   
> +			cam_mclk0_default: cam-mclk0-default-state {
> +				pins = "gpio89";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk1_default: cam-mclk1-default-state {
> +				pins = "gpio90";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk2_default: cam-mclk2-default-state {
> +				pins = "gpio91";
> +				function = "cam_aon_mclk2";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk3_default: cam-mclk3-default-state {
> +				pins = "gpio92";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk4_default: cam-mclk4-default-state {
> +				pins = "gpio93";
> +				function = "cam_aon_mclk4";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk5_default: cam-mclk5-default-state {
> +				pins = "gpio94";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk6_default: cam-mclk6-default-state {
> +				pins = "gpio95";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk7_default: cam-mclk7-default-state {
> +				pins = "gpio96";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
>   			cci0_0_default: cci0-0-default-state {
>   				sda-pins {
>   					pins = "gpio113";
> 

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

-- 
Best wishes,
Vladimir
