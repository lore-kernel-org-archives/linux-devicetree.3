Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797106846;
	b=2z9GNCW1rFj4Zr369GP9hmp6HOZtVOR2Y1rFsJ7jyyJW+UTQmS6UTfstYm3GlxHOJ31p
	 drJPXgO/hFgsTNMmow+W4D820Yw6E4GPXaxbzYD3sWRwQoL35fIf8joKOb9KD947U9+ng
	 UxCoebq3YNaTrnFpKi/bxg6kK8vmgWaEA8SOW6M+vJlU5SWU9dPtM44KEFBOu0wJU4yy6
	 i71edWfWyG5XsLMcATl+TB2jqHxfh6gy7SsmA1LSI3IDYKY97ZRyvQgEcy7Rk0/y5ZLNu
	 Y4Ba7sKayYGRyhw1xBzsFrCu7XZMOcL6DjdMIDHgfQkFcMrSNkZ4FoI9p850fNnyRwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797106846;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=q/lrgmHtV5EjMfxb9GDsFHgJdrLQhewXriEL+rMAqIE=;
	b=GiE0OjKkYTUFo3rFHZUOYU6utwJzSdSzKdpIh1VvREvkUlCwJ+Hniwj1JgnqprL0l57N
	 y+66Nud8vWKrGM76kIZNY+xekWn8sEV+6r/MMZXLqLtMmRjCGuZlAggKlf2pyZ0y+TZ10
	 I0Kn9dhsSEgptiZCAhVjSm3YrQtSu3Byn0ONggKm4eGI4P4PW8eEw1fE4z22fI8Ads3z8
	 oeQDZX/SO9w7OeTfgxRwJ9m4JhtbFl+oA0hpE3LTafTwyk0LfTUw4RgwQTsq8cNW0QVou
	 G6z4o6mduux/9fVcG6fgsyUX/YMly45LypH+apFAY928kQfkcjwpaFv8YPGKyJW2poQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F0PxbdJc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BQOYh6Sw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA4B606A31D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 20:20:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACA4B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F0PxbdJc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BQOYh6Sw
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaeqK1647404
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 20:20:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	q/lrgmHtV5EjMfxb9GDsFHgJdrLQhewXriEL+rMAqIE=; b=F0PxbdJc7Fad/cMw
	zYV7Pr8wrwG9OdLtwzE6GJoL0p+/DNNiU8XVZlrg0veo7pKfsztRd7eyiE9OKX0A
	BAOQMJ7OiNFKh+s0pRTQQ2HNuL4LehDkxkvhz/YIT1R/3uYAg06gGcMa3nCW9jKu
	szAd574Zezva8fUH61lpb+PxUZKH0kH/iQZBbDMXpcD8b4G1NpDljMY89+Gc/fPJ
	mYQSEoNGY1CD5ErPVUah5Yi8kdbyQfy9g/0t60lnM7HZ0O40IY9B7rAHSmQMju4+
	AqPx/hHfh7av8VC11waTUZa6JybppCuAt+wTW1P3luyYkvG0sKHCkaMCodbb5iUo
	uz7AIA==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyk61cmq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 20:20:44 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-139b62317d0so5107245c88.0
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 12:20:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797106843; x=1797711643; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q/lrgmHtV5EjMfxb9GDsFHgJdrLQhewXriEL+rMAqIE=;
        b=BQOYh6SwbxUqIkBRZNRrsbjXP4ARcCr4N/3D1dTuzu8+m1f0FCb3g9XlaONBHiGxA2
         K4IZ1nDCw6L/t8sFMitumILNBaUQhYMpc/p4juVb3BLvlcF7bva7UEIO23znD/fS9uGG
         RePo4G7f8FeMyOKiWwjDx9bQ1LlRTcOOc2M7VCz/rDLvSCqdORNvDAqlO+pzVaj/ZHaZ
         ubPb3LuBHEQ5H6yw2ZELymz6SmQcV1Zk4H7HDL1Cor3CAeTUPo3iYADIfCUJ3u75Hdtl
         NhUPC0CMPEjk55w1H/JY6RGNJxjlYwaHVkpL1Yb1QdURvcgd9QGF+a8JMuaEGUqAw9+a
         PAVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797106843; x=1797711643;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q/lrgmHtV5EjMfxb9GDsFHgJdrLQhewXriEL+rMAqIE=;
        b=Q5N+ozasLo1xPzZFHSsaBIjExSBUhg08ZbEd2Tr8w2NPJEc3LkW8ysOh1zhXHpTl4P
         qNs4KgH9X4y2Xca2kQY5Q3aPpKaD7KVHytJTDr8MEVosKCBn4AqUtAcOguj4htdjzSFU
         mJg4BbJf5DYzC2LDswAIInOimTINLprBuqOn/iiYmOTR/eJQnKQ3KuBKgJA01d3w7jEt
         NwPy2/JHXfmcJEXnj0bFE8HDQwq88uwV/VEPGxJ2e8Z4oQNnceKlO56IiXVvCnOXwgco
         fAgj09NBxG4ORpotW0NcitOTY/wk9x0RVj8e6+UeuuNFmRbwAyhFyY0wUqwLG4LpELlm
         43yw==
