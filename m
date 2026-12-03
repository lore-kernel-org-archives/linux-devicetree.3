Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293999;
	b=jGkQFcSurk6Yy2IfEXq5G9uoleFr9vrCT0BY6s8LPOWNG5K/JMViaLBKHxwhyXioXrT4
	 9Jb+ML1UQGgSPWPLNsbnjwk0ueFH1ZYuF6/ukyofl6ShoMNjvjZlY0JmuIIXC5uDtNBuf
	 Bjew8TVqnlkB5Ji4sxchjg3tsO5tvEe/F+SN1BBITab/IDFS2XeEgAJBsNApRsO5JPev7
	 uqIEridWAaQAB8+7RhQ27EoUHmZg49wzN6JxtA2WLgLewvvr4M8nGiLxRwmP03VATvw1J
	 4Zb3HYi1ui+qFnv/ubvaMrlKsch1w1ti5lC7I6HFX1FQFx8s/Hcd7cL+rZyy17/fONg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=QR3/BPkLJANVqOBcsrqRlLyJ2F6sI2auBXHAC2B6ScY=;
	b=eVpuYNyYaGbcnuk/trNcQKHpNc7xQMk8kXNuSG2aDW2HKtWzn1B9c0f4hGGqiSQuUF0o
	 L3rg+ONGBacOxKvxiIYRdkCcNqJ5oLusMuduebviI+RwfqqXYbFCl3Kf7M+zoDEw9ckb8
	 lnqjL0MbhTwTjnUZBv7zt0MRGXZtqRG56qVDxtSGJNLfsctNRo64G3flSVBuOl9pVfBIQ
	 FHi4egykV59ySxGvNwBZ83yxNWhzu8O/noedtEQekTy8+7+E7kJGRV5pfxKBiKOM1X3TM
	 GWRAal9b+pLIvzmpVad6M9c/HaZS5ilaMjIkuoQ2gF3zUg80ooa3DRq/FMs0Ia4xALw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LMVtihS0;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 290E9606A32C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 10:33:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 290E9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LMVtihS0
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a42b34e930so12637237f8f.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 02:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796293997; x=1796898797; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QR3/BPkLJANVqOBcsrqRlLyJ2F6sI2auBXHAC2B6ScY=;
        b=LMVtihS0bKefMiHgQRNlt201dtEopGfqqJhyj2aKyauNYKbybblt0nNEQiWK4Qwe/Z
         LQMWzqjCuefCBXTVQEZ9LGbTw4vtakIe9Qya6icM8+QXiwDFChB6eIOTbkbtlacAZqxe
         rn7OWbZZPeCaF5l4BhhTedjEh6vvD4MJUXGnEwmfm3dfeoJj1NTwaxHVcXt7i/to1P/E
         RnXRbHu0t5xnMyuMjjJbytODSEiutqMRrDjHOi+WcGIlTso3/niLMPHqIoswI+Q2uucP
         R0/NPBHhqFSWTzuKtle1Ndpqhd7XrkoOgYBmEP/aLc6wNVveR7ORPwSXy7Xio04Z5uKG
         R1Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293997; x=1796898797;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QR3/BPkLJANVqOBcsrqRlLyJ2F6sI2auBXHAC2B6ScY=;
        b=uPu7qmT7OCv9Bva4M9ChkLcpXKWn3o3VMPLGbq8RrEpiwMBSUY5bhz0EBuI6LFPUTt
         b+Fn7lKl2NoFYfo9/M8IBL4k31QDY0XUWdIZFDexx2EXI6XAbWLahopKhAeQMdMoWiBi
         IeNIDJau6m8yzqOizV15grrVSoOrKUuJVyiXrfIsRK7VIgfAce/UIz2/4OBHW/qmXqNx
         meOVtpWwBkl7H7ndty5qDrt7Ave6G4vCFxDZZMRzkVqenaFg+WEkyV9XezpyqBxkLCSN
         nVJk1VdHudmNkh0QRWllw//Fa+h8HF9IIazNckCEIl4RcleSsyGGdBvPo/KSMeJABPhY
         etzA==
X-Forwarded-Encrypted: i=1; AL+hErEtIUSwFsidl9vzYIhICs3Byaa5cGxGzUhx0fuxccGaseU2IA9ZJy163JnBMDpbkhNIRS4s7sF9Ng6I@vger.kernel.org
X-Gm-Message-State: APuU4Z+fZGNGFgJvyD1QUlK6hr1P4KYuh/MRY5Q8N00NOJGl0L/Seuf4
	qlKn8oODyuKMXTwVEXhVGAELwCTGuBHTwNeOZmKCnUIJGzHAmLLCiGs6kPQEriw+90U=
