Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597401;
	b=2YZ8eXbjdgmXpzDIXdgNhVg3owlaRiS2vjDysjAoTLvJ2SOoGaK+3GILERh/ip50Jdlk
	 3P4x7Yf/6Eo0KVpexgVHL+QBHUJieHTmfWGJ0ySAwSuMd/CmaJLI5fDQnE9FFr/R7MeFU
	 vpeklEe2lw77K68qzwSGhTDsgBQVS+b7jASXzGOTOjrAfq6TEgOV9Wb3+PJ5uhenOAZUB
	 q2VuxFUhwNmDNtKE/L0QRR/+Taacf2uSnT+1ygOQN8DolF98i2ENLfM+kSx+Ux4r9KDZ5
	 Pd8E3ljg+a1klquZY/uX4zLBr2fC4bG3hgK+/B3/nOE2gJ8fBIrUgD68bUeNnscRntQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597401;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=;
	b=poeatM0UEIerocL1Ye/5OPwqzzjfSDOvMtu+IpjAhEaz1JiaRWGN0+k2vY0aJKSI7C6M
	 vL9eDAIkgfy3ApbEIMDqy1MM7VX+86UIwkJ0j/S1QNeLlXFMeHNFeFR++448yW/rwmS1N
	 P16acAD0Lwoh9aQQ92js7zvXmtHp5eelX8QSCTC/jSIDh+igWyRrjhSRjUeU451BNXxZf
	 raW/gyxXZnkSQCu0qGKc1C/fsYvi7vuzSkHBOXaSRHPcsF4Yc6ueaRKRi0gJmpGCwCcDI
	 CYdY2WedBwkNd9QSIsLrKQPPy94R7I04h8k/Z4/zx01G70+RABs7Km+Ef3cahwJGR9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ah7b9NAv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eD2fXmgm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93073606A685
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:36:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93073606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ah7b9NAv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eD2fXmgm
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfrGX2075050
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:36:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=; b=ah7b9NAv46HqnVPf
	JbQGoTiETeRJnggULHQBxuX1P1iBM8fWGsvAVl8obaff896REYPNXtoo/Q4laRY7
	N68VuogS7iR2j3zPACmpGtSv+oHot9hR21zIzlouAKd5qiZxTS9zGBwIl9OcVF3h
	QDoXEYG6w4wDnXprW1+oWkTzkDR8iimoxqcaeKylC4jRlqFQdvLMFwEEM0i6DdTC
	k6uFx+mzmoiJuMzMtjwGqoKjSVq7BWeyIm44Pty/HB+b2KlQ2z4Q2uQiUkL1BwKS
	DH9nQsHYW69cgNgHPiB5XTBktbyhBdCVccb1GWfuVWpUoMw3tvDIYZgjU7j4+mht
	hCh/Og==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5abv0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:36:33 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b58410c467so2748931a91.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 04:36:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597393; x=1798202193; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=;
        b=eD2fXmgmNVGL7mUcGGYkn9xUMHZ/6A/qw3Sm9SaKTuA8WMEPC8uVkTYk6oaASp7xOg
         KtlHrAbkYD4xYjsCajASwAB97zNAqYMlKNT3k27bXbVFJ1MASRXYWG+jQRVR54XhukHa
         qNVy+qr5r42kdfzUqcjRL6WMDRC43PqfLub6Sst7GrdlIWHk0I2v752P2CqZeN670Vih
         Pf81NGoXHIWnFO5T7MsIBEWThTn7JgAJPsaYqtj3CJEdOTIqsfuLEdDCt2TBLXWgsaNG
         KkXfGx0BfuT2jWjcgpNAJEuwrisZDz7HXuUtyAU7vX8hJgazKgNBPdrZuwGrnbMz7oGC
         oSQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597393; x=1798202193;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=;
        b=zmIbUoXMgSNJDi67hHDIJMO7CDypRbMQc/r6F6cR1p1F1+kySKYFzixF6NqsJ92bzJ
         LHBykPxxxa6/92S/XHOw/h2AxPrwZeFMToLzyeHCgpP76So/PcVdtF2/HbAZRuUn7A77
         PgmbPaLfi7xzRDtNfd9xXFJ8jdgyf83UPE9xJzrzIqLFYxIa96EJtHsfd86E9VCgJGE0
         EXrtrw/4Ft7UhaWavz8bqmcyeGCo7p+x/V0diWjtPhvOSBAqlZ0pPqZptYdgqu0ioGj/
         9xTcR1u7wlPRfsDoMID89dxdCNovt4vieLDUWtjlsHp84OSVR1H3V2j/48+wJdBUaKZe
         yxpg==
