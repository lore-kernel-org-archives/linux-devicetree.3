Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588872;
	b=VelMDl4YyI0kweYcc8DhUUtJJpdKMQjqL9OwR6JEW17iHTHYSg6KWQ2hvWUOfAI+E7F8
	 T1/C8y3VP3RD9N6sLFz2OKvhmLYODWr8JS+SN1fPi7x234t1mN8qQBnjz+1S3gYbGIXds
	 haNYBVzY4Ob+8QsA9T2lauwLhmpKtUrdrIfOTT7zKT2O7kdq/VKSONdf+cLzU87G0mvLE
	 I9iSr2WTjOOkHkrskERZedDiHBm5ijH3N7qpnz0wR4LaxM9Acg9JRjrAzpQK16Bdw19J0
	 YkaM3VxtmZfzUW7h8p5jOUAHLltUzPj8R6CzMK/9jBYyM/2Z63dnlJBtRyTTrdhqSLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588872;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jcqXxzgqFgMAPY7dKetbnJt3egZmLXyNZ5KLt3LsZiE=;
	b=5qPkXNZgOJhhQ2sQUvixxrzfxELVh+twVsqJ65uuDtaZeAqhL3MU1GQBUacaD01VyRNB
	 sP0h/hwP5M/kJs+Cfa++Y01BMncOHXqBavf+pLA1BuI0Rpuqs+BCZ2e0yh/DVorjnvDDf
	 vcVivlpmLd88+10pn5RIWTiDNcTZhdNoXtUdn8SbB1gaOE1bwhGeYWwnuMROik4GSIJQ2
	 GNPA+nNoy7N5oLuf8DfNOkT7ChzW4/MCtghmmvGNXpGSwBAoA+1enIsFqH294dzgUi5NY
	 g/96js7aDLRlI30dfnrKNKmbfHQBqLgCe5bbb7mrZnAZtbN5bPtuT3ej5ZYOvxS560w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LhT2h4Mr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="NG/JTX+6";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD7CA606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:14:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD7CA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LhT2h4Mr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NG/JTX+6
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QI8Z3127738
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:14:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jcqXxzgqFgMAPY7dKetbnJt3egZmLXyNZ5KLt3LsZiE=; b=LhT2h4MrqmbHyVie
	hQtr/u9IMmQCcLyhKu1fNm45DaU6Ju4r2cimZE+XtywJx5iVnRQ7DPXL770oJhbb
	CeVE/N55zY9T8ethneBvHsxJYUD/lsmAGrFLB8k20ZPwG3xJp/X3tHeCz8wDz2RT
	AUGnM7qihUUIwnXc80zQTQv7pBOeHsStumWMM5W0+tC+cbljYehNW9CQymYSZs8K
	Kg40B0Zp8GMSoqipqZZxTkTAmDwfUeS8QjMwctkGXHeb2UG5rn1s9cYZNBgPd/Lz
	rBN+QZvUKaESv7bpaI2ljiZTTn2mDnqapMUrllGnuvBf3BVlWcvvrW2I203XidTD
	2c8HgQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea8wmr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:14:31 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so1607343a91.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 02:14:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588870; x=1798193670; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jcqXxzgqFgMAPY7dKetbnJt3egZmLXyNZ5KLt3LsZiE=;
        b=NG/JTX+6cE/TsxVwzoSEfJyIb1YwMpA/M4ZKbRBBkELY0zlL9BJMaxGKeYNvcOHlsY
         1wyJm/vxQQKyPgR76hIfUVwS4SN8baaeAOoxVh2obIYI8pX6Dh7CnqW+/vWv0kPqQlWC
         g6J5A9AV8IUwDx4eCF2KD/xRzCZcMYSdlffDFgz4xH20wCH//btJ1mNRHXOwkH6L0tJQ
         qtXY7u2LIvHMEgDEOKQCOmKv9vnOOoyNj/li37RfoTHBLez7xOOsuyLcW+N5R5qeBR7v
         a3aUEQZD2t8PJy6Rx1Fr7WIW9l5H+kqXM5uLiQ7iKsiIv8Hh9dYrPb0P4ApJP9USChjL
         RXUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588870; x=1798193670;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jcqXxzgqFgMAPY7dKetbnJt3egZmLXyNZ5KLt3LsZiE=;
        b=CFU7uXfOJokFvD5lsdVvG/c/x5AsabqhvvHAYoiNjqWb0UGAvNvAQ0/4LZgDYpJAqz
         21vxgKtheEOGu3N4e1LjDE/DSspJin0HdruM7IL2jgC2gRoyWX6UVaVtMocM6+mKXU8Z
         o3ShDETmfJzKSKQBcgt6+xriRHT5CnNjZeqtyq5uPn6Ktii5RiQ6TV4Y9DqtfcbMslU4
         G+Tmyz6T3I/w2QXCX8PucI7tBV1LKwQwk9Hpxcr06qPfLIqKh7R+T5pJxdN04KAgRz2w
         ijNAk2faQrM9PGHzMor+5nYzB1cXsIOE/z3DM6Dh261rkaHhqPZ1QPyJfTzurQwaJFM4
         6pQw==
