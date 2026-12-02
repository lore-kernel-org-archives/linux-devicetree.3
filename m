Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222837;
	b=t4GpWju0yNBrUBfhNG+iwjA1HvP6RVd6NU2joCzTqVTLaWz5DwHPx3/lITNvtenb/eUd
	 eK1eqlt24Mee2N/pDWR7Drbmtpa1T8HS0v/w9CMb/bQDaeDrxkKwvPEhspR7D73axCbCx
	 s2Ec+mdOcYkzes7m+1WXuKmnjtw06aeOMrCsq4HXs5nwNUdxunk+LOzbTv7yKKbJOxPml
	 DOeJyjfbL+Fc4PSPrv5iJ43El1CPkD5ZJfYv8PV1Z1HamwkZnHvxev51YbBdTy8G4CqFp
	 x3pwmoJWcWxbCthNBIBhvDCTxgqTGqsD1Mr201yjJSPJXe/OwXFp7gm61WDE8C3E7Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222837;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ofHFylpDsM5/KKuh0+0vYjzUMb48hXOT/i6MWkv1G5M=;
	b=FlOU2QHKGtPQ7MPNabAV+pgZFp44dL8vsuZpZu9DUbUJ4eh9IST7DnE59QBUlh6DHd+Y
	 1Q/EkC2I4yLRbP9sKbgXRNQwNlyYLyBSdWjxGmIoN6etSlQ+XS11AUseDDN+AF5VUa1A2
	 DQQ0ZppWWBAHQLQQrF0sWaN6A7z/vTEYk7VyX40RjM6oOs3gO/w0OlKpU8ENSkAZGJL0o
	 246I+YWA6DFC15B+bKT2q0/TYFDJALvf3I+10jf6sfjlZlbyAiRnN5gatlWT0SiUXGcH+
	 z+B8Ap0KxWhfwpLV3q2cotxBG1JDRFW5S6Cv7mws1GobSA7ssydOPimVm1Ob/euPvvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OBbt5P1c;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UKQDM3i7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E460606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 14:47:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E460606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OBbt5P1c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UKQDM3i7
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQIrp1054645
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 14:47:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ofHFylpDsM5/KKuh0+0vYjzUMb48hXOT/i6MWkv1G5M=; b=OBbt5P1chEDQGPlu
	JOeuF7AYrB14yhRlekbPnbbjTDGfvqbeUpAbZE26GAeDD7Nz5kltfDOT8PuMagN1
	nhiW4aRGAzF/1Kz1FD6RCmkgeW6PY0mdJDqcKkj7kFo6brRRS71PEIVSEpiCgdy1
	JE6u7Sr32uvPmdzDwoBlZQXLn+EuOOK8vyc6YysP6E7jVziMZEU9zJJGYriSLQsk
	klTmAfg9HQp7TkOFlwz4v096Km8SUNuQANxdunTDr9AN+aVs+gcORLgOMdNz2G+4
	P/0aYQ6+Mbadwoyv8foOzz/BPOuhmVKMevFjZkJ4b1m6n7Aic28lGOv/3xXbQfZ9
	j+Z9hQ==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamhyraee-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 14:47:16 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5ec78f43e7fso693642e0c.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 06:47:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796222835; x=1796827635; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ofHFylpDsM5/KKuh0+0vYjzUMb48hXOT/i6MWkv1G5M=;
        b=UKQDM3i7uVFDrfaNm7b9NWA/cZQCsnvrc4CIm3g75pppEK8btpYlnbpL53rLEOisWi
         skP111IsiJMw7Y4KCToIh1WQ2Y5B62/5ZOOVBHMHWWLyZNBgqEmHVZpbTZkqB5IymY82
         bK8VytDc7BwindOetFclk9gYjfC+86CJaPRmu7mMpUOuBGjtUdw/Nd7RTinUeqaMO/uX
         KUDyTqUjmdf4Nl8wOzr7qWpXjGgZeCvQChbFisoliHNfsmi/yKxvUmlWOjRQxm4XC8h2
         0x6dMKpiMcB1CL91mTbBr6ccyDDm5//rbNCLo5Iy0sqCNPF4AkQQY7EcEO1I7awO11hZ
         lEBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222835; x=1796827635;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ofHFylpDsM5/KKuh0+0vYjzUMb48hXOT/i6MWkv1G5M=;
        b=BtUx/L3EHQ25EYyWz6OFgiKlWBufPlvsz3pe+kzGpEai1wrO0Q9z7IU3k5/qSgU1Qf
         wrdB3BCJil6KA/4MiOaAUmEFvghlCwx+RVpmNekwKA4WbA09tRKmwoOxFwMRqIsIUOb9
         dB6PIZI9HYVX9dtlEcZnf6d5aKenqipVXm/0hL+1x1FKylC4/ib5fPJUOXHAVSEjBG2e
         fkaKIFbYxNjCfW5DgkYuhn1J81TLCsftJlLdrWXqjrMCL0X6jsBOnlFQ0FP1pDDxlGKf
         hFYdSZv44XUbDHNq14C3xvBY43VeuTjwcgZPDklXeuujLVV6Kj5rBrPsaW+GLf/n3rzb
         kH7g==
