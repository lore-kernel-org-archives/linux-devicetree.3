Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798715146;
	b=z45bnXGpUr4s+bFEzVYdqtpmVdm6qW2EEgNE5i5fHHfQZF1yys9nHjYYUfix148FpH88
	 vkzEphEYIx1CUhdNl3IlBkIhLdI0sxE2aEiK6mzMM95oAqEPWwzIFI6XMWrp11udtnQ3s
	 kLtbsQmwVQ3L0e24Loy/7VuAcsE7y6KZT9mCQwrsZ+442j+97mxWMAEGGdV0VMN2PlAnP
	 oARaL/qq2v8cV4V2CnBBpRvEd3w0JE/Okaid+kxE3mN8nYs0g6qerHhFAqycMRdI1c9Zw
	 ZeUXm7Z4olHeQCJ14eTaMgiiQNRgtTalVMYcP6Q9wxC/xKU3/4qYqTT881ETBlkoiBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798715146;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zVTy978+gQdX3z6TDzG5GcDwmRkzbz1Wmw3hvM5FP+U=;
	b=jFx2eipmZwqkvSJvKCnUQ1zS7xYMf+XvRdb6Wp/FK1I50viDsB8JWadMKOXejCmTXFjQ
	 WdG77bmKhsVURc/BBENKwRZQX94yHCWEl3mm2L/3KPeBQ+pUdXOLR2krDV3mBRvLiTxyh
	 qTfHqtrCEo6s2bdTC4/PcOd4nxa7PQaICuHLkdr+6TrvE9RpuSPBUi5AqjD4KwFDwJve5
	 EpybTNynnJ9Ztci7zXHcIUHvEOx96erS26Yja1mgQtdj2Ba3lPk+BeFBiwwjP/QOzYNCp
	 X6dixpLIIEvR90ml8uYaOVBjdmORGnN+TaR71Esq8S6Q7yL7mL8pZv4es1S52Bb+zbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PDbiGbeX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GMZvN5sQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D76F606A684
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 11:05:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D76F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PDbiGbeX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GMZvN5sQ
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVAtPpB1766697
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 11:05:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zVTy978+gQdX3z6TDzG5GcDwmRkzbz1Wmw3hvM5FP+U=; b=PDbiGbeXBpCpayr3
	5ixvRkE9TnPT44foOfgU53eywp2V9uD7HTxZ3JX8aN8dXCvM3j19vSsvzBgk0iPv
	QjTsM/k0Cb1Ry9lOi49hWG+rgkWTkmB5juPRIvwqijgX3MMZw0WdhK+E4pqVlOXn
	kp5wx1gOo4baPWh9JHk3XgqLy/OAQOpVQyY7gRGCz4xLSI0BMps6J9zuFsIVYe6C
	nFj7O4lerfFBfOVfI/blHmw0bUQ1A3NVrE6DggMO2J6XoLNuOlSXf0c/BNly2hLA
	PmF7jiVNgAGTroAWLnE3aPbZQqSMLI/gMWLnuzFUWn4RR1sp+mt4htmhlQjqLvhh
	QYgbvQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m3an9s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 11:05:44 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f71b09ea9eso115555695ad.1
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 03:05:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798715143; x=1799319943; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zVTy978+gQdX3z6TDzG5GcDwmRkzbz1Wmw3hvM5FP+U=;
        b=GMZvN5sQQBwEvhGYkGAawrpKI8B5sGZKWAgeBSNUZloQHn/gUABx5spHUBDxS8vvQw
         84LJDAPNVK6JB5cefNc+xHG+L03Ta3U9UxzS0gK8rasABMdLNaWC5EQby+QZQ4Q8MAIu
         BlRU+M1NYsTPUzkG3SxYT+rcrwhRqD5uAZVbOJB58+zVXEaVPTyk3UCSGDO3Rypwqi6H
         oXgHYx21NzCNijhzt0a+aytwYMVIzyl/iiqzT3qcc6S7qcmfb+buLudjkmJhAYndv/d0
         +gJkpE8zqXGvk7xQh+Lue7F/lT10YanW97Gi6LSCOfHE81u4ofJO+rpOpl7lNek6+9Lg
         29Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798715143; x=1799319943;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zVTy978+gQdX3z6TDzG5GcDwmRkzbz1Wmw3hvM5FP+U=;
        b=YatLvp3nJPyIc+sVZWcJt4kr0KXRyiWfsqen9jZtDuydf46VBLZhbKQTqbqbpw1DaH
         LdnTRfc0JktfyFYTBT9vXg2FuoGXtb+pEuX89U3aj9Mym+roSsj2I/Kb7zQib/VeeQOu
         4pxo+wVLe3XotI183+QlF37eqrJzpjn2Fp4f6PO+CaAvf9TDc4KXZeZIiSL/ws7Iq5fJ
         T3pk1h7eEpDZq5lyZ/+mUd1H58NmPiBY8QmlOPgHDXA4MlPKpFRf14ohwYlqt2M5gK1c
         D5WdT8sKcsRxSjq6ayUMw6I1uDNzA1FF2uBKTnAJRTgqyLFhM6kEK7dxRZbDFz85rmwh
         3Lbg==
