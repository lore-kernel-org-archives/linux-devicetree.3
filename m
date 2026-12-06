Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551811;
	b=qOcLx4ECLJUtwfgpWL3p5A/cO6LktktKtMAB/rPJhO5UCd3cnBTF3jyi+PhsVVgWWsI8
	 tf+3PJ2nyl/EnTkCselIQ31GX5QHjkG/GOUr0/+AEcHnH2Tx89ECnktv84Bai/Tr70MSB
	 nSfK+8IaQDpMLQvxZXjsiTFpy0e3pFvljL6fSZG7Wwoq8fbzhNSYQkf/DP398s8ZB6MDw
	 uNJ/HA7PTFy8DgvQvaA4AIeq+Ty0OT5o0TIzXgOvJN/3s83Hf0oy/6lekXQaBd5zeRw5c
	 gJMwbd7XW7UtJ1Qhjn1xB6999mD1bme2/b083FvWcxHjqm5bvNoLyNrD9IJxLc3LDnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551811;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SJUWLfklI85YtJVx7BFKtEfczSYqsQq+hn8cMYohO+Q=;
	b=QY67BB1F6R/OI1fRviAG094uU2jRPXHrs/UKo6MzDG8DQFV6XVeRI2XY8k9yLbU0Kcpq
	 3e2M0H/WMlvP4miSX4MLkwlCN5R9QeW5YvKdv3GPizaeMyDDL1WjS59IUD81spymLBDHG
	 ZZGIwXIO+nS9HCpY1WRFb51WkQwxi/QlKesd3yFgAKax5n/BSAEBhsSNP6+aombTqLzy5
	 Kq+xhurAGJbBL2vE9uUT8Bi6DqJR1ecD2UTx0NDM0b7sEZD2V7a+rinfPbdyIBy55jmwS
	 Fdl5kQRfPjY7oLpO24XlLXwLIXgF9bpHzahtrh41NTNeYGVk17LfV0ZFkXr4/pUjSJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oR8cVUcd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bXbVPF2a;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C7FB606A322
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 10:10:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C7FB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oR8cVUcd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bXbVPF2a
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B66a0d23982324
	for <devicetree@vger.kernel.org>; Sun, 6 Dec 2026 10:10:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=SJUWLfklI85YtJVx7BFKtEfc
	zSYqsQq+hn8cMYohO+Q=; b=oR8cVUcdSBSfmUdIj6q8spGl6B8r0MbF+z7mo8kx
	PszekVic+x4b7T94HkYz5/lmgAn4lZLKRSxo3SSnfs2lDUXae2ricxwwYv9sasIe
	bZpnmE8+wyPAiSR9+F7qNsnKEfUKUmocETsEtmItlIh6mgVGgaWF74/nTXsHoQdg
	Ko7CH29xDCrWF2l7YlXE9wouzjCVwIhN8ZADbH4Yr4b1C7/1QvCUeXwGHncjbhNs
	6juvdMgbgW2JlrcK4KJ3RbI0ELZ+w0z11bDCBpeaNXqqG8nAjrFRO9Xn71xq5V9e
	FhnTjMMQQGDTtHqnj+AKLXGIe+mOKGvaURYOb5safxnbhg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk539au-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 10:10:09 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f32050e72so693587885a.1
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 02:10:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796551809; x=1797156609; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SJUWLfklI85YtJVx7BFKtEfczSYqsQq+hn8cMYohO+Q=;
        b=bXbVPF2a8UBGQu0zSnWtDxwWkmq1uRmgNxPZIIpSfDlE/9Gl7GUPu/jzMS8/U0W9br
         s8cxt2ot1awYODXmBcy9RFtT2HFrA1c3ruDuC8M4tbRiNwq4IVCrc/RDDsw/QoCfIFUi
         6+TJk0CrKonkGIaRscQQgt3vxwSiJESVbP5fiInMv6KmQQBnyBb0fQMvKWYTcG5pXati
         bmg7dXLxkQzVTStGQBRxMC1bJE7upxsA13WOwfxqj2fIOMWHbulfG/QONrGMZBNHzIXe
         F4jB+bbD8BqUGVyekHDOptzRuyHU0TRLv1R8HoAczyVc0kXLj+fCyD7+oOkJ/deQ8l+s
         bfng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551809; x=1797156609;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SJUWLfklI85YtJVx7BFKtEfczSYqsQq+hn8cMYohO+Q=;
        b=RCaNt5ZyM1NtV4yy4GNYZqnzZSMMZHbqaRL0nuuHFFPBCSUAy4CPAA82BpB8mpycT3
         pGqb0gDVNq/rlAhNqAVEm5XsfB/LCvF6dki1omx8cUynMXVx+Rri7ekU1f8v51DRCF4K
         9MrpwtkGzc2/gA4rBW3nTAiB9zukIlnhMiLaJfs18mjJbDDW7IlJ/0dAmZJiTXpsgQE7
         2Ddw3LSgbGF3RWkYve6cdMBn410FihjV7O7V3mxHwAw062/s5qbRwHFeJnnydJi1lr+T
         XGoKnNqVjfOtsWd/idOf5dvxc6nrOATpUFA+TGuyZthnzHVqUNgKbbAqTZShneFMwzsm
         IRmA==
