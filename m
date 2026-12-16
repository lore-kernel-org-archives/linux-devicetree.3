Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438798;
	b=2JR772yJTnc3SBldUzUhLj3SX8SnthoTnc/QNjtZipuSDq+k6ph1mFJjT0Kwl++LF+hn
	 Tzx9N//XZZJRKVdD3AAhMYx28kkwCEfLdECUz9Efif4f3jHTQXw0YP08MNSU5DabBrRRm
	 1Nwp6IVLDI1EZhjg/06Yr01lqq+5ijcPrh7NbhJiNQKOjCNLnlvZ4mzZDa1gUMVfPyRSP
	 s1xL1NAogTZTbTL9v/67Ifs/Us1wabIMN5n5+d1nrmjA2g2yXxWInAvpFE1mkAd8vIVVz
	 ZCXJR2upYACsZcNEyWd2v2m+F3YxgmvSwFUtOx9uN89BQiaPoko8s24BLmVR5pLLtQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=zR/nvBsWHF4oPqH6nhgV0V8poind3swEhNlq4+TewBs=;
	b=m490+s1RMTCksr2V5AZRzsvciRQD4Lpx6x/lA+Yk0LmMxWLzNK4MBGMgAWuL+iWOLSWQ
	 t4hMgGBtMUwR+oaNliiRyISIrHtUU02g5IzKsFFKeKyNgMeYchB7645y+duil8mLgIms4
	 2MpJ9RYM/r1zg73l4Zol7cK2NgJ3Z+e+eMBJ27Ha8FXMAJJoMJt6OJPhsPfhmfru3MqfQ
	 nawc0P8dSIjXPl/dWpmEfLdtwhGRNRZHpbLBbqqcgFXaxlplXsXK5DrYkssWQhB3uPtKz
	 wpp7guAkrjUeqWF/iU6t2xLDUj+Q3zThxOuJU1du3DiDX9p5ZoFgHrcwgLEif2wp/CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kXSU6IK2;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73034606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:33:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73034606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kXSU6IK2
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so19276275e9.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797438797; x=1798043597; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zR/nvBsWHF4oPqH6nhgV0V8poind3swEhNlq4+TewBs=;
        b=kXSU6IK2MXUHxrNXsee9hNnWv4wGobU5jDld8Cm/IFmES7yb73MBR59KKsB/tlA95t
         jstXheKMFEYgLNtjU7lSEw55SanrgT16zLcG9JcA+z+Cj84yg3xe/chGK58YkurBiEpR
         CVC4s9vnaCRmwlnchc01AN5HZ0IpjCU9wMdFTEkufW8iU9CIxX+YdCVfQA0o/dIuhyug
         KErGVsR+aIuxTGD7WqM87KMdZ2B0LHze/RtLv7rFOEFrG0cyZWRj4sdrW0y1Z7973gto
         U1aYV/Xjl5DhYGMQoC6u86IKLwK09zDaVW6ybWYhaptjLaaEhVoG90d5eHfdl9FKw7cF
         P2aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438797; x=1798043597;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zR/nvBsWHF4oPqH6nhgV0V8poind3swEhNlq4+TewBs=;
        b=Xx7KrMyPcZFGbBbOFC47awpyV3+c5rfHQ1k7JT+dbKIg3xPwnTF7o/s21KZ0fvtivi
         t9RHPocCcD5Lf3GiOAlcRr8TsT/TrUrOFIw6Jx6IkpziwXeIeL1hqMwBX2135Hk74b0t
         RMKF0lpBsTJVHPeKQzH/h6vbXYRLZfm/Iv1g8FiY97SdnQbCWigYWHlVPyQYMpVGcxEH
         Xy/PWQ79/LtdD7RHWNPX8v++cbeouNz/pY+vOjiGzH6RckWUHJWXGNoG2fIw6tAzvZrG
         GTEvvMTVMnKQN/cVbraJUVBrm4NVxbxxngGnuP/pYXQiOBowKNFH20yhEACRa+AHVMl0
         gvZg==
X-Forwarded-Encrypted: i=1; AL+hErFokhIrIajT6Uub3lg6k0CYnD7mXR1Qc7l31HqSSagDFN+9Vd7PZolChQtXN0KwgJlTR9N+7S4gObC6@vger.kernel.org
X-Gm-Message-State: AB4q+uFgdK6sy4iLauAkMTEFWoQ4ftBzRnRFmMNLjDR+ImK9j/Y+SUQj
	keYz0gpBAb6dl9HuKHIJlG+j+TTCorv5XwjgpQVTmQSCvo1n7CaOmnNcC95a+ZOnYko=
