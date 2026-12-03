Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306550;
	b=CnkvU20NJ+Y7/c5u5ExWt3E+XwOJZb9KFcJT8SS2cf93h9d07oN9F9r/wJebX9ibzZN+
	 c6j7GMeCOxQTryxpAfvQ6lGSaz2tbgC7VtQU2Q0Qf1KGtfBSXdoOFiBFryuOQopPI9rpC
	 VU596byaVByhGDMuaMA7uWiJxtKpTRMlGY/oQ6xI29cr/9uFAIaShFuEhWMh910NOukMK
	 2zAnzY6JtDHvLy2uVMy3V2Ne9WS5+W/wO2qKCyHPmKay412QRzLCuWyOumjBxJLy9JjoI
	 6nl7N3+uZKvA3oRIxlx0eUTizOcbN3/fMofxpBnOBdxOJeouTXyBxRA2GsWJ+vlqTGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306550;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xUB3pwOnoBU2yc4kBSXZWxZvrFCRSc0oLaoQnsgZ0II=;
	b=BGAhGPlY5rrE8XIcKixpFaLnoZ0j1SspZGF9VozJzGT/zFVDtJ2f8nuTB+Zdt718q5vk
	 D9mFTqE6uNypCT/e7zv1zy2M9HaTnKVrKIiOURb/UOkUHbljEuYovdjBD8vC3rGlg0kXI
	 Kx4RJ9GGEdmJbc5lRvs6HkkNkX/4qjHzou/TqdQr/j4674ilQLQtdqJVMPRn8p+rz3AFG
	 u56/nF5NNOLjYBPgGlpJ5bEC3GzZzb2awYf2vrEvhmkJPQK3AN6e7pMkCahhNz6esuUq+
	 tzzNDubkCEZhtvMn6VEm557LaTSr8e6TfFMn0OMJx4TiU9ZB7c17N5OdEQFTXrSen2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o80VSo4Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M8AM78qa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9EFE606A33B
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 14:02:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9EFE606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o80VSo4Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M8AM78qa
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DmP0a679000
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 14:02:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xUB3pwOnoBU2yc4kBSXZWxZvrFCRSc0oLaoQnsgZ0II=; b=o80VSo4YtPi1p//C
	J8fMQJOT7JfeditmTsFtWPiQqB230R3Y+d77uci2kwVr2uOOA0HafCV3FdnARmfS
	WEFGMvidPlf4rq7cHD6lyMjbuXNjd7Ap5GQ9VNNUViUWRCRmDRs5V6fiuZ+eJD/J
	IigYvaKd+IADqhaxRMSHruafCcjmN/SJI58G1Ug9CLmEaHvu4h2B6ZOdILwK8q0a
	N/PNa6qd/2sQFFELDPTokpnEdK0UXGuIXoad/s12xNNjBQVWYogsQklDu7GQRlZj
	04MxlZoxGCOenCG+Yka3HCxaXTN6OsEfuWzHXrDgqM+yElQN9+aXv2MDplkhqerx
	SafQXQ==
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6cnrxuk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 14:02:28 +0000 (GMT)
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-85c1135c288so2193828a34.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 06:02:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796306548; x=1796911348; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xUB3pwOnoBU2yc4kBSXZWxZvrFCRSc0oLaoQnsgZ0II=;
        b=M8AM78qa2gDA9CTxMpgy5g/o4mfJHd05mviZVpV1Aq1+Oi242fM8ZNJ0AWH0+HPeJ6
         dSycAbNJX1UbrvCA1YYbYfw68C7DCWwU+6LLwsD+MU4GYVPTW1o1kXxCd/Z6BC28AEqX
         Fj0fPWIRX54mI8ksvUZrvlpbt2/iNdAbGK5IRMpQuRwTFQsbNc1vFcogejJCfMo/Pjc7
         cFUj6XOJ1cD0GPKzqiyHzXhHSr5WMqa7/5ZSvLcc4Knqw8m40+MITWSo1kxPFdo3N27W
         3LUpaonj8Z8hH68EGKpD808u0Bi/P4VZBqJSOH67cZjWkGHBxVdz+n0AX86UP/Dd8e53
         7O+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306548; x=1796911348;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xUB3pwOnoBU2yc4kBSXZWxZvrFCRSc0oLaoQnsgZ0II=;
        b=WseSkY76KXwD7/4+LQG1iThyRK9mzaiPp14jF0bRnpL1faEo5oX8ezB/I5IzK8jcsn
         +FA4tleGr3Cv6VobNtHiLP+oN1Gn++zzh6sMWn78tF5NLPnQuNBYlfqLBif805lIqAjs
         Qgn/FHYFu9XqjgPoUo9GoS38KKUJidrLsUHBQzdHHOSiwz31gOHAzsLX3WjA69jimKm7
         lSRkSJexih3jzNyWlyct1TxlyZXiW0L45UW+cRN6zn34vtA9rO6pINE5Y5cX4OwYI+oH
         /+C5UKbcmv/ZWmZ1IVVFP4kGWcL7zSG88TQNcZqQMkW/xAxbQcQzrrqSFnt4POrb8NIH
         zJMQ==
