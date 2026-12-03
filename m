Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294243;
	b=TM6edMyFK74jR/UFgTuD1YmO1qo/QjRmlvufjdUZFCX7pDcoz9JGSbZHqSKth2vzJMgK
	 hXXcMwLwJcna3ZfKKYtOXfVwXo7V++a8UIdq0Js5Kv36eMTGZB3pIUw9QEnoGU03p2Zb5
	 xON2uwW1G27Sn8dn7MLggPBvowRHu4EVlZ7eQEr86XMc/4U4JYnAYlqY0oHJiA2v/qEp5
	 e9t7c5Zqeydr6NnTr2WkA2ETVojHwXmQWKUSuoj1eR3QIx8MlJUaphRFWXnVP2UK6BRU0
	 deIuTSFeMyxTXAP1yaeYFT2lkbK1jGMbKEpYFVmTxy6RIh58STpEvrn3Gzy9rtIBDzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294243;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=v7E6DqGo000I7uPq00z0emYDzpAMFMtfVm3oUlX4g4c=;
	b=w9e4KK/j5UzNSEyhQFWayZqsxF5HiUN6DEFvhBXAd1VK30j2DYjrJEjGwy50v8u/8RP1
	 6mN+/BRSWypCRkZSMCoOGpkOCHbx1P41M2PAYbpY7cHXqj2SKuWeF2yRl0HMISEx++zOW
	 t7ilGgdMGdZ1R6DEbv/Dt1Xcbep6trpuxPUIKCrDq9jQmsmEpGR8XLd8FVdaedq0paame
	 wDpoiNG68N/SWT/Iz0RFSjGvdQsIkEVkKL/p/dm7Tuj+7/igJkxhiZcmVkv7iohqTyoz5
	 JHTo69SsSnBByDtbW5C5hGcrZpIzzU06yg98VmfC9sdqEd+dfMmoL87biKMwCJI5TfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C++L2Uoq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J6sQgzxK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE7B606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 10:37:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EE7B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C++L2Uoq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J6sQgzxK
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AG1Oj3603416
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 10:37:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v7E6DqGo000I7uPq00z0emYDzpAMFMtfVm3oUlX4g4c=; b=C++L2UoqUDjIziyi
	9MmdcN/aUex6FDUNXSb1EEweRB34J5U93AxKF0t3ilaL+ywmRv0LgFLjZ71MHCVr
	Z9cPueTdDQyKwHm0IwBaRE8ZY20kLn5aX+I9Oqe+xPAZd8DfMaLSsEd9PGDzrlG4
	ZxSiTYlgTwvpX0/EVZ1y4nzr0kwepSqRUOYpR0OlKFTnDvCG0AGx0Vano3qtLzJ4
	t/dmg0NJs+mVgsvXf5OgmISUZE/Q55FAlNundSpU1bcXQkzasDQL4FooTIz8BoNJ
	kJo4mem9P5dMGNH1H22lvA54mvg4MVMPDDLrjibqvIq6sBRkbZTqAEH5P/y2+cl3
	vwmXyw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c98rjd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 10:37:22 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8b69d1f2a18so801538b3a.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 02:37:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796294242; x=1796899042; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v7E6DqGo000I7uPq00z0emYDzpAMFMtfVm3oUlX4g4c=;
        b=J6sQgzxKq6rDNI8zXi4NEv14U6caM6vuakSGEFzx0sbhyO3NMkX1JnYNkyVZS79MFw
         In+fDkpvXMobNWZyhgnBW/GEvyP8cf88EUBwBbkQ0z6CYEbxUlcoGYIyCg+ikuBOITEs
         1X3EU8JdJj3q86FFPfKmMln/eKltYI0C0OubrfyzdF8kkjfw+oqhasa9Gar/DdMWQ7Bb
         oM+HzcNuVqBhbtea2Ro15sr6DN4Paqs08JIK5kKYOZhSou5sWe2w0u2AzwkmO1yT3YQg
         Kn/wBDjOW8XcLHabAku+ovdyEhLFPiywA3nzs0AdcApAoOuE1Zd5/sfGwuL6nyhEGXsU
         WfoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294242; x=1796899042;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v7E6DqGo000I7uPq00z0emYDzpAMFMtfVm3oUlX4g4c=;
        b=heHHVGzzdrW5G8SbhaC1eILOkkEdEkbldBN7DK5oLy8+07tAvGNTfhtyivgKGZEmht
         YSmNveDzz1zuP3Ni2nAU/MiiIvHv2H8Ley0kpcoo9lnlmRr0XwfebRWTIu8yOelLw9Ci
         nKBwqb5rg2OggeVc0RXFA2K5j7trO8NvccmOW0JCF0yJ6XrE+3Vt47bzgYnbYRFfGIbA
         newexyDcrLMS91UEPAZJZhl3jjrwpW1IW1Sqvjf6XKs4Qt0VDpJA7I6chaSaD2knp9Vv
         VWbMo6huNvzIUsqqO1uVC02zUZZXW7FafZM9b+OTqBO0IRAIw0BCBfZfIK+FiVGT8KER
         enMQ==