X-Forwarded-Encrypted: i=1; AL+hErHdPRewQQI8YQ3q5RRnVAInwnlGWaEmFkyo5Kp+QMSPRIXRac0Eq8EA3FdQAnpT3/xz2lIOCZLXzAeW@vger.kernel.org
X-Gm-Message-State: APuU4Z+pYIlbXboGDwg0/5lQ1JKtZvwALSC/akeHGhq3yVQde+63cICB
	6UUuZCUDEOqDogj1nmiI9TW6TSL/J7gMPC9Ft9sk3MdVYTHxJiLyMOlO43iIJqGuoK0H+tCBxul
	OoFma1KJSw93xLXrC8Dp2iN05jmU9Cd0Cy7r1QWAuWxO/juNtNHs3o/N15w8J2aTE
X-Gm-Gg: AZFdTZdWwIn1WcLwH0679QgpYScI2nOidRlMNj+rSPOD/Ps0sIVriGhSp8i7Ptya5+Z
	eQ2o6a6dBKRABjOirJNuCzFaqzx03xM6xoBq4dgMQILZv26gQh6Y1j6oipc3LZHWeM65Fufdv+P
	Jpyx4d4+UUWciYJIGNLl5vEXRHHn8WiyoaC9HktTRe8MCLg/EJ3tjMRvkopxlEY0k2R0weZ1jxp
	UwqvJeKxNZEfQFHWYfVhbSjskebGKPJtzyvb7z/TKpZjFAG6bvNn6+lgWMpx1MxgydnUA0gxh2x
	vv9I5vVk18SSWDv8ZrXXsZmoLn72crjm3DH86F/LwFDze5JqHKKYRmfSDFLdFfvPXDhUzuQVSnM
	vAN03bznf7AJD/ABNZKfWfYEipg/Uz5Ma7Arlu6gT7j0UV+Uoxbviqwou154wG8Ns2qSp1w==
X-Received: by 2002:ac5:c00a:0:20b0:5ec:afc2:c0f6 with SMTP id 71dfb90a1353d-5ee8ae00500mr33437267e0c.2.1796222830788;
        Wed, 02 Dec 2026 06:47:10 -0800 (PST)
X-Received: by 2002:ac5:c00a:0:20b0:5ec:afc2:c0f6 with SMTP id 71dfb90a1353d-5ee8ae00500mr33437188e0c.2.1796222830232;
        Wed, 02 Dec 2026 06:47:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e355easm15875495a12.3.2026.12.02.06.47.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 06:47:09 -0800 (PST)
Message-ID: <1f30ec8f-add1-444f-b358-a6dd2be3fc79@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 15:47:07 +0100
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
Subject: Re: [PATCH 3/3] arm64: dts: qcom: seca: Enable Seca Ride board
 support
