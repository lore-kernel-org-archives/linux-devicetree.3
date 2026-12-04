Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370841;
	b=VYziyYgoNfDfSUIXCG7WwTyiFEIDGLuwDxM0MBy06bwl1GzJs+/AyWHru5L2R/W37cTw
	 fhgGv30ywaYcpM0/dyherKMPn4+IXOgzIxkDR1UNqo0lBTM1N5kgWFzmoMzQaitTC1CZW
	 /c7+7gchN5S4JKPt4TaV1mQULLm6YPPdixZ01gVISS4MNDrp40LvhES2gPcjHNcr2nEoA
	 eu9E3Mq3qF3aF4eHY/1JlGT3nee63Uj8N4SBGpq9FayO9dmfGqls5NNjoc+P6uquFgn0M
	 XZaxpubtkOQ9VxriaPP88MOvzIayJjGVqyCoZa2yTq6i1xYr0q0JInYkm/MgY82Vs/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370841;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GGbXyMPXQEp9aELAombFxm4JrfteyXG+fr7/cngvbhE=;
	b=RRN7GYFXapVRNygLmiNPj+M//VErXgyPpotqDF7aORdKyCWTs+uTTANWixTeuVUPGI4I
	 vlaKFaD2lQRtE3QyUF8CsjJd+chHOLu0oBPb4802fUn2fvQlCcikP+pnjezKPM979S4cK
	 KIjZN8vKqZT4Cv00RJCpXtvuJoHVGUl4qxsFU7ZohaTJhoPfV0EZXKs6J8f2V8k5JdsOF
	 kiEujBhz/VYKYK586xunRhcfys/QOczYhqJHfqvbNsDdUONKY/XuLLa8eOCSavVV6TLyv
	 xA292XN7HuT88hj33xKN86wqBWQJCNFx61GIWTEyG/EzbgAqocGlc+K2APQ4v462wyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h25p7lxj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KO6IbLUJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FC0D606A6AA
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 07:54:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FC0D606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h25p7lxj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KO6IbLUJ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45Ge8q2348374
	for <devicetree@vger.kernel.org>; Fri, 4 Dec 2026 07:54:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=GGbXyMPXQEp
	9aELAombFxm4JrfteyXG+fr7/cngvbhE=; b=h25p7lxjCybzQMXahezoW3uP7t+
	31qAMGZhdUKV6tgHzKElEjCYeCPeRJioGPhb13jsgZq4jz8GqfRW6zKpwBj8DH/I
	bH2+JiGH+dKhNEUIj81AOVYJkbpil/8VX9LzUFuP7kymwOyIEq2Ek3pMQETpkQFn
	3HhYb0S3iknpez555jwp56bwAUY6DX/rIBSrTxePPEsTXZjpx0SVINMz2wDwbq2b
	9ql+xrviiojmKFYSHh3sifR8+74EqTt7TjSLFALMfXrTsUzdUpcfiBIB/B6y6dqL
	qAi2L+IWI2TZ2j8WkjzmQ8dF7oQR6ppZjaUqkaWMzxqAjPYmfqLeUoH55vQ==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7uge45-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 07:53:59 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99f110f1ae9so348148241.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 23:53:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796370839; x=1796975639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GGbXyMPXQEp9aELAombFxm4JrfteyXG+fr7/cngvbhE=;
        b=KO6IbLUJ40vMsEa5clm9rrw3H8UkwiyimTM0xORUiFdAjkFINiWVMwUeiPdBATl4Wr
         FLWJ3VdwY2joexd67ZoYVrwbLOX5safeZSKg550JdQ4pRf4pUjMHR+tC8alhZnisbA4g
         aEAJDJLBZFDISAUGXoKCr74/CVsVvxAlUjecQnQnV0fs/7/GT5DeESYhmpDq+sbqt5GC
         dSg/rqiIZsDT2D4xujSRf5w6rQ6i0yEROWWb8sKi6OS64SlHtFYPYPfH59vlSqER0Lvx
         L6Ej/mHn2oap9kavU0KPjClvQV2AtfOQ0xAV/O21UJEA94z3y3D/+vwIgGB7LTu6dve1
         cEpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370839; x=1796975639;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GGbXyMPXQEp9aELAombFxm4JrfteyXG+fr7/cngvbhE=;
        b=I/MjpSAApylqi2eAYZZCRDMaCW2PcN0Dslps5Ljzha5SsCVETPTB6N/oKWpstB44O0
         OzW/8g5LO/meyG+CBesQyu+NxcyZK5mHl4+1WfYxT67XTVYuEetO4bMHCHaULZrNKtXW
         miPyUCnnIg4Vls5rYqv/rYUTxNNZra2J6Wc6l8kUxwGEmYBg7kfw7y+VIMcUHkd1vlgY
         U4n6uMP6f1oy/QDFZR7q9cwdOyADu6m+bQlWI2FVe5ZfwAHxC+iACRfXseKrARzcAJTp
         u8TJdH2cBhrzSKVx+kI+kh6S95YSFNeExcr04E64XLnOrjCIhIlFVNzYP6EZyGPnye7U
         1/rg==
