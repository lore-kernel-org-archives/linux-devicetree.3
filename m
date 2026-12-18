Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603035;
	b=hzlPDYsEIY+mAy5gr77+KoBdY/J67wkgqZKwMXBp4wtFItR1az24ZJqcTwtaTnelyyLB
	 l6RluUibafKjMfA8sRN0fyso4X3CT+o+yrhkuB5ShazaSof9JRM4ENqPu4JoXFA3S4OI0
	 fdp0zyX1xYx0fYel07oPX/wdvTQehAphADSqBABudsJPGWglEDCxf+5UKR2P1UvIBx8Ci
	 SnTsX//mSN1Ra6S6A5I+RfnvL7nggRnT9EOYbNGqdKCDM6sf06Jjq/G7m4AByVmu0K0tj
	 72R1+boBZmhfwhYryINJAdvMov2zDsT8KHuOelZRMY45Eck524sF4fNBHr/edTLO2kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=s52XaDH9KCBfFS8kOPLc5LlbqUYQqCeC7UzuYyxDWa0=;
	b=Alf/TxGtDnTAlteG/T9eLgtogAf4vlbnV6R7Wp7m1AY2EqCOIXOGq1H5dNSJocUsAqAz
	 Z5bRu924bcHuB67CUXunMfOspRfnxYuBBcesVEI2omAyTgdSooYVgLxmfET+tD5XXAGt+
	 vKyFjABRzlZxjrqFy3ybknvt3nkIt6XOtwD1dh9ROLNoPpYwp8tN68BFVnUP/XuduKUwX
	 g7HzASAAAXgn3ofL5l3G8JudZ9XNePjLL88kfzYc+tCGKJPYsE0NlFkT/qb/glwzNGFBL
	 Hj2aR7eW/Fx5mWi1V8ykprK9N+D4nPeNwZlTAtt80fKQ1ZHvXuj8ZBO5wzBOG+WUH2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dGI6ZQ+m;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BD11606A331
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:10:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BD11606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dGI6ZQ+m
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so1603544f8f.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:10:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797603033; x=1798207833; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s52XaDH9KCBfFS8kOPLc5LlbqUYQqCeC7UzuYyxDWa0=;
        b=dGI6ZQ+mJy8Lrd9iQHyBAHhP53ZQe70/llD4HI1qzZdEWLOaY/c4he1f5/l+bk5zhK
         O+3TQYo1ja8jWLCIu0fk5FV+haJhAssis70qVLh8B1sumWFHMAlVHzwfQugtOGskXtSo
         qR2mzn5S0ZSz7csb++CTAof+UyqzJmejtfrUU9SFBQGPhS//tftI7aqwRg/ZlthnuTJC
         jHrZQSeDsLb5sHaiZcPR57653d8uprKgaFhIZ4dIjLNxfUgrWCGj0YLVWqofb8ZN3aL8
         SV+Ov1k1zYAJYxZ6uIkpEXDVdVbRO9OdoYU2kQk82T4nxcfZDh4vaCo+bvPjQ0a5GoSl
         6uQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603033; x=1798207833;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s52XaDH9KCBfFS8kOPLc5LlbqUYQqCeC7UzuYyxDWa0=;
        b=SmIxAPG+qjPY8HiJzeoG1SL/YmZZa9eherUX0DlwJOvEhBfvABZKEvWXGc6ng9x4ap
         fyslJy1O+KlSiAIh1GjpU8qEmgW4aT0dEmwxjTw87pTUE6dtho9WdxcoFuVRK7AMjFys
         +1zuqS/WNzhlkh5abjy9J3Lbl8hmUXCT5i7V+3Cok0+j24r9odv/G5S0OdCzzWjLDJ5P
         G0MxjpI2EnB1NVSTxiRLDQtbHlG92LdWbfQXc2O5A+IBbKCMgxVnDKyyGSxor7ACT5+e
         AtOwcbMXK3klUOxo2z1GuT7nirnrdHX+/Eb4hilgVXGXmuSsLsrH0M+R4kQScxHVzWMn
         FFQQ==
X-Forwarded-Encrypted: i=1; AL+hErGftJuEO4mn8IOwflMsKANsZSWJg2e1vAPQtU+HVbD+Ro1b6IxLsSNu6QEs9TAeqQpXQUGnWW3bnfxB@vger.kernel.org
X-Gm-Message-State: AB4q+uGQrdS1hrDRQamb+ssenilbqCX0PVVlIt5ar0mP7LrwbvR8MsSW
	XvS3lfyUZrSJ7FkY7J1HfrMfeU2P1pUM8Z7lNHE5kO3aNDqu5+Wcz4XEfOZ8NkLkWUc=
