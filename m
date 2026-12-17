Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533241;
	b=c0pjC7pbFnl5mvr8CIGjYE9Ohovo64Hq+Q4bbWaZm5uM+9rfDtQpYWqYtDZx7VAGiubI
	 ggEbBvoe1md4OC7ZJPB+VDPckoI1rBwrIvslrAVaXY3NSbWPSYTWkk5nknXuedBJIrJbv
	 Eaqv7iG4rfUCLge6Fn5MwSkT0hhxnfLfHSuVfPlNbDsOU34prhywo4vTcKZYUHkiW4iM+
	 N3lDI18x+taJ6CL4MLfch7bxNduKB4lpt8eB1ZJFJMghAl87nWQKcIJ/HpnyG+mB3p12R
	 JiF7tNCZKGrC6jDX4qrrUj+OWLfkxIVHfD+4CL1SZTSCeIGeE6BMDkbY6aIZmEl0Twg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533241;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cTdx/tEGISgpTfjCxc8cQwx5NmUYAESKp+rcaXs5j5Y=;
	b=yNu0DdznZdVsUxIBIbN3sDabygsTwde1qpqlTcELgwMc/Q+K4I3Aqyd+8COSWQmQzNX7
	 YKWCvdhv/M7s1XmJe7ZWsrFkoY0y78sIdquyFe4UXAYydGJZd+Mfmmbsh9cmpp+FUkwgf
	 IQtQkgK7uHWw0SKYtGJnT6AZtLb0Pw0z5VnvHuF+0KK6wVOzpz3tTSNAj9WOKzD0Fbdgd
	 AxZP+X7Vt5CSO2DcU6p/d/Wt2oUh9MfcAaE3jAh9JR09mlMCDB2xkZyBqo45ZPoFuH652
	 et/46gLzOdf8Fj4H0+X7vnMCpVFt6zs1+wYRfn4F4g2ntbL4XXVgWjiFOLHaluWGnMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aHcXs5df;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UnKpvk2D;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB26C606A336
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 18:47:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB26C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aHcXs5df;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UnKpvk2D
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8dCT045728
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 18:47:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=cTdx/tEGISg
	pTfjCxc8cQwx5NmUYAESKp+rcaXs5j5Y=; b=aHcXs5dfLnvPr0RRVLKY9yhsNvU
	PYZ8HdQXguuHeJP/ri/7Bv1e9MfGhFbQyP7BXVASuNk61MubE1d9BwdiZMrm/QoQ
	t6lXGrP4uX3Zu95xt8jiayOk4xAFxRFK8urh8JM2PTnDDvnO5/sjTm+isfcDKFSS
	wpo/sbEcUl6lmQds/e/YuxUqZlpVKx3OjkgKfs64no+z2a2GkHye+qvV/l42heX8
	BVBFjfRnSWziI3teCiATSHY08l7gtcGT/42aeGyIA2SXtJDH9uDitsS0kcNCP7wE
	VUUw1doEMTsvh9lpEcohZ9lBvE0YdGC1rLUPqRGon0wqDmEo6aRRRWU0e/g==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgknam-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 18:47:19 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0329e57eeso10319865ad.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:47:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533239; x=1798138039; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cTdx/tEGISgpTfjCxc8cQwx5NmUYAESKp+rcaXs5j5Y=;
        b=UnKpvk2DS/rDgI3WEJbxDz2cuhADlql89VzB4RzSqESLOE8R/vyzH+agoYOjdWAyWa
         G5cyZZKtRnGO+wIckLn/fzSMTSSN653jO09F4xIvj6fcnIeXwRruiaAwZ6KCZ7tN40wv
         /a1Sh26ORbum22EJ/2ZQdzBSnb5B1MvOempwqk1iEq7LCA6OvGG2+HchiUfqFd1Mf5r/
         st4RIJwTb13Ey2oXMLk7BbGTDRVx6U7ZDfI91h3hFYkWSqYxE5cCqCunlN/VxZFJKM1K
         FXAyMv6tzghmnyj+L0cOJk9FvtMOV27k8ucuPQZEYrkJTbwAHoWy4VC9J2s5ly2G9W4T
         7YCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533239; x=1798138039;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cTdx/tEGISgpTfjCxc8cQwx5NmUYAESKp+rcaXs5j5Y=;
        b=Se9ip1Jfv/MsmG7YIk+W323gmOZ3Oga9R7xxIIGzbEjZXiL1IHIsqRd1IgEBSsUjsn
         fnpSNXux2JWaOrFFwdA608YKVUq9K/l5tpLE+zprDtz5Ah2Nz8rfHH19sD7p3tiJAZkH
         hsIaHHrxGDjqHR90qhmqIHaQOzeJz+C1k1AixKA2x99PQZeBPp7tlgCgqFD/XA6upXg0
         5X7DVBMWJgyx+YdFHJowTNXUc6CKdRx2dac7ljTlJykBBl+XjuP/Mm6Hg4hIeg8QMrzM
         lN2aIuM7XdgRqBch3R7/27IosfzWEru7Aovy4YN0MLm0t9RC724wccRhUjk1bz5F6QuX
         kyVw==
