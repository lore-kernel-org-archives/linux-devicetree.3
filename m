Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860060;
	b=RCWzM+DgyDd0EQm2fXARvDSJ5giGS18a/b3F04tBydHSj/e3UzWI4BAL4pn5B6cRB32e
	 6nsCuTdvhTyyNgo5SIYr6iRjL7i9h3yq+E6v/EJ3oGTP9fba44TvL0WSVBusn0AAYzdWD
	 VOqsN5Cz7+ilfaeS/J3KW9TlyTfTScOSLs4nFDc+78bVafAWCDCQg5qvABt+Ncu7qgesN
	 NulUFSDHAdw4p+ztf4UOJFW7SYuPfB8bxS/bZOPj5JSC3XgZCWznxn0W5sZsFF3Xf63bz
	 x8TQuMuK7/a9xGTIWbvWIlU77yIb92OLEgy7DKS/kr18aX7ZQzv118z3XY3eIcfyAVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=9AFpKTUzUXuYsgM5o82Jp8JF+k0I5ntTiMGTcRPapEQ=;
	b=o+grMyJQTdtHpCwFYr6R9cq7xjhYEWaiRAFx8jA65Em+rBdn03fn3Oa9ed5d877RBFmm
	 ONQkI7bAjnhtGiGtGtf+0BbHH3fu5SPIjXV6iQlIH+/IqXf49EhVPcykgK/EovDtDKcZN
	 3w/oKil5boMeCXDpEPId3tqXvUFjuduziQigJ94gw1mI1K2COgcdB21219Ol2/vZxcpO5
	 UHh/wGaE9qe3qwn19JIDQsfa8lnVUV8liJYQ4/Y+rSKobosXErawUiJ5+GFv8NUvUBwGq
	 lEuT5GMpFZgkwHP21QvpmMf+y8dppWLgsh/TT5qyMmOHOrwU7ec3av8j2+j/juI+xsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=THAx5xsk;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE57E606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:34:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE57E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=THAx5xsk
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-49d05d51553so27841795e9.2
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:34:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797860058; x=1798464858; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9AFpKTUzUXuYsgM5o82Jp8JF+k0I5ntTiMGTcRPapEQ=;
        b=THAx5xskaN6R0wl5qqU4til1ebK7Ylio0U/vqj+ip1nWHKy7LOqmaQNcE1ngXARhux
         qKqagDutCv9voC9NPhEeyGp5Vbb0aa0wS37FxHcCi9wv14MBapp4zwSe2EnoWCkguo2W
         DsxWi+6B670imf1c1bHJFznJBuM7GTkYRR2NHxkomqxg4vmRDZeK8yJ/G6qVtB9XquMc
         2eheVAkvnZHq2e/egpiA7hbQNuxRTJU3XXN+qGSt/f0N14TscAZKdwEZ98IBHCwTgw8U
         3drBR1dju4N/iBkd4u/Ff1HWxo2HJz25CUiKBGymoxwnOre/lchbWvnU4ivIXSRvmNRg
         quCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860058; x=1798464858;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9AFpKTUzUXuYsgM5o82Jp8JF+k0I5ntTiMGTcRPapEQ=;
        b=ZD/35ue8C20fiLLjX9b1sS/KEzF278MOZQUW9Rymsvya83gjqC/IDJ6na6i/wbvOhS
         FgNNM6DBWE6pnN+MSTGQyqi5ygq5ZcZqL43dbU0wRmPQ71npMhNbFMTGhbLiOLy7ysnk
         c5MuJ8uvjZLnSTP9JazCz6ULpd2XxI312z7Lk0zwDCv+Drqc1mkurQ2gl8L9JVqQDuZ/
         suVfnkgnEha+2EGCeRux1vQT3+uZACvWV9PC8LJIg/GgRPNPZAkMzO9SLwUJMpF73LgY
         LtmmAJBtBw/b6DxowQehlQ9a7UATQ4f4qhZYKL6s2b6rwG9OlB8UctWPZXSW2m/K2kvD
         +3Ew==
