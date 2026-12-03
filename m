Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306492;
	b=u/8kNbb2HsXpqgfjr080e3uZakhzcwJj1zon2ht07HKABg/nR7SAuCsfo/xCmHUaW07u
	 +m1YcYCvDeOch5Gr/DxATWXielSnowKSS2Ic4q18o6btnDTZgW/Lq6sgZ5D9hDVc45xHO
	 oZ/VRkxyHsY0xTq6BYI6pDWf64WL0RXS4YsTcErU4wfIEIn6qnH3X1EAJp1wE7MrF5JPT
	 Sao+Ixsqbr1n0KTgtwFWKof3jk1lBcr6UVT1b46abjsNuE4Oir4CLmIi+nNIXHmJcLXPv
	 BMDcfa1qKWYp4uQOCgr/E8VTmqM1J/6lWA6J3hmwQZB+zlvk6xAbA9efgXdWEZM9Ntw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306492;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=L1A38aESPSk5RDqQCnM6j/Goqm1i0kl1o5m4uLuD2LU=;
	b=MzBfrypvOHzqPCXap/iXKeWNjtBdQgqyBQtndHLaLnVIlGVfbbR8g0Qib7D3Po2oGoGq
	 AUaYe+GZuabYBGcqxhqrp6JPrvJNEE8NdfNXqSz1nuzIwDKRCBCj+tGQ8N+lQA2SaQgz3
	 /he+YZnYO/b8pkGfN37sr80Km36CX2M7TjdR06PuK4sJtf5ddsxA4QwJ7tsZZscuei/YY
	 y2kfH5f4EFC9FnkWcZDqFeMC+2yDolSIwj03kOzcfszkk1OxBxvnJe3z50VuaSxFtnWcJ
	 cN7iR2JvW/U4TjzBB/4ZUhVBjRU46feorFwelrbxfRn7A7augYjQPADRkJ1JKTgAcfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gbv1vSTI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cEBWFuVY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E1D2606A33C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 14:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E1D2606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gbv1vSTI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cEBWFuVY
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DmQuv2354622
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 14:01:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	L1A38aESPSk5RDqQCnM6j/Goqm1i0kl1o5m4uLuD2LU=; b=Gbv1vSTIbuw8qbzk
	K2tLwHJGm0PiyBKp2gTl73fqrbWULSxVQ7vmytRrT4GUOdcKJVY4Shck3kAuwdjQ
	PEq7Oz8b3r+LsE+mUNjH8bUZd1TAhnfPbA7DbBdZ4paYtKEOQeFCmqVa7L/NBVIQ
	v8pyXjh75R/gjpBwFdzj63qFvR7Nxjym+P9jSUHom8Oeo2d1MCJjCC9CvRIMwKkk
	/5Dtd06n9/bC27sD/LYALs4ZghUxAmicYFCktPcOTlYjD4C8abt6KlyfxQBM9QtW
	vvKltzo4wc1VEnknFuJRh178Ybr4lNGWTqNDYAakc7CXR9p0oRP+NNDfBGODRd15
	sI0QfQ==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f29s41-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 14:01:30 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5c97957d83bso582462e0c.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 06:01:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796306489; x=1796911289; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L1A38aESPSk5RDqQCnM6j/Goqm1i0kl1o5m4uLuD2LU=;
        b=cEBWFuVYEtX3X+fahnPC7aGv6VnIrrghX3DiEIgPTeCktBpqu1A3CTuSu+dSZRHKEG
         fbzyKgzlb3W2unN5m7yyw5AflYBx5YtxjX2XeX3V+vi1AIgTV7XNE8wsL9d7WygRKhkZ
         aTjJUjVe6F/RtqAE61UpNGm8+iFM5CxS/usOROEZP3DRhPlRNMNZqVGlg7XGZcnpfbD/
         d50/ogCqsxpuwg21mWKG++7cBG5Fa+rl4I6z7K8dGj0p0rQWKCcvake+kjTEFcQ+qiFK
         lCpdhdLe1dzR+eh3iywEuoNj2BWbCjJP8wxK+HnoVw1O6uojQdgLtMtB34+7EmsGsT5R
         hWqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306489; x=1796911289;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L1A38aESPSk5RDqQCnM6j/Goqm1i0kl1o5m4uLuD2LU=;
        b=Sv24ezIU3Ph1fy6IRKlV/YWkUhStIw9kN4c5b9cpD0gHBDfisEh38o9k3fjRmLlR5P
         Dm/OZzHNqGS2BaYnSATebG7ptgfcGHTTPQMqVtWvFxPRGEKMZeTQiROHSX5on3q/knl9
         zXpJ97H0oYe80mOsmY4Yk3YarZi/RTfOtSBuX/WucQEcoBqN1wNY/pAKsB7+riKkfgpy
         n8pxgDyffWFbY34ir5OHmPiqaO3F+Mhil+2B9LJJCGr9FbZ15qxa8wVMRLW7tVAXhjXy
         OVWR4lVR7Yphhr7YfT//7tJH2xFj77OOwBjzXcw/HO7UU2PK0gRCu9T0j7i4u1j6wAnW
         5l+g==
