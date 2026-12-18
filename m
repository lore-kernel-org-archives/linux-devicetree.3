Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599370;
	b=t3eJ2z/7DxCrEhTah/9HQ0ZOkd13+dNm5mzVHftIeG5d9/XDdr0MwnFLnpOMI2IAtEIZ
	 HSRmaCVL+2C0XGPK3rRtjPsnrYGmK0ec2hntW62qWu9wuMx+ZSBphdmu3RRSSiUz1L4rZ
	 swtXIrHVfzyFN88wT9YcBoCxlY3lQGALFlia0NGZ6kXuIG9fiIKQ5zF83lGEQTQ7VWQAo
	 QzW1my5VC3GvWO9MzGVEZREv9lCbs78SBlhDgo4ym11Ec+g46b6Sw+PPMa/jV6DE0O3PV
	 J1b5efmSs/lSTXwYSy2cXGVIPMGZGgAJD0l6lSfTxmKy7GdI/WD6uWRyH2IQeDt3IUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599370;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=;
	b=Kh4AlGQgpb/5XKiL41UTNeUdOWzlZhSF6E+LHZG92hUsVqzdaMm2QMQExj+ql2b9W+x9
	 xwb6p03Ng8nL16nzpPWZzIkiljzPqwittCxSFZNNJVvlGmwxvJcZ1kU+0bU3ajht5IGKq
	 Huu7HqQpyTKv0Un8y4OiTy4grloWsCDuzb9C56kXJij4bdRt9R3c9hnZ0Ym7BeWn7c900
	 rPTbSlCMySvFwE+uuWd7zNr0zAvsXXaRyPhIPGSZBjb6rMVv1V4vN8s/zhoKLY0Hm81B3
	 cTR0X/xXFbmFxVJQfazuNLoTS9X8X6jrrxZJvr+kHzrZU5m79cAfQ9hUrLq9my4xwAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZN+h1Bxz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VK1M59oK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71EA9606A332
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71EA9606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZN+h1Bxz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VK1M59oK
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBftv52436793
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:09:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=; b=ZN+h1BxzZe1NjcCE
	1lvPKyJlym7MDBaoNlNRjfXgvL3HF/kJEvMe7iUDa72DAI1oacXHAExavzACXnsc
	U3e7QDNtAYazh2D8vh18JNl8ZpvsiXx1NuYjWJMHfZOJjsKR/B4aao6BgCqKkaBZ
	24tT2Bfc4xrDGvstJQGslGtEs7NdcRIneexAQnSRtkXMCbeHS7OaEonTW9mARESQ
	EZUa2R9u2LCI3OK367mdXGXvFpfgd5WgxE+UNo/3x9XXLu7Irgc0N4+Ggd9tuFEy
	WHNbqrLG1oSjLkSR6qZ56nCofSYrvs6H8bPP8uFvh/pYLgeKqvy61pwVK09u63C1
	z+xWNQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a2rrk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:09:29 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e4825e0729so2303183b3a.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 05:09:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599369; x=1798204169; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=;
        b=VK1M59oKh+zVkyFJB5la6l2jCauPbzIadUHBSQ9Nv3UQi9SZRlVLMMMszmOP4ec+ZY
         Wcj+HKtPuIgyjlakKVwyhpG1AT/+ey3sWEk2zcUbUEETXwLJNuowA4+i2Cd8pPP6nlwj
         bNbViL1sey5n0ggTmXVuOOf9jcQHg+2iJc2p3x8cJRXsULBbTRRCS6juIbOTsTnG/8gr
         d0Xxyh5KHQf9CbdO2WJXfwjvCVf7EfVDLDOb6hdhNnUNEQjEh5KGJf4JDS/fa5fPxKts
         b7NOLGttLDCNV/0B4VjNfFAUF+96u4sA35vqloyZPsOFwlmQOgU3Iqg1aG7jHgjI5azw
         9KDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599369; x=1798204169;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=;
        b=qGDiMw+XILTrG9EQiG8XoVEME/WHJ10yIi60dpEk6kO/TIB2d1VMEc9O/m5BHYkdtn
         MVhZN44gXWsZF/bOoooPVSmBVNdy+VgvYW4BRyS2C7NCwIjQ/tC6uGQiuFQ8NQDHE2/9
         kQTWHAKGu1FP32QJnnFtrtYchpBDDKhWiJyRz2R2tVtUeyr5Pi4wHIiE4tpF9Yzmtb3d
         Una0YBEshchyDvibNNtu/syr09HYY6/4LX6Cd8j96vX3fxGR9PvGm+fBUQJOmVmDI02F
         3VcMzVo2/WGTfFF23gjzgC2vaE6KHzhCWvwWzr174ZOIbFQlcuqLTxmM/1cpXbDOHC7C
         PTXQ==
