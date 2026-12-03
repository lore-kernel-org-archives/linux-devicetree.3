Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306839;
	b=3HDwCcCztUER51XnXvNkBvD7y8vQIqIWO+HQ3V9SB6fCktQAktg/qqko0+wDCGcEsCGk
	 Xic1qQAxjSZ2cOG8JfJrkjKaLijG6UNdDhrRGUgyDMiXFgsrKo524UdZWISOJcPRkKTsz
	 11yVMP6oVtStb5NBGI9YGC5blte1Hk0wVF3PS2BvnvgQ82E3UR/PJoDJgKDPiGayEongp
	 NbI/xjAEq7Jz+pJgFUVCemRyj8Qd2PPBaGHKsZo4occaJ9YF9kOYKeMLHEVw+v+fw71+j
	 Y36N7rHp6rq/AaynybePcG6QQCSx0PWWsqmN3c/R1VpkombNNb0EsZRb6Z25SoqHfOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306839;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/7X/wXh8F46DT/Crwj6GiaGEKf2rEMIwwQfpSr1wPiI=;
	b=z4FHvoKyDwNwV2ZwM8m+UnVSDxbpmvRp8TcFxcR+A9WqFWk0bF//lg59lH/7e1tYM8DY
	 u25SDkYnBptMuavFyYKjSh0kqPlsNMNOOKi9TDcRo8N8rLkU5IdY7qutKFAosrQoCB4dp
	 eGdJqLZ44ZlWwdKCJBI6D6Kdo9z6EZXFW3pT23K8tj3R5Z0Ilo+TqdwhXBfMSMywizOAc
	 5TB+7S3c3iZ7LIPH5DPQc5Y0F8uCXFspyCTy/7WhPYcLb1TL3MwQQsEdEDCSKQBtQNpMF
	 6wq/tm4/HJ8MNyFpcsKmvUhRrMK7JiK/enTW/US1xHb2XamcYq9zrIy77qgYTGIKfUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DBtdqZok;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="gDjqL/SI";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84AF3606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 14:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84AF3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DBtdqZok;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gDjqL/SI
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Dmaow679131
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 14:07:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/7X/wXh8F46DT/Crwj6GiaGEKf2rEMIwwQfpSr1wPiI=; b=DBtdqZokyVpIE4WQ
	cl7AEZJz+xzchu4UELk+xozUrN/tAIsTXHvIxt0kqc8mtowNZ+YRN5jStzHpCYrD
	6G8u2r2y283SQ2kVvn6uwFui0Aj7tupk3kd+ZEbi6vdcI9K9q8LGVZGXfKsz1moX
	OmnVH570ocy7uY/DnAjjpniouB8/46dOejpJWBHxjMYYs4rgK3ARBShHNll3ocQj
	v1KNSKjKWmtlT4PU6KzkiMx/bU4grUEKUxhx134zWvg0Vs4CaA9yv+BJ9fFQ4D18
	87SxTHHwSXncbZF3OqcZzcBHjbRCvpHDOyYGct/CU17pT0zDiFOhe1yW4M2Chvo4
	U3AMSg==
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6cnryhj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 14:07:17 +0000 (GMT)
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-483ee5899ffso2252241fac.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 06:07:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796306837; x=1796911637; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/7X/wXh8F46DT/Crwj6GiaGEKf2rEMIwwQfpSr1wPiI=;
        b=gDjqL/SIAUxvv+gUAslajx56W0UooVf52kaTuyab5qoCnaI6XaNtBW2XqpxwTqKGJT
         8Tld2FchupC/tXpifWp9AZ/VhGTb6+bfmFX1rbyTOyvJNxgZXBYTWUy/fkjoEVIAvfZS
         dXDvY1hfqILkLvx4piBF455KnphYGpJ3I5d5Zj7eEci6Wvi/CJyi6rWirfHzjNRfLLeC
         z17CPb5WfwUXDD03QgKKZ099EPjc7snbu4ZJM6hIeSkt5FfkzfSsg7edKL8G9C6B3fcs
         NF7UgdJnt5t8fYjNn6SVBKTJld2V4gncNo+mpNgPN2p8579mts8b7iruRIe9xNvfbr+N
         o3Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306837; x=1796911637;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/7X/wXh8F46DT/Crwj6GiaGEKf2rEMIwwQfpSr1wPiI=;
        b=uXY0VXvf2pCy0/iVLzdL4s6BvY+mMufEYrCzI78sAAWuWkZ0CFNbWUQ+7g506LjPq1
         iTHooZP3DICbY6b76AkjDzjah78AxnwnaGmrWOeVHv8yk9lI7Y/aOmz2Qu0Ye/iSEpUI
         kOqqnsvvMUwJxYnYNdJkJsexHDIIQtTBi9Ob4pAVDrFcta9s82l1VtVPR2zANwf4Z8dG
         mvmHfd1qiNKPbZ9hdnY/ucqJQ8dxrIXyuRszJY/ikfwEgM+BVurvNVCWYkcN0Oe6u9o5
         SIopsjCgqfc3EuEDfLvHJqOwia2KNhP9JELpY3qkDGQBb8c/jEZRt08iQZ3+HLbi08wZ
         1gLw==
