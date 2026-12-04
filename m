Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372197;
	b=RnlLwM4TApAbJDfYfV1/fLraqzBbmOpH3DVC3gZYdg0AS+gqKSduMfaHkpTndeoB0LWw
	 2i+df4e69rDNU3zLihKmzORmoYbYf8Oc0Hy4JL4v3dLD0hjT2j4CSaI3/IxiLurtdGAhN
	 pOybL9WZX9IlgGrWxutedVfgg6Ho+TbT23fk8zH6wM0lSRAgvem6GlhKCG9JsfX1qzqs3
	 gUpckLaRzAUg5FxlmVlml9kQzFo8c1wRKgUepFbBCWteA71Cn8+HDSSzFmPzgJatrtbN5
	 k+pEvz9hox9fHPv67i/juZJ1ESDp6sQ0gON/y8ooSnzLd5mD0uJN+kEOZ4nRZgDjLqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EvPd4xZ1wFa5dCuAYwXwg0PUAwyh5QAUwNhii6hmDzk=;
	b=ZrTW9v2dXgh9KDu3u/f32u0hR2Q+LZSWlykM64GEF6b5g9Y+nWh3ounfAh1WIB8Eq3cK
	 xs8vDM1SSdJe2l5Y71qHiuvpmImSYhABu7Ubi5rOK/yDeECl1HcBPusb50tf2mFJj0q0s
	 qH28JRymcOy+8KIN11qEapbg8oubYMp+Ij9OMx1m1z0K4Y5ZMKEJnHhabiMvO1vO5WO2l
	 LiSQm/1Kwh5wOc4hx8xT0BgM3weIFn5Jv8EJo9PBzmhPaoMw02SuGE310sVLdIQIjDtLr
	 nzpGKWvzIyMcmq59JLSrbco5uSn0CkhFJQJll6I2pAe4qcI8KtA7Knb1KIjTBp62n2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ou3X0FKW;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2039B606A322
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 08:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2039B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ou3X0FKW
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-492f0a1b685so569589f8f.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 00:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796372195; x=1796976995; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EvPd4xZ1wFa5dCuAYwXwg0PUAwyh5QAUwNhii6hmDzk=;
        b=ou3X0FKWFkVg42rcK4syEkQYh1jrlslSIZLJ1T7CmAlpqvIrPliiEMFSyPfhEW13Y/
         OWjtZfJUXFqiuTmXfPEF8TreYocjdautNqMfXTfgVepg7rQJW49l8EsWdK5pV3nAXhPs
         sK/ur3X3XeflaFAATlKIvlXckdBkPR2qC5+CL19iMcDgXXDFcJC+/Nd0E1pH256sbDq4
         1fG880UVplFC6rMp1CoW7ebtQAvcMu4UqALdkEyynb/81tHEiBBcgCXrcbHJ8MuQQ9xs
         CRkXXWcMJWcrSCj5b1+DN0fFwxMU3uUeq/ZXZ+4/JdqjQT6lEoYXst4jxhXxdAcIL0mB
         GjKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372195; x=1796976995;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EvPd4xZ1wFa5dCuAYwXwg0PUAwyh5QAUwNhii6hmDzk=;
        b=S5QTsz2hgIoAVpNarO0RwQi31IgXjd+z4wbOn3Q9nSPEkx3qmhjDirnhbqxGOrUnSG
         L5JUxq8gRePfj9rb5gZhZMjhI5UulVMGzWuDN8RTfz1Le5XJWBJOx14vgacWUAtnJkB2
         jN6zWdD8k8ZSoEs5B5SaHEibtexlYmISggSUUaHavmbm0IfuVH77KMP7VsqjvAAChLaA
         Ltd1sTNU7SRtBtsqtwnt19XzbvvZc+6gm7paP/Lm4XrZ7Cd9o+zfgjmN5jIsStzCafh6
         ogGem1ZSw1CrcLbcbu1P2RNfWchfUOnZts3Ru7Ech4DcukZ4jFUetjX3GBpDZEmyFVzS
         /WKA==
