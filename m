Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321051;
	b=GdZ6WHV/v1Kku6wMI6MocSHwHSlzGTSl6Ql0PyCRTKf+/AZH+tdNxFe5I37nWVAfS8L8
	 mwrBWLUX0p4pn2cJ/Zo/fysUp9qsO9pgOor2QEpC+sWg8oLFlK6hpyzV69CsJhFv+jQsd
	 Oj9bZjktVhSsWvXADeImJ2+LGtE3PFIMcc7VXR0vlAl1ATnerNlux7IMM6hA4CmwdSIJQ
	 eQ/+YRw4cDXOpjqNJs2YOYLKXRTu4Fxqbgpr31kkN430iCq+p4euM9ZMYut6zWBiKi0IF
	 gKyPASIuz2SOKcNcISL156bGWElJCqJW6ULdPgLWSd+/w9pYe60xduLPiGKNNemn0qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321051;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hzUOAklgnU+hNBq06dEncJ+MMCiACErk22FxKXIIk1w=;
	b=cCGFVb86KlFXyg06ttJwbRUJYkOzpRoRWGsSpGIaxSJ0hXWhpqEX5TpHIxcUZnqdXbxi
	 vSU96C/uK6QF00zw2mo/4mlZSPfO99E+z16bpUhydI4d9u/Ax/kVOjgmeW+GMxUTIH0sE
	 9Z47m7/3k+euHmcw3pxFw9/LiVh4Uz/WXa9OaaS5UOZ0VCDarz4h7HTyxhyfz/qkjyrDA
	 EUQcNoQo8t3rJZTkxtOZ11svcA+g24OTu0dvI24A9/Tj4ycZYucXKgFBrrHbw8R9/md+X
	 XLlDQnEDSS7TyMw8WmsZp6mDa0ScMvxHjAzrq5GAI5EKhDAJaekTx5VgLEUSa5+tu0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cSD1IAvA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ez86da4T;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 374C1606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:50:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 374C1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cSD1IAvA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ez86da4T
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3G4xw2170139
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:50:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hzUOAklgnU+hNBq06dEncJ+MMCiACErk22FxKXIIk1w=; b=cSD1IAvAQm2Le4QP
	86TrCDoqJ5kK2kpwVXEzXWR69xGgTNCFIn1PNbsZjJugF+ovPeZvxKB/Et3KOoRC
	lGfu1fBfeOp0p66GUHesXKFka3QjDaapmkyYQszKRm231Yg0c0OWvfwLeC/ZPMaM
	ehFOsrR2Vx7pKFgkQlACMJTgzAY5YQPZE7u1KPmAgKaOsVfG2s7ENzCfZhQ0c3di
	WkFgrIajyChEnfTspcrriItE+4UqOC+jL1WLjecZpIGqhGXA+Zx9qgl09MSKor9E
	hZYGf6eKgopeCdIpJPt9Jzgpac9kL56whT15miSE7otRt5ARHr+X1r6//AdXj0fQ
	gKKDwA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvja934k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:50:50 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso454132a91.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 23:50:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797321050; x=1797925850; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hzUOAklgnU+hNBq06dEncJ+MMCiACErk22FxKXIIk1w=;
        b=Ez86da4TkGCXWqpVU/CGjCqPxgifCsXH4A9iB48dHLIYVbIZZf8dZSV2ZXiqbUu4aK
         yi1U998f2ILG9weZSLXJuCHfYwFfUZ0TYI7rEUJvipNcze4VcginjgFtr5z5UCDlB0vN
         31ytk6EBaVPX8CnDqr1ioKyUaSTPS10/giQOQQmgfGkCVV29Dm3YfrK+YQgl1HAqbNu7
         U1kYeNEyCdTE/ig+mNL7S1XH7bOrrtGvWTxSatVpQ554JsSjQy3lsFc75UgYjoQnP70g
         X1R/mToS76RaR5LpdzdFt4mTWGeODSfLlmhTbMvk+qOBnpzilEDN9Llk7xwMWXtd/GHJ
         j5RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321050; x=1797925850;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hzUOAklgnU+hNBq06dEncJ+MMCiACErk22FxKXIIk1w=;
        b=Kc9lCToOLlVwyNW0GTn4mWtsLGGx+uvXE03ReMYQaZKm8yi6/hsAxB8wuoaK6PCoQH
         u66U1pZQS7WD3PuZtgl1FquYz3eV76Bs0RI+MAqBMXkOJVGtUebCQltm9GZDMA+BMv4h
         7amligLBiFMvO6wAyeYZVag/tRq5EAULVU5hbr5QLrjns4V2DPnrjuqnolABxPmSU4yj
         Ri6q0dbE2YvYGjBn9bpyHTmiycdIfIBHZqVtszPtjkIMPjsDZjaJDPwh5wjdNObAS6mt
         amHPdXJcHCiOD/oI2LtUGiwmUyh/miHwmiyCGC6iswwcCUck2H0BpYDqs1espnne9k/w
         vMAw==
