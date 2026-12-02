Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209366;
	b=1X2kfcDIbQG32dPpUvTZNL1nkSZMGdtMrkxlY/uYtcwHyDkF/+A9KepVKtr1wiIv8+GZ
	 6GZgs5cPVwUvfEZEcFHYYLdz49iDOTHw6nZHDsrVmCke1TVBSx4C7/KJJyln/uCwQvhSW
	 qlecgtK6rl5zPyQRCAiYMusZTP77F01GqmgggCDD3nRLyFmgidlG6LjSZJrEcLllCOS+r
	 nF0XzNPkmEY01n+7QJUnwEAK/1eBs5slV6uiX5PKCXpOPD5DPKZkvbLkSHZnYjVmFsk74
	 wdEBA1CjCXcNNK6qmZrxKvqMD/jyG8ZuLGulbGPVTlzazKyFahYdDpMw22dfNNj6CRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=siI+8s6Y0dYuwq1mczwrcSBMvpjCP1ReJV/UBQSdEcQ=;
	b=wIFTAP5pmhvr049vfcOx0oXdjycKV7hFazc7H4awxzFy3a1YRgIve3MH+am/U5xn9tT2
	 N7EOlJVToUEJACLQpdI/qVIZqTkR2itc8a0BMoHoBLm5fmOrqYRjKq40JHwELOmmGxvi+
	 oaNn+UDr1bIVvKFjsJ7gO4xMa+RUlBgZo+m5kpX6AF8iMZU2iGBM7v+tqjSDh1bwk3YE8
	 TqqxQEI2wok+iVQB1lw52oMVhZ5Md1R0ACRBjQOFOfB5B7PyP2ZfFIxNtHf4XFIOKvL5Y
	 P3ui57tTi3Y21PitB3Bmd12/3MTc3UeOhce67PMuOBT/hBYWYij6gIGxbucRVpwtJLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mShQlvNY;
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18C7C606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 11:02:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18C7C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mShQlvNY
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c0f0e04628so1146756e87.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 03:02:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796209364; x=1796814164; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=siI+8s6Y0dYuwq1mczwrcSBMvpjCP1ReJV/UBQSdEcQ=;
        b=mShQlvNYinOK3DXfB/u5nTxtcyVUY+eDE80sEL7oo5f+3JeowuGwZqebN1+QxqlKP3
         RsMs69gp9F211+xazJElmqMsHILebYDBlLvGPNIhUFwn8UPe7azJkFM+MB1YY5TCajpz
         OXhzYlsWf4JKKNYQWbTiuPmKxtFynLkWTeFs/YX6HgUI21lXhsnSxyNhvUyMcFnMa62m
         rNALvSkE7ckKbQEytjtj/sxlPXYl5suy3/vGohxVrGzOJfImMH7blryo5qwS/4TvIvWl
         PKYS7iZQCpbnicfmgKMTZ/1XE0uDxGcSDhecF7S8MC/mfW6DW8qUEgeqam4Qle+c8zNZ
         SI3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209364; x=1796814164;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=siI+8s6Y0dYuwq1mczwrcSBMvpjCP1ReJV/UBQSdEcQ=;
        b=tENexCUE3fub/D+Jbnb3WGwRimvtCxN2pMan+mtPwxWNw9f2FqeyRHpeUAWbSupr7T
         0zt0vfogyoK44eKUo12EmTki7taHKh6/snASlRU4o2vgMfPBgrXQnAS6AJuzOcgoRqX/
         UKgJWEYFhlwGeM/AAq4nxc1vyJCxAZttexvqfW7a0SgWdcYtYr2UiLUT0bqWHuxSOd0u
         YNk68+K/a6oilT5LHStoG0xKmgW1uk7k0OC8fHc+qmw9xQ9GU2iMiUOaBi51ZKUMgsiP
         e2NDu1Drjdr58XOb0DMtuIBCVrowR5JOs2FVDKB+7/jSachjY8QQo0UKoURZBeGlSuwi
         hwOg==
