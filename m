Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370837;
	b=qRgT9LqMFvcY0Qk6lF696dYL/UyE+FIHSVu49PVVpWc5EsImhb8uvwzX9LRoZFYmi8fb
	 t+NPL+Wpxayhnh2NyGHFQBj6vrTDzg0I8groadsDgY0cMxMB6PFJF24EJ1a0fn1LrG2Wr
	 cwc0e9HAThwT6IOlSDTOyoOHSwtLn5orpWDjvmsloNczWh3j1f2O+nymrgOwdM59V2Ike
	 s7y7MsOlFOZR2sM0WZpA/w3qCoQWujPidVoayEnt0uq/RovYfdovhhOfqdwAGbxapdl17
	 Fepw+QmTZ2RVRYolgYL5K2lYq9LMkhgbY4JPOAf61vM9fpeqeYuuQHPrE9BcFLAt8GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370837;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5WFHWc7kDG/f+2tSphmcQmip6Qu5BPK7Sh/6CcM+5Qs=;
	b=DHm8YlJCKYTd0pol1nZDO1oPW2Lpq9AJz9DFavgOsJSfikMVjEvfvVcrQ4S+odqtm0Q4
	 RrllIesfRGkHpRlvbkflDSmq1NVltYh6HtsdFR/PFSN1lxYATebAFihyCDhuAmeNUGOZS
	 6NDrKOPizkm6ruzmp0VZbmhXs++gKx/3XODvQjE2JFXyC+oaXtyal7up1nWMCcfiyYelG
	 9bL6h76zHGe39D/S8ueVGtFUKyzEid4SiXTKCXwdvHkrwvKBt5Ub0UX4qnkPCKO0rVDqg
	 r2qYcJzp6pk1YHKkShCHuVUbysUFgl5374YvtdnZq5GGwTuouol0FcfYd2CeISmhMeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="mrvQmvd/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SSFji8ET;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4FC6606A6B1
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 07:53:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4FC6606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mrvQmvd/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SSFji8ET
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GQ2w2912112
	for <devicetree@vger.kernel.org>; Fri, 4 Dec 2026 07:53:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=5WFHWc7kDG/
	f+2tSphmcQmip6Qu5BPK7Sh/6CcM+5Qs=; b=mrvQmvd/uRyv4ChQ6Ap/B/jAQqK
	3I4c1Hjl0mGqBsYy8e51AyhrkcXOQA7/I0CKIDf9bfSzTPclNCHKEGBUDnECmWlp
	G33k7W1LEfZvyNXcHjBR/bKvkdme6gRBjjhVQ4Z4EgAukeEyey1dmy/FAw2IE8ox
	GXhBZbxoxKv/fx2Q4pt/IK0oUXbZHnht48tcj20frTAyAvDrq0lG7qel4G4jRRyS
	ZR7xITLUb6t70WAGCC7x45Fr4cmtq0TY0CcrZERa+XRYPXTw4Mvf1Gv8KvLlIrV0
	0qJ4blp6DdQcH5Vm+5X6fm5d7tfGzlOEimXmeBklNpAalrcGpImHa+UiKxw==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qrepy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 07:53:55 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-98a829c43f3so154313241.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 23:53:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796370834; x=1796975634; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5WFHWc7kDG/f+2tSphmcQmip6Qu5BPK7Sh/6CcM+5Qs=;
        b=SSFji8ETwNhBwMmUrNmuPTV9rN/Flb/7ZLrxKsERUgP/TLI6qjTTS6BvUj21FPMGiH
         V0nITAD1cwbHDAPk4f6Xk+kqmnDdMTltpH449SegJFgQZfoS7SGOg+t7X0WChSpU6moK
         laLsSydV0CP57TEcOhQCT/WwiSUiHXi/D1mXbamfcNDPEThKUZ/27lAQmz3y1A6Bb/Kr
         bz2WGNmm56FzPMtDFfhsHAk0C9Vws8+bqZ7kG3f/2uxCIvdL4XBAmgwH6USvyT549eQO
         xb9QWChgvIjeNELQ7TWSeN3QV/ylV18Ss/8Oxy1xXw4NUkrSPU6cmC5w2xhKgexNrPQB
         YfdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370834; x=1796975634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5WFHWc7kDG/f+2tSphmcQmip6Qu5BPK7Sh/6CcM+5Qs=;
        b=eGJhU5LwTT8rm5tVT1xnTSpRfF8Rf/6bu83RGpom3AP0Sl9taolJzs7+8sDqeJk686
         0RZUb3ONIvw5zBqSmlUYhsMGoN3BPP5jqM18GLkiGSZMKjzKlzjJK8SrEeZpEGJDCww+
         P1LHeUq9qI3q4EVWBq+MZQEYglH13lUvPhhrAqmVCfFUMHn/z3xRT3f4wp232EOfD16W
         vhTB5ygcaDeTVrbPcK1emTnm4+LklmbF6TYkTOHiICRje6/Ib3/3+CgpDqP9vKCOUm8C
         4NOlshCZlMM8A6AMSL7vX9hIYHDc3VXbR1MAW8k077C8TczgyN8xVNXD8klnZr33ouOc
         7k8A==
