Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603755;
	b=UsMeP49t+ZO2Zn8hOrGhfabjs8/xLEW0GJLDBQSGWG3fygsCgLgq8PmT7fanxsTIlalR
	 KhwLP0LYUFLMvquZJziK5IaCDjm5gA8AshP0c3zx7GCJmfZR9eOasRdbRdafoKv/PVFSZ
	 7ot/X+WWylH0hcULcXlkJiJ63JLzWqdNyAdYJEjAO3M/Mrq//kwROSnUxrXv7ezBIYind
	 Kf3HfzrfIBTHvbJWwzc5PUL5l17v06M38YNYq5UIB+tq837DXuvExAx0+UO1eNNhczuEm
	 B0PM8BxyzD82kR8PiHQxjgeHl4H8RcqviAa7AeJHLxbI1oGLPIKuzVJVOklKDab65Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=HafWrEPIzYNkxaZHfpzu5DmInvfVVTBQzd47yLi7+4s=;
	b=SQ/lKlJ8D5EUkX8DEDrKjWQvgvsLXQ+1hvV1KAEnbtFMkUAwWhjBg0g7ZR471qMz0/LF
	 Von7XkBoXuk8Rrtua5URHy2NiHjmb7dkbJV++u08pLoXlU+N56DO7rMFOauFpq7w6oQ8s
	 4GZu7s8t/M8qQN+Sdbs67uJjJQW6tejUuJTfQhQ1QhuTnsQznAPPSJbQTekSgCcFzJwqd
	 yEICDVS+CH7pa86NePNHhmASIORc1YYKkBpEMj8uYPtWnD2KOlNCwG7t2OhG7RSTfeknK
	 DbiHVrTp6zqeKm3QsBHmnROxvVx/BZWTe1X6Z9qeahHSAVNsLVJ3XtMHgqODNz1xbtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Tyu4n0gv;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76AE5606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76AE5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Tyu4n0gv
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so7057605e9.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797603754; x=1798208554; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HafWrEPIzYNkxaZHfpzu5DmInvfVVTBQzd47yLi7+4s=;
        b=Tyu4n0gvEvgDiWwwaVXvx6hOXhHWRaB2XZcok+g908vDKPdS+RjyEpjdgROH/4NpFe
         w0sz57QXibIRfjYQrqlAu+G5czlIeYhQlWbc7hTPj2XS9ovPl9X+5RsB3tib+Dy/M13M
         LbNdu3pxVzu2ypmNNiuYPO9osyGwaCMopHDGWFYCX0neRGOBRpKjOD0cjEatbLng7VyF
         M0Fgl6haDb+6oCjtefi3QEsD73v3CPpsgVp/ngR1pHdihm68GZVdTIHwYZ7Z8nEvgRMt
         iwv85uvdcAyO/bgmTdNH3Ny/IjfUqb2yHq6e/Ae5aO4kkWZm3aQL6sDA8lg7GsWN9xm9
         c5GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603754; x=1798208554;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HafWrEPIzYNkxaZHfpzu5DmInvfVVTBQzd47yLi7+4s=;
        b=J49c+Moku777N1ZfQ2qnTlHo7kFuWiMn680TQmWBwJ71Nm25uJx58FTLXUY6c+Ijjv
         Blx5Gcbnk+GNivSstDUKi4WZebm7NHudvPJebfFh6M5Y/vtXFUUPhG5/+AZIVJ8GFeiQ
         QVvnuanp77eWlaU+Ou0Az1UjGh3oVgcCZmJUtNsVYNajeIkTDv81j2MguDzgBzNqfQhP
         WsOFenDL0Y7UbAT0NXTYqjMzIsms/iQrUXelQ3uYTFkFCCObzCi2RIvyN2lWNipRjiB3
         xhZWJ7aN/bqhq4vvrRi6fWtio5N2VUQ4TXOCeqbxSR2tyK/aSRox2Ul2ibZiVt3udre/
         l/kw==
X-Forwarded-Encrypted: i=1; AL+hErGndvzR6bxlA4hTIqDU7EVQm4TuFuduGxOicDwwJHRq/TDZaKdB1MtWoI9cCv/E/EbQSErDONd1tFDr@vger.kernel.org
X-Gm-Message-State: AB4q+uF8GKUj8OmIPGkPLcW+jtX9h8RUuXp3zxIV6UGpGCU5Z+X0w9h6
	ke/TQy009v1nchh7HUaAwiNEYQ8kaSL1p87m1eL+NGDCbG6wWJYYu3JUsiHun9ty1Pab4JejEhG
	KdLyy
