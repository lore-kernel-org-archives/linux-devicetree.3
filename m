Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425789;
	b=GuUyodKCA2t16qDEUXGEnYCr1ophJ4RJJEQcUHbmJ+nWGSRKwuOTGplmQcuCZ3WWFLfR
	 KUaWh8eHA9iLq7fmGoq7USKt8YPxcuzWvjWRdnA1nILjdpiUHuxxYyMAVGTQOhZRn7MiS
	 GAXVPiVXk0rIp/dBTthel24d2b/RsHot/LwtLrIOEPOhyvDXuNJRm+YKv5PDrrd2dVGWE
	 RIvEhFCMTVKx3A2vi81p8EVpnUyTJNJvMu/uRH5Lt0heJie9XsRGcVYP5RtvqXzVzRYhL
	 eZQz12g6PaoLMpSGdApOKgnTEqnHAjGV0YJSW0Y0Dl3YJYF1IrToKOGDlCq6yOF6MVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hAIZsjaB35lvCfkdBXJpBnTzCC9t+B7nR9FJAGlZvWk=;
	b=SsIzG6uNnaeA17YuDiVPQrdDQrnI3h/43kG+QH4IeCszLxt/IO9m64ggYdkdNwNhqhz0
	 Au2yt+nO0zUcxS+tWE3AxtWdOER06KBILKnyvUrz9SMDszfNCaiOmqBYy6XTKyeMlnDiu
	 bl0YLnQVmQ3vJ87NFsyP0qRxsHUhwxMwc9uboRKrmzqTgzaBmFIGwbvFwSv+L+YBB5WzO
	 +VAU8Rx+bVaxPa9xyEYLL01Ygydw6dhzhT5DTBwMkgvGdECrPHg7+bbvpBUPHzam5BtbF
	 PsjDic0AIIL7F3cb0AXrzpvKV0nXyMev8aOP24X+UhEeiTl0DgY/6FI9K8GQCoeKkQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EN2GkyST;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g2AvFuwM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0483606A322
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0483606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EN2GkyST;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g2AvFuwM
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbGQp3909926
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:56:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hAIZsjaB35lvCfkdBXJpBnTzCC9t+B7nR9FJAGlZvWk=; b=EN2GkyST/309xaEO
	xPKX+IAe190hqTLs9qogBUZ9q40V9zW7dO63bHpbmOHbUCk1xpQvb9Xomob2dofD
	hlpod0mf1KTOKNyPC7Q4/Lt3UKlIHC7+AvuZoYaNSrCT4XDLEXGi/pPAxWh7xI7C
	o2XB9hl2EvtSpgPD/DmRMDxD1Sb90AXYeWF1md1tgcLmExQ9FH726U9E6pSU//aA
	28vlIl5QknVKqhRC1is1m4A7IzTRXa3KPuq2Pzste0dBdO64QU3Fq0xsXVBVwUth
	qsVj0lN9va+ULw/Mr0+LqJSQ7NUveeBb72bB030T4mee/x4RegQaHMFSUZtM2BBC
	pTEBrQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh2shp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:56:27 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f4b82a5380so5160825ad.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 04:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797425787; x=1798030587; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hAIZsjaB35lvCfkdBXJpBnTzCC9t+B7nR9FJAGlZvWk=;
        b=g2AvFuwMhqo3TgBvy/QxYznvt6WUTJaZXjc03w7Ixyqjgzxou+Wnd0gmEg01NfbC4f
         9Gkn2YpM02xz1wLSeP6kVibjcxWooc5wIXox6TNYz+OXVikoKt5b4Cqk8tYd5MMfopZg
         aFMvfJCKqSd2/BynmwtARWUbJnuROVAEfNB9E27OtnRJapG1A87Hs3v/0lpmYpxMzrWY
         2ZO7YAhAuRoukEVP/igilCwf9XNGhQQ3+Uj6VcSklSbVIK5ImilsTGaaYx2TFnpmd/nj
         60vUG9DpqrQoFLTN6eWcQnvBdvwG/Ult899v47PmLBZe/+XBHw3iz2rm+XCj38zaCJh6
         ga9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797425787; x=1798030587;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hAIZsjaB35lvCfkdBXJpBnTzCC9t+B7nR9FJAGlZvWk=;
        b=DNJVlkqkYo+Jw8NaI2FAMCgvGx4Q5/HxbXQLuT9OoncMBpwwc3zy8J59dJ9Ag2dPb4
         bA87qTbKYNnFqDYt5A8LGhyTRtHz5RMQkghKFTPJMbWneD7CNX/mOM4QsHmKUBUFo4UH
         X8fAFwZf/JE/m+MEv3DLQl+68YjyomAg25uMGlEnmNYp0/CEUdj2hdPDmHDf8kAatcp/
         t9mvoegdtavCSVdYaS4NalrOyy52/5FlDgDR35tITDdV3afUVJMpI48eL1Y9RycpAIEx
         F7KbZsaZW8Ao0fMK0pT0/bM4laaHgO1uUP2DeCNdSyq3mSoH1o1bt+nmY5n02l4ipBUr
         ohxQ==
X-Forwarded-Encrypted: i=1; AL+hErHuu+XGjn0zDSqoqL7PDupq+INWkBf2RUF6SkAbFdJpQRTHe1jGLC4mk6pG7GBWbbzbvyiLj+TCZ15l@vger.kernel.org
X-Gm-Message-State: AB4q+uH+8eauRL65uqnKP2NjSnV7vt8fLr82obzwOsyml62iZcjlc/H7
	AiDMHODB1eyPQCUWIxkPV2RATIBpDEygX3rKdKEtl9h7DGV3CNe7D0yyKUv7PmiIgzCYHoXOVYu
	TWxIEcYJ+wPFjenD8V1S2K85hewlX5cL2O8fvSHeXY8gSeYktqjHAh+x88V1M2tBA
