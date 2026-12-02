Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210310;
	b=04Anb9rHKnw3/ltGMNc3vdSpPcIvMllAIdcHFy4praC9OLnhDKIIxmHsY7KA086PorwI
	 pPA6ucF0bhtMg+CPYMUvDsMv5dGPKVD0A36P+m1kRm5JAxmumpjE4u+unQM+kC1hjGFEy
	 DjJPU0qFe9SPc/3mvEQpiHGX6wstifEPpMTl4TrgXLP1Sd+PagYdla1WVaZt+/FkfGKlk
	 g1BQZB5tI58vhXYlMUnQ3ZNrTWtCjLlMzvN86pr2bbdPznxr1+bYsb/gJVcNE8ZsulZcd
	 f2kz8jhh0HcPpUwcJVa0WcWj/qs+1VpWFz6TcOyXKbcoLIAmWjVE2OivIwoMOuZ5xqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=EODEg5bYKtcmB/erwWbnX0+dUhpNVVjESaqQdrOlO/k=;
	b=vmM616XAgah/wdDAWV1tK72xxxlfWzMCmfZqN2hBCjFZpTD35cCxCkTFsA4kCVHcIiNz
	 sRnPYqG24oMC7myGItqVrrHoe9pOQxCT7ypp+mBhyTvLl3xcZoS3UXRjupvAsSOwdyW2w
	 1Uz3fqADhfaNHTWiE3e4okBGFuX3EwesjQU/vvR0wK3HSyhPyX385r6jtG/eSN32zjkt3
	 u7lik569D2kX1Ns/hXL6k1U3rO0p53sp79v9lLt7iGd33CzgWi1EISji/OgoDhyc0Wzaq
	 YY/tg4g69BjzHYZDhb+0YkltW7uLNxMS/BDY/rII4sztS9kUN/aGDRHzCFJ1N/rLuog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="Lsv14/L/";
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDDEA606A325
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 11:18:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDDEA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Lsv14/L/
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c154a41f8aso1096987e87.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 03:18:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796210308; x=1796815108; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EODEg5bYKtcmB/erwWbnX0+dUhpNVVjESaqQdrOlO/k=;
        b=Lsv14/L/c86s76EIhEOB2CloKZFDQHQnfej3N+dLrTg7VQ4rXtpKa9eQWITk+k0QnB
         +ziBYSpzSTJoUOiKs90x6fMxdQytYJgz/kabXggrQdZdFPIZA/j0mx6wxvPygFc/CnsK
         wJ87O4NW7LFP7ibucxmNiTvtCGX+fplGbK3IOH7VFZdeSly1GFI7b/b2TwkQERlLkX+i
         2/n5tNxFxCiyijLLBVkzn7r3+8OQnu9tVlfLaWWTW170tql0MlN3DVyCMkfsfKP2RCau
         1C5MjNlBZ2a5eard8MglnClmtFXX80+MYJHJ8/2GAr9DgZ26Jbb+1gFr+Glg5tFEx4NL
         OsGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210308; x=1796815108;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EODEg5bYKtcmB/erwWbnX0+dUhpNVVjESaqQdrOlO/k=;
        b=WGAo8sxoUsP3hcnwWVrh7+p23R/xkQDarvDlMp/jDH5yP2zxtUk0WTYqqDO4vC7a5u
         vF3MbK+gyJlfk3Dh6YG6XuxmzVEtpeC4xnuR43WLcrHBJa28sCAal77SoYCxow9m4IlW
         w+tZJYDVdWZwiwM9Augal/k3WZtXvnwrRzJp/iQA14/SpHdqeCoZmt0UXp/u8/QgssFq
         hZNA0yfKOn9saqotk5sY3WVsJS8HelfXjWWND9TvF5SL4J18o5AY+7KTsqTI1AHwewIE
         H/jNiP5kOjrjHu3GLrWw8yVYvVJzvF/XlNWvphkuBfm44/SOpyG/WZWtNBgf5BSo2ovN
         /aBQ==
X-Forwarded-Encrypted: i=1; AL+hErH4DrfulezqXM5GvxcC7AiZqjczIHEMlsx0+muoQZJQa6Jp/oTUcRlxYM4M8oKBbbtlagWjNCxGuPN8@vger.kernel.org
X-Gm-Message-State: APuU4Z/UidehgfqHv9dURDCACSkC0c1sKL/9YUmjUv2q2So7vSBGjLvD
	e+LHr+GI7t1qovP6Q33C3W+KYL8O6oo0bcmNOdrWFB5ut52JmDN1XsCGAPUQfZ9+j8A=