X-Forwarded-Encrypted: i=1; AL+hErHGWEt3rt1Tb3edpQ9TAcixb4fTi0BEwkDU5mAR72z6JUDEKoTCkyAt2pMkHyyhuubZBMeiwfF2Dc3k@vger.kernel.org
X-Gm-Message-State: AB4q+uHWfOk7LCJdzb82Gfbag4ER47kRAmRFstykxZu9kVfKoBsNJuh0
	6K3ytE4MOPq7Y/jkmQ824YtKghZlg1TrCYI8UX4Am+e9SM665Qv1VKRInzRGWWGqW1yXVDk1U4F
	8x1mNJ9ZGsx5riVTK6uVVtVIZ9iH/f6zMR5Yp2S0ydghe4zAc4YqK/UQwIT040UBo
X-Gm-Gg: AZFdTZcmHjrhDqfnK/G//XyCTEuulgAmxyhQ9l8YFfeN3efLro2WImjNz2Mu4P70BJY
	n+AO4ZyhLbmm5Srja6iTsPJQIlwn1FEHkMONhL9PmelalYXHsfwZlxdnqxQXwZitIS2bxKe9Uk3
	3mz+TS/tC55TxQWLD/FFa4cXmZ7mDIKh1dMjj2ym1gAIFUdc3fsF8BmXoyGaMVVBfyzWLP8ueQv
	ce5js5nB5+KYkxZLBuv4BDk4Bg16dJPcY1C0GLY+fcM0tWYoVSkTCMFwseHqyrqaU9ua0ztromR
	xr97btMD/2zSl0NjUk4Pnx1p+VvGSS3HkKxpRtPAxXKrKfHjd2EUyshb6FUVNHJFmZ1n9mF0NhS
	N312nieqNcNSOidSvH+5XzpT4JBEMb4CrZuRd47o4zFpvTwwylNm8fSMjKbXqa7CYjC/M0YSJ3C
	4ONFItmNsTT8hr
X-Received: by 2002:a17:903:4405:b0:2f5:5142:bb5a with SMTP id d9443c01a7336-2f55142bc82mr22216195ad.52.1797533238459;
        Thu, 17 Dec 2026 10:47:18 -0800 (PST)
X-Received: by 2002:a17:903:4405:b0:2f5:5142:bb5a with SMTP id d9443c01a7336-2f55142bc82mr22215975ad.52.1797533237912;
        Thu, 17 Dec 2026 10:47:17 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.47.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:47:17 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 02/36] media: qcom: av1e: Add the AV1E platform driver
