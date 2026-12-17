Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497108;
	b=1ASYL7rYWvQ1JK+NcCuXdFRY8GL3mLbondl3Fyq9lIbVqoYrdRLlChhfBLeXNk6nhXfI
	 vzZE/5ZDVsy9s7yTd3dH4dJGz1wXCz3yn6Af9g0FXywH+75U/mm0ghFwvcShUDEljQ22F
	 pT7BdphWHuS/e3F46i1T7p6k9p+orGo7nfxgLdMnZcAvY59HtLqvqXHemI8UWhucYZkC2
	 9ofyI6/9aXgCJEZiOddIoXbkloTesZdgUJV6IRanmNydUp/oJVrm9Ar8/Y0PF1nbzCCLK
	 EjKoOby8m9T8903AOg0dDG5lxGMVUZynkEDjo9+Z4dmA0aWHAFXXAje7g3mhiRfE9hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Jfx9H+NtehOoREvv0hneZPN9RL4N9/XeOWlI0nyWkWw=;
	b=BMsTrC8Wgq3T5p8EBqPnZg3KhKUDFt4mozqBONUJ7Kzml/Wcj9vptDkDNOF08d5dANFA
	 Wn46OyanoAFtIMBTef91ln439GH+QaZlcuhmOJwI+VkwIdK6xin3aHuifWzvoKjE4cCp+
	 SFjQnsWE+L04dRD/nR8eLXhwKb5R0zLBPPR/PFs6GFxXnFhIf+SWWwuCbbBuvmtxOlCPX
	 EAi8jr934f6kFkYqKN3ox1nZcRQODWhUdmcoIby6KePxTuLeL2DOg3aJ0RuJEEli1EknC
	 91w/2tRaf49XSIrAgyKelk1MGiL0IvjZl7U/CazdgfKhT4sxCanRpt285E89GTMjKkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YlCx9aKs;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83197606A69D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:45:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83197606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YlCx9aKs
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso200493f8f.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 00:45:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797497106; x=1798101906; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jfx9H+NtehOoREvv0hneZPN9RL4N9/XeOWlI0nyWkWw=;
        b=YlCx9aKsLJBnugg0ntSg9o0ZjZNtMqghnBH+39toNoILGD2GAM6OdjIGu3vBWP/mrX
         f4oc0Mm017EyfcVyWI4nEmHCL5XzcaffdStT/+d+h09e9ayBgLtCVfKlbhqdKM/JhxSv
         +dYQFLfnVXsn9VRJQWW3mYk69pargmBihhj4xH/6keu0E093KYulWnnH700Ln3tXeo7u
         SJzsD6puuZTP6iX0pgOkL+6L5iG8ZSodllQ9U78+TJi5im/PmZZn0Fk1t6vjem1GfqNY
         xDO1tQrdfhRs6NpLuoWJ4HblaPfTcrFfTmQjx1XwmTi26TQLkKBQntFQf82j0i/dyCIw
         Q6Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497106; x=1798101906;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jfx9H+NtehOoREvv0hneZPN9RL4N9/XeOWlI0nyWkWw=;
        b=I+QbMvw18SK5hc758kHD172ToCMeoX46hLtcek+UXOckJo7orY6nfjB6LL3CV0OV9Y
         3tytxBiyQQKCCgB78OCBby089uMs7BQgqNQSBENALGGiqgIkIreXMz1MhhVkLZtfAWnV
         qYo5DKm58vMbA6Bs56l6FiPjr+AKpduQPfdZrfUh5KvvUXDsRJOFsVGswDS51rmeXASZ
         c8HTM5mCPv+8MYnXY3ZbKB/dJXmrEQMaK90jyAubKxDy4zCGjv8VF6xMRLgvgQl99V0q
         tvfLCE/xo0JRK02jSxxFelRoEn+e0CnV3VFmChrQ4MuVZJCRTD8MgaqPtMDABiInhMSe
         Y4Cg==
X-Forwarded-Encrypted: i=1; AL+hErEnwIDDXqfZsSulg9Wff4/0Ptw1AH7+bnvqSdqJmzBIT6H5oYm4rykv5PK9/qFpa9BUOL3ePhZjZiwn@vger.kernel.org
X-Gm-Message-State: AB4q+uEhjdcXgASuOOmPR4zgrosIfkcoCMNwJjwsR9uPyJ1xxD8SyXEZ
	l1NAuWsEShasZW0X59QW77SzUSfwuzBz6u0XTa/+j9W3+Z3ug6h5Q/+lchLibkvakR0=
