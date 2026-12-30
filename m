Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611339;
	b=ilb+0nolqj+1V0kPpxiJBbrr0z+Rt5P7CLz/4rB6frctI0hyMLaqg7/e2IbQOCHgXMEp
	 zGUXxZ/xwygYQ2uc3uLJhtvVP3Gf7rF0sOQ3sUaxdyajAtVXXi/pmzAUa0jE/3sLyPDnw
	 lj94K9TTo+2mwwLgLZVhInuRNaHJPPKc1Ld98COUcO/2+AjPgq7wzs/DHsNm6iMGgoTA1
	 hZRUZfEmNNMKGx85r+xefbFSAvLvXKIFOgx+sFWKepJ51bSwwiZuztOeraAhuSqcgtHVP
	 vV8cqQvHbU/I+d7zp9qRTIU0kOSDOZTmjRJF1welvavxgn5B58H/NSs0yHl6oxDNUHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611339;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=leTYqn0X3lAUVVBl7YoUXsxzYQz0pQvGOJcrDkNMllM=;
	b=mvEjOipSzE+a0BgiiBl4ZGPuvtpukshm5VkIBdIDleD7PLQGlmVmz3hjoO1BcNgMfw94
	 BOzewzC2+bv6YEAAGHCP082T4zTXKxZRocsJUjKk1eVSZ5zHjOhMrRV0r1HfUtphjqCjO
	 vEfv9G/HWAu0Q9LyMVcYlFeFlopn/aV22SxyG7+K3BhTSYOC993LJfvTQ3zQtqARsb8eU
	 cFBZ27cvSAqFXuFtCTQlkQDStPFCO4fSOVCb59GNrWkkm+QpeB91yGQF+AEpj+r8j+GQs
	 Y8YHByieQA2NFYLd/72H4bqmXlNLxvtjS8o81LvHjnf6Ii6Sad+uEkunrqC9cTRywjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LzndK2x+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P7aKbuMx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1800C606A682
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1800C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LzndK2x+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P7aKbuMx
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbVUo1617884
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:15:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	leTYqn0X3lAUVVBl7YoUXsxzYQz0pQvGOJcrDkNMllM=; b=LzndK2x+PtnzTX1+
	bCIlBEgtpWH8IYc/Nyb35scOyF/U5MtlOs/aJnVH8YS2Ns/alu1TZxXS9BfvoPdz
	OQ/ukS6wnRR79mnmBfAeMegvVTfLjM4jpGUXeg47pBoDaHs8RYgHQdfXKpVRnAEv
	dSye6ZD2HYNOYOaNF9W3SVlvxzAv7NnLUiJRCwWPwIouxSJjFI0+CAfNSerzeyiO
	/Y8jbbaOpjRhvbWySyRMGSiU6IXPbalLjvHOtdFAahVsmPHvkvyjSpzoHPr1ahl+
	SvzZS9XNFwNpKykNCJXpOXdeORHMt1IEQ6YPC2y/I2DMHaypC7Lt0uxcYsxkEc9W
	PV2P3A==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jve9xafas-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:15:37 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bbb2d6174aso9192442a91.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 22:15:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611336; x=1799216136; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=leTYqn0X3lAUVVBl7YoUXsxzYQz0pQvGOJcrDkNMllM=;
        b=P7aKbuMx84hEUDICYK7D9ip/+GEA131+Ypdt/8gm7mslOQjoXj7YMPHVNi8UDscRBw
         TZS4LuTsAEKZl7rK39/CfLjkeIoeKZxTzXAnKgssfD3Fuj2wZUuoNA8nVBuTEqA1HuNE
         xT5dzTdMYif6xINWwApUi7go11B8es3OnmCBRsoYusXVPFF2bC+Ylfa2l2KH53SYpaFT
         Zpk3jvV7n0TjQjWbNORPaexHKuEGxXE9JvZliIrScqI8wZBuKV+o3wNXvvpE0UDfgCne
         9pMqeD+9adgKL9NxD6dQKmV4Jxh9SZCv4D70Q//dJk7fdPKvyfsHXS64mMV0g5dpu2tT
         u9Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611336; x=1799216136;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=leTYqn0X3lAUVVBl7YoUXsxzYQz0pQvGOJcrDkNMllM=;
        b=mY1/NUaDIF3LOf7oKNa/zanl7f2pKYBjh2YGG07GF651dQ26bjhSh0euHlccuGQV+k
         dLcE5VqvhHbwpB1JkmD6QMuJD4ZUOXu8BzadQ5Ngp24thcQBLu3vqKPFAMVhztADa8qL
         MOkTRXm1eZfmkRzsMMIQe6kdowhLziBugiG3bLgdCjLQLSwpdWFYIt6ySJ2JNCU9Xtuc
         DlNBD8xJWxR2SY8VUkvJcfOgIQGrdJVXnFwI+HmDo88H+UlQkEwsDpk/621zSThZEqlp
         oGe8IEFeS6vHGTa/ETt5w4qV46dtSjB4yjBsrgk45OJUp+cdlewgkII8wf8wWEXLByhw
         ohZA==
