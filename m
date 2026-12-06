Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551705;
	b=qf53CqIOmhubBzCbp5q37/QWpmKyjUlmeXVelQSHr9w849CVJrtHUQ5KcMMfA2Atwut3
	 4DYCRRj1v1f2ZIi+paS7AYl4OjosoSZ1eLPDN33RSJKLdUnjbiVDwEjV1CdDy8c4LR7qo
	 fbgsePdJIxXRNQct5QRG1vRdMqV00Vfm06ucbLQpJAi21h1BGA6n6eVTA3q0TMmZklN3E
	 ITYZKm9A9QS0+d25Y/Sz8/WQtazcnZtWeoOR/VEY6y9MfUjlaJg7mgWXj6os/ZqdycNKO
	 ivlJjEmKx6TYEvH2jUV/9bPZgyRdNUPzxt9mvyNXz99i9T+R+GH+kZ3RHs5dLi3Kw3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551705;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7MbRIz3LjtRSyryrOExXlE+kBpRrwcrHRPI0tzoHPgE=;
	b=IPCnbShCl/K4EspKAPJFo+b7u0RHJNZ3u31pXAI/oNW1VIeapkkm1wfdLyI+uUQwI6fe
	 rRQY+1Jp/qHzyQ8KOi9UcXZF3K8lI7tiumQNSB2oQ00FoBuAxM3nuq+6YSu2mBYlAAG9L
	 ypfjeYHzAkcUOJ9tO6MwOJ6t+zCQ6F3QhfTJnBlCtqA7/2vo/AQ2VomTRLW66tvMmISWe
	 4d8tMkQYa4rzhvc3Rg7VrjnVokr0xNPBauWfRUkMNTkJbD7phUredQSHB/N0U2un3A5Pj
	 hmqgxPy8ORUh92cUNPwvjHCX1MmdeeXBkfE67KaTWtdmYCBtWuBGwbFp84nSM/B8JhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Ib/Jtz02";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NC+smT3j;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B9DF606A322
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 10:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B9DF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ib/Jtz02;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NC+smT3j
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B66aNpF4080195
	for <devicetree@vger.kernel.org>; Sun, 6 Dec 2026 10:08:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7MbRIz3LjtRSyryrOExXlE+kBpRrwcrHRPI0tzoHPgE=; b=Ib/Jtz02Z47NOQqd
	+k8JeqJ12j6Fgs2/qReZ4Lh68ALgpdtkZCK+8crmPP+NZw6Lz0zgG+5zYSscAP5J
	ZVrxEMKffwwYGHXP+hwAqvdx1njXr7mnw0ZSzvE2hA4+nacz0dGygfeYW979wAZY
	p8Mvgn9V5nFwAKySM06GZtlqlqCTgdqQKBA/ScdqQ2fCSC2jmp3JoSagE8YMsZu2
	rPR4cEUgeFVwsITp8I2m0QD4uteYdIi3R4zaJcDiBKS/+HggKeDav8DVi7nYzjL0
	WDxlbx9RoWaHPpTQnHBoOmDZ3WKbJCZshGw18YXNKIJmbhFFevQGhlJjb1VR0fye
	igdAtQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc3a3b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 10:08:23 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f32050e72so693363385a.1
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 02:08:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796551703; x=1797156503; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7MbRIz3LjtRSyryrOExXlE+kBpRrwcrHRPI0tzoHPgE=;
        b=NC+smT3jfm0ABBI3gFpqvDz6LlX1d2m+icPRrwjleUC90++GarikYlYR5z/A/y7oSX
         DVrV3Ti9PwIDQT3R0c6qBE8roLjJVEnmvePV5OnikGTxSzIu0J7P7kX3wnBvOS7N15fA
         ZblE2VZ1Exh/Hdg7NhESSLQu9vnrH9Qj7CbGUg8f63xaQy30lk8UhT2Ha4BgKXUtds7b
         fa+rOqaO3nCTWBoJnA7dJBg2VzF7RVrHepf7vNxX5KpQfJKPWEfaVhpzeE3ruvEN7Xdz
         BKVIZ4oljQa+RZY7jqkDazHWwHfog+wWy3BGg3weNXkjwWDgSMUGuUIMjvtKG31fvBhD
         x6Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551703; x=1797156503;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7MbRIz3LjtRSyryrOExXlE+kBpRrwcrHRPI0tzoHPgE=;
        b=yVwIkbifPPHtg3TRkr0CNZjvoxLoDxRUJ13X+k3QoEK0pIhqMC1VwFuVulZmTTd0V2
         g8iGSPSJW3vho2Qnd9KfyUgUT7JOpN15Hj/xpQj9ivuR7nLDpNGjPPu4xXClASvUPUvn
         CH+qJVMQIYgxC+bg1n+xdh78BJs7fxFxv3BjHQYIXTt3cKzXMSQfOw2yezryYVTPA0qA
         MT4wNt93pe2N8IwK3B2+U3OGoe8XBSqqWov2lsAuP1boDFLYtKgDWQrwm3q0OV4LXMm3
         V9uiyrDfXqkkxMtgcqFPy5Wy+nMNLknGV73le+kNsR6GMmqjTcq6XlcT79Gz2a+C2Rhm
         nM2Q==
