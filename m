Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303206;
	b=YgDAyUTuae7tR/6bMWamTIBH6WrjP4KccNbTl+I00vTKJPoINGBknZjgbipmzYwSZHUl
	 wgpGHZib3lyvYi9f3E/RLTTjFqQBZJ/uQ8LU+kdJshSkwX6j6O4CDSamwYNEzJRn2Sg5Y
	 uH6m9+vcN9sD9RL9rkcevNxxafLRJKsob6+vJB+zP8etnWSa8tWorYSolTxo+MqC+rMCf
	 oyC9DxngeKHhdhaCu4YpRRlXJLyueohGklykdGgq4I7jACt6Oqwf2MFbHF4xulLTa+oNc
	 9sCk4dpwBNQSw2DNheDm9bwxogvAInUMsvf+BDrCEnC+Mbt4mR0jwS7SeNqPTn4+kLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303206;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=p7b1qenuOzdWJW8wXKHvfRsTKjra2xgSknKO5R/g7kQ=;
	b=j7/Ct4/XjUZ7IOe2Lr5UQez2fNC/phC2Zb5HG+bve6zWPLyXTAr4x52s0uSSqi+KLxMu
	 jzYbVVjk7tEsNGEONcCAf4yS6hCQTSnrYFZofDAelpmoh1hZTQ6iJl1DI1mF5Qzossu9E
	 YPV3ZML5hrJIX8WcDDyAsmGHTGomRWsWaZf6z7IsYfc8ErflVXBUHNgHiLvUe0mImAjwL
	 JeghrKkN2Gy6EHiyMJ+sO+CUlo3ydC3YQKmE5WkPskKivF5YILjQosPg2Qj0XbrlHNx6I
	 jUCjkXvoqwlWm3Zd8e1IPxO3Cye4LX6n2DrSTVShvXIzDb8qxEVFILNS5TWvVUzaAEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DozXQQK6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AOsNotky;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F68D606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F68D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DozXQQK6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AOsNotky
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN6QSn2386608
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:53:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p7b1qenuOzdWJW8wXKHvfRsTKjra2xgSknKO5R/g7kQ=; b=DozXQQK64LfMgq5g
	2f6JNJCsJ9AHKefNdjxB1rd6bOpH2VEGQSn71e62i0keWsILnTUCrKpsNhkaEIg1
	YaQc7Gpo7bnallnvoV84mWQuWzqv7TWY/XC5s+R70yq9APh4VagvwGDSqkIQqz+5
	uSi9EGwKHGEJxSaIUYU3iCPmOP9vxFB+fe/zREM6Mspb4N4/OgZzOgXwxWRBsml6
	TzoaZ0ZwyjiN654QriatjfovLIchczNGiHJb2sPZSLiL75NkRNK0Gz8nar9+7NXu
	QhazEE0YgcRqwkVEBhwJpCT+wEP8N8Yp5fBiULZW66VPWDCh12Du7E3NjUBZuYtj
	xyscHA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxpm0vk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:53:23 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso213348a91.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 18:53:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797303203; x=1797908003; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p7b1qenuOzdWJW8wXKHvfRsTKjra2xgSknKO5R/g7kQ=;
        b=AOsNotkyHcD+nId2PasUixPBp1EPpsPWWrnUviOR5ieuGhS4K6l/EbVpoE0zQCIef/
         pRHbZb0LmnXcpqEgdRz3J0yL4PULrB0WpdTaCpZ1eNeOPIOzLBumS84ecd6WIn6bt1Cg
         jCyxwvUoNO+UrdPMuGpIr0e1PIJvR0G4v8kG+icD4UiLrB3ak6NIi69pvyCLxQeHS/cX
         VqHbn2oMjEnCTP7xd6mppDHf4uIcdZ88KLdcJtFUxpm/+Yqz3rNVjeEhp3SvN5fp3Hne
         vWIRDk2193XxZzEaeOojwnZKHy6bizZKFIeR/sakoKZTQHe1i9/PqxICVp1TkLyShXK0
         rZ0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797303203; x=1797908003;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p7b1qenuOzdWJW8wXKHvfRsTKjra2xgSknKO5R/g7kQ=;
        b=dfYP+tTR7CaIcS084CRQuYOnFQzZcLUuKIDv7vneE+ncWNMMyxIFLxqSuQne1CukwT
         EnaZ2XEhZ7FXgOupZW2mXJ52+ukg6yTFJm++2oMyFGJxwzWSCFzh68ltRMSwLkvVtthY
         WAiAc1F5HN2ynlKulJPMGvfLtDxiSKXc+2aF99I7I96MJsBna10zXu0avC7MKt9VhcRq
         RFXBmy0CD8ilzVj1fyrn26U2auj1pPHWlMmkBboWJ1ll5wwk8AVSkEsqahfZMy7njtFF
         2butF+KBrhzLHK+nLHEOhMN9yoMirNwb2A3rdLgWtT71bLqBJa6zl6iNx4l9peHB0J3o
         V0GQ==
