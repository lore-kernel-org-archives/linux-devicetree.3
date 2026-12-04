Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372210;
	b=JcWZD/6bw83oMVw8ODftbY1idy/abhlBRqM1+xqYwp4NG4TRkCte1SDA9p4gg56PJEbe
	 7se0w+L59MNIOkyuvJH/uca6Ofwkx3gJkfpNnMAEX7RhKza+KkhloICaxMC0V2yD+9B6Z
	 4MOed1CtPkUYCrkaUzgTp62idyIwHX05VyIFW4gSYVoGsVf3TFJax45lHQfac0/60hHkU
	 jJrKHVvgTzOZPrmNTopOIDY7o0wunh+KkNwboUJa1xNT+Yx3epTxMaYVpvEi1IuJ5ZvFt
	 yH1KFrmeCvVArhCY1H/jrH4JWHe+BNuZobUsqH3PWqTgW1X4lAvfvx/5a7lsEf3ACEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YbW9SoKPis/CvqnSeFuTG033UhHFlG95yeD1bY5GAz4=;
	b=arYq6Ahdiy+1qk2XAob0bggiB0BzI+8QPsKgCDj27ilfbbkfQ3fd3ckKz+XGbxNtLMGq
	 ObIiK5+Z7CDimKkHSSN03BIzo32SjObrCVX91Y2Vag3JJpr8haq0WTShu+MHdU8veuTTM
	 txJhwoNC/+FJZpDLk0Bl1RXM5YpCXimjzsizjquspoBxiSCwH46vgTo0wh5PByKIyBO7J
	 jKsOQGvVNLDNDsfi1SAce60gu2HnhLlI8nKlyB+BAUJ8AE31+2+DM0tggMOeE4sa9AQAG
	 izAvgX+Rj4A3WhyykSktuOGo2l5uHw/IIfhwPfPeiZwll3gRAzmeVX0+IvoglsJORbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="V2w/ayjp";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D424C606A322
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 08:16:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D424C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=V2w/ayjp
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so3883985e9.3
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 00:16:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796372208; x=1796977008; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YbW9SoKPis/CvqnSeFuTG033UhHFlG95yeD1bY5GAz4=;
        b=V2w/ayjpPrXipOSgYQSZhKD4/jZOoTjIY5OecZoJ2tG4UMJMfh1oSTix3VAxubEYiX
         ziDuR2U4o804/jNNZghIR+fH5ToD4TmJrxAei75HjOu+wHJWkB6Xc7poMOHo13dWvPM+
         THPPHA0DZhEHhZu2opwQYexy6IrVRf5PchsQGr637//5P3FFHhDVJwaYcV0PR64bZ3+i
         pyubFd4zMgcqsRp5cQvYhdnCCzFnSSm1TWKkvx/V4JUx2GAv7gxUye4HlE8YEGjxL3Um
         N2bfzOhVqZiM++7t7H6jBfav6RQd64qweP+oCHXITnPWhaOUFtcgmWHxBPiQW3JjTmiT
         LPlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372208; x=1796977008;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YbW9SoKPis/CvqnSeFuTG033UhHFlG95yeD1bY5GAz4=;
        b=iTMipbheqCxhYkKXvyaO7QkPAA2q63d1fEKOyIthBk/gCkuQLHXG1bt1V/cnf/UYwc
         MWAOBbd9QeW3hwr+tCxdmSYfHLHm5ysvSkj0sxHJjgF6T3xTXdJMZ5p3jEqCSIqhsnrt
         DRwApTlYTdA913GfN/6uXZdBXq0LeEx+yyv8Ll7o72lASmtyYV4NKGuWt8gdL63iuk0F
         zjNu8rvHbF+3KRapgYUZcD3RUk8x2NlGARTk7Zbc5xA2rrWBJbbz9pxpJiyqwptjuRl/
         PxYMFl43JOflWbPuVkeaTemHQo4ZUQzbw5u/TsZ3o1zbBJT5yL2ovxUw35gZbfJUs+1r
         HJZA==