X-Forwarded-Encrypted: i=1; AL+hErEH+p0OTyAvEqmcuV9UicDRI//IgCJszTcUzS47bqpxjE7KyQtPIwk8EyeLeSmpPnGATsLZftgClnJC@vger.kernel.org
X-Gm-Message-State: APuU4Z/g0TumI81d2bp/VNTZ51rm4Fzd7AdD+F2sG2eI11Y9mgmMxcS9
	lWHQF9YwxuI184IlWIXot/AEKNAja5ZY5Vntt/IiKqqQMk9DvqNChKxpnF9u1tYL4tlama3N0+0
	GOATnHKiS4mZT6BXKy9FzFCm7g2LgoaM753vTJJSv+I848K/vHe0XUZEoTSk7P9uEZzvshP74
X-Gm-Gg: AZFdTZeKinher52R9UF+k/AOmO/gU5CJn9JZ+yNUUxwT+HMWR1xYaMhml1HECAdGZzW
	6n7ZEh3K7Q0ecIK5StvTWAZuW+e5bIB1mL0/UFOuFJHxSxgIIpDWXlYz793VjB62UpPEME7W2Qy
	AxyMml9fnZgwH0iz2ZkJbZh1oYwVsHzhnUYikrhicD+Qk6ewkUfQlg3JTFSnwB0ntbDEerFvidW
	Nj4b81c6zxaSMeqwL4NWgBREZS3zZeqYEh4rwC676hqffSos9Iwu3rOgkGita2G/F30uew00SAx
	aKarulIMgRxIz94zYpPJ8ev9Kh7jXzxcTyGTjauoG4H4ekycyvoVdgBe1uzfuusuJhGhmWkTwFi
	Kmol6c3S03mShkdh3JQEv9FeYPt6N6JLLdGIWBUlz/VCEK+tqR1DTMmDSNGmKGwUmwPGFgGMCfE
	5dsNFaZBaX+lM3+UjT0Xe0bsrmKq1iIX2MB4L9smBlGYG10Yis/+4N/1CTuKBf
X-Received: by 2002:a05:620a:8013:b0:949:64c2:1630 with SMTP id af79cd13be357-94a82de8753mr1113428285a.47.1796551702507;
        Sun, 06 Dec 2026 02:08:22 -0800 (PST)
X-Received: by 2002:a05:620a:8013:b0:949:64c2:1630 with SMTP id af79cd13be357-94a82de8753mr1113423885a.47.1796551701825;
        Sun, 06 Dec 2026 02:08:21 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b01f9bb0c9sm6808771fa.24.2026.12.06.02.08.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:08:19 -0800 (PST)
Date: Sun, 6 Dec 2026 12:08:16 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Nabige Aala <nabige.aala@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
Subject: Re: [PATCH v4 05/10] drm/msm/dpu: Add missing INTF_9/INTF_10
 interrupts
