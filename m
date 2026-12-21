Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797841346;
	b=NFO0mSwhzHg282hqtmNc6GHeViMM/0yqS4qu9nNq9v+PklhTrDHg6A6hnheuRMi2TF+J
	 1XtA7HplM7dgKEY+BzO11tgJ2sGMStu1xSGs3JBWOzZWmVSnBw6JmQ3UD9cYNq7GSx4cb
	 pdBsGu++BWoqB9hsuT9OWUJw8WdkBmcC7sJ6P7zf1KSmG3VgHoLA+jBKs/BAIYNJVR3Fa
	 B3MQRufAWBhQQFAGG+5/RF50hBm3gPbV/tM3JQz4YRDkIg+O558TNyVA0r2+kJqxYLFzE
	 5eNAchmaM6gKod3TXLfd0A8L7adcaydYxL4Um+Xmyz6ajvwYkDWkhAxWYEyZRw/6zcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=rJKc6DrIRjOsKqkTYWHJp2oden6LJTdvXEHLCWxqS7g=;
	b=vxZ53osSF9eksdfyPJWNIN8dLUW2g26RlE3u38dQPETxcKWSLSdpBsElw03tUeG6Rv9S
	 6Tj/+rH+/JNWSFTyt0+Lxh7uqD4ukONfl5Q21L9aOkpUew1nNsdnz54q4f3LCFknPG6bF
	 9c1R+piLhLkIvcupNpga7a7pFM3JRg6O2E5S8FEu8leEaFS0yzukTZMW3B0NnMpLDCYe8
	 GognDB8b8YHi/BLSniocP5FxXK9Aahmu33z/xgvxzVcScGZIl9O2IiBzKppNfrJtNSucT
	 XflMRVPFNm1QCyI2wV6nxpDjGZcjd2pLlUDSj8yyKMqnfaumYAW3+n/icK1cxSipRuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xEPNUQ5w;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43C1F606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:22:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43C1F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xEPNUQ5w
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ed8035aad4so1498062f8f.2
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 00:22:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797841343; x=1798446143; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rJKc6DrIRjOsKqkTYWHJp2oden6LJTdvXEHLCWxqS7g=;
        b=xEPNUQ5wwbodhrxyXHG7XFZdcSrSo66eGfNct4rWAhz4CYUBAQtHfC75xc1xd/KieB
         N24jL3k+jSL+mtkFDYlG0dL91Ps/Dt0AfjFQ4jipatN03cdridHK52hTwIlG68PZwNO3
         ApmAqJJzYI+TxGlc7D/ZKx9g+xjdmnJxoo50+PubQIkWV/RDiQ3ZAR9dxo4eMApAF4av
         4rCjaV98Jp2QIfEAgmSqvRWstyXyPCyKouYHK7Hn0/Z4hQmBrha/p5Ulz386vQCdysKU
         gcjk2Vxf/FqeDqKNpgiBkKfkxgztfUZgJD7KqsTjjTIpF9REI4uSpZVsQwvS6kiEVLC7
         dVZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797841343; x=1798446143;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rJKc6DrIRjOsKqkTYWHJp2oden6LJTdvXEHLCWxqS7g=;
        b=RXKQCO3wVKruidVrXhoFoEWxcMIb5Z1aZzCcoHZFHn/2mCojdWw5BwCWzMuyd19WT3
         63EJIgfhxtI+Ker/PG+Sla49ccZHRf0N8qIkGExCcXE51BephsMItX666vLqVHGN/4oc
         Oz8txN4UCPzdxKqBB58dApMr/NwnOFPa3QMMilR20DukYxM7FzlgmIZ1seF+VC+ZXWYn
         IJbCEySn9hEKhcsOjnkOSKD6vHNWFDGoA+Kmw099yF3Jc1zR02qBK3FJOMonjFn5WFIe
         IvFo1Ctase2Rt8+oHDIqsvu5NpkuvjZ6E5yLbK71uY8WO2s3tgWbRQCV97SPtGwPj8y9
         8kZw==
X-Forwarded-Encrypted: i=1; AL+hErF+QA1j3CptMDpFodgB9jtqrnNOJjGRuhcAlgxIaBw6GNFQfgFqCPVcp2aeMT9ReYjj+TGJgv6tMRMO@vger.kernel.org
X-Gm-Message-State: AB4q+uF4W+/9cCgn2vcFkkigg6j4yB4fKiKnR7QwRJjvyvVH3dZN+d9h
	Wb2vtGbjhdkiBc9mRHM3p4Cj7MT9WglkyokAr3rw+EqKiRGCMHISlmTP1fpdan0jv1g=
