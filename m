Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109021;
	b=0aWw4ALeSuHFFkDoIF5Y1ahPNO26oToLU78QtZP3nsD6NS0hcIsKcQpo8ixILm+Mtsih
	 odnPNiw+RVN0s30o6Lq2qK/IkaluPmSkUsLSUKsLKfCO87ITVaAb2r6RyUMLW2oMNtRxJ
	 k5fGZPwUxxgvLaqnbUtgw69LIlxzOae/g5TJm9v9ed1Tfg4ABtkRjrpXT0U7CyZiMFly9
	 K1SHEZ1VrxuahPkH7S3QBWeY1KKAlIDIYOWrvbAsWVd83wh4+oDwuNv08poZ/c82tUK8M
	 +1BLCYQN7UnIBQQ754mClIdJMougU0nB9R86iISlKJnk71sON8MYpK3c4uDIDLyXrjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109021;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=603TTR6WDL3w6h9pLYQ5O6yh4a34c5DoW+Sz1oqJiPs=;
	b=kmUA3WokvOJN14ekIPfjEs+IyL7U1HEIHJqTFbXQh4SAFxERg6lbIAQ2pNl40zhD55Va
	 bjnt9QWth7TFtS6itsCH1BgAxavWVbovlFg5iN/TVrmDjYslPrWO4xUojs++D319Zztp8
	 eaF1hD5/ytwiD9QQ5k7brogU6FQmE/x2/jxBI6pc6ML/hv6vYfJylPBr4VOeM/YulHpRS
	 S8/k5ZAdF4Caev3xtO1QWJXELXXxx9iH0C3ftJD9lNykedvg6IB+ZFwt05f8kEYhK7K+Z
	 dcgYA0pVXZiJcAkwEmhC68jtXDAKvw3eNlxJVEkch6X5tJGFFysQp0ihx5WQlYba1Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=anVsx9cB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WOutdjBB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD1C606A6A5
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 07:10:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADD1C606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=anVsx9cB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WOutdjBB
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B16mhtJ469114
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 07:10:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	603TTR6WDL3w6h9pLYQ5O6yh4a34c5DoW+Sz1oqJiPs=; b=anVsx9cBLEl70JWN
	2Ja/Yh3gALBI2IjwyIZhvxfZynTa9vSwxNIJkbOFd1my6O5+OeYE02Wejceahx7r
	JkaW7axoe/6B0THJDhpe5uK0oGAAlaFK12rr+Cr+zwmCwXTfu/oLbGKNo1FiI/Jt
	331iMY0VqWiQLJAqccdSsvbrVfDHPdZyjBuYn2ZyQCimq781fNKph1+cOpurdRTy
	ubEacVpTAcetYY5RMiYP9XdwrLVDP3Qffy3XmWOm+B3mTYulxpRfudOGwSxKZ4Ez
	78/bxe5r3L5b12C/6/o0/RpBSWtOg9C2sygwKYOgu5ZrvffDyfdTULj0YYi9SkVp
	AH3wUw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa2030e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:10:13 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2ed08904845so148421045ad.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 23:10:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796109012; x=1796713812; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=603TTR6WDL3w6h9pLYQ5O6yh4a34c5DoW+Sz1oqJiPs=;
        b=WOutdjBBHA9xhYjk9Fah980WeN1vNSulEO++aGKgR+UFxmO7uutS5uCG+uFEUImNmH
         cNqiSyjWgAeUt6EaiPSgy1/k8CeKZ4Vigyhs5qY5HTUTIBImbXxqHj+IWcVmuXY/yGHr
         WLmf/19OP2qGF23CGxqZEjKtNXvZS/AEGc9T2oJBl2CuWCbHOFkXYhZKqEgKDGVKco1E
         7tAwQxr5S+fgE2AQhSPcL75awuXaxZdxT04VeJ4GzjDWW7HHA19hWyaii53E3gZvmKp1
         u4Mwac6QLIbem+3Dqh4WOf6V4kQW0c1eJXFtbBG+H0gDZRB/78mu5gA8VXnRtNBNNrli
         SEug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109012; x=1796713812;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=603TTR6WDL3w6h9pLYQ5O6yh4a34c5DoW+Sz1oqJiPs=;
        b=KnzO7/bTZqyrS3HSyqj7yR5ucG5TtI5XVWq2RiD+OPAVMQ4YAtCzMtigZtNF99Ku8P
         o4CbkDEzSLHtMm+O6Me0SjRqyrSqdeUxvjRN/VxR3baM/3x1k4LjLEEP+X+/zSKlFXPh
         EXNz8qKG5vv4GYwKw/0r4GCaQ8u/M9D6vI5Dgu0RZUcF0Q93eIBt00rg+uvEOiViYQOJ
         qWQI0Bub7Kc8OyMpQUg1Kpqhe+PSRaQ4Pd4xCbqk3uzBhAlZt7VkGnmv1lsgsdZn1lV5
         6jQNMCBmGDeAzpvIxLECQEtaWe1zFNMnop4dp5on0KUDH/ud9Z/vKknzwji9IDMm3sU4
         E1XQ==