X-Forwarded-Encrypted: i=1; AL+hErHD8DRYgGdFIJO1nOghBWsYWhcAj+eKvAbQXVEUojXX5Wm1YokJBJ/cdrepjyRrh9/3g1SUfdnLRr7b@vger.kernel.org
X-Gm-Message-State: AB4q+uFn0jTxCmgar5gCTcth0uOtQp8YF4OB0FMnpVRk7bbtChkzdbQo
	alJ1jeCkSVnjFaRh0hA1zZ805AdVERHuL+1v08ifon5NvzB5W80uSjjK3cwGZLxZEp4D479smL4
	gczLrPM/mUEtzA0Qk12NFR46UDbRvPBT0yfmRXWrGWiPJR4T3BaQrTFH6/CUGsYZ7
X-Gm-Gg: AZFdTZfnORhtn+cpp/F5jZ0P+nDstu/bOBRPaQaeMlsG/NKkLY6xNrpKphNQ1Afpe6n
	NHSr9DA2zArKPt2VOg6eEZsa/rvyqQjOvWxaamFwvOOo+RgMRKfGm5uCbVl+Rl2gb2aaQVbUh69
	CRRvP7+xw6JCYE8gkeKPLUCN4louye+LHRCjbjKRcDYOdhNUXXN2Q59YmW/ulPyVXwrgzU0jr1t
	1dUwQsPaCABh8lXUWDm6AG7q7mOY2frZfnjOb0N9kAPC0rneo6ayQJLHFP9F8yrI80UOJqFh+ru
	tPvKaqsfSZ9xaC4Say7Qut9dbhSQCphTp3LKRQwtnCgWwZtH0/xgzjkxSNXvEcwNbh0574/se17
	mPODG3265rFNEMI7kDPRtW0ufCEaIFO9JrmK+x/jRDP8SgOa9ALMXzOJpystX8J2D2qdBBIhuTh
	d3U9zB8Vn7cpE=
X-Received: by 2002:a05:6a00:22c8:b0:8e1:21a1:75be with SMTP id d2e1a72fcca58-8f22c5d75c1mr1723671b3a.46.1797599369108;
        Fri, 18 Dec 2026 05:09:29 -0800 (PST)
X-Received: by 2002:a05:6a00:22c8:b0:8e1:21a1:75be with SMTP id d2e1a72fcca58-8f22c5d75c1mr1723612b3a.46.1797599368554;
        Fri, 18 Dec 2026 05:09:28 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970363csm11031645b3a.10.2026.12.18.05.09.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:09:28 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:38:36 +0530
Subject: [PATCH v7 05/10] drm/msm/dpu: Add INTF_9 and INTF_10 interrupts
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-nord-drv-dt-v7-5-4c8863a69d98@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797599316; l=2859;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=gtsGUoS6D+p7iTLeYP8bYkfdrmRXnzW6DorfdZshJHQ=;
 b=TMnHsnD8jj1c3PLJcy4dStUezM4Ffna2mpln5CP6EtpLa3IrdMxC7mkRJWHRode2tonYdGJbx
 m6fvBYBhpBQCI8Hl7SBUTGndB6BkBolHHVRO+pAHHmt/PUdNep0Qwcf
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b253089 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=QKV3EQzOLTW8gb8NrR8A:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX8lOZqQ36ConU
 nDYGENM2FTPUIbJUXURSJG4RUjej7OItdAINTF/H91frnp4YOjIKYOBuzylDcQukvww0BgF1dxY
 yDSPG1aNDnR4UomZl5RRk2pVkGtyjS8qBpZA8PmlkltE8JFixpeIrVt9DT8LgVdHc5CmSq5lynG
 yLR1UMcjyrkglFGys/HYKUH+YHyx71yCOJyUXiRJtSGsbur8LAofHOtqHQoCx8ID8BfDkVnhH3w
 IHmo2QfzgPNGB9ICyS5yoEWOzuDLuDqMySnATNJqfrHH+ydvfS4iLKsCuiQbT0aaEdhpzn0ATMf
 0GOGKc83s7hBgOGBAFBLBBwG7YsItmMtVAAj6oDb88KH5SyiBKOhTTwuSTQJJs4R/KlRk/WrmWr
 XtIo+Q8ZPO2UlDByngVYp1CgZhMAtaLepbDFgEXU5/vFsAUvHeT60qt/NHB4/hQ0hDMHCKrINQM
 HHa4nXCpPgkJpfBPQOw==
X-Proofpoint-ORIG-GUID: _5WhSjD8QDYAPLa1jE4giSEv1h3m_tTG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX8wbk3peyLrU0
 3+maf02MR5NnBbKhOi0sjAJMl/DTrAFzSam9EErnBQeSWZ7j4skAoEE7ZeM2dMZX+ElxaTiRNdq
 E4JoqJHCpu/EXp7BPt1XW+mHd1PgSKQ=
X-Proofpoint-GUID: _5WhSjD8QDYAPLa1jE4giSEv1h3m_tTG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180052

Add INTF_9 and INTF_10 support in the DPU interrupt tables for newer
MDSS revisions used by Nord.

This adds:
- INTF_9 and INTF_10 to enum dpu_intf
- matching MDP_INTF9_INTR and MDP_INTF10_INTR enum entries
- interrupt register mappings in dpu_intr_set_7xxx and dpu_intr_set_13xx

The dpu_hw_intr_reg enum keeps MDP_INTFn_INTR entries contiguous (0..10),
which matches how MDP_INTFn_INTR(intf) derives the index.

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

