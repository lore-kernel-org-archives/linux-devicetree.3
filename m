Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986485;
	b=prrbRN4tld314ZkXUIepVn7auJyK/NlHANnGHbKViLpCjJnv9wPfjPif0qUWE/3jCTn5
	 8R0TI0cZBIQJ1Q9MFN1N9R8ZPbig5ZcdXOMUUEmijVpf9lgulgxxrUVGh3Oor2I1VDMEz
	 6rNyMFgz2ABGbYp0EIt76JaYvPG5vicNeYCMXo+gDA+oMf9ffKA4pjaQCXBN+zZgDmTGE
	 yZOuHkNtBTs1TBffXPwrcIb48tK5yTMC0mhqANlOVTXogmve/MUDVXvBa38AZpCjzjttR
	 5BJKiUhGHDMyUdXweG7BoYQx7ss+uUPpYV3dbibfOaUs1U1xGAM17KHMy8C7CNwO7sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986485;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=;
	b=UQ5gTBN5tZdOquFq+A7m8YJ//q8ysQ5Ha1QgnZTsbVglc11jdifAtwE9773jc5u7F0OO
	 x03uoxbLKcsVuqCPWgqZQATo/ej14iVx7qLl55hjKA2iU0ckz37Op5JUzY2Zggr50DAdE
	 f3hoVo3sa9F0aR9WSAmj1fx+idYbTK3uBRij+LJ9E/dikh6UAL1OtxfTGGIHBkJgolv1c
	 6wL41GtVgDanTMyMTJuOyBCfwIcoD9k1HBqeiC/fvE+I1BgVOrSjyGhob94xTZUuxu2AG
	 vec67OTG89nxjNm+w4pB0oFJXhmsZiZ9uatipLK3i3reyNi12wNHOwGq9FwkTEcvWsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ljV7gIyF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aMub8WYt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D5F6606A68A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:54:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D5F6606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ljV7gIyF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aMub8WYt
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pH5U1474265
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:54:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=; b=ljV7gIyFh7go2JqT
	fOYsXWt2bsoLKO+n4cYYbA1Y/s4Nr86MbILAWXO3l3njaPrQnKHmfbiAB71VQ8eM
	dP2ul9Zn6KGVNKZN6NGLu4Bo1TRh+lko3EcOfZh1dNgs6Qmhwq5Dy0KM2jpm9Tpc
	4DoTwKwXnU1sKmKakQ+kYpE2LX8cKWAuOnbZkwP2aPJX9hpQSESDRJN23uBeJLRz
	hHC1vOU8iabDV9L2baddHtF5dI0G49g79oIKUvy6L+KGC+STu3k0UAofjMLH6DIa
	Lya/qOxnzDEjvIi8xJbqY/S2JD5qQ+pjm9nzZyz7NdsNeZrdopRqt0SE+1aRhdPi
	jXTHFA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf0xy0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:54:44 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e2f375c5ecso701088b3a.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 02:54:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986484; x=1797591284; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=;
        b=aMub8WYtUH7Mgj/Pmhxu10iHyoYzFp7XsQqSHvQNvCUp4RYR5TcdH9lqrwnMJq6gri
         2jHmL+I6UBwAp/50j06aXsJq+mlweYCmsQQpycbrFx+nF8aCNm2l9CVXpNo6Zm/oN62k
         pQyDm1R9YZyHjk1v4fUQlH9V2xZMYZI2LetCjJasU1cD9PsP7OgaqyouotU2U13ohege
         23E79cWp4AcFNbqJ8joH6qTY7g1AbX15l0UZ5zkuMbJqXH6E9OLtNu/JC33ZV6dpJcuI
         xGgxARDU4RRVIDaIX2OThgn+oMVOhm9wT/+T64XjMu2HnHIhV4z91SrqdeifV4MciVYq
         7jaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986484; x=1797591284;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=;
        b=t6bjcKbWAbt2gkbwB7BcN4qsS3kse9nnzL6tlWJS2f0KwuqyW+HxUWCqmrsNUARvkD
         Z2ost6nnm5dCVWD10YtzHHt/WkDpdE9to+n2XOSyA522Gz+FFVlROjkFb1M8qzY4gQC0
         Nsj8ZWQ5ZzbaRc650xcLB/32qutry3hstK9ol45mR0JNWWXHlHewidoe6aOXUXgqlrmd
         H4vN+ed5a1VcoPMBs+njsVtLKMXamYu9/7wlif1+4fwX2a3eensK5FIARj1Icsfnp1c7
         qqFxI0uRCmMfyH/iPHtijoFyFBI60fJY7uz5+aw3lPlXXAhVvQMqgD0R/YUFo+obUYb2
         kQzw==