X-Forwarded-Encrypted: i=1; AL+hErHnmwYDHMwuS47ZSG7/SJlwK2PG9xIvD7QOTmgSCq2W1CRMdlKE3qHu56OX3j9gArQTit+XfLKkdVsO@vger.kernel.org
X-Gm-Message-State: APuU4Z8BDgaO53czn1044J9qKrZ7CqdCXjl9bA5RlEjOJqLfDvrcikJy
	NnSn9PDgMvbBS3Ooa1XkAUIxa/XpfHjliDrM1Rokbt1OF0UV6juWj7/hXy1jQ/5xgufrO6E6mqH
	vERIA1qAlIQbfOJn1fcvwPsokroGZmJjlhW7HJDHDgrXL3SA+HRQ6rgESdqf5mL6S
X-Gm-Gg: AZFdTZdESpxRf0wfAZrXek6w9FJQTDdHsIU8TIUuQM0ODjgRQfJL5YopGAbyq1vMpPE
	JGkl/9Sf5sLb/i9auy5++m4ROie8RZzAKRtawdCd0ODOrTuDjyRHkRh9PvidjRPbGJvA5V+9pWw
	FWP3gvMeOz9y5xQjh9JHZt44Y525/loNb4wyDD3vvVlxdCXdrLeCL3O8xTPQxK8DY2EYCUX9zmL
	Qy9MtJKRFV3iTahRkvG1bInIuqmL+Cznt7mR5JduqjjaVFVdcx8x+lYC/kmm0g2mlavxUhjR8CC
	UHGIwsOcTa8EZpSCwD7NEC0sQzh+9RvEN5SWmu36a7R9AYF5eiU5H1MHJ9GW7746yJKQK+o/GDo
	0HSoPVkqglbvdHf4axUKa+9y6C7F25VbyoB1Suydj29ZLUqWEFPr9aStKUqXcxNbDtSehv0uO
X-Received: by 2002:a05:6102:8098:b0:7d2:b348:6355 with SMTP id ada2fe7eead31-7daec806b1emr859271137.23.1796370838759;
        Thu, 03 Dec 2026 23:53:58 -0800 (PST)