X-Forwarded-Encrypted: i=1; AL+hErGw4SXr4/3Sy/7W7mzr5Ae1YPbtlx+m3EJuPScjNOlPaTU5Tiu9K1+86jV85bxKyocyI13rC2j9GoK3@vger.kernel.org
X-Gm-Message-State: APuU4Z8XKVi6PzeygdH8CtIapHrznG4ZCBhT+yxhHzF/0GWzjG6jZiAl
	arpMcgXzvmrZ8yCZ0zE+q+ppKFiqvQTY57oa4jgwc7xYUzvDRnoyLULK86J5kKun0SVulwMYUnA
	jawrfuqErr5Ow/ieubtH1U/sxPSaBRJRw9fEqsYGP9NGw5ylTJfUQe7eHMQjmKeZ0
X-Gm-Gg: AZFdTZeKXiW71Swj0rStMa4FF5C30VQ63Co9zDIlON19bJBhbh1mJqSP74VhSb6muUT
	oRThDUJn3qJ/8p1jSLWpdt1yfk8JWv3qQkRWFtbIhNkWkZ9w1y/iLPTILz8+7tFyaiFynfVFtPg
	Vn6cr5nhD009yuWuEWYj4U/oQ11RsHRk8/mBv7IiMIh7e+8GkC80/3Vx3NI4WxLVpVaWjcUr/Wg
	K4kKWMI8vlsZLRrrwfwi6Rr3NLcD0hArwY/MjVHeQhk9OLnkIW2U8jtEyLwptIAyQPQ99Z57Gn+
	mzKnwMpAMihZtccTfRQqgN12AVWCOzgYr+3jL7YXnpsLRXLe/ukq62iAndTeXf6T3l3Qdwsfo1E
	Gzngi/CvfS15g4VmQk84wZKLlzaDrwDbJcjtPSN7X+gzpBpJGDhwgSDl9RQ4uUCMVxiOy6d9c
X-Received: by 2002:a05:6102:644d:b0:7c3:fc96:fbdc with SMTP id ada2fe7eead31-7daec8df550mr745248137.37.1796370834063;
        Thu, 03 Dec 2026 23:53:54 -0800 (PST)
X-Received: by 2002:a05:6102:644d:b0:7c3:fc96:fbdc with SMTP id ada2fe7eead31-7daec8df550mr745226137.37.1796370833623;
        Thu, 03 Dec 2026 23:53:53 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm3994328f8f.41.2026.12.03.23.53.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:53:52 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org,
        linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: [PATCH v2 05/10] media: qcom: cam-icc: add the SM8250 data
Date: Fri,  4 Dec 2026 09:53:34 +0200
Message-Id: <20261204075339.4077387-6-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Ne9zRGD4 c=1 sm=1 tr=0 ts=6b127193 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=6NGj1owJ4An1Qiry0JEA:9 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX3p6NzqB8Cvzd
 8Y7sbQk8aphCVwM05wJ7AqkEOFZhJlY+mNGX8W901Ytpi1DmyZY47pD44Rbz5omhZYybvjO2lUD
 S860U+usun0iEF70CwuQ2KOfycwz2BZTQwwjEa/32hGjWu/9xt9tcE8928lP0sPC7E+cy2dKTuZ
 lB0nEq5DFQyyYl8+sJrA8MedenX91NjdIfzsw3grHfGBHx8SLb7KCUYegV8Em0PvK4Qu0Jl0rT7
 lrcTjvjnj3nvggpSwGxyUQPCJs/ckgBOvV1UXoe1QXtOqglNO1Nv9IzZU0vcjHamfHGy46ENo3S
 GQ63CxyXLm1coJCBi0xfCu3pdM+iTNnJgITDzStNUhHmJJ/80Lmd5Cqa2YS4vUgwntF3G1Z5H/i
 3FBaNbvK7G/xuxk69pUWuVFa1QGBYwPaZbplspfViDVyEb4zGqvfAMFu4Q5+6dm0DnOgIwATthi
 gW+/RIdeS5qcpByJSkQ==
