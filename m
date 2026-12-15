Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326874;
	b=ddjYbwAsjQd6/I666rmAmw5w/qAuooSz7ECt/vfj+0FF3RsEeXigMzOfdLURGGzDmI2S
	 9tdaEZb1oMmS32m2h2lhDGOLsdnqU5TFVDM9JVfskp6oDsBZic/KzKy0J8Cgu+LSjhjRL
	 xfI/fFUYsx7mB/BYE9zfwK0Enu0YOv44spk8dEBpTKM0gacm1jchmcyuUE37hm2iU9hNH
	 Pu7VW/G6+zUuN3qW6vQfBPGfpJYz2naOO9ygRBFCjs90RKq1tVgF9towzWESDvlogn8YA
	 XG9RcwGpYv1vZjJLyjXpTu7Ia8jsyVp9mnQuUXm+/QQg0NVGtHODdygFeI0gSmz2wVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326874;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=taFHOW6ciSjmgyaRnPXlFDeJqlMgLrnAuB5jQr9Dlq8=;
	b=QrWM1CCUJnAY2dWfKnjgW1DN5cQHFGthLHmureOUPKbIIZJvD6TsmxRZNuEiS2knM4dp
	 kPG6OmNUH3FMrVq2N4k8x9hi5vHf1DlT8n1DlTHWFBxKeWiK00VyMyqeMH61G1PmNvb3Y
	 WB1DOM6fEfceGfBi1S6X/HIpBQ65xsbHOmHgUmD4TOVGZXwMhdAdICMYcTvTaO7AkJpB4
	 BlkYvbIzMkO/wVNP7qUG4/rKpEsS9ywOVUpLlzmfOqqNZ5OZSjuZYEQC7ZdEihv7XgQWN
	 AnOUDrx36KvsP9jonbjwLZWbyge0IMahCqZ6DfIBU7vRjSgfLs6nKshyzZrbp3ytzJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dQ4YGdBy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gBI4iPpu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4FD6606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:27:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4FD6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dQ4YGdBy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gBI4iPpu
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF53TNv145010
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:27:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	taFHOW6ciSjmgyaRnPXlFDeJqlMgLrnAuB5jQr9Dlq8=; b=dQ4YGdByaIBFrUdD
	Q16SNFdYJke9a4HJc2n/ykwE8FA+HmxHZC8wI9PsB9E9eefNk2BSll7wQ3r6dhBO
	odU0U5D+ducIu+ia2ruYAvAhVJDMvmtIzYl6js5KeZJPBa1xGO03yj46Ywb8uwQp
	0RIRR2kBW1qJ+DW8e6FomQPs39YAaVWGss/cr9560jF37n52U5ha1PVDlJwHGdcW
	BsPWg9OEE0mReG6a2/DX5LUIO+VzOmW2FnDaH2qGYWPcWfixuIcPHawTW5lSxHk4
	4MqQRu5rns+EnFsNG8/bx2uqP8JKX73lQnSVU/fK1tfRmY25OYL74hUuIOLyXIsp
	EpCk3w==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mh20d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:27:52 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55dc507006bso1456081cf.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 01:27:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326872; x=1797931672; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=taFHOW6ciSjmgyaRnPXlFDeJqlMgLrnAuB5jQr9Dlq8=;
        b=gBI4iPpuvphmHA9CBeG2HR2nY557S+YQWoN7IjWbYtxSySX+ktDS/bMmBWdZiDu57q
         Z3t39Pl0xqRIksEpK+w3hSEKS+6aKGleDEuCed1uk8GAfWnua4HiqgGwKVkAdAKk5bbE
         aaZMp7z4N1D/DL+Z1yCmaUapCRvQHOIaSGUhbteeqWkxlHRGAKBcd1A1piYPMXAkjyOF
         kZD1EhztcXrPbGqAzPn+Has8R9MIQLGF/7gT7PuuUL7QoMP21BgA2uYzNvBwOxdTGsiT
         2DFBTHpiRG6jtFO01BvdAhl8kizbaOAVvunTaRK/K7TYCE9ZZx96T75x9SLFZpBh6vgP
         PVRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326872; x=1797931672;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=taFHOW6ciSjmgyaRnPXlFDeJqlMgLrnAuB5jQr9Dlq8=;
        b=uw7th8LooF2zb/SnsSIVmam15vSoXcWPbgwjdsuTG7xevu4waKs2nyERUIUhBIaErI
         ViWk40AP4eMG00lmRZO1pHelcjyYrE/MFeTJ9b1MhtgZcp3ed1g6qFYTivZqJaeiKuOS
         oXUDHqCHr/VZvQTKzwXJW++f4EBq7lZo+pB6adtZI2WE/OksDSyB/dlp//gXVmke1aIj
         AZyvHpxiiGIoBVfefQTHa04SgW7zv2fVk8Kub30Gieyj84I8jViFy8AwuPXUBOcSn8LD
         5sHHFY+8M/jCMYsYy04eGDgshsECeRcCT3GwqP6uJoKIpT4CDoePnKzaC6n5DP6W5DQ3
         3gLQ==