X-Gm-Message-State: AB4q+uHxqifa7hkLvuqtfpcnQWUYIm/cIDj9cOVm1VP2gk7vEguBySYl
	BqneAnvHVv1lqunZ9DgfZ2vPgzsY+oOYoouDCEeaxoz03wsbP3OHjCzXbmaGmVh0UEFRMsca50W
	Kj5VhUnNL+Ohftrber7KEkiU/fxi9vjpnOZdEhC0YqOkhzcOl2RWq4okfxo9TXMdJ7+laEYH8
X-Gm-Gg: AZFdTZf51UQ+h/dm277S52Zs3c2vfQ3/iWGTxPrHQwQn4GmyzhzXpOG4jrE6GoVNlex
	yoJJXUe78U/rdVeaYcky4wDkEB2boH0PSas9rV6IGUsnrsmZOUWvN6XPkAu6JunIFlk3bsz6EAR
	AdKCx+2MdhbgSVA5PCKL8qAEzBVaHaUTJdBnbNaYc1m7/BvRYqdPLTMgAnv2aGecNZu/VNGR40A
	6bG1C7OlGfsTBViWM7Je40MJ8wouAhRaO+cKc2+jlIeTWrG8/E8d2ges7c3MFATX99vbAgM9by5
	O95Q6o+ONCUh7zY16MxinWegvZ7RiKrBL6HVybjmzmNhnUtu+r29rtVCQWOaKP45M1+if/6oYtS
	XMUm+SBF3NXQECZZUkwhwtM/rPuYJdJ1+tJh9lTU+xK7DhTo+O7GFWb40T+zcm9gDsYe26lr2X4
	nimqeoMKJs+AwGZGvM57aGUYM=
X-Received: by 2002:a17:90b:1806:b0:3ae:8106:6074 with SMTP id 98e67ed59e1d1-3b931359be4mr822705a91.16.1797303202964;
        Mon, 14 Dec 2026 18:53:22 -0800 (PST)
X-Received: by 2002:a17:90b:1806:b0:3ae:8106:6074 with SMTP id 98e67ed59e1d1-3b931359be4mr822689a91.16.1797303202393;
        Mon, 14 Dec 2026 18:53:22 -0800 (PST)
Received: from [10.133.33.69] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3f2333sm12731853a91.3.2026.12.14.18.53.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 18:53:21 -0800 (PST)
Message-ID: <e9286134-3f07-4928-aaed-23537cd11301@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:53:18 +0800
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
Subject: Re: [PATCH v5 7/7] arm64: dts: qcom: nord: Add MPAM MSC nodes for the
 L2 caches
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261109-mpam-resctrl-dt-knp-support-v5-0-150335a79381@oss.qualcomm.com>
 <20261109-mpam-resctrl-dt-knp-support-v5-7-150335a79381@oss.qualcomm.com>
 <sashiko-outbox-204889@kernel.org>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-204889@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAxMSBTYWx0ZWRfX+B6qXhDrGKts
 ybR3Ku1SKq5uhbk9xvQvZuCFYvVsYrkLd+yEx/NAZrqLRGO+usFSh/DQd/hgSBo5W5PhWc4+EZO
 6GTe4aHdxg1rsdq678HiGPycqYW7rerFigqTZUMbS3u9Awmvm6PHcChw2cNYub3D10d5pWD85oD
 MTa8kVPd0CrWk6LVwHHhXDW2oXsUtGewqYrP0CsGIGteQYHrUSGAmCNBc+m+Ong1/CdUEJB9AQv
 oLUtqHh2cDjRir5Apc/30/5z0fV0XxoID84xCjeZlWU8VJF1fjw8lLqa2EeF3FqWmBMxY+ldeEg
 wanDt63JIHibilNPAth+YyqpLlZWxoutDGbji2k95+QmzqANxaWMktTEDIWks44ADiVJpgPBAp5
 hQp4ESXlyLC8b4kMUxe+JxLpqfFJwTIFHfxRCsPYQ9okAmwLGN2m9FTfNIa/o+qXgI0W4vaYrVB
 +AAwF7bQ22ekdnGVQRQ==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b20aba4 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=RBFpwuCq0pBYVnijJb0A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: Q5Zv4tHQF11hHK5yUIHKJh4D3CatCghg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAxMSBTYWx0ZWRfXynj6gHlrswCE
 Z8Lw6ptwj+tUJxZkuM+7Z6tO2XBdKTujt3gIzDuGt6DirdY4bYSKXRYR/kn3lNSsSeU8kNp5/H0
 b/sD5sz0onznB+WvsKzmvLFMrz1VkVI=
