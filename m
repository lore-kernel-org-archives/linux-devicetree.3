Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957360;
	b=hrwmDYql77VcKFADsq8I5g19ktC3PmwO7Y/O7HYP8lk+D+qzZbqnNz7BLEt/mTgPZYB2
	 vdVZ7FvfQhCAkQy5TuEGb9AtmVTgzAFEkAwSw/oFLm5ZoSAYXL7nr66vvGYCRWYQPYwBK
	 GOjFN8nRTnEvpJ1iKfPOZAcGnTAslSLF3yn/UMXGtAKRylVtm1tHYA3RCa60qqFTCqtL/
	 ug18isd+X8PrTOqo5q6fTyPKMplqXnPJYUISpAUlZwZPUqR0c7/xld5yR/bqXlh6PNR4R
	 Plv+/jPp0Tsrgdhc7iYsiUnoUbaUT/PL0njTO6NIGgijNL8TZ8+ZcBqnoxyMzvSHhEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957360;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Y6cdlKLsEegPBO+fD53rgECqK+2jwnl4uGi9BFKKtyI=;
	b=G2/xRFZwitvfzNOW211cnO7wtM/MHWiVp3eZYHLFLmdOw4uWeuFigO73T183UNCQ64Jf
	 GYeBisQp20vvdNDTUCW/7oQPg+xxYxmWqPH5q3elo4WS1syUFsuO2aIrXbBnuSAd5BnX1
	 NElweiafdRLEWAQNHCCqUH5l+ygjTm3jSXHDaojLFlig7HLaeJytGb4orqxhzkErJXkO6
	 oAa8A3u/5U2ciK+DBr6Egjtt+TcixWieCgYjZ6CXrwXw8cgnNqdDqt9o03q0cfE3wTojz
	 A4LsFLHB+LwlxVPrvqMMrAwO0nsJpjiMtqSECD42GXT30x1i/G9TwV1imcWFoTnL3kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iMnunJw4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iHGigiHk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB254606A334
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 16:35:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB254606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iMnunJw4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iHGigiHk
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMF6NSk3584552
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 16:35:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Y6cdlKLsEegPBO+fD53rgECqK+2jwnl4uGi9BFKKtyI=; b=iMnunJw4Ty4frJr8
	G7ILXIheQT8IDYcxAr6eTE3ajnYG92XtMAe5Pwtxeypu/LcvZeuCEK3KhijwA77c
	acnByp6VHDD9IlGmZ7oriBmJp7j5nAYDm8E8gmgLqLX7eSIyJIE8If84ifkpigkM
	K0NP081+TcpnmRWJweI7EnP978wS0XEURbTT0Hr61oaL9A3WBGUlXyHChsSt3fpl
	CmfUx/i4wHeXAaCKmczj6VyeukDYhCuwfOE1GxmhKINsPkO5j0QTQXNoHxh8T60Y
	tFE3WfBwfafWOfOPWmRgznyLhoQKBqmJEDZyzsgNaIdOQARXUZt9GFGkdJeOuVA0
	BfRLUQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujb0ahp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 16:35:58 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f76729f505so10585915ad.2
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:35:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797957358; x=1798562158; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y6cdlKLsEegPBO+fD53rgECqK+2jwnl4uGi9BFKKtyI=;
        b=iHGigiHkMpcFdzCDSNuqQCW9aUl+W3igZoVikpb0qNaBMcUZxl02RwjRuhDVgtKrph
         8pGabQE5PIyxzOz7iwRePavuLXYZrzv5KyAkOV+kelCkSr0SeFBkxBCf7P6P8QeBgEm7
         vZ3RlU9VVwyQHjnuojUX5DT8p11U7KBC3WyTMy/RnZriKYM5QuhsIaT4eAlLwEAQDXz6
         g9Zkt6MMt5NnmSSDX3rlCqrsJZ3FPseuumoYugP9cWRlK42x1zDtpfY+bT7QrC3swR7F
         b2h5oAS7yorIPVzynYwGg8WbmSli75ZUYJoOtdqcGK5no7ZQMqjMmwXoNnDpuZfYJgJv
         8UOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797957358; x=1798562158;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y6cdlKLsEegPBO+fD53rgECqK+2jwnl4uGi9BFKKtyI=;
        b=ZRTAKXuJKltB7L5tNAAyhtmOPgaCtIMpqStiPS94WcLvNZMyRCnTXL3caeOe7X4XCC
         w/Zm94XWCScZTZXVFBC/F7iRc03OQqPVIMywhOXFe8dBOQC4JUAtJwkEWDLqaKxouODr
         zIQG7EoyoDLUwfUFV/Hz/WqWDUgpDOTPIWcni5u9y3LL/OUmS0jqw4wvotIQ6odizg0T
         6kvstiLY1JvPVhcfBzjAGW5SCxg+ialWTucsrDKtwEFV5Nb3ICLI/Q3c/F6ehEV9fbVI
         QAWKjq06Qo/Vh/57ddjDraiZa8l4bUMjUUYUj9cpCkOCOkfqdz25uSKbL6nz2Aq7E6qV
         ytjQ==
