Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249511;
	b=3ogCswoItMdmspZny/4/dSJEIZ+FPtYohEG9WAAWBq0Ggc6yKvemw6ke31ERQWJW+gl+
	 ODbbmOAczpRgDuEK1NBSVOOsxJ/Z2Mf4PlYklb4KGGIBqE2qmawNNYZQ7hu4Sxu+OsIhG
	 Z66u+OvplFEfiHNruOCBiun2B6gxsV8RbamBe83xegL60bRL86/SSe/GgH2nlpMG3uvjN
	 a0sKJ8a5pONzM/tHNVaukRKFQJRXGsRQ1T6DXTeCw5AnfxNUqfnGiZq8msn4QuQi+fNcG
	 deLge2P52l+WLx65midMFwZzCyVQk2N8OgeKhLoFpZyxdF7wrggv2aTZxXMxZuvuyfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249511;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lskl6cCV0BmUXdCIrt4O3DWfbQ/8wI8B0pthZJB/1Zw=;
	b=KSA5H+GOE0miUgzkO3EGmVaRmBzcRgNQKudxQLxeR4C1zVNQtBoc22pf1uZM2UJAYOlG
	 qQ4filyOtUr6rEeViHZqnK85ACtq68e1etEMR4qu9kL+oV7BX74t6xigtpen3kJ3tTs04
	 nxHNR00RrFJnGjzwMFqhwuPCKwIxuPPIkJ3jQeRZm+yo+Fget++6pM1bXjfPPh15yaJz/
	 xN+rymfhui/ckDKPIBC7/+ozSQvfelP+37ntSUluuwfZvGIjX3p42Dnugj+IIlrvn0Mc6
	 3dIZwNKIsYiCxT8uIsG4aGY7cwiBOeSyAOAYw1Om7QB30mCDKlZQjqCjJb6iTqqyZcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pR8CLasY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E7ETcwe3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DAA5606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DAA5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pR8CLasY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E7ETcwe3
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHCtl038997
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:58:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lskl6cCV0BmUXdCIrt4O3DWfbQ/8wI8B0pthZJB/1Zw=; b=pR8CLasY05eaX7CA
	n7zFhsPcZbpuTkfyTT8NQd3UbswohXBwy6bmyCK2H2NXVSo6jL7XxsoSXYqmXlF9
	IXHGSjD3+tAXXJ9WoanbjcSQdoExfu6LaYJtBoCII9UT2/ztU8PIuezk/+u8+3Rd
	ZGHmZaC1CcCg/3rXXF83eqrnXMs+Cwv6IXFOTwFppbk6wGr8vXl/4LZF1ZvZMcYw
	TjGkGtLvZuV/r43zwOkobvbigUhrx1vva1pUy7ouuVJC2FM6sLU9XPFrNaTEUS2J
	xosmN4WJWab17Bp69mb2qRwXcWJKmTsOiel4dJmVhmKW3H6ncvRcSQJnf44982AK
	pR9V1g==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2gpun-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:58:29 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ea8072fc6so8177841cf.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 03:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797249508; x=1797854308; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lskl6cCV0BmUXdCIrt4O3DWfbQ/8wI8B0pthZJB/1Zw=;
        b=E7ETcwe3T/zGAige/KrrWTzGENQ3jsxsOgUNZ4x+/TjxTRsgns2kfORZewtDDPsgwq
         9TseFQXys3pA5OQYFnGlpqA/Gvqx9RPbcvRoQba6DCjWCKaMOYtDBCvnsTeUyOtvgGZ+
         HPvljT0P0enPh5GrUF1eOPFZUfykeJxdiMDB6RWDzOMYnvo0oa+moTTAd/71Y4qpw8Hk
         X5hAws6vsZEPFj6QX60r3DcQ2xO5rfHZwayuq5V1b/TAC3v2JKdCFUE6bWVL26uF8Ib+
         IqJUROjDGlDMjbO6YF3h0iqX6OLbWxm1Jxkz0pqavLzqAai36rABtwCY2PZpCVAqppsz
         yD3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797249508; x=1797854308;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lskl6cCV0BmUXdCIrt4O3DWfbQ/8wI8B0pthZJB/1Zw=;
        b=jsee9bLKxUk+sE341zvuRtE64cksAR2sQHgtktlNtNFLzjQ2aCaswId6TKD/dvNmBN
         Ye7ux+wWAuHywpnWQZkJHrcEYQz3W4HF3SrWk2Ar1KDf+D2lOZ1mPKBOPPVsjPZIsX9d
         Yv4xTjbchzb5ih76cVql79ZH98AZcBEm7llEUZVr7A2pNrXCWJzTSjeEF0jQJNsz4bPt
         sPHj0CHr9zyhli1GNNmiWZpwdp6QYxllFck7LVU6QRCSjn3n5NLvgTf84doyvkIJY/kf
         YSWs6tgKxWNjUAuV5tti92bmwdCdClGW1yc/XozO9caFIsncNmFOXtU38fMQLI91FePM
         tGjA==
X-Forwarded-Encrypted: i=1; AL+hErFF366NnhlT8YtTT034ezHZLXchIjq0CsbCH+64ECkhEFkboAzTOhOZGApF+KjM00wlDExuiML0C8Mp@vger.kernel.org
X-Gm-Message-State: APuU4Z8mY0lFnCaSxBV34G0UEePMugSOTWb+QltBP+PpD09gaXlVVmB+
	gq9jo28l5uDeq6GzAh6nwVvgl+n7icgURbxnkmM9Cdts5FnKJjCYvaYK1JEq5Rg80OCtSFDo2xK
	zF86oMqyi2kQbYM+xB1PWS1+ZGEtVe3O/X/onQ460y4jpybZcTrf5C7ApmpljRKac