X-Gm-Gg: AZFdTZfRQ09DiMOjBycLXWTuTASnkyRRRYq1uwu38DZXT6Aygd5d+KgjX/C1Y0sn5g9
	LNQ8LnVfEHonriPx9Y8B2h9oQUkQeel3gEfFGyxI9ZOw5Xu9wqWb1o4WgJMm6ZVdjq6cP/NGhgl
	/LoLAHCCfOP9cKGwcrBtckObZrSlPgkXdrwoTDGxinu+NRb7fhEcPRuTImdO+LQLjx7npMKDITD
	WTH46sg/QQduqcFziVmxFT4ekNUe2nMdSbqWKRT0SaPF4S92UgtWUyEkyzVggA3hIPR7Wc60yLF
	ZL8GUbggk2wNa5Ww+u2IKhXOJ5mftsWaJa8C9szMQ963lPQg/MX8deCfnEpLCLkJEEuqhlj/mtN
	W8aK9X5ZNG2D59x6t4QoFbI0sevszSHxjcb3sfoGoFn+Ksy9qS/k7SnUTyv50S+5s2bcKQ+4q2s
	CRHkqACRNjrVw/0gnSvJP9DHbkZ7n7aXv94BU9oPrGw/4n86S/9f3bxIkA1oTW2SDyG72wzsACo
	x4=
X-Received: by 2002:a17:902:cf04:b0:2e9:5714:607b with SMTP id d9443c01a7336-2f51f204a56mr41748635ad.0.1797425787190;
        Wed, 16 Dec 2026 04:56:27 -0800 (PST)
X-Received: by 2002:a17:902:cf04:b0:2e9:5714:607b with SMTP id d9443c01a7336-2f51f204a56mr41748305ad.0.1797425786711;
        Wed, 16 Dec 2026 04:56:26 -0800 (PST)
Received: from [10.149.117.242] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f51ba87aa0sm24973085ad.76.2026.12.16.04.56.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:56:26 -0800 (PST)
Message-ID: <47d61ecb-42e4-4420-b1cd-520a95e2c484@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 18:26:21 +0530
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
Subject: Re: [PATCH] dt-bindings: serial: Add compatible for Qualcomm SA7255P
 SoC
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, devicetree@vger.kernel.org,
        Yadu M G <yadu.mg@oss.qualcomm.com>
References: <bc885a8fb12af6c337159f68e8e1e4d22e8774b9.1797397676.git.ninad.naik@oss.qualcomm.com>
 <5f2b147d-fbde-44a1-a91d-4cf66d15adba@kernel.org>
Content-Language: en-US
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
In-Reply-To: <5f2b147d-fbde-44a1-a91d-4cf66d15adba@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: cgHw6uDs1tTwzUAxsOEqHbeIRU-EHNpt
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b228a7b cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=EB_trRDZbl3c1btRtYgA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: cgHw6uDs1tTwzUAxsOEqHbeIRU-EHNpt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfX2ztXr5mI87+P
 iepvsD77Iu5pzAoFfQ07R68PXuicr1/9dnH3b6cOg6LZ6xDK8PiYLrgx1ERimrCbhPT3Jlzu9/x
 AlKCtnUanGVplhW6EuT/EIvCfs20STI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfX79IQTEhy85tc
 AgycC8RStLZYic66BiDTiXj8MNXNHEc2fpsFqvmS60vR24zkLVp1eE6Jty5xCpdSFI/6ZWeKLBl
 RRYPiLIHDEFM5GRpAsNDMs+fKUFvUCAc7S+VE6nn51zS92IGXk7dsImiU80xAm5fGQMIqHfmSm4
 IaqQnwMsVMWcE+zb2PT5nHannVvd3XXm9A/BtLzXl1+WEdQ+5U/YCO/Tv/fDCOrW3roq8LHYFFw
 p5Z4H0aeWwxxFbbIhqC6nazLmyJ9e/ik4U32yTKLPeCApTh1ubHPzjqwpR03HQYCVDz7Nc2acAx
 nTNfWw/AAcncSKObk6o4Pq5pfINn+8uErAV06HeRJYh3D4WGbNk73dTMO/gn5mTmzot2XiZaKc2
 RMn/LiALtHaPJk5x1xpHwg9hZhTz+DIQywn9GqOh86HknXTLyRzvNl2c/ubwQixAY/Oy7/UJkj1
 bBfklXxqy5r6qLGKkoQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160051



On 12/16/2026 1:23 PM, Krzysztof Kozlowski wrote:
> On 16/12/2026 08:48, Ninad Naik wrote:
>> From: Yadu M G <yadu.mg@oss.qualcomm.com>
>>
>> Document QUP GENI UART controller on Qualcomm SA7255P SoC which is
> 
> Here you explain briefly what is SA7255P, especially that "git grep -i
> monaco," gives zero.
> 
SA7255P is an automotive variant of the same die as QCS8300, where the
platform resources (clocks, regulators, interconnects) are managed by
firmware over SCMI instead of by Linux, like on SA8255P.

I will explain that in the commit message in v2, in terms of QCS8300
and without the Monaco name.

Thanks,
Ninad
>> compatible with SA8255P controller.
>>
>> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
>> Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
>> ---
>> SA7255P is the GearVM variant of the Qualcomm Monaco automotive SoC,
>> where firmware manages the platform resources over SCMI.
> 
> 
> Best regards,
> Krzysztof