X-Gm-Gg: AZFdTZf+b+AGSo7A6Mgq4TQXMkHz2OOTBn3JkIOmFp0Da8B8v91HvpvnlpUO6q3BNSJ
	kh3p9/QM+acLMoOoIFOMZqXnVXg+yPnJbUc0U3+ls36gkfrr49sz6/6LnAz3p+kg6Mzu52qPkQI
	15jARefscwY2LIyRFN4AlpH4OTks5rx9iRSzBC5pbMrN9/BfZbHEZ47sXyaz/Bl0PNhjtQltxlR
	8Re4YhxM8LjRUSRgsXMM3dkmBNl8p72xm+iQfOfursSvL5SxXLOhzth+JBlMbJXrLAllCXDhm3/
	zd8EApzFgGBqbF5Eg+uG1/hjzGXMDabl4oJZn4cIPGmd1qRSbzCGYr8Q5L16/7MgAbsLENgE0yA
	NjnnrJv5KZfdOAhMZgFFZa8wsUadD2ZFAn+TfGmQLwWJONSBI1ehXgyaXKGeHHESBLmL2iKTSEU
	0iwQdDxGQkphxH61O0DemqEqXvo2VJRtT5Yc/lACAt1wEC5TkSaEEfCRLP+rh2B9rizQ7XXJrrH
	Dgtiqwtawd1VljQ0eqPUUA/TblKk3jHr9lv1qUlsCxH1NW46e/09QFWyYxLOMPLrpAs8uIEO/dI
	bslXQYxpnkiWH3kV+tDfdw80h2TSDW/15N/04WXdDKOCY0iJW5XXlAHIalSq0G2vHgbbue8xE/F
	W55fLZ/fosexqj7HOJIenv8iV8hQ=
X-Received: by 2002:a5d:5f50:0:b0:4ec:a50f:faf6 with SMTP id ffacd0b85a97d-4eef4221518mr10337577f8f.6.1797841343469;
        Mon, 21 Dec 2026 00:22:23 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:85d4:5b9c:aaa:9d14? ([2a01:e0a:106d:1080:85d4:5b9c:aaa:9d14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4521088f8f.6.2026.12.21.00.22.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 00:22:23 -0800 (PST)
Message-ID: <2dfa6750-b451-4989-960a-20e7958cc723@linaro.org>
Date: Mon, 21 Dec 2026 09:22:22 +0100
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
Subject: Re: [PATCH 1/2] soc: amlogic: meson-gx-socinfo: Add SC2 and S905X4
To: msingh2127@gmail.com, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Kevin Hilman <khilman@baylibre.com>, Jerome Brunet
 <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261220-sc2-soc-v1-0-0aa7688ec65a@gmail.com>
 <20261220-sc2-soc-v1-1-0aa7688ec65a@gmail.com>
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
In-Reply-To: <20261220-sc2-soc-v1-1-0aa7688ec65a@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/20/26 14:22, Mayank Raut via B4 Relay wrote:
> From: Mayank Raut <msingh2127@gmail.com>
> 
> Add the SC2 SoC family (major id 0x32) and its S905X4 package
> (package id 0x2), as reported by the chip: "Revision 32:d (2:a)".
> 
> Signed-off-by: Mayank Raut <msingh2127@gmail.com>
> ---
>   drivers/soc/amlogic/meson-gx-socinfo.c | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/soc/amlogic/meson-gx-socinfo.c b/drivers/soc/amlogic/meson-gx-socinfo.c
> index c20f685e56f9..5e85690c60a6 100644
> --- a/drivers/soc/amlogic/meson-gx-socinfo.c
> +++ b/drivers/soc/amlogic/meson-gx-socinfo.c
> @@ -41,6 +41,7 @@ static const struct meson_gx_soc_id {
>   	{ "G12B", 0x29 },
>   	{ "SM1", 0x2b },
>   	{ "A1", 0x2c },
> +	{ "SC2", 0x32 },
>   	{ "T7", 0x36 },
>   	{ "S4", 0x37 },
>   	{ "A5", 0x3c },
> @@ -84,6 +85,7 @@ static const struct meson_gx_package_id {
>   	{ "S905X3", 0x2b, 0x10, 0x3f },
>   	{ "S905D3", 0x2b, 0x30, 0x3f },
>   	{ "A113L", 0x2c, 0x0, 0xf8 },
> +	{ "S905X4", 0x32, 0x2, 0xf },
>   	{ "S805X2", 0x37, 0x2, 0xf },
>   	{ "S905Y4", 0x37, 0x3, 0xf },
>   	{ "C308L", 0x3d, 0x1, 0xf },
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