X-Proofpoint-GUID: Q5Zv4tHQF11hHK5yUIHKJh4D3CatCghg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150011



On 11/9/2026 7:43 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] arm64: dts: qcom: nord: undocumented qcom,nord-l2-cache
>    compatible string
> --
> 

The v6 adds a dedicated Devicetree binding for "qcom,nord-l2-cache" 
before the Nord DTS patch. The binding documents the MMIO window and 
address translation and references the generic Arm MPAM MSC binding for 
the msc@0 child node.

The v6 DTS patch also moves reg and ranges immediately after compatible
in all three L2 cache nodes.

Thanks,
Yin


> commit 945c2648afac411c203b55a624505e915359df08
> Author: Yin Li <yin.li@oss.qualcomm.com>
> 
> arm64: dts: qcom: nord: Add MPAM MSC nodes for the L2 caches
> 
> This commit moves the L2 cache nodes out of the CPU nodes to the root node
> and adds child MPAM MSC device nodes under each L2 cache.
> 
>> diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
>> index fdbe290350ddd..285c6a3e5cb7d 100644
>> --- a/arch/arm64/boot/dts/qcom/nord.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/nord.dtsi
> 
> [ ... ]
> 
>> @@ -907,6 +889,60 @@ dump_mem: mem-dump-region {
>>   		};
>>   	};
>>   
>> +	l2_0: cache@19870000 {
>> +		compatible = "qcom,nord-l2-cache", "cache";
>> +		cache-level = <2>;
>> +		cache-unified;
>> +		cache-size = <0xc00000>;
>> +		reg = <0x0 0x19870000 0x0 0x2000>;
>> +		ranges = <0x0 0x0 0x19870000 0x2000>;
>> +
>> +		#address-cells = <1>;
>> +		#size-cells = <1>;
>> +
>> +		msc@0 {
>> +			compatible = "arm,mpam-msc";
>> +			reg = <0x0 0x2000>;
>> +			arm,not-ready-us = <1>;
>> +		};
>> +	};
>> +
>> +	l2_10000: cache@1a870000 {
>> +		compatible = "qcom,nord-l2-cache", "cache";
>> +		cache-level = <2>;
>> +		cache-unified;
>> +		cache-size = <0xc00000>;
>> +		reg = <0x0 0x1a870000 0x0 0x2000>;
>> +		ranges = <0x0 0x0 0x1a870000 0x2000>;
>> +
>> +		#address-cells = <1>;
>> +		#size-cells = <1>;
>> +
>> +		msc@0 {
>> +			compatible = "arm,mpam-msc";
>> +			reg = <0x0 0x2000>;
>> +			arm,not-ready-us = <1>;
>> +		};
>> +	};
>> +
>> +	l2_20000: cache@1b870000 {
>> +		compatible = "qcom,nord-l2-cache", "cache";
>> +		cache-level = <2>;
>> +		cache-unified;
>> +		cache-size = <0xc00000>;
>> +		reg = <0x0 0x1b870000 0x0 0x2000>;
>> +		ranges = <0x0 0x0 0x1b870000 0x2000>;
>> +
>> +		#address-cells = <1>;
>> +		#size-cells = <1>;
>> +
>> +		msc@0 {
>> +			compatible = "arm,mpam-msc";
>> +			reg = <0x0 0x2000>;
>> +			arm,not-ready-us = <1>;
>> +		};
>> +	};
> 
> [Severity: Low]
> Is a Devicetree binding schema missing for "qcom,nord-l2-cache"?
> 
> "qcom,nord-l2-cache" is not documented under
> Documentation/devicetree/bindings/, and the generic schemas/cache.yaml in
> dtschema only matches const "cache" with additionalProperties: false, which
> rejects reg, ranges, #address-cells, #size-cells, and the child msc@0 node.
> As a result, both checkpatch.pl and make dtbs_check fail validation on the
> l2_0, l2_10000, and l2_20000 nodes.
> 
> Also, per Documentation/devicetree/bindings/dts-coding-style.rst, reg and
> ranges should be placed immediately after compatible, before cache-level,
> cache-unified, and cache-size.
> 

-- 
Thx and BRs,
Yin

