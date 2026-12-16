Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424196;
	b=CHLbVaDIbz9Bz0WsvI8xmOWmzDzH5LT24Lcy/7G1/ZJDbtsXYn1yWgyArNxjkw2xB4/W
	 439Q4D/ad3y9T80MZUvONrSHkmiCSbu7LrXlBSqmJDPBn+g1WET2HECuL7h4thHlFTiIb
	 I7iv4bre/mKxn5aF0Li5IyEmTgh6VF1fX3isdX3onnxMDfIK6G40g1tQh8Ap/b3IHlB4J
	 Cl7pO7ngvVTUa8M+d4EcfHJbOwySaQOAVL+mK+HyPfTIhVJ+ibexsHAgHqmTpBhEC6EKG
	 5SzEubp2iwH00PuR80+XTffpLT2vMMhEKVNjOhpLV5AXwkBx3mMsTOkrQ2X37gC1h4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424196;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rfEvUY0+gmtfRo3LgaMCe8jskmfGT/Dm+3nzd9m0D1g=;
	b=HlMLDTQ+TD6nGTyuRfudCoe4g9cAE9Z2UQa0EautnqbPuBHxTgJAlEUXFSPfkeWnKA6K
	 aHiSa4aRHqAr3LrC/xuQGGf2pp8Q+P+iLq0L1JTNcBJ/GCu3SNLQGBFFiy7EYpR8pcSDh
	 WuDK02jDEP0kwOmEll13TodI3HZ01j2OF+CJeia/N7tb80EnzeorKmhXfV/8gzdoSHwi8
	 cbTwbOi1T1NNG9vLUZsSPvj8I3WXiuJsAdqakLl7UXh/BhcLnYux/0SGhxNe1IcJ3w3Qb
	 QPt36FbzgL1aBjEk5LMUbqwMod235aUefGi158YC22Utg4EN2kW8GDwNmSBSmaMKpvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bG2gUHV1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DhchVZ31;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A154D606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A154D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bG2gUHV1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DhchVZ31
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbNbS2030876
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:29:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rfEvUY0+gmtfRo3LgaMCe8jskmfGT/Dm+3nzd9m0D1g=; b=bG2gUHV1ITMf9zU3
	vwcM88VHzQFY7SSVo7EKQd041fEB16kHRaE31YL8EONo0hI05iwJMJ9sxKPTz0dv
	2v3/fMH7x9MZ4mYWOAGsQ+oqjpgo0oVb7pfkCjMaxkK/HlaRi2L50AieaDIt6RCi
	bt7PEQulBKn9mU75v23ZLJca8WBh4/Feg+Vqv4MTW/7b6HFr01yMLsVOJXlbyEVC
	Twmi6sPrbRF4hxk6L7WgNgZj42+RIXrSXrldGWB+QI+ZS/fpgYECbEZzjdep+D7J
	TvRzo0hnddsEoxOoROHmRblGv8EX6H7NSz8quEkS/VwWtOhnXacp0EnPCzaVZH4u
	L87rDw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjjf2k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:29:54 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e7c8ba388so2642631cf.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 04:29:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797424194; x=1798028994; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rfEvUY0+gmtfRo3LgaMCe8jskmfGT/Dm+3nzd9m0D1g=;
        b=DhchVZ31SRt8FVIREwDzE6siY/y5QbUyIBRkDtIr6pd/fQvbjMh1CzdWwQFJnsXrAd
         jpP9lhpoYlI3N9NkgHYB7xw0/VIlMH6H5vH1F/zWJ10yriH7nrfILUbJq4pCQbFy8Sg9
         S173k47sZquJ4Khsa/SLSoEcHtvmMqYqBM9v5xEWZQtwv+8wcdz85S1i+aQ8+7bhmCvu
         LDPAXb6YunLlEVUsGDDCYHGFubScCu9AJmU+zDGZRscuY9x829QQ2ftgl0S+5FNdtLgT
         SEAygCWMdKSybgIiPqYI9pwe/JrecI3XQhP0N8Fryhcxt8PxKZ9xnwVfKsxBaCAi/hrW
         ArFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424194; x=1798028994;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rfEvUY0+gmtfRo3LgaMCe8jskmfGT/Dm+3nzd9m0D1g=;
        b=U3v35cbIRhZHDVr/DTTW3weKujBkPNX5WM8g92mk5fi9WE8Kx789ESOVfbN8614IRZ
         suo2lGLx7Pbu8W0usBAJ8nj+R2q3+tJkJ7Y7Qqv47LLwy7CWNbcAZlQc3/vXvlS7sa/E
         UPxzoxMzye9OJUVL4iIyw0nceejPKX/Ko76cdBVeGBghkicrC9uYmIJasv/FdS7VSBM2
         Q5aVsdw6xPJMq1TCLGktS7XQ/j/tfUaJqUfTGyPoOleG305VE0cqoP0z4aFF/B/6AUiN
         Zfg4I05MLVXUeg9WiSIhzv1rJvZMDpfsnH5OXBgb1xxjjq2WlZD9z9eh8JZhV1jTEy65
         ECxA==
