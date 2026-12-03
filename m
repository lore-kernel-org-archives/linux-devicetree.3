Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306075;
	b=4g8OkMhNVCaQJo6dMfCGXeFKNIEsjx3+GkWd+2msTUL/GFvXnfcMLZhEzaa+V/IgJwS2
	 +cEPClnYNneHAXqjziDNeVymzXNqK/fKBXB/sJKLxbBWnPtBh1edcL4Jq77X6tTLgczal
	 Xmm4xdLacEuej1XcsA8ZcTS6Fg1dt5h0MA+SNOkJ5gshIAuc2WIPneN1ak6GwEm4/LUhQ
	 yT1Zbp6YJ4x1DP7Op/wjMu0dNXFGnxwFCT02pEavCyGr7LYRkSdNcSmRzb49znPzOxulo
	 rCRU+fDf5LKhIK1+lwnYjm6ha5EUZvjRAhpY3BW/vNPzfG2SFV06DojF6h8bq3u0pyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306075;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VDOI161nIaRdohctDJ1sgbH4wcSfghu4EInOe4diYpA=;
	b=GQr3m6+qeDJl97VQMuwCNiR5j/8fjtS52gz1wrukqIl5cuDIivChiMFfHy0913lnRh1c
	 PKYAjTbbYx8r8E+GB++bAf/1ZTOImj0z4XUPk5CAz7KV33i4vRdyENi1K4TogjIfbtzOV
	 TXKpdbXvYSuzo+B9B7HIlrR9UruGJUtCiSF8kBV6pM34xbcCcIJspk7do/YJf6wcL7ffL
	 mwpBheVKAqg5HeBH2p0BWq0KOyBLvujq+Hz44/93XsThZlYeJQqD8vH934YS3ExGBiOtZ
	 Eiryx5C9YkY+0rViiPkLK0dMXbt4aQppLOt4C+XzdULrWXB2zlOZxdlqLagP22uT7+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VX3XEPKG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z+quktXQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 456CC606A32C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 13:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 456CC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VX3XEPKG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z+quktXQ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DmBCZ258332
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 13:54:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VDOI161nIaRdohctDJ1sgbH4wcSfghu4EInOe4diYpA=; b=VX3XEPKGywi+lCbc
	Gd8aw/JToB0c7tRWZ+cvd/tbG9oVN7y5AXg4mMowwn9CrCTdTh250Qnhirz3GB04
	ZlgXH7PE3wJl894Fi/JoE+UDK7XTxBAOQYSaOHhraAh85h31097TUL5CL+WYYhJF
	DqZAa1shj7sRdx5YlJSXjIK1KHvlvBYwXlCyoeLJY8OI8WFuBLnNA/2cQhGaV7Ul
	mEiuori4Nd5IlMiQx6xKBUQxad4cIOzXdRjbS9fOEoOHJDW0A3TV2pnpH+Z4A0Zl
	JLLtSZQiDMlllIqZjH/a6U0Q3NgdzA+csBKkxvj641e4B61RWBjslxaRRBTVfb7Z
	p0harw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395htr1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 13:54:34 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9496156f74fso188407985a.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 05:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796306073; x=1796910873; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VDOI161nIaRdohctDJ1sgbH4wcSfghu4EInOe4diYpA=;
        b=Z+quktXQiyn2Obo19/NLWUcRs8CXjIh6O2usgX6puuCbBUghPFyssS6kLoQauzrbEn
         SsHjQaFXED7Jm+yeUqX73dPlap+HXUX5J7FCBEbqZ64ZZCRDWkbLMGl5o8GhiUhaNjyK
         amLjyPm7w5MlXnM9cS2FflwEgj28ykDHgmmA9Wp97melnOasoN2qiHoWdcJ+u/urNsXc
         zGLT+cZ/veuPG9GLh+blk/ep3Q+HndlPFWS2XwBGQCDkd3J40EaQhK9RsG+qnYxGj2Ei
         qutqqpda/U88W1q4UgwUZHP+DolfOQNd+ZTmhZfux8Yzp9AxAfqg+qHLK8d6fqEard8y
         F1yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306073; x=1796910873;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VDOI161nIaRdohctDJ1sgbH4wcSfghu4EInOe4diYpA=;
        b=1wlkIr+MV8XdZAio6EB31AlP1FQ+HV1gMRb63XZp1Z07zLlK6mgiBhwKsnuwZKMoTV
         lE3yIxECbrk2UpfJ8iPJl7njho1ZPZQ6TeALypoMA5go7RT7s1yj/PxAR728YOw3gFO3
         hCCytkDG4zDy4Qnouj94IKy/Tp1lfdWZbl2PxvUgwAVxr17ZxySS7UVo0i206/Dc3NZl
         kFN2yJ2kHVJIqeUt4JILcegTfE+4QbN3yXEzhC8JCnSMuDGrC15+Lp0hx+2vDooVAiYK
         M3BEymysNbOW3MjgLcL5itJrvEiqfWH53C9HXilKhnAQOEkqceyAraavgTS9MVu44j5L
         Hjng==