X-Forwarded-Encrypted: i=1; AL+hErH5c7Gx8sOHlEGGfmVKo00XkN5MVK8UHWF1bJihfHGGxmB9SHIEuqLPUuWTJu4BwSU30oarHXaymliT@vger.kernel.org
X-Gm-Message-State: APuU4Z92G+GAkZJvVM6fFN+JOLbne/qZOJdaO4yT16X1s/5LKYqkEDsa
	ebkkw8LiGy9wx3Qgx3vau1MMDLFTk4qVOO8jW6E5VgZCh9GErA9aF6BIlkmBWrjZNjozUW5st/W
	fb+p40+sIAxUzYLdU/y7te5r1Q0X0q4uOLS/mEt756BFN0f4Z+eJ9FjVEd8uHeKoX
X-Gm-Gg: AZFdTZck+tyQ5XZowtA621Xmtl7jcr5O9Yj8yQmqipPWWwgS/le8guxWPrcYHTOBiK2
	fdxXpJbBlQ8aVus0J2PiIhmRsimIa6hcybZXr15unGprfntEqVPsPfEVy0nEaVRkoH9vaTvPlzN
	r5yLOmW7KEfSUGibsZk/mhl81RLSrgbbTLFAU0s6eeZa5wSnisf3qw2LyY3DKAbzFLlBvhrLvBN
	sJipODbzL1NgBIv7cDwM/hK98qUI1Rygg2opfBDF+Bm+CAFfWw7fmd0F0iw4ULKCyg5lfXv6RPe
	pCRfJUHqMEynKJxYycGB/2P/G/Ptt1rmVwBoJwBdMkkaSxX7akAfLq0tFiF99ETMzk3A4lAarBu
	n3fgk4xzmZBsUJAN0K7bWa0auNV4rLEwBifhYQskLObNa0IwntneZcE0VonaSNaI+SnrPDM1JB5
	mbubiPpc+qvT8otlHhhfcVnM2SFFZO9WmMwLTfgG8IKcE9wC9IF9hQ3WsPS0fQ
X-Received: by 2002:a05:620a:271a:b0:943:faab:a149 with SMTP id af79cd13be357-94a82f1198dmr1162931385a.63.1796551808386;
        Sun, 06 Dec 2026 02:10:08 -0800 (PST)
X-Received: by 2002:a05:620a:271a:b0:943:faab:a149 with SMTP id af79cd13be357-94a82f1198dmr1162927885a.63.1796551807955;
        Sun, 06 Dec 2026 02:10:07 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a8a255sm2196741e87.57.2026.12.06.02.10.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:10:05 -0800 (PST)
Date: Sun, 6 Dec 2026 12:10:03 +0200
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
Subject: Re: [PATCH v4 06/10] drm/msm/dpu: Add support for DPU 12.1 on Nord
Message-ID: <nyo6dzsnbvllghaggdtvircfm4s4sf2c6m7mdflcacpkmluu3q@pj2u4ljm2kvs>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
 <20261203-nord-drv-dt-v4-6-a899d23af07a@oss.qualcomm.com>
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
In-Reply-To: <20261203-nord-drv-dt-v4-6-a899d23af07a@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX702TqaXZgulP
 0jDKkOTujR9shiOVbW7phbeUAv4xSakueoCFl3/fJcZ7yMXrE0jHLs8vnzWuEuYp1CV1E5KdoI+
 Qb6taAh50/WiO9b5617OTI9EntMkkuo=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b153481 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=cOZtzArcTNplVGBWLFYA:9 a=CjuIK1q_8ugA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: QyYivNKGCH7NKr_8eQXkxbtChoojC_9e
X-Proofpoint-ORIG-GUID: QyYivNKGCH7NKr_8eQXkxbtChoojC_9e
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX5hDnWaMicYkA
 5UnGqDcfhoRbWQkSIjMH2aRby3uZ4oH6ZArW8gVv81ZuNMKuIifPyYUzmD2xudjYrc/O7oZf1Bn
 mxM3nXEDJZnnRv0KG7w40AIXrR3mwKb5W0O5omwR8GR7OtFh2zndYiKAftbBECixkqcQ10E+mIG
 aslUzbj9Xm3BsXGCwCxBlQ1sykSgpsjCXIJ7I+la+VC4dKavSIQnDo+x/+H7jsqPll2KoUoaJbT
 1XDFUmWjAx8QRjFrU+sbFysHPKcXJFu4Ak3fI1oOMXQeQges9qMiWB8n44tJTADYPHV1io5q2r5
 Zz/9jNT2SG3mrIOgNdcvUmFImd9+6d5dKjM/HajfLb1bKTW4Nrtu+2MXK5JS8XuZtzmEZK2h3vc
 Y64Y338XBlB0jqXkhlpifN1e8LyfoUx9bKWkjDZuXqjmG5N0w6gyNz3UxApcEyKHvZbAzEeQDQW
 E//Ok4QSsHINMUkopJw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060033

On Thu, Dec 03, 2026 at 04:06:16PM +0530, Nabige Aala wrote:
> From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> 
> Add the DPU catalog entry for the Qualcomm Nord SoC (MDSS 12.1, DPU
> 1499A). Nord is DP-only with no DSI, and provides 8 DSPP blocks, 2
> writeback blocks, 8 interfaces and 2 DP controllers.
> 
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> ---
>  .../gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h  | 544 +++++++++++++++++++++
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.c     |   1 +
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h     |   1 +
>  drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c            |   1 +
>  4 files changed, 547 insertions(+)
> 

please respond to Sashiko comments.

-- 
With best wishes
Dmitry
