Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071964;
	b=UkfygS5nSxSAxj8/DKBmI2D11ocf+ULf8d0HTLfNZZhdJ5ZTjkN03j437OBaadpAIBOX
	 mpIIEro3AHRlCGzv6KQbOCGnnr2du42OOkZI0sSEBew/oAg+dW5S3Vrj4uaVZ1BwNWDX6
	 Hs4BPhKwRY5PzUX5/oIWkFTJ/jafXdpuzunTYs0qtVZsvdfHkhaSgx9JnMjtInGM2HFz0
	 JYmR1nsUOgUdpKySc5+HXwywIaT1rqik+uOm+BxPeVdazdhttco5aqOhJmjFEIpgy3slO
	 E2s/0T4kf1JjhDYfJhrSs+buKUpNaBkwsSrssss/W37SLritzCTO0kmXAFxZ42E+8Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=1IsejPQyZXHvztUc5iqV5SCVSOeiOTAYbnRERzYRNfQ=;
	b=f0O4pKi8rat9XQ5nzbKG2tg+CLbnnXOld7fkH3+EZFXi0LDeq1vzmgctULv6QoL4XSXy
	 AFSbr7wrQGpYoo+3hYgLOz7FhOplUu9Hxgb3G3M/Kqz7UqYw+NKcszOJJgq2yypNUyKLC
	 tSAVlOPYUiiaW+Z70VbDgF3TWitqHwSmru4QwKUb81HvtGaNUy1N7yUrrNTdK0efLY+jS
	 hkR2bLiPydB/LkgtJdYXjPGdGqSek7XlcUMtq9JXuu/HRm8M0hp2iz1o1FQUVwnHfA8pJ
	 JiK8kE4+FwKo7WRoFj/1u89sh5/ucX7BzoLbM5L3/Q0Zy55lJtqSupDLnxFT4rmkc7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sA1zNOB9;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E634606A325
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 10:39:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E634606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sA1zNOB9
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1073551f8f.1
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 02:39:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797071962; x=1797676762; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1IsejPQyZXHvztUc5iqV5SCVSOeiOTAYbnRERzYRNfQ=;
        b=sA1zNOB9KehOEew6NhapmdxQso8DlkPRuHHRZ5Ql7Z3jVEgyiVZ7lmHO9Op/6oYsg/
         Z9lxZPOH/e95VkOIInaRVOJHpCpXevvYBpDmjxkFKUrjXo+/ZmKjGB+ukz1SghmZnJr5
         ml9eva0/cBkIlWBtjAtZ4CaiIzTkTJj2vKe+K6qoj5QZdpsSpt+cgAgmFQ5A7gPfrxIg
         Z+8qa3dn8+1r7YsTNRQ3ZZ/tdPBwjnthgh5m87vAWM7wYqoJg6f1eyrLFrYM2Er4u3IZ
         p7xjMK1GkYK6devDlqPcTp7FUUMuh1QVjvBwcomYnSCPbpn23ybsCpF+AQK5FFRYeoX/
         BBEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071962; x=1797676762;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1IsejPQyZXHvztUc5iqV5SCVSOeiOTAYbnRERzYRNfQ=;
        b=nZ3vOcP307yPPzR25EJQBKfZMOh7bPWzTMA7NhyK9H5lM45fwv4OH8htrmLh7+93N5
         L65ydQsG8JYYR84kBDc9578HfweIm2Rd3xsveKFvkVhvO0GKkGmyGTKYBB7W60Vsj8xn
         XjN0rZAIVwkwLQQBspkruoV8i6+VmW++noDO0TAgkCRpxGbBFugCRrHqdOeiQ6UMvAwg
         6wmqQKhCkB45U0k6tTVDXkc50G2I8FqDztKAaakORA51enKq/kIu+sT0PpNWb26R7z1a
         Jq4CwU2aHUTosO/PuT8dkA4cMxMciarYh8b/PJMp4geMG7C91EKA9rwMrLSxK/plpN9T
         iLLQ==
X-Forwarded-Encrypted: i=1; AL+hErGFipOFeOcp3a/Fte+meN4mCOeWmHJY9/zaynA+EqS3zVFqwkBB1qbYzY033LYXXeWoei+5tNELAlJs@vger.kernel.org
X-Gm-Message-State: AB4q+uFqMs6ckz/RHEe9C5cAFmrVE4ASXc8lClM+nCSN2ub7jaW5nFOP
	TeGXL0MAzoyLhC4d0SIWXtjr7gNq+c5H78tDi03iSGAVjFeoyA2bAy6QvBbk5JYGeOQ=
