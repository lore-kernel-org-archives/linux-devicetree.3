Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796002769;
	b=xMbtj9AOAy3yS/h6sQMZMmkTsutI90UG0UUZm88VKoCQSbWTSLs+f6KHwLrSeJprQhFb
	 c3Snie6KiHYebEejKVwRrqmki+JxZHiqPTAPSd4JiHdM3BluhaLrt0wNsb6RxRRLhhqwC
	 2AycND2DqCmo8BOBZD/GS3US+cViYPiyPywtt9P4p9k/TqY46MajndCzOfBSN65s/Nbxw
	 KK01c4yNYbLROJSRG0cnzf/U05BBmIhQ/82oGJoIhKMwuOx2fPsnqFRbaO+Uj29zIRlvm
	 CbEdo+GgojnUBKDTeaTdkl8QIi0vkD0MIqVjcqppd+OImglta0UJEk8J/w9U9i3YeiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796002769;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HkmLIri5f/H6Wj58+jlknSn8KHgbWtadSjr/GjiEVRE=;
	b=VvSkT4Ht0Fn67LrQ7k5xrFm5ljK1paao2aM4U1Xey48ilAGsZtzwSepC9WI7mlAB6Syk
	 NwmjG/6IQiK8VVWD5OmbMcer0ekOw+KT7u8oOZd+Y6pJFXTgGaS3sZYszIP36J/N+KNRb
	 KGhB1nFaAdJuHo71xKsWrp5gKMLxFoYiCV00H2BbWNK8zIwjNAt50W320faAoO4i87ctY
	 3bi2g2c5SMtkkV8OSmydcCNvEmgfV3C7HNVOvwv2DeRoQkkyE8g2aJZ/Uh30tD6RNhTz2
	 hkudqXyN9fgI5/sTxNnZ9U5rcAPYcRcx6G7dLQaXMsOuZR40gTbvChVyl5Tax6E5H+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dl+mM5HJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WajWBwG5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17315606A327
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17315606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dl+mM5HJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WajWBwG5
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU0lD073421995
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:39:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HkmLIri5f/H6Wj58+jlknSn8KHgbWtadSjr/GjiEVRE=; b=Dl+mM5HJT9Ut3MXb
	GD09EHEatgZ3ikqA2+P9l2H/Si0NIvRoUxoFj5SO9qMjaxCaCs2AQWhzYJNH3v27
	ohT5aLiDytU8M2flSqhaweTQaT8hCz29QA7tEXTsmQAPxtaQ5wXz9ktCJofOhjbw
	1XuMx3Edy7Nkg7CnfvmUGPVSG2dUBCIZZcsi2Gwz1G7OUw1uJAqc6VAntkkjwH7V
	aQvfVXw6mz3qjpLjCCvYJ3IPAz4Q3Xma3fjcwz+Rk/BOPpz4tiU3//gSMrnfZy7v
	WrPyolLgijRlpTb97kT8nNFcXylCnS3AkQtlwqheIVk7yCw2b0O2mwvpx5JoTXMI
	rLFzzQ==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7manvhc1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:39:27 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd60e4e8bc3so6631027a12.1
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 17:39:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796002767; x=1796607567; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HkmLIri5f/H6Wj58+jlknSn8KHgbWtadSjr/GjiEVRE=;
        b=WajWBwG5xDG89ne1QXtP6JiEXpbl5VlBV5LmVEvP26ctaXWUHEKyycFAoFs2PjeWya
         R5j0+FbTzxBTju6yJYYFzNO8K75/F+ndDJCF3tD+s2Ol15tdT7C/m2jORSJVwLRuNxpM
         Km/UDkofiEW2FN2fHtc1UNh18v1pgi1SzxzquS+PVQe+1sy8M0U36cVrX6RbNSvkSlho
         dg/LhAHCCr/Fvbp4I24zqypPa+bjsVoPYGbTnoKPPPW9QEhctqMWIb3Th6drJsvO5WQv
         aZzXNiP5aAOcej7LtIv/qc+FBBZjUhMwSu+L/LGFcqYoLA3x+3mpWssfPo6fhyrmVMyI
         ZU0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796002767; x=1796607567;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HkmLIri5f/H6Wj58+jlknSn8KHgbWtadSjr/GjiEVRE=;
        b=iM1evWU2kZoa+CaLFfl22ZQtEdOkeJhcQy3D9+MjuOVrJflYI7aPZFMzZuQu+/fS7c
         mkA337XiHyD2emJBXRb09hxM9IVOuCIkSVcEA6ehpaUWB+I9V4KLIfZ54dOTrgHXgiYj
         uoRVZctdm5EqA92HFQrWJvEB9phEzX7BXMof2PnPijHronLJLVfFC4GEM+8erhfwLEod
         w8Yc+DNrOJ1YwfEG//hgjZzX6NBcicOMHgOKFraj6BH1uHv5gDgkpO0/SPRiBwBY7ya7
         d5yKnuv+qJWRE02ia28AYSBj97GZjBQnP9/9w8okXmDrl0Gn+D1FYRdYCtC71uCgvWu6
         5/iw==