X-Forwarded-Encrypted: i=1; AL+hErH3kEEl9mQKwtVpl6GyGAUV3+uxOr651NltvnVr3Lrx2QJoVhjeoJNnWW9YKlKgbc1o3404s3j/MWrV@vger.kernel.org
X-Gm-Message-State: AB4q+uFkMqGlvOxd0Cj/0JA6sJesV/jqfpYp59QqbaTrchOZ9O6HTLOJ
	3IXK4yO+lTDgbCgI83woVAocQp7pmXmzqdBSkiUmwEond8fDzTzxPGOhaqSPJDQXYf8=
X-Gm-Gg: AZFdTZfQLXFty+dWZo19H2JrPqC1ojDN0TMI5BFmdq/rdQmMEx1GovxlYTfD7BqJeFo
	mdb5V+tIUXsdALYx7qFF/A9zgdTpIO/SpefzeDUX/21oQ7T173GgLyd6ZhvD+ea+rKBBbR+t/CC
	R+GqzVT90XVA8Tq70espp4NFKAPIuE2PFSnOxGqOZbuWuQLt87gZsiw1JHwFwmwpOr3AtSlv9e1
	p/7lucjT1Z5EMNbiTPopPwd6riYeSY6KjFFIX65AKHbwkiKI1xke6gtNu47VHG8jMTnd9CH6vjQ
	UOv27uhvuaCilZerI2YuQcxoD2rk1MAveKH1hatsmsrmt8Yiq6RR+yBW+rzT1QhE0FOoYAaovRV
	37/jMTGulJta9qOJTwLS6ixzuFDWNjlI9GyhLf7Yic0bm9v3JjP9CFUuqkTwVPQZyEkeoKvDyj2
	Y7KG1HYYdI11AnRcAoBvSZFEPWwaAhr2/O0NcFwhe5ahl//e38WTjX9PSioPOznQnIXqAPrAO1Q
	ckfWeCcSwKxyNbi1DogVM15Gjosj90cT0k0ZFeVahIuthyif37Csv6+DNAKmCv48QYscjWYpn+o
	VJ3WWOEVERo8yvGojBwF6SHjoHlohzZuP7wwi7wibJvyBlRVsR0TCD+bfGNSP0ax7g3+T80mmaN
	rgnTjCbeiPvqMOw1TpVEaOumvniC6tg==
