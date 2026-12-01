Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090491;
	b=AeGdoER5KEV7QnjE2wOV/fEMdXXw3n9g4bo+heVR2LGOFkHVbYPp2//ZtqC8o00ueGge
	 wAQNdTVk/izY3RezXXc6rGTQ8iabaBfLrxO6b+cWlp0ne9C6qcxOVHmS4TgEFiJXSmgiV
	 xm2lQnzLAvvYMf7l0TOzFsDxgMWXwNezxnkX14z7CkkzwfDfSKWMcFWG73U8HD8Ni0y2z
	 9eK+Zc9pHWl5x7UYvGNAECGBZl00+83MMshooE+9OQPo4cRJZuhIITQJWLfOfO9EwmHxG
	 /0PisRzlEKGgPWsgNaSKHrYLU/W51Ln2qWb/RxKtyAMPQN30rMmTNGd+amXmL/f/YUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090491;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yqQXcWFF1G8bQWft9eTlu0xVZykPebXmxbAfAG3rAX0=;
	b=eyYlNgGVZ5pecsRDyeKsFkiPh84YgXGMnpOoEV8/S/R8E0OiibhSStIuYVNVLn30K0hP
	 of5tPV1b3lZyp2OMLayk9otKirLKQqix/FoVXqHNhCuu0NgknoKGm8fCNVVP0M7KhXFmK
	 2mGjUYwJCH/eTfm2e7w/wQihwi1WnbfmJ1FTfKegRFqM7u6tpVjLaPUqs4oCBM852Pry8
	 R68wdMxbn4mBa5Mi7SUQF0IweIEt85z8GtXhe8AqomALsx+n5l67oiBQjSJ/Vj7+7FovC
	 +ogvnDnoJva6bUqjUwVhRfol+6ajzWpP4LSjYmtOYJ0Gnu9DtHr9kGuuD8TK6m5W2iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dwfNe5vL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cuHphMUd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 389E9606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 02:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 389E9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dwfNe5vL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cuHphMUd
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B10WNZA2345677
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 02:01:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yqQXcWFF1G8bQWft9eTlu0xVZykPebXmxbAfAG3rAX0=; b=dwfNe5vLNPJ7sNbX
	rwt2FA/5vT0SaCqmxSjd0s98MnQXhjlfdfD8f3ULjU1jHTkYwPxRGZtEcNuP0lUD
	Ob8zc2j5ryH78hOHl5TGRMus1xESw/uCKq1zvIAWakKTRDtAf90x3aqmSJWWIjGR
	og1upm0b32R9XHtZnyrbwV5IoctoLr5btKXhKclgd2qcxBLFSelIxcn9wKeEz05p
	BoZ8kImbNchEqDz5blXWj3P7wUurtUg5QtakQN7naUARQw6wgyYM0TBnBYMUvk89
	P7TRRsZh5uVm1E2Fx+PGecGXdFVvfcvzYXKlIM3oaTzyj4XIlSi87J9+rj70DayI
	vm3bfg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cd3j36j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 02:01:29 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0381f07a0so113928365ad.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 18:01:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796090488; x=1796695288; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yqQXcWFF1G8bQWft9eTlu0xVZykPebXmxbAfAG3rAX0=;
        b=cuHphMUd5TFuxkAcCD7Wb0FIobSex5EheX+9d3iqV0pNrBYzzk97WFFina6wdrZ3NJ
         xKdms/wsYjYKmJbDfhZOLqNhISg5PU3TFt5qpxL/RCReMPWLB5xiNnjq+AqVl4BhNt1b
         m65AbHx7MwJ1HE+0LOaUl9dr3IY6XvNVDcVIEJ80h76nSlQ/jk3ATLAMvVhOjhiWcOz/
         GhmXDiQrecPkrDQoF1jXz++2YPy814nm5VVb8UtspqZWjEimibjDP7xwhJ8t0UGrB3Pj
         v8ahvRfOgy0dtNEXEpzk7IgeJmh33oWqeKoSH0B7vznU+w+sKu8A5nv4a8X7KS+inRd9
         Zf+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090488; x=1796695288;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yqQXcWFF1G8bQWft9eTlu0xVZykPebXmxbAfAG3rAX0=;
        b=EpqOFEX1rLbjeFKIPSE6CvNy0nymfZeYif3OFFLcQFS3ccKx0qA3y4mJUmxpbg+6GB
         5QQcYlL+lPgzC5mv1GsacomDKU0NiV3OPqFs2/j8X/KboxnUHdOi0F2OdOUyB59xCHqB
         w+9g8iQJ1UKqRabY1OwVrWrhfd7eqjEOJ0XKUagD91MLvoX5xv88LJZX0//9zxEK6pJA
         L1pxjFNbL/Lc3xKWqAiknvAXl/kS73UHKLRwwyrdzBiNQYIIPGEJIILym8wwknx+fera
         8LnkRJ8+z2rV7/xc8aJw8TPqEmVe78G9fSvvDMrA4DO/iadTIvH5eDQZOxRvJ7HJ8abX
         gxSw==