X-Forwarded-Encrypted: i=1; AL+hErHiU0X9GL87g43w++ggFxQ2Er3IBFiFumhzBmJuaQAjjA2iPVyWko0uXYuQSxoQ79J+/0PhM3u9th91@vger.kernel.org
X-Gm-Message-State: APuU4Z9As5POQKJnGfE4NSIA3wF69qaXHhfmWMcf3Eg/jqaS+VMQWZc4
	eDFuVpQVy3QswTCTM0YMqFbSUnklI0M3JERDoadnnDmnGtdWi6F2P7KHZgT0qIkXkXISE55wtOl
	jViNlWMqN3aCAlxaBt6aVEBTCXAyeNnt5EhS6T3xpQPCffZyFECefZkvHg19IYuti
X-Gm-Gg: AZFdTZd6GYzCuyG5ZOsNfHHbYX5M/dCwLd34mRmbg+QiImjXgGfEbYwm/kGKyJXxz3U
	kWzyYrpatsbJkQtJ5jUdpNEoMJBUeWIUt2ZlHWiyWjCktiFzKe6uRQViKhWjisHS6zJloxWg/jx
	PnwXqTSi0bf/nC/xrrBfORdbCQWJKqcYYouDNutW8mVTNVVdwougs2AsLL6/oMmWD4wNNvzGjfL
	W4H8Fa0ZHsvbs5Dfg7c6FFGNvfZAxTihLSHus05h7pg8nP/pdjU7BOSmovXJ5hn9I0T0ww4i4J6
	oqmJqWBZvfomnVrZSZc5H2FH8GuluYscqIVCJr9S5ESwomT1PoQ2QKTVjWJev7mjUU6EoRQsgLO
	t82ZZzKG9imPSQWwvfdpjPIQZEQ+FYTxcDSWks8InQY69Y46m1PKu/LVQ1Z55MROFGSKBRUumcm
	b09C6YgXUmtsWCCw+iPdERHS73daBf2lVDqNpQqhE=
X-Received: by 2002:a05:6a20:7d9b:b0:3eb:ad13:50fa with SMTP id adf61e73a8af0-4014bc4711emr3488614637.30.1796002766896;
        Sun, 29 Nov 2026 17:39:26 -0800 (PST)
X-Received: by 2002:a05:6a20:7d9b:b0:3eb:ad13:50fa with SMTP id adf61e73a8af0-4014bc4711emr3488594637.30.1796002766399;
        Sun, 29 Nov 2026 17:39:26 -0800 (PST)
Received: from [10.133.33.220] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077babfsm16931007b3a.5.2026.11.29.17.39.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 17:39:25 -0800 (PST)
Message-ID: <baac9185-ee1d-4d40-9539-76b1d9e8897a@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:39:14 +0800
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
Subject: Re: [PATCH 0/2] arm64: dts: qcom: sm8750: describe the TNOC AMBA
 periphid
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Rob Herring
 <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261127113158.932414-1-xiaqinghuan@mail.ustc.edu.cn>
 <179578582079.1094405.15142623585619157958@mail.ustc.edu.cn>
