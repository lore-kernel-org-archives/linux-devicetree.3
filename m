Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198257;
	b=Hyfeg72Mqx1qkqp/St0h3S1FUDfZOs/kBOCA2b+PnU7WZyrafAPyPDJ/xr27ZiSDz9Nc
	 dEoOqG+8tlNaVYzlP/y98iTOZHEMRPz6b78z5vTXkobB2dxdz6pgoUmuSJYs8U/b1EZ9p
	 1N6huckGT7h8jntMNoHv+9Z8YZaKZCSyEp86fKzxujBhgs3qeDMqQICM/xbSrjuFqxCQr
	 aKLJ0IX/Tj4IkgdlcvBaJznkcdAcds++lkPfXuQdqCrIBnGFlwKOxWFzH+DA5l4WKpTQh
	 BEll2yndgeRQxkCg3AfiZ9vPCbj3kTnR2i4Ds2wOM/fduU2Ud0tF3Cl85d1vmVc7awg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=IX8dPy3S1H3HNP5bfed1w5psNnmlGrwyQRXcNyheXN4=;
	b=e0MJ4tzE0gtCHMmcO7NcahEssLIYOTWy556Ldw6+wDIc/H+pkb1KfzZ+63rRV8eDACwd
	 61cXtcbz0SgCATpN1vophMAh+t4SrF71UVK6t0L4Uygu6wgbWJCACKrhzKmy+lzL/LpLK
	 3RwyRnIXedvFdW1zWd2HcglbYg+tgYM2X+xKyi6n6SviKVKPl4cnmrYTxRmzGY1mCU0in
	 PfkXxwXbsTa+9E7Mngt/akuGuqQzjj/3dK63uWdp2iIzSfrZETzVmayM8FOUXdR0nCaE+
	 XKPbl+7jdelx/Xl20fbwoAiuTPo0KShgPHWvnQnFkJhzwLTQ+xaU6Z1ZGVGBvX4B7Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XLYI9IwY;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4694606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 07:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4694606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XLYI9IwY
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso2273152f8f.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 23:57:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796198255; x=1796803055; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IX8dPy3S1H3HNP5bfed1w5psNnmlGrwyQRXcNyheXN4=;
        b=XLYI9IwY2zHYyiUXj/Iqt3Bwy1rhClPX3xgzy670hkSi+yV5p5VDMVs9aWgMQ+1F+6
         MiMP0Dw/FwbQOBXfJwlAzyaM6l4T+Pp3vDVZN6AtwRKk4AWxZgx+Zq+SfEB90N08uEVo
         dz1rZIGlC8nnBFIipUu0GecZLUXvhBPhCLIlsPvrZQdsq13NGaJk4hw2tqPmOh7j8f5Y
         2SBb7Vc03NP3rZ+lZqJLXBmNHjw7KQ5DcCQAj2CA/tCX8P+ueQWcvNB2o/rq9Gk73qPq
         qVwGeCO8Ham1UGDdwBFAaCUGwRJj52JDHaIbWuPm7XH2jTuBT/wx8S3yEO5osQw8cisC
         ZeWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198255; x=1796803055;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IX8dPy3S1H3HNP5bfed1w5psNnmlGrwyQRXcNyheXN4=;
        b=ZJJWCNT4tr54qdIb70dmJF/vvmSGPAovn2AiHrd6sav5x2Ne/QbUNBJi8+vT1JiCaF
         Le+DXNhBnCNIsFrC7sKsmAT6d5R7H1hkzsCHqa/09GuGCGWC0XoVlTFcd5gLaTPV4Mus
         uZyBmjlb3Zdb0ctmiFwAMNecuWwQ6B2tX094KXt+UqRBTMQyhx9489sB+aJcfAysryk5
         ZZa30gfg4yosTyM4cR2KzCQAAFreem3vCKtefj6dRB8TfYmK9aoaeytOEy6eiCGTisX9
         cL1J5ljInOvrhAbRtNOfkHcJPoQFLYz8KzjIrTXUbdN3KP5eUN1dKxXXD+IcfytDzUAD
         oKSw==
