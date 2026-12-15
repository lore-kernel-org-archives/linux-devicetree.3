Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326829;
	b=QB1iZZYD3C1bn+pqHgE4SZ1KOudLRn8iLlm3XE8cT+HkMrHRGSlzyR2rV51CKyHReYKl
	 9JtmkYMhke+HLh10T9uNzbw/wE+N07a4i52wSPQd6EGaQWXRK26iDi6g/xz87NHYlKxY4
	 1zuBj20HC1SdvZHOiQLDdpK4Wx8IUh7bbRo6MSlNICoNNX4V/Xtzt+BbEj9CyCGYeGG2w
	 cw/n/tKBZ6dFJ5QqwRCwnJahG57/Gsu60WrfQICtEyGXheMM58xLV2cb5XS6yEOF4IAx7
	 wEiSBNh6/zBsmSmjCu88+vibomMGeHPQjde3Gl7v+wPz/nDrzrH3H01QUCW5Fm/dA+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326829;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=p0GJOhd9rVQz2PtP7XSU8TUOQkwwL34MosaJbBJnTyA=;
	b=Q8ygsrPe3GhPlxZ+pbILGg6ym6PtUf1TE+mHgpzuvJDicMyF1Jw0dgl8xYLmrE2dqJjI
	 aw7H7u/jNbMr8c5f+88LCimomTl6oWPf180wolz4aD7lICtg7BpO/VD6xnWzyoZC1v5wV
	 +zQ9yyRKUireLcR6t8zOOQpy4i/GiG93A90VSG51UtErusHelq6d8cakRVfrbZQl2aE7V
	 SYRfEzj1SZQV0HQPeE2szy49Aon/3KSzW0xA2YnAVLp/C2A0dQTe58KSoRidkF/nO3smg
	 NLX2vuTWks6LzdGKY+zyPAqTcr7O3BrPIaxONr8qjzbLnMzsY0NmA/TUSr/MSIh3O5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DtBpXbpf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V4+4xjsB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C4C1606A322
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:27:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C4C1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DtBpXbpf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V4+4xjsB
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9Ie2u2170136
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:27:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p0GJOhd9rVQz2PtP7XSU8TUOQkwwL34MosaJbBJnTyA=; b=DtBpXbpfaxtdgFO1
	8Ru0Oo53uZXV+mTQe8ZvpMfMt6RZnVE6j2TF+UxUgfc7RSzwSRG8greuA+42lHYq
	BPTJGKIxumTxHV//z172f5Ys5rkjkc51CmLsW0Xrde6ROlHJPO1m56ExEql6lJRs
	i+3B3epBTYf+tttZYFkOAx9C6ESfgVYBfj8PTEQKctm9MMk2+wiLeDQ8f4sT291O
	r9pXIHdcmxQOkTujquhulG7QYNNLcKGSXQ12KOYpTaBUWDCwmBW3QsgMF7UCJrC4
	3nt9epZHS6xWGazV2bWxNnKwIEhOGdPcQ0OaD/WrP6gZ8kaFkMoEL3Ao31pDv1WH
	XTNM4Q==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvja9hd1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:27:07 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso1329711cf.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 01:27:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326827; x=1797931627; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p0GJOhd9rVQz2PtP7XSU8TUOQkwwL34MosaJbBJnTyA=;
        b=V4+4xjsBZ8rXoLkZ/B7eFLpKWo7HUGBl2IFcfZrNBg/8hAUtEE4HBI0LaX9b6FK9Rw
         e76v1mhzf43OQP+nbYKIOr6YirWVFLzSAaL8ZdfkvuVVuJLEGYe+klYrvtOKFaox4Dxy
         YmfsXq0LSrBCnA+X3A8WGBquyxAGhZ2FCUJar/39jbD13Tw9/1yn4ULdeh9pMEbDmePb
         qlFxoZZGfnSe2/1Hd4j32Uo/yRHGyRXoDSWLix2J6h5lyMS6sp7S84IiUU2aP/jX7ZS6
         poeSi4SZNaNFrbZATJhTLQnVI4YGrtm29t3gMdso8e6mprAYqO/dBqa60F0fMeL25z4k
         4pHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326827; x=1797931627;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0GJOhd9rVQz2PtP7XSU8TUOQkwwL34MosaJbBJnTyA=;
        b=zvTShw553hf/cCiLDqZ1w9D/f9IqgYhJ6KfdVAJRKh8fB6uBEB1ObZq6JeKBsfQ4K2
         qNJVXgzEjXWjkZEsPqCc6m2dG2TRPdD4TyLF34Ck175L+q2rQeWnBolsGy0Qb3ha4PFl
         3EzXMNvaDVj0JHdSDwt/0t/GLjxLTLwjFmXaLqpW/VgwSqX4JS8i4pUXfn0iqnv01X9H
         CLEeyTY4fbbIqcJIe623AvT+HSBRkkvkE97hKwQEfbYICVc/DPOZMZGIzP5nDEYVtx3y
         0rw6E7OHslJ4WnEzQhUvdaR0RnaHkC99Wgn0eO2CvvavWEZcL/lgvstvC13ErdKxU0pc
         h37g==
