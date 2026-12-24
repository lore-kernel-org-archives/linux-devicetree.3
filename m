Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092007;
	b=XX8+scjPk7O5dcdJ/aSpen05dJkRuK+QHzbGMvqXnEfLF2H6SHEkLleyZOoo13/P6pYB
	 ogHJWhZnq1cT2o/B+Joij8cpdSv1cbWdPiL4816j2IvlxyBjhIHH2bdbkwpO5G+dPDKYr
	 2U7bLyJGIBHrHi6bWlKJl5W1pYlOujArqI3gIfQ6Mb24LN6BQ8XfHt3FvoPUTF5jOKXuW
	 SmtkIV0JpoLES6oXODUYmQ32NFS2DmmB/HiIieruqJKVsb7r9O5J/yC2RCN+hAUJcgYYp
	 JbkMLrs6thkjXszYioPm9g7U3+NwZieM4noWjSu5y4hfjuRiUEZKeo1W9p0uYr6qZWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092007;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=leTYqn0X3lAUVVBl7YoUXsxzYQz0pQvGOJcrDkNMllM=;
	b=Rbc4wUQctAF9BZMag9QsKErK5oxQVOAc3ByECU54mtwIkrCbTv8J7tUOo7lVnwOj9KBb
	 znZtbCl5LHi0BovHvjP85mWgURSH6H0I0M5VHtqYM6b/9OsYMhjCkgOol2PnB1uu0OjX0
	 38R5Tqpcz4KP5N4TLgq5WbUYSqh1eJfYQ9gwgXOBt0T6BzokZaq45naXgs018Zwi03gT4
	 4+LugodkSMNpfM2Y1psqoywiyFLX8xPsT9T7vqn13r1lLTeGuxuvjTtf1Fk2aQ809ywNF
	 wfCmM8ZDDsQPpFz83/Ln/rEy2NDdmcQSk3PuliEsvGgCwq8w1356cRoHRkS4Bd4PvbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bW18KE1c;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="fvytT7/8";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A5BE606A337
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 06:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A5BE606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bW18KE1c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fvytT7/8
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5Sfo82279046
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 06:00:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	leTYqn0X3lAUVVBl7YoUXsxzYQz0pQvGOJcrDkNMllM=; b=bW18KE1c1ILUIPU4
	k0+oHoIHmxJZInh9X3JNmqVqhC2twDVaHdmWw3jr7qXAIdR4yFyPZChLJ4tKv26e
	ACPlK6VIDkOsaijAqV2Eb5fraArsFaZT8lXy4XWaaVcg2NBQQFnO/BKE1jUvz6NA
	XJozFNf5BhFLAzha8Qjea0ovSjEdDWKf5zcR1Up6zGqn7r51/N34n6keHsQR410H
	JDzRbHl4vE2GcnJbGtL2gRK18RpNN+bAtYq8R8odcG2ezU2fmVuSYjPNrGcrBTz1
	TNLrXh+bcA8tEuyGew1u5K+viFA6+ZEgSCauKp91+eqpkrVc3pxsL4P31U9A4pbM
	UKuqjA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw716xk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 06:00:05 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8f250cd2241so1479820b3a.1
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 22:00:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798092004; x=1798696804; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=leTYqn0X3lAUVVBl7YoUXsxzYQz0pQvGOJcrDkNMllM=;
        b=fvytT7/86B150F4NeSoDADIpEBaAi38H+D+dILWTo+BwicZJcP6E0FVeVfAhN5rrSD
         py+A/Vy6S8mMvbfZfYsuVsJdnzvJSP5Lsi2NysljvgV8baSGJLyKhKtLL4UBL7VNlGo1
         BafFsN0/jUWeGI7xFkx4ori4zZrHO9m7gHmAFNAotB6VG78Iwy5rVQ39UENlVVZxJRDl
         9ZFZtNnPup+LHTcucU2WZFoRz5UD0BQ2QObSdViXULBA6ctLUIMhUCG7LJVOLuS3KzSY
         RToxxMhkRfpGYpIPXlaChpYcp7qD4nMTULiUmdDiuYLx2N+TkzO5jb5RMd2T2zRHzsnj
         NTMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798092004; x=1798696804;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=leTYqn0X3lAUVVBl7YoUXsxzYQz0pQvGOJcrDkNMllM=;
        b=Eyng348gNIWh19+AjTIBnuvvpKO+Ro8gjYlfns7Lpr72UCywc5b7IuCc2ChQlxAzLP
         TgPrPfm60NGY2Ol5i6VF0ZKVpVYkj8nBclIobEAhNzM9rCiNPmJ4Y2MFELzWC2FRz4C/
         0jNjzHSJNvWMD84WkIc/GZgebLgyNCHjxUgDWUkFKjvI13MdegJktszu9HDP7Yqawd+D
         b+aO3IWYbKRiJZoiKGbGiubv16my1gjIglCjqdiSvEc1tASRaUolHQ8OieQun7UAStNu
         RRCAOwgk8/ytwpFJFmGVwKPzuYjVbS5TfvxzBr+C+bzLt3iBQeGjZLt+J8tM7RkMuz23
         J+jQ==
