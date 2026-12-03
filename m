Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294374;
	b=M6i0pyBH0YbBtbwMEUSJJLHQ/3vHseo4m0w9e1gCGDQZx0UkN4a+FAjSYwGRdasS4uaX
	 qeM49gptg8RC/xnEJ8k45NIaUo7q9KVXPi1cFlBrVYjjhSnB2eNxMZRIAHYCjrSEUqFgX
	 Jhua9QC/GsH87J1DDAVvj3GjRB728QwEYpfAjWpuHnk3ZCm8iMzBQKK5Q52gxZBhVjYaM
	 0Jr58x5akpyvXHH7TNW2cX0cQKMsuGIItjzNB1GlEzVT45hDYQLBfp8KkmIACtk1Y5R2m
	 wVeUW4071oiEBXHR7HwMOUee0A1QnANq6exhSdplbe0wUQDlngMcYzb8QMGjDvW8sxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=rL8i6f9DVZ4DOqTx7LGohGWOjHb8gB3K7zSvbcVRknA=;
	b=bPtvjxFoOLpg54G+6xsVfK0uMCE7RWwsZlSCKOoLi8wQDNPDE0uosze3hXTm7rRqOIB0
	 3fVbHMJmp1SLGEKEqYlHLBZhy3/NhgGN0fwuPDm6BsdkLm+CfJlKCGnUA6FI++W04Fy/f
	 gUdWtHaPc4xD9+UsIbpAwkJHmehA7kcz5/6UFyQmyIhZvkSXiO7zO6cuPUL3w+lJPf4wy
	 8tX9SBGZGNxVuUeeH+DZzAt7/85s87xoXndgZdjTO/f93EdLPgjyml0XbjnGBBWTkXX3h
	 +objkGe7CGcyIFx54QP+kfCcBxVPt++ZFCDxCWDulLikkGUmopBtwDT0n8oJ8qL46eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=UPdCmt8q;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49820606A339
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 10:39:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49820606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=UPdCmt8q
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso171020895e9.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 02:39:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796294372; x=1796899172; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rL8i6f9DVZ4DOqTx7LGohGWOjHb8gB3K7zSvbcVRknA=;
        b=UPdCmt8qWTlXQxga3nL946HenpdpJCnMFhxOfDrG57FygItaEMHh+YWoJRp2n5c+NC
         pEl3ZpPBpCoec3wBBkF3cVxrmD4YYX9WMeOm8TwAxRszJnN+S4cFgSLVKPh2dsjNasVm
         zjL624ea6/LuoUB/Po12kZgmoFXpzZN4vDUP9KQa4gteC41hV6HY4si4bha7GsMT5M8s
         5lu5F2/hW2jfAo8D9f5aRJMNYMDt+XNxcviVwDlJNpTg7+V3rW1QRlXJIGrapjVZn6Gp
         EfhEGJ2BW9we1jTFvlN3CiQMIEJnuzLbVTGbEtpzJNxzys3ZFiQlycCg/z9grX0FHtyS
         u9zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294372; x=1796899172;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rL8i6f9DVZ4DOqTx7LGohGWOjHb8gB3K7zSvbcVRknA=;
        b=uunon2puDhVNoZevuPfSsu/ioU/vn4//N0FNBHWn5NSMKfAflZsfGYlGIv5AYzpJb7
         XN/8uEsmHfJH77ZK3GIuqZQmintqUGsJu16sfW2jp7MqOl7VlGeZEcavh33FKdogzp3U
         6Fnujmd9i8uiiA1es4ZV2PJlasu9lLpzyQ1eJ1CCtCmT+Dx6EXvlW4RPqiYHyTlKdFNO
         lCvgV5jtzd3X+wNlBP8UpSobZxuNxJrAmnk/m4SY/H2GrtgC36V8RuFRKBIV74UO+TmK
         Zm37so3qakc5nrYB+azjHwtbKr+JWCWCgdsKPN9QcJvwl79KMZjAm3MKlMskg7Vf2yrq
         jmCg==
X-Forwarded-Encrypted: i=1; AL+hErF3XYJCpGmV0Yb6n1RU/VSJuzdojlaZq1J3WzYlZ2+PwfiERNzjqjeFBZOoD2S2JoSvR9CEw9D91Ywt@vger.kernel.org
X-Gm-Message-State: APuU4Z96BaKlfMCrhp4UcNP7rmSsCJRrADrTRDUzBoDRIiteq+oQXMxI
	O3qSf+UAjt3hBuAAd4Tsufl7qq6eD61AzliE3CptcGstrmIOQ92W6iDVl5goKGs2kYM=
