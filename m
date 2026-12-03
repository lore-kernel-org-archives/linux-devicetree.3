Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293985;
	b=SLhU8qPRCvww8DU5pFvDRh4n6rpGJIUvP20HbBdnMwhs3UmX2gsemzxA0Iqp4ZcYK8Co
	 HwiWdTQavMrBfFSaoBTPdk6gvv+BUBHOEh6xbL0KiTdpKZH19Q8yrbER1owgeHfIVTy0d
	 If/XhFuW5tYf/lZdaqWYI3q9ou5imlGy8I1HOZaxqPSBgv4xGVL+/7DRULnubGp6XTCLJ
	 tMv9PAU3HRQ9XxMj/puvrw1legOYEfAEZjvET4e4J6W09/X+zAGYeys9MhUn0K97ae6Ac
	 2htXMy14BsZc/0j7ljwNC/xPRcmNZ9H1COkHXFZv0zrQk7IfUl8SSI0kyim96H9ln2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=1uO/xwKfbjbbWUbV9C6b1tTxIm6TOCEGzU8Y2yuGjWU=;
	b=rUbww0IPM43cxc4v0DZfhEECpHbAzb8BdHtuGfyRx1LVkgjI+F7lg5/TGbYeppIW7h+a
	 oIbAMWLVJEK2779gEScfhdU1TE/AOGkBFmrgbrGVK3RerCtFOUpcKrq+JmqGXEABryksT
	 VQ+stM4jyIvhRCDvfwvUGpYjlP6swGipXWuad8rLOxR0SibB6l+xWX7WqeQ3GLf9Dkp+D
	 xw3QCLIyqqcXR63DHTtTdJeFB7JiiunwaoBZu39HE5NkhsNtL7doSNEbuqVrEoCaqbi7b
	 gepuAmdSTxGB2EvZ4nDZ/DTf27RYHVKY0zGoY722A7+Kh/pXPCeX9Lwd5ktf9Bdgzpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=f10BLeFp;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04DBD606A33A
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 10:33:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04DBD606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=f10BLeFp
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso99746235e9.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 02:33:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796293982; x=1796898782; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1uO/xwKfbjbbWUbV9C6b1tTxIm6TOCEGzU8Y2yuGjWU=;
        b=f10BLeFpxgpcETIhi3KCrrxOMYR4l6N+CboeTSWwx06qcxoNo4XqxNo0xwYWzi3QnD
         SkQbb2keWuN8RF7r9dXX3LWhe0ebWzrn/8R+NNLBIhKDDhMBGtkGb7nuU/GEwigKXmNd
         BqYay2WKqsVlPjyHrQ03ThNuMmP3AC5uVwsq/NQgVgpWqR3vvpkInEE6qyZu33wa8lvg
         Uwbl8YBK8+wTsQ437br6r/z11yW0TtWolpIC6xm3LHLuIOfikWsh1RzlW7xoTLlnWheO
         DDmbDNw0r/MJqfjEsj4uM1KxLCzDU5++px8jhVxbFQevJok5YUW1JA9LpPlTBZioV2Ae
         16pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293982; x=1796898782;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1uO/xwKfbjbbWUbV9C6b1tTxIm6TOCEGzU8Y2yuGjWU=;
        b=ZNdxgcusZt0HX1h2M3S1Z1f1VG76f31UyxpeaFsWpLqa1fbettVtNLM7RksMS13uJb
         O9lv+FRurLBqO9NZtkWSxDt1vpJq66h+LbKm5DjzTT9U48B9jGV03SJzSAEBQsoTr1wU
         7Le/Q0o81hugoqQmPpMBj4E4DOSnmdWzKIY86A+BZnMi0MAJN6H3g9Ls3+gNB2yzkm06
         G0DJhZsYoPPhp3x+AvcrI8D/l6BqvnNQFSAolTS9CkkDDcHDW6qsYxVq/qXo0eOR2XmC
         1ostu4z+mXkdA2nKxpzS59LBUwq81NzjcxK5zsyX+NUy43QgFGOTJz0+5W559zHrG2hU
         uETQ==
X-Forwarded-Encrypted: i=1; AL+hErHIJ8BdFNEl8XEUCs/ZMpvAlbTQbxvD2XntyrRb759Y4QgF6wTRUYjJ/2i0OHBheGsHkMkqXDR/Aqjf@vger.kernel.org
X-Gm-Message-State: APuU4Z/q+q1M58DLEJzTfvKO0DnOWB9Wv124o+YyoTXTc8syQG2DNZ1G
	OLPiwajtknkXKTKvLbfKtHJZQ/HClTTWC5UcAyZ0cZasUkZEcXPvDgDrdPHtci8K4q0=
X-Gm-Gg: AZFdTZfHV/BF2+ALJagSQV2Gx9cCFzSJogxvDUvPuVHRDvcYJfDuxK7KGd71CDvSj76
	dxJSKgYttpq0C0Btt4a591yg6+DFWEiJJBdD4smM4V8fhvsxdH+yeMH2hv8cN6R0kNaNFlgzgD/
	kk9Gv+bc5IhTsP6FcnGEgZsdujthaLfmJQyFEv4dZwVAi0ZAXOv0iFGaaB+2VtpIC6EIHn9BBjL
	/Q7Le8+VEhjJ/vKvC6hYatQk5UR5ZCQdfvbRopreGbDczMQrdOnPozC3vzWQPxgtQcmT5SMIG6a
	dZaEya4zLrSb7cb+CuFEtSD2wkgpgVfBDQ6jipjm3LKPA7TDZ2wKoXoqYI99WGuzz4og3QZ3L+l
	8T/48ulug/GtPEhO4aMBbzFvm9VgGSc7YouTSASoLChWVCoZe/OraDcfa4bhgT9+NNcYDCc55y1
	+PrGftO7Ib3VPl9ufihggo7lHdTFjbXRSsg7IFBIWAVzVwFYnLNziZfmnNADdPK2rGSiGAKM6ub
	hQCJrAG0rWcfK1JZodXR9qy0FJQEZ7tOIhbkgYxYfEUv1gjBtkriTpVvjTdTC/LDW+/2Ety/Z2T
	qS4L7fBduUaQJ7A3ipTiqSGxomiFcx0tIyFfwY5qX6rk2bVCAyH/HSOnylREypXCwtNQ1E4Bz2k
	A0rPtp7Ml
