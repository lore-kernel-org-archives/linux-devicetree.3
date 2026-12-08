Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727779;
	b=q/hkl8xf49sE2t2Z1M47tvwVUr8GJGjV5hTNa8ZF8b8lDRwp9tBcNC2rd1wx2DEMrVcs
	 DH0sdrOu/EKjbzrvY+Qd5NcesnIfVcBQUlsKL8lUWW3TEcrVS/XR1JXvZV7cF1xGl1pls
	 RlZnFtqkgWLJzbZRdvwSUy27PWR8cxcGCB3zSilq6ji21Fd75tv7GnBdT9o2+WOcI0g3B
	 3na6ymITPfAfBWAoVneNcyifMByKtSZgPB6BBZ6LeIagn1EdDGlBsoQxpZQFT6mTdgDRx
	 FZDMKv4F/HZxBOU6Otrb97zQItIEnDF0aNUkQRDJZ7eWa8Fu+0Uwv+JJkd79HAmdXmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727779;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=oqX1uYvz4566UH9NcTtEoUFIFayQnb68uT2nZPTFKGc=;
	b=IqN7Obt7QYVGw27TyL5qkREugGW9hIBTKclVSJDpDIImkE/EIIRJqT7XUMJrk3NZIKgU
	 7UWicNV6Dq/lvdGFsvuFmOxL7ENwkm1Sdc1QCXTgQjqq1zCeYlgV0fZa089/gVRs4gN7s
	 rhPvNoPsBDkgqEpYxrk/PzeCMnrMRgc6fzioulOdkoP9jDgZKptmT3GVsY3pueqz24Qnf
	 L5S8lU6O7lpDpC1LB/NEz6UjGvJ7OgxqJ1JEOea36OdvCQS13/ETlrlVy4Zn74vKH/YJ9
	 nK+0RnC5ql8nAkDgs+Iayg1bsXNFYQ2IEhOfD3Vg+puMrldBTVXFxWmqstCdXWpMWtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XGkJLhmu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XEyh26Ym;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A13C606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 11:02:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A13C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XGkJLhmu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XEyh26Ym
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87oqT12448574
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 11:02:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=oqX1uYvz4566UH9NcTtEoUFI
	FayQnb68uT2nZPTFKGc=; b=XGkJLhmuE4bOBgAkJSSKFtYIr1W2Ii6YfJGzDGNA
	JhUoukxYbl+gTdV6ASzawtfC39Lc2pnsbXy+ulZaYPCiswpjFEaJTtcxhfpR7rGd
	S9lmB0KOe3dMwJ0gmsJIG39w1hQDWGS71ChzcHthZe/jAXrYByTnEP+ch4M1sxmY
	tepjDZQ6hypJXyOOCaPW1pGSEI4CBOSDz+N2d+3gB+2urIGR1SyyFZZoJVfn1x+F
	BR6bI8IkUEd+PJMb1WrkALVd5J71OP1uIX2TzK0KvC6T+JVvLvbmfl/Jj3l5Z8lg
	BmL3X783ETGQNL5dad/R3mVWDakqkGpzRg74vXBVfkwoPg==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedv68pcb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 11:02:57 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99e0b2d9ba4so3725252241.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 03:02:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796727775; x=1797332575; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oqX1uYvz4566UH9NcTtEoUFIFayQnb68uT2nZPTFKGc=;
        b=XEyh26YmMgyCn3C6lCBfd0gm78snCEXTzYq8OeInadi/qzfEsvUJtZvl7v5ilUwbem
         3MymLfoXfeZ6J915z+j38iBDr/l7Gpw49H2urO13qsaQNhbtldUnK74UJYGOG+e5ooxo
         nBRDGNfszXtHFyffOoNtNo2IvPEIQ5gzj20e77xQLlHJW41BpvOxwqPpWmPHlDrKmO2z
         DNP8W+Gj72FZeiqwREf0PqyALffiQbLGId5oQ26lYM5Z1m4WZsG9ETwvZL8zo95/xOYw
         rg16rWj/5RUoB32rb7sRqlmJzQtBPx8MgpmqN2eGJ+NNQkNEIOy3fNFr/M3/9X26gLPe
         bwxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727775; x=1797332575;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oqX1uYvz4566UH9NcTtEoUFIFayQnb68uT2nZPTFKGc=;
        b=tz/NxvTcfs9RMY0uu/GvDliW9D8ePKI/u5qL/bizq7wCCRfnj9J9nKjQfXnPOx9xHs
         YJB3nzmpxhIWZHeVteTcQE10AdYDRz3qck4jhblFL1iQZZMQ+xSVpXGXJwEQ91J62iNF
         y+xldRhqLtFeWEXKOnCUufqZIZjxavcNDO9CJ5Fxp47qJQ5bSMser8qhHiVYhJtxaC/H
         nCAF1dUe45JAr/4LZ7K67LKgpQbhO7dovQoeIKQ1x1np7kp5KYD1w7IOHvZEFz+zH5lj
         ofFWbLNZxQ6G16vUjaDNAacbKRrKfLk9zld41rGbj1REeoJoyIdXNGT0u/mmqyDkmITq
         VaVg==
X-Forwarded-Encrypted: i=1; AL+hErGFDiBmWkw51rlntByR9yFWVbegOcPlwEnWc5qgNFEpia6V02/qzH4xRlkqHMyOqshTA9sEdWxnwHa4@vger.kernel.org
X-Gm-Message-State: AB4q+uGaJtBIc8bns/2CGiPJJZJ+urGZIrQdZ7g8GnHaPSH7bqjHlBZA
	7mOLIOBPiwS9xwkcznbL1NXE4VHtixL4sMmCGADt8bI/I7x3D/dt6LhU6uh5AIUW9PMTX/dGQ7J
	VEPWJoAPzdnaEACLUDdXec5sZMUuRkgRQTn67MVqKx40zcudq1rDAjfhYOWT2GVol
