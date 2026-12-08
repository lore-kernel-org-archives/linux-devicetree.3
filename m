Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715302;
	b=u2+ii0QBYrtScciF7hj6XtPmr6914kd37EQlsXYCMNDUix1Vgw3sXzYKPejbCZ1xCbGz
	 BVqpXfA2v9hmK9uzDSCkwgMTwnnCHxf1iELFw4abVGcgm0xExWHeTxi+oxztZ7X/RV7UV
	 a81vHGnPTmht3OPyJmWBDqLlk3X4KQ0JxRGTj4HtLyfpXirYy1UdxuNvLV/xr/m7WaINo
	 y94oGckr7KjsD/XVncE4EuAfwxPd3RGxjh1iYV7vhleDJHWUOVNGkhbgfY2X+oOKcLfIN
	 MEgQWW/63NVXuQ1KYS71Ck0LYYAYWMFrIxfDGRlHVoTR6uGAh9sOACfsRJ1kAKoOvHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=oiXt16l/zZ13p9UV+DIQdiS7Kdp79SCze1ggV9buo0c=;
	b=WN62E3o9DTF1CBvTvhZBxSj/Q8X6xB6Lqo1y8sSmEfcVWxBbG1F5VfBRF+Q7uvCZ0+mq
	 +9CWAVgwNstvXNYY8QzVzNy225lwS7hYRnItjN6HkVP6Qp+sBMBbBW6f638LX8bWHrO5P
	 6Sd7YNDf26SarEQcH9l3dkGVHfAov/zN9s0e6CVf0CalJcVVPOhG8E2MTjmATTZCxufN5
	 WKn6mSnErBmKgqDIcvQYQ5jbjiSJXDJSuNIH4Mfn58TM8ZCcauyJRfD6hqTwUsdFH9zB6
	 +42vlETPmUnxprB7lFjPuLtf+48vpc5cFOJpgOtvxkrYDgEq66fGkcuY5PNmhcGsUZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ue44TyAU;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3850F606A32D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 07:35:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3850F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ue44TyAU
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a358881793so2420980f8f.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 23:35:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796715300; x=1797320100; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oiXt16l/zZ13p9UV+DIQdiS7Kdp79SCze1ggV9buo0c=;
        b=Ue44TyAUxchik66WYfiES2hUfC4n08PDFlhM+YQ6eg/5Mdib7MikX9sN5ZT9YN0tfJ
         hQY4juDroCfOSQUrOOk+xHedodfIb80HytOQGq6ynLdWx5eVFxgxNGwp96QZ49uPf9DM
         xnr4z0gDyPm0EVxz9pyNHzhbmbjH6Hmcj7ObG7oZxVaalaLOHh2XLNII3cZ6NCG0MtpZ
         HrC5jnrdOdyj8jXnjZcitt3/tS4iyZgNwVsc0vYWovU5xEyrv5jGjcrrNW7w6VILToQV
         Wu0Msa7oU9sI1O9y5XK7IXVMVRMeDkgvXRZHQJOxppqWbmb9p4K0PHrtDZ45isKO27so
         zFPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796715300; x=1797320100;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oiXt16l/zZ13p9UV+DIQdiS7Kdp79SCze1ggV9buo0c=;
        b=CWGCD+1k2Glchq+YUzx/cdmyUEYSvOFDWlB2eSl9LPVp9DIZopI1FMLlx/Dx46h0eg
         7z/qlUzT93c8eJDdRNPsN+qhf/JkT2F56oCwV5VPSHMT2tAbYMt5KdcfDLkH76mGGyD7
         rs4EEowXm4gKlPZpKaW7Hy3yyiQBuOZNhzko/3SoSmKdprUBhv74vHSMX15YzlQaGio2
         9FDrpD+i+8Wy34+BxG9ab8/8XQv64v6nr/4fSUlYE3CPc0EAN3CicxaKarGxT8jaKzvP
         ivoH5zbSjbgifM44Ic2WgRFSG32Ouv49Ia6jEhGib0M79UpRnbfCHKpkh5IxNlRAwbfs
         19Fw==
X-Forwarded-Encrypted: i=1; AL+hErG3amFaz23oslO39VbUpkUhz8b8CKOUVqzVOWlPYJuEy0AO04b0DS9ncr2iFOAuQgFSQNMKVNxj+qSI@vger.kernel.org
X-Gm-Message-State: APuU4Z8RTXK/zIF0IoqNzsLl20oD2SmkvQi3kLLybQ74FWFTO5UOaksf
	srb2bS8j6z7MUSBqM68B2PXJFPCm+7UIDcp4qOWmv2e+gEwCmzvFeJaHsRmikKzVh/4=
