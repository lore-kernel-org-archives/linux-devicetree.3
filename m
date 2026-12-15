Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334898;
	b=wDzQe6OEnkXaABGjFnQzkkQs/sOYMVujrKvWMlvfO++saKZ0zppLXyF0ME21sJbUtPrB
	 7XcNiw1y0qkbT4xzkpnHOfBYPiEMJPuEE17TVJPwSyx4A13wsrSbVkyr+KksujlyEjkSX
	 Xi/pWbRnv009RSvsDIaxLCPciInfoyPxMfriyoRKjm+xpFxeu0qLTiHgVVrAPRF/ypNDf
	 SXQJwTTXAVypW4IDL0il1tLrtwbW8Qgyx787gsT8mCXFhPRp24JbgBO9r2QYLZFxQPfV2
	 4X27g2951YUXF6Bmx+r4OhnjhR5EswRv5hK4aYtCz0fbYjtbQJlZRMMrGHUYImxUMMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334898;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YUYjllV9r2PSoIL+k/vHjWe0k6WH/dszHAVwx/M9Nrw=;
	b=zZw9IPkD14nXQD2sMje+rW+oet4WNEmtTHHaTF3iB+XAMmE/C0ZsSIjH6uGBBv4z54gW
	 1fJDaxkwCSUVc9z4450eIYdUybEIpSnSMWIXSp9X6zv4XlfJ55Ak4hGj29gMxVZ/8RMu/
	 d3GKmyDsVMjGJ2Bin76sETpNY+caPIf9icZ9FC+UoI9Wi0ccC06uaauCtRt5J7qf7fIiY
	 evMdfQbBwHwYHtvyar71RQpn9sx0Zcjy7SjR0YRKBSdC50oic6KSQKf3kpT31wk2b66Sx
	 ab9ojuTiqpKL35wr6LzpRJNmvJ3Hi5ClIOs6pQHRYKECyP4k7sMx/S/yMSycOUOSA/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FWYTwUC2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=itE7Bzt1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DC03606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DC03606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FWYTwUC2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=itE7Bzt1
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF971AM726346
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:41:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=YUYjllV9r2PSoIL+k/vHjWe0
	k6WH/dszHAVwx/M9Nrw=; b=FWYTwUC28r2YbyOZr6Qc/0xhAnfHwtMdJs8pXU6f
	Yunkn9yCdCxHFuijYfNiv8EallTzDoYzx+dYN2CEh3I1pNYxafvhp70lYSCmG7zH
	nve6gi07/m2/H9htTIUb3TqdWm2YMXB4zDXeQ5pH5MLCdfLJDLCfOrdpZEDx/CAc
	wgH+z/v/c2L5a+RPWULDf9GfnCRwqftzMVM/2OZcTWmjORitWkif5fWTy++th4zY
	PZBRcRZ/2J8EmFSX8Wns0Qj5y+HC0GwzcTzllUgDlZoiENfbyCZhgs8BHWTNkTNX
	NyNBDYzgQnbqMsUUSxBTZp7u/gLp7A8Qf6Mn7Vs3Whlt6w==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhthe9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:41:36 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53639e47be2so9411671cf.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 03:41:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797334896; x=1797939696; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YUYjllV9r2PSoIL+k/vHjWe0k6WH/dszHAVwx/M9Nrw=;
        b=itE7Bzt1h0g2nQmI209XNor38Gw8nMvrw7AqhK3WdGo8vBWwVANkaA6KzYoKu+fkmL
         9j+mZeq0aZJjVxBS4X7nLHqVkdw2Wd1tOYfwI+9s2GdpZa2jcm9s4exmn78XpYuUFuJ8
         7Ud0413VnjKKDmaexSlKDjWsLS+edYRj8YE9LBx2EbIY2JHjR7Nqnq2zZJnp+pXdQHDP
         lgDk7k6GriXl6fS4t2Sz5fl+SbkEGZOWNYKn81HGJK+oD/WSFqm7wO9gJMICP9MVkpGp
         LkwwKq4Es+m7yZ82NN5++RGA+P2ZfBWRVv+QBLLU1vKZCOjEnskLfoOF2DLIoL5g/jgX
         WOIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334896; x=1797939696;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YUYjllV9r2PSoIL+k/vHjWe0k6WH/dszHAVwx/M9Nrw=;
        b=Ptv9qULW/+syn0Jm4hsD0V12swlB4Yn1W5h/VfEqPbLwgy84MSuKuUa95maqVLCs+I
         gJHhJ63gBpxPOm/KRhsf9mdWUdneNKeA4QE1PyAbClkFqOgED8O99kdj9bCcfOyD5LZJ
         ZzswYeMxCZ/Y6UMN1+8kmiqN9/FO81KgXz5zbSyOV7147gYqmHb4P5p8YhyCeXjrlDTZ
         pethaqRHnztUhDP3KRv6cI/+xQpjHA4mGTPhmK5BMiKqlR2nEtdY8Ofnb/R8vJel3Owc
         r/+7zV4Huqcg4itx2IEVfK5gucaTvcb9pSUg89W4RqG3HIqiplYrh228tq5vcVVLwI6w
         tgEA==
