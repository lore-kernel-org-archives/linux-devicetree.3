Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497097;
	b=QgRbC69JiXsn9YqcNls/PAD5wSu1eFP2ARNVBx6HoJSshdvJf1Sx4E6TZzbNYlcSsKNL
	 U/EDVlf8rKG6MT/LMCSckcTBhhW6jYcU4Kl2AieILdCWBeojjfMwcvBP8xY5/SuZcqUO+
	 xgyLH/+ujTJfonKHY90geig4ZBKMiajnrtiIYxhuxfdK2N8vWDHWJFIWQQF8ZZmZz8Ij/
	 FrU5bUX892WEn2Gr2Kq7B0EeEf4aRfiB2l2OILThXyD2Ftb2MxjreuAfvI3MOkECAsvui
	 vdfB3bCaIfXoWWB2qZ/VplLMKXjBnpIoj+o8PhlJLfITZa6Ehdd2Z/CihG0/3gD05Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=2Urb+1/SIlQu7MKIUPcvAVFw3XiaYSob5Vq6ABUEo2k=;
	b=kUcmhcnsPGojsQ9G7NhGPZtW4DhflFSYYuFsxezVAHm2TGA6O5w5gYs8Vg64HvmeaGmW
	 puXrQ+m7IPPCfJRVbC0pa934HO+fC/V9tLkBLWuZjfa76CiUw5j2Gd5r+KYKUfZVPR5Aq
	 irKWLBWKXNPmgF9ZtcJX2TkD8mhmoPGV1yLiF4nV5c+Sg44MAvoFCWheGxo1ord310wyI
	 NJK4yayzCaNUCNcX89wxpQgBHaBjcN0csd9s/C8Iiisn6kribOr7yc5nS9yhs3zy+gr2P
	 TusbaT+9g2qVqJCSN1pro9DoiXWX3iDNxRCOaMXQZIPVtDpuDlb2SHNUc9F1YcMNhFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=r5snZ8sb;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41835606A696
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:44:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41835606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=r5snZ8sb
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd999df950so3739995e9.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 00:44:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797497094; x=1798101894; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Urb+1/SIlQu7MKIUPcvAVFw3XiaYSob5Vq6ABUEo2k=;
        b=r5snZ8sbJM/Ix0QPUUqAe1HDti+9u8Dg4BZjbVpNHYp/ah4j9/t/gIVxwr/HaqRL/V
         QklqZz/VoyLaZcNgu9wjPI5jZloxenfiltrR9iGN85a6PhC4ITtxJROwQlB/lnxbO+2K
         NGnA35N3YwrvpIAXctGFtEv2xDkVzGy1YFzfsxwKK5JYiBDFqITnbsTxiwMI1NJB3/fS
         7AHbewCfRuzbxtDEFXodwS5s2MamIAhJsUtHXUNQGHI+PDqnolz9UtvNaLyTKGN2cyq1
         fr2Q02BeE6tOSRU2e8xv0wq/9aenVLlfNFrffky0wNwauZduHHOxcATJaptgRCLSfeBc
         5cag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497094; x=1798101894;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2Urb+1/SIlQu7MKIUPcvAVFw3XiaYSob5Vq6ABUEo2k=;
        b=xp3iNRfvD6kB2zKWs6uDJAg8Mn1DS0oFIt0eYnrF3vpInxBWHg1Yjp47Ibgk92qGZI
         wfo2K9ZL/DyFdtHbMbmFA16aiQ5YK2ogF7ed4yy4Ct19JwAWYJTcOtBOqlTiwDrId839
         JaS/soYSvQc4nGsSgA4OXr+cLwvVXjntqNGijvi2pZRLxubMa/eH5l8YyNfHM9ReQaY3
         yi0de6Iq95TjZQYLqElaTKloy8dmXfx97uYI3ifU72W316p1yLijcI7D5yl/Mk7ksASl
         UrgIwnKsqDvE5rUFjP5G0ZMbA8b4NceMRpEKVSR4lKScPlOPWrDruQjZrdEUB2cvYxAB
         9QjQ==
X-Forwarded-Encrypted: i=1; AL+hErGPe9xBiabBY5pyxii3ep6I3eAnBXI+nMv+25GCYQe7DZTTQja51l1JcTmIxaHiIuvyqZgSxbtzonNc@vger.kernel.org
X-Gm-Message-State: AB4q+uEkkG4KTJaMnogAzVybmwlljeC6KsQcgoiR1DFpB4/WBFDLchmb
	FhHAP7/LP+YfK/36o/3qZ3MkdflBUWoYnY28C9/9LQdgS0sYjVuccMArJrtHu8h21bY=
X-Gm-Gg: AZFdTZdVev3Mp3nc+fYV2y10W48OiGTqUQgs70w5qvBQv8eHBDmX1Ln6SotA4S1HmUp
	T5ct6V73yAgAR8GUaNb8vX+NA3qYXvLH/YiTnztes7TaM0iwPockB1zbQrVY+NWn32Rmh8z6Kdp
	e0UtF53v4Xi5FvrQX7ZgSMipyBdSFiafLL6GV77tY0tamM9JlD6a3ILokC6s7Cmpzp2Se1xMRmC
	sdPLlm5ZFFiwgq7DwiPMXKyz0TN3s51t6A18ZmTWcsh+cZZDA7LrzV9XqRfVFnio6RKT/Wcp185
	6bDdI6vVPBNkYm1V0UhdRaG/POGtc+ifzE4CWhh9GD8usBUFfmVrUy/GNIHtuIxqwzw+MOXOl0p
	075It3GYhJJtGKf1+pkMEtsnSvQw2tHB7ayTMFrgN1tFJmhlxiyxzq/rLEb/MZ5pK9kkdxBnbIe
	0wLdcE8ppGl4FV60xp4YNyqtR4O1b731JzoxNPV+ro6H8N1XynsCxDjN9eRm+4qKIn3QaY8zz+q
	M6xcgJPEP4Y+jg0gVthto8xq2yyeriHKQKmvl5SZcZEADSZAPxDDd1rphLjc0/JB+p1IjJByX/C
	YFcW8k0cwI6ZudNcBVhSm6esIfhdL/IeOZ7vBbzEIPZyEkzOUxiCxsEqj20ahP4cjAJ+8x7N7BI
	zs0CkGWGqq1se/fjj5Kmcj2G7iP/sWySe9Wq78T9rYEwH9NPOGWQ=
