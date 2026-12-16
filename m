Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438810;
	b=Ya0UcRmEm2tyJixG2Y76T2iJKeFpJQXAfWp/Wn9DH8ZbVDZs/lpvAtcvdMEwYWaEiFrZ
	 fX0MoC2PBMHLED43ztwXKWfVifnaxuD/007UmYDnXbt69XVsTEtVJp6qqd1Oe044BUU2M
	 dpXisaDbFrxx0ZgK+hLGG4pNhmIjeoQwq9f/VlRf5dXiQqdQT5JCagZUX09fx1Du0ibzq
	 1Jd7HVgCTfJlPqjHsgKi/Auz4lkY2W2QxMY9Fl43GaNJZDVkyaqR/p3kt+3AiK/Sgz8T5
	 LvKiKYa+RhWptaWdsmhGBGYEPj/jBz5Bskei1H18YvOU4K2Fer+JfgB0jUhaCZevhQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=J4+Kjz4GFH6hSgVKzIICu4dOY+en8lQRBm3YAcp498Y=;
	b=LCBWL0b6ahB5o6JhY8rzYw4XmKclNRnMI2uaTh3sZ6BXZWgXdZ7S9MK1GXCoHbiMGE4I
	 S8fIGwwIKV7jSq+mi9dxT/45HvlkVA5qLfk1GflPPSJKmHnC4/7ZNPRgjWiQdpVAaZs7B
	 C8vGBkF/L16xfaQoIx2WnRlosQejRM1TFGt2ceaJPelBqsQ6P+lhe8HUWPIuJ6MqF6ml9
	 5mDzbkV4Rnzis0i5eZb8hpHiwfZLzw9fkcjMx6JVPTPHAw0V48OSA4GKxAfFFbNBKVSnl
	 sE/yzijmkE1+/DSX4+Qkd3VDKjaKVaXRjP2O3Rb28Zk1DqTqFCLnEjlbTpTE0AGBlvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=p4BTwuDj;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E963C606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E963C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=p4BTwuDj
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4eb32d2d94bso326096f8f.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:33:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797438808; x=1798043608; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J4+Kjz4GFH6hSgVKzIICu4dOY+en8lQRBm3YAcp498Y=;
        b=p4BTwuDjf+w+EEr6tD1leuZVv4JemxtCyJOb3GM4YuFOmV/EDYuFNfMfHHSHloO6AK
         7JTpvAkSGhvlrc4GfYi0HM0qFToKU0eDzLv+gT48y071BPHRn24feV7ZB2AE5ePBrtik
         mJ/cSrqbB2v8UGR3C+53MG6aEGVLoFmjmPNTzqP9eVBoW7oqKBSqMSIXe9NYo5TTyiMi
         7fv/x0qg1vthWsUhzE8EabAjjp4mtukLRYD5cuXggBZys79wUYqKpLyw4D8igx2kZlRV
         yOtTgJTscpPyI/qckfYdu29rpOW7icdVwRYCLl2VrAIJraxUVyWBcVu/LGeTDT+Xk1Up
         D44A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438808; x=1798043608;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=J4+Kjz4GFH6hSgVKzIICu4dOY+en8lQRBm3YAcp498Y=;
        b=ISY3BkqQOEAmyHTAYez42h0g8tk3BI9JXACwmtnau1ZMG7E4RJxZ5zbas3gmx2twxF
         NG5x50LapNRccNooKtfuotMb/7miPX8NhCT7psWjGkg9/W5ox3tbtzVSRfVNGnuzuEtd
         Vol1X9jY4Du/PwSVJXLHZjkGdLND6tOv07zEY8EUduImI7jNhI3Vc0rR1tjULs4X9cs/
         tgFrBAD6IXzaCpHnIlj8tWWpLsnO2E3GYMumL3p+RkwEmVGMEnwfLzMQttQC0/9Cu0fI
         uFIH2s/JrUYghDCxftx54SiGE/giRttaZhKv0fQjUAmcNPe7HaHloXNfKQbHRE/nUC4s
         jOqg==