X-Forwarded-Encrypted: i=1; AL+hErFbHtCZUGomJwqWAqQpLUXcoAYzw6GZIKaW7C/dFsmLkThtaZD+o9s4KmyPBehgOHb6neqWbFn5AyFf@vger.kernel.org
X-Gm-Message-State: AB4q+uGI4t6jF+i/gtTpTk8taIA464lbyg7polxgG6gxnrh/jvXx5nhd
	A6so2idL2Jy1slDTl4yMitnMF+3ME/JAjXuIzbmTgkPhNGeyC9PDUgN5Hnze/1uyzHfLWhOI3j1
	zhd0HO5o20hrhOwcLbnuwX/9JuJNjy/AsHjd2cYfRaJWj63CuO82lwUIId2QfwLd7
X-Gm-Gg: AZFdTZfP+9qgaufgQ5MxIj33BwYbcat0pF4+h+yX8FWxRBREVVi7nMEzDoz8nPOqqOP
	1+fuy2sYZufbsE5kc8yvFOOuc1W8MAH73ZPti8K+Z09/AD2cVtidOdS4SfcAT9egtjSZ56ealk9
	CfcvK/UE5/TEHIRt4T+wFxRTjLBAYp3ny/ofr3eGDvJThUfhMpi8xpxA/2ck/jsw6xSt1ZwFRHX
	R8NE4Cfs5PFtHRkCOsKO16ZlcWQhSBVJukBzmMW0d1KDFUwqnel9YO9YTdj2TKBQlyAQObENqO7
	luNzBRTXeW/xw0w/PlwsJcFCpuvF7ycoGA5icHk3bldzcnlngFqdEO8m5IHICDgMRwVAUF6E2uf
	JUFt18fZdKXZ0+A/43YMWYrYvKc5zUEKXOpF5IXddakeP95QBiwDvntvzV11W+yK3Uyl+oWjz
X-Received: by 2002:a05:622a:581a:b0:560:3107:417f with SMTP id d75a77b69052e-56031074de8mr25859291cf.16.1797334895819;
        Tue, 15 Dec 2026 03:41:35 -0800 (PST)
X-Received: by 2002:a05:622a:581a:b0:560:3107:417f with SMTP id d75a77b69052e-56031074de8mr25859051cf.16.1797334895216;
        Tue, 15 Dec 2026 03:41:35 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1d61sm40651655e9.7.2026.12.15.03.41.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:41:34 -0800 (PST)
Date: Tue, 15 Dec 2026 13:41:32 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jie Zhang <jie.zhang@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
Subject: Re: [PATCH 2/3] arm64: dts: qcom: mahua: Fix GPU OPP table
Message-ID: <x2ru3fwl7vodigpt6eyprr2rp6mil5fqz74ymlxlxcr5tqyspu@jigjget2rj5h>
References: <20261214-kalambo-gpu-v1-0-9a526e4d34fc@oss.qualcomm.com>
 <20261214-kalambo-gpu-v1-2-9a526e4d34fc@oss.qualcomm.com>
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
In-Reply-To: <20261214-kalambo-gpu-v1-2-9a526e4d34fc@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX4Mjwd2qVvBc4
 jT49HyXQm4oa9UmN5IqJmcDQUYSR2AtzSDQFXXV7g9GuENBR97fDZCySLNImyucWN59EHV9e9rG
 JSmLjaFe3C9M5eucmmnoBsPjoSNit/fEaA0ROLjm3gWjFMdSAUGC1Jk/4Tu29iee/tZqu944bZH
 bFJfraNf+lng26QZ5sXIqd8hLx5iULPZfqUkMuxcwdfX839dI+377UiaElmFOjb3c68FVsFINj0
 apdNZJZeWpX8ANdc/s95K0g+C9gTI/KLIlmCUfcqBATEHbrD57gq8cAxstbZgxTN5UjHjtvVOjK
 f3nJSLryJOoFNrC/w/mmE+Br4IFA9Vfl/agruYxjHyo6F1LhiCA4X9LzN8tWyZWHwjGOCS8vwyk
 kMyFCfLEFl/vkbEBgZYjf+08h9L+0/Ka+zDiRIOOFO9t/3p1l65xpYb9YgGugZRejDUtYwKlhy5
 hURIeIsfU0SAMBxBK8g==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b212770 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=9vDqW820VKp5GmDB8EMA:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: xGZuO_qcCZu8ChP2x0ut_RnlUJ3hKtDE
X-Proofpoint-GUID: xGZuO_qcCZu8ChP2x0ut_RnlUJ3hKtDE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfXz7ySnL0Y4q+w
 nW4dJCUWkPNBHlG7fMwrCzsNcMULfiqtL81QFLNdyuy0VwSZp3TGaW39mPfVg93J7hRNHDAP+GO
 0LgAcA5v0ddUw/22Cqm3Kld5dZWe7Lg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150046

On 26-12-14 20:07:22, Akhil P Oommen wrote:
> Mahua inherits the Glymur GPU OPP table, but its bandwidth and ACD
> settings differ. Replace the inherited table with a Mahua GPU OPP
> table to fix both.
> 
> Fixes: dbd5d59091f2 ("arm64: dts: qcom: mahua: Support GPU and GMU")
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
