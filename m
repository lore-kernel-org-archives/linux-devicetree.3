Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986704;
	b=oSxnb+LhkbRZSMBw8y7/jHQJeiEU/MLgBJy3GzxJa0P7xcdySUemOqSFJeJQO+q6NtmI
	 LwlU4v5Y1OVbWXGbYbfVH86xR0SFlX1Xz+kd0RiwPfIdCUydn7c5xWRktvq6uN6++7092
	 dWhOfvrAmR7XPFHE7W7mqa3bTlG1x1LmrBQVKsUT5INBmoFRZW62Lz1rxYXBlGBqjYcV6
	 7b4vuS5/fV0lc+PGwyXuxxMYpFRC6s5JfHiAiOgp2ggn7b5o96j3E8vH5GdQpJKaTl6GQ
	 LpQyRmJLJV+Zbu5tp4NtZosOFVBT9qhMS944cePFLzGAURe/flVXofTZiYjdUFcVUaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986704;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hcuSM0/nLIVnUtTSfen5tKI2JnUYIilWfxYKDIrnCic=;
	b=HHdLweROluQBTVS2h9jjon35zzGDUAT/zcu9B8SkZcpNwIAO6AVh3Xq7Uy+Yiog+mmW6
	 G552pm/lyZr+ZTdR0RdkXcfuZsnP3ePFsxkyiS/mwLBHW511igyFBG3hE2wYk+UuN6weO
	 kUe9nGDbZIyVjRq0w727Bm8Cy4HbLKAuTWwy1uKRG09uIsEdvNEJFJfof+xxODO33MNHg
	 3QTsDZ5i1BcJGLOMYbu1L0qdtOiCTlyR4nconTuvHNRUgo4sJ8GBa6c75ImLFF5v+ONnm
	 30Y6xtZiT3JM+Zmm36HHJEn5/1lM83C/NKoljZYh4YWRmdqh3BpeTOUVoPrF/q90Vlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oy51CGFZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hvrNh+Ne;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB353606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB353606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oy51CGFZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hvrNh+Ne
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pV5O3513050
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:58:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hcuSM0/nLIVnUtTSfen5tKI2JnUYIilWfxYKDIrnCic=; b=Oy51CGFZOQnmfNKn
	4W+E27s2XxLl68Z2zGzeZbRy01zAhyt0uVlPwvUHMIHjLeXQZu50SQYRbzZKepbR
	xp68LiJzLCerfCB2ip+TjvbAe7RFrTrpArJIXecWl5BKxlQ2kcWxCLki5R0vsH/j
	/KRCiL7V0Q/hkwjIwlcM0RayrPoI8FeG5FX1U4RqN7X1JcNPgdTtGQLux/EpXf1k
	TWknEgPOsN9GaMG6EAGIi5b/UUIegYTYPDDTFaIvDeJqat0mjW6UnNZF0jqMiS2v
	/edAjXi3TbbIAYizPoKlKdt8y/aD5d5P7Z8+ddaLlOSz6u/BfleTKwfaoJa92KCO
	Fq8vpQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdayb9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:58:22 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-923d08a0c21so949406d6.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 02:58:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986702; x=1797591502; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hcuSM0/nLIVnUtTSfen5tKI2JnUYIilWfxYKDIrnCic=;
        b=hvrNh+NeTo1xtCTO4Nk/Fu2ThxHcemWtan1dFeAHDphcQQ/meO7leNDAb5pkb7TK5G
         S2GJUbYsSNeMEADVRMVZ1J6FvyqvGuSbr3TSyd3XNoMI+yfOb1HCZIgkrmG+oj5p148w
         UDa2GlBBClqFC3+WpQwlY7+eeSYleTpwoEK6JTkuLF1tH0X40Ytny5zbVMTBX/HgcIy9
         lxSgnmZbbXAvQ/a19CRXNGK5JbBHLKx6qcuDR0qxOTuDLDcVlck1E2GF43IE8LlasHp1
         fkjjJiu1oQZIiZqJiUyqMQsWP40Ao0VDGjxzQvfdEhuEpduNoaUTvp8f5ZSJ61niCySN
         bFUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986702; x=1797591502;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hcuSM0/nLIVnUtTSfen5tKI2JnUYIilWfxYKDIrnCic=;
        b=Qmpi2gCEbl1uvGdw7490+BkUeK55+G9L1e46UhC+LA8Y/dqLnLh2OQ5qOsSEewIuv7
         vV0DaixoTK9qHmH/e8jze5D5FAWIbmwAc/xjWsYPo16GHpjNbKw+MZ7ErwBcRcLDYMIJ
         k8N6z6FowwU7HRPUznysnl0jFNoBEMrKHQ0I0QtPdLrY8vhfh7XopgxcSrVk25xgbw7C
         5q153UOHYVKToi3DZrrQZXwgGjGb1nJ24emwpcGkQqNaoqnoCPtEGCwA+99JTjPrzxW4
         mPXYdCnESvLr1fxIDIJrgtyWGLxUA+5BUEieCdJakA3IN296dwYG5YwEccb53drkWbQD
         RyNw==