X-Forwarded-Encrypted: i=1; AL+hErHlwNyv1LKj0dB6cgL+SF7rxGQIqWxZh22O0RwLuZ5EDzkRUp0QdDIagL12FsT0B++F4hWsR6YpRQ2b@vger.kernel.org
X-Gm-Message-State: APuU4Z9RwEe+DQg8RznhZUfxPnZdDh9KDUVB5QbRAH/F10JF+Yc9kSz8
	3Gh+A4WDxL4hlz+wUFx/iHCKPHqoyxXS7ejwzgCAZZU07BErXT3dM4+mXJrAfKoXPvN6f5/6iPU
	rQ3eiweVt7QLUbc0sniLDMtRw4jEJJrzwFaJtNHWtv66+8QQ42/yHoGAEwLVpUCxq
X-Gm-Gg: AZFdTZfBzcji0rwJ4ReZJWuBmljWEk1gGEbaLr19Q34f86qWJh8fRtT+Sm/Kn9eB9UF
	qsaVrV3XuWpjSYXUd3AsGK7y+Nmmrsij2TcDsCdTrnzTUOFbg0xSfG/KK8OOy1WP9YHJyoxAVU4
	hlnCyrBiOU739FKqoy/l11a5cCPCZhTfu4rKAkN3ECvTUMoIqKKYf2ghFoRMwp06XgCE4/h26FX
	vabneN5fyeRc4CAAOu5JN0MAVD05FrTZs9NXPAwEiakQ4gvAho5UnNchAgM4QqIRqwh66epw1IK
	QRiXrGUH5cA/kmZyYVOPm0Xnb/4/EtQEhy3bqIu97tCDaq6ymnHdSFqyQZUkIM4A/ZQ/6R/bDJy
	eWGRkTUYd/s9tKV5Z/USFZvO/a5kh5xkpNN52kxC8HoUC84JFqm78Nr74PPBBP3s3o2XzTw==
X-Received: by 2002:a05:6122:c195:b0:5ef:faf9:5fc0 with SMTP id 71dfb90a1353d-5f00fb101cfmr1044375e0c.4.1796306487827;
        Thu, 03 Dec 2026 06:01:27 -0800 (PST)
X-Received: by 2002:a05:6122:c195:b0:5ef:faf9:5fc0 with SMTP id 71dfb90a1353d-5f00fb101cfmr1044060e0c.4.1796306485770;
        Thu, 03 Dec 2026 06:01:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae9f705sm1455528566b.42.2026.12.03.06.01.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 06:01:24 -0800 (PST)
Message-ID: <8c669378-4e3b-47dd-bcf5-131c919073c2@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 15:01:23 +0100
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
Subject: Re: [PATCH v9 05/11] arm64: dts: qcom: ipq5210: Add C3 CPU idle state
To: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261112-08-dts-v9-0-c34de4f78fbb@oss.qualcomm.com>
 <20261112-08-dts-v9-5-c34de4f78fbb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112-08-dts-v9-5-c34de4f78fbb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX/RNqsJ/nTWxS
 8Ngkc7GtzYZMqALkv4seEHajbJeazzyCvjQDuvPWY3y09M/MBnsIUeQrYRuRXqHy94lKqtjYRVm
 5F3g+nxaRFq9b69jCTAft0HbTptqaEV2gscJBV9Sp8WkfVsJOcKj0Dqwg9S4GodfDj0evHigMxj
 C+jzoFG0vANSTnVr0r6i7uBidQuegiqIoKE/XjR6V6oj0KteIpex1sqB3Jntn70HoYp/VFpUB/F
 GmKoIdNgTDgpvAJf3WTTKnljOmOpKz9c2yenMigmpUXLKMb8cw+gIV3yiz8dqfIurMw7uUyLO0i
 +XLsasWsfG+hvbs/ttoubVO75uAJp0fK1YVt82z5ATQQw5x624kVFWl6LL5sAuaCngipK8FUlPW
 HWKWLfTZYjsECtk4Aoh0gFe60GyABAdcd1bVnkwBbte975A43I4aOblSqgLImAVAVyBvmEHSRcj
 1iipMtu8fGxGaCTx1IA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX+CT8CSCvwepz
 m8fF3+MUfbiptx4T1bwin7ZQobu5ZNpABMFpFDF2cU4bi2Wa9uJkRIm46hhVZeWg6tUNc55hCaT
 7/f5yohf+jDntREjeg5QftSGK4i/L9Q=
X-Proofpoint-ORIG-GUID: xv5KfeevzeQXVJE6U-_rUI54Tp6aWaUv
X-Proofpoint-GUID: xv5KfeevzeQXVJE6U-_rUI54Tp6aWaUv
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b11763a cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=DJU33EJn8T1rwcb3WisA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030054

On 11/12/26 5:36 AM, Varadarajan Narayanan wrote:
> Add the PSCI-backed C3 idle state for the Cortex-A53 CPUs and wire it to
> all CPU nodes.
> 
> Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