X-Forwarded-Encrypted: i=1; AL+hErH2RpJqAncvxEsHW/Q10SqOTUCSe7200BloBtEqQnLYpQmoq8XP0ITka6A9bvaYDvIxtMJqjWbKs0P8@vger.kernel.org
X-Gm-Message-State: APuU4Z8sLwW+bROWIzrFslKKXeJvDPhzcOAtyu7QsTGC2ijpY38YLQJ0
	RVEm8NwmqneD/KVsKZwQzsKddmit7st5gP2hcrDE4rfIHKJ87MV/6yIHA6b8+WNx6iuuChQ/KY7
	khhrWWkSiLi5JlyNzsPid7Z4RuJipeOOjAnnwL+txcX/XVW11ocVY/DDc7FVRnSQK
X-Gm-Gg: AZFdTZfCICxMr6Z1sv0YCuwqQ2pnrmYkMlOX3ylEqcQSKYbBODrxJfJwDbBryxQhGIg
	msSyRkrgx5ICuqF+j8XZEeL6ftegK7orKnnarn7ofM5RDXNJ1G+Kt5Lat4rLIwrDUnhVnafxVQo
	JVnZKbtqK/XmOFAMxFc8vU2flK5HBeXkUorg96qlt1Lh6esWm/of8gwp3+ekRAVNQ6+8TGFR8Ht
	cZdXNemnl6rIpX91Y8euMaMVFedQSHasvFZ0mBeLvxKcxtsUXYJdHj2kVDQHoLZxl4zzjYxVMUe
	AvdogQJ793MBYJxrSt92UZ7PzyZVgnn9mmlneqSWE6v0HurrH3z9uQVO75C0ksASO69Bpnd+QH8
	wfPKqT2qXVjMQbukT3eUImwQgkZ1dg+Di+2C7UByVwlRVk+MRvF75itRAzRAatk5qjjEq4v3ycA
	lCD6GH/DHq+D0SgIEO5UjfwkT24+5XmAPPj9m4uVkBbY/r4M/91cOhpRVPNgebfrwr2PqA/n971
	PU=
X-Received: by 2002:a17:903:228e:b0:2d9:216a:cdd3 with SMTP id d9443c01a7336-2f03f1cfe41mr379855945ad.18.1796109012488;
        Mon, 30 Nov 2026 23:10:12 -0800 (PST)
X-Received: by 2002:a17:903:228e:b0:2d9:216a:cdd3 with SMTP id d9443c01a7336-2f03f1cfe41mr379855705ad.18.1796109012000;
        Mon, 30 Nov 2026 23:10:12 -0800 (PST)
Received: from [10.190.201.40] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f147a9esm176429315ad.72.2026.11.30.23.10.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 23:10:11 -0800 (PST)
Message-ID: <8a1b4011-57f8-4b73-a554-1e773dbd6342@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 12:40:06 +0530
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: Add HP OmniBook X Laptop
To: Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
References: <20261201-omnibook-v1-0-48e94b2e4414@kernel.org>
 <20261201-omnibook-v1-2-48e94b2e4414@kernel.org>