X-Gm-Message-State: APuU4Z9vm1AfFbp0jINPsO9S7lNDFb9G+C7zjmbnuzZ4tS/NgPbF/lSP
	hnxFUpXtFlURyAHbv/wVS6xBdAehSl3MPmL736YWFXKg5dDu81fQiu9gXWSfCsdyqjo=
X-Gm-Gg: AZFdTZeHI+85SqutkjVVFwj189SHFk6QVENHBxUh/PZGn97qkM1dNsdEgGRoA5YwulD
	fMjYWMARit18HkkHebKPZoAkSWRcChk5U7TAB4fdD5uQqibVPysBm9EHAnEFdb5Dv1dm+0rU27B
	Vx2v4udlRyA+lMazUWDBXpSTQW8RItX37Tv7R5kJ7ytvX0X1nkhEnMezjrkmKTCdHDZB6oK1xew
	gqytffif39FP+u036HTCLWb3jeE8pNKTpppqoxXaq+Xt95yWtCz248fz0nuPokswvcOVE6IirZt
	ShLXmwyN76lEUL+V33W69bNLUOVBWnOk9zhgBhPNAJrThWsYYwFxvuuFbG7SN41Wfx0A14zvhZy
	cVGUHBpADaQs9X3cKLCkIJOxS8ICEO3VNKnvK84ZxQyavxnQMPwl1gIt74hCJep4Ef3LSWqmGww
	sxI5H1JHV3Of2UGR0C1oRpJWe5/6UtKFwWdk5VBKwY937XB6j/uY1FA1Lc/qqtY5bdW5Gs7Tmck
	EgdsP44jMcBlq6lsABOC/22WY6IU0U7lwtG1Hn1kwgxJ6kTkQqTbRsH3d3vqDh6E7ddnH7Aed6u
	UpWfEnkLsxbpFO40M+6L5l4NpREO5VAoNgZKcdnB7NG+EHI+OjKw/W/Yh6trAkIzZ4KsNxq3sZF
	vCMniE+8=
X-Received: by 2002:a5d:460e:0:b0:4ac:2194:755a with SMTP id ffacd0b85a97d-4d1ebc9fe37mr1646970f8f.41.1796372195390;
        Fri, 04 Dec 2026 00:16:35 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:493e:6a41:27d9:9f19? ([2a01:e0a:106d:1080:493e:6a41:27d9:9f19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8b6fsm4034716f8f.10.2026.12.04.00.16.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 00:16:35 -0800 (PST)
Message-ID: <e04ca770-194a-46ca-a7aa-b187d8929073@linaro.org>
Date: Fri, 4 Dec 2026 09:16:34 +0100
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
Subject: Re: [PATCH 1/2] arm64: dts: amlogic: meson-sm1: Fix the NPU interrupt
To: Daniel Drake <ddrake@baylibre.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org
References: <20261203-vim3l-npu-dts-v1-0-66070d7ff83e@baylibre.com>
 <20261203-vim3l-npu-dts-v1-1-66070d7ff83e@baylibre.com>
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
In-Reply-To: <20261203-vim3l-npu-dts-v1-1-66070d7ff83e@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 23:02, Daniel Drake wrote:
> On SM1 the NPU interrupt is SPI 186, as confirmed in the Khadas VIM3L
> vendor device tree (mesonsm1.dtsi in khadas-vims-5.15.y).
> 
> Override the interrupts property accordingly. This fixes interrupts on
> the SM1 NPU and allows NPU jobs to run to completion on Khadas VIM3L.
> 
> Signed-off-by: Daniel Drake <ddrake@baylibre.com>
> ---
>   arch/arm64/boot/dts/amlogic/meson-sm1.dtsi | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/arch/arm64/boot/dts/amlogic/meson-sm1.dtsi b/arch/arm64/boot/dts/amlogic/meson-sm1.dtsi
> index 8f5b850b1774..dae336d5f820 100644
> --- a/arch/arm64/boot/dts/amlogic/meson-sm1.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/meson-sm1.dtsi
> @@ -587,5 +587,6 @@ &usb {
>   };
>   
>   &npu {
> +	interrupts = <GIC_SPI 186 IRQ_TYPE_LEVEL_HIGH>;
>   	power-domains = <&pwrc PWRC_SM1_NNA_ID>;
>   };
> 

With the Fixes:
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
