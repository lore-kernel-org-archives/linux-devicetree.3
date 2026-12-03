Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304863;
	b=fqobFnKxctnSy6Pi4x9zIG34HAsTy0ONBQKL1DtLKZU081eApPYtiTTuWhceTFDA2x7f
	 v80Oo+w4OOEmw6PFWg9JPdivWTz5O2WFV6SxAvg4O3YkVs7mSu3DlBSxpqN/x4xFINoyy
	 o1oEwkF2pw/9JJpJW0q2mkNdUNh/k7B+szYwcFte+qyu2wrWqHT34R3Bin3NhPuD5Q9oW
	 j2SItc1+gAan94kwHWiLqI8D+gSztVl5X35XVIU0jBcpSTBPsXSkpfIkRrCJOSxAhZ15f
	 69m4Z4HA33SZoCcBZeyIVRERZNSH8nxwgIZ54hcCJKOn641Xaab9hL7GIRBnpsgkuLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304863;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=B2qudUDtgZRCGAfZy8039MghWJ4OtGZrW2nG5dMOO6s=;
	b=M2PPe8OcYDs0T+btodKMVWKaNTTJZzpGiRtH/qSmjI6NFmwl+A9TtZpamxhmWVwknmFM
	 Ohu2K8oeViKjc0ASq7ydm4Q2jhYgQ93rq5WeclixsGiMH+Bj9c3rrmZa1goBI8msymV7b
	 O+ShQ1EUrbYO3NGXujs/ieNyZ3DBkpts/EVepEpkODC1vjqgpbUspPwk45QYgoERxnLIX
	 yrWrNIjHcqJQDT0FhBk5KUHtl/mNjO6zeWeQhOCpGw0anDCdJ4S+CQ7AW8xsT5vUWnGYJ
	 Cnfn/YXwSuYD5AE8i4B6J6x+JgkS36/b01ERVmUBofjiidwjgKd6fGVaLjhTwNbSKdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cz0n2dKb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ghpgF99u;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98DEF606A32C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 13:34:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98DEF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cz0n2dKb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ghpgF99u
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGIY53730451
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 13:34:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	B2qudUDtgZRCGAfZy8039MghWJ4OtGZrW2nG5dMOO6s=; b=Cz0n2dKb8Epjlw86
	lRgvYhNM5V6Ywt4GV9lGwK8VHIrGWl522z3p4p0FpvC3Mw2h6qxEJ01yGVVlbvvT
	IbXY3sJ3QGoSa9Uvn6dSLlgNYPg2hOi6SVrd5wVez9WOdJg+EBu/t62IrwTQUU8j
	ALMeS3i9ep2V5zvkvtdrOAfDpuKUUNH8KkAqsVJIFz3HSn3+vnll1PXs921OW4Jq
	i0Vy5Hp8gjEleU6IGj7cB8EdTkOztJnTS155EQtBPdT41TM/AcfhmqWl0V6JQtqY
	kx4qWXMKiG5n/keXRP4rkZJ4Z4ElY6XZu23VZJnwaTxfSuAbXhM4P5h1Y9pBrZyD
	JOJ6EA==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y7a2vx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 13:34:21 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5eaab6f56c7so893685e0c.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 05:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796304861; x=1796909661; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B2qudUDtgZRCGAfZy8039MghWJ4OtGZrW2nG5dMOO6s=;
        b=ghpgF99uS2W4o43kQI4qyeS7lgan7GbTZEKac/7AFlKhQFS+OGw1lIeMKJM+drFN1M
         216gVPNVlNFpscCs3N1epIaGJIXgVB63PtQZmd7lSsP+TH6fAoZMOocCW2mOpKpGA9sq
         GW2FCA68dtKntc3uZC8K2UDOPfsQlCynCMY8cNFvssCjjaqwBBGM27EIfFMgzyUcxWrm
         eX5P4UZKqGDpSQYaFAgpn5T+gwsOsRZD39pUJ1JbRAgU4w41cSHaLvzBkduLVICCOzxz
         I75jMt/OKwVIkr0ux5QeAo6hxb8zKarzSM1+O0X7J/tRYDnt7qq6bhanN3A7QoE4zNs4
         ZnNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304861; x=1796909661;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B2qudUDtgZRCGAfZy8039MghWJ4OtGZrW2nG5dMOO6s=;
        b=VhjxNegyAWK4tawh9uamZcDgDwS7w6Lhkx5CYl/Zlyf/XdEhpTIrSBVEjnu60/vAsw
         TXzFjM90g3HOvgdE7KPmG4JF7+NquH5UymTmTAnWpdCvqBQGLeadzLPJG90evwz5YqdF
         0nFfW4rhSDGHYQ729pY2AtkPFaLE9zubHKY/lAZtUPmxFL71BdAsx0q/gYHPxaQvDa1a
         JfQJeSdZVax9aE8oVdnT5cJa1WcBAtlHx2MKfiUe2wVbEsGr+7O61ZoW13sLZb4m45Bc
         coNuhlr9c+D/1V6px+LaM9uXHxPV1Ri0V7TKUu6NH0OLvw6fA0LeHJAAaAyVAD3GKAAQ
         0Nyg==