Content-Language: en-US
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
In-Reply-To: <20261201-omnibook-v1-2-48e94b2e4414@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0e72d5 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=o7GSjv2neGuWR4mQyu0A:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: tjoHcqnIxLgH9cshwEguC6FPkS-6IxKZ
X-Proofpoint-ORIG-GUID: tjoHcqnIxLgH9cshwEguC6FPkS-6IxKZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyOCBTYWx0ZWRfX9kXcZ8MsYAXp
 tbj/4h7NJ+Ge6cK1LTfLarCLVRvuxSNMlnPPZdnRFJ1DjNuBqPqswsiPVEpBouwMjUE4E8FLXUt
 hQUZoIHHug45ZdKT6+1eq8b9lL5bgUY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyOCBTYWx0ZWRfXz4ncJz3AXLKa
 bGND+C1mnovGgUHQH/XkNkjw5gpjNDWaBLOSUJpFkmPWJkT53KeCOZqRl+LbTksY+PIqrXutDOJ
 KXvNKlOVMw4QoZHncazY2ZF/5JvfzsbAXhMANrggYjBGeWVsNYPsCzibOUbk3M/1exlmiu9bxW0
 3LhBz7RryesFa0DHk4nZ4xnIh1p2WXXa1VRphPswGJHadJIPrjlKEiXe6pWl0qysH8HBG4GuZtW
 7bIgQXRVOfCBR3CJSAB5aVAa0D1jpQjONlWXXP7DilxkergTmfcgk+pI8UaLsY4F3g4Qpece3FF
 36B7udwKHZ/tpUqKXvyM63OPk6Toc6E6EzvmqaenmkV2cVAsMM61owk1NbM16pH/C1E7iLo3+Qf
 z8NxJomw3cljfF9eo0BZrAP6PAlSBzooepNWXZJe2YlxHcDXwSAa6l1GAmfT7M2q32ztOT+Ay06
 oFI3Fg3pDo1048zvMgw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010028



On 12/1/2026 12:03 PM, Manivannan Sadhasivam wrote:
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> 
> Add a device tree for the HP OmniBook X Laptop 14-kr1xxx, a laptop based on
> the Snapdragon X2 Plus SoC (X2P-42-100) codenamed Kalambo, which is the
> 6-core variant of the Mahua SoC.
> 
> Features enabled:
> 
>    - Internal eDP panel (samsung,atna33xc20)
>    - 2x USB Type-C ports (SS) on the left side and 1x USB Type-A port (HS)
>      on the right side
>    - Internal USB2 camera (HS)
>    - Wi-Fi and Bluetooth on the M.2 Key E connector, through PCIe4 and
>      UART14
>    - NVMe SSD on the M.2 Key M connector through PCIe5
>    - Keyboard on I2C0, Touchpad on I2C4 and Touchscreen on I2C8
>    - GPU
>    - aDSP and cDSP
>    - RTC
> 
> Features missing:
> 
>    - Audio
> 
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> ---
>   arch/arm64/boot/dts/qcom/Makefile                  |   1 +
>   .../dts/qcom/kalambo-hp-omnibook-x-14-kr1xxx.dts   | 658 +++++++++++++++++++++
>   2 files changed, 659 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
> index 19310879349d..d61e5dd3b96b 100644
> --- a/arch/arm64/boot/dts/qcom/Makefile
> +++ b/arch/arm64/boot/dts/qcom/Makefile
> @@ -65,6 +65,7 @@ dtb-$(CONFIG_ARCH_QCOM)	+= kaanapali-mtp.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= kaanapali-qrd.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= kaanapali-xiaomi-nezha-cn.dtb kaanapali-xiaomi-nezha-eea.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= kalambo-crd.dtb
> +dtb-$(CONFIG_ARCH_QCOM)	+= kalambo-hp-omnibook-x-14-kr1xxx.dtb
>   dtb-$(CONFIG_ARCH_QCOM)	+= lemans-evk.dtb
>   
>   lemans-evk-camera-csi1-imx577-dtbs	:= lemans-evk.dtb lemans-evk-camera-csi1-imx577.dtbo
> diff --git a/arch/arm64/boot/dts/qcom/kalambo-hp-omnibook-x-14-kr1xxx.dts b/arch/arm64/boot/dts/qcom/kalambo-hp-omnibook-x-14-kr1xxx.dts
> new file mode 100644
> index 000000000000..7ed0c42c5ea3
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/kalambo-hp-omnibook-x-14-kr1xxx.dts
> @@ -0,0 +1,658 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +/dts-v1/;
> +
> +#include "kalambo.dtsi"
> +
> +#include <dt-bindings/pinctrl/qcom,pmic-gpio.h>
> +
> +/ {
> +	model = "HP OmniBook X Laptop 14-kr1xxx";
> +	compatible = "hp,omnibook-x-14-kr1xxx", "qcom,kalambo";
> +
[...]
> +
> +&gmu {
> +	status = "okay";
> +};
> +
> +&gpu {
> +	status = "okay";
> +};
> +

The gmu and gpu nodes are already enabled by default in glymur.dtsi, so
these two `status = "okay"` blocks aren't needed.

Thanks,
Gopikrishna




