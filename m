Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502073;
	b=esY9z3E/kG16986hKi0Yn9Ju2Q5lF3LATlyr0q+sCJBTXPn2sQRcGj+p3na/A/T33ppy
	 Zq72olSrcDtKHxJjjReHQJ4X6kXHLxgyocdhDIWu0XoiovkBM1HNJPyoKebJ+Kt74YUXr
	 XzxkoiLcPitWlDsKjPKnirC60zkTJfD3BMuGvJZ0+gtNZD4JIsjCsi7NWMTT1bUBnXHHv
	 lGwCKOFfdt3704c2Rcg+N0UC7Zu5XVfy211XbjRyWx3xX74if2273lSZZ1uwl3VT/HhtF
	 qDFj4xOlo1VBTXdVr4ahlkySrYXmXO6rUBaOGuMB7bAxm26fOVMCLs4RO6lqziL49Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502073;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zP6jpxqVkqN5ENUEavkfyC2loqF06d56JslS2gcK6lI=;
	b=x3IoJ8iOjjz22y+JsO+WdgFATXoSNXz8uBtE0QSPc7+KF6VthpfCh9LMGYlrz7mkCpxS
	 HIK9+OYJVIOz+yIWgjgAc8odiunF1awtdNRS+cRgTyi+E6GtrrJ4y48fxallfTdwgdmLx
	 I584ythgfUPAewBRDqpLSrBFYqlAOcw7QMFqoqm6MGh0E1+JAwSNcl75LOmAZomYePLh2
	 jWMlbKm5/ExbwanuPgEpTVGOpDVb4LY68C/l96iGPKMWXF2IqxHIbJjjpW7hZrTOvunRS
	 CDO11utP7Z2PHAOZ7w3fWXUP0Bqtgl13v2jLltg+YZikXKGlnr6vvKKX5TToY3NfGmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cj9Uv6xc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="K0ff8/zJ";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C04A7606A32C
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C04A7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cj9Uv6xc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K0ff8/zJ
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH9iSXD3859883
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:07:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=zP6jpxqVkqN5ENUEavkfyC2l
	oqF06d56JslS2gcK6lI=; b=cj9Uv6xcP7q9QFuIYCEp7rek9Sl+Br0ozOfda8Su
	KDxJ6o9ijbd8+5DM+WSMauaEmfolxqGz4flkdoE/cTFuA4aldmeqJKvXcmTBSJJ/
	i136yD84aZ5eFMON+dPrKkIHsWhgP0vuU9bzr7qY5cMaJHHUZBR5AMBkRNclmDtT
	upx2hobmoiM3jynQCAl2yIct5FIl7J/89Er1WZkN5IHFAKm8k4wMo51wG+a1I656
	LRyv+Sh5DY7P0sYTK7MvVFt4/1ALPA4YXjeAc6dE2n9KzNsZFoiWkimAwq1N8shf
	idx+L+TIIwuzPmKaYssCSyVsGtNcJIn4OMn/ixN1MnUG9g==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce83uy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:07:51 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f32050e72so171086885a.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502071; x=1798106871; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zP6jpxqVkqN5ENUEavkfyC2loqF06d56JslS2gcK6lI=;
        b=K0ff8/zJPX+WodT+xxQhofQPMBxCZ+Ivt3POuCVzrPbiki7/f47kHF76ct/wBoTsSZ
         81b5PYDe8z4jlQyk8YRmLhCEC8lqQRPXXBPd21C5xn6yN2aU6W51m43iRGIYd9XlYXrp
         ZiV8coHX8MK0YiL0hnqi2wnxeIBJSa94LP9/bYB10MyYdJCWOsMn3DGwTS2JNsOk/9Ny
         SOjuxLWNYJj7hOdx88Nvj8iqHAUnVuEnbbo2jZrJgG1erm0dsgWurYmn/2O7bRsuQNKp
         93lC/aTTwlYjO9DUPm4vBQVGLSwb+R5KgeYvvKSQzGN5tgNQ63m3O6ZfGMTppbIv/uiD
         uTCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502071; x=1798106871;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zP6jpxqVkqN5ENUEavkfyC2loqF06d56JslS2gcK6lI=;
        b=lgo9M98yrua1GM6/s0nS7fH6ZMl4+KyLNH202vXpv5s+F1mOLCl+JE9kKQANUHw3o9
         yoTte0b8X7GxdEDveZYqhk7HVEAJXeNKSPjadbYf+2W8JJLMmoGKJzaJW81JpPa+5l49
         qv/kHOEuDyGDosPjxOP6uMQ7Hzj22WTlUjcPx18Y6fOf2yDfRpIDhSwdzU/NXNdF/QtY
         mnZKPdzVw9BvXWZowd72kES083hX/uFo7mQTLqHI1Iwla3Fx4OXx8ExmpdfmTnjayb6i
         r7g5UHjqm+FOBG0wjI6ib7yeJSgCpVVHiabABl/Kh1F4TiImO3Ir/oYtvF6NS+sXNYQ+
         lCPA==