X-Gm-Gg: AZFdTZd492R5iR3SBslVsRX7mKCc9N6lfNMFykeFkaSEIlHU09xl40kwvbhrqMDSki5
	Pwexyc7fUe3j8C7HlIJsBnK3pa/kgSDIwoUaYyKSguhdJ+oI84VL/2Xw8SWTevTp1Oy73+mCyrW
	41HHKrj1MFzNJkInTDl+H9DkSXBGrE0wszcXnk2EgNQTgvFgodOmYvxl+ul+mR2t+l+ipdlViIf
	HHcg9yLdnqLqeMjvm8araWi1t0XziCn3Cd0uIjJiZtnbEi5wuOo+bDJF8ULcWLsJklnbcSd6jzM
	6p2fiPggaHNx8axSR3J/Tnw/1aJMizmxVo3JA/Ml/Pq/yBlT/D/Ok69/mpwYOu671ybMeWVYvFZ
	mtPtraGtkYRR1xchisf7/37zMTwBPzddk0TFgWMm5ziJLvpZRYF6K0SvXOFKJCDYjUq7/RN8gjY
	bVVwpg5kEb3024TzIsN8d06qafhOGBKqB1+OdFkLVw1wnOV7WG4Gio8hxtbDL5A3Cw4QbnwxNK5
	AcsgOCW4tfWXQxP6aY+UwybY3cM90ozEb+FTfj1tZVb3RZOIW22N3ANQcVrhHbhG4xBr4hxl34s
	i3hNbt4dpAg/MaxL0kRUVc3W+DSUaUffOAbkY4zQgH6S4Q+er21zUERrrgLPSgI7ARyCEPePc6u
	nXAAxm8MmQ4GHsQGtuOq8xVyaNciixQ==
X-Received: by 2002:a05:600c:3492:b0:4bc:309d:86a8 with SMTP id 5b1f17b1804b1-4bd9e0bbaeemr16111525e9.9.1797497105580;
        Thu, 17 Dec 2026 00:45:05 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:67fa:886d:f506:99b3? ([2a01:e0a:106d:1080:67fa:886d:f506:99b3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd999a7eb4sm36624995e9.1.2026.12.17.00.45.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:45:05 -0800 (PST)
Message-ID: <a9132908-7f14-4263-bcbb-34e56acf7e45@linaro.org>
Date: Thu, 17 Dec 2026 09:45:04 +0100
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
Subject: Re: [PATCH v9 4/4] arm64: dts: amlogic: t7: khadas-vim4: enable the
 ethernet port
To: Lucas Tanure <tanure@linux.com>, xianwei.zhao@amlogic.com,
 Andrew Lunn <andrew+netdev@lunn.ch>, davem@davemloft.net,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: Igor Velkov <iav@iav.lv>, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261128071610.27855-1-tanure@linux.com>
 <20261128071610.27855-5-tanure@linux.com>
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
In-Reply-To: <20261128071610.27855-5-tanure@linux.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/28/26 08:16, Lucas Tanure wrote:
> The board carries a Realtek RTL8211F gigabit PHY on the external
> management bus, connected to the MAC over RGMII. Its address pins
> strap it to 1; it also answers on 0, the RTL8211F broadcast address,
> so the vendor tree lists 0.
> 
> Enable the controller and the management bus multiplexer, hand the
> controller the ethernet pins and point it at the PHY. RGMII needs a
> delay on each of its two clocks. The board traces add none, so the PHY
> adds both, which is what rgmii-id asks of it.
> 
> The PHY interrupt is on GPIOH_6, so link changes are reported, not
> polled. The reset is an RC network on the board, not a SoC pin: no
> reset line.
> 
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>   .../amlogic/amlogic-t7-a311d2-khadas-vim4.dts | 23 +++++++++++++++++++
>   1 file changed, 23 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
> index 0fa83362b417..7b86ab2579aa 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
> @@ -14,6 +14,7 @@
>   	compatible = "khadas,vim4", "amlogic,a311d2", "amlogic,t7";
>   
>   	aliases {
> +		ethernet0 = &ethmac;
>   		serial0 = &uart_a;
>   		mmc0 = &sd_emmc_c;
>   		mmc1 = &sd_emmc_b;
> @@ -256,6 +257,28 @@
>   	};
>   };
>   
> +&ethmac {
> +	status = "okay";
> +	pinctrl-0 = <&eth_pins>, <&eth_rgmii_pins>;
> +	pinctrl-names = "default";
> +	phy-mode = "rgmii-id";
> +	phy-handle = <&external_phy>;
> +};
> +
> +&eth_phy {
> +	status = "okay";
> +};
> +
> +&ext_mdio {
> +	external_phy: ethernet-phy@1 {
> +		/* Realtek RTL8211FD-CG */
> +		reg = <1>;
> +
> +		interrupt-parent = <&gpio_intc>;
> +		interrupts = <GPIOH_6 IRQ_TYPE_LEVEL_LOW>;
> +	};
> +};
> +
>   &i2c_m_ao_a {
>   	status = "okay";
>   	pinctrl-0 = <&i2c0_ao_d_pins>;

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