X-Forwarded-Encrypted: i=1; AL+hErGYVbwDLg8C97qiO90UT7HEOwwmRd6UdPI9XeZXf+6i/La0hSEPn81AsPOEnQXIm1msQ7LM+X5H4Ex6@vger.kernel.org
X-Gm-Message-State: APuU4Z8ePEqWPlAQdeY+FsMU9pgGhRv/7AbR11Cdlv5/c+6Di/qb6ysy
	3iIqgumo8eal+k4EGBN5JufWTxUvhDmbbjtB2EAV2a3wD4qGxugfgNs8xKEb1pUPTR856OkecCs
	LnSvAvYRpKV8qikyaMGNilGPRXJkeky0BF5kffF1TJsS83JoV0ncSDardiDLR+yBT
X-Gm-Gg: AZFdTZdt0iNMhnYLLZiBgqo1XLhyukXn6yomzxhGCp/6bjd2yRC6hFKs4aD7B4UB9x8
	9dGGASxpjDAuuX2MMW5iiIFvd+7BudZqLV4OZc0jtZH4EMMda2IS6mNVfwrLiz62IARGzvjKMnO
	gWzoj4nKDVKb02kbyjtV+7A7MWzbgeOSBzGkUkIzMVrT1dA/IG2eI5Zd771p/7qfkgx6hDaCFuD
	RRyWKfccp4dlW2zZsi/vM5F5zXFhfyO0yRZUZtHHhcfoKV1RFulDTQT4sSASGFwXgMSIbHkUw1n
	Qiwd6lnWWa4QL3i7ERahTLY1wlhWuKb++ndAxp7l845FEtnCR/dQoT11eMGd4t14laplXDw6VK0
	JclCp4AvYKvnznHq5oGOnwZ898BK2gYoBsjLgmlw3fQWGMWs3GM/nTTq1rNGC4RnmxvqcuzhjXr
	ObGQiGygt+UH9Ud5fbRRi9z1d/2+5rYvDxoGZQkXXe
X-Received: by 2002:a17:902:ec8b:b0:2ed:662:e485 with SMTP id d9443c01a7336-2f03efa420fmr246681205ad.2.1796090487822;
        Mon, 30 Nov 2026 18:01:27 -0800 (PST)
X-Received: by 2002:a17:902:ec8b:b0:2ed:662:e485 with SMTP id d9443c01a7336-2f03efa420fmr246680875ad.2.1796090487293;
        Mon, 30 Nov 2026 18:01:27 -0800 (PST)
Received: from [10.133.33.221] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f162738c93sm2971705ad.43.2026.11.30.18.01.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 18:01:26 -0800 (PST)
Message-ID: <4eeb2334-7dc3-4f1c-a328-6fdf610db833@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 10:01:23 +0800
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: maili-mtp: Add WCN7850 Bluetooth
 support
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261125-wlan-bt-v2-0-3ee862fec57a@oss.qualcomm.com>
 <20261125-wlan-bt-v2-2-3ee862fec57a@oss.qualcomm.com>
 <832af89a-f40f-47c0-9d6f-897c311dcec8@oss.qualcomm.com>
