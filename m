Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611360;
	b=w0zBFY5vuvCan6+11TQEkLwMxy+JdsoHGdCWTx8v0ke0Q/RM3JD3GroBe1Cd2g+NlG4t
	 /9BOPrK0d1lnWWJgqTxW15aVJ+OdJXY/sG434CBNwI/kDqLwuNNwWXx/wIpup96pZT8jg
	 JTX9avjZpIGSXH0oypEgY4sIuuPd2Y5jvkgK5GUZDqfXgN7MFfIPnZuGYUd/Aa0hzrup8
	 EGkp4KNglNoPaXT9uhTWnpXNvjnvFWNCHWb6HimO/wxUvE1tp5PRHxzvk/8etMuY9JZ3A
	 qLsb+4LFVpIvSGiX7vCvv9jVdECMPkDYu8b3zWkE/tYEhozzKtMvFkdQRjZOvTmM95w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611360;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CC4ytSCxlpKnk58iSKc3hCOkWcQtHSDnPA7tluYG1ZQ=;
	b=q+MtIw9lw2t3o/GjjO1aB6I4gFO3BwGuYTIZjNpH+8fH6DmudPnRxmrIGvNL0/x90sB9
	 oiW41oa0Llqt8KH0vgeO30AicKV5tud5g2tLvzM5uEL23R2/X0QB1kako/n4f4Ja6jPQw
	 lya3IxEy09ZGyyymc8BJf8/rKiDkUjUGXF6vHvSxDr67T128XGyhmCbDGN/3aoIdvQmBf
	 iP3UndG3tqgNHMJCWlsRG7Z47m7fvjKA/ULtPNTJrdgBRlhbOCMpYBGaRrTa6TrhvBrtU
	 SJvjGSPAI85kQUtIzpxLuncUqYMLtsclqAxJ6xjH7w7G3Hro7M00f/3H5lPjeNChz5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gd2fpZ5U;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EGW8GvGL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEF41606A688
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:15:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEF41606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gd2fpZ5U;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EGW8GvGL
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbBaf3092252
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:15:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CC4ytSCxlpKnk58iSKc3hCOkWcQtHSDnPA7tluYG1ZQ=; b=gd2fpZ5UabO3FiRW
	5lj30K2FADLEog6lwD0S0VVYlmlLLM3FbgfMe8uEpyfOArtlrv7ehwS7/757zRcU
	mq/sb3/g+tvNgSTiz3dakO4ZsLsCCRv+X84wYFbmksBSD9OSiGFe1whW2pGKQrmo
	xNtdWuCu8HjsR2DUUtDhIZhukf4WHSLg9hOe1kRQhnkd7b7+JI3fufT+fA5tBCXk
	6wjT95zrIdce9he1Q86Qe2S8vcNihXPaGFPykFD/JMij2FT2jEiTUC7nczBDPFhB
	yO/zKodLMrwUXWk3x6HIxYqwCa/jo2TUZsB8vU45VNFDunghNuDjuUNKrNe65sgd
	cqjknQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvmawh94q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:15:58 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bc6bf3c93bso2536391a91.2
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 22:15:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611358; x=1799216158; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CC4ytSCxlpKnk58iSKc3hCOkWcQtHSDnPA7tluYG1ZQ=;
        b=EGW8GvGLhwONqhkxEh005aerNj9Gubu3C7OnHEzdLetnCYVffWDvPAvEcmQMLocL8T
         9Lo6eoMDGkMzDBNGFEpCIoOf3bZReOMhVZ+uA0BLP/mUFkO1eA6UR7Zu7uodv0aHEf+O
         sThCKQAwSn36SrTxc8ylV7sMSrmcaX3lPtht3Sz6CU3l3ow+saSvdS5kpKP5mYoAdJT0
         oSYhJUDCxmIVgbToB0cCuKzmE+u1znXFz/i2PKT7aeI3Kw74UvFfzrOc9QdeKd07Nia2
         dilAx5iBbXGNQlbCzbSpoNjK6pBYI5/XFJS1uvSZLNIxm0GKdSaX7DS7UbJeDpxcVxLs
         niVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611358; x=1799216158;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CC4ytSCxlpKnk58iSKc3hCOkWcQtHSDnPA7tluYG1ZQ=;
        b=Oo1LNAs06o7JVH/XsBqzU0vYPa9zeuRselF3lSMaOC14udKdOwVrafuJ7UntcquzrH
         7IIjLBvcsUpnwzZFgJQ1+PqWMsBwQtcSaOdNQzK/k7nQ7en5WRmh5cqRhWSvHI6rG/RZ
         e8GYYsf+Zr76KJ3nJ+Kw+0T6ORmg+XVKiR/84zO+EaQZtvtv5Ou6uACW3h8yTWZd+Tqb
         bX+DtyfS+B2QXNBk1Xmt7fBP+0RaNu0rJcc7jxpfIVyPR2soz5JnLF+S9/TZJ/t5uTrp
         SSIwy8YsfxRJDsTeaJ8aNzJmI6STWg1DjPQbCZIRDaWlv3mppHzUgmMahz1JrsgbZa8x
         m87A==