Content-Language: en-US
From: Jie Gan <jie.gan@oss.qualcomm.com>
In-Reply-To: <179578582079.1094405.15142623585619157958@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: pfxMWPObZiS_SU8GVZcWkoWLUybrVO-O
X-Proofpoint-GUID: pfxMWPObZiS_SU8GVZcWkoWLUybrVO-O
X-Authority-Analysis: v=2.4 cv=Qc/zLcbv c=1 sm=1 tr=0 ts=6b0cd3cf cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=LjxTpYr74xhinXyhrQwA:9 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAwNiBTYWx0ZWRfXyydpwrtXvfQX
 0gBbQsJXbWQXQwYCPKwVcaLJoUcKzQWRw9fnZXEgPpdzHoeiAS8w136Mn95/SPUf4eRxihQPe8e
 RRnrmrNVBekhCVmkWaoHO+T8UsfAHbL5mrZ3c//U4OfUs89gOCAcmfkgfuJueyEVMd2h218+5l1
 xlkTMrff7s+U3we8YH5YS84JQ0AsQ+UFRhef4ZcP337/DlUb2GpWK/Zeo3vTbr0g499oeN3fX8J
 21v8WA+edc9mX4LBN7iSklylh8C2zobk7kgMDyQpkEsTjpm8sWyIa+TEYKQC08xK9P929DCZjGA
 vLSDSoD6Wxev6A17zSWqdtuhIpqaN8Gg881p71o/hj/Tc7+lSTBHMMHuSkdQA+C3HJNo0eUtwl7
 fIWjjqekk4LafXUaQMtTQTykeuUhlWh7RHVDb31uA50bogypAPmHRZ4w/B2lAPHWyvecmyBd4IR
 UgDM1Cn3nmNrJ2ENmsA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAwNiBTYWx0ZWRfX7XIdqPLnc9xO
 Jbh33C12q8Kz/9p0fN/P6aOzR+JKWEhES5O+VJdtpWOA7FnYnw7FFiRoXw6TzysWAYzMwMMhTro
 7UfIDCxBQuDTPa8jt81zojd6xlnVCJc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 spamscore=0 phishscore=0 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300006

Hi Qianhui,

On 11/27/2026 9:23 PM, Qianhui Xu wrote:
> Hi Jie,
> 
> please drop my series above as a duplicate: your "[PATCH 0/4] Fix the
> TraceNoC probe issue on QCOM platform" (2026-11-18, series 1214623)
> already carries both changes I sent -- [1/4] relaxes the binding the same
> way, and [3/4] adds the very same periphid to sm8750.
> 
> The overlap, for anyone who does not want to diff it by hand:
> 
>    - 2/2 of my series: `tn@109ab000` in arch/arm64/boot/dts/qcom/sm8750.dtsi
>      gains `arm,primecell-periphid = <0x000f0c00>`; your 3/4 touches the
>      same node with the same value.
>    - 1/2 of my series: the `arm,primecell-periphid` allowance in
>      Documentation/devicetree/bindings/arm/coresight-tnoc.yaml; your 1/4
>      does the same.
> 
> Your series is clearly the better vehicle -- it covers kaanapali and
> glymur in the same pass, and it already has Abel's and Konrad's
> Reviewed-by tags.  Nothing in my copies is worth keeping.
> 

You're welcome to fix the issue. Thanks for your work on this.

Please don't hesitate to fix any issues you find in the future.

Thanks,
Jie

> One measurement you may want to fold into v2, or ignore if you already
> have it: on SM8750 hardware (Lenovo Legion Y700 Gen4, TB322FC, kernel
> 7.3.1) that TNOC instance is `tn@109ab000`, and before the property is
> present AMBA reports the device unbound; with
> `arm,primecell-periphid = <0x000f0c00>` the driver binds and all 28
> CoreSight AMBA devices on the board reach bound state (unbound count
> 28 -> 0).  That is a before/after comparison on one board, not a claim
> about your series.
> 
> Sorry for the noise, and thanks for the earlier work.
> 
> Best regards,
> Qianhui Xu
> 
> ---
> AI-assistance disclosure: this reply was drafted with an LLM coding
> assistant and reviewed and edited by me; the measurement quoted above is
> mine and reproducible; the decision to withdraw the series is mine.
> 

