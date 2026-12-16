Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423085;
	b=C1tplYqIMKlieeJfJYoCrwC8EV5X8EdxCMVp4rJYK1B+hOoq9VOm9v34ERauyt2PEE9d
	 9MQeQVYv2a1JR9EzdovA9KBnwFHOID3f8wf0YmbK9gvc9OtdDHi5DrqF2A4q9kor1+8WG
	 Q5qSHJTkMxh7F0TqbWnMSBV43FzOoYFB2yYEoc1zRaUl5fh93+XhpOzaLheVpMRK4Z0PA
	 uHPriSjGwZe1QhKqfPBC7BHhS+/1eoclTkKW8eFv8zsphKJ/z+eMQjXH9FNkVG+Iw1lB6
	 wo+54oirkC2sI43W87VKFxq+L4M2HtlMoMFpP7EAJa3JtnGQuiri2vexrnGgHczEdCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423085;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pWf46EtI998DIfJk6yGYGhPXnUAS+z9+y+ng3PEPXck=;
	b=U1s83nnNdamODY3/E1bjMbM1GMhucWJE5jrOU5y8D6Tlia/mbIwWYZhUHDM2DIFoJUC3
	 k4pMfmeyaK+jXBXPqfGdgDasLJa46bVPzrNnZIKYV6Qh5bMYqoKCxrIWrTCMSx22EuSyJ
	 sI+PguOcy3JBm7Zoh/4UaIEPGGgPbwKSQZt0DMOnrOjqdzXZmGjQ/zGhXs7ylMj7U8B/S
	 1cxPqpt+8TXqL/RknlMsXBq70RmVvCkq0+cs0EqcTdthricX2hEiupTJu2WbogMyzzGLu
	 NJ1P3otf/3ROH0c4uDUvYy0e997zOr+a8gfoJCAmrpXO6IkCT59pPKNPdvn0cRZWbbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MY2wTcb1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iyc8x3js;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E7C2606A329
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E7C2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MY2wTcb1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iyc8x3js
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbE5L3909878
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:11:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pWf46EtI998DIfJk6yGYGhPXnUAS+z9+y+ng3PEPXck=; b=MY2wTcb1WblRu+0+
	CLKIN55PgAgAeqhQsUnFkKxll3q4D5lozZBZAX7pnODhucgwsWoYYrljLR57MtMv
	6aRBRZ3tYovRVp69PetGalTAlaJ/CBkLsKr5dQ5Hr2wVhBKkifu12C0FNkJW7rzR
	bzLkQ86qg0w6p6kW1lmK6QvYe6RH6sssO0S/x9shbNPDCwiviscV1P6sNYzHF6WN
	WK/3dgstXJ0vzDd1QouX/WBO+k319vFwwPsNvgGEMmqPtrpTP5NfynEOAk04MEJf
	jjDLYT4rbLAbtjDieiuuqMiL0SgtAHJl+m12jbFyt+2FPseR9xA+MtrNbp/fgmrl
	oO0oCw==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh2mbf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:11:23 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9a17ec1fadeso12481241.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 04:11:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423082; x=1798027882; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pWf46EtI998DIfJk6yGYGhPXnUAS+z9+y+ng3PEPXck=;
        b=Iyc8x3jsGYPhlD7mPZp8+YGyoFykhEeZVNqTfFSVCpDWXaYvHFHPWT9zHnov1dyZPu
         hVIxsuMY8o97dMTWdtrdLCQbRGFLEI92Elesc8nkN9i8vHN09JVYpdnkLJN9EjPsKFWT
         EJn9gnBxs3yp1yfYPhAboBiMGs79v5ZHfPZRcVxtdDZULgo8bFI10eqA2HauZU9M5xDO
         bkLrtuV2kOEwNYGK6sW9iP61Se2BefNwbTjclUEe/4e9hxkQ6j8TaaPEBu5xBPrUU8LQ
         nOTV7gEZR1dQY3A9Oopxl0KATyfY+NCGRbL//9qVw/TlpL1IrBZjqHtaPD58SHg+2aUE
         5cQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423082; x=1798027882;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pWf46EtI998DIfJk6yGYGhPXnUAS+z9+y+ng3PEPXck=;
        b=fFKcHoIrKuC5n4nJVL1w0wyevQj0EEqVt/c9xpT1OYyAAmbIIjn0H+YG/JyqS7B6VS
         oEZCcSDZqrLxBCYTFucBGkPrzOqyoCJLkZ9jQwS2U7DkeCGD7auEwwZ7u/LrN0+rl4Zo
         spdHXBjrRlQioKy5HY3B6lFC8qtB/4FIxGTOA+/o7yCL9sVq/J0WEAg+WIyJgMzv5mGA
         a+UTZYF/6IkOyKrhbrSw8a0lmlzGvLHqUtoRCFwaeaEzNNujHfsYZ//fHfm3pcY3UmKO
         cwaVor9SQpUoLKTk5iUewp3nroj/oNv9m0p5QrAoNlbf+RQyU4k1npZ5e/DOK2iGY+PB
         H8OQ==