X-Forwarded-Encrypted: i=1; AL+hErFuyePYpAJWhsbmGRd73N7WDmS2/xRpnbslTIZo4d3DnoguybqpeMfJIHWimaziHllLMgkqTtGj1vS2@vger.kernel.org
X-Gm-Message-State: AB4q+uHXVAhJsjbAWwo3wMeUdsHEzt1smxusdvGe7yeFwiM34eR0vAi9
	5OegV1Fv/5iRgm21WJv2mtPlk0w5qKLHUenoljc73rhEVGWaYk86O4pxGqaDENtTZtalf7Rhy4v
	W3L/MVxd6er8Z6WYJFVwAvR84zTK93Iym56+DaO+YxE1S4/C85Z1JZ8F5SnCfb06d
X-Gm-Gg: AZFdTZdcjTLPL1ziGF9yY+6Y8RmdME4KLbdo7Jk7mnKgvwT/OWPCoLpxLLaSokLwveL
	mH6U71w6Dtu/Kzr1S928BH/A6Xb5IHh3rmFpnvfU1q3i6A6uT7Zss4jDpT7TE4YhdSu3wfY6fKm
	+1whM+H4tZGwgmAWnZN2k10BlPiZg+vsIC9qeKMhthA1ujJv0xIgc6D2IIn1G6ORpTL0qb6mkKl
	vmQhb075OcCB0LR5oV3ZPMrfsu7Q06Ol3tYscwfbQ2sM94or0izQlqnPOoZX1cxQzrO8uKSZzhV
	3wu0N9so84QhabyL8+txTIleXFoiL0M6czLETDdCeVcgcTpbmvpGay0jYpQ83E8KG3eblAHb91f
	IT3Hg7DtcL4eX7wuG+co6XVCOVxCFNw6bxy8HldS7M/8x7+1BArN02RGndpPNjU6bM9KwEe2DVT
	sCOtjfhk2qYzInnhqm7ek=
X-Received: by 2002:a17:90a:dfcd:b0:3bc:5867:9cd6 with SMTP id 98e67ed59e1d1-3bc5867ad81mr8971145a91.12.1798611357818;
        Tue, 29 Dec 2026 22:15:57 -0800 (PST)
X-Received: by 2002:a17:90a:dfcd:b0:3bc:5867:9cd6 with SMTP id 98e67ed59e1d1-3bc5867ad81mr8971112a91.12.1798611357296;
        Tue, 29 Dec 2026 22:15:57 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.15.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:15:57 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:51 +0530