X-Forwarded-Encrypted: i=1; AL+hErHSbEYPhz1U75/0IuwPY2qcgpB2t7OHsjYGvquboth4XBLQKNZgNFWr+dyDJn/cChu8S50CIn3e7H8A@vger.kernel.org
X-Gm-Message-State: AB4q+uGFwxXbTEOjLvK9srRszEydxmAjzdIAg0EJUbdRq1fAkPB8ThBf
	Mnj4UFBeVUCw+w0BqJZrGPo6vURkNS4R3NXoGSgnuNn2TzmM2GwSWkNWRnAbhPmwacDjIVRS9yo
	KQ08MEEDt8Y+06i8+K9YeBMFNmDQqEHZRUDfrRBiKajMdLl420potSRUmDwbQ/eww
X-Gm-Gg: AZFdTZdBQ9VtRsCnC2GH1iZhk6oNw+6gfIbmc+49n8H9zyTGuMIT9CaguAAwPKRPEyf
	/rJHxo7MFnfO7FxJMCdIvuQC6IpCWg9ReVP4cs4mdcE2nLFM+tkz1zSQuWBafUvAEvGXLNireCW
	a0Gq4RVWSzmkSBLfBmAt/hPZmyVHefLNe4Gv2Z+bWhhQJ7mRI2UVxStCT1lvTZuM33IZSIYrCTE
	+E+8mgOM+VKFFpe290dEoklPBcCXs9dJ438I4C3dSXQBea/opIQ18nRCAZkVVlsDrmHVoj8oWce
	vczYqnsGxrMmszNJLubzBsekyhkrhCpqBh6RmjQzzqL3NYK4raYUyj/RmCrU4iYKiyJvCSaVg2v
	EtOlXp8InpHWQp2tDGxm38mKDcgKsDy58l3NujYp7/VLSosUJVXYUoM6mF22pFE9kYV7wB06K5z
	YyX+kKNkwuLcX0
X-Received: by 2002:a17:90b:5110:b0:3aa:f875:3385 with SMTP id 98e67ed59e1d1-3b93137e73cmr1465688a91.26.1797321050006;
        Mon, 14 Dec 2026 23:50:50 -0800 (PST)
X-Received: by 2002:a17:90b:5110:b0:3aa:f875:3385 with SMTP id 98e67ed59e1d1-3b93137e73cmr1465662a91.26.1797321049499;
        Mon, 14 Dec 2026 23:50:49 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc421227sm13532789a91.3.2026.12.14.23.50.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:50:49 -0800 (PST)
Message-ID: <d2cd24b7-46da-4233-8a22-b5c836c88c4d@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:20:44 +0530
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
Subject: Re: [PATCH 12/14] arm64: dts: qcom: sm8650: Use hex for fastrpc
 compute-cb unit addresses
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-13-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-13-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMSBTYWx0ZWRfX5iRnDwsxa0gh
 cnHhtvNAxfW4pjHJ9MIoZpPc3D8Tkuyf/fpXPeQEBlvQ6odujgOKwoGHunCyMoUf9plTkcbajPS
 i5H6LM0x7yEoTCm6fwC1JhFIgMzmpns=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b20f15a cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=S5PiqWD8mzybs5rDPlMA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: fQXWWZZd3HmbT30YWKLudIQbBGCxoEXT
X-Proofpoint-GUID: fQXWWZZd3HmbT30YWKLudIQbBGCxoEXT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMSBTYWx0ZWRfX7FVpUFafNeZ9
 TaTfcOaP/mWE+2cQDnj87NU2RAl3MP2wuVMkhZzIEVLLNxD9IzR1eXhNcI/magtwjTx0LO0gaPj
 aX3/GU/hiZpShVNoyKnZhTbFhrUyYZK69o/nLaSB5VxC0WZ0vcGkyUZtQPYZj7G/SuAsop35ymp
 wtisC78dvh5WjaH1wEozTcun2wmMFLYwxxIytyAdtoLTBAmvXPpKCZTey4OLyOFcLgKen/ptJRJ
 abbuRAk6DNAg9Ui0fT30aCuxRuUmnFWPYFKbk/jRVPCwNwssp6n+vNT9HBFKhn1l5cR0BW3GxYW
 tVw//pMFI1aO4oMfk6/Vv1UIVDDR9a/TY5fYEx8ms4iIUlrev/3ec4BkoXjikqNptfjknPvFYah
 MB9JiFj1BoFVMEhUXN+ujjsegmewArYV4lU7kYV2hAkFH6O7C/oL4CTPw+Kg/QFdmB6RnTLOGc5
 kbgAnmkPmm3TxmP1yMg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150031

On 13-12-2026 13:24, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: ff2b76ae689b ("arm64: dts: qcom: sm8650: Fix CDSP context banks unit addresses")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