X-Received: by 2002:a05:600c:848d:b0:4ac:86c9:b09c with SMTP id 5b1f17b1804b1-4bb88811da9mr873965835e9.13.1796293982287;
        Thu, 03 Dec 2026 02:33:02 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0070470sm65185955e9.14.2026.12.03.02.33.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:33:01 -0800 (PST)
Message-ID: <f3c8e8a0-b2c8-4d91-8e6a-1299bfcaf5d4@linaro.org>
Date: Thu, 3 Dec 2026 11:32:58 +0100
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
Subject: Re: [PATCH v2 03/10] drm/panel: novatek-nt36672e: Fix the reset GPIO
 polarity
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
 linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org
References: <20261126134508.320700-1-vz@kernel.org>
 <20261126134508.320700-4-vz@kernel.org>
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
In-Reply-To: <20261126134508.320700-4-vz@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 14:45, Vladimir Zapolskiy wrote:
> The RESET_N pin of NT36672E panels is an active low signal, however
> the driver drives the reset GPIO with inverted logical values, thus
> the reset GPIO has to be described as active high in device trees,
> which contradicts the panel hardware as well as the panel-common.yaml
> convention.
> 
> Fix the driver to assert the reset GPIO to put the panel into reset,
> and to deassert it to release the panel from reset along with adding
> a gpiolib-of quirk, which enforces the active low polarity of the
> NT36672E panel reset GPIO. With the quirk the reset signal levels
> remain unchanged for dtbs, which describe the reset GPIO as active
> high, and device trees, which describe it as active low, start to work.
> 
> To: Linus Walleij <linusw@kernel.org>
> To: Bartosz Golaszewski <brgl@kernel.org>
> Cc: linux-gpio@vger.kernel.org
> Signed-off-by: Vladimir Zapolskiy <vz@kernel.org>
> ---
>   drivers/gpio/gpiolib-of.c                      | 9 +++++++++
>   drivers/gpu/drm/panel/panel-novatek-nt36672e.c | 8 ++++----
>   2 files changed, 13 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpio/gpiolib-of.c b/drivers/gpio/gpiolib-of.c
> index 8bc4562608e1..2e14173196e9 100644
> --- a/drivers/gpio/gpiolib-of.c
> +++ b/drivers/gpio/gpiolib-of.c
> @@ -248,6 +248,15 @@ static void of_gpio_try_fixup_polarity(const struct device_node *np,
>   		 * compatible.
>   		 */
>   		{ "sdw10217201000",	"powerdown-gpios", false },
> +#endif
> +#if IS_ENABLED(CONFIG_DRM_PANEL_NOVATEK_NT36672E)
> +		/*
> +		 * The RESET_N pin of Novatek NT36672E panels is an active low
> +		 * signal, however the panel driver and the device trees used
> +		 * the inverted polarity and described the reset GPIO as
> +		 * active high.
> +		 */
> +		{ "novatek,nt36672e",	"reset-gpios",	false },
>   #endif
>   	};
>   	unsigned int i;
> diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36672e.c b/drivers/gpu/drm/panel/panel-novatek-nt36672e.c
> index 85902338f10d..364e0855280f 100644
> --- a/drivers/gpu/drm/panel/panel-novatek-nt36672e.c
> +++ b/drivers/gpu/drm/panel/panel-novatek-nt36672e.c
> @@ -372,12 +372,12 @@ static int nt36672e_power_on(struct nt36672e_panel *ctx)
>   	 * Reset sequence of nt36672e panel requires the panel to be out of reset
>   	 * for 10ms, followed by being held in reset for 10ms and then out again.
>   	 */
> -	gpiod_set_value(ctx->reset_gpio, 1);
> -	usleep_range(10000, 20000);
>   	gpiod_set_value(ctx->reset_gpio, 0);
>   	usleep_range(10000, 20000);
>   	gpiod_set_value(ctx->reset_gpio, 1);
>   	usleep_range(10000, 20000);
> +	gpiod_set_value(ctx->reset_gpio, 0);
> +	usleep_range(10000, 20000);
>   
>   	return 0;
>   }
> @@ -387,7 +387,7 @@ static int nt36672e_power_off(struct nt36672e_panel *ctx)
>   	struct mipi_dsi_device *dsi = ctx->dsi;
>   	int ret = 0;
>   
> -	gpiod_set_value(ctx->reset_gpio, 0);
> +	gpiod_set_value(ctx->reset_gpio, 1);
>   
>   	ret = regulator_bulk_disable(ARRAY_SIZE(ctx->supplies), ctx->supplies);
>   	if (ret)
> @@ -544,7 +544,7 @@ static int nt36672e_panel_probe(struct mipi_dsi_device *dsi)
>   	if (ret < 0)
>   		return ret;
>   
> -	ctx->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_OUT_LOW);
> +	ctx->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_OUT_HIGH);
>   	if (IS_ERR(ctx->reset_gpio))
>   		return dev_err_probe(dev, PTR_ERR(ctx->reset_gpio), "Failed to get reset-gpios\n");
>   

Acked-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
