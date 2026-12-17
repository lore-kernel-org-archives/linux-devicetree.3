Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489479;
	b=tFa5hFebph1y6r/di3tJN4WeIHE9o/0YJtdpbJSlCqaIsIHlyRi1xZQJk9ZnuMO8mi2A
	 /Uw6ehtogR1aluhkd9ucnzjFUICzpNnyodXAb0BFB4wP1jOIkbHiGDaPvBmXYRl5wqxGM
	 pgC4HaXSPx5l49MspJHGTs18UbY7a8OEUsB2D9zjOg+bZHzE7iRokvR5wVKFO5cEXDMea
	 M0KGopkOZoaqWpzzCb4Xaoe4Ehj06gwwOIqQgjwobGPwsJYhhn+770vNmVdGOkqJ0TBjN
	 jxSkLkSOEqYEkNqr6Ut9ogo4W5CKbf6THZVWQGrK4j6J4MzNBwPhv1yMKk9+ZBi5hRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489479;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=upvmvP+asZebzKz3ErxYRx/Ir/dJjNWxpJivBgWUISw=;
	b=fwGu0JFLu1Nzfgu4bDZVfjpEfFj71dXFjPyb/qF2cHs0RNTHOau/UwehK1ROT4+CGKvV
	 v57g0W9GsxftbFajtQrRR6EiGRc7HZqj+Z+D3mgceogB7RD/5bdw1niWGWisY+3p5gWlF
	 MjVYGrKl6rTAM4hKwhGbAUSxwMxEnzr12lW3NQq7vE1Vb/Zg9O44OQD5zmbUT44F7lmG6
	 2XKVuP/vbkDriTmoe1hMZt5pKNIqv2txcCrkpCchuejWbCjlmXIQcpG6d0Krsu8ruZ8L4
	 vRSFroChRfXtk/c3nMNQHlNjy4yQ2pQ1L4zJU9kOlAnQW55nq1FrTp8O4/0pS51g4PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hg4GND2M;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NNOYvKVM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE50C606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 06:37:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE50C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hg4GND2M;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NNOYvKVM
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bMu91451928
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 06:37:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	upvmvP+asZebzKz3ErxYRx/Ir/dJjNWxpJivBgWUISw=; b=hg4GND2M4QkoLU7E
	wLr7rMfB9qsl/4yL6WPlteVi1Vpmoab0s3TeXnsqt5URr9W3HS62IL8b4XpwYMDA
	4pU+dLtgLZjNIBh2HiLyr9rip9J8UwsFe5/BJ9ZI58aqbWTEXNG9YIz3hDp3YWMF
	9UExiaq34CYXyETZG1m/IrenXR6yl/CVII1r+oannGFATkkcSfqUDa6ZnMd74Cef
	ZnmzjYJXa8xHsQ1jTU7xxydGl6TVSjBd4lZfEVSYT3/QMPLkImoZHX6l8/oggEWN
	iq92wrIsjj+EJULN2o6BDI3M79IPCxP9WzdZz68WfEcq41Xgv3rM+1keQmYcxnfX
	7gNC3A==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxrbjwaf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 06:37:57 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b933ce3f96so402852a91.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 22:37:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797489477; x=1798094277; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=upvmvP+asZebzKz3ErxYRx/Ir/dJjNWxpJivBgWUISw=;
        b=NNOYvKVM0fYJF7fGl9PU3xR5U3sCjPXs/g7dziD/N+MJry2hAPZW8dNpp182Ga6VbH
         nJPWsgvuSrgn2N6f5V1XeQDfiF/1H90Oy6DZjmzi4v+m+Buf5K7t9J0cOfmr9I7NF/g3
         ZebPQ+Af/HF9IJTr38Lgein25PhNDPEHeL/m6fo1m2zWQYHvFp6W9K/D9X7fDl8MSX6y
         soI9xJwls/8tEdlP90G021PCYxtJ4HbMwRY8kHXPOGbmceyQRxQ3Nga8GCeu3/65YHXN
         ViFxoaBPjK5W22jtwb/9dUgd5oYPKP+xCK9MgRSzaWR58B58UK+wfZz2KzeZAwKNsq7h
         lKKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489477; x=1798094277;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=upvmvP+asZebzKz3ErxYRx/Ir/dJjNWxpJivBgWUISw=;
        b=VIYmZrlVNI1oGnug7rDYGAiNXRy3yIdlej5BLRSjoc3m6FhvtbVjhNcSZW6Mfu5Suo
         QEcHyndA5P81Nmul+gD9ZofndPYSMNUfSAloSgDMCul37kNg2SvMj0lTKBapfBlo1xas
         gHxHp36NYDvsVmaOVo4Yyu/Vm+xPmV4gzePC48nTWj9swbztH3KL9zXLEAe9gooTXGZo
         GLaTe0pfJchekOLVYNKcc30GNzRlG0FrcdL8ccL7jjcOdt5V9f4S5D1RrjOgCnRBz3ef
         1P7LUmIfHEfffL/XtF/7vwNdgyr7yBKAPoah4lYshO3uIftGpjnR5KdJf9yyFDmW0cRG
         qs9Q==