X-Gm-Gg: AZFdTZf94nZwL9j8rrR6/tSIIxY5+TLUcWauORagxXnDwYHeoGGFLDtneuFvdWZIcoS
	OGLZspe5fJq6Dc5VuxiMGQ1RIEShmvLI1fCbJJM90q3RH2OMpD4AyT1ybLUF8MEXYCBrYiXQxFS
	ixmSTY90yK+EC+Cc8K5XX9wphn/Jn8ahgyNRMWu5yqB1Pil2XW+WQuG1fwFSVluC4XcGWL4/UMj
	7FlyjiTDNMaDEtv/qlVSnmf6KsypIC5U64h3Z2/CTRVtn5N2tIRL0YkI+usAaHpjFgNpfDc94Z5
	KfPBQqw7IpzaNv5C6qMOgaQsykEc6hKjJH5AGkq1rdPVJ6OOIi3vzzc2IRedfKuV0oRAfoCl4+c
	IhqWsZTpzL65WQNaIjCm1FIYE1vv0+h9+Us1FN84DGo40IyrpGIV8tVrM6CoUrDxJIBYWAQA=
X-Received: by 2002:a05:622a:a1a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e9fb7b48bmr201165681cf.0.1797249508093;
        Mon, 14 Dec 2026 03:58:28 -0800 (PST)
X-Received: by 2002:a05:622a:a1a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e9fb7b48bmr201165301cf.0.1797249507622;
        Mon, 14 Dec 2026 03:58:27 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017fcf37sm168898466b.69.2026.12.14.03.58.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:58:26 -0800 (PST)
Message-ID: <b70d4ff8-e36f-4d3f-b046-4f0ab5ddb727@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:58:24 +0100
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
Subject: Re: [PATCH 5/5] arm64: dts: qcom: sm8350: Add the GPU speed bins
To: me@fromdisposition.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org
References: <20261105-b4-sm8350-gpu-v1-0-a7175cdd6512@fromdisposition.org>
 <20261105-b4-sm8350-gpu-v1-5-a7175cdd6512@fromdisposition.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261105-b4-sm8350-gpu-v1-5-a7175cdd6512@fromdisposition.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b1fd9e5 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=Tt5JBQAfAAAA:8 a=EUspDBNiAAAA:8 a=pS0r9Tm17MFKybt1PrgA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=kpHMOrJS8sLNr5ru0mYA:22
X-Proofpoint-ORIG-GUID: pKAKlK885Rptj6-N-p3O_dxNIeHyETD5
X-Proofpoint-GUID: pKAKlK885Rptj6-N-p3O_dxNIeHyETD5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NyBTYWx0ZWRfX9CL/SCosuLCq
 TX8tqX9pcUYH0L4vL3qf6ffmMFbK5S/tpgYAQfNQI6ps9iTNJgpFc5BiSz2w3rUIss9Wf+ppqy2
 Nyhym23xwKCx4h2loMhDs8eUTb07uHZ5b+84+k2T55bQAMVfinKY4A4C2kCVISzA55M27V7LnoS
 2UQS2O95srkD+jAa1YYjFaDYbRlY79pCpEdWYs6Ix07k5mmxMt6A3XGRurnX9MzgA3OAwdL8F71
 j14RiSLqnv/HE8K3RxR50B9zN2hNZO5/6Wz9BNEwtvzZ0r4IrdxEsIbQJIqKLiE9bcx6EOVyr36
 5kP3Ox4P1A/1+JVnCkGBpFZBcCPQ8rPkXCbUGz5y0jNDOjpSO6X6EgflbJxSE8qlD5m9oi/5Bjx
 oXZl01JKGrrYmBytd2maJpfJzEkf8Lw7GzgR30BeV1jjIGHnCaTZhhgtAk8lvYnkVOplwUk9L3e
 zGA8r1f+7fyxkdQ8B3A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NyBTYWx0ZWRfX8RdOQbB8dkmc
 RMiszs7cEysliZllmPm6kdzC7mC9Fo/H6W8md+BQKgxg+7+AjhPF1+IdrOGJs2yWwrYQQfaObcQ
 1XgRU3PUbYRcB1HNxQA+yXWYeihAb74=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140047

On 11/5/26 2:30 PM, Demeter Barna via B4 Relay wrote:
> From: Demeter Barna <me@fromdisposition.org>
> 
> Today every SM8350 runs its GPU up to 840 MHz, including the parts that
> are validated only up to 738 MHz, and no part gets the 900 MHz level the
> best bin supports.
> 
> Describe the QFPROM with the GPU speed bin cell, as sm8250.dtsi does,
> let the GPU read it and mark each OPP with the bins that support it:
> 
>   900 MHz            bin 1 (new OPP, same bandwidth as 840 MHz)
>   840, 778 MHz       bins 0 and 1
>   738 MHz and below  all bins
> 
> Drop the note about downstream binning above the OPP table, which this
> replaces.
> 
> Reading the whole nvmem file needs the SM8350 keepout regions in the
> qfprom driver; without them it resets the SoC.
> 
> Signed-off-by: Demeter Barna <me@fromdisposition.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