X-Gm-Gg: AZFdTZfmcnjJsIT5UBeNuPd1lC1dwfMiO1SkvUWwbN019d0glGd5067UuvXJ4q3aChB
	KCD0hwOBkitPZl1Y5GyDez1+2CTa3P6C9J2M55Wcm0WaiB8+P+If9MRbbtyqZUQZJax28PL+Fpf
	tFHmdbZpc6besEC24P9eFLqNb8p3MxnSS04iZIQpMvIvs4hyCgGnmLjRBGFpBQwknFRmpOV5uoc
	wfjZbCHLMTHa4lZbEgUgPmhCkcFrITIWvPyvJVi/Cg4WFT8uTrQxLptdvRUSiAj322jyPH0BcnJ
	YeKipo8I4KJCuXwGiJWQbTJSgVxyDFwX6OIFX6P9wiwf7xC+mGeHfyPEYxFcfTfao8msyAa7jAL
	awrcEEpUYESrej2e/ILzyWQOcwjdy493lu/pTMin+Z8U2Em7Gz+yx/P6mmc7QZuWa38QBtfTHsu
	qepkwrPz3Uf1IGAI4N+NdtMm+wdG5rNOdJz7EJBovggC25j0yYaYNzUYmPS/2kmmKfiZKcXMWqs
	i4h5Eim6IbVMbrTHHPlSpSKAc6V2DxPZK2Um3HopwgzTyLUEIEiPlT7ewtpk1YULmQHGZGSXdpM
	2Fb5U5rhjMa6AcH/tLZE2uwfWzdXZ5NTNQjso9+peDijmYeKM9Vz6IXCEF8jtENa30ruhjvbtqq
	bCsHysm8FS4XKE6d+rOlIzh1Zsegx
X-Received: by 2002:a05:600c:c4a7:b0:4bc:8f7:5e4c with SMTP id 5b1f17b1804b1-4bc08f75f2bmr18192775e9.16.1796715300493;
        Mon, 07 Dec 2026 23:35:00 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:921e:cf14:d44a:cdf7? ([2a01:e0a:106d:1080:921e:cf14:d44a:cdf7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078c209asm40567875e9.1.2026.12.07.23.34.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 23:35:00 -0800 (PST)
Message-ID: <d3ac41f2-ff6d-4c37-9af7-72429a70182a@linaro.org>
Date: Tue, 8 Dec 2026 08:34:59 +0100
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
Subject: Re: [PATCH v2 00/10] drm/panel: novatek-nt36672e: Add SM8450 HDK
 display card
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
In-Reply-To: <20261126134508.320700-1-vz@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 14:44, Vladimir Zapolskiy wrote:
> The series extends the NT36672E binding and driver to support the panel
> module, and adds a device tree overlay for the SM8450 HDK display card.
> 
> The display card for the Qualcomm SM8450 HDK board carries an LCD panel
> module based on the Novatek NT36672E display driver IC. Unlike the panel
> module, which is supported by the NT36672E panel driver on the QCM6490
> IDP board, the display card panel is connected over 3 MIPI C-PHY lanes,
> has a resolution of 1080x2400, and it runs at 144Hz with Display Stream
> Compression, therefore a new panel configuration sequence is needed.
> 
> The initialization sequence, the display timings and the DSC parameters
> of the display card panel are taken from the Qualcomm display device
> tree source for the panel:
> 
>    https://git.codelinaro.org/clo/la/platform/vendor/opensource/display-devicetree
>    tag DISPLAY.LA.6.0.r12-02500-WAIPIO.QSSI17.0
>    display/dsi-panel-nt36672e-fhd-plus-144hz-video-cphy.dtsi
> 
> The integrated touchscreen controller of the display card is not
> described, since there is no binding or driver support for it yet.
> 
> Changes from v1 to v2:
> - updated the dt example instead of adding reset-gpios documentation,
>    and the GPIO polarity is now corrected by added gpiolib-of quirk,
> - moved allOf to the end of the binding (Krzysztof),
> - reworded the C-PHY link description in the overlay commit (Konrad),
> - rebased on next-20261125, and collected the gained tags.
> 
> Link to v1:
> - https://lore.kernel.org/all/20261028095151.1682096-1-vz@kernel.org/
> 
> Vladimir Zapolskiy (10):
>    dt-bindings: display: panel: novatek,nt36672e: Describe the reset GPIO as active low
>    dt-bindings: display: panel: novatek,nt36672e: Add bias enable GPIO
>    drm/panel: novatek-nt36672e: Fix the reset GPIO polarity
>    drm/panel: novatek-nt36672e: Make the AVDD and AVEE supplies optional
>    drm/panel: novatek-nt36672e: Support the bias enable GPIO
>    drm/panel: novatek-nt36672e: Verify the number of D-PHY data lanes
>    drm/panel: novatek-nt36672e: Add support of the C-PHY panel module
>    arm64: dts: qcom: sm8450-hdk: Add display card overlay
>    arm64: dts: qcom: qcm6490-idp: Fix the panel reset GPIO polarity
>    arm64: dts: qcom: qcm6490-idp: Describe the panel bias enable GPIO
> 
>   .../display/panel/novatek,nt36672e.yaml       |  40 +-
>   arch/arm64/boot/dts/qcom/Makefile             |   4 +
>   arch/arm64/boot/dts/qcom/qcm6490-idp.dts      |  19 +-
>   .../dts/qcom/sm8450-hdk-display-card.dtso     | 144 +++++
>   drivers/gpio/gpiolib-of.c                     |   9 +
>   drivers/gpu/drm/panel/Kconfig                 |   8 +-
>   .../gpu/drm/panel/panel-novatek-nt36672e.c    | 604 +++++++++++++++++-
>   7 files changed, 772 insertions(+), 56 deletions(-)
>   create mode 100644 arch/arm64/boot/dts/qcom/sm8450-hdk-display-card.dtso
> 

I can pick patches 2,4,5,6,7 and leave patches 1&3 for the gpio tree and
the reste for Bjorn.

Neil