X-Gm-Gg: AZFdTZfudgzbs+YZBiA51lfa7Xfba8BOloDgQOPnJhcUM15ktoaNM3vHuJtB/y410Tn
	usZpSIVfCfmoWbb/y7EB3A/e2wYZ5xQ0EiqhMOAMYTPNJesPt41rWoSHCV94MKbNWc3F5oXmv+c
	RgloEgxjART47meFR6HCgPJG59zPFFkDzQs25AJr7Z55fTFa940dgHvGZrkEwfkwx6zkiqI4NPI
	39eK4zkguI0CucfgOVyGqTwsr+WJC1M+tYapj27kFU7ztGfPkQHWJ/UTAifPsMNQQbiYh6AK+CC
	5vzxNStcbqihXUGQR4A3Rmz58v9UV/QRMVSYHK4pxEDSRrf2LXsCRHL0j93PNSIhx8OCLn5JzKF
	ASJINcE0MLJnOxJS3/w0OEYxn6gziRFyJsh4ytuTRyj+2MBWR+DSUAesQaY8y90jFFBhdMTA4cy
	YlaKXeRaAixoa3m1ojrJxegV4XRPuAQN6ON57k+1KGefSXN1QbbMfdCHXhdbOsM2r3AfiASb5GX
	L2Uv1bSQJ+u0lfDiuBiqDPs2qYF0PE8RaYDH6upeCc0Vh9XCquuHGnLnpo6lDIbo07+/PoxjWLX
	CGve+r9vWb51JUf/yqSzvVXKhHzOhnyN/wyAj4UBj0CueZ/c5t9vpzkAwkfEnt3uNKlcMlQm8P8
	ERPyefLM=
X-Received: by 2002:a05:6000:2c13:b0:4a5:b0ea:3f5c with SMTP id ffacd0b85a97d-4abaac57beamr83755742f8f.2.1796293997344;
        Thu, 03 Dec 2026 02:33:17 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b70c05b9desm59604478f8f.54.2026.12.03.02.33.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:33:17 -0800 (PST)
Message-ID: <10bf2e61-2486-4fcf-935c-d0143d0ac858@linaro.org>
Date: Thu, 3 Dec 2026 11:33:13 +0100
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
From: Neil Armstrong <neil.armstrong@linaro.org>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 04/10] drm/panel: novatek-nt36672e: Make the AVDD and
 AVEE supplies optional
To: Vladimir Zapolskiy <vz@kernel.org>, Jessica Zhang
 <jesszhan0024@gmail.com>, Ritesh Kumar <quic_riteshk@quicinc.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, Conor Dooley <conor+dt@kernel.org>,
 devicetree@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>,
 linux-arm-msm@vger.kernel.org
References: <20261126134508.320700-1-vz@kernel.org>
 <20261126134508.320700-5-vz@kernel.org>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <20261126134508.320700-5-vz@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 14:45, Vladimir Zapolskiy wrote:
