Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140452;
	b=DZXJc877OuCRAXAw+obEtppcdqSkfTY+ZVmM8yJsJkadHCJsS2qooz7yG3oNhcxaVNJ4
	 1bZpJVfqnvBnkVbgq+qZGQ3sIUw+AY8ERWvaYecOoMvQhIY6o6wzxc9MMHKiNUfxBplGd
	 c1dVUxMXczjfCQtHLxP/ncGVxAR9Np2HxuJCiEEcOf28Kf+xkRrFAh/IHCbakpUCG0CKO
	 JXIhYnyNLK+3ByS+W726RrKkJ3GZK8bRYuIyb64br08e61VBzat8pWHUeiguhfj939eSC
	 GQQQaGo8LkbiWilck1JNI0omJp87gp/x7ho+jyQmap/NThUxeseI0r5MfC0f+gZ/ZeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140452;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=m7vNTgTgWh2koEn8OcgQqDQweM7UUiWJRnn1dWf54jg=;
	b=e1PeF3rYlJ5yey13tKYAX8eIfAWAKt0SNc7vqosiZuNVeUf+HAxrl8/3I5RL/95LohoN
	 S+8kKvsHPzVBLyTctm1OvjB3sYJg1br3fHD9msDHJyP4IZNSA30NTQxv6qkMGvaLWkvpF
	 WLfew6OXVKisE4d3Yw2ly+nz0n2mnKXm83nCNLfjaPOR8rpBD/RbZP5DeIvbxlPntwPQ6
	 sE5KRl/ZRxA69avwgH9sqjfa8ht2QPixnuHZ7TaJKxBd1S5cIFkOXSbGN5GSgxB8Knvhv
	 70q2qPvyqaVfAwnD8EHg4JZajA3PTnLwjBmgQPBCpLvaNhAwGpStvCz5hUBPw2QEiJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HxVnhV5X;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VWwnkRJG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F18D0606A32D
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 15:54:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F18D0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HxVnhV5X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VWwnkRJG
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7WvW2102161
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 15:54:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m7vNTgTgWh2koEn8OcgQqDQweM7UUiWJRnn1dWf54jg=; b=HxVnhV5XHoS8NlA1
	FU/zn5sEIt/hrizF55uC3WE7TMdzA4IyNy7h8KJiMwqmIecQUVpUA0clLzsLfM0N
	fNlWswhpHzi0FD+TCnfq3L7xCaXreuB5rzz2Y9bK5TD7sS3BTggFkkKghdo0uklh
	hyaDwTfqf8uh/INejPwTCWuMO6rBRkQy5eCIfeuPfasDLmm6mPPlH/87dlrIlz9Q
	NqCcc7QoExEiced2biUf6A26DcEsviy3UIA6p0IW14noFmASae+IeoTBrITceiEq
	iql5qezXkTQhL0+knfHjqRVQSPjpvB0xBP5kRxSKpHz6HcVo8qkvQYtri6H+Ni/N
	FeKLyQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4tnae-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 15:54:10 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94964828890so117631785a.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:54:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140450; x=1796745250; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m7vNTgTgWh2koEn8OcgQqDQweM7UUiWJRnn1dWf54jg=;
        b=VWwnkRJGdY1kjv6MpXrXOP+LQXUis1eQF0LaVqaO4HpgZbfT+g7mJsFpHmnBSUm5vt
         OyC72zzIuKujS6v5Xfoanv8gJO5/N1JR126pruwihk6j9oDtFdV3LP09L/cIThncJxZ6
         eMWku/5zs3PNFXVOuPLnFpx6KZ0hY129+3gr/zGMVxu7hRWAV1DnocuNkncfrKTi2nA2
         Lhl6iHpYeA7+yRj1Ah9eu89UTrBuadapaW9YjAeiEnkE4Iw+taWiviGMVbeqWHioVnLy
         mHIpx0XNeRgRGOZ4XgrsKhcIlugaBB/4kk5Hf7yV+SqEYHV1eBZoIWQkSU1BaQzneycH
         glMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140450; x=1796745250;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m7vNTgTgWh2koEn8OcgQqDQweM7UUiWJRnn1dWf54jg=;
        b=Dkghfvpf74Q1n30cmmY8n4/2GJUtTAIosCi2QE3D1NasK+YX8ryE3k1FX/BZWVOrcW
         LELq80ERe6fVLGdHMoq1WM6WI8aGwb7xbbccf9cPNyH7cH9zg6fSOqI2MsYiUWQjjGO+
         fP9c7RETjcpbWQ+T3P3b7XR8o24i6+LCMrfdn97SmCmVUvdFmJzMcqBtDKgpKaruIk0v
         8JT03F/h3n7FmXTmDEej1iOtlfrmjYEK/qfrBVKBxwxSk3DIEVdQKxm75vBGyP6oTEdb
         0dHKHkQmD5+Z7qMkM0FJEfHPoudrlU2pbpnFBX2YR9n0EXTLSF19Suhju8WZAj5bEDUz
         3vTg==