X-Gm-Gg: AZFdTZfgABUUOH5HEPNlUpOanlCuOLprkhZdEQ7QL9P8ovlG9+3GB/rrlJ3SuHfdsZH
	AiG0hp9Nj1CsH00z6Wa2YA/pD9G8LSo71I6Mq32hKipbapQe5y2zutwIjU0WishXw9YOtmZ1nA4
	LSCP0cV/zTqJqbQJ8Sx7ons1WlAZ6yS87pcQpFvBfSd9g/piAld25aHHAsSJZBtNqZ0OJXUFb+f
	oHNei8NoNfDZi5lt8j5z88b7/Ny2XyARrDZIKRQ7rQ+J/vJM8o1BDJhAIko9NiU+yG1z5ooRc7V
	e0kk7zPgRoKDwB5bPxzpoy9cSU/Oq+lV3Z1GFevBLXGmRG9JGjQC9F+BYQYnNTOE/J3RAD6pXEY
	fx6d6LKZZiOe73bbEcItrQDW5oylW0sAJGDk11PuAlnJ8e2G+F4aWuo3NqEmFtg==
X-Received: by 2002:a05:6102:a52:b0:7db:2005:4c17 with SMTP id ada2fe7eead31-7db2005523fmr5196487137.31.1796727775307;
        Tue, 08 Dec 2026 03:02:55 -0800 (PST)
X-Received: by 2002:a05:6102:a52:b0:7db:2005:4c17 with SMTP id ada2fe7eead31-7db2005523fmr5196466137.31.1796727774713;
        Tue, 08 Dec 2026 03:02:54 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0c9sm29140176f8f.28.2026.12.08.03.02.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:02:54 -0800 (PST)
Date: Tue, 8 Dec 2026 13:02:52 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Jie Gan <jie.gan@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/4] arm64: dts: qcom: hamoa: Add CoreSight nodes for
 APSS debug block
Message-ID: <5mskb7u4kupakqvk7ngislxyj47waibi4mczolz7bedvpz3rao@5dhvv4elbjut>
References: <20261127-add-etm-devices-for-multiple-qcom-platforms-v3-0-0037736dfbc1@qti.qualcomm.com>
 <20261127-add-etm-devices-for-multiple-qcom-platforms-v3-1-0037736dfbc1@qti.qualcomm.com>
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
In-Reply-To: <20261127-add-etm-devices-for-multiple-qcom-platforms-v3-1-0037736dfbc1@qti.qualcomm.com>
X-Proofpoint-ORIG-GUID: mB-DSRFbACX6xjUaBYoXKoQ9Jxtj4YxB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNiBTYWx0ZWRfX9KYTrlQYvExg
 FTV57qWHtq1DsswcQkAvSl5hCtrDpkfRv4IbQiFiFGGYvLGR6h1zTuOrde+SwbgLu0TN0/vFxF4
 G0Io6bxWXJB8t5U9Iln1p1wDnCqb/tc=
X-Authority-Analysis: v=2.4 cv=afP0Dhot c=1 sm=1 tr=0 ts=6b17e3e1 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=c9dJ-nUg5-Qf0WhNYyIA:9 a=CjuIK1q_8ugA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNiBTYWx0ZWRfXzCX0QHBXsGYG
 fsI/sugTCZDd1xNk3AHHs8+lk41Nv5aXh9AyjgamzDOG0CdqalNT5lYLWWjoInaGxo762y1Yjap
 X8ZR6T8ABLGozIZ2MbiNfOaeY8DDTZ9cK6FMY3Ac6JF1+xz11WCV631nU4lSBcus0L8Al5/TD/v
 F+GxVwuvE6McQ2FDVIuQqfMsJXVH2tE+99QWtmk1EVYdE5pn+HS068c5IXWmct9MAAuBRnTSEEB
 EKP80REPnRfq2Ae5IshwjxwkKG1vtoJMyvqY8oZVGzAQXOI62CCjqhoT92DUR4GAKBp+hJQwYQs
 14f1nq2iLW1c7hgVJ8dlZDvYAb31kd7S19D3m6sTP5cB4N0VRcRTh/Y9/I4iQQnmE0uyJQVd9w6
 PsFhqxlLAYTfKEidAZraeCAP85udOrfqTq0c4AjixqGcvBWJEBVvebkv2ClyuI5oQLk3vlFG2J1
 bdxxOL0mapSbCfDyx9g==
X-Proofpoint-GUID: mB-DSRFbACX6xjUaBYoXKoQ9Jxtj4YxB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 suspectscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 clxscore=1015 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080036

On 26-11-27 12:37:34, Jie Gan wrote:
> The APSS debug block is built with CoreSight devices like ETM,
> replicator, funnel and TMC ETF. Add dt nodes for these devices to enable
> ETM trace.
> 
> The replicator, funnel and TMC ETF nodes in this block are physically
> powered by the CPU cluster power rail rather than by a dedicated always-on
> rail. Add a power-domains property referencing the corresponding
> cluster_pdN domain to each of these nodes, so their power state is
> tied to the CPU cluster domain and the runtime PM core can power the
> domain on before the devices are accessed and let it be powered off
> otherwise.
> 
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