Date: Fri, 18 Dec 2026 00:15:50 +0530
Message-ID: <20261217184700.2460913-3-dipayaan.roy@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: GqoPk9A6qnZNGyYJh3dyyNTGsVyh0o4f
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX/FeD52dZ9P1V
 JdS6baxVQmGX8ZVc5IOhDC72Ozakk/B4GAuKjQuZPqn8TH7CAnkFoa1leDTMMCsbe/Vpxs9Cdah
 mkoCrlBI8VFJyLJERpUdRyYvIAB0CXyAXJ8UPNmwmjY2sip6cYkJ8zCQQS7rHJArXv6ETWIAwAn
 zDBMzMbxiUKP4SeYluwT9gftB7UdqTklbNHEWXOTX7+vH8J+XP5PypDf7PmO81KHHchkOS51713
 uLX7LFxSWToq23P21DteaEQpRAsSCpDVY+KKbjjp8xt2Yyudj+Vt8H//eF/9mIU8Hr8ByNaEUU9
 PCEQfnYppDAi4rkaaD/0puR48MLhaZTrH1ZfPVO4t7NAoQAMcHXNGp3Sj70BKNZo884GBa6fq4O
 GY9avq2mi3Y4bEH3j/dUm13Z0OKArfLzznOzUkUpF/NEGT80uMOTqM2UXTDgpKYWMR9ET6vrtLT
 uXAXO7XnEhHeIyfXsQg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfXzSRHonfk8ntH
 R6ZCCW10Oypqwjww3eEgI9p6dAlTiaaNMp1SsF9Cq/qOgEfJOJKkn5PXi/bhaAuiKyiBgCNh9xm
 u86H4Fv0d4pXSfHLmfnoqedjADyjskg=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b242e37 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=ALZ3QL705983GaaRn2IA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: GqoPk9A6qnZNGyYJh3dyyNTGsVyh0o4f
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170074

AV1E is the AV1 encode accelerator of Qualcomm Glymur: a Chips&Media
Wave6 VPU in a Qualcomm wrapper, with its own clock controller, GDSC and
firmware. The firmware is loaded and authenticated by the secure world
and is driven over a host interface (HFI) of its own.

This is the first patch of the driver. It adds the Kconfig symbol and a
platform driver for qcom,glymur-av1e that maps the three register
regions of the binding: "top-noc" (wrapper, top level and NoC
registers), "ubwc-rd" (UBWC read client) and "ps" (Wave6 core). All
register offsets used later are relative to the wrapper.

The remaining resources, the V4L2 device, the firmware and the encoder
follow in the next patches.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/Kconfig           |  1 +
 drivers/media/platform/qcom/Makefile          |  1 +
 drivers/media/platform/qcom/av1e/Kconfig      | 13 ++++
 drivers/media/platform/qcom/av1e/Makefile     |  4 ++
 drivers/media/platform/qcom/av1e/av1e_core.h  | 26 +++++++
 drivers/media/platform/qcom/av1e/av1e_probe.c | 69 +++++++++++++++++++
 6 files changed, 114 insertions(+)
 create mode 100644 drivers/media/platform/qcom/av1e/Kconfig
 create mode 100644 drivers/media/platform/qcom/av1e/Makefile
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_core.h
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_probe.c

diff --git a/drivers/media/platform/qcom/Kconfig b/drivers/media/platform/qcom/Kconfig
index 4f4d3a68e6e5..c834aa12e226 100644
--- a/drivers/media/platform/qcom/Kconfig
+++ b/drivers/media/platform/qcom/Kconfig
@@ -2,6 +2,7 @@
 
 comment "Qualcomm media platform drivers"
 
+source "drivers/media/platform/qcom/av1e/Kconfig"
 source "drivers/media/platform/qcom/camss/Kconfig"
 source "drivers/media/platform/qcom/iris/Kconfig"
 source "drivers/media/platform/qcom/venus/Kconfig"
diff --git a/drivers/media/platform/qcom/Makefile b/drivers/media/platform/qcom/Makefile
index ea2221a202c0..f5835ae5cf26 100644
--- a/drivers/media/platform/qcom/Makefile
+++ b/drivers/media/platform/qcom/Makefile
@@ -1,4 +1,5 @@
 # SPDX-License-Identifier: GPL-2.0-only
+obj-y += av1e/
 obj-y += camss/
 obj-y += iris/
 obj-y += venus/