X-Forwarded-Encrypted: i=1; AL+hErGkoBnGJQNbQCf/967b1nLYG8HALqbnGgHflWVj36/s9j0zwLA3FwRnCQ4/L4K0LToyt+aBG8G5/rg8@vger.kernel.org
X-Gm-Message-State: AB4q+uGybIAJiQ5Cq0Gj67bUoFDmuq/TsQYiXhWInkgVYNGytMPOiXJ+
	wQfi6vHDsz1e5wY6wK2OgROZSj3pT0H9+kpXMmBrOlP5sN59ztB1H8lw2zpEgUm+XRMsEZerXkY
	kAhCtjL2AbUWQGUTqlcw4gxEKH2jEJrYTRK1VVL8uIscz1h+0IQI3b/u9TlM+4aHD
X-Gm-Gg: AZFdTZeZZ+UhicJHn3ZeAeTZpLNqsJmIf57/YpX83dEZ3F5r/BHq13wKLbliYUOWYpB
	xkeKQVXobhk4xrCapNXtCKXvgWKrZvagC1JpnIqsJ/JXk0faelXsPkjfIkpLOicqSE+1ZFXewEY
	+ewN/RnzcwC43aLSiS8u+R22/JeQyGTYlvER6UyW7sgG7NjdDdjpKPMgnS4GC1NmtTZyOjgqQaQ
	kD9+As0QW8+Bxc9lZPbiB4YV+3MJGZum4cpQ+GPJ9nK3sV7n7J9qR3i2WnnmlJiL5m2pSbyhD5g
	Himpqa9zHiCjWyhXrN2AzUtrl/A4hjtfzMHeiUflqopYUNO94F/RxZyVDVTtdpBN49QZWtl9DXR
	5g2pfgHTQ5II4YDK57jLjlChclCPTKlh/oxM0FyHx6EjkQBK976PwcZ0pJkxblimn69PnkAo3//
	dgywKPg5wT3bFfNgmpJ9k=
X-Received: by 2002:a05:6a00:4c12:b0:8dd:856:c8a5 with SMTP id d2e1a72fcca58-8f274dadf1emr5919734b3a.47.1798092004404;
        Wed, 23 Dec 2026 22:00:04 -0800 (PST)
X-Received: by 2002:a05:6a00:4c12:b0:8dd:856:c8a5 with SMTP id d2e1a72fcca58-8f274dadf1emr5919707b3a.47.1798092003969;
        Wed, 23 Dec 2026 22:00:03 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.21.59.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:00:03 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:15 +0530
Subject: [PATCH v4 15/25] drm/msm/dcp: Add DCP encoder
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
Message-Id: <20261224-jshekhar-dcp-v4-v4-15-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=2725;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=cqxqXxDeu6/EytWV/zoYMaQ2AGKtrpSIKLC4sRCGmHc=;
 b=KCESAFknFjb+sBN7akqDoxsPzSQ2d+AhdMeH79qh0AQcKXGqS7y60WE4PO5nasjXWvAFFb5O5
 lw3aSbXnbEADFpxLgR4+6d0gUeHMI2XCcsmrDNKkL+i2jd7LkWHxa29
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: QmDO9Ekerd8RVzhZ1_lBoZTzxN5zRawY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX9pZMKnt8We8j
 pDDnOQUiKacvna3mzxRIrLWld4GEjiHJS8kBQs4GKmdtfnU0uurMrlKFDPcMftFoPEx/6mQbeBS
 y1E8/tU2MHhgoKDjFsAHJmc3RuCN9NPqUm2Ny7JqnMfPlpJO0ZDPlhlHMLaY3zoRCqMldzd2FOU
 FodGkAaK0tS4nJbmzeITIrRz4663EYHvBGENuQ5+CGiEr4T01HLPgVTnq/JaJ9s3nI+kkOzFgB2
 zZ2Y3hdgamg0iQnOP7ir9Qh3RWXhMieodOCvcojTXBC2WkFAG9MVPlKvrskhhTPcKQwC6BkhbBj
 H4vfrmYyRSGcc5dNsWQ2SK8Qy2L+xVI+QqFOeDW+DZ7psHrwDBlmYGdk3M5L7OBwY9zgKEj7o0J
 xq1P3vgTpgAtYkOWajtacFVuXfGpY/ZPJ7F+VoQr47i9M80/0OQprkKDrORyTiqq0GahHDGl89O
 qLrzyPGhFxatLuhAqpQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX131zfOL5X/0D
 4becMhfqIxyQVh6YaChJV+ooPjb2/NLUiDPUOa/TRWgzw1gMS+rb3u+7W26Ap/lg42eFQsbOP4e
 FBZkO/i5pdjbuCJUdiQfnvpik0GxFTE=
X-Proofpoint-ORIG-GUID: QmDO9Ekerd8RVzhZ1_lBoZTzxN5zRawY
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2cb4e5 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=qqiwZq75wgHyRPlt0ZYA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240023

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