X-Forwarded-Encrypted: i=1; AL+hErHfk0XTooBrZkwO7HbRzzudN5OSXdkgOsBXkEqeikrrGhLptyfC2pu93Ay/WgXB9co/ppG4KubNFPkv@vger.kernel.org
X-Gm-Message-State: AB4q+uFjWLO0RhSNSyaIJZob5NFFhzLvG7jQgWcHWVf3Xk7+BRnf7yX/
	BNJTpR7aKX0Q0Yq8ay+iqSJRAx2HCr9WZSqofWsxrAzrB8YD4kEtaG+/H9/Kw2oNFTEco+zilUG
	8/2EwbxGkzBN2ebRL3IzYf/ifFP0b1DHpJ1JTTxOUa1pL0vJAl9rpGHca9XYKK3qd
X-Gm-Gg: AZFdTZdJndOtw6bwht9SS2n2zg9fXymJPVhqhvNn5lnwBW7NkAR5/2MLTZBT/tRWmKm
	CkddgoJA5Z9FF2d161+sGUpGaNw78/RneU+XXOf56w1fQjEJcKtxDaQvWHU02dLIjOKzWZcULKk
	H7Y8W5DvuVWCqQhYgEZJPi8uKvEKDbA2Dl74ieudg449Yna2WFwQb68kTWQRNpTDHOauGYg/Zz1
	5+cKDpUKCM0ysiAwPhYDDORa0AbHImj3ZlntQ0lJjMGSoLIKAWARS1K2WVTfznLwndx7zMY8voP
	hpGEd/thxvbUSV+ESV3LkaxevXPW3DFDNKZXIbV3BuplqUr1d4PCPzrwAv/0xlIRiu1au1+0OlC
	hKBCuwuPj8kejlKNdM3PYPmAED+gt8EPLTEMe5nExZgUWjP50evaQc3nZIHfbbnEL+odnhW1Dv/
	PrFIgLrCosryUqatrvnUMt3qLNZzJhmQT/Wb5VCz5focltQ4o34GgOog==
X-Received: by 2002:a17:90b:530b:b0:3b3:fe22:2739 with SMTP id 98e67ed59e1d1-3b9702ecdb3mr625325a91.54.1797489476650;
        Wed, 16 Dec 2026 22:37:56 -0800 (PST)
X-Received: by 2002:a17:90b:530b:b0:3b3:fe22:2739 with SMTP id 98e67ed59e1d1-3b9702ecdb3mr625299a91.54.1797489476138;
        Wed, 16 Dec 2026 22:37:56 -0800 (PST)