X-Forwarded-Encrypted: i=1; AL+hErGxRf2V5OPuBtknC1BGUwTQ5NpWeNZIV3nMBDN+clS0oRI0l6fFkfoZtw6ftio6ruVGIsc1BKwW5YfH@vger.kernel.org
X-Gm-Message-State: AB4q+uENb9YuPJjHwdyDRLxDSqROf4M/3DN/fkxRgHgLwWVYGs70/Bbw
	nsrQq36uT92BNvLuBZp0gGdjcv2xZDEbwRsWdFgcO8AVB/rO62rXnmWWY9s1hstxVanpKBQLEAy
	5uTz0ppiykHnQRDPKvC1Ag/EDwRuTvtk56+3WwhhSW8BSUmWiMsWQP2UmRdSGWoA/
X-Gm-Gg: AZFdTZfkoDRR4OvzF9l5ofZdRg6Dqzbt5QPkXdYVDX3hmslIhrlS55wWbXTMV1UkXzq
	xokD53IrEDK0XXKwXAycshnykchRZ6p3Pqq9pdqyARm3nxD3y77US4BAKFb6hBwXo5OVYx/jKUp
	dbpSy7bguO+v4a8Oy7SP7ug7OhIO+dDs/cCkmhphrooDJz8Rafe9WjuKRxiXhjXQtqozaT1j2uS
	q6PNOrPBimcdOawmh78BlpgLgKXRetCd9KEqkIoBIUHqb/Mcwn1IPf11eUBlpH7nBmxmYI+s/B6
	f6CXr28/StcwdrgkC6Bx8j9ol/IV+6VR2oOY0ySQjkSMAgozCdJ9BNf3uNTLPRACMiG2mw00jNV
	J8rNycjy0BV/OZK5sznIr9ORMUPFvVOa7mFvW3d7SvVRubjt2NGJIeu3mzw7ECJOLzlUtowj4dK
	2790IImAZR71Mduo9eLLk=
X-Received: by 2002:a17:90b:4acf:b0:3bb:f047:8ac0 with SMTP id 98e67ed59e1d1-3bbf0479f2dmr17154025a91.59.1798611336106;
        Tue, 29 Dec 2026 22:15:36 -0800 (PST)
X-Received: by 2002:a17:90b:4acf:b0:3bb:f047:8ac0 with SMTP id 98e67ed59e1d1-3bbf0479f2dmr17153971a91.59.1798611335615;
        Tue, 29 Dec 2026 22:15:35 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.15.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:15:35 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:49 +0530
Subject: [PATCH v5 15/25] drm/msm/dcp: Add DCP encoder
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-15-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=2725;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=cqxqXxDeu6/EytWV/zoYMaQ2AGKtrpSIKLC4sRCGmHc=;
 b=EoTzhNjsP0XqxLJrUGWDFRawNgzBC6r/BkEMu356vjj+sWDy2xyJy2CN3ag+T40xe30rtZE5g
 hYGSYFpDbRKAccKicmIsJSONMBsOmHOFsh3r0Mb/YOCTIHamzDsVeXy
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: nXpzwdCZaBiyXqKtIw51l42MR1dT7ITR
X-Proofpoint-ORIG-GUID: nXpzwdCZaBiyXqKtIw51l42MR1dT7ITR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX7Ys7manck3k7
 ckUdGI6ppi7xyu3r9Xqlc6sQaOoFC4bRRyGiN9/GpQChoH/q2i4LgiNXHDLm5klnTtQj3ewm4Ue
 dMNc+dH9xLpi4mHliyArB1eqf4rZlFE1ptkVu/1r11JPPDX69fT7OCEHh36QtPVetq9aQU2CvBf
 XmeitcyyJMTB7VAz+4zZJ8dCIhf8CZZBbAdYZSSrjOtd7wugCTHOP3iQSLnFz6H74fiWSkgwuTQ
 onkwsVR0mFcUMEKaob396aN1KiTF6nP2X0Kpp+OnidkgL3IxiEpJNmDacvhoracCOGTqipgcvgF
 YKWx+E2xiJRzgsEedTisxRHQEcGZlLYDLvXHTo/Qd+Dc8JW0jp3ODNK3tinpxJJOnI7w6bRFO7B
 oYDZwdGfYbLuPQMgVHX9s4c6JdlMiKaNdhA9MGWzU0Ug9qqynJ8GWSK7x0//x172s8QYLy8vJ8i
 EkLeudDd9ZGRwhnxVRw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX5kPkYlrmnLqf
 tubBrHp5LwMevNG8AgZIgkNFIrdSP99lM8TUDzrkLocXmAOk72Khs25nOfsyLXn1faXzR4fI8bK
 kQa5PDQlyMY8cmsRfQHnPWcKj3Cpy2g=
