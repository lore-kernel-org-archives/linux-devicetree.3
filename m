Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323764;
	b=D7dlROa/n50S/2L8Kx6tWaLeyl5EeAfN1BeShaeqQTbFr+kZ7SLliQ1JRdfV9pmxA9aL
	 NWXVLWBd3kzl7oLD6GNMvmECpSZ34WYGbCgQoSAmf+bsStEVQOX+yQmo3tIq5i0UUiKcy
	 t41J+oiUuM9MACsTpuBni3zNHQeSxV5Fr78PrCU466edZV/uorz17rtEHkEx5HJbUvjiS
	 5Q54fv6RWUsLyamYeWpCDloHGgL7+n/hz15TAb07b5zhYKoe/J66gV0RcEF2p4TIdaVzg
	 b0YzhEpQ4Nuy7UuSncsM3FVg+hhjjmHrisyKjQz4dOY01pNISA8abmPFsIYgcVHgkQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=7BtfB6sFaMgPDESeaMQ6+JfGFqj0Gu4ta+XnyCY2bfo=;
	b=tM7j+nfGgqSe8Y9i0rLgvcekdCoMUoAiDmKTMYutLSWAag28MWrlKnBCnplvRD+3ARV8
	 LP18ScuCvQx2jikZgP6C6rSdTysKDdlIVy7ovOdGkr+npIWl0tyPR12Ato+NPMv+X78St
	 sXnCLUqVs1lawGo8aAHE5q9CLmincF1Q54cY1v14a/vX4TRXrf8TjmPZSCC+y5OK4km/9
	 X4TiBf2NNEiPvNZCS3ScszNrkO0Wb0L0AO1x7Pi03AM2p2a94KTDXTo2NyfvAYhZRik0U
	 1l7s3OylgwQcFACVM77ctp9FQz4uSLJ/2zs0fxxIza9PQkrHNOi5uT8r8+eNQmLlFxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="bpz/t6ZU";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCC7A606A32D
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 18:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCC7A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bpz/t6ZU
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso210717f8f.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 10:49:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796323762; x=1796928562; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7BtfB6sFaMgPDESeaMQ6+JfGFqj0Gu4ta+XnyCY2bfo=;
        b=bpz/t6ZUOnOlk3ptdO6XPuSWtqjN/XFIY4wswMq3YvVvBPN1yDbxIB3j0IFtNOZic3
         ChQF6N0tDXHfOs3r4ncU9HD6oYJdjzOOz+nqWvWCYaV7QYxBFy4WnkEsfoYFYbeiNmoY
         iOxMvG035C/NU4NZUP6pcV/7Q/XblDj9cgKkTmQRUuLDHc5PAp8NNSYo8Gf/VVng4NET
         CZ513qlt3J9lbI9kBqpMOfxfQOZkToMs48P5zxW1/OAgJ7TFMxXZt6l/6dPBx9T8WjTH
         vOQn5frJAuM9XSyDQRPrE47rc/ERgh7pI4ftB377vGAcR7c1R5qIztnScfgSn3RvT+Bz
         aOUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323762; x=1796928562;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7BtfB6sFaMgPDESeaMQ6+JfGFqj0Gu4ta+XnyCY2bfo=;
        b=MUVq4CEM7OlLkXDsDBEZ2r73j+eO/aT/iU0S+8SSz3ZUEL+yHmwxz6pmHTJjQ15UI/
         w/G8kzxys3FYO0F1azD28a6ouAwFfaA6XN0Mppah01mCUCshKLAJVc13eu0YkzXmYO6p
         +1jOYFxHwdx1ciJILk6qlJIFbot9XzNRYRF4OiOFbQZPFmysGCvMtMMPtW52ysMEHvpT
         mMArjRnklAQlUTbYJied8TOo65kNmdOQ3HK/DUOvETu91Lcoe8gfDa2ha6xELU+qg+aA
         dpcyxVHXHCa69Wx3kBely89az/5jdjrv+koM2Ey6sVLr02FlUGhFzCuRdl0SRa86Nk0r
         2ngQ==
X-Forwarded-Encrypted: i=1; AL+hErHM2stXQyzfR+eCEAR2urXzHRChqYkI/egtfjXoQbAbKpljd2ayH1udYJV6o90zgeeZTy98Cc+I5jgM@vger.kernel.org
X-Gm-Message-State: APuU4Z/3iMME9s9nYTgg45OqL1m9irRXgw5Xrz7XzY13i2/IeasREHYk
	NoiA+6RqGBxohSjSToth4WnkaF5WhJ4evJOufbDY5eytANxyVGq8qX33FUak1cV3Kfc=