X-Forwarded-Encrypted: i=1; AL+hErElEAPTHeipYNDsJd61PugDbPtBOJEwLRMH8dzO1j6aaBW90pVe3dLVnjq93s+Cbz24IbrCbCWFYmhv@vger.kernel.org
X-Gm-Message-State: APuU4Z9VijjlbZcuwE3FD5Aj2g4GEOTyG+XLkepY68soQQm3NyTgjgdg
	mSz3F1xI/awRZ3pae2fa9Is0P205l+6KM9Br8umW+FrfTOjnJ6hyTeIRhHjmQa7jGp8O6ni63Iy
	aGay/tW4f+uOr6X3ugkO8RORRcVpP4k4asjem9S6DdMzPNqG4xYvNoLOnF4NOd7Ci
X-Gm-Gg: AZFdTZeBZEKMexpOmddfv+x85u2IpgYz4cTzp+E4fxXhNpapHDSv3RHH6Aq5Co6Zlzc
	pP5E63H6sIz7mPG9Sel5XDbKzv0jtCJvDDtUFgPFoYwVKifOuo7KKTYa1Jna+3GGtNsI1soDg6D
	nA17qhHkiKXX7EBXlMmdcyCdz+5BEQ1cf4pWFxZkJ/Z3tMw7JSONs4pxY+ATpzomOlnsSqJzgka
	PR9zkVwbbY2hFflLE10pxpuYtuyHTwcnfiNa03Mw3w2vAH6eg3CVOPjFhgLlrJ1BnJAGizxRXul
	rzCzpE7BGld+fsJjaAiF8a7h27K8TPNuul238B6Hur66oj8yzMJwYFE58/lyORg6BGiC8rRboZV
	zNOBRbXYir4Lr3oeRX9PCrrGCJqzscLd+26OojcIr/XAZIs4VJdkkXf1vGv8zzLqGOk/aszIDWX
	ws
X-Received: by 2002:aa7:9062:0:b0:878:3704:e0f6 with SMTP id d2e1a72fcca58-8dccc21871emr1082995b3a.28.1796294241954;
        Thu, 03 Dec 2026 02:37:21 -0800 (PST)
X-Received: by 2002:aa7:9062:0:b0:878:3704:e0f6 with SMTP id d2e1a72fcca58-8dccc21871emr1082983b3a.28.1796294241484;
        Thu, 03 Dec 2026 02:37:21 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872951febsm23361403b3a.14.2026.12.03.02.37.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:37:21 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 16:06:15 +0530
Subject: [PATCH v4 05/10] drm/msm/dpu: Add missing INTF_9/INTF_10
 interrupts
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-nord-drv-dt-v4-5-a899d23af07a@oss.qualcomm.com>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
In-Reply-To: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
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
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796294189; l=3056;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=tNJZcT1SgyiVCTR5tI3Rgit0As7OaoMsLm8aGW6FkJY=;
 b=Taq31LEVnuMWz1Zdg5EfweO7kzePefDmR5XxjThVSfefaYdttdL+aIXKwA5jk+KkBrFzj7lt2
 CntNwwty/0LBW2tOm03bkI3l6NPOw0H9lm30BMLCe8WRC/YenzzhJaI
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b114662 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=QKV3EQzOLTW8gb8NrR8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: eyL_nSqslivDQhcs-46vARCV_WXQeCU9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX/OHdLBifiM5f
 0uAdrXtS3n92jFIpu9hPsKFhATLXhe+jIkHYXAu0yhJJ+dWDQHLCWdSd4pKUPzZ/g1ibOFxJdo5
 nZF1GOKQts1C+4wXCL1mdorMKRGfLS5dNxh4UgyjO/kEGz7ObgVyXevY+50/070GQCCRiRfVNWw
 0aE3wG/iEzB0+gmeHk8neYhylXvz71igMBLnR44nB/H46Oo1ZVdfYhJkih2TZ8gZbVQ8vAKjaK9
 PE7GQ/JEWaq/2huldJPrI1toZkA2MMxJ1IkWi5zMIpPadnp3WCCHu2Mkt1YR9Fk+jmw6AXFyZyL
 /MHVhWaypUfjKIFAHHh2s5c8zeC2efGqam/3a1Oopr2f7hisHO1JroD+50gMqB2EiW3w/h5/yPU
 OU60mxCIztUjN3qcihsyvD7gassN+ukDce+55qAKZXfki2G0YnifCUyGKU4QsaHBdqwR30U2vLN
 0NmVbzZOyY5eTkgrCNg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX4qUvQbe1aYSq
 6TJYVCsXUCCnjMOz1y92hh3rViTDA/bwSmGXVlxD0ADoDf8ZOOC6lOmXhvdTHLSbUcSV+vYg7Nv
 czKb/9Om3lEbsZ0G3CiiMw88zaRnodo=
