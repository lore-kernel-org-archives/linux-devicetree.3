Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251808;
	b=3VeT9LQlB1t/W78Gy596qBy7OxcgxryU20ZOom4W+iD1j17+mJNft45/eojJdrq8LqQq
	 mEbvF9wjApI6At03Fucqpx9mQHC9tTneze+nUmvr063v4t1mGpULW/bSWPHS3f+x4qvF0
	 mTlbORcCZOzY3gkuo87Z8R8D4ZCN5mB0TphmOzWI92FTCLknsaqvH5k1ijM4qScN6HcfI
	 rlObwko6wz3Mh6TuLjsxo9M5XyH+knlXDsiVUrRaevWkWbd3uf4FIoUZLTjUHwSTYI4dE
	 xDIIxOmAr9Mwr1303RahTcEO0VXJXycmb9QFL89NUj3Y8i2GJfZroM6WwUrdUMy4i8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251808;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fpVgEGmV+hQ1jXpagzienlHGbys8ohagNIpp0WRSdFs=;
	b=tmVxmx+QhiKhIvSPjmPR4LsxU2SIeP+TAQ3NciHgVvlUfkiZvPraT5C26q4L0yks3AZX
	 wnwr/ijTqbQJkLfQxy/Vr6kuw4T+03Q4hq0UyVpRdHMvXCzs+ass8W7RiFE6NVPvJ9vIL
	 vc8MlkBoZjRH/MJD7n9RZVGw4bopXQ9z79RX7tGWSfBXiaqbc0vgmjpTxLhwe4CvsauID
	 Rievb3ID8sdFE9w5ofAec9uUvw6OV9h4N1dARFX5fpT8VnHPlwL5gfY9wrv/ZWg5nWOmB
	 CjBnUduQmQhKEHuBziWwI6AwUN+7LllLwLUrW+IrMhvRwflPt9XrrrPvLv+l96Jtjdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=amWY00JN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kEgLtyvJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BFAA606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:36:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BFAA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=amWY00JN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kEgLtyvJ
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHMDJ3345230
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:36:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=fpVgEGmV+hQ1jXpagzienlHG
	bys8ohagNIpp0WRSdFs=; b=amWY00JN23+zWMZswYHYW42k6Mi8o7d8ZDP5c9zU
	yeZlu5vPJIGGGsMMc2plmUXocAdT0bVUwS807gH5R9cCJ+SP6tZeLxdGsEOAYPlj
	QSl2ijZ5D/UKa/9vQtcRds7ZwruGV3wUFpuhCJ2lgct0HvCbone7PyONcJ0q5Oj7
	P7Pw6hClJb51USOAS6VLHRqTbmIf/EEW6e8n2JvLCw2B4y0TolvWgG+3iyHp1J1E
	It1KSdzBBGV+3qFUXU4B1pXOiZlPz5trdxSMX/2ZCbYA3ADgwmnKBCfyFV4piVju
	n/LoYp6Ylm/KIm1YmXs18VTZWKrX7m05/MKaZPgK0IqCHg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1krbac-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:36:46 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2dffa1186so495322137.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 04:36:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251806; x=1797856606; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fpVgEGmV+hQ1jXpagzienlHGbys8ohagNIpp0WRSdFs=;
        b=kEgLtyvJFjlxME/7FyPUPWUEttyTRBTwXsAmyehlKWhBLOEwKfMADl/2mYFH8MhfsJ
         1p+6VhG5fse06xDvoVdihDA8kSRR/+p2REB9GZx9f7hPq8gLmQcVKSdYlfzxa/LTgaNr
         G4kcgoMBafZOXHfeJLItHsbVL/pwiCRrkOhUAAuu0H2U93dcpmZBiWstMCVdDhZtKRtS
         zIQOgxtIQsxsKX261T+ZI/RHWrBG16xMqkdfK3xlVZupeKIFiWFcHGEE/UteA5KI83zk
         KwHqKz/1/aevUAc+GigNE8nKktgpd+nzUcK7RT34Q7GVuvCC+Kv8XYJI8cdlCT8265Oe
         jYoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251806; x=1797856606;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fpVgEGmV+hQ1jXpagzienlHGbys8ohagNIpp0WRSdFs=;
        b=d461pp3OdqQJJYdNb534tcHdawCCGlMzTDM4a+34e+r9jp0H3X7MqG0ci/FQ9PfFzh
         +UC9rrVW2HjsftZQsF435XTCzBuvnWYVSmXBl1BIIxLN30iOmugcSEKaqMGPCgjXzKHU
         VWghg9oq3TNtSqeZJX/bFKhXt+KgYOgCkZzcAuo7MznZ9xspZLtREszu6mGPjqHh1pWu
         OuSYLb80s9K/sCMkYQpNk2WqPcyD3percfgsh+pzyUzjy6Gc+XgEoxJBAtr5T+nSF1om
         SoeAPk136G24UPCXunot4K/kXxgW+0+nOWKqTwPLELDVXQdmSUXfNJFLzrqTtNBkDAZX
         wcYA==