Content-Language: en-US
From: Yijie Yang <yijie.yang@oss.qualcomm.com>
In-Reply-To: <832af89a-f40f-47c0-9d6f-897c311dcec8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: kgWoMfGe1S13M4PKWR-6aIKPUy4JWCiB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwNyBTYWx0ZWRfXyULIY2D5ynoz
 qxIG0taLgjRs9TrQxQObDxrX3MsZAN5qeiYlOzFyNxs5JXyIbNHfILg52LYYvcSO+XL/1iLNhio
 BDk9gzZ8t3P/uk4+Vci8IL8tXBS4+78ltu99AsB2Z9eWfHyY0QKGPwW90T08eeoNJNh1Q9PjEig
 bm/kaXsUfyuQy4n0QqKFFqpNQfTprv7yUSb2GRef4Q4vxDQyjoo/+uBUxdSG2snOBStjUOVqrZQ
 RZFB9zHGut5KHvVLr+zTELUj0XAO6DsbsxiyZNcfWSbWULHdWdQhrJbllUrJ1ac4qAPJhubfoQc
 R/tIXRl1/zwcjDdTiOycsajWuQ1zxy5mMas+zKKrQQjYGrEvm57WzRymzVCBi9aqwR0gBAUd50d
 pC5Ozq6w/JERU2oLqazlbhO0qmpQHz27zR+unRV8uWbTHsLnVQBTWYqKz7svl8buNOyCxkQppSX
 Kno/cmfHtN99OH6yIQg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwNyBTYWx0ZWRfX+LvaHTM58fBx
 bwM4obqk7efR8jJcERtkkpQVRD5RQbRSPUreOqPL/G0VgZIfNkGaQPjMI22vyYSLY8NY5BBBKxB
 lC6TxPwv/a56nXcFBAhJdKE4jtJ840E=
X-Proofpoint-GUID: kgWoMfGe1S13M4PKWR-6aIKPUy4JWCiB
X-Authority-Analysis: v=2.4 cv=HIhWhYtv c=1 sm=1 tr=0 ts=6b0e2a79 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=T9Id0NIx6Rhbv97eKnEA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010007



On 11/30/2026 8:33 PM, Konrad Dybcio wrote:
> On 11/25/26 11:02 AM, Yijie Yang wrote:
>> Enable WCN785x Bluetooth on Maili MTP board.
>>
>> Signed-off-by: Yijie Yang <yijie.yang@oss.qualcomm.com>
>> ---
>>   arch/arm64/boot/dts/qcom/maili-mtp.dts | 35 +++++++++++++++++++++++++++++++++-
>>   1 file changed, 34 insertions(+), 1 deletion(-)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/maili-mtp.dts b/arch/arm64/boot/dts/qcom/maili-mtp.dts
>> index 09d5ba419015..3beb1c7e9d50 100644
>> --- a/arch/arm64/boot/dts/qcom/maili-mtp.dts
>> +++ b/arch/arm64/boot/dts/qcom/maili-mtp.dts
>> @@ -146,9 +146,10 @@ sdcard_vdd_3p0: sdcard-vdd-3p0 {
>>   	wcn7850-pmu {
>>   		compatible = "qcom,wcn7850-pmu";
>>   
>> -		pinctrl-0 = <&wlan_en>, <&sw_ctrl_default>;
>> +		pinctrl-0 = <&bt_default>, <&wlan_en>, <&sw_ctrl_default>;
>>   		pinctrl-names = "default";
>>   
>> +		bt-enable-gpios = <&pmh0104_c_e0_gpios 6 GPIO_ACTIVE_HIGH>;
>>   		wlan-enable-gpios = <&pmh0104_c_e0_gpios 7 GPIO_ACTIVE_HIGH>;
>>   
>>   		vdd-supply = <&vreg_s1j_0p8>;
>> @@ -178,6 +179,10 @@ vreg_pmu_wlmx_0p85: ldo3 {
>>   				regulator-name = "vreg_pmu_wlmx_0p85";
>>   			};
>>   
>> +			vreg_pmu_btcmx_0p85: ldo4 {
>> +				regulator-name = "vreg_pmu_btcmx_0p85";
>> +			};
>> +
>>   			vreg_pmu_rfa_0p8: ldo5 {
>>   				regulator-name = "vreg_pmu_rfa_0p8";
>>   			};
>> @@ -872,6 +877,16 @@ led-1 {
>>   };
>>   
>>   &pmh0104_c_e0_gpios {
>> +	bt_default: bt-default-state {
>> +		pins = "gpio6";
>> +		function = "normal";
>> +		input-disable;
>> +		output-enable;
>> +		output-low;
> 
> likewise
Sure.

> 
> Konrad

-- 
Best Regards,
Yijie

