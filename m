Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916785;
	b=Ofbr0q3kxQLhfeM6tMBHz4dkoEnFtW7GbPMXT5vYIlTtwjZ8An+b9MW7EhoK2yG3N7bg
	 +CD+SPmgrnqD9NxIKIb5sh3lh2K2XtPdlj16YKRVX9SoNYCsmCqElHzlb6qfBUMjDHtT/
	 AtcrKA/mvZAHJQuf9bI1K7+qOjiQtcMlgtX9W4p2XmNr2NCorx0v6i7ojP5Qxdz3+7ulv
	 TvZt2WmQO3trnKaex4dZU8JT/iuYuGZ4A1knMf0LayMu6+lmlqRtRuhpZI3uN+ZIu33+h
	 x9bcYw4SZGC+HLtht3U+JSBg6CnKBtLrIA/0Q1fBXQn5k8LCxJwsH5gEIYa9nOsd4jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916785;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mVztTqNj2S9Ke5+h5Apfo9zMGsVZrC1wF6jfbqWgPHk=;
	b=IerT2HpQHobtG5K8ySi/iLFkMqqAv8GXQ56Qfa3AewmM3SA6+bvVay0m5lBBirPvTZ4Y
	 dx05279/7ZmGptDYbKrjScXhe0v99NKxqw+hVXhsMokcdDohXmwzV0ASELzvU+RP9+8BM
	 uk1xQRy6cuEnxliy3ulWnO32Fqil+p90XzT15Gx5WZRVdtWUVrrZd9Q4bu90LjcC+95Pj
	 +pI938+cm+YcrChbx3sCvT8H/X1jbH2IsCcc0AibsU/WoC4HDEZYSly8FxrCI9sGMiyIN
	 JqTdmyk0jxTrgjbdpnCQg5YEmDLc0EU0mpXUDG37FuE+S7V29uXXL9L88KYex/gX6xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YvxRi8xx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yko4NvHW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AD24606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AD24606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YvxRi8xx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yko4NvHW
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAJO6g2667847
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:33:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mVztTqNj2S9Ke5+h5Apfo9zMGsVZrC1wF6jfbqWgPHk=; b=YvxRi8xxKJOpLDD6
	NAAwhQXVUQzhmL5xi4i4LXrMYtr+S4fg686BaFwYyZV+3XamjA5/xaftWSjtk2ta
	v/XD8e09+PJLgnqDsHNzyeq6OgMwTtVeXrthbPyeHTN2Cvx4T0qwCX6CmZUPuNsL
	uSoldv0sD7cm3Wspzxum42B682/pGvbzYdq3Ditz858sBf0M4MQ8gmPcI0XwyvAT
	LaWUVsjQg16k3k5OsHsqLOXzW5qPgKqvrpnRJ0sKe/YU3FZY2qQIU1QK7/bFcDMt
	7zOf27DZE53r0n5880V3Vnlulc3mArSdBV7Fj04nQQA8VBwcW341syIiI88VCDSv
	IC3A0w==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s16kv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:33:04 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99edaa71f8fso52841241.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916783; x=1797521583; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mVztTqNj2S9Ke5+h5Apfo9zMGsVZrC1wF6jfbqWgPHk=;
        b=Yko4NvHWOl4ZVWfLeWqQKP1JkMr8OZyGTeH1yv9dY+efT+eOUOjRbR8xYtHAx+0/Pp
         07PSqTz6lmwEW7eZRUOhqfmtl//qVnPO7O2Za9igO21CoviWO8IyI1KEwWRvVN8eD8/6
         Q0QmeOJm3/CAS2qqIZYkJIp9DUlnsxZA6IGCMz3N4K63sVNhn8yWrd3nRQXGD7OUkkvI
         ithSlnRsqrDrxP1v8x/5u8r9OFpHQx01u+wbArj555EwdqyFFfRyZnlHa7ehkjnAczlO
         FS3023++TSmEWgDtOUZ6KIXQDwBtR+u8eHrKZdYKSXcSm1B/7cU2NYG9BGwCQWjBGQCY
         6A5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916783; x=1797521583;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mVztTqNj2S9Ke5+h5Apfo9zMGsVZrC1wF6jfbqWgPHk=;
        b=xo30yJe4wDoZJon7YToxaOFKrWksEx4G6KkXyyQvpcowcZcZg0Hq3wnpmz3TbIvH98
         ssRvQTq7tASk8NdnpyGhJUf2EufdjnEICMeh28sORhzilyFDMhJKGTAXDV4wbtPBUS5J
         FSyqzZ0ptyMJz2gVk3Po/SFjvjzDLpgqbPC+MyFxbH0hOM90F9kAm1WoEW8Tz8opQ7u0
         97CoTO9nokL/UfxjEydKT538uhUj2SjFZALel63yxapa8BlQoN0/8oc0kEAhyk1K80Ge
         tcHbKBKTICFhcwbVjVsaWbC6DkE9DjMTXlx3RVwzpgr5xAaAwjV2qGF4dXc9wW+JwOzN
         g0lQ==
X-Forwarded-Encrypted: i=1; AL+hErG/PF5Hd69gtyIKzmdq2QeWoWWDUn/CMnGjzShGr3SiVFL/EUhbdBj9qlIsZW/01NI/yFldp0OjL4ZP@vger.kernel.org
X-Gm-Message-State: AB4q+uFi6VBR68HCvYXCo0Elr/h4TS0vM0066LP6AsgncizY+Ctschji
	dsBIW/6mPLUrWCyM8jcnFphzx/Lu0WcyqdoYnf4cURjXG1M8aOK21bSsdCZ+6kbPaPE4BSS8yBv
	Mla2hrmc1yq+TRfhKONBWIcQ/Q4rJrnuPVMESk6rO2OLRFTiDt73LVX3sfL0zdfKU
