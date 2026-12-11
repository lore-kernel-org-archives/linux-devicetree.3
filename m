Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977420;
	b=FKPvnMXEUSaoKGRR2W1p7zBtZLtCyQkmecpY0CYaLcg2gN0GmxgasOCoCDbblTkQsE6+
	 p1gNbfmbiYHe+/HiRWS/+7D+he+pCbX+HH+xVHVzw33iBXicdyN9mV1pRPt1rZsoSheHe
	 w7N3c6JWuIwGCRaERcmhkxQZ9lwUv5ZOfYRTAgkxLBaABKj+CRnNIFtjXBlw8zjAkySRx
	 AKSSb6mCTu11NAc24x5L81RI8O2t3aGbAcczr7vUGjysODz/2R44BL27zbwUV3PcB/cAB
	 EtzizTcLc/qeYkmc7a2b/Mbo3FABiDM6uRP3pWUkHkp0M4O1Ymj/J32ei1RDSKgAIZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=mv3NiRMfUgwQKSXiqHwrgf59E5QZYZd2kYjuxWuVjTQ=;
	b=yCDQfsG9w5QoVR0vvMj3V/h1dCxavQDk4RAXXNsd0ktYOUGy11GLnUPcx6HdHGLy7NB2
	 nQUIiDDQSXV5Kx3AJS3hjB1w0CJgZyzKWxAx/+4UajZaGQFujqskq41ML1886npIFT8Qm
	 v7g3RSO5sW09ZzWam4sHTUFKfgrq1qajw2WlOhpC35ztiWuwOYh5PiKiep0B4cjQgHOHI
	 QOiwJ7iYrsQo8yT5r2SiN3Suq8aAJ/CHKpqETOAd3txw/Hl3liMBb6myTjHb+PRhbVDT9
	 UvT9u7L7wYVNqtPKyOp7/EXWaVsKdzlOk6DjzXl6Yhpaq3pGdfqxG1tZFGjnjZy9X2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="cyeO/QkG";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16BBB606A329
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:23:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16BBB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cyeO/QkG
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so4932805e9.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 00:23:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796977418; x=1797582218; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mv3NiRMfUgwQKSXiqHwrgf59E5QZYZd2kYjuxWuVjTQ=;
        b=cyeO/QkGOYZPLWPUIpt68iK9cwnvA46eLEX/9qBfc7aLsSRoUgg1d0B5AlzNh49chS
         Y0OVFX0IlyvhQHFkfdDAj/BeFR/fBkX7SWOouTdzMa+hf6i0zlQHO1slAF327PNN8Lyi
         Xbs9LdjDCL+VTEMJKyOrUv+WkdoZyJrof/AQNzhaZhXt8pjWTDek1e7/S1AzDdOHHjgP
         iIjz2jjo1j5t7QxiCadEAbTYMUARlKMX8IIH79RytejR3LTrZLgs208YUTwibrZvNYKq
         dRHW8y/IW1ln0xrJxVxC6u41SMFKeNPVaYDx9WmkNn08bS2c2NhOerefk16bERQ4yMYw
         EkRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977418; x=1797582218;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mv3NiRMfUgwQKSXiqHwrgf59E5QZYZd2kYjuxWuVjTQ=;
        b=uu/L8pUpYra3yzL3RPLyUdRLyQYVNe9HUcOvY8YKlfegWZywZmRif3Fef/YQXE6GqW
         FVhDL2x6Ru9CU4PA2DKvYhV67AWw8LIDAknknRNjW3f7UqvNCQ6ugr+Q8Vp26pRgYtlo
         u5qfW99Gu9DhraYJwa5h7e/qFuuMTSygvoNleZnJkqb90dtd684/qj9r11XuqvU0Za3D
         PP5gRX7P5w9taFr12Bd2d3bVtgUoIELa7cJEu0OHkFIlUBiwFQP/B7XW8xHF+aKlyK0c
         W2PPmjb0YpSYYc0xFxxeMQXJnd8JhQpa4z1njyovYG+5g4f7yGQPRfcxiI7pFfYv4WZ0
         G8vg==
X-Forwarded-Encrypted: i=1; AL+hErEOJDqBSeD6dz46D10cewz7/D91vq0iac9EBdWYADtHPW1hiuWMojfIADsvY6bwLcXKt66NLg06aT/1@vger.kernel.org
X-Gm-Message-State: APuU4Z88GVB8XfNxrPZbS7PCHitpbx6vMdZ8OTIJhCGNVuqA7LVPVCLZ
	slQzHkilIq0Y38/i+b+iqaoqfSv1nw7guvoDCgGkS8YWOjgZmRtXaVkmRsDwz3AdqTOg9aJnyWh
	oDm/c6Hs=
X-Gm-Gg: AZFdTZduVxbPi2yqZPR1sNo98fatg0QNQDpTxKJtOWhDMV3N1Vz38sNY1fZns5Xo8X0
	8gyMBC0FwxZxN0qs2XURkkMLrvFAbZHKSGUsqR+hIszDNwKw7HO2t3NSINYcMQ5Y471JKCTyEYy
	RuoG/oUSn8MZrTDElFfS1rEp+7BatiI7SoewtpaQ1OROqkJ4VckYYkjNZYxz/Td3Ooccy5yIPk9
	mMeA0DM6oSJkRyHAb9EjEmlLQJjhQD6Tyw/EY9BIQ+4cNjf20bj2MLBXZXrXZyblLhKHF0CmKOE
	+CNB7wZizJyAI/r2S4vxwQnyQoct1ScBXE5om+xwZwmNJRHZd4aU4Ucu3EoePvpCuZ/C+hTrSbp
	FtpvyrGw0o48Gm3VoyX8sL3W4TY/8dvqENosTmAgeLT8Ll2OLoKpOxUhVWvhmsbL9UHp3w7TVDv
	WV8HGo4nI/WePTiQ+TPwIEKsVWIdfJhh7YwhEmmM1o8ZKXaBtsVC4W2U508CPprI/3HPOw0DFce
	QS4fgFKZzMt9HoYcyLWueN6m2qaGxO9bZTF5Ce5G2oBYVFPMI7nE9cd7yCmNRTnCYCWau3lT8GM
	hYi5l90Cw/nbVnGKg/KjVIjFABFcHpbq4zUPzxOtGg/R6bVQg1wUPKwXLuxZuTwoWkti6yDOgXx
	ou7+ZDT4X9OTMDNFZeZI3pW+rOZqHOPJQqZmJJaUb1PhKvii2