X-Forwarded-Encrypted: i=1; AL+hErEZEb5kWCLpJruai8KdYjuUyPA5NpVP6NyEljf+7/cjbMh52JXYgTnpMxiV2jav2kzGTpF1xu3lZJur@vger.kernel.org
X-Gm-Message-State: AB4q+uHrjDq/5H9lGk73Go/f+wXneFYbgcvR0dn3vC0xvHn7phJvECv2
	haD794PlFxH6hAYINiZ2SCYEwJKuCV/zQN/82+Yu4Krecue/0AKAzurCuWYX3U8P8GWsKFV7XXV
	lwoHs7//abZJDWLK7e7JJ3PGvrcUu/O5kDj3VcahdTzGLzKVN/FZ9UTTcrumsoK+b
X-Gm-Gg: AZFdTZfHmKvzNZy5IvjaezezpYI46XmVbH6cuuKkfEQBh1MZeYqirtZnTdRkWSukDi2
	10xD5niWbqUVzHqsTVKcJkXJUFC7t0bZG4/AYbtIqU5GIOAc2yXOLkUejhDipH8XS5KjWgq5k84
	I4slXC+2LfwsQFUYDJ67cRXBPgPMjNjQ1pzFXEN48Ke5WDX16ZHwwZnX+SSAnXtd42He/801qtq
	HtiUn3kRAtCGSsleGFreud9l5Fph69TqPhWv7v9+nqQtWUqOWpVdOpEtk73DAfcuKWOOd3QwvXy
	5DOJdJTNWPnmv61bVDPOgSipkLkAI23EkGIDxW62YlALtGHcrJFVkJG7buWpE24UJsioTbbMkag
	5cifO7BQwyHeGTxZ27vx8mqhhl7jUC9e9IJQaYnA28puzf78fQFPiLoG+hMwc2oOD9B3bInfYig
	AzEXycN/8VBJA=
X-Received: by 2002:a17:90b:42:b0:3b9:5fc7:2af9 with SMTP id 98e67ed59e1d1-3b96f55b4a3mr4261745a91.7.1797597393195;
        Fri, 18 Dec 2026 04:36:33 -0800 (PST)
X-Received: by 2002:a17:90b:42:b0:3b9:5fc7:2af9 with SMTP id 98e67ed59e1d1-3b96f55b4a3mr4261710a91.7.1797597392705;
        Fri, 18 Dec 2026 04:36:32 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78dfsm21599067a91.5.2026.12.18.04.36.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:36:32 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:05:40 +0530
Subject: [PATCH v6 05/10] drm/msm/dpu: Add INTF_9 and INTF_10 interrupts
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
Message-Id: <20261218-nord-drv-dt-v6-5-ee40272a9c80@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797597341; l=2859;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=gtsGUoS6D+p7iTLeYP8bYkfdrmRXnzW6DorfdZshJHQ=;
 b=btT1J8j9imcxvg5b2PA7hW8FR9WlGAT+v67XVtret45i+P+vdaqJVts9vF/8CHBHiXWG9Cocp
 TPfFNgKB/soCY/syJSb/mc3X+hknFRh0ZIEn3+6+Hnjshey+TWlZBjF
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX/WO2+9gGYcNN
 EcnjA6J1HOBjPXrg6yDqiG6z6Q5gV10yrq97sDEFjK82KL+OebERZdt/XTD+zRs9xQKv3iWPxEQ
 qTmJxf0SeUiqJbD/oTazBBl0m2Mj9cpKf98L0am4qyjUmgi10mq4bQf2s9bBd29qHSQmbeuhof2
 LWvxBSPrtG5ae7VaghfRxusgus1rxyVyMotRCFH/5U9+2Vm9O26ibVxr3fw2Rdem/ql2FZQuO+t
 cTMMqcgi6+jffbj5kiIuxdsNBENFkWqjIy4i+dt/xEiarAuh+t45V3uQfPtBJT9hmcUuVqa2BGl
 K1xQkLJpHNrpM6RZnJqGTnuSgbguREVwCFGhit7YJ1lJoXsngAa4T9dL3hT26uEEqJPm1V1OCOJ
 bI4d+KJdhaLyHwf8XVj3tPzah6EV3u7QeJQ83S0dWXUGeykRp56kFM/1DP95rKOp6XCo9ELOmf/
 K00D1rWRqFR57Sck3lA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX4oC2v7EfHXvK
 PfEb9+7YCcRlbP0e5S4QBwbq7o/ErizUiaMGbql0knxC/VmnPqQWwF8s4iBJMyMxqD+MjBK4TkW
 xaaSl40Qv7Gv6fXLW0ktO6DYqCYuibs=
X-Proofpoint-ORIG-GUID: W76QgAhrhZqQ8AZMUrpVI3TLbsswsNcN
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b2528d1 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=QKV3EQzOLTW8gb8NrR8A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: W76QgAhrhZqQ8AZMUrpVI3TLbsswsNcN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180050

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