X-Forwarded-Encrypted: i=1; AL+hErHFWJYRnHcV5peg0qJcNf/BzBOR1BaAAApBmttPHrlk5F2jt0WqCJ7622esVSmEy043k40rg5hfHOd5@vger.kernel.org
X-Gm-Message-State: AB4q+uFNRPaM1Hl3VvsQSIZoWiHRkEXc/fnDvRKKdiXD9hBn3E6LAJ70
	EBuvnxv7qX5v6nbRRT0d1kN2yb+6X1SJUGW1XWBMe37whQuTexeWNLTN98DXAn8lhRuQcb1QKee
	loS9vx8LKXc/JCrbz9J612cqRzRK4RtCFZhycFfFPdFsoZbeqZC12Ou+TklZ9MF1v
X-Gm-Gg: AZFdTZdT6ACvtkCQTcB727CkfFpFfr/gAzBiLXHAvurHBNvUy2gmVf7kTUKFTpDLZai
	RNsPLcYmAvC8RbTxmx+sWeCX5YNF0GpivPlqtjAqGuv0J+tpLpvLBucS6hrYZcWrz6kcLJnBmIO
	DRNcAYTdE1280S6Sd/x6XvZvxDmrw1E9m5QgM6Q9OlZL1Tdv/RrAhnWBAuoPd1/+a3/qREkz4dU
	gl7HZxI36INNBwDFzwGxm0ApYPY/zWR0PJmLZW1c8u54787J5qMaF1rT6aerbWGDi06erSDXC5q
	qDEID9Fd5MPRYtxiBflsPkpFMaHpU6JTUgOMFXrdY2BBU+btrPF0ZASEhwqXuVjOpxGO/gB72m0
	hZHD3YZTEmqWT1N3SVPB4Anpq0q1+rnV/+RTsKNqrrlnouFM0/KZy6dThR7Afj834nzgQIuo=
X-Received: by 2002:a05:6214:1c41:b0:921:2f88:41a2 with SMTP id 6a1803df08f44-923e56f99a0mr41398616d6.4.1796986701699;
        Fri, 11 Dec 2026 02:58:21 -0800 (PST)
X-Received: by 2002:a05:6214:1c41:b0:921:2f88:41a2 with SMTP id 6a1803df08f44-923e56f99a0mr41398316d6.4.1796986701332;
        Fri, 11 Dec 2026 02:58:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0ab174esm68866066b.65.2026.12.11.02.58.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:58:20 -0800 (PST)
Message-ID: <891145b1-3048-4d17-acbb-d0adf85f2879@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:58:18 +0100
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
Subject: Re: [PATCH 2/5] arm64: dts: qcom: sm8550-xiaomi-ishtar: Enable the
 PM8550VS PMICs
To: zhongyuan026@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261209-upstream-ishtar-dts-fixes-v1-0-361388b8e19c@gmail.com>
 <20261209-upstream-ishtar-dts-fixes-v1-2-361388b8e19c@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-upstream-ishtar-dts-fixes-v1-2-361388b8e19c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: vp0A5Aqrtrb4HVBn8BK_RHaM4f9cC3yU
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1bd74e cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=Z6aSvY0GZWINIaTATK4A:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: vp0A5Aqrtrb4HVBn8BK_RHaM4f9cC3yU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX18WE2IHrfKwn
 luS1YjQ+Nw93g/2OXAtqGpcJI/CytqEZ/RLGVeKGe6P9wd2PEhj9CsmOE7615sEv75x751WbZR/
 6w7PD1zFiKsnS00CVy0HdsFgLP5GGYxQmEPntpua5DUy9oGmj+jwZCqEP+8+2U1Of2Z5UUTLwVz
 egNsUKqvxtxDJuCD8JxiiV4H60w6PTKRQyE1KUUL9+Zv6W7QLprPJ9bdrd7JMtDzGXmv3yvYn56
 jvrB4oNNESnz8q+0TePLZT6rltuvNAHxoIt7gKZLURYumsGKV/1ZH1gmWjAA2bXqTS77G1s1yKy
 llA20d/SMMGu/IpTchtP/O8RPqLlA5cmzAWBB1W2qXGxjYgfrXWpcumHkhXJudOb2Vxs1pTBlpj
 Ci/UnNBuas8njcxWIodJQPcTxBWY2ak2y8sVQOJ/gXWGrVLGm7es5UQyaWrlM1iSnBKATuoLirZ
 02U9ZTlSHeFWWguZ5LA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX1gsZyDk1uGqb
 62mBO5aRxsstopsAnbZuECiyz1rbHhyLi0oO8xuceb8rekZDGdqnN+8Ro3O2DQ6tPmC62DcbKc/
 clBlwJYJQEqgPqDwkxuwvMHoYSGDBPw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

On 12/9/26 7:15 PM, Zhongyuan Zhang via B4 Relay wrote:
> From: Zhongyuan Zhang <zhongyuan026@gmail.com>
> 
> The board has the four PM8550VS PMICs (C, D, E and G) whose RPMh
> regulators it already describes, but their SPMI nodes stay disabled as
> in pm8550vs.dtsi, so their temperature alarms and the thermal zones
> that use them are not registered. Enable them, as the QRD does.
> 
> With this the temp-alarm devices on SPMI PMICs 2, 3, 4 and 6 probe and
> the pm8550vs-{c,d,e,g}-thermal zones report their temperature.
> 
> Fixes: d8c28a57051b ("arm64: dts: qcom: Add Xiaomi 13 Ultra")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
