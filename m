Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810412;
	b=OZF3HQdws7v2F+jqqVdwctXbC2GoHv3x5QgGFS5En7pEp4be27qVclqy7vz+oDicVwzn
	 QNi4gbd3hGHRoK5xQ3Q03/lYnU2UboFws0dTAc6NxF1sekjhBYjRDY54hJMxV4tR5Wc3z
	 vYYA6hJwV8jnokgHJ7m1/YO4r1sW+mAFMBhNEoPu5wsh23BSxA5ND7v7OiPrCADD4TJvP
	 40nUOdraeOFGsZIkBvbunKsX/1p4INKT+CFAg7uToMrzWImYFL2XmWk7+iUN5Z0RbYvKM
	 lrtjSe1NuIH9F36gSmB0IqiOVUmAk4mzDRKgpk8a+E2P8yxiXfGD9W6p3AMUjuB9Pag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810412;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=90s9aFUDzVhNKYioNQ+c4s0nd2bws4teFRKtn+j9Fyk=;
	b=4ALDdekW4zrx82XaJJE446GIwOnpHlVdkUZK7MEyoQ9aHEH7HDQeVV4H4o9HJG6vo9zJ
	 2Z1dJDNkhH6Yc5sXPSiPrFuG8CJRs81xFSTDjZ8JJYVo3dRdy5RTj+qgxl8VWmNZzDCp1
	 xmRk1I5ny4PlZcVEeqBt5D3fKERInnKOltPRG5ob7hvphYRzMPmzoNxrsBU3thskG/IxG
	 6YzlJyoBvoibYRST7f8cQTE2KPdX6jdy2Be2NYIULW5C5t5mED21+l+JdF4vqDfIf+YKY
	 7Yz+u/HzSKhz7weZE5aeeGpd7Te3XH/RmPGoNWe9gDbGqZBVpD85qpWCO+iuWdrQTYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZShb743u;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AFCViFeK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85BAE606A32D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 10:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85BAE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZShb743u;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AFCViFeK
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97a84j1842181
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 10:00:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	90s9aFUDzVhNKYioNQ+c4s0nd2bws4teFRKtn+j9Fyk=; b=ZShb743u8qlCtUev
	V4HWMF2NjAF6/H6Ib9E0UKLYoYQSWlk5+zXCERHwJpATPdTzfhVPQrraSXfY4gxA
	gGPg7UqqFqTxSyOErXqQwZHsars3By9qY1zS7dfGoymm35+85EswvGEW76qiJr5E
	ePURFnN0ni/LJ6x/FJHYx3hLBrzqgx04ndoYO42nJ6SU6U2TELtONHRCBcdGHivo
	LgCuFOaUA87P1Qm05VAuk6RHPS5MowWujAcwA9ql4HvgCCao69SLOxQ/ZwqrQ/ki
	8Ml2qb0Nf6aVZ93+W81DFBRHtmgXckPNdmu93hkgbFLR2PM2GAEo9B1IiZoaVn7f
	P/lXRg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtchmfh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 10:00:10 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5360b8cf8f5so1458901cf.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 02:00:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796810410; x=1797415210; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=90s9aFUDzVhNKYioNQ+c4s0nd2bws4teFRKtn+j9Fyk=;
        b=AFCViFeKVCczpN/iuyRO0ZPa9/9/bO3aEEVd18i9KvfIqAir904avhf65+Yr5ETDhR
         NPPajEnDNCIPAvfq21NK1EOvB6It+XvuO2ReQ3ah87llhi6pNSFstupDXqcPgvUl5Hxh
         0nRft5RMiN6g5aSFtMCyURmz6uqE9h+GG6wyJXXj2x2or/acblGohowTnHtdzKH0jBTR
         jl5KJLJaOj1/WNMDLERSVaovyG6WCXONjF05L6Jn8IvYrwr7yzAQh8dzJIUlPOs17ALY
         sdrM8SN1zv24SioWb2EJmXxFhnKaHBQ1iVIjoU6FYP/YJEENO/OqPUGGbXen3ZLtxBxc
         vXRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810410; x=1797415210;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=90s9aFUDzVhNKYioNQ+c4s0nd2bws4teFRKtn+j9Fyk=;
        b=D68uqCmT2tILQyi77OBFDhZ+L/BIWRhZVJYd0K0lP3eKwk3Pjj7OPj84ZhpOVeLXX0
         osH0QblbXagel4Sio2n6Z/wTdmVuwk5/0Cna+32AvXvzHNQDJjeTdSNwgM72gx6j7q+j
         z4ks6zWxUP6LpBW7JEF0MkNl/TWs79iJoZLn2I7RxWtIU3bzrSmCeI5JoV97iIb4OyvN
         abISgx3AA7ZYa32HwC7GiMqYIpi5VDUhN9f8cHE386x/tASUXt8hEyrN8gFfVVH7nk/K
         7rAvqL/G7F6Dh7E7aV851JI1h7CtJR7CpJNmaQjmh3ccsmt4QuBfJ9D9O2hTBNXfGiMs
         Wo5w==