X-Gm-Message-State: AB4q+uHJNzIl9C5DxsZ5JPCVDVeGduc7Gyb63f+zeNQN7WLyWGR2gZK6
	fQnUNfKDrwpDPh+QM2jcmGhdYHgkjQ/E0AYEuq0PID6+Wog9u5AGoGDQVbjpmEVE5J4G8wU8VfH
	fA9eGOdDS1UxzRZag7zVMfuTq7xm0492v3RKKtw7WK+Kd/AxPOU2XFm5d7hJQirSFQwfDnyW9
X-Gm-Gg: AZFdTZeCXO8acbB12vGgVXGkWm5eS0qNBcyU8syWZ6C0iVS3EyuintlnCTdZ5ZBKT2G
	+Meyp1jMfXPSQaLXhOKlTlbTCd1nr8jUXFAtIcXBwa9V6n+MpIUpuUV15pUZSsEx6RjjotGN59x
	pt6CDUMhqoBgt86QexCDbwZGh7brK0bzO1GLm7QjXTDlfC3xnMVCqcyGaaohOvpKMF5HlZy/lVa
	Bid8OJr9AVWCNsEn10UbWU6MIl40vQ6AlICJouIQOo5508mUJg2RO3CYDAQG4ElROd0U7aXsRjm
	Ux8lYD3zFmGcVH9mNlG+u9MeK1ouEdWvY7SQouJqhMl8H9+ofoK3xXgAvwPDnJorNNDoWVGkdMm
	Q9rWtp+eoG3ECgzpSwJbV8kGnhyiH4tGKMugT+VWASNG2OD/VF2/vx0OVb5Y+ULR+/MOVGku2z5
	QLzKCjdjs=
X-Received: by 2002:a05:7300:7f9f:b0:386:bc42:b5bd with SMTP id 5a478bee46e88-389fc953100mr1882409eec.25.1797106843153;
        Sat, 12 Dec 2026 12:20:43 -0800 (PST)
X-Received: by 2002:a05:7300:7f9f:b0:386:bc42:b5bd with SMTP id 5a478bee46e88-389fc953100mr1882390eec.25.1797106842490;
        Sat, 12 Dec 2026 12:20:42 -0800 (PST)
Received: from [192.168.2.4] ([183.83.173.126])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dc8e5sm10056543eec.21.2026.12.12.12.20.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 12:20:42 -0800 (PST)
Message-ID: <555093f9-f3d7-4553-83c6-c01e7e5a8364@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 01:50:38 +0530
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
Subject: Re: [PATCH v5 3/3] arm64: dts: qcom: glymur: Add SPEL node
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
 <20261211-qcom_spel_driver_upstream-v5-3-0224cd457550@oss.qualcomm.com>
 <sashiko-outbox-263678@kernel.org>