X-Proofpoint-ORIG-GUID: nh1O9MdP8fxxNLP3n6CyGv0KYlHIp9gr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfXzCueHJfread7
 MSrL4oTp40UOKovK1rfnQvPfD6/XEt8XLdzqaTMHxzPcd2PRPIXwANFeLJsRME0VzCIqyPO0v6m
 StQ2SU4cWJOxxR45fGhI1gaso/M4sXc=
X-Proofpoint-GUID: nh1O9MdP8fxxNLP3n6CyGv0KYlHIp9gr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 phishscore=0 lowpriorityscore=0
 impostorscore=0 suspectscore=0 malwarescore=0 clxscore=1015 adultscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040031

Add the SM8250 camera NoC nodes, MMCX rail, static QoS settings and
error interrupt sources. The port list, the rail levels and the QoS
values are taken from the downstream camera driver of this SoC.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/cam-icc/Makefile  |   2 +-
 .../platform/qcom/cam-icc/qcom-cam-icc-core.c |   1 +
 .../platform/qcom/cam-icc/qcom-cam-icc-core.h |   2 +
 .../qcom/cam-icc/qcom-cam-icc-sm8250.c        | 127 ++++++++++++++++++
 4 files changed, 131 insertions(+), 1 deletion(-)
 create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sm8250.c

diff --git a/drivers/media/platform/qcom/cam-icc/Makefile b/drivers/media/platform/qcom/cam-icc/Makefile
index 4d1cbf60fea0..aa2acbe56285 100644
--- a/drivers/media/platform/qcom/cam-icc/Makefile
+++ b/drivers/media/platform/qcom/cam-icc/Makefile
@@ -1,4 +1,4 @@
 # SPDX-License-Identifier: GPL-2.0-only
-qcom-cam-icc-y := qcom-cam-icc-core.o
+qcom-cam-icc-y := qcom-cam-icc-core.o qcom-cam-icc-sm8250.o
 
 obj-$(CONFIG_QCOM_CAM_ICC) += qcom-cam-icc.o
diff --git a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c
index dbfccdb30da3..05086221728f 100644
--- a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c
+++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c
@@ -534,6 +534,7 @@ static int qcom_cam_icc_opp_init(struct qcom_cam_icc *camnoc)
 }
 
 static const struct of_device_id qcom_cam_icc_of_match[] = {
+	{ .compatible = "qcom,sm8250-cam-icc", .data = &qcom_cam_icc_sm8250_data },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, qcom_cam_icc_of_match);
diff --git a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
index eee7eb9c4c2d..eb2852978bd3 100644
--- a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
+++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
@@ -124,4 +124,6 @@ struct qcom_cam_icc_data {
 		.clear_off = QCOM_CAM_ICC_##_type##ERRCLR_LOW,		\
 	}
 
+extern const struct qcom_cam_icc_data qcom_cam_icc_sm8250_data;
+
 #endif