X-Forwarded-Encrypted: i=1; AL+hErFEOT4yQ6fXIivQYJdj37CVI43wyjJcBVmgq+rV65fV0UeDqnMSKpUsQDsm+rh///XvjjPvjXc6ARYN@vger.kernel.org
X-Gm-Message-State: AB4q+uHugVtY5Sh5h83fsuHhYzHfa/aTs6xqOOcw5qxirnaeOnynxhkh
	d6IIewhP1DchvWZflTlhHOAM3ZV7+Qou2xbP2ZQGTwPZb9kOWZi9X+hWvTJCBLK4AFsd07MA7RE
	yPG/JiqRLT+lXKFGC8dnrurna5710sx2dZyY2Kpk4TlLcPPGF6Nd2NbyL+361zAdV
X-Gm-Gg: AZFdTZczafNeC/9P95HuECWktsnMPradoPl9lmaMWziB3ZCbgBR8aj8NSIRlgLdTBDE
	LyiUyYBrC3OSVxE8D+19gFrNhCLlbeb0mgFGASr14+i4mYxnKDehMw5ngRtokkvMQh1xNCbQizs
	hyN9Y3+XsSHlm1chTdBsCr6sASEvI7eFuDIstQtSBIkRyYG4nCjCbHREVUcOTJWjpvGVTj7rb+N
	t7KIeISnQRUfnStBh/gzu1k7p0lxlWp5gZ1/BzvxshSskbDF9CXQIrrNN8HowWuFwvsxI/FgG9M
	mfPlZY65Bs7im2eiukwHqY5s7A0XSqPrikdzq5rwtvFeHb2JwgP5uW+6S1Ja39K93WPDT2ePXf5
	mRq+SE89SJcqZEiQPL8mV+1AGHb9v0Je5y7pucuPSO/1BE+nzRoJXtVMUGbnnwt5dZjYPtptnDn
	MGxzYxydrFwhnlEAOcw02pqRqZh1AJMoliDmOxO/5ht6PEzhS32N80+lNQ3hJcT/J5gDNi0dA+
X-Received: by 2002:a05:620a:4556:b0:93e:49eb:a274 with SMTP id af79cd13be357-94f11ff6c8emr222779685a.23.1797502070710;
        Thu, 17 Dec 2026 02:07:50 -0800 (PST)
X-Received: by 2002:a05:620a:4556:b0:93e:49eb:a274 with SMTP id af79cd13be357-94f11ff6c8emr222776285a.23.1797502070233;
        Thu, 17 Dec 2026 02:07:50 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de996a48sm11786991fa.28.2026.12.17.02.07.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:07:47 -0800 (PST)
Date: Thu, 17 Dec 2026 12:07:45 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, dri-devel@lists.freedesktop.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org,
        conor+dt@kernel.org
Subject: Re: [PATCH v2 1/8] backlight: qcom-wled: fix string detection
 brightness on WLED5
Message-ID: <ocojukxbpeykpe7smmk7z44aeftdry54h5b7mtwmmrfuj5iv24@ncxgwf4x7ckm>
References: <20261019-sm8150-display-card-v2-0-86c05068efc5@oss.qualcomm.com>
 <20261019-sm8150-display-card-v2-1-86c05068efc5@oss.qualcomm.com>
 <sashiko-outbox-177041@kernel.org>
 <20261028145953.GD3605912@google.com>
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
In-Reply-To: <20261028145953.GD3605912@google.com>
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23b477 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=9kEsh1pE3Zk3MPBAzk0A:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: FahpYPzYSwA25pRIML0KHym27G_E_bTv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX0eVKrqiunKNH
 a7RLYO+xh2fjhqGxAK+sNnu2XDbLxT7xs4ElA3fvc/3/iBq75lQjtsmP0CXf9qRuWSMh62/fk8R
 R2QXK0U+8eWmS8U5txkGorjvHrvejEA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX0VK+HJB9iyyK
 gUCa7qE1yLUsU871zugkmIcsjs93iaR3PiOGbMw6yapYeIAd7s9aCKIWcj3+UlOb+bx23UZPJ0u
 QlB5S4aGAi9Pf6v7ywgw84epfjb5pDyE7yP1NgJJLU5tV4vAWpe0/Ts6ttekC8RT4hN5XpujfH/
 r/J+NyII3FdATLSH+zoqcOzNh+tRtjuG7/mAp0/B0kGi6Yfv6dJBu8LERSrQVjcK1FUfeOM2KL/
 KMKRj4zizg1+t8syUno+//vQ/Clli3PBJaI8Qt6DjKpsRtEsBlRkzjJyzYWcU81iK7gW++1jcS8
 l+dold/Nkhcwm7RP8tWmLgnvsVXT7UYZhypy7AWntHOO1h2bwc5Rr4T0XOU0h0Oq/Anrlp4bJQ0
 bx5J7Gl0vfu3wZL//YdkUuLjIQ6YHjDQrp9gbF7zWIKydKt6NZx8fw42LFGPpNBR3/hoYKkS+5I
 AvZsX35cVYOID7ar0nw==
X-Proofpoint-GUID: FahpYPzYSwA25pRIML0KHym27G_E_bTv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170040

On Wed, Oct 28, 2026 at 02:59:53PM +0000, Lee Jones wrote:
> On Mon, 19 Oct 2026, sashiko-bot@kernel.org wrote:
> 
> > Thank you for your contribution! Sashiko AI review found 1 potential issue(s) to consider:
> > - [Medium] backlight: qcom-wled: wled5_set_brightness() clamps 0 to low_limit on restore
> 
> This needs a response.
> 

Fixed in v3.

-- 
With best wishes
Dmitry