X-Received: by 2002:a05:600c:698c:b0:4bd:b787:3d6c with SMTP id 5b1f17b1804b1-4bdb7873e21mr92786595e9.12.1797860057883;
        Mon, 21 Dec 2026 05:34:17 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:d9b7:c1c2:fab8:b7c5? ([2a01:e0a:106d:1080:d9b7:c1c2:fab8:b7c5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm223235525e9.0.2026.12.21.05.34.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:34:17 -0800 (PST)
Message-ID: <be1dd84f-899e-47ab-9a14-65c7c36e0e40@linaro.org>
Date: Mon, 21 Dec 2026 14:34:16 +0100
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
Subject: Re: [PATCH 0/5] drm/meson: Add RDMA channel support
To: Ao Xu <ao.xu@amlogic.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261218-meson-rdma-v1-0-274311e2dcf7@amlogic.com>
 <1aac87a1-3852-4f86-8a7c-73d0ce66bc84@amlogic.com>
 <0827917d-8b5f-499a-bed5-4858efbeeec2@linaro.org>
 <7bdd0966-9833-4e39-9928-5ca9dc946cc9@amlogic.com>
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
In-Reply-To: <7bdd0966-9833-4e39-9928-5ca9dc946cc9@amlogic.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/21/26 12:41, Ao Xu wrote:
> Hi Neil,
> 
> Thanks for your review.
> 
> The motivation for this RDMA refactoring is not limited to Mali AFBC.
> 
> On newer Amlogic SoCs, some RDMA control register bits have changed. Also, different VPU modules may need to use different RDMA channels, so I introduced RDMA channel management to accommodate these hardware differences.
> 
> In addition to Mali AFBC, other blocks in the OSD and video pipelines will also use the new RDMA interface for register writes.
> 
> Looking ahead, VDIN may be implemented using the V4L2 framework and will likely need RDMA support as well.
> 
> Given that RDMA may be shared by both DRM and V4L2 drivers, I'm wondering whether it would make sense to move the RDMA implementation outside the DRM directory, similar to the existing Meson Canvas driver.

Yes probably, not sure where it could be appropriate to move the RDAM since it would not really fit the DMA framework.

Most of the HW vendors provides a similar RDMA HW, like Mediatek (drivers/soc/mediatek/mtk-cmdq-helper.c), so perhaps
a new RDMA framework would be necessary to describe such HW.

In the meantime yes it could be added in drivers/soc/amlogic like canvas

Neil

> 
> I'd appreciate your thoughts on this approach.
> 
> 
> 在 2026/12/18 22:10, Neil Armstrong 写道:
>> [ EXTERNAL EMAIL ]
>>
>> Hi,
>>
>> On 12/18/26 13:41, Ao Xu wrote:
>>> Sorry, please ignore this patch series. The subsequent RDMA and VPU pipeline refactoring will be combined into a single patch series.
>>
>> I did a quick review, and why the current RDMA code is completely ignored.
>>
>> Please take in account the current RDAM code using channel1 to write the OSD
>> afbc on on G12s with the Mali AFBC IP block.
>>
>> So if you introduce an extended RDMA support, which is great, also move the
>> current use to use the new RDMA implementation.
>>
>> Neil
>>
>>>
>>> 在 2026/12/18 16:09, Ao Xu via B4 Relay 写道:
>>>> [ EXTERNAL EMAIL ]
>>>>
>>>> Hi all,
>>>>
>>>> This series adds RDMA (Register DMA) channel management support for the
>>>> Amlogic Meson VPU driver, along with the necessary device tree bindings
>>>> and DTS updates.
>>>>
>>>> The Amlogic VPU embeds a Register DMA engine that can replay register
>>>> writes on VSYNC events. On GX and G12 SoCs, the RDMA completion interrupt
>>>> is a separate GIC SPI (SPI 89) in addition to the existing VENC VSYNC
>>>> interrupt (SPI 3). The current binding restricts the VPU node to a single
>>>> interrupt, and the driver has no infrastructure to manage RDMA channels.
>>>>
>>>> Signed-off-by: Ao Xu <ao.xu@amlogic.com>
>>>> ---
>>>> Ao Xu (5):
>>>>        dt-bindings: display: meson-vpu: allow RDMA interrupt
>>>>        drm/meson: Add RDMA channel management
>>>>        drm/meson: Add RDMA register buffer management
>>>>        drm/meson: Add RDMA channel hardware configuration
>>>>        arm64: dts: amlogic: add RDMA interrupt to VPU nodes
>>>>
>>>>   .../bindings/display/amlogic,meson-vpu.yaml        |  11 +-
>>>>   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi  |   4 +-
>>>>   arch/arm64/boot/dts/amlogic/meson-gx.dtsi          |   4 +-
>>>>   drivers/gpu/drm/meson/meson_drv.h                  |   2 +
>>>>   drivers/gpu/drm/meson/meson_rdma.c                 | 601 +++++++++++++++++++++
>>>>   drivers/gpu/drm/meson/meson_rdma.h                 |  34 +-
>>>>   6 files changed, 652 insertions(+), 4 deletions(-)
>>>> ---
>>>> base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
>>>> change-id: 20261218-meson-rdma-f12131ce35b1
>>>>
>>>> Best regards,
>>>> -- 
>>>> Ao Xu <ao.xu@amlogic.com>
>>>>
>>>>
>>