X-Gm-Gg: AZFdTZeo3XK8baCOYE1oPXgTJm7HrGK8gxSUFKqFp3nrIgRA/oUljJd6CwjBgV2Lur0
	UrWrKjXcykXwjNic7LSKwNPiF6XrLhlhehSRGfyCb3xhdiXx3MjYjtT87RcLDaMpifnpZoLWgFp
	Gfm0TsBSPvhsj7tf6M0A+4PCcl4R7BS5XdjL/PkVz5zFdsVrp98yJy20PFw/p5bGPIT+B11VJdH
	zgIesvUjrOdXrUVi1bQ0BihBf6aBRmefq2SkpiBEwYYj++fURQw0mcHGEe0/LiepJL/w8BTE2To
	kbKkCd9NanZon9ECiNRI8Ip9hgHv3jv+FnL/ylXRpCrqVJMpbSsb0dUhExw6QMX8E8u+YcXwqTO
	hMP8XHaCxrbV5Pq1j1N5yRLt2q0sFlx+IjH0GRWo3s+QjpZcFvsfe883s0BoZWyf4BuCygw0KcB
	wLvZ5zFeEPiEFR8ttyzOP4VOhj1ehxx0bOq1kXZwkO28sqXfnflnngPhvwKbuKBFUUrUuslvSuE
	AEzwYl8W0dk0/CKkLSN5yfKJXny+smwE1KhEGRoGyrM+V+iwIN+FE49CkQ6jotpvT3vJXt40Tyb
	gK+YGwT8YkSRQ2yrvj2fOVxL1d3jwn/ZQP3TTFjv/0/nx43Ess0QqqMr7eaA8ngG5MUxvtJUoym
	N9COK0Mc=
X-Received: by 2002:a05:6512:1151:b0:5c0:62:7fc3 with SMTP id 2adb3069b0e04-5c1bc7ceb5fmr16920843e87.5.1796210308110;
        Wed, 02 Dec 2026 03:18:28 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcf33a96sm9868484e87.11.2026.12.02.03.18.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:18:27 -0800 (PST)
Message-ID: <da7b88c6-8102-487f-a5b7-8cb83f0995b9@linaro.org>
Date: Wed, 2 Dec 2026 13:18:26 +0200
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
Subject: Re: [PATCH v8 22/23] arm64: dts: qcom: eliza-mtp: Enable rear camera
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
 <20261202-add-support-for-camss-on-sm8750-v8-22-a07210023c55@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-22-a07210023c55@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 11:59, Wenmeng Liu wrote:
> Enable the rear camera on the Eliza MTP: a Samsung S5KJN1 on CCI1 I2C
> bus 0, connected to CSIPHY2 over four data lanes. The sensor takes MCLK2
> at 24 MHz, is powered from the PM8010 regulators added in the previous
> patch and is reset through GPIO125.
> 
> Also enable CAMSS, CSIPHY2 and CCI1.
> 
> Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>   arch/arm64/boot/dts/qcom/eliza-mtp.dts | 71 ++++++++++++++++++++++++++++++++++
>   1 file changed, 71 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/eliza-mtp.dts b/arch/arm64/boot/dts/qcom/eliza-mtp.dts
> index af7450fa2020d29a4ce98eb958dabd0cd8c61860..c0d3e67b66a75200b7b390fe7a2457a42573d3a6 100644
> --- a/arch/arm64/boot/dts/qcom/eliza-mtp.dts
> +++ b/arch/arm64/boot/dts/qcom/eliza-mtp.dts
> @@ -6,6 +6,7 @@
>   /dts-v1/;
>   
>   #include <dt-bindings/gpio/gpio.h>
> +#include <dt-bindings/media/video-interfaces.h>
>   #include <dt-bindings/pinctrl/qcom,pmic-gpio.h>
>   #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
>   #include "eliza.dtsi"
> @@ -538,6 +539,69 @@ vreg_l7n: ldo7 {
>   	};
>   };
>   
> +&camss {
> +	status = "okay";
> +};
> +
> +&camss_csiphy2_in_port {
> +	camss_csiphy2_in_ep: endpoint {
> +		data-lanes = <1 2 3 4>;
> +		remote-endpoint = <&csiphy2_out_ep>;
> +	};
> +};
> +
> +&cci1 {
> +	status = "okay";
> +};
> +
> +&cci1_i2c0 {
> +	camera@56 {
> +		compatible = "samsung,s5kjn1";
> +		reg = <0x56>;
> +
> +		reset-gpios = <&tlmm 125 GPIO_ACTIVE_LOW>;
> +		pinctrl-0 = <&cam_mclk2_default &cam2_reset_default>;
> +		pinctrl-names = "default";
> +
> +		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
> +		assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
> +		assigned-clock-rates = <24000000>;
> +
> +		vdda-supply = <&vreg_l4m>;
> +		vddd-supply = <&vreg_l2m>;
> +		vddio-supply = <&vreg_l5n>;
> +
> +		port {
> +			s5kjn1_out_ep: endpoint {
> +				data-lanes = <1 2 3 4>;

The same thing about the sensor, 'data-lanes' property is fixed, which makes
its description redundant.

-- 
Best wishes,
Vladimir