Received: from ?IPV6:2405:9800:b661:3f9:b526:2b7c:876d:edc6? ([2405:9800:b661:3f9:b526:2b7c:876d:edc6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93531d3d9sm13901316a91.17.2026.12.16.22.37.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 22:37:55 -0800 (PST)
Message-ID: <e671314c-10f3-4f91-8cb2-63e509f9addb@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 07:37:49 +0100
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
Subject: Re: [PATCH v6 1/3] dt-bindings: soc: qcom: Describe Qualcomm SPEL
 hardware
To: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Troels Vognbjerg <hekatombe@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261215-qcom_spel_driver_upstream-v6-0-ba9d6842bd2c@oss.qualcomm.com>
 <20261215-qcom_spel_driver_upstream-v6-1-ba9d6842bd2c@oss.qualcomm.com>
 <eeb7dc40-d73b-4291-b635-032461832447@kernel.org>
 <4a844159-3d2e-49be-a834-af210e955d7b@oss.qualcomm.com>
Content-Language: en-US
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
In-Reply-To: <4a844159-3d2e-49be-a834-af210e955d7b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Vfm4WqDnEH6cGco_AcxI_eNYZMOAZCdq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfXw9ujx0v5oyBI
 AWaCM/5Qbg0Y/9UYdv0kvTEiVdluXPSB/0Kh0VrM0b/GMYWdEw2cZvDXvi0/jCah3J9ogn+oQsM
 YR6WW7YUw9CoavA+sS9Q3f+HrkskVYc=
X-Authority-Analysis: v=2.4 cv=BLgmP1QG c=1 sm=1 tr=0 ts=6b238345 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=XtZBYczjblesILEFfuEA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: Vfm4WqDnEH6cGco_AcxI_eNYZMOAZCdq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX3/5VQm+rIYnA
 tEh4EmW6mtOzLtVe9jFSfeq/dmTI54odJd4804e6s/UQeU8wKjfcdbXYlYSgfG62g87p2lzY4V6
 oO6CvXw0KQC8IapBD6bpR8Q8cPkiArrqh54mrUAqFFfkDrGOUH8dXcimKlxqpsBzh2pd9sJXCXt
 d5ml3INHw6bLdJVON29aje5hYn7/Y5Vr0AovSujiVITCtC8zIWbnCdabukvY5XKkasuGqegKTbX
 tQcQu2a80ebsyGi6YrEB7/ahDpm2Fzeq4r0ayw9YUIdc5CaDwMC59ZLwG1c2geodWZ9q+x7U6g6
 BNTNdJzGEzkNRLMVmujKHj+Vn6saemGGHhcAtN2NG3HapSDEkt9f8LaXH9k65K3f3/a1mV5jMFC
 5j3bbSe2YmTV2/2TgUqrhVVlKfUBfnfUBvD7murmPtDxsp/Ejgn1fanEAah9pUNplYi7ttsvZ7v
 mSsp+F0VY0QRoBCQtSg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170026

On 16/12/2026 13:32, Daniel Lezcano wrote:
> 
> Hi Krzysztof,
> 
> On 12/16/26 08:43, Krzysztof Kozlowski wrote:
>> On 15/12/2026 16:13, Manaf Meethalavalappu Pallikunhi wrote:
>>> The Qualcomm SPEL (SoC Power and Electrical Limits) is a hardware block
>>> that provides power monitoring and limiting capabilities for various
>>> power domains in Qualcomm SoCs.
>>>
>>> SPEL enforces power consumption limits to prevent thermal overload,
>>> maintain system stability, and comply with platform power budgets.
>>> It provides:
>>> - Hardware-enforced power capping with configurable power limits
>>> - Time window controls for power averaging
>>> - Energy counter monitoring for each power domain
>>> - Automatic throttling when power limits are exceeded
>>>
>>> The hardware supports multiple power domains including system (SYS), SoC,
>>> CPU clusters, GPU, memory, and peripheral subsystems, each with independent
>>> energy monitoring. Configurable power limits are currently supported on the
>>> SYS and SoC domains.
>>>
>>> Add a DeviceTree binding to describe the SPEL block on Qualcomm's SoC.
>>>
>>> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
>>> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
>>> Tested-by: Abel Vesa <abel.vesa@oss.qualcomm.com> # ThinkPad T14s Gen 7
>>> Tested-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com> # Asus ZenBook A16
>>
>> Drop both.
>>
>> Please drop the tag, this did not happen.
> 
> make ARCH=arm64 -s -j 32 dtbs_check 
> DT_SCHEMA_FILES=Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml
> 
> make dt_binding_check 
> DT_SCHEMA_FILES=Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml
> 
> They are not applicable for the Tested-by ?

That's a build command, just like running 'make CC=llvm W=1
allyesconfig'. We do not add tested-by for compiler stuff, which is the
same here. We credit tested by for people who actually test on hardware.

Best regards,
Krzysztof