X-Gm-Message-State: APuU4Z8CKD/Lrx9kEL2XLwRbc1Uz7L93O5iysS7FqDwp6r0VBxa6Vo2X
	yL1P9jPPCfFIXUNOZZAIL4/mlVA4u4bhGenQSGc1tgjaI/ZXtSjOsK+AWBB7/9S5EhE=
X-Gm-Gg: AZFdTZfT4gcqKa3WWmk3kI6zFToQG/4wp1eB6xf0GFwJrrhnFU/tGyVoZaN+YvZw3Tn
	wQxHrlHnByOr6yjyCLm8Xj12qUiReoW/G9Pu4i0jFmDdEqtcc5tUBZW+G5rXise4yAS0mAdzUmJ
	IRE2VkfILoZjOEUcuGAb9HO0sEgVrRVXK/eNIrHogqYaakVsXLVKhMkJmms2mA0BgrgikNc5dvd
	b7RrMNa3+u8VOFvIC4+e57n6yKbwYu9+ZxCaMVhhQUUe9adsWNO05HXY/31267ianz0eG+1sZvZ
	3+vBIa4Jvhg6Wu7iQVCgKcDqhCOjQPZoLZqG0spjMgwrUvKj5JlexdHz7tTSwii4Rekxx9bch6L
	3IzPtVadpTrZ8ntjeyghDdWsbMghrq0IzUdmDwgQWKYGklusMPzsiEha4Qw7rtpFqY1Oo76+IEs
	6BM8IKzeFPjkMbWX/Tfh/Wxp/t+ODxUgItXIcVq9No+NcawKRDumG/GpaBvtyTt+WtHVICqScZ+
	xfkKhjQz/OfMXc+RCIvN3QMswK/xI7mMTUgW5B12qQxzEYYSNKVEJr70mTf0/CAmmQIS1vpY2in
	NDigARc+78XxyNtO7i5DhQVzp2fmYdhQXgT42GMMNOS7I37fnUi/MtkzNOEUqCBsh+ycF6ByQRj
	tasuW10Gr
X-Received: by 2002:a05:6000:2f85:b0:4a7:557:fcc with SMTP id ffacd0b85a97d-4abb8ac1227mr67116966f8f.53.1796198255016;
        Tue, 01 Dec 2026 23:57:35 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:70ee:b799:4e14:5156? ([2a01:e0a:106d:1080:70ee:b799:4e14:5156])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c340df4sm85816870f8f.55.2026.12.01.23.57.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 23:57:34 -0800 (PST)
Message-ID: <07f3e282-f83b-4c89-9ec0-6887f63c1882@linaro.org>
Date: Wed, 2 Dec 2026 08:57:33 +0100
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
Subject: Re: [PATCH v6 02/13] dt-bindings: soc: amlogic: meson-gx-hhi-sysctrl:
 Add #phy-cells
To: linux-kernel-dev@aliel.fr, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Ulf Hansson <ulfh@kernel.org>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org,
 linux-pm@vger.kernel.org
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
 <20261201-meson-drm-create-hdmitx-phy-v6-2-5ccdf57a6cf5@aliel.fr>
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
In-Reply-To: <20261201-meson-drm-create-hdmitx-phy-v6-2-5ccdf57a6cf5@aliel.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

On 12/1/26 21:12, Ronald Claveau via B4 Relay wrote:
> From: Ronald Claveau <linux-kernel-dev@aliel.fr>
> 
> The HDMI TX PHY found on GXBB, GXL, GXM and G12A SoCs is controlled
> through registers of the HHI system controller and has no resources of
> its own. Instead of describing it as a child node, let the HHI system
> controller act as the PHY provider, so that the HDMI TX controller can
> reference it with "phys = <&sysctrl>". The PHY itself is instantiated
> by the meson-gx-hhi-sysctrl driver as an auxiliary device.
> 
> Add the "#phy-cells" property (const 0) and forbid it for the other
> system controller variants. Add it to the example.
> 
> The HDMI TX PHY registers differ between SoC families, so the driver
> needs to know which family it is running on. Add SoC-specific
> compatibles (amlogic,meson-gxbb-hhi-sysctrl, amlogic,meson-gxl-hhi-sysctrl,
> amlogic,meson-g12a-hhi-sysctrl) to select the PHY variant.

There's multiple PHYs in the HHI register zone, you can't consider the HHI zone
exposes an HDMI PHY and keep the dsi phy subnodes.