X-Gm-Gg: AZFdTZfywLZdi+WAQm0iGx1FahHD7DNKitUzUrvM3WFesr9eGNHJBUOTeHQhHbc13BY
	zW7Ta1xFGkDKxcDHNO3Ct3aYFDV+jNa+MGN2gTVkP8h3yOux7L8FyRiETqb4RmB3UzR0CYN5HSA
	OsWbs58wITj8FZ5DTViJ5UkpGOPiBj4Qh0Y5X4GhoxxeINvAzWib+b+VmoYe9pYP2RA/bBL3H8N
	5ebZ1WolcYcCel4Z6wcCqkwirl8UzOkL6CKGD78bqS9HyR5SZKJKEDlMrteRAtHGC9Du3U7cy3V
	LmidNixozCLT8I4S+4VsSl9ebkVlJHPpfi2/vo6GggmVG1A3/egR7+7tELTC4chlp+IlL0GgJ8j
	M9iIeZ1XdsBIaeVQi9c7qhOYeXdX49GmD/aiMspdRuvE/fyyRU78aqb6q1Hwd9Lgjp2fvTCc53i
	XMGZKYQ8vVlvIfKoEhUtJyVkXuic5FBJnwPSLaqWiWrEU1ThtkeApPWfY5xEiM2W5+FdizhhBw3
	9RjjiYKdJxfWPggEugBuY8vH445qLVGpTI0nVlUsHN5aT3e0HTZV9XR09b5cYsdHFyOyU84yOLW
	c2n5KPX2yTufgL2TJZ/p1YBszSXgl0FVsEm/C/75nBVzc2azreGAEm8TnNeWpRgpn0nE3kXfxBD
	pTBKUPpxRfOpe2YMETIueEurZavbSMMbVQAjeMExh0V397QgCEY4=
X-Received: by 2002:a05:6000:3109:b0:4e4:64f9:46d6 with SMTP id ffacd0b85a97d-4ec205e7a68mr9668155f8f.49.1797603032287;
        Fri, 18 Dec 2026 06:10:32 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:ba2d:4c5d:62ea:38e1? ([2a01:e0a:106d:1080:ba2d:4c5d:62ea:38e1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm15017159f8f.25.2026.12.18.06.10.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:10:31 -0800 (PST)
Message-ID: <0827917d-8b5f-499a-bed5-4858efbeeec2@linaro.org>
Date: Fri, 18 Dec 2026 15:10:30 +0100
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
In-Reply-To: <1aac87a1-3852-4f86-8a7c-73d0ce66bc84@amlogic.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi,

On 12/18/26 13:41, Ao Xu wrote:
> Sorry, please ignore this patch series. The subsequent RDMA and VPU pipeline refactoring will be combined into a single patch series.

I did a quick review, and why the current RDMA code is completely ignored.

Please take in account the current RDAM code using channel1 to write the OSD
afbc on on G12s with the Mali AFBC IP block.

So if you introduce an extended RDMA support, which is great, also move the
current use to use the new RDMA implementation.

Neil

> 
> 在 2026/12/18 16:09, Ao Xu via B4 Relay 写道:
>> [ EXTERNAL EMAIL ]
>>
>> Hi all,
>>
>> This series adds RDMA (Register DMA) channel management support for the
>> Amlogic Meson VPU driver, along with the necessary device tree bindings
>> and DTS updates.
>>
>> The Amlogic VPU embeds a Register DMA engine that can replay register
>> writes on VSYNC events. On GX and G12 SoCs, the RDMA completion interrupt
>> is a separate GIC SPI (SPI 89) in addition to the existing VENC VSYNC
>> interrupt (SPI 3). The current binding restricts the VPU node to a single
>> interrupt, and the driver has no infrastructure to manage RDMA channels.
>>
>> Signed-off-by: Ao Xu <ao.xu@amlogic.com>
>> ---
>> Ao Xu (5):
>>        dt-bindings: display: meson-vpu: allow RDMA interrupt
>>        drm/meson: Add RDMA channel management
>>        drm/meson: Add RDMA register buffer management
>>        drm/meson: Add RDMA channel hardware configuration
>>        arm64: dts: amlogic: add RDMA interrupt to VPU nodes
>>
>>   .../bindings/display/amlogic,meson-vpu.yaml        |  11 +-
>>   arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi  |   4 +-
>>   arch/arm64/boot/dts/amlogic/meson-gx.dtsi          |   4 +-
>>   drivers/gpu/drm/meson/meson_drv.h                  |   2 +
>>   drivers/gpu/drm/meson/meson_rdma.c                 | 601 +++++++++++++++++++++
>>   drivers/gpu/drm/meson/meson_rdma.h                 |  34 +-
>>   6 files changed, 652 insertions(+), 4 deletions(-)
>> ---
>> base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
>> change-id: 20261218-meson-rdma-f12131ce35b1
>>
>> Best regards,
>> -- 
>> Ao Xu <ao.xu@amlogic.com>
>>
>>