> The positive and negative bias supplies of NT36672E panel may generate
> the bias on the module itself, and be not exposed by the panel modules.
> 
> Split the supplies into the required VDDI supply and the pair of AVDD
> and AVEE bias supplies, which are either both described or both absent,
> and get the bias supplies only if they are described.
> 
> Signed-off-by: Vladimir Zapolskiy <vz@kernel.org>
> ---
>   .../gpu/drm/panel/panel-novatek-nt36672e.c    | 69 +++++++++++++------
>   1 file changed, 49 insertions(+), 20 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36672e.c b/drivers/gpu/drm/panel/panel-novatek-nt36672e.c
> index 364e0855280f..de070637c208 100644
> --- a/drivers/gpu/drm/panel/panel-novatek-nt36672e.c
> +++ b/drivers/gpu/drm/panel/panel-novatek-nt36672e.c
> @@ -13,16 +13,13 @@
>   
>   #include <video/mipi_display.h>
>   
> -static const char * const regulator_names[] = {
> -	"vddi",
> -	"avdd",
> -	"avee",
> +static const struct regulator_bulk_data nt36672e_supplies[] = {
> +	{ .supply = "vddi", .init_load_uA = 62000 },
>   };
>   
> -static const unsigned long regulator_enable_loads[] = {
> -	62000,
> -	100000,
> -	100000,
> +static const struct regulator_bulk_data nt36672e_bias_supplies[] = {
> +	{ .supply = "avdd", .init_load_uA = 100000 },
> +	{ .supply = "avee", .init_load_uA = 100000 },
>   };
>   
>   struct panel_desc {
> @@ -40,7 +37,8 @@ struct nt36672e_panel {
>   	struct drm_panel panel;
>   	struct mipi_dsi_device *dsi;
>   	struct gpio_desc *reset_gpio;
> -	struct regulator_bulk_data supplies[3];
> +	struct regulator_bulk_data *supplies;
> +	struct regulator_bulk_data *bias_supplies;
>   	const struct panel_desc *desc;
>   };
>   
> @@ -362,12 +360,23 @@ static int nt36672e_power_on(struct nt36672e_panel *ctx)
>   	struct mipi_dsi_device *dsi = ctx->dsi;
>   	int ret;
>   
> -	ret = regulator_bulk_enable(ARRAY_SIZE(ctx->supplies), ctx->supplies);
> +	ret = regulator_bulk_enable(ARRAY_SIZE(nt36672e_supplies), ctx->supplies);
>   	if (ret < 0) {
>   		dev_err(&dsi->dev, "regulator bulk enable failed: %d\n", ret);
>   		return ret;
>   	}
>   
> +	if (ctx->bias_supplies) {
> +		ret = regulator_bulk_enable(ARRAY_SIZE(nt36672e_bias_supplies),
> +					    ctx->bias_supplies);
> +		if (ret < 0) {
> +			dev_err(&dsi->dev, "bias regulator enable failed: %d\n", ret);
> +			regulator_bulk_disable(ARRAY_SIZE(nt36672e_supplies),
> +					       ctx->supplies);
> +			return ret;
> +		}
> +	}
> +
>   	/*
>   	 * Reset sequence of nt36672e panel requires the panel to be out of reset
>   	 * for 10ms, followed by being held in reset for 10ms and then out again.
> @@ -389,7 +398,14 @@ static int nt36672e_power_off(struct nt36672e_panel *ctx)
>   
>   	gpiod_set_value(ctx->reset_gpio, 1);
>   
> -	ret = regulator_bulk_disable(ARRAY_SIZE(ctx->supplies), ctx->supplies);
> +	if (ctx->bias_supplies) {
> +		ret = regulator_bulk_disable(ARRAY_SIZE(nt36672e_bias_supplies),
> +					     ctx->bias_supplies);
> +		if (ret)
> +			dev_err(&dsi->dev, "bias regulator disable failed: %d\n", ret);
> +	}
> +
> +	ret = regulator_bulk_disable(ARRAY_SIZE(nt36672e_supplies), ctx->supplies);
>   	if (ret)
>   		dev_err(&dsi->dev, "regulator bulk disable failed: %d\n", ret);
>   
> @@ -520,7 +536,8 @@ static int nt36672e_panel_probe(struct mipi_dsi_device *dsi)
>   {
>   	struct device *dev = &dsi->dev;
>   	struct nt36672e_panel *ctx;
> -	int i, ret = 0;
> +	bool avdd, avee;
> +	int ret = 0;
>   
>   	ctx = devm_drm_panel_alloc(dev, struct nt36672e_panel, panel,
>   				   &nt36672e_drm_funcs,
> @@ -534,15 +551,27 @@ static int nt36672e_panel_probe(struct mipi_dsi_device *dsi)
>   		return -ENODEV;
>   	}
>   
> -	for (i = 0; i < ARRAY_SIZE(ctx->supplies); i++) {
> -		ctx->supplies[i].supply = regulator_names[i];
> -		ctx->supplies[i].init_load_uA = regulator_enable_loads[i];
> -	}
> -
> -	ret = devm_regulator_bulk_get(dev, ARRAY_SIZE(ctx->supplies),
> -			ctx->supplies);
> +	ret = devm_regulator_bulk_get_const(dev, ARRAY_SIZE(nt36672e_supplies),
> +					    nt36672e_supplies, &ctx->supplies);
>   	if (ret < 0)
> -		return ret;
> +		return dev_err_probe(dev, ret, "Failed to get regulators\n");
> +
> +	/* The bias supplies are either both described or generated on the module */
> +	avdd = of_property_present(dev->of_node, "avdd-supply");
> +	avee = of_property_present(dev->of_node, "avee-supply");
> +	if (avdd != avee)
> +		return dev_err_probe(dev, -EINVAL,
> +				     "avdd and avee supplies must be described together\n");
> +
> +	if (avdd) {
> +		ret = devm_regulator_bulk_get_const(dev,
> +						    ARRAY_SIZE(nt36672e_bias_supplies),
> +						    nt36672e_bias_supplies,
> +						    &ctx->bias_supplies);
> +		if (ret < 0)
> +			return dev_err_probe(dev, ret,
> +					     "Failed to get bias regulators\n");
> +	}
>   
>   	ctx->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_OUT_HIGH);
>   	if (IS_ERR(ctx->reset_gpio))

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