X-Received: by 2002:a05:600c:1d07:b0:4bb:6c71:b269 with SMTP id 5b1f17b1804b1-4bd9e0dc30emr18955255e9.28.1797497094436;
        Thu, 17 Dec 2026 00:44:54 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:67fa:886d:f506:99b3? ([2a01:e0a:106d:1080:67fa:886d:f506:99b3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm285333405e9.15.2026.12.17.00.44.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:44:54 -0800 (PST)
Message-ID: <3eead2a3-eeb3-4667-9acf-7bba42683fa1@linaro.org>
Date: Thu, 17 Dec 2026 09:44:53 +0100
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
Subject: Re: [PATCH v9 3/4] arm64: dts: amlogic: t7: add the ethernet
 controller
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
 <20261128071610.27855-4-tanure@linux.com>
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
In-Reply-To: <20261128071610.27855-4-tanure@linux.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/28/26 08:16, Lucas Tanure wrote:
> The SoC has a Synopsys gigabit MAC, glue registers for the interface
> type and clock timing, and a multiplexer that points the management bus
> at the on-chip 100M PHY or the external pins. None of it was described.
> 
> The controller reaches memory through a pipeline stage with a gate
> nothing else claims, so it is switched off as unused. The
> glue registers share a clock with the multiplexer, which probes after
> the controller has programmed them: unless the controller holds that
> clock, the writes are lost and the port keeps the
> bootloader's delays.
> 
> The multiplexer and the on-chip PHY bus start disabled: a board enables
> the multiplexer with the controller, and the on-chip bus only when it
> uses that PHY.
> 
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>   arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 58 +++++++++++++++++++++
>   1 file changed, 58 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> index 7bd53ec16607..eb7f46c98b0b 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> @@ -250,6 +250,31 @@
>   			interrupts = <GIC_PPI 9 (GIC_CPU_MASK_SIMPLE(8) | IRQ_TYPE_LEVEL_HIGH)>;
>   		};
>   
> +		ethmac: ethernet@fdc00000 {
> +			compatible = "amlogic,t7-dwmac", "snps,dwmac-5.10a";
> +			reg = <0x0 0xfdc00000 0x0 0x10000>,
> +			      <0x0 0xfe024000 0x0 0x8>;
> +			interrupts = <GIC_SPI 74 IRQ_TYPE_LEVEL_HIGH>;
> +			interrupt-names = "macirq";
> +			clocks = <&clkc_periphs CLKID_SYS_ETH>,
> +				 <&scmi_clk CLKID_FCLK_DIV2>,
> +				 <&mpll CLKID_MPLL2>,
> +				 <&clkc_periphs CLKID_SYS_AMPIPE_ETH>,
> +				 <&clkc_periphs CLKID_SYS_ETHPHY>;
> +			clock-names = "stmmaceth", "clkin0", "clkin1", "pipeline",
> +				      "pclk";
> +			power-domains = <&pwrc PWRC_T7_ETH_ID>;
> +			rx-fifo-depth = <4096>;
> +			tx-fifo-depth = <2048>;
> +			status = "disabled";
> +
> +			mdio0: mdio {
> +				compatible = "snps,dwmac-mdio";
> +				#address-cells = <1>;
> +				#size-cells = <0>;
> +			};
> +		};
> +
>   		apb4: bus@fe000000 {
>   			compatible = "simple-bus";
>   			reg = <0x0 0xfe000000 0x0 0x480000>;
> @@ -645,6 +670,39 @@
>   					<10 11 12 13 14 15 16 17 18 19 20 21>;
>   			};
>   
> +			eth_phy: mdio-multiplexer@28000 {
> +				compatible = "amlogic,t7-mdio-mux", "amlogic,g12a-mdio-mux";
> +				reg = <0x0 0x28000 0x0 0xa4>;
> +				clocks = <&clkc_periphs CLKID_SYS_ETHPHY>,
> +					 <&xtal>,
> +					 <&scmi_clk CLKID_FCLK_50M>;
> +				clock-names = "pclk", "clkin0", "clkin1";
> +				mdio-parent-bus = <&mdio0>;
> +				#address-cells = <1>;
> +				#size-cells = <0>;
> +				status = "disabled";
> +
> +				ext_mdio: mdio@0 {
> +					reg = <0>;
> +					#address-cells = <1>;
> +					#size-cells = <0>;
> +				};
> +
> +				int_mdio: mdio@1 {
> +					reg = <1>;
> +					#address-cells = <1>;
> +					#size-cells = <0>;
> +					status = "disabled";
> +
> +					internal_ephy: ethernet-phy@8 {
> +						compatible = "ethernet-phy-id0180.3301",
> +							     "ethernet-phy-ieee802.3-c22";
> +						interrupts = <GIC_SPI 340 IRQ_TYPE_LEVEL_HIGH>;
> +						reg = <8>;
> +					};
> +				};
> +			};
> +
>   			uart_a: serial@78000 {
>   				compatible = "amlogic,t7-uart", "amlogic,meson-s4-uart";
>   				reg = <0x0 0x78000 0x0 0x18>;

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