X-Forwarded-Encrypted: i=1; AL+hErHej0fix7QauxWccNnBp2sbhIb05EQegEiLP3BPe2BAzeuAEGPtKqJAsunWq6bV+TzKdNqjJKu9XHUW@vger.kernel.org
X-Gm-Message-State: AB4q+uHgA96DHhh/6wKPU4/5dc26rX5bC1dZdhWzuYypz3PjnUIbcMXL
	rSVBLHKeQqS4OnozIgx0792GIp8VNWSfuifR0FuX/jI2/llEtxDVPObGy4RIKqG3sXgmz1PrFsH
	2ie1GXzHo6F9+FDd22amIGh7SLEKum8Kx1XMxHcqqo8ChGP0BN6lCuney8fvNLdeV
X-Gm-Gg: AZFdTZeuvvi+qrLxnvV8wHiu9JlFlfkVQEaFVZFy2YEWybgz2teNWPwxS+wF8ImalIg
	GKu3rVHNetCaqd9jG15Z8JoF0rmUuxxyfP9oz+tuLbURiBS/qBzHBuqWC+sH/Y66q2EJA3yXHAE
	5QGJAwig7a/cH3J/Ll3PZZiO9qsE9+yiE1kRXHpwWmhXvCHmnR5H1MZdMXxawtmt8GNHiONn54w
	ZBA/OC9w4ETy7SxVWgPtPkhuAVOQIFJZduA9GrrhWESaBh8GulUKh/W2YCbBIlSoJtJsp2erIbJ
	ALxicyto6ncdrr1r/9oCFjUmal+hQtrJibRtAN/JPR6m16lWj6qv0ikhC0hGZIZTeLkvCdYmO5z
	OOraWsecivzGS1+lZCCck3iQ9p+mDjia2VCCzS5mQyI/BtoAOI8AXndWbS7seDxYNiVbjiBjk8c
	xUEW7MO/Akyz6XaxSg9g==
X-Received: by 2002:a17:903:2301:b0:2f7:41d6:23a6 with SMTP id d9443c01a7336-2f772327f91mr23798075ad.41.1797957357590;
        Tue, 22 Dec 2026 08:35:57 -0800 (PST)
X-Received: by 2002:a17:903:2301:b0:2f7:41d6:23a6 with SMTP id d9443c01a7336-2f772327f91mr23797905ad.41.1797957357068;
        Tue, 22 Dec 2026 08:35:57 -0800 (PST)