X-Forwarded-Encrypted: i=1; AL+hErGwytkQMCqrkQ1ErqngNxeQxbZgT6UvH/ZwKSok0p8Rp8tdT7SRsQfLL+fhe6IaQsjA0Wz4TwDNK7c5@vger.kernel.org
X-Gm-Message-State: AB4q+uEhqxBlDczaXCLUeumfR3ea+i9TtPUfH0PtmdL5l7EyoDDieDAz
	TIwjl25dzkgejXjblsw7bG+Jq/6QErauxxvADYu5QjZd9ru/gflhmWjMxjzy96sVu28a8ArRdwa
	8FY76/6eNbTQZNdcRi5O15Vhnn1me4lJ3QJ9rPJpWI1vdeIgcNF1NwQNv18Aa+IFu
X-Gm-Gg: AZFdTZepqKoEFI6oKxZro55dviPfV6jPWEhPugjzwsaQi+u5fnGNaVWej+Y4kI2/xvj
	YmC2J6cmSyGfUb93BCGn4xY5zTHZmohyi3J3elOOE0kL58zuK3SSOSdcH0Z3Aogy50uIcE3XvDJ
	dbjObZ3qFz/NUYM0tRH/x0Dlx7uEIwr7uy1poWZnlYit6G7t//jJTpJf2Z01CZ9Nm/huXDOTOae
	tZzDnOCZ8uMUY1KuvgE656Akjnro4IpH30kM6OCWrFbd8zaTeHeXt8LbAqQwi7NCJTi/wyNEyWM
	AVUd/daqP/5lKkM3lH1/6QEdLS4iwLUHmUGRQlEPWa2bpXiNmUfxEafV0RMY2Wx6qM1KXEHb0Xn
	ZHtkBuisBoKqwqUqWBuRAY7zKZu556q6qb9vl9mF4W01AiziXVLzGCq6f0CtI9kNdPRGJUA==
X-Received: by 2002:a05:6214:5011:b0:920:fbaf:9fd7 with SMTP id 6a1803df08f44-923ca205f0cmr13958086d6.2.1796810408630;
        Wed, 09 Dec 2026 02:00:08 -0800 (PST)
X-Received: by 2002:a05:6214:5011:b0:920:fbaf:9fd7 with SMTP id 6a1803df08f44-923ca205f0cmr13956136d6.2.1796810407694;
        Wed, 09 Dec 2026 02:00:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc70e0sm63709966b.22.2026.12.09.02.00.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:00:06 -0800 (PST)
Message-ID: <8a8944b0-c651-45dd-a63c-f171970edcf5@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:00:03 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: glymur-crd: Use pcie-m2-e-connector for
 Wi-Fi/BT
