Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747424;
	b=dp8UzEG9RWpUuk8c6ugnBOearkHivlJxZ5QxY57NQgVz0Q0YFsjWlsVTWPOO16NzUPoJ
	 VYe7/v767Jegd5SqM9ZBokrjeFHhJDyPXWdbKgVSuTPCSvrxB3QbUqx5b6ykdHz7hsW4M
	 IwqBBfNifUPfJRUd+JqkQvosni0UeHwMD0u+j4XX0aeL+9UsfpFhZhwG9TBSvm0/vyXjM
	 3gWWUwDTbS7RPt+MggD204f1ATqry+OzWpDlaVLQkBhR0FFsxRody60r6o8X/t8NYDvM6
	 0F82mPP3IEU62tKb7AY4JS70VmD/ZusiERWe+GE9lfIUAmIGr8UGNMk+2tjjigLo3fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=SYUzFSQski828FNustkrDB6qGfqwB792NERMtLs/0nc=;
	b=O4xsnmPsIdfdQzyU6+I02N4jhx+ORtGk8GDSow8rJ+E6gpbIFwCIYPztBGbDG8SfipwC
	 T8xnwohsInMOfSF3UlopKRaTdK9e7XaEg01Ok9E7OA2RDGZr9pPr+xkpycfDSC5qLRtAU
	 ZC21uh4/XHidqWNSsTLbt6ZomU7fZxHEZKDMn9fYu1KmT5Jnq1UdvebQw+vfQcIjDCZxK
	 AlE88UfZIfMI5g6auiGskV4YxwReDnKH3RRkvJYs4apz+sWqtsLoLFEsM6ZK0nqEnz9rz
	 dbc1/Hw/k982H5+xXuPaENeQUwOtxqcvzeTaU+sfWfulJvPZe4OtYZW0pO3lZCqVEDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RzrBuiCy;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3DEA606A330
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 16:30:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3DEA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RzrBuiCy
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so33279765e9.2
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 08:30:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796747422; x=1797352222; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SYUzFSQski828FNustkrDB6qGfqwB792NERMtLs/0nc=;
        b=RzrBuiCyY7HNa1U8HxluER4wekH5R9j97YNX40a4LX97xFBQmFeCzS6vmas2h+8+6T
         13ouFRiolPBpMg9sH9eo6wflRzPflX/m0AVQLD0ARTxPhiZ0FSvMNVV/hPLfMwYczoix
         XA2W8Gu7R9BElCj3j6RzE5+m+yXMt/udf4VEhIIQJLHOHRj4ypIqfJNE9KfXz8PPu6R1
         +WOrn0o5wAc4/aefpKzeDAQCKBPEqkDEQBCaGuvHIOWUvfPSRRAo71gw01ZnwtLeV70j
         eH8oLKxTiLgPVocrFUYu1/EZdetc8XHuB8KyeDiEOH/tFf3ENaV+7y6s0pw8Shc5rbh8
         Hjkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747422; x=1797352222;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SYUzFSQski828FNustkrDB6qGfqwB792NERMtLs/0nc=;
        b=OOmh1w86OIZLsme8kkKkz5hgEqI588LGkdnohrASPQEOQaIgQNsvs7lqE2Vqd8satQ
         bNvV2SeIk4w8bd55P5qC7yV6lptXC3iU0Xn8eg5mQpqCAf2/P5Ig7y8jC0l1dYvefLTJ
         G8KkHLdSqhjAb/pO7hfFr6U6ojGOQPC6xmJIEz4OssUmlxUzQjSRmmJbgiDBxt9jHE0b
         RCd50z/A6q64Lu17C5cnAmVyuXJS5sgzOhEvqIibCxr582l/usGbCSGibuyIAXruELIr
         lBVgKucEmH5LSvEu05yvVhipLXGL9YSe37BfGntUamGRcjgA/HuM3QAAs1yz3MpGJSf/
         rtDA==
X-Forwarded-Encrypted: i=1; AL+hErHVLyEXTaFsB9vv6i0svZlplumcJoSFwkucnfN+n7MDd3eV51Ie1SOIQwT1Sj3GYFKRvLIFY3jIyQsi@vger.kernel.org
X-Gm-Message-State: APuU4Z9B0KQ35ZJx3LqRnpO8x1+UVq7mvFi1z9mvp4n92BOVllSi/Rpj
	O/Q6IiK2LQCAq8G4bUi006846BsWlSgj7uAp9Uy0vsvK0OEYPiEG3ukWryv97mlabKc=