X-Gm-Message-State: APuU4Z9+JeSvw4J+TMvcMEEVeLdzva69OsC5QGndjPQVAHmbpIKYDWNn
	uJp1jgelHpr8QW/f4muCCnquf2HxwQpXFOPhpbUjRlBNBGktSFGrgOtnE1AlFH0OvuA=
X-Gm-Gg: AZFdTZeT1jowtD+iA6m82662Xl6iCN2V4wm8K7BGGcGHdFPHqTMXY5DRylNllNvcDti
	ioo1ZtVBLnsrpaatt4sUOddcHTOiXMRYq+hMNSNlKA2qoJU05JSRzuYrNOcEpQQubKG9sfUwoYK
	QzLGF08n7ouPoF+OZRd8rl4mcbVMQgrLaKFdry3uGudRmoAy97UubQT784Hu2SzUPmDzmpSQRoT
	ITdKHzY+XglvApW5yl3yUo/4I0Voh5pExvN5SA2FL97mT4ecdSflvakL1g0yW5lhecQtlhWhYCT
	bp2V4bnq3ckxeIZKvQyLwUI5lY5cXOjBn+3sd4cTnc9D2/P/8T+euJuLfZLWc0yQwbIOyu/1E/z
	0LT3wjqGJWF94e+ZCjvqnP6loy/v+rboA36Pl9EKzmSg0CvcEUf5GrsZUaD4G0sAJdSYihoz0D9
	GgMHzp8/TjP0GCKro/JCWKNiQrC4hlSkLQarXaldTsyd8qzDPtw15gXXj1KF+yKbF5+kSmDaZcT
	CHMZ6H1DhWt2gp88SQaOSWUda9SD++w5+5zJYDuOonthLGmJSPy1PXpe5hb4S7sZuKZ3QMEbkN3
	2bt7c3WScmRfoFxlujT9YypnycvFD62R/KuJUFLneQ59Z5N6lcQ3a8WKsZku+6M537rsFTgPMtx
	q0vbRisJ+
X-Received: by 2002:a05:600c:4fd3:b0:4bb:c0b7:6cb4 with SMTP id 5b1f17b1804b1-4bbeb8bd744mr21048075e9.11.1796372208214;
        Fri, 04 Dec 2026 00:16:48 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:493e:6a41:27d9:9f19? ([2a01:e0a:106d:1080:493e:6a41:27d9:9f19])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe008d0c8sm147433995e9.6.2026.12.04.00.16.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 00:16:47 -0800 (PST)
Message-ID: <41978f61-8ff2-4ad3-a7e6-8c029f8dc593@linaro.org>
Date: Fri, 4 Dec 2026 09:16:46 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: amlogic: meson-sm1-khadas-vim3l: Enable
 NPU
To: Daniel Drake <ddrake@baylibre.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org
References: <20261203-vim3l-npu-dts-v1-0-66070d7ff83e@baylibre.com>
 <20261203-vim3l-npu-dts-v1-2-66070d7ff83e@baylibre.com>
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
In-Reply-To: <20261203-vim3l-npu-dts-v1-2-66070d7ff83e@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 23:02, Daniel Drake wrote:
> Enable the VIPPico v3 NPU of the S905D3 on the Khadas VIM3L.
> 
> Signed-off-by: Daniel Drake <ddrake@baylibre.com>
> ---
>   arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts | 4 ++++
>   1 file changed, 4 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts b/arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts
> index 4e1e9a502666..fbf5136c5631 100644
> --- a/arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts
> +++ b/arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts
> @@ -97,3 +97,7 @@ &usb {
>   &sd_emmc_a {
>   	sd-uhs-sdr50;
>   };
> +
> +&npu {
> +	status = "okay";
> +};
> 

With the Fixes:
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