X-Received: by 2002:a05:600c:6995:b0:4bb:52d8:73ef with SMTP id 5b1f17b1804b1-4bc27a54132mr33233645e9.34.1796977418244;
        Fri, 11 Dec 2026 00:23:38 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:4f13:b985:acb:4d4c? ([2a01:e0a:106d:1080:4f13:b985:acb:4d4c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3496sm3781601f8f.18.2026.12.11.00.23.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:23:37 -0800 (PST)
Message-ID: <30798302-c7f0-44d2-bce2-127cd2fba93a@linaro.org>
Date: Fri, 11 Dec 2026 09:23:35 +0100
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
 <d3ac41f2-ff6d-4c37-9af7-72429a70182a@linaro.org>
 <40e699cc-62a7-4d78-9b3d-c3c41b4063da@kernel.org>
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
In-Reply-To: <40e699cc-62a7-4d78-9b3d-c3c41b4063da@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/11/26 09:17, Vladimir Zapolskiy wrote:
> Hi Neil.
> 
> On 12/8/26 09:34, Neil Armstrong wrote:
>> On 11/26/26 14:44, Vladimir Zapolskiy wrote:
>>> The series extends the NT36672E binding and driver to support the panel
>>> module, and adds a device tree overlay for the SM8450 HDK display card.
>>>
>>> The display card for the Qualcomm SM8450 HDK board carries an LCD panel
>>> module based on the Novatek NT36672E display driver IC. Unlike the panel
>>> module, which is supported by the NT36672E panel driver on the QCM6490
>>> IDP board, the display card panel is connected over 3 MIPI C-PHY lanes,
>>> has a resolution of 1080x2400, and it runs at 144Hz with Display Stream
>>> Compression, therefore a new panel configuration sequence is needed.
>>>
>>> The initialization sequence, the display timings and the DSC parameters
>>> of the display card panel are taken from the Qualcomm display device
>>> tree source for the panel:
>>>
>>>     https://git.codelinaro.org/clo/la/platform/vendor/opensource/display-devicetree
>>>     tag DISPLAY.LA.6.0.r12-02500-WAIPIO.QSSI17.0
>>>     display/dsi-panel-nt36672e-fhd-plus-144hz-video-cphy.dtsi
>>>
>>> The integrated touchscreen controller of the display card is not
>>> described, since there is no binding or driver support for it yet.
>>>
>>> Changes from v1 to v2:
>>> - updated the dt example instead of adding reset-gpios documentation,
>>>     and the GPIO polarity is now corrected by added gpiolib-of quirk,
>>> - moved allOf to the end of the binding (Krzysztof),
>>> - reworded the C-PHY link description in the overlay commit (Konrad),
>>> - rebased on next-20261125, and collected the gained tags.
>>>
>>> Link to v1:
>>> - https://lore.kernel.org/all/20261028095151.1682096-1-vz@kernel.org/
>>>
>>> Vladimir Zapolskiy (10):
>>>     dt-bindings: display: panel: novatek,nt36672e: Describe the reset GPIO as active low
>>>     dt-bindings: display: panel: novatek,nt36672e: Add bias enable GPIO
>>>     drm/panel: novatek-nt36672e: Fix the reset GPIO polarity
>>>     drm/panel: novatek-nt36672e: Make the AVDD and AVEE supplies optional
>>>     drm/panel: novatek-nt36672e: Support the bias enable GPIO
>>>     drm/panel: novatek-nt36672e: Verify the number of D-PHY data lanes
>>>     drm/panel: novatek-nt36672e: Add support of the C-PHY panel module
>>>     arm64: dts: qcom: sm8450-hdk: Add display card overlay
>>>     arm64: dts: qcom: qcm6490-idp: Fix the panel reset GPIO polarity
>>>     arm64: dts: qcom: qcm6490-idp: Describe the panel bias enable GPIO
>>>
>>>    .../display/panel/novatek,nt36672e.yaml       |  40 +-
>>>    arch/arm64/boot/dts/qcom/Makefile             |   4 +
>>>    arch/arm64/boot/dts/qcom/qcm6490-idp.dts      |  19 +-
>>>    .../dts/qcom/sm8450-hdk-display-card.dtso     | 144 +++++
>>>    drivers/gpio/gpiolib-of.c                     |   9 +
>>>    drivers/gpu/drm/panel/Kconfig                 |   8 +-
>>>    .../gpu/drm/panel/panel-novatek-nt36672e.c    | 604 +++++++++++++++++-
>>>    7 files changed, 772 insertions(+), 56 deletions(-)
>>>    create mode 100644 arch/arm64/boot/dts/qcom/sm8450-hdk-display-card.dtso
>>>
>>
>> I can pick patches 2,4,5,6,7 and leave patches 1&3 for the gpio tree and
>> the reste for Bjorn.
>>
> 
> I believe patches 1-7 are ready for picking up now, if it's not too late.

It's too late for v7.5 so if I apply them now they will go into v7.6, so I can
defer applying them if you need to do some changes.

> 

