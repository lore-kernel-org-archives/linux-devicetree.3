Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213472;
	b=c/ARQwCacDeomIZp7a+lIVlvhMDK6gt5hCrhdBqIH/TYONVQJ6C1knzPgxpGcKLRIetC
	 S/bHuCjVMoJfOSl4PvubjBiZ+PHNxS4i+eHX1OtjR31KWjyGMSy25ufmoNk1Gxka628eb
	 2EwfwvKyCzyFOwDZhgYdoQrVQEg3CqMgzi8Us3amS7HLYXaK6onzvAQFvjuWTJzsFO0hk
	 s7C3WN/Sk/hD3FH/IDs3vrgo0BAzuI7P5QeAXgfbvs0W190ap1HrXICd8kOXVg/2oc56Q
	 tVtROQcyYx8USx3WMEiEH77rnjv+MublvnLGuXd2qRVVVui9+qBAfHjI3nNvwXNit4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213472;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fWnEzoq8z9vHW39km5q66gENXUEYrL60+6GGHpKMrgA=;
	b=HO9XNnbyZQjKt7ypmECDAC9oDbJEQjYDCu1uCeghiq8FPX/o1/cm3UeoquZf4yv2g/9e
	 tJ7HO3+vLBa/QDuQ2z7Imi6mZ94YzbO0mv2Y4oWZLNPogg8SkpHYbNlQCUL+gPoffDUrK
	 TI51U6hhIlHLx4IdaPIiwVg4G9+LXmcCNQwYcTrMMSh21qCOnMnNVHHqxTD3bV+P2D7D8
	 dXafUWculegzogFGvffLSK38hwm8FAFbYAAcnBfyU8ziOcLeyWQx+H7d+84Spowxufd8W
	 ga9bvBMKtv4SvS2XwnAU/EQ7H52bl6WiYFAu7L+nXnPD1qmaSd7pD6zCO1LBiFVbwmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MbaaOWO7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QvR4mMRr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B04B606A32C
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 12:11:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B04B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MbaaOWO7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QvR4mMRr
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2C9Abc2382959
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 12:11:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fWnEzoq8z9vHW39km5q66gENXUEYrL60+6GGHpKMrgA=; b=MbaaOWO7H8uhJ/mi
	uxsMsYuse1uDt02/RudkyTj+UtPPHq/aP2Sofa2jgVOMZFUOsNQVXSriVLJGw6P4
	iO1N6f1XIAyO43gCuf6hgA67Gb1Z/s64CNPyedeJuk7ZxkXlp9/DJGDjFYXez7bT
	8tnsPFgWjX6IL+vjW5K8a9BdjRvZx2Vs872LSSkZTCfT0mZOlzcGZ3TzhSDXZyZy
	n/wAT3nN+S/fL49lVN1d8SGubp3IVzB2rh2FXP3EmJG+lLr0XorDRkD68GavJ2pt
	pQqrfj4dk7XHeABhpSrWkc8v/ep91lQB86ERAPK6ugPYfUzS1pihohO7MsTAA8jx
	epZSTQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9k8p8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 12:11:09 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-943fffbc5dbso110126985a.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 04:11:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796213469; x=1796818269; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fWnEzoq8z9vHW39km5q66gENXUEYrL60+6GGHpKMrgA=;
        b=QvR4mMRr2zB92JOmhe9xLkEcYqfpPYU9jAMeU2ohOsGrT6N7/MYb6FXIKtE+N32zgV
         F7h8syweChgRKxCtFQfB8DOD4bhYaF4VHQOYvW5Rj61ySodmM3zBjPLXZaBxBlvDAgyG
         BYNiMQPhWtiIGWjZAlxIZitBU6CMfSak6QRenE7PzGdwSfsCJtFE7OdijTbcj0iVY4n1
         T3FR56lr4a6uB0pb7b8qkr/UJFlPfStEs3292J2bI5aya5htfdud/Hf0/LsqhIXh4F9m
         qmSMOzJg7Qcij+57Zn2mn9wrEzOXi6CjzGrTMj0wCOZYxVlcSXtCM+YA9p8zv9NmKYpx
         yTUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796213469; x=1796818269;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fWnEzoq8z9vHW39km5q66gENXUEYrL60+6GGHpKMrgA=;
        b=CYItWCGap51ya2/jdBwwLXo3PEv7pYw3gkNAY438KnoRSSHTjS/zgkCYEVbsG0/gpK
         MfzeOE1ZBbZQnIJfOFSBFDwzG1VoJ06kPhNANd3tUfF/gZOj2n2zy7+ewzML8ULKh98Y
         FBPDhfsXxq3EyUAKuhm2/mhcoM1QdMabtSHj7UdOG9J/+m+SkIkG4dLvT+IZ50LETMNg
         PdrF/yLCwDc0LtnDe2ocIzAvBim4fiEyGlJxZhd09JA9q76giR23JwxEv+dBmJEXbDnT
         3aRyLpTd/VcnwbzViRQm7pqNy8RVGKgmhb5Pb/aK8wHE4w5Plulh+HkKYXRGWEJf1AN0
         RJZg==