X-Forwarded-Encrypted: i=1; AL+hErEWZ5Ps3BjIUL2Ix1rBEy8MoHTcLDQHhb/xxN2UN4V7SNaRgj+C2u1/U1UfYYQjqV+GLdfSvBJ69OX1@vger.kernel.org
X-Gm-Message-State: APuU4Z9a/MnbSMtxhUhjgFxXZeWz4diwQsuqNxDTouyUleMBSWxGQSmX
	idW6x0dynPeC+db0bRPVOU1O2D/hfrOyuEmb0Snnk9xnW2sEt7WVxiYozC5drkO33QTHuiJ8Ol7
	O2MhbGa1y7Af7uCnYz7a7OYoJKGVE6c4o7i+awA2xHroo/Wj9MXKK0Mfx28/XyMoK
X-Gm-Gg: AZFdTZfnSsIJ6R94i9MrIvhTSk7X7RjsXeEw5NKVke3+CCFEWhzGo7lX4Cxi6AcdQMa
	W2rSB8et0XbTj3OE7gY/socdgKL05oRymwTkkE9hLNaoTLSakUtdc5Zfo+PtV/SMGhlGbo6+9ay
	4SHDQTrlqK2QlKhP6Is0dWKwKYkNSFGtrxGtYcq1VYKTvEUV/H4+m7Iw9SVV2tRNShqqi439uPz
	its9cWMIV5x7SbCl77fOu3g7kwtfHGQ9yc0v3yuk3AAfAVEa5SAJEOdIfPBGSuW2wNtW7ilyTcA
	AJ72aGacf7PR9IfgE7LGYVchwCxSTX3DC/SlNJeNeVf11kDNHL8h5iqqbjm1oVbWRxUuBbUTD1E
	d8jf1Ro9heBsszhcOc+oaR+kRq4oSFV0cy9eoEr3pUtYroWPG9JmbBg87IdoTyyWN9I9/OQ==
X-Received: by 2002:a05:620a:7118:b0:93f:740f:5a62 with SMTP id af79cd13be357-94a74816b00mr352629285a.6.1796306073478;
        Thu, 03 Dec 2026 05:54:33 -0800 (PST)
X-Received: by 2002:a05:620a:7118:b0:93f:740f:5a62 with SMTP id af79cd13be357-94a74816b00mr352623185a.6.1796306072759;
        Thu, 03 Dec 2026 05:54:32 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b01e242sm1417940766b.82.2026.12.03.05.54.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:54:32 -0800 (PST)
Message-ID: <f0cf878c-1b58-4a6e-a819-7a33aa8e9859@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:54:30 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: shikra: Add OPP-table for ICE SDHC node
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261113-shikra_ice_opp-v1-1-14c222a83d6a@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261113-shikra_ice_opp-v1-1-14c222a83d6a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b11749a cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=7d6TC2lB0yxs8zXa9TYA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfXxSCGRiF7+Dp6
 KwICQNBnYAmS4XcfSC5Vpq5l/VBgfTjp6n6HZfgDQGkR37iuIiy0UOExiAHMpuCz0BeG+EVvi4H
 2Xk8SaxFCLnuIR997fi7OygN9yybljMMoaNaDXktBzFhaCttKneiyBr2Fmv1wHVXKiV9U2MjPTI
 q7zWpUV4z7aMeH8KHHz2hnpMjvzFkyxSHB2a3gRYOodw1TljsZkw9AIuREHu1iPW/SpJQfb3L3K
 IVbPaCh+VFN/PicY0rk5RbeMD0ZXj9nVa37+ugsWKbSMTwe0UFhFlJ/BGupopyYieDbsNE/4rcZ
 /79IviwL+M69fsYLdZdiukPpMX3Ru9jzeoaoXVX0qjWPf+tjpciz/wTjrTDeRG/lqwD8GG+rhwd
 bPnoa3+I774bIMJQkZmTYtJNGccH6X07QBHZOi3nFz1l7F4/aqmt4zhp/Jxf+VkHuyDPm3FDU18
 diHIPXuktv4cqXvgoBg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX3KfkuQC+YYRv
 XwCxpViBYlGE0K7cvfdpFZYp0AxJiZzmJTACVogYV0giL0aMFlV+yObdMmKqWVSpbt5frqLyJ2K
 E5cOY/0ZuKjF89dxxTqxvpYuPAo7IoY=
X-Proofpoint-ORIG-GUID: zEU2nrGvcZZwVSycE_95Fmi23gCOgl4z
X-Proofpoint-GUID: zEU2nrGvcZZwVSycE_95Fmi23gCOgl4z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030054

On 11/13/26 10:01 AM, Kuldeep Singh wrote:
> ICE run on default 19.2Mhz(minimum) on Shikra whereas MMC controller can
> run at higher frequency(example 384Mhz) too. With no clock scaling in
> ICE, it will continue to run at lower frequency and thus degrading
> overall MMC storage read/write performance.
> 
> Add opp-table for ice sdhc node to support higher frequencies and
> eventually enhancing the performance.
> 
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