X-Forwarded-Encrypted: i=1; AL+hErENhrdJBvMm8GEh4sF7l5MyLReSptxdemhb51rPtaaSr6A1OkiexKfk+wr/3fOlWxb5sxVYDmZ8pjr+@vger.kernel.org
X-Gm-Message-State: APuU4Z9qUOg98NQbVO5sze/IrnKLIuezVw/+MWh+RHWHDOWDkCO6UZcA
	uoGasOQV/0z2wZgsfjk97Z/wTV1XWoo83UrkleRUIOZzwjRyCTIBMKlW3Q8mqbcTH3CpNoPmAQX
	Un6H18UTAhCt0X6wLbtE+UdPMZvN4infqyfYwXelMWCSdO0sN/xJ1HvUW44019oxp
X-Gm-Gg: AZFdTZdjmqafnVHpBaS9ikuj4ZLD7+Z5Sop1Ta9KhYDs9C02+9e+wN4XnLFB4qLIjLN
	IiP5sbXxbztNNJWtAoQLCOrViZBGJI7iw9SxtCKdUTieyVL5p14CZk4GGlPCs1TbFQIf6yJBMiP
	RWpt45dwmXXT9T/JlX0jFArNr66ZLbiahjawbg/mvmHat3I8S3ielIvwDk3eZ48sj+paPcecyTl
	8BYd7q2LxltI2m8H0ZH3pcZi6oxBa7upewFYei5UbnQkmnq74A/+ZtsTaFYnOci9iE78LdCSuhy
	Bjny2zpbm4Hfb1PtrybyoVeLusA8gRhuyxJaSpVRcyld/l9MjhR97jkCC+DnIxmUiioXYGfMlkO
	xgYfLpKxZeQhBK7icZno1NbAvzZvTZp1+tNVMOyVwe2hSwV8Te0BYFPTLlAoTX/mMwNmZ4WU=
X-Received: by 2002:a05:622a:17c5:b0:560:32a4:1c46 with SMTP id d75a77b69052e-56032a43d83mr24218501cf.2.1797326826800;
        Tue, 15 Dec 2026 01:27:06 -0800 (PST)
X-Received: by 2002:a05:622a:17c5:b0:560:32a4:1c46 with SMTP id d75a77b69052e-56032a43d83mr24218051cf.2.1797326826308;
        Tue, 15 Dec 2026 01:27:06 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d3914sm35863466b.69.2026.12.15.01.27.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:27:05 -0800 (PST)
Message-ID: <55bfc221-ec16-493f-81a8-645ef0eb402d@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:27:00 +0100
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
Subject: Re: [PATCH 10/10] arm64: dts: qcom: sdm670-google: Enable fuel gauge
To: david@ixit.cz, Sebastian Reichel <sre@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, phone-devel@vger.kernel.org
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-10-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-10-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfXy8asRN1G50zf
 HHb0AJ8VyUkyHd1hNB3OHydqWCYiR2oc8ugLG3fdx5QBIlm5+STY+jcfoVjOnecDnDZgfiRnL/T
 xBHCoCZO1APTDQHUt14yNksBWoJHadU=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b2107eb cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=IhuqfWBl6p22UXEeayEA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: 7Udp1wDUB4_Bx7f7N1ItZ_J4YemhCQCb
X-Proofpoint-GUID: 7Udp1wDUB4_Bx7f7N1ItZ_J4YemhCQCb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfXyJWBnkDFm9+c
 reftOxwlchLhiAWgi+CkI/raWHPNKWDl1yL+/KXYZ3DzmnMVPj3t1fNRF0PwCmfxZxTtefMTxqx
 syVIyb6x4ixKMX/dBaFzW8K6Vko3ONyJUxNzqivROxozEJfq+ILZxNCDQhk3mn7XFEcFQVUB7rN
 q3tRofwFVVClvxucS6HzeNwryC1ZUV9Bk3glfvXhrdlFpCzHeSzXuzsbsyZK4qLYh04raec5QVz
 6Gt8wyLhEmjhRNBE8oOV74zAwrArtygfl+/iV0BEYD0Hzizpm2xPFfDb0l110T7P4Ko7f8k6ts3
 NKpPc0ePShQfSz5IxsZxkr3g4cIAX0ljSS0OxNFR2w5WBgu/hGtBxZwwD6VVDRw3KTaopQE8Z4W
 pP5ubLcfq3Tns1TER4B69Uo66b0zN/SHpWwfw97yYUvHOD6OS5xi1szXeajBniaWdopK3nfQ5m3
 ieqP7BZtRQQiLzfd1tQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Enable the PM660 fuel gauge on Google Pixel 3a (sargo) and Pixel 3a XL
> (bonito) with their NTC thermistor coefficients, BATFET current-sensing
> configuration, per-board charge termination currents, and JEITA
> temperature ranges.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