X-Gm-Gg: AZFdTZc2H75WQSvggD+OUlMqDPEPNw+fVBGfA9viKGaKqjIFY54ZVS8ViZF5L2Jw4LY
	fjE0z4zTYtRRCg6yRrEnxxZH9b7quif/rJ+GZ3Ju23I3h9brZaYmJpDwDHTBiT2bJEQwv0kliR7
	kuCC4svw8L632yxhjdmdir6nIOEvbW2YYT2WvmaSn3aLXYuGxU0lX8tIminAu+omMr/O7uqE/g3
	n+4hE8flC4yr3sS9LAiLSqyPh0lgLyamOhHTCZrWZQkB9NlsBHk73MgaRIf7fq/qE/hgyCrPw04
	J5dWaG4WmtFmmCik03RfeJ/YXrWiTqHSlYogeKRqS/s3DGiqxBpgEWPYCjm0r57mIp6SPa+gVzA
	zbPR/wa8UTwRHv6mB0HSD4l/F69t7gU/9+I7PpUGECi2dut5vN0zLzodbmMMGcZ9wKGxGKul0/V
	/fgeBfAt2eVU1L8kGBG7Shv3Pa2NjBetbNBE0TVjlsR2ItF6MlrpZjWljdPDEwXbe/xaM5hKKhK
	ltJQ3Pf4O3jCYJwQ44UUxYrj3sqlJvl8Uu7jIZ5mx5oKk5xXMSCh1OPsz5rKVDapkLg+QKHNnoq
	QETnPV/rPW6qyTlZlVhM48dvwS1qBAPQn4nxQnDl25Vjd5uuw+sVTW1jq0/2dC/rLo0eDO6UUHY
	i/yCf7xZb
X-Received: by 2002:a05:600c:5246:b0:4a7:9006:b176 with SMTP id 5b1f17b1804b1-4bb887fe892mr892634395e9.7.1796294371548;
        Thu, 03 Dec 2026 02:39:31 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0066657sm52104925e9.11.2026.12.03.02.39.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:39:31 -0800 (PST)
Message-ID: <87f9f71a-97f5-4d3d-8e90-c1ac8f579a74@linaro.org>
Date: Thu, 3 Dec 2026 11:39:29 +0100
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
Subject: Re: [PATCH v2 12/20] drm/panel: td043mtea1: Attach DT backlight
To: "H. Nikolaus Schaller" <hns@goldelico.com>,
 Linus Walleij <linus.walleij@linaro.org>,
 Bartosz Golaszewski <brgl@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
 Daniel Thompson <danielt@kernel.org>, Jingoo Han <jingoohan1@gmail.com>,
 Pavel Machek <pavel@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
 Mark Brown <broonie@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>,
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>,
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>,
 Russell King <linux@armlinux.org.uk>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
 Helge Deller <deller@gmx.de>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, Peter Ujfalusi <peter.ujfalusi@gmail.com>,
 Jarkko Nikula <jarkko.nikula@bitmer.com>
Cc: Jessica Zhang <jessica.zhang@oss.qualcomm.com>,
 linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-leds@vger.kernel.org, linux-sound@vger.kernel.org,
 linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-pwm@vger.kernel.org, linux-fbdev@vger.kernel.org,
 letux-kernel@openphoenux.org, kernel@pyra-handheld.com
References: <cover.1795505160.git.hns@goldelico.com>
 <163581590b662ebc7a12ccac3cc191b9a3ed4240.1795505160.git.hns@goldelico.com>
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
In-Reply-To: <163581590b662ebc7a12ccac3cc191b9a3ed4240.1795505160.git.hns@goldelico.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/24/26 08:25, H. Nikolaus Schaller wrote:
> Connect the TPO TD043MTEA1 DRM panel to its backlight described in
> Device Tree by calling drm_panel_of_backlight() during probe. Without
> this association, the panel does not control the DT backlight.
> 
> Signed-off-by: H. Nikolaus Schaller <hns@goldelico.com>
> ---
> 
> Notes:
>      Changes against V1:
>      - Explain the DT backlight lookup performed by drm_panel_of_backlight().
>        Commit-message review assisted by ChatGPT; code unchanged.
> 
>   drivers/gpu/drm/panel/panel-tpo-td043mtea1.c | 4 ++++
>   1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/gpu/drm/panel/panel-tpo-td043mtea1.c b/drivers/gpu/drm/panel/panel-tpo-td043mtea1.c
> index b18af526b54c5..cb2fa393591c8 100644
> --- a/drivers/gpu/drm/panel/panel-tpo-td043mtea1.c
> +++ b/drivers/gpu/drm/panel/panel-tpo-td043mtea1.c
> @@ -450,6 +450,10 @@ static int td043mtea1_probe(struct spi_device *spi)
>   		return ret;
>   	}
>   
> +	ret = drm_panel_of_backlight(&lcd->panel);
> +	if (ret)
> +		return ret;
> +
>   	ret = sysfs_create_group(&spi->dev.kobj, &td043mtea1_attr_group);
>   	if (ret < 0) {
>   		dev_err(&spi->dev, "failed to create sysfs files\n");

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