X-Received: by 2002:a05:6102:8098:b0:7d2:b348:6355 with SMTP id ada2fe7eead31-7daec806b1emr859247137.23.1796370838307;
        Thu, 03 Dec 2026 23:53:58 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm3994328f8f.41.2026.12.03.23.53.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:53:57 -0800 (PST)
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
Subject: [PATCH v2 07/10] media: qcom: cam-icc: add the SA8775P data
Date: Fri,  4 Dec 2026 09:53:36 +0200
Message-Id: <20261204075339.4077387-8-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: EFtv7DeoedrMN0zely0-RYIDpO8BqupO
X-Authority-Analysis: v=2.4 cv=fo9J914f c=1 sm=1 tr=0 ts=6b127197 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=gErnTkoyMdDM2d9bGOIA:9 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfXwcRDi5elBCOn
 o1FFqsdReeYQZ6rYsqZPorI08OC0ANL8jBJwxtpxtlIEGo0IW7cWwifn+j2qiLhXV+lZY3zvylz
 YEFALBt5GC8u7Y7nDkmCDF5ruic3Yzk4A3Hrg/wUMPMK66rl5eIHN0oVAruqkFFCgMWIh7hhyi4
 H4pMwzabMbc9pe+Jjq34dT/QCTdaxF1411FMGlnUiaOcSJQ8VR0qVCNZEYxjlMRdZR3FanTgCZU
 eZM8PeQp7QsteoILwV7RSESkVaoR8rZ1vUZ5Z5kaJFAnVtORL/oTtFK/ubmMfGfg/h7KU4qQ4zM
 rFsRTWpkKTEmAH8tCzIV5/APc2Z6gR0r5wBpZf8OBgFQBvi70vqQ+AS/a6NHj3vyxA6YtxlvDXF
 J6zGZFFrXY3PL71ZhoCx21Cx33IiOW4nEHuA+vXpiAJKSQIZAVJ54gPsY9LgQn+UWuP1rGiymxm
 6JbjRWjLJRYmoDWeFdA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfXy7YFE8dNaG0e
 SIK6xmrnVu2jHV2U1ZtlJQjRV3LcAsK0SQu8KD/kwWBktprkAZL30KVulfPD6J2sv10kAb8n7i3
 lKuodzErcPUrZNaqu79n26IYMH8Dro4=
X-Proofpoint-GUID: EFtv7DeoedrMN0zely0-RYIDpO8BqupO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 suspectscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040031

Add the SA8775P camera NoC nodes, MMCX and MXC rails, static QoS
settings and error interrupt sources. The port list, the rail levels
and the QoS values are taken from the downstream camera driver of this
SoC.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/cam-icc/Makefile  |   3 +-
 .../platform/qcom/cam-icc/qcom-cam-icc-core.c |   1 +
 .../platform/qcom/cam-icc/qcom-cam-icc-core.h |   1 +
 .../qcom/cam-icc/qcom-cam-icc-sa8775p.c       | 107 ++++++++++++++++++
 4 files changed, 111 insertions(+), 1 deletion(-)
 create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sa8775p.c

diff --git a/drivers/media/platform/qcom/cam-icc/Makefile b/drivers/media/platform/qcom/cam-icc/Makefile
index 346abef8c51c..60d714bfce57 100644
--- a/drivers/media/platform/qcom/cam-icc/Makefile
+++ b/drivers/media/platform/qcom/cam-icc/Makefile
@@ -1,4 +1,5 @@
 # SPDX-License-Identifier: GPL-2.0-only
-qcom-cam-icc-y := qcom-cam-icc-core.o qcom-cam-icc-sc7280.o qcom-cam-icc-sm8250.o
+qcom-cam-icc-y := qcom-cam-icc-core.o qcom-cam-icc-sa8775p.o qcom-cam-icc-sc7280.o \
+		  qcom-cam-icc-sm8250.o
 
 obj-$(CONFIG_QCOM_CAM_ICC) += qcom-cam-icc.o