X-Gm-Gg: AZFdTZdPiSv6Ncq4hd29TSqoVbjaF0LmTkFXclHMYISbMikDAbALPzhYqy1CXOGpQv1
	Ae/YyOCbpz3ctxh4WXTKuXqXyqPeQNAVfiSz6Guw0wGJPWrcsCHVyaGBOPnpur6aUOMh0XATOnD
	egfAk1rbNro7q5O+aLNteh57Iy/yS5+Zz56fAPA3Zf3EFDSEtKZ9Yx2Eqeb6Ftxs1YYw7NcYYJt
	le9V1pVt4U1cCKoDfkr/tglsq/CS05bfMB0c1Mclh3GTR8oNfmrqtKREqcKGQ4Ak27JiDezqM1E
	AmEab8HE6kGEWqcen1yElHg3lvxLOOU0iqrwD9r97WdlDQ++CwdUZp7tG6BjDH+L3Ave4dOPwaS
	DT6Z4kIE2QkIiTNGkXFvVsN8jtQ+8u02bP4oblRsbY0thiFLYpg1gQXBOKjpOlW/4uCjU0vzp6b
	kSEYkpxhYyT3lznILLdO/3fxWno5SNN6xK+frrruyfJHAEbhg+JWyK5wSKK3KCtQH5sIkLr6CuI
	AewoeT9SHhrPrSUjIQLytouPrmOY4HE2YnbBiCPhu+60t71dX35dIIEZcXBUM3xZOx7ngvkz1xp
	hfVDemwA2593qyhOA+YHvSffoVuuocBmn3KALw79k1TglLdq9Gv2kcaZbSE/m/J9zk9bFMGZdKx
	Hcpg+TUkD
X-Received: by 2002:a05:600d:82e1:b0:4bb:6a5a:7824 with SMTP id 5b1f17b1804b1-4bbeb8eece0mr307303495e9.30.1796747408638;
        Tue, 08 Dec 2026 08:30:08 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:9658:bcbe:d2cc:2ab5? ([2a01:e0a:106d:1080:9658:bcbe:d2cc:2ab5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bd2e70sm82405665e9.8.2026.12.08.08.30.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:30:08 -0800 (PST)
Message-ID: <5cdd814f-27d9-4429-8b7e-f022d232a199@linaro.org>
Date: Tue, 8 Dec 2026 17:30:07 +0100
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
Subject: Re: [PATCH] arm64: dts: amlogic: meson-g12b-odroid-n2: use FAST_READ
 for the SPI NOR
To: iav@iav.lv, Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261207-b4-n2-spi-nor-fast-read-v1-1-43ca235e658c@iav.lv>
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
In-Reply-To: <20261207-b4-n2-spi-nor-fast-read-v1-1-43ca235e658c@iav.lv>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 19:04, Igor Velkov via B4 Relay wrote:
> From: Igor Velkov <iav@iav.lv>
> 
> The MX25U6435F is rated for 104 MHz with FAST_READ (0Bh) but 50 MHz
> with READ (03h). The node asks for 104 MHz without m25p,fast-read, so
> the SPI NOR core reads with 03h above its rating: on ODROID-N2+ at
> 111 MHz, 36 of 50 4 KiB blocks read back wrong.
> 
> Set m25p,fast-read. 0Bh read 200 of 200 blocks correctly at both
> 111 MHz and 74 MHz, the rate spifc picks once its divider rounds up.
> 
> Fixes: a084eaf3096c ("arm64: dts: meson-g12b-odroid-n2: add SPIFC controller node")
> Signed-off-by: Igor Velkov <iav@iav.lv>
> ---
> Tested with an overlay enabling spifc (eMMC at 4 bits, SW1 at SPI).
> Divider fix: e547ac8cabe6, spi for-7.5. 03h at 74 MHz also passed but
> exceeds its 50 MHz rating.
> ---
>   arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2.dtsi | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2.dtsi b/arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2.dtsi
> index edb7ed6b0ec0..ada12e5ae0c3 100644
> --- a/arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2.dtsi
> @@ -300,6 +300,7 @@ mx25u64: flash@0 {
>   		compatible = "mxicy,mx25u6435f", "jedec,spi-nor";
>   		reg = <0>;
>   		spi-max-frequency = <104000000>;
> +		m25p,fast-read;
>   	};
>   };
>   
> 
> ---
> base-commit: 49db8ad2807a09ca535c26eaac1b4dfe13b8db9f
> change-id: 20261207-b4-n2-spi-nor-fast-read-946abf21a9c3
> 
> Best regards,

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