To: Yadu M G <yadu.mg@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <cover.1795517711.git.yadu.mg@oss.qualcomm.com>
 <73f8ad18d65b6a6c5ad22d8a9730d7213f03627d.1795517711.git.yadu.mg@oss.qualcomm.com>
 <f7f9ac19-8142-4a8f-8eac-5616eb27295d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <f7f9ac19-8142-4a8f-8eac-5616eb27295d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: uCmNY6RxwbpZAZbE9Kk3E3XEqLHAcvfZ
X-Proofpoint-ORIG-GUID: uCmNY6RxwbpZAZbE9Kk3E3XEqLHAcvfZ
X-Authority-Analysis: v=2.4 cv=EYBd0/mC c=1 sm=1 tr=0 ts=6b102f74 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=Rp8XkGNd6ay4YFfWdmgA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX1Y3/nBveXyxl
 y23RxSi8z477bM6b8OberLAJpV9Tl29bilaan3fMMrUxk6V6NYG8jz7u33Eb/8nzVQVaUm7isFY
 sW+C0d6pNSBilQj5mKOcNM0DBV7X9q0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX650zV8qnmw6f
 nSdM/unWIPYufuMuetUf4e7NMdpUDUm18dk0TbUmWzA/tInoXeMQMyiq9y1N0a2P+ACtsGwh2Ry
 V3qKaTm3dqeNP7ASvc74cDeDrFPE1K/hxu6cmETDfzzZCQZbcPYgtjRlyTqsLlmxUrSc0vS+ed6
 UWjdzYk2+vAKSRjjRJnnW3qzd7IcG5BCo9xFoh3h4hEV0r1Xqhr57TBGzz2nxqKPAGjj54RmN4n
 7Y5vt9Ih21whY1TgBvor/zVGJKb6L9/IyRcg5PYHi9LuZs5kfzPFKCClQJ6PvJVkj7fHzShKu2A
 /2J/3iHY7oV14ZHGvu6SJsrObG7VT3A+10vJdA8oY7B+VaFTALyU48tfJg9z700KKYmTBfMiSqx
 ROeNSVZc9fMcexV8fWRYY957KxftXNlG2yIW1S9GXmXXVLnLT/o14txyz8pSieRBdWhPf20RkA4
 Pwh+7t7wt5vJU+NZpeA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 bulkscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020058

On 12/2/26 3:46 PM, Konrad Dybcio wrote:
> On 11/24/26 11:55 AM, Yadu M G wrote:
>> Add SoC-level device tree include (seca-gearvm.dtsi) for the Seca
>> GearVM variant, where a VM controls platform resources (clocks,
>> regulators, power domains, etc.) as SCMI server. Each client gets a
>> dedicated SCMI channel and Tx/Rx doorbell, so resource requests can be
>> issued in parallel and aggregated by the SCMI server. Communication
>> uses the Qualcomm SMC/HVC SCMI transport. It currently covers:
>>
>>  - 64 SCMI channels using power domain, performance and reset
>>    protocols, backed by 64 shared memory regions reserved at
>>    0xd7600000-0xd763f000
>>  - Four QUPv3 GENI SE QUP blocks (qupv3_0/1/2/3) with I2C, SPI and
>>    UART controllers using SCMI power and performance domains via
>>    scmi9 (I2C), scmi10 (SPI) and scmi11 (UART)
>>  - UFS host controller with SCMI power domain via scmi3
>>
>> Add initial device tree for the Seca Ride board, built on the Seca
>> GearVM variant, to boot to shell:
>>
>>  - Configure UART15 as the primary console
>>  - Enable I2C18, SPI16 and UFS storage
>>
>> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
>> ---
> 
> [...]
> 
>> @@ -0,0 +1,81 @@
>> +// SPDX-License-Identifier: BSD-3-Clause
>> +/*
>> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>> + */
>> +
>> +/dts-v1/;
>> +
>> +#include "seca-gearvm.dtsi"
>> +
>> +/ {
>> +	model = "Qualcomm Technologies, Inc. SECA RIDE";
> 
> "Seca Ride"

Correction, "RIDE" all-uppercase, Seca sentence-case

Konrad