X-Forwarded-Encrypted: i=1; AL+hErHkNE8tSixXxYxAH+l6epwbAdh/UoPqc5Uaiz8/L9lLGnZZmBPhnAf8eW1feCPWzTVvxEU2QBTZqkiB@vger.kernel.org
X-Gm-Message-State: AB4q+uEIY0jE26Aig2504FUormJOsyPqmbrKDeiZkvDt/2zDdi6iJnAb
	cBHndX4mUtscvutM1+PuPeViqdluASAVQV8tMJsZY3A1yAqAabSThPbawrvBvVHsreqtVjhFUev
	HxdrKH+jBV6KJxPO30T3x7DJgczYDr42AbTDihX8Wr9Pq7Em9K9dmsOfy9tzevpRF
X-Gm-Gg: AZFdTZdy1cwR9OohsKnLn16sOIQiGoLcMq5RPkmmKmchImwPgNXRpPRjg2QRTJk8lMl
	WpMJ4TrczSa6quB3KOakBCrka1Tp2KDtb1Azx/Hh7Dy88bDGAzOFugtlkCadeKKi0uTNgJ6y8cK
	PC04UTZZquEyFnmIN3pqD+pVjiLLhRMVUYQdLp2cko7hRhR8ETbQGC3cvptXyoNOwN4pE3D4ZMa
	iFtkloICEmp9CdR5r/vJGj5Am5LCNRQL4PPwOz2g2lMraLOvMIeJkHwOsLB3fvq6D12Uqf4Shct
	eTbhG5zjHSzXDjkLOM2M3AKjESBM35+3pQezBhHdPEMH225luzqEqfB76UbRpMy6XtRP2hCaWwe
	U1QOVTGNAZ1YAu6ZFp/Ui/YVxC/EYy+uFRDrHh0aRqNLAQvgPTZxFH24dVwvboVN6QDX3KbdiVX
	JQFApDn8jZbUM=
X-Received: by 2002:a17:90b:1c85:b0:3b8:b7c8:a867 with SMTP id 98e67ed59e1d1-3b97023caecmr4102985a91.35.1797588870247;
        Fri, 18 Dec 2026 02:14:30 -0800 (PST)
X-Received: by 2002:a17:90b:1c85:b0:3b8:b7c8:a867 with SMTP id 98e67ed59e1d1-3b97023caecmr4102955a91.35.1797588869761;
        Fri, 18 Dec 2026 02:14:29 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93488cdccsm21504027a91.0.2026.12.18.02.14.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:14:29 -0800 (PST)
Message-ID: <78a41b0c-6cfa-4384-b2c8-86c77ab0c46f@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:44:18 +0530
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
Subject: Re: [PATCH v2 11/17] arm64: dts: qcom: hawi: Drop invalid GXCLKCTL
 fallback
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-11-25da554ab8bb@oss.qualcomm.com>
 <af6o6tmfr45oxt7zft3gdppcer2v27twsavpsgurp3e2z5nt2f@3va7vii2cwdy>
 <20261216-flying-meerkat-of-acceptance-b51e0a@quoll>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <20261216-flying-meerkat-of-acceptance-b51e0a@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX8H/WyUPGRD96
 Qfk2ZL0iG6TISWXGyhVhXWOT2Tg4Sfmzk5mLIrTyzZa2yT6Nmbyba35H8L0LqIZ/zFFGcOnaFot
 DK6E89o4hGIW/oIbE4D6EQwmCMuqfhasoMcDl9YoCnWzwqoN+QN3fIZNZdQFQnKEbqUi6Q0L6WE
 bD5OfYuzwgxGITBHH/zmgFPYqx/mKGdEW9eT4skToAfFuTPHqMmCM87eyKWDJbZLkQK9Cls3UDO
 fFrGVT30pM+sckKQsmMqLu05GkisjwUA41zc4prnX4cKmwEidVUydiCm1QGxCw1tOjfDnHqdSjq
 hKqyIyHQKLPBaTxaVXRRdW95aMMHfcBov5a2axCnTtkADNYCjT113SPlbdRZhSf3xSpbrsxEqUU
 4HoVm3r8ZDtmcNcdVZyEWUp2t3ppCnLMHYwqzD+cAbuDQU+toNcs80t7AcUy5/6hvWGFOgHiQaT
 J0ervJ5BdiRhku7tbWQ==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b250787 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=oLb3PQInjMZhCtYDMWEA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: 3nxInb5-QwnhEun95_3-DGy1evsKIwBm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX6emxvLdLYiZa
 gR8TSVmxcufyVrVC90Xk7pA+mK0I3o4iUXGkU2sZgsRgczi5hmCwK/p+M3IWLBhrKgYVTDVDeuR
 NAvfSVnbhuA3zQarlbDhL2xPoO77LM0=
X-Proofpoint-GUID: 3nxInb5-QwnhEun95_3-DGy1evsKIwBm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180040



On 12/16/2026 2:37 PM, Krzysztof Kozlowski wrote:
> On Tue, Dec 15, 2026 at 08:37:02PM +0200, Abel Vesa wrote:
>> On 26-12-15 19:00:36, Akhil P Oommen wrote:
>>> From: Taniya Das <taniya.das@oss.qualcomm.com>
>>>
>>> Hawi GXCLKCTL does not share Kaanapali's register layout. Remove the
>>> Kaanapali fallback compatible so the node is bound only by the
>>> Hawi-specific driver descriptor.
>>>
>>> Fixes: 6045db811eb4 ("arm64: dts: qcom: Introduce Hawi SoC")
>>> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
>>> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
>>
>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>>
> 
> Commimt msg is not sufficient to justify broken bisectability and users
> of the DTS (including CURRENT user, so the branch where this is going to
> be applied). Please do not accept such compatible renames with such poor
> explanations.
> 
I will update the commit message to explain better.

-- 
Thanks,
Taniya Das