To: Zijun Hu <zijun.hu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Zijun Hu <zijun_hu@icloud.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261208-gly_cnss_dt-v1-1-c14a52af0a81@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-gly_cnss_dt-v1-1-c14a52af0a81@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: mNkEldAwqGhLkYOdUw5ZZthywH_0dxyW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNiBTYWx0ZWRfX80meY5I663D1
 qCRZJfHOA6tYB+Pd4cNuCEg38PSc/XJaW5Yy9OmxbXptaYdJghheUcyGjOFHkvmokJ2H8qYjPEG
 xxcoJP7gE/6S3W567EHh74vX9ld9fSI=
X-Proofpoint-GUID: mNkEldAwqGhLkYOdUw5ZZthywH_0dxyW
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b1926aa cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=vQGs5hWm7UeeEqlAeOsA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNiBTYWx0ZWRfX/dkrJlst0S+r
 29aVzoOqdQANw0krwGNT49mvW8i/tFumdQpHqWOUrbv1bzdakOecj4qwAinYKXbOCDWv78PFxk7
 4yIppnREyWerDC84+huyxaLgUqTA7x5cp6IAvFLLanZql+fjCIhSIMywIBjMLkc8z381GFfSkSv
 KmK1WogWluJCc5AQYFfghUldm/1nVdlgNqVRRqq8ahXsRntqHm7IYlrfn4uvr93pc+ojeSzqgzk
 mE9Nj5pZ9/rKTLVtn3vyKgArhjHkqOUOKX03SReuB4NkWeTozzi4GlruFGHrL1fUrRrKQx20T8H
 LgNpk7l3hrXKURoOGPQvMX57PV0cAgygrLP+w96O2PLZ2wRciqwlDvB1+vBThrjOc1DjBExk3Hh
 75m0Y7QutNaGFFPY+97NhERVggr+Hs62eqeDcFsfiY6OgFqJDm9mDcByZW3es1iNK1kubFLHtJR
 w13dvsjy6K5UKw79qEg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090036

On 12/8/26 11:01 AM, Zijun Hu wrote:
> Glymur CRD attaches Wi-Fi/BT via an M.2 Key E slot. Change the DT from
> the fixed "qcom,wcn7850-pmu" to "pcie-m2-e-connector" to match the board
> topology.
> 
> Assisted-by: Claude:claude-sonnet-5-5
> Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/glymur-crd.dts         |  1 +
>  arch/arm64/boot/dts/qcom/glymur-m2-wifi-bt.dtsi | 75 +++++++++++++++++++++++++
>  2 files changed, 76 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dts b/arch/arm64/boot/dts/qcom/glymur-crd.dts
> index 439838e8a27e..cb22a6c3e0a5 100644
> --- a/arch/arm64/boot/dts/qcom/glymur-crd.dts
> +++ b/arch/arm64/boot/dts/qcom/glymur-crd.dts
> @@ -2,13 +2,14 @@
>  /*
>   * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>   */
>  
>  /dts-v1/;
>  
>  #include "glymur-cob.dtsi"
>  #include "glymur-crd.dtsi"
> +#include "glymur-m2-wifi-bt.dtsi"
>  
>  / {
>  	model = "Qualcomm Technologies, Inc. Glymur CRD";
>  	compatible = "qcom,glymur-crd", "qcom,glymur";
>  };
> diff --git a/arch/arm64/boot/dts/qcom/glymur-m2-wifi-bt.dtsi b/arch/arm64/boot/dts/qcom/glymur-m2-wifi-bt.dtsi
> new file mode 100644
> index 000000000000..f1a689761993
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/glymur-m2-wifi-bt.dtsi
> @@ -0,0 +1,75 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +/*
> + * Glymur CRD and most of its derived boards attach Wi-Fi/BT through an M.2
> + * Key E slot. Switch the DT configuration from the fixed "qcom,wcn*-pmu" to
> + * the dedicated "pcie-m2-e-connector". Include this file if more types of
> + * M.2 cards may be attached.

I see why you'd want to do this, but let's just contain this to the
CRD DTSI, as deleting and rewriting nodes like this is very fragile
and the savings aren't great

Konrad
