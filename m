Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261398;
	b=MEYi0d0+DrvfUAHVseZeS/C+W9i2gsD/jFKbuQPpxAvTUgVxTm/nwvoQJnCfmZn7hxhv
	 dSoHFsSQLwIaZNMFp1oOmc/Ak3PLitS+l9j2KEn8u559mP4nSZq8xfPM/z0VpPQJ0SvG3
	 +LoMX5weKvwMnJzxgr4chwOt+12EtCb2lwepd4ogBxeLVP91VrfEEmNC5D+4I0/Qkp6h5
	 Ju9IJUDjG7bO50EL7edSUVqyAl+33tb5WEg5PY40bh7FO+MdxdUT+AyU0Z0IJAAnyLkEH
	 j/71Lrzbw0DiA6OoibpOM2aZYEhzhIuxG9NrZBdY1/Cyaopf9y/FFWH7OfrGqc8fXtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261398;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=29C7OyclqRGULtxEXhk1JsryWY/05pIoeeD+6inqHNw=;
	b=pH6rGQzZVnS6loZyl0N+hU0HxtBp7dc5nleMNVI5PV6pMXhgiRs0PQw1WkNmrSnfoBrd
	 Mgej1PSuca3o3apSBciSRMozuO79XYlQBk6Cwdq+i//1yn1YUsmpt238jeTQEcvIDMhom
	 13FiS4UKntaOn9+a3ri9e+wOhzLZbBJGr7XoNmv9JSM5DFmhjKuTAh489BXea6onNXVv8
	 wnEr2n0x77PdWo/j8DdAk/91UNM8ZcoeIKCaK3fjCRWdRhIVyE6Vz/02dOgJWffPLnLSO
	 Z+NpT+2oV92Y5SewuAG4EhDWwERS9ndtiUKu8XCPTvniCvA+scc5DNkFrKtzUOkfTBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H0J8wn3L;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cVtUYuL2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E87A2606A32C
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E87A2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H0J8wn3L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cVtUYuL2
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjw7Z1132247
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:16:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	29C7OyclqRGULtxEXhk1JsryWY/05pIoeeD+6inqHNw=; b=H0J8wn3LMu+sMUJw
	VYi5z4/NFb9RZPCXOpG7AXB+HZRm8juasGD71o7R2qTa3NBSWD3qw9F+1JyGzLc3
	o85mXlTTlXwfYh3row0+HOCgJsybSEHzZCfvl7o9s7deetT8WKLxmUfkCII/yPFw
	zg76WugUQGydz95kj6Y1TKMSGI8KYpF86m0t+EexTc+1OWxSdMiDoy9lE2pszeRE
	pKv5NLWmnA+OhAIbW49QNC1GCaaJZiU5Scopb+GLR6frCQsVskDnExKB1g/bJXbE
	D+QthhF99uvV8VtwkxfZ6jCtMWxlJNxc9hhRV3Mh7s2CO5dehx9m6bj8sTY5zuSJ
	veS4WQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxphfxb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:16:37 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-945e8a244bfso16948085a.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797261396; x=1797866196; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=29C7OyclqRGULtxEXhk1JsryWY/05pIoeeD+6inqHNw=;
        b=cVtUYuL2+W6gqLY5tQkAJDyf22rtJXqn4Q7IjstOwQNn2OwD1Ajv2e0eFycoJql8N6
         auZZcSq65menP7RAj5PAcTwusBkCSAuj4d6u3nZAK4RP8nXvQGVyYudznIkHBzy56f/+
         tRl6sVVxWjWRCOIjFndf+gESMcuUgWOZR/ik17sMhWDJd/oFO0bNeJKl+xR6uNRTrLN1
         RDXmzN0iTxfzdb3s+8rLDO9eSvXZjGYwdbYjKSq8H+qk1TY1bSItE8jp417ITpKNwObT
         7mOXCsp3BzNfA0+goG1K2xQGjv5IFdfJ0+AqEEs1J5lW5vItO1vyE2IjIHtCWJEfMV0F
         OGCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261396; x=1797866196;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=29C7OyclqRGULtxEXhk1JsryWY/05pIoeeD+6inqHNw=;
        b=Qqtyh+GdgPIoG8Qof5qT8RU4gEfWf/4E0/Rqjay3bV09n3UVo7Qc9VckkdcuMrS8CA
         5xiM5p8eBVGryyzfSxu//0uj+FyXVpa8I+o/yOWowK/+ASFvZbl2/9Eg0iOmU7FYRD72
         VUpwrMd3ZIIVYB6Aym0wObfHVWTGr1P69xi0p/sb2WSsNyfHNitsWF5gRtqCl7rxS85B
         A5XizQR1PIKryRWBAqz57U1TKKlscslUE6ixFH4egBOzFinmSYsg6wVy0+NUYpiTEAiB
         XAFbUwdV10+5sj3unFZrkPpsMICTUTJI1Ah26QltF4Szq2jwgNsDtLnsxNzTjDs8lWyO
         SJ7w==