X-Gm-Gg: AZFdTZeAsdxJZGfxJaKWLSBk9zgqzGOqZqQ0U7B/WKgLekR1cFK3BsX42KROTI7dNxn
	QUeWt4tGznuIDhnQBQLxlptA1tIUGU4ScgAWMuyLXvDXRHKkaI9DOTNTo1uWOBd/XnmRCKntirz
	1bcwayYNFdUf/bltaVrZ1Y9VZ1tH98xlusucDO9NRzvXc28USeSF04AhuNrxSXUQCuMYWxfzeFS
	n9Fv2/6f/ma7SknDALlJNh9/4W/1iHm1v48pfpHB8EBQEU3xcXopn8gfu/iNAPDtGjKUn5aGxAJ
	1N64/CKvEX3vl1N9RyiG6jXHPoLtjmn4mBSr1DsiMblkcHn+BPoPfMp+8wvi9lTzIXWak0kzSLN
	IdgbNG+HVpId8YwQh0Rz8kPut/Rf1QRtH0EvaWAUqrtNFkqslLS2UdfRzBeISG2pkjpVuoTns7u
	nt70LYv2qG7VjGdZ15I4WrddEJhWn8jyBzjSEBPDz9ULxIYBAVdhfsHRaIiRp2vAuiq5f5cr4wE
	B6dQf41FcW+sFLcoP9A+ORe3FIClvLWezOjdmA67+kVa4xu3wKgY0QYezKDdABT/f00h+XcLu58
	tHhKUVCEHU1b76JY865ow6AtXjWL1i9DM5dXDrFyncRTCpZFL9CaeJNkGDCUU1W4KXN49cR+Zvh
	//RKhn4bKcwWp8FeiiVc/9e7XHxyoig==