X-Gm-Message-State: AB4q+uFi/r0NWKc9cpG9AQqHogUWRNa1tsghOduByD7ZtVoZg4uI9cSQ
	cKUgfN6XD8nc3s2urvWqWyYc+93Cqbda/sLu6Qa14jB59Ou0XupAiggfNOTn7I2eXhpTt/jMUDV
	m1Gep06HngMf+hwH3UL7jt6pLKEngHYyzg6eeXsMOUWGxsE0HMwaf9hI8N/lt1nKB
X-Gm-Gg: AZFdTZfkgv898bq1FcUpEWctbM386fbysjw1uSW6G9qgTHZ15SyHCXkhy64atewkRKC
	rGssJNUL07paQQwDtRzf2WHCguFUSRBLK21aBvbddE36ZNbmieZ2el2iBXtyC+9Bziv4bo4Vm5j
	oD1wgmx6lzWFBCIW1e6RUbcFboXNxgbVxWmHXVt8NqQIvdjd0edRLqsK8qbJoDE4sGq/lZ19cUZ
	cdc+fGW8H4YlzsdkIiwlJO4Mgdeu4rp4oqc0e8sBgKQlkJQ65BfpJtX8/sE7H06Gp/5SqEMIdD1
	ZZVGHFKXCndPF4FwProFbYwwwvTCsFSXUNU2YK3XJf2FO8wm+TbDa8CK26wybfMy6H77bHwf/3P
	YJVKmQvfD1JTQoP7jm2h/dK+keUHKk3zSRRGZbyoqziomcVAxEDX5s4DGMw/xKTJVvP/ZpYlP0X
	74j41eiqGGbaTSHw==
X-Received: by 2002:a17:903:181:b0:2ee:1fab:158f with SMTP id d9443c01a7336-2f772149c1emr240547475ad.43.1798715143395;
        Thu, 31 Dec 2026 03:05:43 -0800 (PST)
X-Received: by 2002:a17:903:181:b0:2ee:1fab:158f with SMTP id d9443c01a7336-2f772149c1emr240547375ad.43.1798715142857;
        Thu, 31 Dec 2026 03:05:42 -0800 (PST)
Received: from [192.168.1.7] ([106.222.235.116])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097ed7sm26447832b3a.7.2026.12.31.03.05.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 03:05:42 -0800 (PST)
Message-ID: <e0800a5a-ff53-4da5-8325-8ce0f005d8a9@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 16:35:38 +0530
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
Subject: Re: [PATCH v5 6/6] arm64: dts: qcom: hamoa: add thermal hw-bin
 support
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org,
        conor+dt@kernel.org
References: <20261231-thermal_bin-v5-0-215c58f5d3ec@oss.qualcomm.com>
 <20261231-thermal_bin-v5-6-215c58f5d3ec@oss.qualcomm.com>
 <sashiko-outbox-293877@kernel.org>
Content-Language: en-US
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-293877@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=KLTPn1Fo c=1 sm=1 tr=0 ts=6b363708 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=SYo2sVvyZeVuW0nyWEYhkA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=4pTQamBPA5EoFFgkj9cA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0MyBTYWx0ZWRfX9Asp+v3DHVaQ
 9QXiW1LlF3lM50Z5QwIBJrSCCYe/NZNq5fhY8l/M+eOae+7GMpeTVLDWgLCvUgFXAaItJnT1sbY
 oLVKKvJGYx3rPFBjTai17O2UAUmDWpI=
