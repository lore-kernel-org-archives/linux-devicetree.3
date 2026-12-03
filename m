Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308513;
	b=bKtNJ68g8fayw+dVDpuv4kX8x+tEqkntawZVTtt12Vg0idnwOogmSEf11bW0SHY5+zpJ
	 /lIA4uRykoZMnWshSXX9bDIT6ZoZaAUznRcY5BkHm7OjoKv8d+4gRaHbYEYEK+Xv9mGDx
	 o9l01FXCMc3iagpt8t5T6eDC1ZgI5RHpDUd3Jv282sLkZ79pe6E0u36NSis36kTYzI8xc
	 c8l8kKG0c4NZwZAFaMWo4RhTknYdopQAJFmA4lKVybjlMvpidDzyhgD3Rf3L5kpRFHp0f
	 LS1BK4yGjSpWXRlHCJ08af9oOt/xr915tdhnCn0e4NcJn/zWfyxoJh6Nbfvmo/SGVGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308513;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9ZGJZ/XMIJXOD+xtnPdbU8Ja1LzwNiw3UOgntqQGCaE=;
	b=mypW/fPEWmSwUnaTPOTwGqG4tBtSHlYFd74m2j6iMrKZ7YNuDE6V5zFipV7UoeVLspLn
	 b9wL7pFG47PYzVrz9dYqwLQtKHfH8tkRk4hHwVkNXfCGGbc+kPZm5x9jYpZU8Vtns/jE3
	 YvOXuzzNAo83zPU8ubQ0WW8//VHgRzHzp6xbc4BYBPky7grVziJ9Az4zKLPcF/ge3vu6L
	 2fTHEGoBXoygIiArHFOpxHAk3j5WyGAahngFRFMOcaOVuK08v5/fDQdqaO2tLPE4DVZRm
	 8Hxb+0lTZZDi+7hRpEkSZOSYOigpnKwwprVKwEkgGcNKb15sLEy7PtoBPfG3BDmehpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kgn6P9MI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QnlL2+Y7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54BD9606A338
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 14:35:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54BD9606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kgn6P9MI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QnlL2+Y7
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EY5ti362694
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 14:35:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9ZGJZ/XMIJXOD+xtnPdbU8Ja1LzwNiw3UOgntqQGCaE=; b=kgn6P9MI3qW0Zklh
	ltZ3JpbCM6LAaswOXSdMhDi+TPOHcEftZO9IiUZN6cNDLJHt8TOokiAxBG/1NFjw
	k94HBZjUHqGUKbIhk8BAh7pNoNLh6KH9crUgR0AKzjMIOsJppuc+TydLnb32DJal
	wyWgrcSDG5LSt4Ym/RSiAzwb0zcvoM1VyPVV67PbEsMR4dgN8ebP2tCjs+tUBACC
	AKHYd4M0kvdq+j/qAiWm/+pALgFUyWAeUoOq0cyMHDD8ZdXva+11sJhOTYSaDE8b
	8M8/X7AW5BbVgfBGsVYQfKt+ef3ZM00vHf42NgUaSyIPNpNYK9Rm+Pqy35O+h5+Y
	fDvtPg==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395j0e3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 14:35:12 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5edc82ecc78so715044e0c.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 06:35:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796308511; x=1796913311; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9ZGJZ/XMIJXOD+xtnPdbU8Ja1LzwNiw3UOgntqQGCaE=;
        b=QnlL2+Y7uAZI9cFqsCf+27bsdvucBwxW5tyiahSV2IzSl0OLzJczate669M5QAi2fW
         yV+hfYadPNy3t61+0MbYAhPA6oGqTz6eROqKxllvwm6Vb8TcPuW8FVPlVVgLzVTAFmXw
         Ta3IyjSuOonfMBXQdWDyTnJE3H/6JTX/uyAe4BjgxN8tEgwiYUcm+Vz5l6L/tgtoGWzi
         J3vxw4o5HhAXs+u0xBxSYShx9Svx7f/mRRgfYEKquKw6NnZMcaHbzzNo4giOW1+LJiMl
         QfvfRKRJJi5g2dvPAsvYPmWBuUhvnZeqXUM9OZon/gycgLyVJaOxgSbSJMabpZOzyUpQ
         jyfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796308511; x=1796913311;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ZGJZ/XMIJXOD+xtnPdbU8Ja1LzwNiw3UOgntqQGCaE=;
        b=1tlTTJ61rRG1EkdcMPUWvNlc6Q38lj7CYd98r/WTmIyvFj7fcff4pSvdolAxUTNp8p
         tc2OC9zJsjAW6aQn93kL+1qeIe3zvTKCMVc9f+Sbo7u0OsRnWAGS4saELl5zFTYVXzDF
         Z7h5tqjuoeVdWPJejiIUWEArAzIMybVipQ/gujPE79jtYp4/OSKKw+7Wd3odR5S2wK22
         zqi07JgJBUPjUUVWI/Gi1NyweqKqkYWdU/nhONxYNgEHEA27bfe9NEEp9iHrOPBNOHG2
         1oRi23C4YUVotozkEpd8gIUCQopmbuib9lBpcMFgrzxUW46audXrgHs8udE8v6WUxVdf
         D3Gw==