X-Forwarded-Encrypted: i=1; AL+hErEB4Zq8sYPkKW62WEn4HMBb3YxdJFX1OZzpv/K6XD+ZRzfHSokXw5syl9KCiScDlLn0fqHNdK9IWCld@vger.kernel.org
X-Gm-Message-State: APuU4Z8cIpKtT5aA5PGEW0TinX6kqSXqQcF8PWUZYIdFCSrSioekkdUN
	aWkzk4K9B0WqNGpSVCI/dDeIpUEHAwpLVPs4b2VA9NGuzr8PyoEimhggb9OuLwoIWTEURUDBOVG
	RU511kuY5LOe9mjnEedd/S861AhwZnxrEx05n9MSb+jO3Q8ipcUKnMkv8T54q/TF+
X-Gm-Gg: AZFdTZce27b/njmJ4RYxSd5y8GTqqV5TLBkh4l1liYknr7e73bbekm2XlweWtbRlopz
	OMNCQWZePy7mOxPsYOSaL13bkJN0AcAxKnBaW3Iau/kop32+03BwRFds1hWbqep0uZlr56diHtW
	JyTPBBUrIZSCo9kjdW3jAU46k7RNFbi/WucEpsuBmeKpSDK7YbPaPMTQdLqfetnov+uWw7AqxNR
	Onsw22RnMzSlAhLnIwP928C5IGyxNIlqxeNhlE5XzUbftni9N+CPy81UGJIcVO59aiPPy3bDven
	ahpHDElsF6+Goo/Yeo/ZoF14rPBcmfCd+zcsogaCF8zZ6Qxv1futDSEAweGYy2TbJ+HzwLYPs2n
	tjIxOcqBHSU4wqRccSrN7gJ7jwd5eK4fLMHf7IijLTv6knX1a0RKrTxhkAQI3w4rcq34pkgA=
X-Received: by 2002:a05:620a:44cd:b0:949:a1be:c22a with SMTP id af79cd13be357-94aef31e3b8mr2492019085a.3.1797261396248;
        Mon, 14 Dec 2026 07:16:36 -0800 (PST)
X-Received: by 2002:a05:620a:44cd:b0:949:a1be:c22a with SMTP id af79cd13be357-94aef31e3b8mr2492014085a.3.1797261395725;
        Mon, 14 Dec 2026 07:16:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40acba17dsm2188493a12.3.2026.12.14.07.16.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:16:34 -0800 (PST)
Message-ID: <d1c91a14-8894-4059-acd5-388387b934a8@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:16:32 +0100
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
Subject: Re: [PATCH 2/3] arm64: dts: qcom: mahua: Fix GPU OPP table
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jie Zhang <jie.zhang@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
References: <20261214-kalambo-gpu-v1-0-9a526e4d34fc@oss.qualcomm.com>
 <20261214-kalambo-gpu-v1-2-9a526e4d34fc@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-kalambo-gpu-v1-2-9a526e4d34fc@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfXzSXDWjrKTDnb
 lcMoEHxQIf6hZPlJgP7jCY5OWd/qJ+EKfGUR1+LO0kIuvhr5GkDz+aRuUujFA63untYBge7YFyA
 rTRAoL2U5plNjSAR+pM05Rt1wIwX7F8sj/IUnFp0FyVZmLzl/e/jaTOZobfx/fm2nxvCiDx0dAh
 FFyTfsUt4ATGH4MC742dhV6JFar78TZCWZ6zAlDGjTOmCzI5jMjkVLv5FmSjoeHaCctWpOxpi1J
 TxoRL25FA42g+bSi5lXISQE71FKyUmh7DWgeknPEmw94wLC+VKtlJZozgR5adMvXmxU3g4uoKXY
 YNLAgPW/CiPi5y74BkNC1r5crXEAk0JgU2iOmwbI/jsfY4yLEK2P4egjJdWpBhoWwhGCIpd7ipl
 TZdDPLeJS/DdbrLS6LJiwts2IHg56JM4sXqGcTgMq98g2fdLhcZM5St9oALzQ1TJykpmUx9treK
 FZtv51GWBkcgjciZSSA==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b200855 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=RZV5228b_HvHySDvC2kA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: h772cvsiSZohVjxCVM1dAZFQ-F92A_60
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfXxt4rcI5c+Lp2
 mneHYAvpq48tPvfm6Ex8P7aN4ZiyGNHZHMmK56NOANYuQ1bwE7JFSaW10IsTjCEUHxKRXFCYarf
 hOpfY0/JNfLLx4qNdRlIPwc+GirfuW8=
X-Proofpoint-GUID: h772cvsiSZohVjxCVM1dAZFQ-F92A_60
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140060

On 12/14/26 3:37 PM, Akhil P Oommen wrote:
> Mahua inherits the Glymur GPU OPP table, but its bandwidth and ACD
> settings differ. Replace the inherited table with a Mahua GPU OPP
> table to fix both.
> 
> Fixes: dbd5d59091f2 ("arm64: dts: qcom: mahua: Support GPU and GMU")
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