X-Forwarded-Encrypted: i=1; AL+hErG5HxQ9B9YkkqC24VDIiYZNSE39FKAPXKvKt+p/HOiIlZj9Z537LvUFxqN31N06QiWtIMbw5ld5xkfY@vger.kernel.org
X-Gm-Message-State: AB4q+uHCee7EAwGiTzZuTD/9Y1oPAYvacZvuMJCxA2bx7E9ku5RkTFqx
	MlFg/wSYHZPCU5Y5zlDph6ZESSc80Avs0ARz8O8iuAYtyig5LlioxmrgHTHt+iCQEIN/pLDR33s
	W7aptA1PqvOe2heio6XzpciPVQ5ivCFIW1S3QAvuDqhbV37jUNPggN3TwcS4ZIVqZ
X-Gm-Gg: AZFdTZfx2FXHAWIwPm+1xmLluJsz2ZZu05txf5gPpx8BqN2Rp4bfetoQ5mzSHAndkoq
	r1CQKmC3UGXTeWs0PtYGeRwh3IeYofYxMIFV1WNpfbCRbe41HnrGBypiEnD7shu73xUuhhlIMeo
	2fxcsiuzjIYMqordztOOlcTmSvOyOBY8UN74mNj82uSetdKYidtUSIii4KyOFO2Atr/ooRpTgS1
	n7nQnFDMXqZyZiniHSe75qG73oooaJg7FOTIvp4UIHZZ7RrcC3lcHXqoNBoQVU6zwQFSjW4fkNZ
	p31hGyC8r12xF69zjKSZIFDXECS+Jc9JFccIYApEtL8n/bS9dlwt+Mv4xrZ+Z5BrbpzZ2YlJbFb
	8WAqA/ToZ/QfeZ6NKYA4R3YHtQYFiYel5OrAZatoLJNvRViGrn1HOgP0At+u4uejqE26GfWAb
X-Received: by 2002:a05:6102:8091:b0:7c3:a6f0:99cb with SMTP id ada2fe7eead31-7db8e1e224amr2809154137.33.1797251805493;
        Mon, 14 Dec 2026 04:36:45 -0800 (PST)
X-Received: by 2002:a05:6102:8091:b0:7c3:a6f0:99cb with SMTP id ada2fe7eead31-7db8e1e224amr2809141137.33.1797251804808;
        Mon, 14 Dec 2026 04:36:44 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d263df2sm10198603f8f.53.2026.12.14.04.36.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:36:43 -0800 (PST)
Date: Mon, 14 Dec 2026 14:36:42 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 06/14] arm64: dts: qcom: kodiak: Use hex for fastrpc
 compute-cb unit addresses
Message-ID: <pfrrc4lrikkfdhgsigpa3sm6m3c5dhgkwuqdl5thyw4wf2ob3w@pdwr46vh42z6>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-7-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261213075441.37369-7-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX4MayhQk5zaY9
 PMCTN5XzcilloEFnEdFiedaCJfleCSY/RHP8rIACAMcz+DXsoxLit97SIvdsDUIplMrBaAzULL/
 1RmAsN0p+nVhTMekKuOW5Pqxc3HahZquS+Zqp4TXhGEO2wuwDs7b7j73ZkPSLPpCJ1hToLlD57L
 V6VtBvSaKvpMCONCpoOjAQdiocmD5yOrVZ76wadAN26ewc07Gttquzk6L/Qmrta/Ah/3C1O02qe
 DWKfI91J1pH2xAKMUQoIKknUwR0fihE2qXAJ9Z0f0DAaSN+d1+hJ0LGrSF7bAMTW++NyvwaJHt1
 Ri7pGsD35pMywewPwD2EEciXiCDcbuUpFntt4y6OKj+X/BRzv3RxluN5y1dG0KHfM7UUia3w3ds
 TqG856yz7LX9iGFlq1gv7qdYRyFkpVDXlMTsJBax9q9lFxD3pgfBjBpV+E+/kg2KGzyPwUMjbfG
 rfV8YFAV4T0B6WbsuRQ==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b1fe2de cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=CjuIK1q_8ugA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-GUID: SPmAy_-hCwYvQMAnPOBQf0BSXECTkK61
X-Proofpoint-ORIG-GUID: SPmAy_-hCwYvQMAnPOBQf0BSXECTkK61
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfXwGgSPn89bNYe
 x229vKvbKZduDBsjWrAnBBepm6+QeN6QsxLJMsZlfdoXSBVmFHSFhQ0Wz1zKRz2wJaFjWwwY81Y
 vloqoEql4mN9JPGaYjKbfdu9AhZsPBQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140050

On 26-12-13 15:54:33, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: df62402e5ff9 ("arm64: dts: qcom: sc7280: Add CDSP node")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