Message-ID: <sm7gng6nt32eyhpq3ocbbwdlbjajxeik3lsdpmhhxzolauhizm@xetm7i5jmcp4>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
 <20261203-nord-drv-dt-v4-5-a899d23af07a@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261203-nord-drv-dt-v4-5-a899d23af07a@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfXxsItxXGvydVj
 BtAwwMWGTrj7p+ftrL+IM4uZ0JcJE8B6bX3TZu/ZQSDMPjeiwBvCeW5NZoEYyfuW0ofDAJ+Ydut
 B10Pwks4ZvQlQyKdtQEGsDfS8VD5Xqc=
X-Proofpoint-ORIG-GUID: UC93YlXyDpTLwb76W9kOahYikZHgcaJc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX0Hd1rw2o9HNj
 ku/tIAO80f6m5FDKjWkzy7F8hKT8NilMVun0981Adch3FeaOKd7PS2eU87KWAG+ed6YDL13fpJ/
 UjXJ+OvtqicjCQyJEZco5Kl7/4FARaGiByvVdMOYv9mdNX9Sa+QLVrxvC8zn5AvbZSHs/bbv2Vx
 0E7P+eTr1iIbILouZT+6yrqJgsiOhB7RMajlRgLUwpb9smLdkDOMfHvyvhMMQcDNVBFBl0rBMR6
 DyOIkiB4/gTk7XZNE+EgFc3hv0xrAMuW2cf/wMk2d9IA7X30PDqC0OnKVozalPa6oeYM4bNdXvN
 eC98TZC3h0IaHD4UnToOzl+P4eXRzHhb+k4oskkwfxZtUH3UtN5a2b3W25q2YN3Dvdrh3lPdJMr
 jpdV9vMJcELJB/AUHA4oC/IAxjNtxMDCEGQeiSmKVon0Pva8A7s974XYyEXFVc8F9NW8A+DwWNE
 Tultn72/5eSQTI3RwRg==
X-Proofpoint-GUID: UC93YlXyDpTLwb76W9kOahYikZHgcaJc
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b153417 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=axwNCnHJ3kynPT85DcUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060033

On Thu, Dec 03, 2026 at 04:06:15PM +0530, Nabige Aala wrote:
> Nord requires INTF_9 and INTF_10. However, enum dpu_hw_intr_reg relies
> on all MDP_INTFn_INTR entries being sequential — MDP_INTFn_INTR() macro
> computes the interrupt index as MDP_INTF0_INTR + (intf - INTF_0).
> Appending INTF_9 and INTF_10 after the tear entries would break this
> assumption, causing DSI tear interrupts on existing platforms to map to
> wrong interrupt registers.
> 
> Fix this by inserting MDP_INTF9_INTR and MDP_INTF10_INTR before

The commit message is inaccurate, there is nothing to fix because
INTF_9/_10 were not defined. Please write a correct commit message.

> MDP_INTF1_TEAR_INTR and MDP_INTF2_TEAR_INTR, keeping the sequential
> block intact. Add the corresponding register entries to
> dpu_intr_set_7xxx and dpu_intr_set_13xx.
> 
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> ---
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c | 20 ++++++++++++++++++++
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h |  2 ++
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h       |  2 ++
>  3 files changed, 24 insertions(+)
> 
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
> index 142358a105c5..7b8a04f8d209 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
> @@ -27,6 +27,8 @@ enum dpu_hw_intr_reg {
>  	MDP_INTF6_INTR,
>  	MDP_INTF7_INTR,
>  	MDP_INTF8_INTR,
> +	MDP_INTF9_INTR,
> +	MDP_INTF10_INTR,
>  	MDP_INTF1_TEAR_INTR,
>  	MDP_INTF2_TEAR_INTR,
>  	MDP_AD4_0_INTR,
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
> index 0e65bf5ddc4a..7eccb4d2c65e 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
> @@ -226,6 +226,8 @@ enum dpu_intf {
>  	INTF_6,
>  	INTF_7,
>  	INTF_8,
> +	INTF_9,
> +	INTF_10,
>  	INTF_MAX
>  };
>  
> 
> -- 
> 2.34.1
> 

-- 
With best wishes
Dmitry