X-Forwarded-Encrypted: i=1; AL+hErFzZknJxSQg555zQtJVQTIAxcyJyUEp3WA56lhQbbFXv4yZQFYIJofp0YmNfFKBZdqI9Kkyqihgqg0+@vger.kernel.org
X-Gm-Message-State: AB4q+uEl/Z232Y8Bxi6H5vDptFDp8NYAazTAeBN9y0GEstcleX45Zp+t
	hR29RNF7AExPFq5NrBaXiv9rrSMVLbIEFxkKdbocr/8rwizREIu0BIdxEYYD+qKuMYE=
X-Gm-Gg: AZFdTZcPOBIqm1QkTwhlOSO5VfXBd3XuqiVz/+vxggSRraLDK+P/mxDVV/OhPK1xRNT
	yQ9R40fqivxov2nrH9xtkcm+ztfFgYa5YHXHdOLdjG5H+Xw/7pPfp0NT9QOClRTiAM+cAQe3xIi
	g5E/5gqNWmMW396VRTjL90PIeVeBq887koISqSquoHfclJZKw0EJ8msSpW0fnYH1UAIruIre9m0
	eVWwJHs8ACQYtlC1+HowhabzimVibwu/F/Os74TCEj0dZVR+NobjT6LagLkpxSbeGqIuKk43j+G
	/VVjYV4n+C9WuxU0NqvGEc7hT3UuglFx+ehANRUw5fWgn/gWjA0OPvEFe2eeAron0A8X6Biah0G
	jjtwFeOZxm58dGpCWOcVbhAlFzir0CaeKkW1Us8tdo9IKbbyAhtpqLVu9RfKDqqevVKtvq+kq9C
	kvsa91pFKnmGvAf+ig1CJlUIAn23fTuvZIfLcMUqt10Zn12enIS8MxElLG37LW2w3EDTT1wdE8L
	gX4hdrpBdUz/bA628EDpyYe1B4fv4B3qL3Nyyji0lkFHTwcCspsIvNcoQZAlo2GkcjqiD7YH4S6
	RLGAxm1T3nQgp27US3zV4uUYhPMMIopHH82q43LmaZ1OO6+T8CmlGykokTAZsyqKmqokA72yOIc
	U2zUR053mfI+5IqVGSv2lkgqSPg9psM/qtn6ZCECE3i8kPU2mpa+5
X-Received: by 2002:a05:6000:2f8a:b0:4e9:c152:4235 with SMTP id ffacd0b85a97d-4ea5ccbefe6mr6275437f8f.54.1797438808023;
        Wed, 16 Dec 2026 08:33:28 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:77a8:e8de:7c85:22dd? ([2a01:e0a:106d:1080:77a8:e8de:7c85:22dd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm6991352f8f.10.2026.12.16.08.33.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 08:33:27 -0800 (PST)
Message-ID: <9e14e6cc-3a85-4fe2-9ae0-2240068cbf8b@linaro.org>
Date: Wed, 16 Dec 2026 17:33:26 +0100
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
Subject: Re: [PATCH 3/3] arm64: dts: amlogic: t7: add the clock measurer bus
 clock
To: Lucas Tanure <tanure@linux.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org
References: <20261216161258.1715473-1-tanure@linux.com>
 <20261216161258.1715473-4-tanure@linux.com>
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
In-Reply-To: <20261216161258.1715473-4-tanure@linux.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 17:12, Lucas Tanure wrote:
> The clock measurer node has no clock, so its bus clock gate is turned
> off at the end of boot. After that, every clock in
> /sys/kernel/debug/meson-clk-msr reads 0 Hz.
> 
> Fixes: d0a92020bb87 ("arm64: dts: amlogic: t7: Add clk measure support")
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>   arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> index aacdd0db1ca2..a44fdab1cd97 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> @@ -738,6 +738,7 @@ pwm_ao_gh: pwm@32000 {
>   			clock-measurer@48000 {
>   				compatible = "amlogic,t7-clk-measure";
>   				reg = <0x0 0x48000 0x0 0x1c>;
> +				clocks = <&clkc_periphs CLKID_SYS_MSR_CLK>;
>   			};
>   
>   			pwm_ab: pwm@58000 {

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