X-Forwarded-Encrypted: i=1; AL+hErET0Y2lULW//iYIVHIeEEwbwN6hnWQpcLXN4lJ1NiqlkG1MEs9ZW8BipilOZ2Z9D2B8BAMz4DNhVHaw@vger.kernel.org
X-Gm-Message-State: APuU4Z+ua6gBsyHwhvG6ZqAYWYRVuzgh92p8ea7kkn+n474VY+ahW2hY
	jyftNYgJ3RYLvGs/DCB96k7dEZzFoZDgsLg8HIUoQZRgJNXHyXsqlWj/iwdFSInsj5Czb7vE+6a
	8tCDZGdMwezXjfCDf698aFec+lIgT3Eusu/HfKhXpywmzWtr5NzvdOmK4S41ihmk4
X-Gm-Gg: AZFdTZfnJKeOJ1fpYydRXjfP2w1r/r1Cs8dKFS7vog5zx4nqUi2KrL/NDJ17vyzYkul
	Rn4o+mVmsp7Ga4vPEqLPx3DY9Eyt7Z0jMihCiJhSzM4rGv62ny/5Hjb8rhkZRQfPtI2kfrprbgt
	DF+wx67T5VGe/FpQkIfwsRD1zBCGXJzxafmR5YGjhRupZSd0DuqKlUi2FS+/8oqUGj6B6iOM9br
	2v4uMjG3q/fHF1fDQ2bLwXxrNYvJ4aPWhspW+OAEufY3teLNu9TkUdivDb0VVdgnu+w/DzMuk0h
	71Eb57+sEvU8k7IWy/PVZtoDoDYoEMqtnmm74Ys/pNVgK4ulePGDnx9XPWaZT+0Oz2btE0I/xoS
	2pUDaLJDk/9yTMSe+iI8UlbEK6Z4YzSXlUQeywqs10IxERP/PBQ2jO4aL9UjBPZg/ZY7xI/s=
X-Received: by 2002:a05:622a:2590:b0:55c:ce7f:400d with SMTP id d75a77b69052e-5602fdd6e9fmr38340451cf.3.1797326871876;
        Tue, 15 Dec 2026 01:27:51 -0800 (PST)
X-Received: by 2002:a05:622a:2590:b0:55c:ce7f:400d with SMTP id d75a77b69052e-5602fdd6e9fmr38340121cf.3.1797326871354;
        Tue, 15 Dec 2026 01:27:51 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56577f88a7sm36747966b.30.2026.12.15.01.27.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:27:50 -0800 (PST)
Message-ID: <6c141bb8-a202-4336-ae33-1e54e79c994a@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:27:47 +0100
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
Subject: Re: [PATCH 01/10] dt-bindings: power: supply: Add Qualcomm Gen3 fuel
 gauge
To: david@ixit.cz, Sebastian Reichel <sre@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, phone-devel@vger.kernel.org
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-1-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-1-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: kA60Cy-pLBfgvXEVrDPAAaQlyN3x707P
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX/2gQBXkhcig9
 yrXVU7SiAUPM/3EsFMDvrtpoIedWBg3mgwW8EjtdEfqhWcxt8ujs1W7c0BQe7aKVroBwIX1PNlN
 EdFAWdjKrI+qNR7Y8/Pgsx/vtevtq3hDA/3RIrIj2EuT7h9vs2Pfg7TfnLuyZVec62CHLsjbIOm
 q/Kme18Iuq1KvKfBEZAjYTZuGUi7x9o8FbH7o5pnQgugnpD4YgpKsaE0BFCwR2RuYYz9DRMUs50
 lsHhysT1LmaFGSMF1iCkhSrADOcsO67j/zl+IUOfRR3cKb3fDJ5k1V91JlmTM7HVmhaEpPyG7+T
 AQ4LPVEvOb4HeySTXVoK6pXflEb/14XjIO7EQXw5fUWZY8fH5a6p2o6mUBByRsU0izdN6b5jPqn
 ORfNRUSCVPWR/5A5QfW33RdemnDw9cR2Jm1vN5d7DUEL1n6bph/Dg8y4o0vzrITeh1R2Z2SbVe4
 a/gG27PNSwQsvSb7yVA==
X-Proofpoint-ORIG-GUID: kA60Cy-pLBfgvXEVrDPAAaQlyN3x707P
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX/U7KM54OJT3L
 9heVyf6vMcVzqsDWgHjQgP0UUeplRuOjWpoHhu4L18zp4tVPYCZU3HAiE8JLCdgOO9WPLjfu1i+
 +o4QaVUOg35eLHNXERF8gBQlTQIllNE=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b210818 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=aV2UUagJRzWls5HVjzYA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Add device-tree binding schema for the Qualcomm 3rd generation fuel gauge
> hardware found in PMI8998 and PM660 SPMI PMICs.
> 
> Describe all three core SPMI peripherals (BATT_SOC, BATT_INFO, MEM_IF),
> the three direct-mapped SRAM DMA partitions on PMI8998 (DMA0-DMA2), all
> 16 hardware interrupts, the RRADC IIO channels (batt-id, plus die-temp on
> PM660 for TSMC oscillator calibration), and optional board-specific
> thermistor coefficient and current-sensing source properties.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

[...]


> +  qcom,battery-thermal-coefficients:
> +    $ref: /schemas/types.yaml#/definitions/uint8-array
> +    minItems: 3
> +    maxItems: 3
> +    description:
> +      Three hardware coefficients (C1, C2, C3) characterizing the battery
> +      pack NTC thermistor curve, programmed into BATT_INFO_THERM_C1..C3.
> +      When omitted, the bootloader-configured values are preserved.

This is *very* "eeeh" but I don't have any better explanation..

Unless maybe +Kamal knows or knows someone who would know..

Konrad