X-Forwarded-Encrypted: i=1; AL+hErG3mhXdDOTjFMFvu0xxYdluWc3I6EAaDTB4uH5Nxvw77VHhGIbGqyidUbxfHKuHs2sdC2xwZwaLy89J@vger.kernel.org
X-Gm-Message-State: APuU4Z/oUE2+BfvaMop1lY4bH+6Qy392j9k7MI2pR6mkV1+pQ52iO4O5
	wxZb7/VYxVnorieNavZSzevzlOG0+xYIV6FZdAFFJW8c5uk64KS7y+0z+Y/vhegVHGMERzqyCE4
	pDoc8EVs=
X-Gm-Gg: AZFdTZd2q6rpozjAq12wGuaoEKiFyouBO6WDnTD5tlgdCRYmGCmpyTAjyoXLM3OpGxk
	a3lWNfgMrxZHKZFQKYlBch9pG/1rjlTAuNCNg3FjRWE+t2MQLiUlVnMF8+3yoWfDmSy9HiJS3B8
	8/kif5WcczbAqLMKosMRi/aSdvSsfKoqAr/k9UasU2yLB+qMGkAtbGGSrUdTQQq6dgbTre+MM6F
	zndFH8HPpPq9RryGScFpQ7KmfHpI1vnpvMCzvC1Q9NgAh1nt0IFbvt6ftnXgGC2qFiI187fWD9t
	XD4XQfCPfEuZ/0XzgYwxaBXYc0HLdnF3jluGgZ+O+3l/V+hHiJ4Tqs0vxDmAhanrkYcgqb3zvhU
	5JsVMWy2jFFDs1NfJ41QjtPj2K8UeVlZbsS0pZQ+3my2KInFbKMVFmg8NFkNXrot7dH4KiW2AKL
	3PxhJiMQoMlowivRSq0AV11ctdhYjQ348U5C4Hc2I24T5O+d5m68l7nrQWprv5Z5PX12xYm+yGL
	OASBUEloaCq9/WJZLXKSVsAIXEuGwTxFKnLfWXk8/MZFlLziYtO35Xt+OGrdclZ6deZ8vEo5TGg
	AtzL4FT6rJpRXUixiMJW+vOZfPYajBQPBal79z6xWauaajcwatzZCvOtjVY6kOqxAFzzmcTUWKu
	p28mH7g==
X-Received: by 2002:a05:6512:4481:b0:5c0:ca1:46d3 with SMTP id 2adb3069b0e04-5c1bc7c5ee5mr12051349e87.5.1796209364198;
        Wed, 02 Dec 2026 03:02:44 -0800 (PST)
Received: from [192.168.1.100] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd080528sm9539954e87.83.2026.12.02.03.02.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:02:43 -0800 (PST)
Message-ID: <3bfe318b-2222-4bae-8358-057565f06fb8@linaro.org>
Date: Wed, 2 Dec 2026 13:02:42 +0200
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
Subject: Re: [PATCH v8 20/23] arm64: dts: qcom: eliza: Add camera MCLK pinctrl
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
 linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-20-a07210023c55@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-20-a07210023c55@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 11:59, Wenmeng Liu wrote:
> Add TLMM pinctrl states for the camera master clocks MCLK0 to MCLK4 on
> Eliza so camera sensor nodes can select the MCLK pin functions when
> enabled.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>   arch/arm64/boot/dts/qcom/eliza.dtsi | 35 +++++++++++++++++++++++++++++++++++
>   1 file changed, 35 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
> index 3bc3c9413f57546c981622f139cc533d83a030e5..5fe04303647055138c8619c745607b12f314dc21 100644
> --- a/arch/arm64/boot/dts/qcom/eliza.dtsi
> +++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
> @@ -4027,6 +4027,41 @@ tlmm: pinctrl@f100000 {
>   			gpio-ranges = <&tlmm 0 0 186>;
>   			wakeup-parent = <&pdc>;
>   
> +			cam_mclk0_default: cam-mclk0-default-state {
> +				pins = "gpio65";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk1_default: cam-mclk1-default-state {
> +				pins = "gpio66";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk2_default: cam-mclk2-default-state {
> +				pins = "gpio67";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk3_default: cam-mclk3-default-state {
> +				pins = "gpio68";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cam_mclk4_default: cam-mclk4-default-state {
> +				pins = "gpio69";
> +				function = "cam_mclk";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
>   			cci0_0_default: cci0-0-default-state {
>   				sda-pins {
>   					pins = "gpio70";
> 

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

-- 
Best wishes,
Vladimir