X-Gm-Gg: AZFdTZda/0aSkyCn6+z7u7g/nJ82a5vfm24pbzHZnnP9Wqvmja+VzwGkx4wenWFmkQ9
	hGXe6E0DZxVeafGsSiX9KjcxlKeFXkrBFlee4UXoaeI+uwGPxJVQsudVyUpLXGMY3ejSgCeEvxh
	1tuvYYb8F4nc60aUlsgvoHAPlPphIxnWS5P/hREU+S6ydxzfmuNYMybQ4HD5clO7gQoWE7FzcUo
	RnNyEA9rakTkeHFaFeOibnH+wEliQuyKv5pCsrhYw0Luj763g8CQGVIyrDVhSFzwwycwoGV+KZI
	w9b9/tlAsnRa/ERZ7A4jjnyaoeK1/2HyUMfJ0Pl+oSCZezb1L+Tii/v4ARUf2Lht2jArmCzv03U
	8NzK3H4cm4nbHkZ+/HssamKniWu3cPOETKNFidKI8CKSkQ8m3JSLC+Hfvojehusv5KgDaSlpKeU
	BDk/i3N0OO1hMFXnZKUU+5OO9Em2tzTDrFU2ZyR1wrsVgjGZYmb/AxrH+8laSL8bsBRD1DWjIbB
	H/nfT6H9i1/WKpIl2wGQP7LG4dkdkolNTFNJFPVb+tWs+vKMiPgbSBrq29DYAp0QsVQWpNZa9Rf
	9O7EpAdg0TvohkM6KGk40FAjAiWbJgpberExr7orJeMf+ireQ2qeo6zFBfb3HU433Tnj0GGQlp3
	xc2955+Zb
X-Received: by 2002:a05:6000:45c7:b0:49d:7da6:7d4a with SMTP id ffacd0b85a97d-4abb3956500mr56552185f8f.34.1796323761998;
        Thu, 03 Dec 2026 10:49:21 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08a6fsm800452f8f.56.2026.12.03.10.49.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 10:49:21 -0800 (PST)
Message-ID: <6ffb6ebb-dd57-4ff1-bb02-f4ac2ea08878@linaro.org>
Date: Thu, 3 Dec 2026 19:49:19 +0100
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
To: Krzysztof Kozlowski <krzk@kernel.org>,
 Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org,
 dri-devel@lists.freedesktop.org, linux-pm@vger.kernel.org
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
 <20261201-meson-drm-create-hdmitx-phy-v6-2-5ccdf57a6cf5@aliel.fr>
 <20261202-nostalgic-cherry-caiman-e0b82e@quoll>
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
In-Reply-To: <20261202-nostalgic-cherry-caiman-e0b82e@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 15:25, Krzysztof Kozlowski wrote:
> On Tue, Dec 01, 2026 at 09:12:50PM +0100, Ronald Claveau wrote:
>> The HDMI TX PHY found on GXBB, GXL, GXM and G12A SoCs is controlled
>> through registers of the HHI system controller and has no resources of
>> its own. Instead of describing it as a child node, let the HHI system
>> controller act as the PHY provider, so that the HDMI TX controller can
>> reference it with "phys = <&sysctrl>". The PHY itself is instantiated
>> by the meson-gx-hhi-sysctrl driver as an auxiliary device.
>>
>> Add the "#phy-cells" property (const 0) and forbid it for the other
>> system controller variants. Add it to the example.
>>
>> The HDMI TX PHY registers differ between SoC families, so the driver
>> needs to know which family it is running on. Add SoC-specific
>> compatibles (amlogic,meson-gxbb-hhi-sysctrl, amlogic,meson-gxl-hhi-sysctrl,
>> amlogic,meson-g12a-hhi-sysctrl) to select the PHY variant.
>>
>> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
>> ---
>>   .../soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml       | 17 +++++++++++++++++
>>   1 file changed, 17 insertions(+)
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

I disagree, this is messed-up, you can have the top HHI exposing the HDMI
phy and have a subnode for the DSI PHY, and there's a CSI PHY which is also
present in this pile of registers.

So either we move to `#phy-cells = <1>` and a single driver can register all the
PHYs and we also register the DSI phy to the subnode and mark it as deprecated,
or we add the HDMI phy as subnode like the DSI phy.

Neil

> 
> Best regards,
> Krzysztof