X-Forwarded-Encrypted: i=1; AL+hErGkyAVaQOPK/lOMa1L9B+PiL15yWvQ7gZBvXdzedUTxinfxOYScTQGTOUyxf7q5rn7yCBbidLz+Y2Zu@vger.kernel.org
X-Gm-Message-State: APuU4Z/2we7xBJqxpbTEq6l1q9L/Mcq3pzV34l3Cgg7OGOrWK3ZkvXI0
	81nf7N4OZygOXvKjGReJpSBeWhQ9HqcJU3fqpSY3DkqeAe9l492cnKJ+onjpi6s2kwYunGVwkv2
	F2smYPi5vGxb/njtcPGTxotyzOQzL4PyxJlQ/KMrmnmKQiDGENP2NV5eIZHF/NJuk
X-Gm-Gg: AZFdTZekDdb2pX4y0Rn5V+du7V2Jhd0EILzE2q7rO3fHSkLv/ptrwWMaSHdUUFwhoH3
	ZSAyW7zs+P5KyAvfTUGkrw917apmvN18+GCEtoTO+Im6RYhhdyyvU88gT5Bamw5A0tSgrKT6fTu
	L73Mo/lDct+bbODqO73GeSZ1UOv6IVlmZ7J4kt/uiFFH/M2E22C+A+pCc+MYe1S1YLhAOvL2ltz
	BmLPW0t2Bm/C9Pv1l5z+mJhsvuTli/h2x9DFMIppBWPZFj1LROA2npum8XdJydcs63Wntw2dZkK
	WnGMBd7jRFcHcZacluJQpnpT3CPn4CSrOCfnoy3QfMa/ykdWbpaEwGGhYkJPRZLiZmciL43exX9
	Zv83T5igo4Oug6NJ/R/CIe3LMdm8raOxAP6fO68hG/1PdWaOaNscdWx94AMFpIva7pS0MDw==
X-Received: by 2002:a05:6122:2988:b0:5e9:397d:b197 with SMTP id 71dfb90a1353d-5f00f7a3a64mr1388891e0c.3.1796308511502;
        Thu, 03 Dec 2026 06:35:11 -0800 (PST)
X-Received: by 2002:a05:6122:2988:b0:5e9:397d:b197 with SMTP id 71dfb90a1353d-5f00f7a3a64mr1388838e0c.3.1796308510986;
        Thu, 03 Dec 2026 06:35:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b003eacsm1449523766b.81.2026.12.03.06.35.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 06:35:10 -0800 (PST)
Message-ID: <74b41164-52ea-42e7-9568-e1e8be0b7827@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 15:35:08 +0100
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
Subject: Re: [PATCH v2 4/4] arm64: dts: qcom: sm8350: Add camera clock
 controller
To: Vladimir Zapolskiy <vz@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Conor Dooley
 <conor+dt@kernel.org>,
        =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?=
 <u.kleine-koenig@baylibre.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261107173621.3538964-1-vz@kernel.org>
 <20261107173621.3538964-5-vz@kernel.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261107173621.3538964-5-vz@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b117e20 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Tm8VFhQjbRRl4xH2PoUA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX6G36G6A9O5cu
 X2arJr9b2YyvozhaUXeh9DYlrks3ZSjag/JnYgQ3AGNUeA6j/VaFoj2lzZki0hWkSBXiGxt6Cix
 9YE0QtJb0KF/1n0xJLpn394nZeS05qXl6l5pcrHKC2+IDk8NQHYxzJRMJ4cEtZtHRcLSeoAzL4l
 0AbWtTHHb/FKcXtX7W4m1y7CMgy487WaPymlOFmjbixawJAwLHbOnrezHV8oUAQFdWK5pt1T34y
 zE3sbQLNqOl3no//FlypZJg5eucEMvlXTiGk5f/qORjZTcO360bcE1UCpBs6TnJ58XU11s8OEKm
 8Nl8eJlt+2J6wb0S7VicUYyXq90ojIegt0/CwfS6ncMkUirtEi9B/GLMT/QJ9uH5zqI5P181QmJ
 G0SyYCjVsjQQ9d3mhWJVLKFKf3UVrVyMttAbFWDQ2CLAH+3yKi+pnZ7N13neakH0Uhn3ozbh1Qs
 cyMHTHSvO+V+FwdfuVg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX2g+3Yw42gMlG
 +tHKFDj0cdkH6nOkO1O+L9XoGY7iwes81nl9p49CN3/YQvXpQ4p6plUSqCAGjetCs1jrSpQQ528
 esJGlXm44hLaYOIJAtTnREvINPEETlk=
X-Proofpoint-ORIG-GUID: _thYYTVf9M9rablFE2dsVgwWidbRMoNO
X-Proofpoint-GUID: _thYYTVf9M9rablFE2dsVgwWidbRMoNO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030057

On 11/7/26 6:36 PM, Vladimir Zapolskiy wrote:
> Add the camera clock controller device tree node to SM8350 SoC dtsi.
> 
> The camera clock controller PLLs are powered by MX rail, CAM_CC_PLL0
> runs at 1200MHz, which requires SVS_L1 level of MX, while all other
> camera clock controller PLLs can run at SVS level of MX or lower.
> 
> Signed-off-by: Vladimir Zapolskiy <vz@kernel.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