X-Gm-Gg: AZFdTZcUJvuEvwPo4t9Zwp7f9fmoX22z4KdPkBwiT3s0JQE6eCY5ROOsbjHxMwa6F18
	qZXhlbkmqiRzLMdpaakocFpcdixooawq25MKj8auHfS0JO0RU7b5UWtCf8HZNG2tx217JczvyS7
	kC2LPPfEJGmLrvRissZPY4MS4ee9uyyCqlke8NqSqA9ZmGhsYru5g0q+ymLCyw6QYepUk0DLsP/
	fJDTgpUrjgZ4wxqlPHegw6mKaPixbapZAwnvTXK5Ik5OxqcHjWJH2iW0e3smAps+qraHiXsD9It
	WP3dFkZpA48yr7FJkvx63E71mqY6wQffyiVAc4hg/jmVAryZ83ezHuqimfBLQoDPkN3+wnj/zfK
	vkOxbRupX6H9fEL/KZQlS1fRsAnWQTQVFqhTQLfk4iTRzzg/HVb68MFOoKAp2rOb4+DgC2IAiZ2
	leTlynFsD4/QZC3eWsSwTxKpqF0rDf9q+lezR0WEInVZKXiCrSiu8rKLZw95jIF5kJF6oUooGgz
	yYl07+VIErOD31xWigQ2gHVG8LhfFXYFbVU5yMz347yiO8/eUoZ8aGBU+cDmfsliXP7JGUCggAL
	1ANaaaIqpBCQMcESqXyip2qJjF/v+51bRVQHLYT5OboFPXtzfpPkQVY4gwHOrFE/H1aTfJ0Lir4
	lFgPGDIyBScydizN29vA039z9/5H+cQ==
X-Received: by 2002:a05:6000:1861:b0:4d6:2a4e:17a0 with SMTP id ffacd0b85a97d-4e4e6a969d1mr2921092f8f.40.1797071962255;
        Sat, 12 Dec 2026 02:39:22 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:8882:314d:f46e:10bb? ([2a01:e0a:106d:1080:8882:314d:f46e:10bb])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7a178sm11765045f8f.22.2026.12.12.02.39.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 02:39:21 -0800 (PST)
Message-ID: <da703860-6b18-4b48-989c-d3b5a386a2c9@linaro.org>
Date: Sat, 12 Dec 2026 11:39:20 +0100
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
Subject: Re: [PATCH v2 9/9] arm64: dts: amlogic: t7: add the USB3 PHY
To: Lucas Tanure <tanure@linux.com>, Kevin Hilman <khilman@baylibre.com>,
 Vinod Koul <vkoul@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Mathias Nyman <mathias.nyman@intel.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Manivannan Sadhasivam <mani@kernel.org>,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261212103055.170862-1-tanure@linux.com>
 <20261212103055.170862-10-tanure@linux.com>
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
In-Reply-To: <20261212103055.170862-10-tanure@linux.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/12/26 11:30, Lucas Tanure wrote:
> The first USB controller of the Amlogic T7 has a USB 3 port, but its
> PHY is not described. USB 3 devices on that port connect only at high
> speed, and the SuperSpeed root hub stays empty.
> 
> The PHY is the USB3 + PCIe combo PHY, used here in USB 3 mode. It runs
> from the 100MHz PCIe reference clock.
> 
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>   arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 19 +++++++++++++++++--
>   1 file changed, 17 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> index 28c98ce13526..1d18db52fbd4 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> @@ -4,6 +4,7 @@
>    */
>   
>   #include <dt-bindings/interrupt-controller/arm-gic.h>
> +#include <dt-bindings/phy/phy.h>
>   #include <dt-bindings/power/amlogic,t7-pwrc.h>
>   #include "amlogic-t7-reset.h"
>   #include <dt-bindings/clock/amlogic,t7-scmi.h>
> @@ -267,8 +268,8 @@ usb0: usb@fde00000 {
>   			interrupts = <GIC_SPI 130 IRQ_TYPE_EDGE_RISING>;
>   			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
>   			resets = <&reset RESET_USB>, <&reset RESET_U3DRD>;
> -			phys = <&usb2_phy0>;
> -			phy-names = "usb2-phy";
> +			phys = <&usb2_phy0>, <&usb3_pcie_phy PHY_TYPE_USB3>;
> +			phy-names = "usb2-phy", "usb3-phy";
>   			usb2-lpm-disable;
>   			status = "disabled";
>   		};
> @@ -672,6 +673,20 @@ usb2_phy1: phy@3e000 {
>   				#phy-cells = <0>;
>   			};
>   
> +			usb3_pcie_phy: phy@62000 {
> +				compatible = "amlogic,t7-usb3-pcie-phy";
> +				reg = <0x0 0x62000 0x0 0x2000>,
> +				      <0x0 0x3a080 0x0 0x20>;
> +				clocks = <&pcie CLKID_PCIE_PLL>;
> +				clock-names = "ref_clk";
> +				resets = <&reset RESET_PCIE1_PHY>,
> +					 <&reset RESET_PCIE1_APB>;
> +				reset-names = "phy", "apb";
> +				assigned-clocks = <&pcie CLKID_PCIE_PLL>;
> +				assigned-clock-rates = <100000000>;
> +				#phy-cells = <1>;
> +			};
> +
>   			uart_a: serial@78000 {
>   				compatible = "amlogic,t7-uart", "amlogic,meson-s4-uart";
>   				reg = <0x0 0x78000 0x0 0x18>;

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