X-Proofpoint-GUID: eyL_nSqslivDQhcs-46vARCV_WXQeCU9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030042

Nord requires INTF_9 and INTF_10. However, enum dpu_hw_intr_reg relies
on all MDP_INTFn_INTR entries being sequential — MDP_INTFn_INTR() macro
computes the interrupt index as MDP_INTF0_INTR + (intf - INTF_0).
Appending INTF_9 and INTF_10 after the tear entries would break this
assumption, causing DSI tear interrupts on existing platforms to map to
wrong interrupt registers.

Fix this by inserting MDP_INTF9_INTR and MDP_INTF10_INTR before
MDP_INTF1_TEAR_INTR and MDP_INTF2_TEAR_INTR, keeping the sequential
block intact. Add the corresponding register entries to
dpu_intr_set_7xxx and dpu_intr_set_13xx.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c | 20 ++++++++++++++++++++
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h |  2 ++
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h       |  2 ++
 3 files changed, 24 insertions(+)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
index 5b7cd5241f45..c9c297ca080c 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
@@ -206,6 +206,16 @@ static const struct dpu_intr_reg dpu_intr_set_7xxx[] = {
 		MDP_INTF_REV_7xxx_INTR_EN(8),
 		MDP_INTF_REV_7xxx_INTR_STATUS(8)
 	},
+	[MDP_INTF9_INTR] = {
+		MDP_INTF_REV_7xxx_INTR_CLEAR(9),
+		MDP_INTF_REV_7xxx_INTR_EN(9),
+		MDP_INTF_REV_7xxx_INTR_STATUS(9)
+	},
+	[MDP_INTF10_INTR] = {
+		MDP_INTF_REV_7xxx_INTR_CLEAR(10),
+		MDP_INTF_REV_7xxx_INTR_EN(10),
+		MDP_INTF_REV_7xxx_INTR_STATUS(10)
+	},
 };
 
 /*
@@ -282,6 +292,16 @@ static const struct dpu_intr_reg dpu_intr_set_13xx[] = {
 		MDP_INTF_REV_13xx_INTR_EN(8),
 		MDP_INTF_REV_13xx_INTR_STATUS(8)
 	},
+	[MDP_INTF9_INTR] = {
+		MDP_INTF_REV_13xx_INTR_CLEAR(9),
+		MDP_INTF_REV_13xx_INTR_EN(9),
+		MDP_INTF_REV_13xx_INTR_STATUS(9)
+	},
+	[MDP_INTF10_INTR] = {
+		MDP_INTF_REV_13xx_INTR_CLEAR(10),
+		MDP_INTF_REV_13xx_INTR_EN(10),
+		MDP_INTF_REV_13xx_INTR_STATUS(10)
+	},
 };
 
 #define DPU_IRQ_MASK(irq_idx)	(BIT(DPU_IRQ_BIT(irq_idx)))
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
index 142358a105c5..7b8a04f8d209 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
@@ -27,6 +27,8 @@ enum dpu_hw_intr_reg {
 	MDP_INTF6_INTR,
 	MDP_INTF7_INTR,
 	MDP_INTF8_INTR,
+	MDP_INTF9_INTR,
+	MDP_INTF10_INTR,
 	MDP_INTF1_TEAR_INTR,
 	MDP_INTF2_TEAR_INTR,
 	MDP_AD4_0_INTR,
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
index 0e65bf5ddc4a..7eccb4d2c65e 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
@@ -226,6 +226,8 @@ enum dpu_intf {
 	INTF_6,
 	INTF_7,
 	INTF_8,
+	INTF_9,
+	INTF_10,
 	INTF_MAX
 };
 

-- 
2.34.1