Subject: [PATCH v5 17/25] drm/msm/dcp: Integrate the DSI bridge with KMS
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-17-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jean-Philippe Brucker <jpb@kernel.org>,
        Sumit Semwal <sumits@kernel.org>,
        =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        Saravana Kannan <saravanak@kernel.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        iommu@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=4300;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=9rfSOKEgU75rJDhlA3Hby3m+G6O8sbFLSyTjSFCaG8c=;
 b=oS59BeThn7GdJ4Vk6dum1YKINauwIifIqUyRrr5+zJdLloP4F48FYOONyaAuIvlFcV8qDbWbB
 lAHT+9DJ4maAifTPJKThnQI+k8wC+NeqCfkDllI9GbD0wcDs7TDqItJ
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: EQnfzs2Y6DyQo98fL5V8-LEj81Q3XvXv
X-Proofpoint-ORIG-GUID: EQnfzs2Y6DyQo98fL5V8-LEj81Q3XvXv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfXzodDzw80+XwE
 yEzkEWBbcZnsgKmvH7yMY5UreFwUaU5OYQMU+8v/Nlfm9mmfTSznerSmjY++X1FdAn8WKt76+N9
 5b6fDc/Br2tomhvNw2MIHWw8QuzyjZw=
X-Authority-Analysis: v=2.4 cv=I+/w19gg c=1 sm=1 tr=0 ts=6b34a19f cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=581yxh4kwjni02jZkRkA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX0Sd8MAFKkOiy
 hwrTJw41icgXiAwtb67Ud8xnGHVYeC5qjpQYdSoVrqrmCv69uSnpvcHzRPkF8fyX7tvJhY0SOCA
 YchtB8wIK6tNrAV1Zd4HMuQepKEbbt89Vf1lkBlNsCMRJzWLdxJ2E2DBa6dLbzhyjBr2Rk1Hf9g
 Z3OMK7HDljPuD1xroiDjgNU/rvtRJjnmhjLsZRF74/bvmLA5CzAYrHzDZg2PrzAZGr2d6mN7lKW
 +jQot4gjJM7/lriyIaTYqVvpIZ5gYZOD48PGZvGTMGrF5D2cVdgwAmxgMkEX9a/W1eM3hLM1t8n
 Xq/tp7N1PCbvQItanEWf9SpvlD1nemSYTRbJsx65BxBXDiDuIeWEKc4L7UQEu0+60RQrCVf841x
 ZKHKXeUFImchAweqNB8hR3j5c5wlq6yMUb6DLwuxW3ZmvYYbcoah1J0AGvhJTv8TGdoyI3C8k3/
 l49bfiu5mt0AAu5WA6w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 phishscore=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300024

Connect the DCP DSI host and panel bridge to the DCP KMS
pipeline. Without bridge integration, DRM cannot create display
sessions, attach connectors, or run the bridge enable and disable
sequence for atomic commits.

Set up and tear down the bridge and CRTC relationship, pass panel
configuration through KMS, and connect bridge-backed display operations
to the DCP HFI commands.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dcp/dcp_crtc.c    |  9 +++++++
 drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c | 44 +++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_dpu_kms.h |  2 ++
 drivers/gpu/drm/msm/dcp/dcp_plane.c   |  3 +++
 4 files changed, 58 insertions(+)

diff --git a/drivers/gpu/drm/msm/dcp/dcp_crtc.c b/drivers/gpu/drm/msm/dcp/dcp_crtc.c
index 527a73fb566a..8b1d92f6c2ad 100644
--- a/drivers/gpu/drm/msm/dcp/dcp_crtc.c
+++ b/drivers/gpu/drm/msm/dcp/dcp_crtc.c
@@ -153,6 +153,14 @@ static void dcp_crtc_atomic_begin(struct drm_crtc *crtc,
 		return;
 	}
 