X-Forwarded-Encrypted: i=1; AL+hErFhR1qRSxQ0ROlYUObuIN5r4exxJYEPJvIi1TFGQFis/bS0udPy4hWDQ8iEVIVEcs0Mcbik/g1Vh3f2@vger.kernel.org
X-Gm-Message-State: APuU4Z+671unCzsVgFpueQdW17Ce3fP1RwEDRIh0xpYyApzwa0bAkGf7
	fGNGUYM9wQCLA8qCqJUkt+csGEAwNX65otzLF1JmG0QJMRlc0GmzFtgp/v3cA5r8w+ilZxNNIJX
	iFzrto1zICGWSreGZMVPYJnUiRk8db3Gps/cvFCXpVBkdQz6jEcaNGYTEguVcEzJr
X-Gm-Gg: AZFdTZfQ8HWogRxBcp8uNZfvH4J9QDjBKOz/9qOsDyeTi2iu9i6lYbojtqJwOLJGML5
	S7LxSRjzed5n378J2p/A20NrY46OZBSts8Q1uVy8D9qTf6A3kGX4IjwRMqYyq1XsH2hPvBXntAI
	0Vs1DYPmEUrEdFJo4WuMVWWSIg2wY/r+7iPmXMZ3N0HHzdbrlFAieUceElqq1zoZHBJWuPmfaSQ
	XCWcsyc7KxaUN5Nt4bFWpZmCO2kRUp2fbNkI69PpogMZCX4l/Kia/McaVV5+WQGBgKbynhS35yl
	i59u0w/8skCcHMHn53NFO7sfvrRZ6S+UAE9FbrVGWzNHfMmk64mq5WDFF+K8Z8zHKiVKFcg2HUe
	2PhtgNIQkCBUhvhccvgqg0ffusQ/9Mv86CP03bHwfrNR254uRr0gIgko008QpKqA2FSVppQ==
X-Received: by 2002:a05:620a:a40a:10b0:949:95d6:4039 with SMTP id af79cd13be357-94a2e7717b2mr1994414085a.3.1796140449885;
        Tue, 01 Dec 2026 07:54:09 -0800 (PST)
X-Received: by 2002:a05:620a:a40a:10b0:949:95d6:4039 with SMTP id af79cd13be357-94a2e7717b2mr1994405985a.3.1796140449098;
        Tue, 01 Dec 2026 07:54:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bc02a36522sm2044990a12.12.2026.12.01.07.54.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:54:07 -0800 (PST)
Message-ID: <9e24709f-6b54-487e-83e1-3357c740aa5c@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:54:04 +0100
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
Subject: Re: [PATCH 5/7] dt-bindings: pinctrl: qcom,sm6125-tlmm: add missing
 parentheses to pins pattern
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Luca Weiss <luca.weiss@fairphone.com>,
        Sivaprakash Murugesan <sivaprak@codeaurora.org>,
        Selvam Sathappan Periakaruppan <speriaka@codeaurora.org>,
        Rajkumar Ayyasamy <arajkuma@codeaurora.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Martin Botka <martin.botka@somainline.org>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>
References: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
 <20261201-pinctrl-qcom-pins-pattern-fixes-v1-5-4cc1a5c7ef72@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-5-4cc1a5c7ef72@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfXwWNmfZUd7QAZ
 OYWitENhdosuWASyGEfxfmjILcnVbJ+CvjZJmiOcL0iIMbvYfcm0+9dwi2gXerzc6YmAxyPIK3X
 elJGQ1RCv7g41l9kerbophzLOe5BLYhfnBE6qwfYYwcz2k7JMtuLvyOYzhGP6S9015D9bN+R+OB
 8bE/JLrRUcQLOF5YGLAs2+QIIFiPJp3ogHj/v9/azErzKWKYvTapRu3tJdkmpf/b5pgzBevkP8/
 1ZvYE4RJyA5aid5gzlDYsZG9x5lcyueWUUJpgWUF3blP5NhXw++/14+G86s8+dKIzTrRwenmtCY
 Ier0dZ7C9r8QH9SxkyHBa9erOw+ItToWR64j8CBZkDbA/lBxMAUSjoVXdgCw2CoQuyNPJT+6tpO
 5Ij/ulGieUA2MTDgXcuchKBpAqrlArIUM4nNtlMGYi5auLAsldsnUQ/eeWC1fEnfDhW+iT/YLFY
 SYvzxxQNkHp2qYH4orA==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0eeda2 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=MmodTd11rOpLhp3wafMA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX54GOEGMj2iKV
 Z6jAqqthpBweMTJjlynf45B4cVy2ZX1ONKOXktSLNIyk82RNk1OUlP7x8LBubE2Q2xp1/hn3bLQ
 zTIZsbnu9NPyKc/Pb6wpKJWrefkIbmU=
X-Proofpoint-GUID: lC8KbnUN6Zq3tzC-Uav18aTTpPcKxYUV
X-Proofpoint-ORIG-GUID: lC8KbnUN6Zq3tzC-Uav18aTTpPcKxYUV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010063

On 12/1/26 4:47 PM, Bartosz Golaszewski wrote:
> The alternatives in the pins pattern are not grouped, so the anchors
> only apply to the first and last branch and strings like gpio9999 or
> gpio1x are accepted.

I can imagine gpio9999 in 10 years!

> 
> Wrap the alternatives in parentheses.
> 
> Fixes: d3decc70d079 ("dt-bindings: pinctrl: qcom: sm6125: Document SM6125 pinctrl driver")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
