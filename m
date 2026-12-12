Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071927;
	b=YATV2iCxcKabWXi3d5qO3XRBq8HTb+YhPU+DLm2puk1HHqCsIMDSOC2iGs4Mchl17Iem
	 zyLvRtTgNo9zR0Q55lrOHSzEqJ+sJprsWpNwOwbbf4uX2SMkRiR7txxQyno05B8swzrPm
	 DB8Ki2WmmbguHb5JJ75MG6Jagdz0ZYjG5pQyK8cagLNPul+ZOWyKzg2fYblP/NKmC+ApL
	 GrwfKHgqEXJsWXak31j7e27AD+x3XMAXRCBGkfs+zqrP3olr+TpHCI2ii8wfY7u3lfk8V
	 FOfNWRwa4dDOhfOaND8u37fhQlGkgK20cXn8ZOiFOlJ4WiMayYxmQFsZxgGed3cFUCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=PdSxIF/3kps2dtPskb+92mnuRQZYNeGg9lPmBPHytdQ=;
	b=kiFJOzYEyLHub+YoKhZUPBJmTMwzntdZJGXbvQeVIYv22x48MlQBpYdghb23/D6PJeju
	 d6FdYGoNBYiU0IZLrnhkF5ZsSDhNIuDqEx1vEgoZcez5EJwRlBA311eyH7RCyF+Aw43yY
	 KAdWgcMw/Fy19yPnEgZNZVVwAEglDOKPCqsz4uK3h/GPKuH5/0+tagO2FTG6P7faWvIls
	 8IIzI9Jt64UXp2/SPqfmFGAbyTN8H1oXJaTHJxoRe0x5N8PnVmDwcrW7G3Zn24Ew9T9zI
	 tMqryopaQa6wsBJnnZXyOqmwzN98qItYeKoPWeUkDEGJfQXFMZOmhITdTjSXTYLr02w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LomOuyJt;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DC7A606A325
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 10:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DC7A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LomOuyJt
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso1029374f8f.1
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 02:38:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797071926; x=1797676726; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PdSxIF/3kps2dtPskb+92mnuRQZYNeGg9lPmBPHytdQ=;
        b=LomOuyJth/Yd+6M65xxc/dEcqqn59g3Bs+EFEWvNVShTDCCt9JFK7IZeRFP0jW34yh
         j5y7ADT8ch1O4LZ2TqqHEs2ysFxXy9Mj3idZN/wVhVBjcjg+rtJ5dhRu4ZHv56QEHmNS
         iWjDQb/xJDYYVOKdprf6qvOlvMEcBAgvrcp5p/8mTojPLTXS1VbBWm7CTIILRMSZLiIQ
         0RMxW4YXkXOQl3aCMXU+FYZY4bdpqBvWQ4imZgbRRgaRmGS/tQ4IK13QAW0GgSSScG1X
         CQdiZaXUn0C/R66HVxF8/Dinh9Q6AlV4mwAHx5cD/BqlryZTbWkoserBwmksCPX4/L7l
         3TEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071926; x=1797676726;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PdSxIF/3kps2dtPskb+92mnuRQZYNeGg9lPmBPHytdQ=;
        b=QC0OGAnhjeo2iRXjnGljGTYTp2V6hce1gLkiJQTfBYgCnlKYUksoARoTtaANJc0IYK
         95Hh9t4Awrq07SijEimgabWKi3EErM66j38UtBTLoo5SRfMCUSmMuCehIgQfKRroMr1C
         mngnRYhu9ApZzWAU36msmTi3cLwkznniVQqhJYbxFK5NXxkHpO/X6zCpUT5gwOT4Pmhu
         1XRVpdkxu5jtyVeLdztIdHWrX7VRPmngHwxdYLiU/xF2cFaDZGeOU2920Fa7iUagCmab
         cZzmfP4NFaRCXOogcflZRs3zamG1VRjpyZTIh18pdvNaaWHJVFrojbhyzG9CI/T+INhp
         Fl7Q==