X-Authority-Analysis: v=2.4 cv=KYxHIgYD c=1 sm=1 tr=0 ts=6b34a189 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=qqiwZq75wgHyRPlt0ZYA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 clxscore=1015 impostorscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300024

Create the DRM encoder required to connect a DCP CRTC to its
firmware-backed output bridge. The encoder must fit the existing MSM
DRM object model while remaining independent of bridge discovery and
KMS registration.

Implement the DCP encoder wrapper, allocation, and DRM object
initialization.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/Makefile          |  1 +
 drivers/gpu/drm/msm/dcp/dcp_encoder.c | 29 +++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_encoder.h | 16 ++++++++++++++++
 3 files changed, 46 insertions(+)

diff --git a/drivers/gpu/drm/msm/Makefile b/drivers/gpu/drm/msm/Makefile
index 2c3fe86322e5..795f70f65b22 100644
--- a/drivers/gpu/drm/msm/Makefile
+++ b/drivers/gpu/drm/msm/Makefile
@@ -84,6 +84,7 @@ msm-display-$(CONFIG_DRM_MSM_DCP) += \
 	dcp/dcp_hfi_encoder.o \
 	dcp/dcp_hfi_kms.o \
 	dcp/dcp_hfi_plane.o \
+	dcp/dcp_encoder.o \
 	dcp/hfi/hfi_packer.o \
 	dcp/hfi/hfi_unpacker.o \
 	dcp/hfi/hfi_utils.o
diff --git a/drivers/gpu/drm/msm/dcp/dcp_encoder.c b/drivers/gpu/drm/msm/dcp/dcp_encoder.c
new file mode 100644
index 000000000000..e7a64c960bdc
--- /dev/null
+++ b/drivers/gpu/drm/msm/dcp/dcp_encoder.c
@@ -0,0 +1,29 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ *
+ * DCP encoder wrapper for the CRTC-to-bridge connection.
+ * Hardware programming and mode sequencing are handled by the bridge and HFI.
+ */
+
+#include <drm/drm_encoder.h>
+#include <drm/drm_managed.h>
+
+#include "dcp_encoder.h"
+
+struct drm_encoder *dcp_encoder_init(struct drm_device *dev, int enc_type)
+{
+	struct drm_encoder *encoder;
+	int ret;
+
+	encoder = drmm_kzalloc(dev, sizeof(*encoder), GFP_KERNEL);
+	if (!encoder)
+		return ERR_PTR(-ENOMEM);
+
+	ret = drmm_encoder_init(dev, encoder, NULL, enc_type, "encoder%d",
+				dev->mode_config.num_encoder);
+	if (ret)
+		return ERR_PTR(ret);
+
+	return encoder;
+}
diff --git a/drivers/gpu/drm/msm/dcp/dcp_encoder.h b/drivers/gpu/drm/msm/dcp/dcp_encoder.h
new file mode 100644
index 000000000000..de40c9bca4bb
--- /dev/null
+++ b/drivers/gpu/drm/msm/dcp/dcp_encoder.h
@@ -0,0 +1,16 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ *
+ * DCP encoder interface between the CRTC and bridge chain.
+ * Hardware programming is delegated to DCP firmware.
+ */
+
+#ifndef __DCP_ENCODER_H__
+#define __DCP_ENCODER_H__
+
+#include <drm/drm_encoder.h>
+
+struct drm_encoder *dcp_encoder_init(struct drm_device *dev, int enc_type);
+
+#endif /* __DCP_ENCODER_H__ */

-- 
2.43.0