X-Gm-Gg: AZFdTZehvDLYg74/mar5aVQbouc9tTbivFMFjklPwEZxbmyxdyOLKes0ixkuc5b8Xja
	btvcf+Bpl0REupFH86Tgny0RDM3xBRzTOqGTmk52BOonljRLmQj0d6H/27jPelAXSPhcOZmOymH
	E/OD3rjD4rhnolgWivQCNNIovXbQFRC1hUKLFqoP3gZPQRf5j4gDUeUkYgsyWoE6iiiBIn3Is3N
	kj1hlAOKq0s9JJcW/bCZ+oJAjuAi3c8gpKNU2BTw2yea7BXgQNFAI63gk/Z8hveI/6F9GjGZOUq
	yQ9Qfq+pNqjIqyzK2yB6QnQqqRwzRS/gL5E1YtXyYT0RRSTeCI1JDbigl2HzlcTw1d6tVE4ZanV
	PvmyNOLwTz7QxotdL/QmBUzRCqiVFecHNwweRA72Y6URQHBee6D15V/hJy8r03mUz8C4rG+o105
	kJysSMf341ZN0cS1RFmHTjy00DyrKOQUu5pJcpKIWvGz/KoSyGIV/mmvnNlQxadohS3Ym1ZXIrE
	805m4SSGc9yq7mwv8vSvOTzCA8qqtRTOEkE3UTaVuQcIDjQFWI679Ies9/U9dzckA552MO/LRXh
	9s/V8RKx13iTAfzKxNsplpRBZ+B3QGJ9RWkMNfjDW7TV/2/CJ9lYGBVVvu67u5jGzlXQX0+wFY5
	ChKinA0SyKqgiTUVlj4ssFnVny6fXXQ==
X-Received: by 2002:a05:600c:350e:b0:4bd:8751:8a59 with SMTP id 5b1f17b1804b1-4bd936bde51mr56210555e9.18.1797438796607;
        Wed, 16 Dec 2026 08:33:16 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:77a8:e8de:7c85:22dd? ([2a01:e0a:106d:1080:77a8:e8de:7c85:22dd])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm119731915e9.9.2026.12.16.08.33.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 08:33:16 -0800 (PST)
Message-ID: <d3e6a01f-87f3-40d1-8112-a6c8e20f5ffe@linaro.org>
Date: Wed, 16 Dec 2026 17:33:15 +0100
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
Subject: Re: [PATCH 2/3] soc: amlogic: clk-measure: enable the bus clock
To: Lucas Tanure <tanure@linux.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org
References: <20261216161258.1715473-1-tanure@linux.com>
 <20261216161258.1715473-3-tanure@linux.com>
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
In-Reply-To: <20261216161258.1715473-3-tanure@linux.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 17:12, Lucas Tanure wrote:
> On the T7, nothing enables the clock measurer bus clock, so it is
> turned off at the end of boot as an unused clock. After that, every
> clock in debugfs reads 0 Hz. Enable the clock when the device tree
> gives one.
> 
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>   drivers/soc/amlogic/meson-clk-measure.c | 7 +++++++
>   1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/soc/amlogic/meson-clk-measure.c b/drivers/soc/amlogic/meson-clk-measure.c
> index 645da75f3675..78d73006564b 100644
> --- a/drivers/soc/amlogic/meson-clk-measure.c
> +++ b/drivers/soc/amlogic/meson-clk-measure.c
> @@ -7,6 +7,7 @@
>   #include <linux/of_address.h>
>   #include <linux/platform_device.h>
>   #include <linux/bitfield.h>
> +#include <linux/clk.h>
>   #include <linux/err.h>
>   #include <linux/seq_file.h>
>   #include <linux/debugfs.h>
> @@ -2000,6 +2001,7 @@ static int meson_msr_probe(struct platform_device *pdev)
>   	struct dentry *root, *clks;
>   	struct resource *res;
>   	void __iomem *base;
> +	struct clk *clk;
>   	int i;
>   
>   	priv = devm_kzalloc_obj(&pdev->dev, struct meson_msr);
> @@ -2026,6 +2028,11 @@ static int meson_msr_probe(struct platform_device *pdev)
>   	if (IS_ERR(base))
>   		return PTR_ERR(base);
>   
> +	clk = devm_clk_get_optional_enabled(&pdev->dev, NULL);
> +	if (IS_ERR(clk))
> +		return dev_err_probe(&pdev->dev, PTR_ERR(clk),
> +				     "failed to get clock\n");
> +
>   	meson_clk_msr_regmap_config.max_register = resource_size(res) - 4;
>   	priv->regmap = devm_regmap_init_mmio(&pdev->dev, base,
>   					     &meson_clk_msr_regmap_config);

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