X-Forwarded-Encrypted: i=1; AL+hErHIVPzbvyIzTMsAz3pFkm9LyYrgZp7RC8MXbxV4amDFdTVaeopY11NsmwlAoSLgQbcuK55qUj9DHur6@vger.kernel.org
X-Gm-Message-State: APuU4Z+aK+i+klexseQOLMKEHk+KoU+qNpm39aQAthyVf4vY/ZCcIS05
	vsvKeXiVQniPR4dAZ8EQJvk7k90A1KHO9Bu58lOHWxrDDnF9kqF9cVQTyQ0yujDijEg=
X-Gm-Gg: AZFdTZcA/kGtylMohmt0qm5DuRgZIBJr70FrqQfeGUr55qL1dzK/FRdgXVx2CzxOqhC
	o4DLa4iAu7eVRlWWYYw854eik4WxZxAiDDblLjoSEdgziLXnawS6tKgD1buYyuKF/EyHq+UTF99
	AzS/4IBCEnCh4//WwUtrkBO8qKRuV+5FVmZep3zWtV/oloLFaBgYpvQ41XOcDij1shFxUzf/nxe
	CO2YDJpvol3+WmnRxUuQkD8uNF5j8E0Im3JD6x9KPDN9+LjrbSVQ/D6Cja0SXN397zSoEpue9nx
	7eq3bKg4aqVwrmusObrBmuxVxsaVsL63qiNEpST2asl1D8AAV90AEq1z1FoKE9dK7/K2jV2dyCR
	Rswuna/Vz/Gnn15u1fiTafGwrxr/nDkWNDeMF3Z1Mte1e7t65zxkjuVqiUt4noYL0yYpGRDnuD7
	ye6BV1xNmvIeI/SkEmt6RzojOmI2pIjuzxBVYTPuzIUs9AdU1FNXm9IydY7Oi3A2hyEnHNC9PA+
	osuIVlKJpU/PNjauNr7T+p7ckJY0CQYbEG/RZk4dRj4JLsKWTKDjbLYGljkjDn8PF+XYe9f4llc
	b4KP0zSLG55oV/CzAiPGAe7saICVZVk0sntF2PzkDjQbAFQbIOujF0LtBd//r6RhgnW6jTfsWyP
	Bl+UNj1nQbKEiU6TTLSxNcir8RZPJGg==
X-Received: by 2002:a05:600c:620f:b0:4bc:26be:ea23 with SMTP id 5b1f17b1804b1-4bc368cb117mr13065495e9.24.1797071925808;
        Sat, 12 Dec 2026 02:38:45 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:8882:314d:f46e:10bb? ([2a01:e0a:106d:1080:8882:314d:f46e:10bb])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc33bf8e65sm31973415e9.9.2026.12.12.02.38.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 02:38:45 -0800 (PST)
Message-ID: <a70cbc48-46e5-4211-8e29-c7dfa6724c51@linaro.org>
Date: Sat, 12 Dec 2026 11:38:44 +0100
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
Subject: Re: [PATCH v2 6/9] arm64: dts: amlogic: khadas-vim4: enable the USB
 ports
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
 <20261212103055.170862-7-tanure@linux.com>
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
In-Reply-To: <20261212103055.170862-7-tanure@linux.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/12/26 11:30, Lucas Tanure wrote:
> None of the USB ports of the Khadas VIM4 work. The USB controllers are
> not enabled on this board, and the switch that feeds 5V to the two
> type-A sockets is never turned on, so a plugged device gets no power.
> 
> The type-A sockets are on usb0 (USB 2 PHY 0), behind an on-board hub,
> and can only be host. The USB-C port is usb1 (USB 2 PHY 1). It can also
> be a device, which is not supported yet. The board takes its power from
> that port and does not supply 5V on it, so a device there needs a
> powered hub.
> 
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>   .../dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts  | 14 ++++++++++++++
>   1 file changed, 14 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
> index 91f81f7949bf..31868a1b4d4f 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
> @@ -475,6 +475,20 @@ &uart_a {
>   	clock-names = "xtal", "pclk", "baud";
>   };
>   
> +&usb0 {
> +	dr_mode = "host";
> +	status = "okay";
> +};
> +
> +&usb1 {
> +	dr_mode = "host";
> +	status = "okay";
> +};
> +
> +&usb2_phy0 {
> +	phy-supply = <&vcc5v0_usb>;
> +};
> +
>   &vpu_thermal {
>   	trips {
>   		vpu_active: vpu-active {

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