diff --git a/drivers/media/platform/qcom/av1e/Kconfig b/drivers/media/platform/qcom/av1e/Kconfig
new file mode 100644
index 000000000000..2ae23ba452bc
--- /dev/null
+++ b/drivers/media/platform/qcom/av1e/Kconfig
@@ -0,0 +1,13 @@
+# SPDX-License-Identifier: GPL-2.0-only
+config VIDEO_QCOM_AV1E
+	tristate "Qualcomm AV1E V4L2 encoder driver"
+	depends on VIDEO_DEV
+	depends on ARCH_QCOM || COMPILE_TEST
+	help
+	  This is a V4L2 stateful memory-to-memory driver for the Qualcomm
+	  AV1E hardware AV1 video encoder found on Glymur SoCs. The driver
+	  translates V4L2 requests into the HFI protocol of the encoder
+	  firmware.
+
+	  To compile this driver as a module, choose M here: the module
+	  will be called qcom-av1e.
diff --git a/drivers/media/platform/qcom/av1e/Makefile b/drivers/media/platform/qcom/av1e/Makefile
new file mode 100644
index 000000000000..bc25d6a705c2
--- /dev/null
+++ b/drivers/media/platform/qcom/av1e/Makefile
@@ -0,0 +1,4 @@
+# SPDX-License-Identifier: GPL-2.0-only
+qcom-av1e-y += av1e_probe.o
+
+obj-$(CONFIG_VIDEO_QCOM_AV1E) += qcom-av1e.o
diff --git a/drivers/media/platform/qcom/av1e/av1e_core.h b/drivers/media/platform/qcom/av1e/av1e_core.h
new file mode 100644
index 000000000000..a19088a09a2f
--- /dev/null
+++ b/drivers/media/platform/qcom/av1e/av1e_core.h
@@ -0,0 +1,26 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __AV1E_CORE_H__
+#define __AV1E_CORE_H__
+
+struct device;
+
+/*
+ * struct av1e_core - AV1E core
+ *
+ * @reg_base: wrapper TOP + NOC registers (DT "top-noc", wrapper offset 0)
+ * @ubwc_base: UBWC_RD block (DT "ubwc-rd", wrapper offset 0x40000)
+ * @ps_base: Wave6 PS block (DT "ps", wrapper offset 0x100000). The register
+ *	offsets are all relative to the wrapper.
+ */
+struct av1e_core {
+	struct device *dev;
+	void __iomem *reg_base;
+	void __iomem *ubwc_base;
+	void __iomem *ps_base;
+};
+
+#endif
diff --git a/drivers/media/platform/qcom/av1e/av1e_probe.c b/drivers/media/platform/qcom/av1e/av1e_probe.c
new file mode 100644
index 000000000000..b1cf075431fe
--- /dev/null
+++ b/drivers/media/platform/qcom/av1e/av1e_probe.c
@@ -0,0 +1,69 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+
+#include "av1e_core.h"
+
+/*
+ * Glymur DT splits the wrapper around the AV1ECC block at 0x20000:
+ * "top-noc", "ubwc-rd" and "ps".
+ */
+static int av1e_map_registers(struct platform_device *pdev, struct av1e_core *core)
+{
+	core->reg_base = devm_platform_ioremap_resource_byname(pdev, "top-noc");
+	if (IS_ERR(core->reg_base))
+		return PTR_ERR(core->reg_base);
+
+	core->ubwc_base = devm_platform_ioremap_resource_byname(pdev, "ubwc-rd");
+	if (IS_ERR(core->ubwc_base))
+		return PTR_ERR(core->ubwc_base);
+
+	core->ps_base = devm_platform_ioremap_resource_byname(pdev, "ps");
+
+	return PTR_ERR_OR_ZERO(core->ps_base);
+}
+
+static int av1e_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct av1e_core *core;
+	int ret;
+
+	core = devm_kzalloc(dev, sizeof(*core), GFP_KERNEL);
+	if (!core)
+		return -ENOMEM;
+	core->dev = dev;
+
+	ret = av1e_map_registers(pdev, core);
+	if (ret)
+		return ret;
+
+	platform_set_drvdata(pdev, core);
+
+	return 0;
+}
+
+static const struct of_device_id av1e_dt_match[] = {
+	{
+		.compatible = "qcom,glymur-av1e",
+	},
+	{ },
+};
+MODULE_DEVICE_TABLE(of, av1e_dt_match);
+
+static struct platform_driver qcom_av1e_driver = {
+	.probe = av1e_probe,
+	.driver = {
+		.name = "qcom-av1e",
+		.of_match_table = av1e_dt_match,
+	},
+};
+
+module_platform_driver(qcom_av1e_driver);
+MODULE_DESCRIPTION("Qualcomm AV1 encoder driver");
+MODULE_LICENSE("GPL");
-- 
2.43.0