X-Forwarded-Encrypted: i=1; AL+hErFNQTttpjosGOXVyeuLRDan9M9jD3XMTzuZEPgG6/uZdhLZ77lcAucQV4e4EGHS5h8cCVdlQ9oNNtrP@vger.kernel.org
X-Gm-Message-State: APuU4Z8n8iuwURzZKUvMuKtytX+rT09QWc8jHcR8V1nbKII9KuK+U/ZU
	Elxz7td4vlO6bYb6ekV0EgQKZJ8EZYh155MYrphW8iPDV2IAn1WRmwnX9+FgZ8tF1nVz78gEFHR
	p2c5g9c+oAPhZqxffzeAoeLmGuAappzdiGdCcqbYL5Z3acX4maTaQHnD0t3mRJpMYwphVt2+l
X-Gm-Gg: AZFdTZfAZST+pDGnsyum1J3nvtfKKlK0KA21+LreFwjGg/yFlOiM4/OgahiLIHeFxiC
	XFAD4RZ0MScFdaFu5He1Au/t+Pwcn7AGxvoSylw15R8QL8MJaHTGkseYdZntpehENaW0ZdDXTSX
	aRWABx6j+LSGBZBb7pHtCezzm918DV36hQelzO6RHazK1HC2x75h5Ywx9b2MUM4JWrtxS6GKFUT
	ctBO2MQsSlR3vVFct7TspYRCPQrCRn2deEG/Ms4ld3RQhJFGAg6eKCA0EMNk0m0OeAaJl55iRWE
	jerETt/zSPA5K0aOU3X5UNxcMHwgsd7dAuq3TqXKsKNXUmWfAbFNouQMRa7iJWjIdQaDOQlimWC
	tGUMTOKkSFAfeGjf2cq/tBHRb2P/3u0MZniWRgWcxiuT6xMiCC9ZmbfsCdwEgph7aHeD4HQ==
X-Received: by 2002:a05:6808:1490:b0:4b5:7880:14ef with SMTP id 5614622812f47-57f0d56bbb3mr2404618b6e.6.1796306836612;
        Thu, 03 Dec 2026 06:07:16 -0800 (PST)
X-Received: by 2002:a05:6808:1490:b0:4b5:7880:14ef with SMTP id 5614622812f47-57f0d56bbb3mr2404548b6e.6.1796306836166;
        Thu, 03 Dec 2026 06:07:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0419c2sm10336509e87.52.2026.12.03.06.07.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 06:07:15 -0800 (PST)
Message-ID: <c0ef2af8-26de-4c0d-b550-82ae306a34f4@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 15:07:12 +0100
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
Subject: Re: [PATCH v9 02/11] arm64: dts: qcom: ipq5210: Introduce RDP504
 common DT file