X-Forwarded-Encrypted: i=1; AL+hErFzmgSWFBfUPUeo2Bsq/IAFHSTlyPZ8IkbE+IydJ5waJO4Cm1zd20Vxv52dafUW4Nttul+DSeb4ky0B@vger.kernel.org
X-Gm-Message-State: APuU4Z/VrYI/EFDRYhxg3DYKWtSYlMQnkrfzi6DgFewfuyGBIyPe5ITK
	PMGOeJO9fJaLW1mOjzZMt+0PE/YoIl/Do5y3TJS4QHIOUEzXDwajx6h4MVrkX92ZfcAq/M+65rH
	xgr8PaNzCF0s1upQ9fcEFYhMeiFDVrTqHIYRgZ8PYPcD0WG87Z3ZQ+r7O1SpeEmOAggGuwIGU
X-Gm-Gg: AZFdTZferccs6nK5TDuUC3DiNO1VockFPtj3IK2tjRqz9NbNANt65dDd/Jn+H81aNZB
	Obhv0tV05d1WN4eAqzdf4eA9G93GYeeAEDYe/zh4ySsmKXkSFsx7AKWE7mjs+tD5zV7SI6d2dwm
	p1MFtwoIbWiKnLZC11VwTaVv4eszqd69xEK/G9NhyrYke5KSt6DwvHn22a2y+ytDlsrRExz4W++
	fl1LV1Dy9yOusPrtltC7CRnwKEd1vfqoH2Z40z82zkT0u60Kk05xqUDNseHniIG5h8SBdzdfz7N
	quePTc9DT5usK2Bz4Sd9gLQ/3pIKxZ4epZXfdh/UjU2u/su2zwGgwr6FcovDjpWZTZCjyTcsEj8
	6CDRFlwIegd+e6L79g1+UV9VeekE8jmIJ+d3dc3zHt9NfwSCzVpqf/BtJUbDffOLgxpv5vw==
X-Received: by 2002:a05:6122:5319:20b0:5e6:589b:eeec with SMTP id 71dfb90a1353d-5f00fb114c4mr854561e0c.5.1796304860924;
        Thu, 03 Dec 2026 05:34:20 -0800 (PST)
X-Received: by 2002:a05:6122:5319:20b0:5e6:589b:eeec with SMTP id 71dfb90a1353d-5f00fb114c4mr854535e0c.5.1796304860386;
        Thu, 03 Dec 2026 05:34:20 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe3b0sm1466751666b.8.2026.12.03.05.34.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:34:19 -0800 (PST)
Message-ID: <0cd78822-ff7c-4e87-8c30-aa7cccb97f82@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:34:17 +0100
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
Subject: Re: [PATCH 3/4] arm64: dts: qcom: pm6150l: add LCDB regulators
To: Luca Weiss <luca.weiss@fairphone.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Val Packett <val@packett.cool>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261113-lcdb-enablement-v1-0-1dc40b49ed82@fairphone.com>
 <20261113-lcdb-enablement-v1-3-1dc40b49ed82@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261113-lcdb-enablement-v1-3-1dc40b49ed82@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX3TIfTSlcaDEP
 +Skuo0pg9WCLkXNNZGRp2JIjCgN5lp2Hbaa/xbiNzslgNrqvWEsm1AevQUiG486sq+K9AxpEU+3
 H230cI1WcOG/EZnnWWJ4fc4VAtz49n5BAakwB1lWVFw8aknU9dbr0dUiajk/pL2NGR3LqijCTen
 4BlKNT95ni+B79W4uP/RCtLCeUJvuUr7DtBae5yAxDo5x4YTLiEDyns9bjqFDsZ4Uhcvo6yt8BX
 Z4dR3z1x5Bm/K0cqrNgYVDpyIEPqq8rgzf5HcYacl1HdzG68H9B1VP2IQqNoLgaK4NVulXG2QIU
 BwH9j7FIuYWxknf0Al3YYIvn7GROssnCwd4F/FocziQROBsTLvNGM2MHMHwZS4YMwqqfBfkg3Ar
 crua21uZdG1QZsGW7wQmvVp/sAquBXcHw2axMusEs1GJ9LsR6cASkjvRhYFJ3664CTWPNytAS3M
 vhz5QlFmK1s8qT6/3zQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX4p2Jr0r/ZArP
 GQwO91NUvl55pOoyOatgE+oKPHMy0W/WZ+YoUch0rGb71/Yz5qUD3rA4LgmAFNkv1KrZm7lsoh4
 S7oW94xYLQKEi3tZoZTTOqgjLC+xMZM=
X-Proofpoint-ORIG-GUID: YdSQYcCm3JH9xnuVVvXsWvhOiG7Q0aDe
X-Proofpoint-GUID: YdSQYcCm3JH9xnuVVvXsWvhOiG7Q0aDe
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b116fdd cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=6H0WHjuAAAAA:8 a=EUspDBNiAAAA:8 a=nQxHGQTa9ctLxP4efbIA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030053

On 11/13/26 9:16 AM, Luca Weiss wrote:
> Describe the LCDB block providing the LCD bias rails. Leave empty
> regulator nodes, forcing board files to provide correct voltage.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