X-Forwarded-Encrypted: i=1; AL+hErFgcukWvROmUG12Vs8JfAjnIfjHPPzsxBII0XwXAAe6WfYEiCQPYvn02PewGXs1VczWz6dA0knUr2v8@vger.kernel.org
X-Gm-Message-State: AB4q+uHJJ8XZEQhjENQVpPskb4Gk+Ps59tQl6z9PwfgnlgjyZOtmK045
	ya6WRLY6V4jk600krHRa6OWIm19dFPSPXLkiD95UnqPZLLtWYa3tg+8SIzZnyIpfE+lK8dwJg4h
	AyNwalJub9OrIf+u7CO3JLNcgnQ2vPwEQkQEsX2sVdEx+/L2lZE2Ov7n2vwWBGq/y
X-Gm-Gg: AZFdTZdZtDtCd/+t4GadJbWHJ5XhQCFfgpv6wDdcaqgLlT/5Ba8GTx2/W7eCILwsPbN
	b76G+84+nEwJ9GgPDlNwMi0F9RnrCZoFVJQ4QU84S8Fs//8LXL7EcoBC6M9n0UeM3PdpBllUS04
	X6R7uihgxD3NQkfM66jQqp1kc8Ios93Ype7Tx2oFSdZSV4+UwZRjIC6K9xpAP8IlFApgvSpSDel
	C4JxZOJ4JvyTiEoD7npKpU8qrmEO7b7MW2UeQgb1p4Dn88xBLBpqz0dbIxh167RoVbaQipyguM6
	rY8NbYBNSa5d5bQdxKuB8HO5D0MK72kbXGQ1uN5+TlkMO67IRaAfMqn2T9bnqvlzuUEvOnFK2c8
	YykfE403etKWIj73ZVlHg6vJrBONCWxodIqZMgQigDfhad4O+SOB+RQEzXi7rPvl4BaL6wZa9Z+
	lk4NJVjA==
X-Received: by 2002:ac8:140f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5603dda30dfmr42681571cf.3.1797424193632;
        Wed, 16 Dec 2026 04:29:53 -0800 (PST)
X-Received: by 2002:ac8:140f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5603dda30dfmr42681041cf.3.1797424192957;
        Wed, 16 Dec 2026 04:29:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c567895047bsm50196566b.51.2026.12.16.04.29.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:29:52 -0800 (PST)
Message-ID: <a063cbb6-59f9-47e6-8510-cca5a5185ea2@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:29:49 +0100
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
Subject: Re: [PATCH v2 3/7] arm64: dts: qcom: Add Purwa IdeaCentre Mini
 01Q8X10
To: jens.glathe@oldschoolsolutions.biz,
        Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Mostafa Saleh <smostafa@google.com>
References: <20261216-x1-ideacentre-mini-prettify-v2-0-83980f537640@oldschoolsolutions.biz>
 <20261216-x1-ideacentre-mini-prettify-v2-3-83980f537640@oldschoolsolutions.biz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-x1-ideacentre-mini-prettify-v2-3-83980f537640@oldschoolsolutions.biz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: FynfJWlxSKFT5GcrlZy2q5OcxYS70FYF
X-Proofpoint-ORIG-GUID: FynfJWlxSKFT5GcrlZy2q5OcxYS70FYF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX7/PK9HLMEjmO
 Yd2lXdyM5SBgbHbEg3TD5ptnaKJ8cKbOtkPOsjbMle4boH+Eba13c+wa7t16VALfZeR9bMIJVXM
 yhYgQUNl0EeP8bU4M3FdBeUsjECzETo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX2JT+r8mRVenE
 6i5yiBRBFT6egBODRzaHBq7OugSJbqYALz4/aaijbMkMij7Q0CQNRR9eYVh3c5PP6+UTzhxc4XF
 lGRasnoTs06ZN+SxA4fFLEYWIbOqSUC+IjizjNavZz/NJu1/JAv8lxag6ymLU1nkNDW5f8n6r2v
 8S5nkzWZDEL8mwklofM/p7rctm2t+GWmo+uOJGZvp3WUfKbtm0BTno65tAdLtTnCIYlS0AuyQ11
 jpJneyCmT3MbVZYYI20aFDItOiLB35MTwwgm6KuHAT9M4EZJo6aveo77yQ1rxfB9BjSFePPlxP2
 pPZWg+cl3v3z7Qq9k5TgE6ETEEBTB/psexoH7ZnR5imV768RggLauMqC9XCXvwmQSAQjexfXXsI
 EHSAddLWuV1kbmytuJK//omcWH/9iKKW1E7fd5gdFaVLunhpvb7lEReWmPWbbBHf65wMEhZwa7e
 mB69x5PrJL6sbAIZn3A==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b228442 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=gxl3bz0cAAAA:8 a=EUspDBNiAAAA:8 a=ppc-KcD4Xwl-UDOlg3sA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=kiRiLd-pWN9FGgpmzFdl:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049

On 12/16/26 12:23 PM, Jens Glathe via B4 Relay wrote:
> From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> 
> Add the Purwa SKU of the Lenovo IdeaCentre Mini 01Q8X10. The chassis is
> described by the common x1-lenovo-ideacentre-mini-01q8x10.dtsi; this
> file supplies the Purwa SoC include, firmware paths, and removes the
> PMC8380_6 nodes (including its thermal zone and die temperature ADC
> channel) that are absent on this board.
> 
> Also build the EL2 variant of the DTB, as is done for the Purwa IoT EVK.
> 
> Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