X-Forwarded-Encrypted: i=1; AL+hErFuhPZIEEUJ7xq0SAkAINBCZO52M0cKrJ6VZ2+z3op8dSNVwCwA8ELf6OMwT774yKl3+e3n18FvEFbR@vger.kernel.org
X-Gm-Message-State: AB4q+uFoLOiw5UKOdoBb8BK9FBgNvW9VTZ4dKWVZqHiRN3FOO4aTQlsu
	7y434mJV1c3GLJH+9oaJY0lVKjjstXBI1VON0Z6btCNpopcPFSzrsYYPtJ3cTv/ySQCk06C0Sie
	QEZ2tbFYw/ZoVzxl01MCV5aog2xy7ISPI6P1BNeowW9IDHxfez6RDwZbOLN+QhMig
X-Gm-Gg: AZFdTZfpGnxKXGfRRFFMJwNgkh4oXuRfF82T0TEFqTdNOKOU0nGlvFQQbpqxXW3aZRf
	q8nw8TWzgQ5wmgxtGujRgBWtXQZyjuN8emXrbA04c5YZICXOxOtQHKFDaFlkXr5WNFRjGK91EDr
	bSy5+p1IqN9E+ASvkFei8a3HOdOWo6hkajb9BQ9+v///HRQd/R6rlVQPZBxniiJX6vdZ9Vi1s1k
	bkVLElEUo3/Sknf002mUJftzfHhPNOmaBJYkD1C73EV3VweDV/iMm1A1kn0y0cqkca6OOcuOvG1
	uMhOwUvpUT3yPJ4Ne6gTAQB/998y43uLLotkXWxuTG8zySkz8vcHl8JjqUyec4s7Tj/saqV68mV
	sU5sHdVYuX28S2Ho+v9swXOdNC0UuDPV+YvYKbQD2lAQwXxfOrLxzoshbZHaa0MpR+Q0+mkjard
	0=
X-Received: by 2002:a17:90b:2681:b0:3b4:402:b3fa with SMTP id 98e67ed59e1d1-3b8ba810f43mr1849068a91.18.1796986483959;
        Fri, 11 Dec 2026 02:54:43 -0800 (PST)
X-Received: by 2002:a17:90b:2681:b0:3b4:402:b3fa with SMTP id 98e67ed59e1d1-3b8ba810f43mr1849028a91.18.1796986483493;
        Fri, 11 Dec 2026 02:54:43 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d8c3csm3079962a91.10.2026.12.11.02.54.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:54:43 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:23:49 +0530
Subject: [PATCH v5 05/10] drm/msm/dpu: Add INTF_9 and INTF_10 interrupts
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
Message-Id: <20261211-nord-drv-dt-v5-5-e33a86730caa@oss.qualcomm.com>
References: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
In-Reply-To: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986433; l=2859;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=gtsGUoS6D+p7iTLeYP8bYkfdrmRXnzW6DorfdZshJHQ=;
 b=j3qpfY8NvCPMnu+C9c5hUrzZ7lcEKbWprRYaImHlsPePTdwp9veSsBlndFPq1EyT4sp/XfPon
 sv92h5SFb7iBNDMixWAcxY+F0BHMOeAluIGMrUlmZ7WcrfgQmBuuhlC
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX6uVAeq2DH3P2
 j1ECyjnUwy77QPr7/2AoowFk1kGOCziIKy815wNbDo+vSA1rJGA0KFDfR9LqW9wzosfuTaR62AI
 2Q0/lb4YWNsGre8z3WZoST+X+PIF3yk=
X-Proofpoint-ORIG-GUID: WKQpy-NdXlhdLYmzeVeukfKbrc88nJsT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX9aRkllWd2cM8
 i47JwC2cLIQeir0TQ2Q14O90499I4UK9DKKfm1H+XNFoKoqzNB1w2tqVTEDRTZQXEoq60YZ/5az
 Bc66cDr/heAK5V8JcZyZ1IBdFwFy6rmw5EN9zZsPfHpri3wrIoiCBfYBvPuI1fOrv+lN6/xtgcO
 tLjCc8wxGWkBcuZgfhv6E520Lm5gLaaWXgN6wvJ9F6BeCuxV0zF8noNz2rIlnu0qV9T4PM0w9aM
 0kTf+2dFV/I1w/ILauDMNOvmDstnPR8ZwHZKsBH3yCv8n/AySfU7FTpAKw7gLFjPiAqbtz5Mj9G
 aQw/SBdgHM5qRmafRu4sHEVh19tpAcxJUedbTAHDMp75rLnkm7Bq7DBY23ki3zgksG8yX9Mwp4N
 27lnPNa9Rq9lM6fdqGhcUX4dTMp1qPw8KTC5vYt6QY0nTMCqNnOil/WBb1mP3EeVglD4UJSvNJe
 Yk/5vQVUKLfpA/mAVaQ==
X-Proofpoint-GUID: WKQpy-NdXlhdLYmzeVeukfKbrc88nJsT
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1bd674 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=QKV3EQzOLTW8gb8NrR8A:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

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