Content-Language: en-US
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-263678@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA4MSBTYWx0ZWRfXz6+4hZi0njnd
 FeGRDvwmzGyCCpgJyv/Jr1b0KbC5LfOt4vY50j56AQj7BvESMg6cR4UKjmBYa/WNxrZtNeTfoyW
 cuun2yDXx+Kgk5vRZg3XcHactUr2MN9ItD4eWwI7wbialzznQFAH50bLIW/Ru/DkY0PINV02YCy
 mJXVF/Xrg8H9qtUWG3M8eFAJ/xM9TatVkYhp6aUX6sBZcCSvskzvPXt6z4RsYsmq2/oemqUQGPA
 uhB3Cx95nfBxSxxoRsJW9sN6j3kvkiMoRPLuXQrbl1R5nzUXdjQRwUQVE2PHpsTuO+knPD/rDuG
 t18kM5vXNvqcmG5XFRvvCEOuisBe13rjDArXMRwWF2hWhdzQn/OoElhQM/UnT7NZUGUZBohzYob
 GAYBEazK9nj0MdtrQn0v7If4QX3lOVO7jb/7EJK9UAQ8Y2y9SrRwRuvVHeL7/GEWyMxO6pnWUuW
 0P87zf7YRHBT234z4SQ==
X-Proofpoint-GUID: wkz0qy2akdCYvMYSTAgxppbI7tfN5jqE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA4MSBTYWx0ZWRfX+zLzl1mRpRAZ
 FochmYPONC2+pgtUPtQBni9GQZ1qYoGiEJhoHtqeaEBzs8AkWZNg5/Vaf/9qgywbUvwJRpzIpLZ
 kyfmGRcign7bOZVA0l7yFn2ZhzlRpac=
X-Proofpoint-ORIG-GUID: wkz0qy2akdCYvMYSTAgxppbI7tfN5jqE
X-Authority-Analysis: v=2.4 cv=A+P5rKWG c=1 sm=1 tr=0 ts=6b1dac9c cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=Vr6TMahvwDGgwkmHNE6+8w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=fc3ZnfuqTHBSU3Fe1gkA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 adultscore=0 phishscore=0 spamscore=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120081

Hi,

On 12/11/2026 7:57 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] arm64: dts: qcom: Mahua and Kalambo inherit Glymur 3-cluster
>    SPEL node
> --
> 
> commit 8dd95c1322ba2ad26ae5324fb4c2c608447a4176
> Author: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
> 
> arm64: dts: qcom: glymur: Add SPEL node
> 
> This commit adds the power-limits@ef3b000 device tree node for Qualcomm
> SoC Power and Electrical Limits (SPEL) to glymur.dtsi so the qcom_spel
> driver can bind to it.
> 
>> diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
>> index 9cb7506656fba..a4dfa01e55f0f 100644
>> --- a/arch/arm64/boot/dts/qcom/glymur.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
>> @@ -6302,6 +6302,16 @@ spmi_bus2: spmi@c448000 {
>>   			};
>>   		};
>>   
>> +		power-limits@ef3b000 {
>> +			compatible = "qcom,glymur-spel";
>> +			reg = <0x0 0x0ef3b000 0x0 0x1000>,
>> +			      <0x0 0x0ef3d000 0x0 0x1000>,
>> +			      <0x0 0x0ef3e000 0x0 0x1000>;
>> +			reg-names = "config",
>> +				    "constraints",
>> +				    "nodes";
>> +		};
> 
> [Severity: Medium]
> Does adding this enabled qcom,glymur-spel node expose nonexistent CPU
> cluster powercap zones on Mahua and Kalambo?
> 
> mahua.dtsi includes glymur.dtsi via glymur-cob.dtsi and removes CPU
> cluster 2, while kalambo.dtsi includes mahua.dtsi, removes CPU cluster 0,
> and remaps cpu6-cpu11 to cluster0.  Neither deletes, disables, or
> overrides power-limits@ef3b000.
> 
> In drivers/powercap/qcom/spel.c, spel_probe() binds qcom,glymur-spel and
> unconditionally registers cl0, cl1, and cl2 from
> glymur_spel_hierarchy_nodes[].  On Mahua and Kalambo this exposes zones
> for absent clusters and risks invalid MMIO accesses if SPEL differs.

The SPEL registers are outside cpu subsystem and all SPEL regbases are 
available on both Mahua and kalambo targets. For those targets, SPEL 
will report zero energy counter for removed cluster powercap domains.

Thanks,
Manaf

> 
> Adding a label to this node and disabling or deleting it in mahua.dtsi
> (which also covers kalambo.dtsi) until SoC-specific compatibles and
> hierarchies are defined would prevent this.
> 