X-Gm-Gg: AZFdTZex5LSwjssOVERG3i+lUoePSiIhfelnR/Z8vEs7sabNCaHLx8jmbrbO8TpQYbU
	MH1VwomxKtg75uV+1eb7cgS4I6ubmNwuSKcXHya2kLUzcSpQjYw4Yt1NrXNVJVlU6wi0Fo4qOkZ
	Ba8iElj5YB+foRGJAAZ4+2fArHOENAbV2KYASmRy14IczchcwxZYx3kfnlWeTwW605vsh8L8k7t
	9HapDFQzScDtPG+a22orT+HtaaQMt5nmWq1MaVSXYZ2k8WHOGKmAnRldKkOPn+RXjERkbS77Ax1
	ebGOswEoT+GiJ1+8+EHC3HVhFQpPeVAhouQApPbgbhIrPf94OGRaJ7Z4DBqzUVF+HcC90vLDZIQ
	somE21aGdPBlalyCUs6vtD7QygwPmNu4Uw7RwhYCndOG2Oylgft15Ryja7uKMXyaGL/5PCvY=
X-Received: by 2002:a05:6122:2bd9:b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f0566bf7fcmr3252769e0c.5.1796916783549;
        Thu, 10 Dec 2026 07:33:03 -0800 (PST)
X-Received: by 2002:a05:6122:2bd9:b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f0566bf7fcmr3252722e0c.5.1796916783053;
        Thu, 10 Dec 2026 07:33:03 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf8153sm200942766b.35.2026.12.10.07.33.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:33:02 -0800 (PST)
Message-ID: <d5b71208-4636-4d10-9c43-8876d1bc183d@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:32:59 +0100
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
Subject: Re: [PATCH v3 7/7] arm64: dts: qcom: sm7125-samsung: enable
 remoteprocs
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        cros-qcom-dts-watchers@chromium.org,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-remoteproc@vger.kernel.org
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
 <20261210-sm7125-samsung-remoteprocs-v3-7-1362e367ffa3@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-7-1362e367ffa3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX5IUGP1RRLJLK
 87Cpt7LcyHW89zyHBAwqMQj0ggNHhmaBamSmsHesz2nEY0y7ZijFhHBMD07dwVZZYD1hNn79RXu
 4RxSKza+pdRgMWc3A2oeGY35/sYCP2cJ/4lWQq0csCqqKGAP2SkRrmuIca2I76l1/6WbfAUyg9U
 z9EnFG739RTYLT2f9tBuZCWbwDWhx9wAbNVZ8nTJQoIa9dhaw4i1DfmJAM24EwTj+RX9U1vIHHb
 z/TGc8VoloxtDPaXGTYn4PR8sSJlo/HmId6TA4K7Bbpilj8lmzN0kZLfixhwRdesoo1eZChDr68
 e9KQcGtfTXaKvznYUrO0InuWHFG51DtyYMU+F39Hrb4ntDzpItEkZBWM4JkFeH+W8iLgD51nnmc
 ZFp4bMFb0ZMhgnfyFwBqEXSisUCdJYVzJDzxNcdLRVYd73xBEyZ9yPRjWqR6EykMlC5KwuFzfQ0
 hyrzi7ZjyyoMsf8iVxw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX/QaNx1CUpeJ3
 VyeHCSOnc7omxCZsMNxMxB9IgJ9qfd6bo3iXWWTyb9ge0CXgWxorZqipUvkTpZxgXVbTZ6FL5sl
 HKLbQ8FBXtxHti+v7empxSFevb8yeqM=
X-Proofpoint-ORIG-GUID: CxS5ylNzCFJAmVJ4pOnr4q1XqFle5rng
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1ac630 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=pGLkceISAAAA:8 a=tD3WB8m0ovaZYqkO0MgA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: CxS5ylNzCFJAmVJ4pOnr4q1XqFle5rng
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061

On 12/9/26 11:07 PM, Erikas Bitovtas wrote:
> Enable ADSP, CDSP, IPA, MPSS remoteproc and Venus video codec nodes
> for Samsung Galaxy A52 and A72, and list firmwares needed for them.
> 
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---

[...]

> --- a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
> @@ -13,6 +13,7 @@
>  #include "pm6150.dtsi"
>  #include "pm6150l.dtsi"
>  
> +/delete-node/ &cdsp_mem;

That doesn't look right given you're enabling it..

>  /delete-node/ &rmtfs_mem;
>  /delete-node/ &ipa_fw_mem;
>  /delete-node/ &tz_mem;
> @@ -585,6 +586,10 @@ &qfprom {
>  	vcc-supply = <&vreg_l11a_1p8>;
>  };
>  
> +&remoteproc_adsp {
> +	memory-region = <&adsp_mem>;
> +};
> +
>  &sdhc_2 {
>  	vmmc-supply = <&vreg_l9c_2p95>;
>  	vqmmc-supply = <&vreg_l6c_3p0>;
> diff --git a/arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi b/arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi
> index b9cff60efe6f..8703dcd0021a 100644
> --- a/arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi
> @@ -13,6 +13,7 @@
>  #include "pm6150.dtsi"
>  #include "pm6150l.dtsi"
>  
> +/delete-node/ &cdsp_mem;

And don't worry about this, presumably this device will have CDSP
enabled soon too

Konrad