X-Forwarded-Encrypted: i=1; AL+hErE0sFshwqvCNgQQ6m3fOtTN8wY+PZkfrRTasb7qB43zPobzld7tCd9jNyB2UxVacARkvYGUUUxrYM4s@vger.kernel.org
X-Gm-Message-State: AB4q+uE+X0LLapqECt7eaXg0DaPfCCshQks3hECxuArj1od7+qDq5x9O
	vQy9fE6VlwoiOHaE4s9EdohLFKulMW2rze07dk3eW62QKcq3UX1xMYUBV5FAtL/8tLmsvLtKZ46
	8dc0a57eor3TqA9/LJhjGi+dBrhOW6gYoaIGZMm4HVYwbWZP0+lW38ezCAAJ/MiFW
X-Gm-Gg: AZFdTZfBJG2GsRFEOrGH1Pkk2oUFwLKK5RlMQZSQ0Ji+/zDaK5O0scqESxFpeC4nSwq
	4YKDF40cWLkO0LpqG6mkBzkcy5p0Zx4n8Yk8ktVJl3K1tByvMCQs3p98A0Qb1iV/59UeiKUXqyW
	l9o8bpV9Y8p0hcFWBshdTLpRSwMgt7drmuavWB/KIU8dYCnDbKOAuLCHgxcbWH0enmV2PZpvPqj
	pCM+4+xX21Zjhib8ahnPa172zpqJ6RpfVwqCaWxtrR7NgF+utTHiASGky8M/hPgYKyNNGTKRx56
	vCzzzGT2U0WbjNxBjkLYOw75ovAb+PUuculP3YEjD+iwS+AE9J65oqjehfyu9inABwiwO41gVQK
	X84HuH8/1pGJx9lAuzlGek6gj02E/AieCc7jstZAlmStT2xX/AET94p2vdj9I+WVBe5rjhxNOFj
	i8jMlUyQ==
X-Received: by 2002:a05:6122:6c19:b0:5f0:3828:11f with SMTP id 71dfb90a1353d-5f1ab4014c5mr1343852e0c.2.1797423082331;
        Wed, 16 Dec 2026 04:11:22 -0800 (PST)
X-Received: by 2002:a05:6122:6c19:b0:5f0:3828:11f with SMTP id 71dfb90a1353d-5f1ab4014c5mr1343833e0c.2.1797423081823;
        Wed, 16 Dec 2026 04:11:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cad1e1sm73569566b.5.2026.12.16.04.11.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:11:20 -0800 (PST)
Message-ID: <7bb6883c-4ebf-4487-95c2-56474a87cd61@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:11:19 +0100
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
Subject: Re: [PATCH v2] arm64: dts: qcom: msm8937: Add MPSS remoteproc node
To: devopenm@proton.me, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261212-msm8937-mpss-v2-1-f9bff8b76f5f@proton.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261212-msm8937-mpss-v2-1-f9bff8b76f5f@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: x4-LMwdYOTTazjiFZrW6pbyA48QS4fIh
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b227feb cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=2W-51tZ6_LMShuiSeSoA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: x4-LMwdYOTTazjiFZrW6pbyA48QS4fIh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfX60MQpLSQHpi1
 yN7Phz1HqomoW0VoBXQgDvqcIhvdtMYelpv81SFkCfsdVJzxQ2A1gyMASp0eW84ucs8df1yDhEb
 ZwRKhg9Zhn80H8wAaf0T8KhVTfIEA2A=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfX/IDYYQqLpmji
 GAE8QMF0yBV5/3WOKeZuUZiMCyA5TOIYa1zazpsSsn5w5TvA5Kb56ISyAfnLyy+vLv5VvXWkoUs
 Ijn49nML3nTicER6S7PM8d18zNLdRh7pi5ZTiP28xvvPR+7qLGZynTo/9ZyPrp/T8qsLpYyxa9z
 +Qh1KOveqg/gJjcLQ6KSQh57OmlInjuI+gB0CHXxOs4aGdX9oNCbAFrjg11Yd10YBxVNAat6Jyh
 o/Ruh5YdcNp0W1CqCVYIg0+W0WWzMVL0JnRa1rye8djh/eFofOmetkQri5ejW4UgP/2hJ9goUYs
 /dINwzt/eiQ7Q7cq8Oe3Nx3dOruxiVRxbtzJ2xioUSvQPjKR9u8MNJKRyfg6Y+DA2MQ3R7Xr017
 1mvvKf3q7YukYH6+x2BF5H0B1cC6f491iJy2FLCQqld1Sbfna3daIpe8j77GW6wygenMqPtd+l7
 p/Mh+D5FXGi6uqNG5Fw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160048

On 12/12/26 8:13 AM, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim <devopenm@proton.me>
> 
> Add the MPSS remoteproc node with its BAM-DMUX child, SMD edge, and
> reserved-memory placeholder to msm8937.dtsi.
> 
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---

[...]


> +		mpss: remoteproc@4080000 {
> +			compatible = "qcom,msm8937-mss-pil";
> +			reg = <0x04080000 0x100>,

sz=0x4040

> +			      <0x04020000 0x040>;

sz=0x10000

Sashiko points out the current sizes cause an OOB access in
the driver

Konrad