X-Forwarded-Encrypted: i=1; AL+hErE731Le3826+VzGkpctyxBITgz4q6xOHKa0SVK1ZWEhhwldg2cecKUl7NST49GtkPFm9APH8ICljNTT@vger.kernel.org
X-Gm-Message-State: APuU4Z/R48bTwL18t01/PcPx3cBvU3HutDvJ4Da4c7artIjtGNGiXAAM
	QaACVRAfI/C3/TBqlJmiiXnEpACy4zGeu+DGnZWnjR47l+w1LYy2tze89cQcSSX0UIcWmj2mTa5
	U7diczxPrsMARK8JGqP+NG3yizrmQrlkYhnu2kfZb0xWLMt/cz+RWw12hUkozzFqY
X-Gm-Gg: AZFdTZeU5S+6/9xlzO0V2f/IBNQuTPrPIaSx/s5gRD/QtAH1GafxXXrqY3xga0+Hkio
	1ovXdxCz96UszpdIyAx6jBvHCB3QM/oiHqYDHcHVNpAs/Ft6v223zhjo834KwXVeWd1CrCnoeEf
	UjBPKVYAyw0v2V0CvCHAF48KCV/R9oSHRt94jS8ClIw07Wv1GmcWqk6cK4XhVHWlaRM8ufGu8OU
	d5x7MiMF+IW02w5ijPkLbIA5yMqu3FxEKKehg0+qvYT7w8U1BV20PEN+4lQPaWzl4QnPx/SLfAM
	sBP5aqHAGl6G0J+fgQjxkW4OS6t1VLqGeaPStrIFaoQ3ooMOxYvbec+JJ/DjZ1VktjCCZTv1Qth
	XM2SoNzVMrOLJGrJ4uE6tEEdcZUYOksUJLeTaZVJh8aWbTiSat9MystbfmT4yZ4zjEN5Hkw==
X-Received: by 2002:a05:620a:8f0e:b0:949:95d6:4038 with SMTP id af79cd13be357-949bab34d21mr6294060685a.5.1796213468711;
        Wed, 02 Dec 2026 04:11:08 -0800 (PST)
X-Received: by 2002:a05:620a:8f0e:b0:949:95d6:4038 with SMTP id af79cd13be357-949bab34d21mr6294056585a.5.1796213468280;
        Wed, 02 Dec 2026 04:11:08 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad00d2asm1386090966b.3.2026.12.02.04.11.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 04:11:07 -0800 (PST)
Message-ID: <f7ff77a0-0857-4a8f-92d3-bfb2cbbc9a9f@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:11:05 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sm7125-samsung: add fuel gauge
To: Erikas Bitovtas <xerikasxx@gmail.com>,
        Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org