To: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261112-08-dts-v9-0-c34de4f78fbb@oss.qualcomm.com>
 <20261112-08-dts-v9-2-c34de4f78fbb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112-08-dts-v9-2-c34de4f78fbb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: JeONokqfNjBktyT2BAyQ7_97qT8upsCf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NiBTYWx0ZWRfX/v9hn/aqavfe
 Z3SEVwDwkX9iNJ4zKGBAqX83A3o4ZJt93DvAd8+VjAXwjwALY5Vq8gg+gqoS6H3zYKEyLVo6QSJ
 kJeandKPYMRbXl06VZnOpXFS62Ia5j0=
X-Authority-Analysis: v=2.4 cv=drBOmFg4 c=1 sm=1 tr=0 ts=6b117795 cx=c_pps
 a=CWtnpBpaoqyeOyNyJ5EW7Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=UmvFHw9nYtAFbSz4J1QA:9 a=QEXdDO2ut3YA:10
 a=vh23qwtRXIYOdz9xvnmn:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NiBTYWx0ZWRfX8xaMfS62PWt9
 QsJb2bb8eoAnFYd8X0+4/yise8qi5++exQvs6D/GZ6D1QQV1NLcwln5aBlEBKRJcEl9EfMoWOaC
 Hc6BRAje5gAziC06ZNl6EoF4ufnwdYwklBZaQN01n85yjEDw3QI0eOyee3cpt2BxULwyEi6hKrv
 +LiX/L1iRn/TnsQIDTIMn86z5B3Pp1Rf5SiMjtYMhtwDdkwozAwj3QKTtRoZ5nNx0EmVWCR9LAn
 DmYFGRUgXjjGDJvYZxvXtHkSj3/QsWbxSnc0gYqkNq6UzvvDUGPPLsDHQz9yUhi11yV4X1+M0WZ
 5n2gn3GIOhLIw0/t/pMwSSIaf/BVV6+hJnwgcsj+b5QuBZfuAYmDKwmYPP3ttEZw07Cic444jlz
 nfaX3JmaXEqt28K9lxCdh4XB59n8nGSfqbHGYi7yaJNTv6Tua2GDBwMZYTBep6LU9bTmUFTKqRz
 7b7FZqxQ6Mxk8o61khA==
X-Proofpoint-GUID: JeONokqfNjBktyT2BAyQ7_97qT8upsCf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030056

On 11/12/26 5:36 AM, Varadarajan Narayanan wrote:
> RDP504 has USB, PCIe and SPI NAND devices populated. EMMC and NAND
> share the GPIOs. The board has to be reworked to change from EMMC
> to NAND variant. Rename ipq5210-rdp504.dts as ipq5210-rdp504-common.dtsi
> and include it in variant specific DTS file.
> 
> Describe the fixed USB regulators, PCIe reset GPIOs, QPIC SPI NAND flash
> and required pinctrl states. Enable QPIC BAM, USB and PCIe for the board.
> 
> Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
> ---
>  .../arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi | 225 +++++++++++++++++++++
>  arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts        |  79 +-------
>  2 files changed, 227 insertions(+), 77 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi b/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
> new file mode 100644
> index 000000000000..6fb8666ffbfd
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
> @@ -0,0 +1,225 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +/dts-v1/;
> +
> +#include <dt-bindings/gpio/gpio.h>
> +#include "ipq5210.dtsi"
> +
> +/ {
> +	aliases {
> +		serial0 = &uart1;
> +	};
> +
> +	chosen {
> +		stdout-path = "serial0";
> +	};
> +
> +	vreg_misc_3p3: regulator-usb-3p3 {

Please order the nodes by their node name

> +		compatible = "regulator-fixed";
> +		regulator-min-microvolt = <3300000>;
> +		regulator-max-microvolt = <3300000>;
> +		regulator-boot-on;
> +		regulator-always-on;
> +		regulator-name = "usb_hs_vdda_3p3";

And let's match the property order of glymur-crd.dtsi

Konrad
