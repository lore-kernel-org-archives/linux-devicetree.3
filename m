Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294047;
	b=bihUyi/XXH7sdqYRs08/kg84CeN2GT9yFFdp2U4hRDJrT9awLTFhUQYnGnAXyHup44Jc
	 pW8cjkbL02aVq8rte02Blbgk9kfz6D/T/ko2Hik3K9T2zPp/J2gn1ungx+lQyDYaZS9Xx
	 2PA5o1r+KusTL92ERhU2JAST70XFPR1dI1D8aGAeAXVoglnOVlsWZvj+Ptn3HXQlNnDX+
	 mr2nbnzFLs9nISezdVguuMKtSkTjv1/CcEk1yM7tlQ/uwu3TmL5bk22JxaSFbNKo8tmRk
	 XnfyqBbxgIFbYHCvTpcY8t0rxQmoU+caMNa8ew6/6qhIeVmddtjkRWvLvgUnYubSrdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=GxDH7MXX+KRLNIwOG0JZuNH0wT1jsHCOnJzUAad9+mE=;
	b=bmgluFFb4CRkW+hufBfhaaBPZEsZynAIZ34C1UJ7gZbGARnfFOEbVl8lHjNl3uoajlQK
	 EZihLaX7+o1hfBhgILkuj0VXGBJvTj+E5lnhP2Yj518pnCnGFu1TIF+d7uDljKZQ45WwZ
	 btibKnSGsnGl7NL9MGFcvh0djefqHW0ZrcQk73XP6+I5bC+ld9T7oMcQ8w1jLyDu+AHJm
	 2AlIXEJT6xOMGZ8ZJfXpmgkv0a+RGTXj/ofI/Q/RncQzOTy23Zuj3eWtarBkh6zqv3W4w
	 xDOj8DRBFnF/MMj0Wf2s/rMQjKuw4KrYRC15ZVDPYeyEQ8k0wI8j6rUYoh2SKDuebZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mscEZbnw;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F6E6606A330
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 10:34:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F6E6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mscEZbnw
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so112925665e9.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 02:34:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796294046; x=1796898846; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GxDH7MXX+KRLNIwOG0JZuNH0wT1jsHCOnJzUAad9+mE=;
        b=mscEZbnwvUcAqm2bjgjlkNY2oEHNElAlrZDRntpUZH6G9eyzihdBtjEiBezH0h49D+
         9AZFkio7jocevnkur5hoGkjh2q3PWf5LwyDZMmTfd81nS8rYY56/yRa2V3xSCtHleEkJ
         thfQ4sAeLwlOwo7bdVGWcKeMECqUGLChEwXAbLJrqutkXqMvLGCH3wBgYjVrj9F7mhZ7
         36m1tx64QGVzloy6c0TDDQ8bfKiOzGmTrX6lD4vtl8EMCpkxxnQYt4kauuyazLJ0YuLg
         bgcZnpsAGWfXDyVUewVAXFi4mLc+VozMS1FoPhf+pEoeFtPJ1HKDcwyjCTtf8RI0wuth
         y9Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294046; x=1796898846;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GxDH7MXX+KRLNIwOG0JZuNH0wT1jsHCOnJzUAad9+mE=;
        b=l7FHmXybhDboQTmYLQXglko7zZm3m5adLdeH3xPt8GuIs2phqlVDWky1shtu02IRNv
         i786GPhKsXQCNbXFBmOA4lGDnf/HJzKtNvaNkupkVha+PVyUZ6l2cNHW6KSkj+P+cKF6
         eQdNkoHn0MhDxMwARNPDZipqUn7iqpmSFfo7GKrT0F3MKfn86hcfCkZHQxQPBI7KSDcU
         5hpoKFJsqGFwpU6yqatdCyizbnJPIGVYZZqH6OzJUFkrLmaKdeVRAqUyN4kWa3qXca1z
         QgmZDkW/wVC1eL+7n7NQVo4R4qBCac7FhvLBYH20dIYfIWjLL4Mp1d5ljsuviRVrpaj+
         8eIw==
X-Forwarded-Encrypted: i=1; AL+hErGpC9Nky/p8fhUuMPxT29XecPZzvtstTtSaeg9cJ70y+b8J0raPJV45Kq8hPNJUUmKTJh0JpQZRQQ74@vger.kernel.org
X-Gm-Message-State: APuU4Z+F6iJCTZnYQQDqB/c9yBZ5dLG1Z8kGm7JfO+wk/baQZ9vpFEMC
	95/mLc2MsF5HW+BoBOScAqLBTx/ryzVBSjmbp68y6DI5AceSnu8OAB0fPKc17TqvFmUlbr0EsDI
	D4l9IYERXBA==
