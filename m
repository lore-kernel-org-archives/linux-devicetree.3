Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359828;
	b=kmTUZK7xfI1Ty92L2g0hUlIsVx6PQj2x7BWCGZD0PhSwq1cAOi2Gw5NYAheIlkKVP8Tn
	 yZHp9/fu4uuRfvub8FRtnB94WFcaoCCCAaAwQ/VsKLyUBPp9D1KR5Oa2ZK/nUQvb3ZOTk
	 1nGz605JRuAuf2M5+Xrhhq8H7xtqP0SyUfZwqrnBi+iQGTZrPXR5RsMxEK7CxUlHXXB7O
	 l2a5theiBdxugxzVYSU1L8sVrTAn0kYP7d5Zjflx5PC8rKcaXv4A2T9Ygb9JUB4CpZ72n
	 nSOaY25MaPBrIPF5tVmQGIC+ReSdWMAxOT/o4F1lH/OfXaJBCvkDR9NiawxPmiSqnUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359828;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Iyu9ws48A5uO7gkaE3gKxY+CEqzlucYW5kBXRxyRXdM=;
	b=dwOHn+wnljtkYkXzZ07pTAIsllVIYUJ9jvwxDVQeDH7HBUhBud7jLo6EwZNonUaWdsIs
	 rIHMfvhq1p7eBJ9dysyDAwkBMKg14k+WrInzXQ9r1lQ6CyVFaJE3FPzaUT7DNQ9cnqDI+
	 srcMJxCmtglPtk8Km+rN7lCC+GioD1Zjcac8WOBmvpRM7UJqdBS9E9gBySYb0+bjI69UH
	 5cHEhj6VhrARy19cmUr7pQbUiowUyZUrG7Dq8JfBI2HEryhfYl7WkYSKNOiYVdLnRV23o
	 FPeVgOhTcoXaz7x6KLnqBvpq/Ko9Z1/SSpc8lpJZIbtGfAr2g1YUuTk4/auLGs5F0xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kMP6y8fO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZJ6RJuOn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38962606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:37:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38962606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kMP6y8fO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZJ6RJuOn
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwYZc604504
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:37:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Iyu9ws48A5uO7gkaE3gKxY+C
	EqzlucYW5kBXRxyRXdM=; b=kMP6y8fOYhZcPrCb/zz3uZR0naix9lO/kcVCH3P0
	61m124bnOJktxl5/BBFCIoPjDquNLO/GVPWbDwB8WaNP+sN6p7mdeuVSLLr2xrVQ
	CyPPZNFbw1FMvN5lO4fliajYG7MCWDv+dt9BmR0OT2VwJok3SGA3hPHLXOvjI4Mr
	uknGZhRgFP4N9XhZMXZksDIupOgKfyijKqh0KTd1nZeCCJPq12p8qoRvlW+YPGoK
	Iq4NYLjf25ZHgMEF8a7QzAMSm23yUkcYVxU2LMPD9JxKV/fj9Pg1qBRDXELKeWDL
	Yr3quC6/9+IMUwLrBfafc2n69cb1D0PgxO7P97aU4m7GvA==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd53ufj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:37:06 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7db11133c3aso827906137.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:37:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797359826; x=1797964626; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Iyu9ws48A5uO7gkaE3gKxY+CEqzlucYW5kBXRxyRXdM=;
        b=ZJ6RJuOnrYeNJ42vG/o2wLeHLlonRwoiHf3KNlKtQTVZFLrCEaYVDYrPJfyDkGOXTO
         8SGNGF8nm5Ashvkqrn7+5pyLpnylAUOhHQ971qeT+047e1Dh0pLbeihEK/nnUs0YGNb+
         Suz5uoyD+nMdJFSfCVc44+D39Lg2YCTPcqaoVvtS0tfRtTFA0RzwRstnreRz4jzM30nF
         6WsYsSaWCaDUioIaGDfFM0Gi/RwmTuorRhJfoHYlElg6uNYbvnFJC7dLZrv9j+IJtZ6x
         408wyBL398hVgphdC4ez1VhoAnTyqaPBydGGjoxzXSXJpeuTvuSiuryg4oMznpFeIL2I
         4xxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359826; x=1797964626;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Iyu9ws48A5uO7gkaE3gKxY+CEqzlucYW5kBXRxyRXdM=;
        b=xfmyW4awaSXp2o4IAHG69vrev4OsC0bfPo+BxuVILRJ3l33fjY2VtjVYrU9UQzDP6I
         OqANdiEQu2IK4pRFtJ8mp1OaH3e7cJi1OakCGGgaVZzuENx0a9zBEpynVaMZuNzhn8CC
         vwggmOi52ojp0gD58kEZe9XtJLs1ackBMAUc4DIfUUsVRIccYXcSeTbrErNPXMSOgBa2
         skoGeoUV5Wpa1iQPdVgsOAWy9wZjC2o2J4aTkmoVwSg5qvG556/i1zTk8PQsD5WRla+B
         6G/x8oBEoVsSKROjWtmCaM1K8xPHL+gemSWIqmiXy/f8CzWXqVJIKaWVb0uhS3LDIe01
         3U7Q==