+	if (drm_atomic_crtc_needs_modeset(crtc->state)) {
+		ret = dcp_dpu_kms_prepare_crtc_session(dcp_kms, crtc);
+		if (ret) {
+			cstate->hfi_error = ret;
+			return;
+		}
+	}
+
 	if (!dcp_crtc_get_session(crtc, &session_id)) {
 		cstate->hfi_error = -ENODEV;
 		return;
@@ -753,6 +761,7 @@ static void dcp_crtc_atomic_disable(struct drm_crtc *crtc,
 
 	drm_crtc_vblank_off(crtc);
 	dcp_crtc_clear_vblank_timestamp(to_dcp_crtc(crtc));
+	dcp_crtc_clear_session(crtc);
 }
 
 static const struct drm_crtc_funcs dcp_crtc_funcs = {
diff --git a/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c b/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c
index 44b1c2200aee..62b9142e34f1 100644
--- a/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c
+++ b/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c
@@ -7,6 +7,27 @@
 #include <drm/drm_crtc.h>
 
 #include "dcp_dpu_kms.h"
+#include "dcp_dsi_bridge.h"
+
+int dcp_dpu_kms_prepare_crtc_session(struct dcp_dpu_kms *dcp_kms,
+				     struct drm_crtc *crtc)
+{
+	u32 i;
+
+	for (i = 0; i < ARRAY_SIZE(dcp_kms->dsi_bridge); i++) {
+		struct dcp_dsi_bridge *bridge = dcp_kms->dsi_bridge[i];
+
+		if (!bridge)
+			continue;
+		if (dcp_dpu_kms_get_crtc(dcp_kms, bridge->fw_display_id) != crtc)
+			continue;
+
+		return dcp_dsi_bridge_prepare_session(bridge,
+						      &crtc->state->adjusted_mode);
+	}
+
+	return -ENODEV;
+}
 
 struct drm_crtc *dcp_dpu_kms_get_crtc(struct dcp_dpu_kms *dcp_kms,
 				      u32 display_id)
@@ -19,3 +40,26 @@ struct drm_crtc *dcp_dpu_kms_get_crtc(struct dcp_dpu_kms *dcp_kms,
 
 	return NULL;
 }
+
+bool dcp_dpu_kms_needs_dirtyfb(struct dcp_dpu_kms *dcp_kms,
+			       struct drm_crtc *crtc)
+{
+	u32 i;
+
+	for (i = 0; i < ARRAY_SIZE(dcp_kms->dsi_bridge); i++) {
+		struct dcp_dsi_bridge *bridge = dcp_kms->dsi_bridge[i];
+		bool needs_dirtyfb;
+
+		if (!bridge ||
+		    dcp_dpu_kms_get_crtc(dcp_kms, bridge->fw_display_id) != crtc)
+			continue;
+
+		mutex_lock(&bridge->dsi_lock);
+		needs_dirtyfb = bridge->dsi_device &&
+			!(bridge->dsi_device->mode_flags & MIPI_DSI_MODE_VIDEO);
+		mutex_unlock(&bridge->dsi_lock);
+		return needs_dirtyfb;
+	}
+
+	return false;
+}
diff --git a/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.h b/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.h
index 3ea641ad21c9..13e57cf0eebd 100644
--- a/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.h
+++ b/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.h
@@ -47,6 +47,8 @@ struct dcp_dpu_kms {
 #define to_dcp_dpu_kms(x) container_of(x, struct dcp_dpu_kms, base)
 struct drm_crtc *dcp_dpu_kms_get_crtc(struct dcp_dpu_kms *dcp_kms,
 				      u32 display_id);
+bool dcp_dpu_kms_needs_dirtyfb(struct dcp_dpu_kms *dcp_kms,
+			       struct drm_crtc *crtc);
 int dcp_dpu_kms_prepare_crtc_session(struct dcp_dpu_kms *dcp_kms,
 				     struct drm_crtc *crtc);
 
diff --git a/drivers/gpu/drm/msm/dcp/dcp_plane.c b/drivers/gpu/drm/msm/dcp/dcp_plane.c
index b9036209f66f..bf3a6719f019 100644
--- a/drivers/gpu/drm/msm/dcp/dcp_plane.c
+++ b/drivers/gpu/drm/msm/dcp/dcp_plane.c
@@ -835,6 +835,9 @@ static int dcp_plane_atomic_check(struct drm_plane *plane,
 		}
 	}
 
+	pstate->needs_dirtyfb = crtc_state->active &&
+		dcp_dpu_kms_needs_dirtyfb(dcp_kms, new_state->crtc);
+
 	return 0;
 }
 

-- 
2.43.0