diff --git a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sm8250.c b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sm8250.c
new file mode 100644
index 000000000000..5a07bc61c704
--- /dev/null
+++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sm8250.c
@@ -0,0 +1,127 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/array_size.h>
+#include <linux/bits.h>
+#include <linux/pm_domain.h>
+
+#include <dt-bindings/interconnect/qcom,sm8250-cam-icc.h>
+
+#include "qcom-cam-icc-core.h"
+
+#define SM8250_CDM		0x0000
+#define SM8250_FD		0x0600
+#define SM8250_IFE_LINEAR	0x0a00
+#define SM8250_IFE_RDI_RD	0x1000
+#define SM8250_IFE_RDI_WR	0x1400
+#define SM8250_IFE_UBWC_STATS	0x1a00
+#define SM8250_IPE0_RD		0x1e00
+#define SM8250_IPE1_BPS_RD	0x2400
+#define SM8250_IPE_BPS_WR	0x2800
+#define SM8250_JPEG		0x2e00
+
+enum {
+	SM8250_CAMNOC_RT0_WR = SLAVE_CAMNOC_AHB + 1,
+	SM8250_CAMNOC_RT0_RD,
+	SM8250_CAMNOC_NRT0_WR,
+	SM8250_CAMNOC_NRT0_RD,
+	SM8250_CAMNOC_NUM_NODES,
+};
+
+static const struct qcom_cam_icc_node sm8250_nodes[] = {
+	CAMNOC_PORT(MASTER_CAMNOC_IFE_LINEAR_WR, "camnoc_ife_linear_wr", SM8250_CAMNOC_RT0_WR),
+	CAMNOC_PORT(MASTER_CAMNOC_IFE_RDI_WR, "camnoc_ife_rdi_wr", SM8250_CAMNOC_RT0_WR),
+	CAMNOC_PORT(MASTER_CAMNOC_IFE_RDI_RD, "camnoc_ife_rdi_rd", SM8250_CAMNOC_RT0_RD),
+	CAMNOC_PORT(MASTER_CAMNOC_JPEG_WR, "camnoc_jpeg_wr", SM8250_CAMNOC_NRT0_WR),
+	CAMNOC_PORT(MASTER_CAMNOC_JPEG_RD, "camnoc_jpeg_rd", SM8250_CAMNOC_NRT0_RD),
+	{
+		.name = "camnoc_ahb",
+		.id = MASTER_CAMNOC_AHB,
+		.link = SLAVE_CAMNOC_AHB,
+	},
+	CAMNOC_LINK_SLAVE(SLAVE_CAMNOC_HF, "camnoc_hf", "hf"),
+	CAMNOC_LINK_SLAVE(SLAVE_CAMNOC_SF, "camnoc_sf", "sf"),
+	CAMNOC_LINK_SLAVE(SLAVE_CAMNOC_AHB, "camnoc_ahb_slv", "cfg"),
+	CAMNOC_INTERNAL(SM8250_CAMNOC_RT0_WR, "camnoc_rt0_wr", SLAVE_CAMNOC_HF,
+			QCOM_CAM_ICC_MERGE_SUM_INTERLEAVE),
+	CAMNOC_INTERNAL(SM8250_CAMNOC_RT0_RD, "camnoc_rt0_rd", SLAVE_CAMNOC_HF,
+			QCOM_CAM_ICC_MERGE_SUM_INTERLEAVE),
+	CAMNOC_INTERNAL(SM8250_CAMNOC_NRT0_WR, "camnoc_nrt0_wr", SLAVE_CAMNOC_SF,
+			QCOM_CAM_ICC_MERGE_SUM_INTERLEAVE),
+	CAMNOC_INTERNAL(SM8250_CAMNOC_NRT0_RD, "camnoc_nrt0_rd", SLAVE_CAMNOC_SF,
+			QCOM_CAM_ICC_MERGE_SUM_INTERLEAVE),
+};
+
+static const char * const sm8250_rail_pd_names[] = { "mmcx" };
+
+static const struct dev_pm_domain_attach_data sm8250_rail_pd_data = {
+	.pd_names = sm8250_rail_pd_names,
+	.num_pd_names = ARRAY_SIZE(sm8250_rail_pd_names),
+	.pd_flags = PD_FLAG_REQUIRED_OPP,
+};
+
+static const struct qcom_cam_icc_qos sm8250_qos[] = {
+	CAMNOC_QOS(SM8250_CDM, URGENCY_LOW, 0x3),
+	CAMNOC_QOS(SM8250_FD, URGENCY_LOW, 0x33),
+	CAMNOC_QOS(SM8250_IFE_LINEAR, PRIORITYLUT_LOW, 0x66665433),
+	CAMNOC_QOS(SM8250_IFE_LINEAR, PRIORITYLUT_HIGH, 0x66666666),
+	CAMNOC_QOS(SM8250_IFE_LINEAR, URGENCY_LOW, 0x1030),
+	CAMNOC_QOS(SM8250_IFE_LINEAR, DANGERLUT_LOW, 0xffffff00),
+	CAMNOC_QOS(SM8250_IFE_LINEAR, SAFELUT_LOW, 0xf),
+	CAMNOC_QOS(SM8250_IFE_RDI_RD, URGENCY_LOW, 0x3),
+	CAMNOC_QOS(SM8250_IFE_RDI_RD, DANGERLUT_LOW, 0x0),
+	CAMNOC_QOS(SM8250_IFE_RDI_WR, PRIORITYLUT_LOW, 0x66665433),
+	CAMNOC_QOS(SM8250_IFE_RDI_WR, PRIORITYLUT_HIGH, 0x66666666),
+	CAMNOC_QOS(SM8250_IFE_RDI_WR, URGENCY_LOW, 0x1030),
+	CAMNOC_QOS(SM8250_IFE_RDI_WR, DANGERLUT_LOW, 0xffffff00),
+	CAMNOC_QOS(SM8250_IFE_RDI_WR, SAFELUT_LOW, 0xf),
+	CAMNOC_QOS(SM8250_IFE_UBWC_STATS, PRIORITYLUT_LOW, 0x66665433),
+	CAMNOC_QOS(SM8250_IFE_UBWC_STATS, PRIORITYLUT_HIGH, 0x66666666),
+	CAMNOC_QOS(SM8250_IFE_UBWC_STATS, URGENCY_LOW, 0x1030),
+	CAMNOC_QOS(SM8250_IFE_UBWC_STATS, DANGERLUT_LOW, 0xffffff00),
+	CAMNOC_QOS(SM8250_IFE_UBWC_STATS, SAFELUT_LOW, 0xf),
+	CAMNOC_QOS(SM8250_IPE0_RD, URGENCY_LOW, 0x3),
+	CAMNOC_QOS(SM8250_IPE1_BPS_RD, URGENCY_LOW, 0x3),
+	CAMNOC_QOS(SM8250_IPE_BPS_WR, PRIORITYLUT_LOW, 0x33333333),
+	CAMNOC_QOS(SM8250_IPE_BPS_WR, PRIORITYLUT_HIGH, 0x33333333),
+	CAMNOC_QOS(SM8250_IPE_BPS_WR, URGENCY_LOW, 0x30),
+	CAMNOC_QOS(SM8250_JPEG, PRIORITYLUT_LOW, 0x22222222),
+	CAMNOC_QOS(SM8250_JPEG, PRIORITYLUT_HIGH, 0x22222222),
+	CAMNOC_QOS(SM8250_JPEG, URGENCY_LOW, 0x22),
+};
+
+static const struct qcom_cam_icc_sbm sm8250_sbm = {
+	.enable_reg = 0x3840,
+	.status_reg = 0x3848,
+	.clear_reg = 0x3880,
+	.clear_val = 0x1,
+};
+
+static const struct qcom_cam_icc_irq_err sm8250_irq_errs[] = {
+	CAMNOC_IRQ_ERR("ife_ubwc_stats encode", BIT(1), SM8250_IFE_UBWC_STATS, ENC, 1),
+	CAMNOC_IRQ_ERR("ipe1_bps_rd decode", BIT(2), SM8250_IPE1_BPS_RD, DEC, 1),
+	CAMNOC_IRQ_ERR("ipe0_rd decode", BIT(3), SM8250_IPE0_RD, DEC, 1),
+	CAMNOC_IRQ_ERR("ipe_bps_wr encode", BIT(4), SM8250_IPE_BPS_WR, ENC, 1),
+};
+
+static const struct qcom_cam_icc_erl sm8250_err_log = {
+	.base = 0x7000,
+	.sbm_mask = BIT(0),
+};
+
+const struct qcom_cam_icc_data qcom_cam_icc_sm8250_data = {
+	.rate_clk	= "camnoc_axi",
+	.nodes		= sm8250_nodes,
+	.num_nodes	= ARRAY_SIZE(sm8250_nodes),
+	.num_ids	= SM8250_CAMNOC_NUM_NODES,
+	.ahb_id		= SLAVE_CAMNOC_AHB,
+	.rail_pd_data	= &sm8250_rail_pd_data,
+	.qos		= sm8250_qos,
+	.num_qos	= ARRAY_SIZE(sm8250_qos),
+	.sbm		= &sm8250_sbm,
+	.irq_errs	= sm8250_irq_errs,
+	.num_irq_errs	= ARRAY_SIZE(sm8250_irq_errs),
+	.err_logger	= &sm8250_err_log,
+};
-- 
2.34.1