X-Forwarded-Encrypted: i=1; AL+hErGnJpZglpGw7kf7w/gh2Y9LuAtUnoJLMqOidPxS6bkeumj7V3wBFW6qpiCBEtR75wMIRWEb4rp5nyXG@vger.kernel.org
X-Gm-Message-State: AB4q+uF1BO6SfgSpv9MwDRvbbvWyd7UEo+8IfMHGLqxMzcQeiYrFmfRn
	bSfeTWFvsjoXZd3Y15hwC816y6XlWEzkuLwulK/R0fOQLFWmcIxBOnAhLaqRvrYn00oDxNVNTBs
	HwNzWol4CNjoMTQBAoEJ9JNgt8WrcRKgDfBUMBABt4JY2ejvfnRFPKSciPQRMuRk/
X-Gm-Gg: AZFdTZfDxCAPJeYju2m3T0vHImXBzl9bzOcaa8ttOlNg9mhU+QGCWzhp4U9BXYKTnq8
	6aYLuX2z1lMU7qRDYhMZhCklX+l0qL2jib57zWumVpAF5UfsaP4+aSlRFcf5dfj7b2ebwUzu3Xu
	cJF6NKx2Q295WfnvHxhWr53ZEwux/ek3sUbjemT7rJ+Cxb8pPOWgEsSDHSIPVTamjUpcNeheLpr
	JqfeTubnhBTV2WTm0sSBBA3YVyy+R22G8OezUdxwHiSRQ5K7g2wNeI65B7OvMUZ08i636VNvg65
	P3FP0qETbgHSF36X9ZwWnMvWGh1P7bUTG0sWkHOhnHGC0nMkIF3Iq/bKspENcASEIskkWn9DDno
	e/8wrQhsjNZeLqR3MzYpcNKr4JvUQTocKnEEbelt0wQqNAx3ebUjSEFA7Erfc4Q7qnG5JwY4B
X-Received: by 2002:a05:6102:a202:10b0:7db:177e:825f with SMTP id ada2fe7eead31-7dbcfe6501amr253333137.3.1797359826061;
        Tue, 15 Dec 2026 10:37:06 -0800 (PST)
X-Received: by 2002:a05:6102:a202:10b0:7db:177e:825f with SMTP id ada2fe7eead31-7dbcfe6501amr253320137.3.1797359825522;
        Tue, 15 Dec 2026 10:37:05 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm163347f8f.10.2026.12.15.10.37.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:37:04 -0800 (PST)
Date: Tue, 15 Dec 2026 20:37:02 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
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
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
Subject: Re: [PATCH v2 11/17] arm64: dts: qcom: hawi: Drop invalid GXCLKCTL
 fallback
Message-ID: <af6o6tmfr45oxt7zft3gdppcer2v27twsavpsgurp3e2z5nt2f@3va7vii2cwdy>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-11-25da554ab8bb@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-hawi-gpu-v2-11-25da554ab8bb@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b2188d2 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=tzBPL-TomHu0MZ3JZtIA:9 a=CjuIK1q_8ugA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX/grAMtOMukA+
 A53wjbECqR/6HWoGjVrtQiQ+UHKPFp7o2C0219ATUeZhVcS7DfBigI9ZmQ/Kcdcl8vYRuc5ntgR
 9o3ZlP3EQPIPezgFKtBTKMgwmWSwemAg0TEcXGqP/1pCr+UaqywICggrnZkEJmRdt3+zFaBzYIU
 6HrEDn1QCERB154kpnpCGdziou0K9ntTef2Xl7HKQtfmSc9ohcXJNkft9DIkPGtE3W+Ccb2xH/d
 WyOFbGNmPf3GA8tXQR0lXJbGFSF+B/dHllKzeaKK9aj6BN7X6ZShvhxG/UgT/W3bXYPFv6GjwNU
 a2RmMTFLZawY7Xa7M8MaGs7Ht4/bjyipf8FKs9QWj7A2LbyC0nXpzrXIL7+WoDMDNvld6luwxZL
 rzsclap48nT2EMcybO4tVvyWt2MzoNxEfIpfjXPGBWeW85DGz20+ALaTSJb1zFO9MtiGAWBt65+
 NLoTZSWnMn17L8cOp3g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX+LRrVwVMQVIG
 gDo0Sst6VnsM8GmwHuyGSGl7fRTAdNhY5fSIXzJ6wQLYFGou5lBor4+btcvR1kd/OecDLyGkVlb
 AjCSXFaCbQzQ+IYC+f8bhJpMGnlHQyI=
X-Proofpoint-ORIG-GUID: ta_a8-NEj7P8SQnRfCuV7XkXDc4ChV64
X-Proofpoint-GUID: ta_a8-NEj7P8SQnRfCuV7XkXDc4ChV64
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150074

On 26-12-15 19:00:36, Akhil P Oommen wrote:
> From: Taniya Das <taniya.das@oss.qualcomm.com>
> 
> Hawi GXCLKCTL does not share Kaanapali's register layout. Remove the
> Kaanapali fallback compatible so the node is bound only by the
> Hawi-specific driver descriptor.
> 
> Fixes: 6045db811eb4 ("arm64: dts: qcom: Introduce Hawi SoC")
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