diff --git a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c
index 4aa5a0c76842..c40d2e6f2a46 100644
--- a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c
+++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c
@@ -534,6 +534,7 @@ static int qcom_cam_icc_opp_init(struct qcom_cam_icc *camnoc)
 }
 
 static const struct of_device_id qcom_cam_icc_of_match[] = {
+	{ .compatible = "qcom,sa8775p-cam-icc", .data = &qcom_cam_icc_sa8775p_data },
 	{ .compatible = "qcom,sc7280-cam-icc", .data = &qcom_cam_icc_sc7280_data },
 	{ .compatible = "qcom,sm8250-cam-icc", .data = &qcom_cam_icc_sm8250_data },
 	{ }
diff --git a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
index 9d4d60653404..c35286c02a09 100644
--- a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
+++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
@@ -124,6 +124,7 @@ struct qcom_cam_icc_data {
 		.clear_off = QCOM_CAM_ICC_##_type##ERRCLR_LOW,		\
 	}
 
+extern const struct qcom_cam_icc_data qcom_cam_icc_sa8775p_data;
 extern const struct qcom_cam_icc_data qcom_cam_icc_sc7280_data;
 extern const struct qcom_cam_icc_data qcom_cam_icc_sm8250_data;
 
diff --git a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sa8775p.c b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sa8775p.c
new file mode 100644
index 000000000000..a181c1c7540c
--- /dev/null
+++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sa8775p.c
@@ -0,0 +1,107 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/array_size.h>
+#include <linux/bits.h>
+#include <linux/pm_domain.h>
+
+#include <dt-bindings/interconnect/qcom,sa8775p-cam-icc.h>
+
+#include "qcom-cam-icc-core.h"
+
+#define SA8775P_RT0		0x6200
+#define SA8775P_RT1		0x6400
+#define SA8775P_RT2		0x6600
+#define SA8775P_NRT0		0x5c00
+#define SA8775P_NRT1		0x5e00
+#define SA8775P_NRT2		0x6000
+
+enum {
+	SA8775P_CAMNOC_RT_WR0 = SLAVE_CAMNOC_AHB + 1,
+	SA8775P_CAMNOC_RT_WR1,
+	SA8775P_CAMNOC_NUM_NODES,
+};
+
+static const struct qcom_cam_icc_node sa8775p_nodes[] = {
+	CAMNOC_PORT(MASTER_CAMNOC_IFE_RT_WR0, "camnoc_ife_rt_wr0", SA8775P_CAMNOC_RT_WR0),
+	CAMNOC_PORT(MASTER_CAMNOC_IFE_RT_WR1, "camnoc_ife_rt_wr1", SA8775P_CAMNOC_RT_WR1),
+	{
+		.name = "camnoc_ahb",
+		.id = MASTER_CAMNOC_AHB,
+		.link = SLAVE_CAMNOC_AHB,
+	},
+	CAMNOC_LINK_SLAVE(SLAVE_CAMNOC_HF, "camnoc_hf", "hf"),
+	CAMNOC_LINK_SLAVE(SLAVE_CAMNOC_AHB, "camnoc_ahb_slv", "cfg"),
+	CAMNOC_INTERNAL(SA8775P_CAMNOC_RT_WR0, "camnoc_rt_wr0", SLAVE_CAMNOC_HF,
+			QCOM_CAM_ICC_MERGE_SUM),
+	CAMNOC_INTERNAL(SA8775P_CAMNOC_RT_WR1, "camnoc_rt_wr1", SLAVE_CAMNOC_HF,
+			QCOM_CAM_ICC_MERGE_SUM),
+};
+
+static const char * const sa8775p_rail_pd_names[] = { "mmcx", "mxc" };
+
+static const struct dev_pm_domain_attach_data sa8775p_rail_pd_data = {
+	.pd_names = sa8775p_rail_pd_names,
+	.num_pd_names = ARRAY_SIZE(sa8775p_rail_pd_names),
+	.pd_flags = PD_FLAG_REQUIRED_OPP,
+};
+
+static const struct qcom_cam_icc_qos sa8775p_qos[] = {
+	CAMNOC_QOS(SA8775P_RT0, PRIORITYLUT_LOW, 0x0),
+	CAMNOC_QOS(SA8775P_RT0, PRIORITYLUT_HIGH, 0x0),
+	CAMNOC_QOS(SA8775P_RT0, URGENCY_LOW, 0x1003),
+	CAMNOC_QOS(SA8775P_RT0, DANGERLUT_LOW, 0x0),
+	CAMNOC_QOS(SA8775P_RT0, SAFELUT_LOW, 0xffff),
+	CAMNOC_QOS(SA8775P_RT1, PRIORITYLUT_LOW, 0x66665433),
+	CAMNOC_QOS(SA8775P_RT1, PRIORITYLUT_HIGH, 0x66666666),
+	CAMNOC_QOS(SA8775P_RT1, URGENCY_LOW, 0x1b30),
+	CAMNOC_QOS(SA8775P_RT1, DANGERLUT_LOW, 0xffffff00),
+	CAMNOC_QOS(SA8775P_RT1, SAFELUT_LOW, 0xf),
+	CAMNOC_QOS(SA8775P_RT2, PRIORITYLUT_LOW, 0x66665433),
+	CAMNOC_QOS(SA8775P_RT2, PRIORITYLUT_HIGH, 0x66666666),
+	CAMNOC_QOS(SA8775P_RT2, URGENCY_LOW, 0x1b30),
+	CAMNOC_QOS(SA8775P_RT2, DANGERLUT_LOW, 0xffffff00),
+	CAMNOC_QOS(SA8775P_RT2, SAFELUT_LOW, 0xf),
+	CAMNOC_QOS(SA8775P_NRT0, PRIORITYLUT_LOW, 0x0),
+	CAMNOC_QOS(SA8775P_NRT0, PRIORITYLUT_HIGH, 0x0),
+	CAMNOC_QOS(SA8775P_NRT0, URGENCY_LOW, 0x3),
+	CAMNOC_QOS(SA8775P_NRT1, PRIORITYLUT_LOW, 0x0),
+	CAMNOC_QOS(SA8775P_NRT1, PRIORITYLUT_HIGH, 0x0),
+	CAMNOC_QOS(SA8775P_NRT1, URGENCY_LOW, 0x3),
+	CAMNOC_QOS(SA8775P_NRT2, PRIORITYLUT_LOW, 0x33333333),
+	CAMNOC_QOS(SA8775P_NRT2, PRIORITYLUT_HIGH, 0x33333333),
+	CAMNOC_QOS(SA8775P_NRT2, URGENCY_LOW, 0x30),
+};
+
+static const struct qcom_cam_icc_sbm sa8775p_sbm = {
+	.enable_reg = 0x240,
+	.status_reg = 0x248,
+	.clear_reg = 0x280,
+	.clear_val = 0x1,
+};
+
+static const struct qcom_cam_icc_irq_err sa8775p_irq_errs[] = {
+	CAMNOC_IRQ_ERR("nrt1 decode", BIT(2), SA8775P_NRT1, DEC, 0xff),
+};
+
+static const struct qcom_cam_icc_erl sa8775p_err_log = {
+	.base = 0x0000,
+	.sbm_mask = BIT(0),
+};
+
+const struct qcom_cam_icc_data qcom_cam_icc_sa8775p_data = {
+	.rate_clk	= "camnoc_axi",
+	.nodes		= sa8775p_nodes,
+	.num_nodes	= ARRAY_SIZE(sa8775p_nodes),
+	.num_ids	= SA8775P_CAMNOC_NUM_NODES,
+	.ahb_id		= SLAVE_CAMNOC_AHB,
+	.rail_pd_data	= &sa8775p_rail_pd_data,
+	.qos		= sa8775p_qos,
+	.num_qos	= ARRAY_SIZE(sa8775p_qos),
+	.sbm		= &sa8775p_sbm,
+	.irq_errs	= sa8775p_irq_errs,
+	.num_irq_errs	= ARRAY_SIZE(sa8775p_irq_errs),
+	.err_logger	= &sa8775p_err_log,
+};
-- 
2.34.1

