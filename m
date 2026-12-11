Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976386;
	b=AV1/5K3nLDlZuwPFfRyhMNi1PeVqEf/rYsoIog15vEieMLPz6sQ+tUg6zuQeefIH1Rwa
	 E8Bl1bLO2FbD3Ot+pNEtfXNqCnUbqcyK7akm1pUcgul4kvX9FDJPdzV8u4mTd9PD4X+ik
	 a3OTRJDf0nfUFe66RyQodR+3DQltX2wlV0uaf5T4ZgebdE6ZqKiWcCoRuQWnwAZe9FQvM
	 Ye2OTmefsDwB51T7MyYbei5o/VzBkiQ0NMTWJMpkd0yOlM5GUYN5UDH+N7+ZFpV/8G39a
	 R4mNPJTjuHXGHTPJv7sheX83hz4J92/L5Xh3/m+FiASdbdQh0r9D7ePEpicvkzqFOEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Iv/LHzlsYgXmrBLFkG7r0Zp/nnhL1ZwjwHm14lOYMx4=;
	b=baXOtQZvR/Dhs15gQVp3M6PRaFvISvmzh0o+hh40XdORwFUUlVwjJQNlSKVTUG6KDcr5
	 IJDTkcDb/ARddncXagApckB+ZqYkfl300Nb0i6MlBgs8oRA0XNML9MNnplzQ3q1cveBZC
	 7GJo1dNnxrCjJmdGDnNZX27RWL9/aZH4Zu5wuu2pQtMAcG9kpp07hsUdFle6hl3LzdM3B
	 u51wKR7o+TBnZxRlPdu/WUyKEwg3vqEhbQpaa66yWGR7XxZnTWcjJgSD3urFHa72KU0H+
	 4hK5Atgfq1PheTeGL+dV02cwh80kQRp7pUSa/GkkKxovsY9kGuBZUh2I32YZkCvUDxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="t0ck+n+/";
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DDD4606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DDD4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=t0ck+n+/
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c55ae474103so101410366b.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 00:06:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796976384; x=1797581184; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Iv/LHzlsYgXmrBLFkG7r0Zp/nnhL1ZwjwHm14lOYMx4=;
        b=t0ck+n+/ewAmge6kHykyzmwsYYT0csI7SE0O7b6a1Vevwlu5xvNrsS7ha1RFvF8VaM
         VynzjJSJXK0d63DA5MQACOtV4bpHi4RSGNr6P9CgFRov8LZYafo9QfFpc7IU3A5FDz5p
         djlMm+cDaiRou5dCtnflY5bYarozpMEFaq+60rKmQ11BYY+YiOZ4ZmFyj/AmSfhOajIi
         sEQINAaIj2SB1MYgTsi5HO7ZpslHaMsZD2VK9eo56TlTI5k3iFAloLuJt4Wc7VDAv9TN
         ox/1zqVLn3T+Lz5Zhue/vkC8hLhqjnsmyVFNiPTpumspB6RYfRJ0Pq1wVKw1wJvbuafz
         or8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796976384; x=1797581184;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Iv/LHzlsYgXmrBLFkG7r0Zp/nnhL1ZwjwHm14lOYMx4=;
        b=brSQCSpOpqDF4FDnS3yBGXNRmIEcX7UCJ81bVFaJRZIwpjpNpNaTrxvhWeobrE7DY7
         uL2+X0V8a3IiS68PYZ3RJWEHOIBbAL10/+N/iIoM9sebMTAhC5D5W/EoSXxI6cUeLifh
         OrlHXNmpPmvG1GkyisWnPPtRlzAYdianMzBY4wKzBiHjvRedigQehqhd1VNaYWtYvo3V
         na4+uTbqKvsArGNed11ocN5JLFgkLzshKInQl3lrhlwgEygVmRiXkp55jrcMaBoyyYkf
         qFLlqhURNJVitEB/nhVW9xOlqav2buDcerfXEAfrSln+hMpdG/bR6iChuMA33nPIHI2u
         DIJg==
X-Gm-Message-State: APuU4Z/C8BHRsU9QA3AJjfcYgXaA0zp2wqmdLbFYJd5S0x0+bUeRaoK6
	kcC8ZnOEtJqkUw0YdIKl182HY/7SUpmsfPX/2/ZqkqWjIqKW/3DE5dP7JyC9IUbAALA=
X-Gm-Gg: AZFdTZfiesG/s8YrN4SvvehuPpv8ysPQejimkJ8CZDI5T3QtZPcRXcfsRpRiIH2HEQc
	+CCxt+W7kePlNWXydqjPzWzoc7ffWftwqlPP+59Tbzap/eSWWZPbNLClBuidVtrKLFHWFP7UiIh
	KF/sMdlwo7ZjVb2uuXPWE8T9mjBqVWoFf+r/QaRk3vCjjOp1GwZuQrdj4TfdN77NyTtGyD2fyYC
	c23fq3wveG3ed66ojKsVN6avKjKRB6H3YTGGx5iVaxVGl4aGAltZOLsLmUe1YqSXrkhVtwskwlX
	y5wu8c2IS4L2QYBvPF6RKTCDe1Z7pQOOQ+WitdKwCStB0SwPBN32+xP6Hby1A2ZU7/r5hIZdi3U
	tR1677LjDfrxVVIXiu/5IsOBcc5uN8toQfve5PWLybuPa0sguFmlP4jFmgV+edgo2uyJDz8WCGE
	BPThCMkPL+QVjPdNoteUbd0A9ZFTG28t93BisvC0OZvh5cyVj6YIMxBn8iswwEPdGK+hti5YVfl
	Ed6bKmeLysIT0mNnE+LLVf4i/Q70vpA1IyIp+wJOWFyN7IPBdXaardvSz16dp21CaO+racUO342
	JJuvPexb9eJC2zXnXsDX0421dGkXlpb1C0vpi9Zor3KxbaagULj/pf2AzZwp7Fx80r9vviyLZZk
	uWrgjMVjiqaFV5sJBLIYBp0kIJyC4fGRvZGdXNF4SxTVCjalQlg==