X-Received: by 2002:a05:600c:1d08:b0:4bd:8327:c400 with SMTP id 5b1f17b1804b1-4bdadddfd54mr1141385e9.9.1797603753513;
        Fri, 18 Dec 2026 06:22:33 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:ba2d:4c5d:62ea:38e1? ([2a01:e0a:106d:1080:ba2d:4c5d:62ea:38e1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm20244994f8f.33.2026.12.18.06.22.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:22:33 -0800 (PST)
Message-ID: <af956b31-e133-42ea-ac54-f62d259d96c0@linaro.org>
Date: Fri, 18 Dec 2026 15:22:32 +0100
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
Subject: Re: [PATCH 00/20] (no cover subject)
To: ao.xu@amlogic.com, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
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
In-Reply-To: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

On 12/18/26 14:47, Ao Xu via B4 Relay wrote:
> This series refactors the Amlogic Meson DRM driver to introduce a
> block-based VPU pipeline framework.
> 
> The existing driver handles VPU hardware configuration across several
> large source files, including meson_plane.c, meson_overlay.c,
> meson_viu.c and meson_vpp.c. Hardware-specific operations and SoC
> variations are spread across these files, making the driver increasingly
> difficult to maintain and extend to newer SoCs.
> 
> The goal of this series is to separate hardware block implementations
> from pipeline management and SoC-specific hardware descriptions,
> while preserving the existing DRM atomic interfaces.
> 
> Design overview
> 
> The new framework introduces four main components:
> 
> 1. RDMA
>     The RDMA implementation is refactored to provide a more generic and
>     maintainable register update mechanism.
> 
>     RDMA provides the register update mechanism used by the VPU pipeline
>     to synchronize hardware configuration changes with vblank.
> 
> 2. VPU blocks
> 
>     Each hardware block is represented by a common descriptor and
>     operation interface.
> 
>     Individual blocks implement their own initialization, atomic
>     checking, configuration, enable and disable operations.
> 
>     The initial implementation covers OSD MIF, OSD AFBC, OSD scaler,
>     OSD blend, Video MIF, Video AFBC, Video scaler and VPP
>     preblend/postblend.
> 
> 3. VPU pipeline
> 
>     A pipeline describes how hardware blocks are organized and
>     coordinated for a display pipeline.
> 
>     The framework manages block initialization, pipeline state,
>     atomic checking and hardware updates.
> 
>     Block configuration is performed according to the pipeline
>     topology, keeping the hardware programming sequence independent
>     of the DRM plane and CRTC implementations.
> 
> 4. SoC-specific descriptions
> 
>     Hardware capabilities, register offsets and pipeline topology
>     are described through SoC-specific data structures.
> 
>     This separates SoC variations from common block implementations
>     and provides a foundation for supporting additional Meson SoCs.
> 
> DRM integration
> 
> The final patches integrate the framework into the existing DRM driver.
> 
> Plane atomic operations populate the pipeline state with framebuffer,
> source/destination geometry and blending information.
> 
> The CRTC manages the pipeline state through its atomic state lifecycle
> and triggers pipeline atomic checking and hardware updates during
> atomic commits.
> 
> The legacy plane and overlay hardware programming paths are replaced
> by the corresponding VPU block implementations.
> 
> This refactoring aims to improve code organization, reduce
> SoC-specific conditionals in common hardware paths and make future
> hardware extensions easier to maintain.
> 
> Comments and suggestions are welcome.

I need to more closer review, but due to the end of the year vacation,
I won't be able to do a complete review until early January.

But I have some initial comments:
- I just merged an OSD2 plane feature on drm-misc-next, so always base your work on drm-misc-next
- I don't see the current RDMA code removed, so I'm puzzled here
- The "old" DT should still work, so in this case you may need to still
workaround and add a irq-less version for currently shipped DTs.
- You didn't indicate if you actually tested this implementation on GXBB, GXL, GXM, G12A, G12B and SM1 SoCs
and you found some regressions, or lacking features.

Neil

> 
> Signed-off-by: Ao Xu <ao.xu@amlogic.com>
> ---
> Ao Xu (20):
>        dt-bindings: display: meson-vpu: allow RDMA interrupt
>        drm/meson: Add RDMA channel management
>        drm/meson: Add RDMA register buffer management
>        drm/meson: Add RDMA channel hardware configuration
>        arm64: dts: amlogic: add RDMA interrupt to VPU nodes
>        drm/meson: introduce VPU block definitions
>        drm/meson: introduce VPU pipeline definitions
>        drm/meson: add common VPU block definitions
>        drm/meson: introduce VPU pipeline framework
>        drm/meson: add OSD MIF block
>        drm/meson: add OSD AFBC block
>        drm/meson: add OSD scaler block
>        drm/meson: add OSD blend block
>        drm/meson: add video MIF block
>        drm/meson: add video AFBC block
>        drm/meson: add video scaler block
>        drm/meson: add VPP blend blocks
>        drm/meson: describe SoC-specific VPU pipelines
>        drm/meson: integrate VPU pipeline with planes
>        drm/meson: integrate VPU pipeline with CRTC
> 
>   .../bindings/display/amlogic,meson-vpu.yaml        |  11 +-
>   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi  |   4 +-
>   arch/arm64/boot/dts/amlogic/meson-gx.dtsi          |   4 +-
>   drivers/gpu/drm/meson/Makefile                     |  10 +-
>   drivers/gpu/drm/meson/blocks/meson_block_common.h  | 240 +++++++
>   drivers/gpu/drm/meson/blocks/meson_osd_afbc.c      | 426 ++++++++++++
>   drivers/gpu/drm/meson/blocks/meson_osd_blend.c     |  87 +++
>   drivers/gpu/drm/meson/blocks/meson_osd_mif.c       | 265 ++++++++
>   drivers/gpu/drm/meson/blocks/meson_osd_scaler.c    | 254 +++++++
>   drivers/gpu/drm/meson/blocks/meson_video_afbc.c    | 177 +++++
>   drivers/gpu/drm/meson/blocks/meson_video_mif.c     | 233 +++++++
>   drivers/gpu/drm/meson/blocks/meson_video_scaler.c  | 324 +++++++++
>   drivers/gpu/drm/meson/blocks/meson_vpp_blend.c     | 143 ++++
>   drivers/gpu/drm/meson/meson_block.h                | 135 ++++
>   drivers/gpu/drm/meson/meson_crtc.c                 | 736 ++++----------------
>   drivers/gpu/drm/meson/meson_crtc.h                 |  12 +
>   drivers/gpu/drm/meson/meson_drv.c                  |  98 +--
>   drivers/gpu/drm/meson/meson_drv.h                  | 104 +--
>   drivers/gpu/drm/meson/meson_overlay.c              | 738 ++-------------------
>   drivers/gpu/drm/meson/meson_pipeline.c             | 315 +++++++++
>   drivers/gpu/drm/meson/meson_pipeline.h             | 113 ++++
>   drivers/gpu/drm/meson/meson_plane.c                | 458 +++----------
>   drivers/gpu/drm/meson/meson_rdma.c                 | 601 +++++++++++++++++
>   drivers/gpu/drm/meson/meson_rdma.h                 |  34 +-
>   drivers/gpu/drm/meson/meson_viu.c                  |  97 ---
>   drivers/gpu/drm/meson/meson_vpu_data.c             | 202 ++++++
>   26 files changed, 3906 insertions(+), 1915 deletions(-)
> ---
> base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
> change-id: 20261218-meson-vpu-pipeline-38ded32cc133
> 
> Best regards,
> --
> Ao Xu <ao.xu@amlogic.com>