I disagree with Rob, the HDMI phy subnode is a continuity of the
actual bindings design, the current solution is wrong.

In subtance, HHI is a "system configuration register zone" which is
mix of registers for core system functions like clocks, power domains,
DSI analog PHY, HDMI phy (and plenty of other core registers).

As of today, the bindings is:

hhi: system-controller@0 {
	compatible = "amlogic,meson-gx-hhi-sysctrl", "simple-mfd", "syscon";
	reg = <0 0 0 0x400>;

	clkc: clock-controller {
		compatible = "amlogic,g12a-clkc";
		#clock-cells = <1>;
		...
	};

	pwrc: power-controller {
		compatible = "amlogic,meson-g12a-pwrc";
		#power-domain-cells = <1>;
		...
	};

	mipi_analog_dphy: phy {
		compatible = "amlogic,g12a-mipi-dphy-analog";
		#phy-cells = <0>;
		...
	};
}

There's no reg, because the registers used by those functions are
not linear for the clocks and pwrc, and even if the phy registers
are linear they are in the middle of the clock and pwrc registers,
this is why we omitted the reg property.

The HDMI will probably be the last one so it makes sense to document
it the same way as the mipi_analog_dphy

The alternative would be to add #phy-cells = <1> and expose the HDMI _and_
the mipi_analog_dphy, but this would break DT compatibility with older DT
using "amlogic,g12a-mipi-dphy-analog" as the mipi_analog_dphy provider.

Neil

> 
> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
> ---
>   .../soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml       | 17 +++++++++++++++++
>   1 file changed, 17 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
> index 285edac4c082..f277e22a98ff 100644
> --- a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
> +++ b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
> @@ -14,6 +14,9 @@ properties:
>       items:
>         - enum:
>             - amlogic,meson-hhi-sysctrl
> +          - amlogic,meson-g12a-hhi-sysctrl
> +          - amlogic,meson-gxl-hhi-sysctrl
> +          - amlogic,meson-gxbb-hhi-sysctrl
>             - amlogic,meson-gx-hhi-sysctrl
>             - amlogic,meson-gx-ao-sysctrl
>             - amlogic,meson-axg-hhi-sysctrl
> @@ -36,6 +39,12 @@ properties:
>     phy:
>       type: object
>   
> +  "#phy-cells":
> +    const: 0
> +    description:
> +      Present on SoCs where the HDMI TX PHY is controlled through the
> +      HHI registers. The system controller acts as the PHY provider.
> +
>   allOf:
>     - if:
>         properties:
> @@ -50,12 +59,16 @@ allOf:
>   
>           pinctrl: false
>           phy: false
> +        "#phy-cells": false
>   
>     - if:
>         properties:
>           compatible:
>             contains:
>               enum:
> +              - amlogic,meson-g12a-hhi-sysctrl
> +              - amlogic,meson-gxl-hhi-sysctrl
> +              - amlogic,meson-gxbb-hhi-sysctrl
>                 - amlogic,meson-gx-hhi-sysctrl
>                 - amlogic,meson-axg-hhi-sysctrl
>       then:
> @@ -80,12 +93,14 @@ allOf:
>   
>           power-controller: false
>           phy: false
> +        "#phy-cells": false
>   
>     - if:
>         properties:
>           compatible:
>             contains:
>               enum:
> +              - amlogic,meson-g12a-hhi-sysctrl
>                 - amlogic,meson-gx-hhi-sysctrl
>       then:
>         properties:
> @@ -104,6 +119,7 @@ allOf:
>             oneOf:
>               - $ref: /schemas/phy/amlogic,g12a-mipi-dphy-analog.yaml
>               - $ref: /schemas/phy/amlogic,meson-axg-mipi-pcie-analog.yaml
> +        "#phy-cells": false
>   
>   required:
>     - compatible
> @@ -124,6 +140,7 @@ examples:
>           sysctrl: system-controller@0 {
>               compatible = "amlogic,meson-gx-hhi-sysctrl", "simple-mfd", "syscon";
>               reg = <0 0x400>;
> +            #phy-cells = <0>;
>   
>               clock-controller {
>                   compatible = "amlogic,gxbb-clkc";
> 