X-Gm-Gg: AZFdTZd6oWoJ1eJKYnlWx7rX1n+rWbUjbOlg9pDdutY+KQ/l5mGCYogKwuF0bFXtOzX
	BUskGtg4jOqfXiTt3nf+NQDRx4CYLM5rAbmNrODhRltxceH4BhyXa9OrAKx8qqg6/qhd7QBYnFR
	NoGqhhW5bvPR/hT0Gsv4pYHJ5HUVcGL2pivcKzAWTC6OFDvNJvp15l8YH/C+TjDBoxA6wFbYLtN
	kLAuIJuMqK/A8JbEJEQt/xTzmetZgYva0rYhKck4sA7L1uJNwctKH+n8Ynu/rjrAX0Bl4CtpzxL
	kXUjLHSIuGSseu02o/TFbhvvQSZsohzIl3e3R9/0dcvGsALbxF4jUalEm7KqWJRE97Piw5tRnjr
	uu8kCygoZEKOlaXElNDFgMDBmI0xyMxkH8poxqqlhZ1Uh1EDtV0n/kiWcGu3y7TT/TPSDpNgc1N
	B0Hy0662klvJkGENHfDg/sqdW8Vpk+HYLO8DFZu97/POBC+PE17dtJfq8d6DM+guXPtVskoE0Q4
	VhggGiT3ViooWg6CsPR9/7wF9J7C2s7bFwVH54kTZtLxr34iMZ1wk/bKhtsH/1Ei51JvrxHkl2O
	o9NmVU2Bp2CqK2NNBAzC0VeJIsbKvU8BRGlFNldE3xa3JBRBeZvc9+rp0GPEijArxp4065xnEie
	8LNxbPx4/
X-Received: by 2002:a05:600c:4e0d:b0:4ab:e27d:e241 with SMTP id 5b1f17b1804b1-4bb88922c6amr778931035e9.15.1796294045663;
        Thu, 03 Dec 2026 02:34:05 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0055020sm125726725e9.4.2026.12.03.02.34.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:34:05 -0800 (PST)
Message-ID: <7c12c08c-da1f-4467-957c-24389d093966@linaro.org>
Date: Thu, 3 Dec 2026 11:34:03 +0100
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
Subject: Re: [PATCH v2 06/10] drm/panel: novatek-nt36672e: Verify the number
 of D-PHY data lanes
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
 <20261126134508.320700-7-vz@kernel.org>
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
In-Reply-To: <20261126134508.320700-7-vz@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 14:45, Vladimir Zapolskiy wrote:
> The NT36672E panel in the MIPI D-PHY mode is connected over 4 data lanes,
> a mismatching device tree description results in a panel, which won't work.
> 
> Get the PHY type of the DSI link from the PHY of the DSI host, and get
> the number of data lanes from the DSI host endpoint to check the match.
> 
> Signed-off-by: Vladimir Zapolskiy <vz@kernel.org>
> ---
>   .../gpu/drm/panel/panel-novatek-nt36672e.c    | 37 +++++++++++++++++++
>   1 file changed, 37 insertions(+)
> 
> diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36672e.c b/drivers/gpu/drm/panel/panel-novatek-nt36672e.c
> index 4836751b7d5d..cc3f4d251f55 100644
> --- a/drivers/gpu/drm/panel/panel-novatek-nt36672e.c
> +++ b/drivers/gpu/drm/panel/panel-novatek-nt36672e.c
> @@ -5,14 +5,18 @@
>   #include <linux/gpio/consumer.h>
>   #include <linux/module.h>
>   #include <linux/of.h>
> +#include <linux/of_graph.h>
>   #include <linux/regulator/consumer.h>
>   
>   #include <drm/drm_mipi_dsi.h>
>   #include <drm/drm_modes.h>
> +#include <drm/drm_of.h>
>   #include <drm/drm_panel.h>
>   
>   #include <video/mipi_display.h>
>   
> +#include <dt-bindings/phy/phy.h>
> +
>   static const struct regulator_bulk_data nt36672e_supplies[] = {
>   	{ .supply = "vddi", .init_load_uA = 62000 },
>   };
> @@ -536,6 +540,30 @@ static const struct drm_panel_funcs nt36672e_drm_funcs = {
>   	.get_modes = nt36672e_panel_get_modes,
>   };
>   
> +/*
> + * Get the PHY type of the DSI link from the PHY of the DSI host, MIPI D-PHY
> + * is the default, if the PHY type is not specified.
> + */
> +static u32 nt36672e_get_dsi_phy_type(struct device *dev)
> +{
> +	struct device_node *host, *phy;
> +	u32 phy_type = PHY_TYPE_DPHY;
> +
> +	host = of_graph_get_remote_node(dev->of_node, 0, 0);
> +	if (!host)
> +		return phy_type;
> +
> +	phy = of_parse_phandle(host, "phys", 0);
> +	of_node_put(host);
> +	if (!phy)
> +		return phy_type;
> +
> +	of_property_read_u32(phy, "phy-type", &phy_type);
> +	of_node_put(phy);
> +
> +	return phy_type;
> +}
> +
>   static int nt36672e_panel_probe(struct mipi_dsi_device *dsi)
>   {
>   	struct device *dev = &dsi->dev;
> @@ -598,6 +626,15 @@ static int nt36672e_panel_probe(struct mipi_dsi_device *dsi)
>   	dsi->format = ctx->desc->format;
>   	dsi->mode_flags = ctx->desc->mode_flags;
>   
> +	/* A MIPI D-PHY link to the panel shall have exactly 4 data lanes */
> +	if (nt36672e_get_dsi_phy_type(dev) == PHY_TYPE_DPHY) {
> +		ret = drm_of_get_data_lanes_count_remote(dev->of_node, 0, -1, 1, 4);
> +		if (ret > 0 && ret != 4)
> +			return dev_err_probe(dev, -EINVAL,
> +					     "%d D-PHY data lanes described, 4 required\n",
> +					     ret);
> +	}
> +
>   	ret = drm_panel_of_backlight(&ctx->panel);
>   	if (ret)
>   		return dev_err_probe(dev, ret, "Failed to get backlight\n");

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