X-Forwarded-Encrypted: i=1; AL+hErF+DQ5NPPyrQQeVmG+k/KrK1hcoJ8c3cLeHQAQsRYGML82OkQitd7aUpO5ckuoqTVTrysRaw/acZIHo@vger.kernel.org
X-Gm-Message-State: APuU4Z/MkxNAyyvo0GwJHrIa8UdUCJWrjpvkzYHZXy6q9mx2xZB16YuS
	7B38IMvyYQgsJJ1Oc+UinhdO+WaruKJy0U1uJrbpTKK6Cq0AMFv1b0D8CfT2sL3IcUnPzUqVYNm
	/upD7pe2RPPNHTqpV/G/bIexHZRdh/8IOcx157+YSBnnJtdc29OHrirLg1v8yJuYJ
X-Gm-Gg: AZFdTZepliGvmb6Twv18eQI6yK0pXom0VdGNrc2bCh+ktw5q/oNNvHBF8WM3/CAwqDE
	XC3K7WuScLD2bBkvX8wHRWtK6mObvQWTeiDO2Q4KwdN5cZXr8iX+dA54VHzdM5ovFMIO1PwmoM1
	6tPSNMsj0Qv3bSNLYiZCbotyEmEXAKSNm3aQlI2fHcjn+qpHbQ+yxIKoynAHdb+KE8fb9lrqgEw
	e/JkLWOrporQR1/78LKh18buWkqet6LbBO0aJj4KvuNmMHa/juVyjF0ZvglnhfFjVPqkiCdJNro
	zTmvwnh7t7RKdm+jkZYEsnIlwZ1F9688wfCjfq7HP+o5iEPL9N02m/hTVo5RVCVLgLwXBec3nKD
	duwS+WloRzkUnBU0A9xIffBT9GDGzuKPtaw/I3CeOPW9beH6MWVR9rCG0zD0ZE73xk3vA7A==
X-Received: by 2002:a05:6820:a28d:10b0:71a:c9f5:2e01 with SMTP id 006d021491bc7-71be2c21729mr1615027eaf.2.1796306546385;
        Thu, 03 Dec 2026 06:02:26 -0800 (PST)
X-Received: by 2002:a05:6820:a28d:10b0:71a:c9f5:2e01 with SMTP id 006d021491bc7-71be2c21729mr1614854eaf.2.1796306544532;
        Thu, 03 Dec 2026 06:02:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae65965sm1463462166b.23.2026.12.03.06.02.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 06:02:23 -0800 (PST)
Message-ID: <c6bb1f59-9da1-4782-9791-0ebc1b722a16@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 15:02:21 +0100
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
Subject: Re: [PATCH v9 06/11] arm64: dts: qcom: ipq5210: Add ICE support to
 SDHCI
To: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261112-08-dts-v9-0-c34de4f78fbb@oss.qualcomm.com>
 <20261112-08-dts-v9-6-c34de4f78fbb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112-08-dts-v9-6-c34de4f78fbb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: RxDLT0QhxGTjY6ttbrulfoeOET8m4rSQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfXxouQlXTP/z01
 PfoIpSH9k+/NLNaw6oKkBl48bCcCc2KyBBSBU1NTFlsqaes9hJI3wxqkz1kJKYyIq7qJk3zjXf/
 UuGwsIUNouO4aogjy32kWYUsk82AijY=
X-Authority-Analysis: v=2.4 cv=drBOmFg4 c=1 sm=1 tr=0 ts=6b117674 cx=c_pps
 a=7uPEO8VhqeOX8vTJ3z8K6Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=JlmL0V_uTdHqst6myCQA:9 a=QEXdDO2ut3YA:10
 a=EXS-LbY8YePsIyqnH6vw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX2Z5makvRjjgq
 ntYC8NjdMKnrF9DW2EzdemSRbVx/gDH9munhsHLDJfNi8U8tBFaApIGJTm3E+jT9ctdlT8FS4IV
 IRDnC4MnWrRxUAz1UH1I++MBjE5SakXuIIEEWEzvHtELMXukUTWfmFFOe/ililUWH+2Xln85kDP
 AG/SwE0acxAgyhI3y2e0jKY6+fmJlhaCVUAjvJOgHe7ZRQ3HT3xeNye2TGOXgFWng14l+vOA1r+
 GPPcfN1A1EgktjmKCGG3bd5O2C9to/MCyhAyKJA18kQ5OA/2XTkzP0/Vg5i7MbOcwQtocFxflnN
 lbNW95h4gXncxBil/gLtxG0ITeI3/P3f8Km3GNvub2MXMVqJalt16wfC1a6h+4ezzZRb/3aXmM+
 zL9w1rt+tIP9cxLbM230ySAKqF17sCorN7pLKkYjaPgbL34YqgCkdUfQa9J/3JKhRRdTKOzlZ2k
 7pRcrvNM0/bLePDCd7A==
X-Proofpoint-GUID: RxDLT0QhxGTjY6ttbrulfoeOET8m4rSQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030054

On 11/12/26 5:36 AM, Varadarajan Narayanan wrote:
> Describe the SDHCI ICE register region and clock, and enable CQE support
> for the IPQ5210 SDHCI controller.
> 
> Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
> ---
[...]

> +		sdhc_ice: crypto@7808000 {
> +			compatible = "qcom,ipq5210-inline-crypto-engine",
> +				     "qcom,inline-crypto-engine";
> +			reg = <0x0 0x07808000 0x0 0x2000>;
> +
> +			clocks = <&gcc GCC_SDCC1_ICE_CORE_CLK>,
> +				 <&gcc GCC_SDCC1_AHB_CLK>;
> +			clock-names = "core",
> +				      "iface";
>  
>  			status = "disabled";

There's no harm in keeping it enabled by default, please do that

Konrad