References: <20261123-sm7125-samsung-fuelgauge-v1-1-edcdef00a6ef@gmail.com>
 <ae9fda95-6144-42bf-ac4c-ed9c59628c40@oss.qualcomm.com>
 <354e99d1-da3b-4ce8-a52a-aaa4db41cd62@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <354e99d1-da3b-4ce8-a52a-aaa4db41cd62@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b100add cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=OQN141zOAAAA:20 a=cPpcPW0Zx1CZm1M7MnwA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfXx0CXYQ3PA1CN
 zM4nU4WOfO5Zpyab1R+LEIKLLlHBNDXjPrCyx2w7xcz2CKRbViq8hygXNlVGokgFG7xgOSHbdVF
 2CKAymy4qya7u1dUqo7t1q2WRkxsKKk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfX643HFgp39AZM
 n9nO1hbWE25RfcL4CKIyQWKR/y7sR5s9TtQdk7w22g1trzSaecT2lAuGbRlSSSHrX1O9zuIhOkS
 552xQFW4e9DKSAuL0I4wNMTEVb2YKYkT6+XuDJIrLc4mGvxqwvYbP2Y334O2E86tJyPxyqfc6vW
 UaaT5CwSN/oZFn84X7uUfZBLUpgiZOsHIAr80CRHUHV4t/nsmMuK+S9X61czvOl+sWZAZOIOjyj
 W8whKOWQwIpTC2lMnZaVly91BYsRNlgrz5I1bou+S5zcbeiJEeAadjk19r4ta8mDvHLWOofjsLt
 xLcgfjl8SgvQKB8aqPqhOqn3rizWNxAkLTtUTnSy+UwZtyb2j/V39c8edRR3h5iQFbFMuAw9D2C
 s4TFTPvWHjwk9mg6CGwDEuwIvQnWmx/LBuepNUEXO8fTjidJsF1dOYGeUCywSUwuWSEnb1QqbaZ
 2/tEQdKiteCJ0/bywrQ==
X-Proofpoint-ORIG-GUID: O2mIck9f80Aea1iU3k_B-v-g1vHC9azg
X-Proofpoint-GUID: O2mIck9f80Aea1iU3k_B-v-g1vHC9azg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020048

On 12/2/26 1:04 PM, Erikas Bitovtas wrote:
> 
> 
> On 11/30/26 13:01, Konrad Dybcio wrote:
>> On 11/23/26 2:02 PM, Erikas Bitovtas wrote:
>>> Samsung Galaxy A52 and A72 use Silicon Mitus SM5714 interface PMIC,
>>> which includes a fuel gauge as one of its features. Enable GPI DMA and
>>> I2C controllers, add battery bindings and enable the interface PMIC fuel
>>> gauge.
>>>
> 
> [---snip---]
> 
>>> +&battery {
>>> +	charge-full-design-microamp-hours = <4500000>;
>>
>> This binding:
>>
>> Documentation/devicetree/bindings/power/supply/battery.yaml
>>
>> accepts a million properties. Does your downstream tree give you
>> data for any of them?
>>
>> Konrad
> 
> Hello Konrad,
> 
> Samsung has its own bindings for describing battery which are different
> from batterydata:
> https://github.com/LineageOS/android_kernel_samsung_sm7125/blob/lineage-24.0/arch/arm64/boot/dts/samsung/drivers/atoll-sec-a72q-battery-common.dtsi
> trickle-charge-current-microamp can be taken from
> battery,low_temp_topoff and constant-charge-current-max-microamp from
> battery,max_charging_current.
> There are probably more, but I'm not sure.

Right, these custom properties ultimately translate into some
values that are either directly written into registers or that
influence the values written into registers, just like the
upstream ones (which carry different names but often similar
semantic meaning since they both describe a battery)

Please throw some clanker at it (or well, I don't insist on that,
you may as well do it manually) and try to map them.

Konrad
