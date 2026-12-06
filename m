Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796555710;
	b=4T4v8dQ+wImokzgoeKz2xCEJrRqAiwaaQJM2K/6vddCbmyb9UmWJBxXLmJMgfSbT+NXV
	 qACC3/q/MnlU5N6dH7F1dZ6OP7oZyS1vbSz6b7O5fUkII+ZQSkXo0GtIAjtoRMceWzySD
	 N5UBEAfIlLPPLFtM9PW9HaJzulaVPRBzQXWCoob1fofAntrsH4WmT5M7WRjicXjaT9xsK
	 5zXzFDZQEZImJiPiJa2QgymgjXRIRQBrBqb/a4UdZdch2LBzUzqiJx1nBkWFR8kjDrJpf
	 AOWCx6wsEoNkbfH5Z95Rye0U+QisadEPPe7pJcaIbLdLFs8wwK/Epj1GaDZzhNb4zCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555710;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tDgXQckK5CdA8xB34mlbaC++mEsKoiCxfMozDde7Wa0=;
	b=B9Ej/nXKmF3inh1c+st3IoPt9AMPsbSktzkGreMdhPvSs+ARoqfofygpr9lXrypvQQep
	 a1WxJVMzxgSvMJFPH32HF9XJzcVClBYFkVaD2bscS2CxOiitLyUEzKZRmmgZp3VrbI6Fe
	 P34/ZUppKAPUgQtRfHzMVozwarr0C0BHCOce4NEWb9vhcglGdpP5WSdP84eeVadpWtJZC
	 rm96R+VwrL0/dQ9jcfp/qJoh5fn8gtGHIHAnjA0L3iEFmFPaJ9bQuiwwS5v8IgFStp80r
	 DFQGFKpwuFTiNFOlrJ5tBI8qP8L3S9INGYg0e2IMNaaQJAXMn4HODLOQlV5Y9mgROiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bi0xgMv3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ie4qhaV5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C6AB606A322
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 11:15:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C6AB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bi0xgMv3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ie4qhaV5
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6ALiBT2514328
	for <devicetree@vger.kernel.org>; Sun, 6 Dec 2026 11:15:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=tDgXQckK5CdA8xB34mlbaC++
	mEsKoiCxfMozDde7Wa0=; b=Bi0xgMv3C1qXY69R06yPdG+92oqrW64Z5ACOH3Nc
	f3Nq7bZ3UUgvzP4KYt/6/Qia30PnzYuU8Tk59RDY4+mAJfeKUlvz8nM613biNaOT
	tUPcDsR8Ipjgjf1w6GLhZqbf7mmYRimFOn9zwY+ncbzMM63Ry9YIoXyRgcZ3OZox
	VBxBRMaqP3ZYTYVETRKQPQ1PYSJy7t3Mw3s55r4o0CZOZ9rNdG5bKkfvhByxvYW1
	id+kN1vjwRwJi77RNpRmj3mc+4wtmDxipT8t4Yt9j+EJsreqN6j+wyqVjbZA8wDF
	X+BzGZ9RBiX+YMvBsJFIOQkNCnkovh490HhwtQzgzJb0UQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvudad-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 11:15:09 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9495af07676so358305985a.2
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 03:15:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796555709; x=1797160509; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tDgXQckK5CdA8xB34mlbaC++mEsKoiCxfMozDde7Wa0=;
        b=Ie4qhaV5UWbgQHPWiCV/Oo6QzVUuvU7nCat0ssZyPzEv7AoIGtNMZEZzNG55FpLxeD
         ha3bv8BGhV25LLNou4qq/DPR01mCbMXuYdpJ9m57jyb2ANcgAIKy0VCK/aLSekJAgc5k
         zMYjXDVX3AWY3MlbcbfVLWNBpdIo0QcoS6Y1M+kguzOx9PE7kMsO8ZDS0ui6BjlHAlS5
         KiFtiebr7DL+5x4fGdfRsjKeHaJ41vW/447Q4aczSCam5XF3oj+JIn0NYMUHEnrJnigg
         sx0tP4za9JVxZI7kJgu50u1texpW5VMy+54l9qQXUeccXjxwk+f1Y3TNh0mde6hCwulm
         A99Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796555709; x=1797160509;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tDgXQckK5CdA8xB34mlbaC++mEsKoiCxfMozDde7Wa0=;
        b=QlQ+2bMeQMO5AxoMoMSx0t2jn3/gBW5wXWARlJ6Gjktn+U/Sysk5fYOPp9x/j+DMUI
         VkNmYk+tO9DkLhj5ptL4E+XL4nQeHEPccksccpRRP+uQ9AKE+DobXbV0xXUCpCl5P+r1
         l9laiXb9jZowVuYpW0h6xEu6rYTZezkzeTbWZvhoGBfnfXBZ/hdS66Sub6GyIM7qvT8t
         Q4dfHWl5YUgSvxAxoKiUDZRqEO2TBeQt/+CeWNl+qEjsnE/BaYNZU1TqhJzaq1QQYeAZ
         x2oGIQ/4/yHJ1gaEi9V67IBlg+iAV8hUaRVZ5a+AxfaBqliDsgXCY0+9MGY7QiA5awxp
         /HLg==