Received: from [192.168.1.9] ([106.222.231.138])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21297asm18555445ad.18.2026.12.22.08.35.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 08:35:56 -0800 (PST)
Message-ID: <b36c252d-69a4-42e7-8495-b3bba46ebc58@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 22:05:50 +0530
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
Subject: Re: [PATCH v8 1/3] dt-bindings: i3c: Add support for Qualcomm I3C
 controller
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
        Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, mukesh.savaliya@oss.qualcomm.com,
        linux-i3c@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261221-i3c-qcom-geni-sdr-mode-support-v8-0-592e26a7bb26@oss.qualcomm.com>
 <20261221-i3c-qcom-geni-sdr-mode-support-v8-1-592e26a7bb26@oss.qualcomm.com>
 <20261222-glittering-chinchilla-from-eldorado-6e5c27@quoll>
Content-Language: en-US
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
In-Reply-To: <20261222-glittering-chinchilla-from-eldorado-6e5c27@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: vC4oTTXCizKYY4XkvQC1ttpswwRp6vC4
X-Proofpoint-ORIG-GUID: vC4oTTXCizKYY4XkvQC1ttpswwRp6vC4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1MCBTYWx0ZWRfX7nAJ8z+3CQyc
 dLpsIs8Ek1baHfCndkxGc4G9BzJL7Kr/WUNCDX8xilH0qZNLHRhS9VElbyqzNdR5lU/2VXTAHv8
 o5b1uV344eBqyjOUqqFwn0e5gvAbHdA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1MCBTYWx0ZWRfX3z7+LYRsxYjg
 nn1Ws2N1BTmsDxPc6XR6HIM2A0kWO8igCP5/WbRBageEGP8zJX1AlBsf3BOvyNINNd5cZMBPmNp
 eo3qWL+ZDAX5ERQMrVlqkieCVsWAm+iY3n0xtVBZ68aYGgQCbXSlU8IRgo967BIWiCzKB9QsJ2Q
 u7AcdG8JPeEK/xaZA+uuUjMJrZEYP1h5HMVLa1S8CJ+FXqea6kdJaaS3k6WmLGjbOzqxlOAGtH7
 a+SFOZGLNIhZGpOddGESKKUU6j9VUkchFko+77/nckY9HJx/DB75dULJKAi4+VZsDmht82Dl321
 zILelp5VWuDwNBuy3LQiwMSMgFcSFUSsnKUhzklRYw3dfVEEJIL9UhuSRz3MN1u9MfCEqeCLgI7
 0bHHXTlvZEJL8kgWDpBdR1yaJwmbs/Wr3ZzYEWv7g8DjhchKkOQ02aAPkrGnNPLudcSWQjCPH+G
 daoh8Zf/3MCDPllwtJw==
X-Authority-Analysis: v=2.4 cv=KKrPn1Fo c=1 sm=1 tr=0 ts=6b2aa6ee cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=c3rLT8g5qVy6DGLczvto+A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=4MzuqnXuDWUKXF-DoV8A:9 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 malwarescore=0 suspectscore=0
 impostorscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220050



On 12/22/2026 1:36 PM, Krzysztof Kozlowski wrote:
> On Mon, Dec 21, 2026 at 06:49:29PM +0530, Viken Dadhaniya wrote:
>> +properties:
>> +  compatible:
>> +    const: qcom,geni-i3c
>> +
>> +  reg:
>> +    items:
>> +      - description: SE (Serial Engine) register address space
>> +      - description: IBI controller (IBI_C) register address space
>> +
>> +  clocks:
>> +    maxItems: 1
>> +
>> +  interrupts-extended:
> 
> I don't get why correct binding is being changed that way.
> 
> Best regards,
> Krzysztof
> 

IBI_C initialization is required by QUPv3 GENI firmware for the I3C
address phase, including standalone SDR transfers. Without it, SDR does
not work.

Earlier revisions described these resources but did not initialize IBI_C;
v8 fixes that. interrupts-extended is needed because the SE IRQ uses GIC
while the IBI_C manager IRQ uses PDC.

Thanks,
Viken