X-Received: by 2002:a17:907:72d1:b0:c55:6402:4565 with SMTP id a640c23a62f3a-c55d153be4dmr103984766b.42.1796976384310;
        Fri, 11 Dec 2026 00:06:24 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:4f13:b985:acb:4d4c? ([2a01:e0a:106d:1080:4f13:b985:acb:4d4c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af751bsm3892444f8f.50.2026.12.11.00.06.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:06:23 -0800 (PST)
Message-ID: <fbd71f9b-6637-4c7f-a768-5bd38668f5fe@linaro.org>
Date: Fri, 11 Dec 2026 09:06:23 +0100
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
Subject: Re: [PATCH] arm64: dts: amlogic: meson-libretech-cottonwood: Fix
 GL3510 USB hub nodes
To: Chen-Yu Tsai <wenst@chromium.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org
References: <20261211073849.1659289-1-wenst@chromium.org>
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
In-Reply-To: <20261211073849.1659289-1-wenst@chromium.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 08:38, Chen-Yu Tsai wrote:
> The Libre Computer Cottonwood boards (AML-A311D-CC Alta and
> AML-S905D3-CC Solitude) use a Genesys Logic GL3510 dual-speed USB 3.1
> Gen 1 hub connected to the Amlogic G12B/SM1 DWC3 host controller's
> USB 2.0 host port (USBHOST_A, usb2-phy0) and USB 3.0 port (usb3-phy0).
> 
> Under an xHCI host controller, USB device child nodes are indexed by
> the controller's hardware port numbers (1..MaxPorts per the xHCI
> specification), rather than the logical port numbers of the separate
> USB 2.0 and USB 3.0 root hubs. On Amlogic G12B/SM1, the Synopsys DWC3
> xHCI controller exposes two USB 2.0 root hub ports (raw ports 1 and 2,
> with port 2 being the OTG port) followed by one USB 3.0 root hub port
> (raw port 3).
> 
> Currently meson-libretech-cottonwood.dtsi only defines a single hub@1
> node with compatible = "usb5e3,626" (the GL3510 USB 3.0 hub PID) and no
> peer-hub property, placing the USB 3.0 compatible on USB 2.0 port 1
> instead of the USB 2.0 compatible ("usb5e3,610") and omitting the USB
> 3.0 peer node on port 3. As a result, the USB 2.0 hub (05e3:0610) on
> raw port 1 matched the "usb5e3,626" node while the USB 3.0 hub
> (05e3:0626) on raw port 3 had no device tree node or peer-hub linkage,
> though power and reset still worked because both compatibles share the
> same onboard_usb_dev configuration.
> 
> Split the hub description into paired hub_2_0 (hub@1, "usb5e3,610") and
> hub_3_0 (hub@3, "usb5e3,626") nodes linked via peer-hub, with the
> shared reset-gpios and vdd-supply described on both peers.
> 
> Verified on Libre Computer AML-S905D3-CC (Solitude) hardware via xHCI
> debugfs registers: HCSPARAMS1 = 0x03000140 (3 ports), USB 2.0
> EXTCAP_PORTINFO = 0x00180201 (offset 1, count 2), USB 3.0
> EXTCAP_PORTINFO = 0x00000103 (offset 3, count 1), with the GL3510 hubs
> active on port01 (High-Speed) and port03 (SuperSpeed).
> 
> This issue was flagged during an audit of USB device tree nodes by an
> AI coding agent (Antigravity). The patch and commit message were drafted
> by the agent and verified against the schematic and Solitude hardware.
> 
> Fixes: a702d4f01678 ("arm64: dts: amlogic: add libretech cottonwood support")
> Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
> ---
> 
> I got to use the Solitude board I got at Embedded Recipes this year.
> ---
>   .../dts/amlogic/meson-libretech-cottonwood.dtsi     | 13 +++++++++++--
>   1 file changed, 11 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/amlogic/meson-libretech-cottonwood.dtsi b/arch/arm64/boot/dts/amlogic/meson-libretech-cottonwood.dtsi
> index cb8b0f98beb4..9af32d58862c 100644
> --- a/arch/arm64/boot/dts/amlogic/meson-libretech-cottonwood.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/meson-libretech-cottonwood.dtsi
> @@ -369,9 +369,18 @@ &dwc3 {
>   	#address-cells = <1>;
>   	#size-cells = <0>;
>   
> -	hub: hub@1 {
> -		compatible = "usb5e3,626";
> +	hub_2_0: hub@1 {
> +		compatible = "usb5e3,610";
>   		reg = <1>;
> +		peer-hub = <&hub_3_0>;
> +		reset-gpios = <&gpio GPIOC_7 (GPIO_ACTIVE_LOW | GPIO_OPEN_DRAIN)>;
> +		vdd-supply = <&vcc_5v>;
> +	};
> +
> +	hub_3_0: hub@3 {
> +		compatible = "usb5e3,626";
> +		reg = <3>;
> +		peer-hub = <&hub_2_0>;
>   		reset-gpios = <&gpio GPIOC_7 (GPIO_ACTIVE_LOW | GPIO_OPEN_DRAIN)>;
>   		vdd-supply = <&vcc_5v>;
>   	};

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