X-Forwarded-Encrypted: i=1; AL+hErGLS30aIy+Lyd8Cil+cuF0Z8HucL/ZX6b4ADLjjSFMeonYc5aQVnAdCeOj0+GWKCRWHVfEN1ptm/8eT@vger.kernel.org
X-Gm-Message-State: APuU4Z+k74Cs4gMSHOtwTzyxfJen6DrEJo/K+wP1xgLj7f1B3cdml38L
	oS5OCxnxcTUP4GVO5n7bjiVrnc565AMl+tXxpjUjyE/l19W+NGRWIdoyJNIlzDv2rYtat3i7qg8
	7S+tTvpLIMRiy76+yaZVFm0HdA2IHeQCYZeu7eF7DSWjCuRnJjD3NJdW+wZCobkvp
X-Gm-Gg: AZFdTZevK638W7OXQLer3+fG1kmA2py/DSoU/XGGYbTs2/JRkuTrVrE+YsPgo7NkMeO
	lwzESPTdapfg0NsI6UThD5EcCnAAGKC1nIRs87zpLEiKb59wmBrLsrMAo6WAhbNvL1DhAaeZwfn
	ri9pR8Ppqrj98Sut4vV0+ar621EKXHQyXEJ8WbwsuVregkXaHcxLPNlZ2enokAbCkVxPfzUqSgv
	blJalD/A88VDg6846LBCzDOUccGJxxCg7wYsGaO8mx6DNri5t0gVc0hqT6U2BcN2UJk0yiWVKmT
	Sr3RLqYbS7L49Cs0sjrMhXh/8PrSfrBFmr0I8cjuLawyAeGfOgg3s4cnkMo2gUnJhPpiuXsT4oS
	0WK54J4fFXxOVL4mwkfd1oXQlew45YuMppWXzjQJ9qjCaPtrDp1ucw3WiI2OhA1FLOP0P8jbw6X
	yhkYULXQWNi+RG4euyHRwNN9xhb5i3oN3HNtY0frjE1J7xAQBFGiBSgNFkwkJw
X-Received: by 2002:a05:620a:4405:b0:949:7759:7fa7 with SMTP id af79cd13be357-94a82ddad0emr1152335885a.59.1796555708726;
        Sun, 06 Dec 2026 03:15:08 -0800 (PST)
X-Received: by 2002:a05:620a:4405:b0:949:7759:7fa7 with SMTP id af79cd13be357-94a82ddad0emr1152332185a.59.1796555708285;
        Sun, 06 Dec 2026 03:15:08 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037ffb49sm26664891fa.40.2026.12.06.03.15.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:15:06 -0800 (PST)
Date: Sun, 6 Dec 2026 13:15:03 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Ishu Brar <patches@brar.si>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Krishna Manikandan <quic_mkrishn@quicinc.com>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 5/6] drm/msm/dpu: Add SM7250 support
Message-ID: <qjrzuqxusohakyeadebrwhwnx5ioucfrjollebutwpeqzbdgwu@fckmrcog4gfk>
References: <20261113-dpu-sm7250-v3-0-30bdec59d204@brar.si>
 <20261113-dpu-sm7250-v3-5-30bdec59d204@brar.si>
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
In-Reply-To: <20261113-dpu-sm7250-v3-5-30bdec59d204@brar.si>
X-Proofpoint-GUID: qvbjW5sej_Fezckwq3LbLJKeM_ZwadcY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfXwa6aVZmfdg5C
 WGUddGgxcrhoouIRoMbvN90DcB6pWuw7C1zpTBPIn+5YSy8sfKWml0EMvJnOsekDiSp6cRrUFUw
 EsViItNhWLO1GUc2TBC03MoyZQI4+8oJdYVGm2Dlrk0xbJt6yMhWucXKic0QoQ9lj7LS5jgwBLe
 hhft3fCmhQyQ9zBW2cwkrA47XYBTcx3d2awml1vJZEIqahTOCxwNZ65pREtb5sFoQ6YulBNGsGz
 YkHN7BVbL8+JpZxt/i4zbRFDamZ/yL+KJUHTxUD1vzIndASVYq3v72+t+tsMkZJjgfyMR+cuMSC
 aARo4dy3VpEHLruGWU8xHFD+U4GSQUn2Zmxlm/cyyxGpNtVlkEHP00BcT0DkwSY2vdm5RSxtvJZ
 qXr/mFdkr2mP8nxVioSMGj9Ud4g4+jVCkCsu0U2QeK71VLhUU3obe07ggGLDcyazLEWRP5190KI
 1Mb5vdmGstNwwgkM69Q==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b1543bd cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=Jal6vLO4qNuLzgKlUnIA:9 a=CjuIK1q_8ugA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: qvbjW5sej_Fezckwq3LbLJKeM_ZwadcY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfX3fRX8siCKBz9
 ObDQwM/RcxIcAUQtZymMvBH38pMxE0vXBTHg+yJqYnN25acmYZtys0ytTNL0K6FKKDsvl3iyfaE
 xF3c31t2/cEttHDjgCG8DRhlYWZQ+rE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612060035

On Fri, Nov 13, 2026 at 11:26:38AM +0530, Ishu Brar wrote:
> Add definitions for the display hardware (DPU 6.1) used on the Qualcomm
> SM7250 platform. The values come from the downstream lito devicetree.
> 
> Signed-off-by: Ishu Brar <patches@brar.si>
> ---
>  .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_1_sm7250.h | 309 +++++++++++++++++++++
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.c     |   1 +
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h     |   1 +
>  drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c            |   1 +
>  4 files changed, 312 insertions(+)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