X-Proofpoint-ORIG-GUID: iZzyRyPIkdwKZkYSaiXH_XfLHz2V5yqp
X-Proofpoint-GUID: iZzyRyPIkdwKZkYSaiXH_XfLHz2V5yqp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0MyBTYWx0ZWRfX7efXrHq+JKGU
 ifFAJA0nvr193c0gNyYWgODx78HXH7Gm/RpMFkgzoKBaWbVZwiNukfnaRP5vXWqo78SNXoGGC+e
 K98WXu5EDI1n0Joqe7GJWuutr48OP4xvW9o6G61m0Mue/vZxMP2dzAP0klsIFV3GhyFKT7p7gg3
 Fvf+/R9n1AVfFJ4znAtc4+2VB05XqXWGill7VdOHCtbZKYbMwew+Y1IkI4T+Ud/4PsIMBykVfP7
 LdzJROh6Zk2fCWg7HAcPIbEyy+B4UMDz4+IgGMIS+rFp1iuHwIWcZGezWvgRt1UDdkgYWHDLDsu
 4FsxGShYy7vk3UZHYlPD1hN2T9IaPHtJPzJcUk9Bl56nGJ1ETbahzWmnw7A/t13ZirEVbobYLVM
 klPfSreIamKD2Flq4hZrh+jN7G2fSCr96YiY7JqMlOCniIFK6RHxoIysRsINk7O3tCDl6t/JUQQ
 L/zUP6rbD/qiLcJY0uw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 suspectscore=0 adultscore=0 phishscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310043



On 12/31/2026 4:26 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] arm64: dts: qcom: hamoa: hw-bin trips shadow IoT board GPU
>    105C overrides

This is intentional. On fuse based kernels the fuse bin decides the GPU 
threshold. On kernels without bin support, or when the fuse can't
be read, the board's 105C applies. This looks false positive.

> --
> 
> commit 51d5265c8193ef3ef030bc7d39a738ffd73f8d63
> Author: Amit Kucheria <amit.kucheria@oss.qualcomm.com>
> 
> arm64: dts: qcom: hamoa: add thermal hw-bin support
> 
> This commit adds the i-temp qfprom nvmem cell, wires the tsens0..tsens3
> controllers to it, and adds hardware-binned 95C/105C temperatures to the
> gpuss0_alert0..gpuss7_alert0 passive trip points in hamoa.dtsi.
> 
>> diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
>> index 7d540e8394522..461ab3dd0ba50 100644
>> --- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
> 
> [ ... ]
> 
>> @@ -9949,6 +9967,8 @@ map0 {
>>   			trips {
>>   				gpuss0_alert0: trip-point0 {
>>   					temperature = <95000>;
>> +					temperature-bin-millicelsius = <95000>, <105000>;
>> +					thermal-hw-bin = <0x1>, <0x2>;
>>   					hysteresis = <1000>;
>>   					type = "passive";
>>   				};
> 
> [Severity: Medium]
> Do these inherited temperature-bin-millicelsius and thermal-hw-bin
> properties shadow the board-level GPU 105C overrides in the four IoT
> board DTS files?
> 
> hamoa-iot-evk.dts, hamoa-som-db5830.dts, hamoa-advantech-som-db5830.dts,
> and purwa-iot-evk.dts override only temperature = <105000> on these GPU
> trips.  tsens_compute_hw_version_i_temp() always reports 0x1 or 0x2, so
> thermal_of_trip_read_temperature() always uses the binned property first.
> 
> On hw-bin-capable kernels, that silently drops those boards to 95C when
> the i-temp bit is 0.  If fuse binning supersedes those overrides instead,
> keeping temperature = <105000> makes non-hw-bin kernels throttle at 105C
> rather than the 95C fallback stated in the commit message.
> 
> Also, hamoa-iot-evk.dts overrides nsp0_alert0..nsp3_alert0 to 105C while
> hamoa.dtsi leaves NSP passive trips unbinned, leaving GPU and NSP binning
> policy inconsistent on that board.
> 
> Should the four board DTS files either drop their temperature = <105000>
> GPU overrides or override/delete temperature-bin-millicelsius and
> thermal-hw-bin?
> 

