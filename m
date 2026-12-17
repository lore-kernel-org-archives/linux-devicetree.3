Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533251;
	b=XEKXiQ95/Pe7k2DxLKPX5UmaQhmadKTXN3JapvnwNs++hj41bOoNcSevBizQ4Tkve2U3
	 7kZGbTwz4SBPiFDPJqNN2KVqoSwC9s15Au9UM5B2FphpujQNlZDv1zbiKJU3Qf47j6/wC
	 L4dXWD2pWxnkXpcgyhpFRG2MaDQJwZlO+bGkmIuGOYfz9cnil+tzSqt2BtYfjVVz+5LjA
	 Dag2Dd8XSrotktT4ZfBFI0RHd7+h13ddc7l53q7bw0z8Vk1B3ET4kdIWa4wtXldhPOXbQ
	 q9wbqeb0EIfJcPulSRCWHC4uoJlPqvK9HtPN4WKjW+IW9212pBZPQXUOP6y3XSAqojA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533251;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fjljKMQHNHU1iJEpr5E2D7hYA2g9Hwm/FPs9dEKqs8s=;
	b=ujybt/JclVi6L8eis+Nx2ZDBH5GG8xd+5oqkJPqkV95nU1XnuTvNCrqR3g9hX72vqx7Y
	 CWwpAkq9JmBqinN8a5Pr+JNfVzcsK2etLigqbgCFczB1dmM/NwbabFnd8vIfjmH53y708
	 p7Pp0sKwos9H+WB0uo0K2RluJcox46sxj7AmEpQng0KiTvAyFs8ByvZqzBk7I2ijIc8Fe
	 /uMzeywAGxkVNtG4ZboAfSpn4npxK1Aaf1lNNJQN9JI2ARM3z3dfLZSLuNuD7kN+kBK25
	 wjvKOREvxz7n/vEfAYUZXsysrmFrMFRc8wDTiaEkI+f1Sjj7K6C0jebEENrg010dixg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="m/4sQnJz";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SNuDJc5q;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37C3A606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 18:47:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37C3A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m/4sQnJz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SNuDJc5q
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8Uxe2713760
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 18:47:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=fjljKMQHNHU
	1iJEpr5E2D7hYA2g9Hwm/FPs9dEKqs8s=; b=m/4sQnJzpMQThxQ3XKjz4oWbwNl
	kwIVuTKcGXduKpCK3qOYhbCTErTT77u+cn8LgggtBtHjTrA5cTTycXVrIi1EUkMP
	vs5nsNYYjV2BIEM7pEIpLh8k/OHrA0dX6PVMMRuBQwgEtbDro0fy7udTZYrwUnY0
	6AW1tpyfXjgdSLf0aUXZlYIb4AiPtH40ipU7+vm4s8E05e0ZuBu4luWoWbjg9SAX
	h7+jqHI/29Omf9vPKNGtU3XFEhzN+GF8ZZNfoJd7SEVFoNNRYyyTwTaiM7AJfWdD
	tJhiwjs0dOrv6bM7kXJuXlVD9L1dTmgVxaIGdP7obDpPPv6qZuid6LDPFvA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxu65f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 18:47:30 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so14160615ad.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533249; x=1798138049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fjljKMQHNHU1iJEpr5E2D7hYA2g9Hwm/FPs9dEKqs8s=;
        b=SNuDJc5qv1CSQW7YzCvz9P+2cUbBtKczSqdKGkVK8H3mVz/GZofwGgs5n+Dqv/dkyz
         Y/O+eKbq9idWJK+xfGSuKGodi348/Hgi+KRZmJoglJr3L4cN9uKXfdbp1iezqAZfPAcp
         FUN+0LvtdVttKiO5n3L6hiQfZJtKk83DElemcEawPyPpnSU4M55e/H0IEnPlQKIgz+P1
         3NM6fAvU+dmF/LB1ku8SHkyDWYS2wq2kZZVZQ9/crv1g1uVzzHvVhl4lpABL7jAcilHL
         BWXuY3aTz/z8Rv1GdzlPB5XxhMo7ODQCzUC7rCc5n/xYS5F2uidtHPlGi91th6KQj56f
         kS2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533249; x=1798138049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fjljKMQHNHU1iJEpr5E2D7hYA2g9Hwm/FPs9dEKqs8s=;
        b=Dk/z7lWHaZmictY98DKxkZZl5YSCEn9GYFwFTb3w/N+6BvGHwPIEP88nLLISbWJUZS
         NjW8NXUr0ka2M6HXHNYPG969VkdFb4diWVB01euM9i6ntoGBRir04YiQjfU206tiz9In
         xmwvTBCyqzcoqj4QzRwgzaB/RkLWsL7y/bs79hsF5mUCngpUi6Hu4J2XzbGMtiif00au
         BGHvtP8kK+FF4USM1SLJ6tFMW/0lvkjBHmd1apQZY0XFyNny05qPC38QhPl+ywpN/0hd
         mDkowN2h+NGxOeeBbc5Kl2ER8c5QP+tLgiwECv14uIasCJW8GdI6aKhx8krW3GIQX1R4
         bFIQ==
X-Forwarded-Encrypted: i=1; AL+hErFhTEUvJJ5RQyHyo0r/bAIhpI88sPKxflTAeZu2cwE+ZYUkG6zb3+OVw0HMAuNfCmiI4Co9R8PEh94z@vger.kernel.org
X-Gm-Message-State: AB4q+uHQDI0NTsbNW6/5pCZl4TafXwsyLnpA4bCD4XfVRdW4G6lhDS2V
	Mmf0qHMUIEdPrPZ7n+qQ1cKIFLipGtQtchEkAajpINwobbWpTaxG9O4gfKg+S7tBraoj+tqKjAx
	FTQ5iMUff/ZTfYnKVngkJkyVtIZEKlI/BNYWqTUQE7CR2cuE8RflaIlCen/8UOeSi
X-Gm-Gg: AZFdTZe5+R4W5q+cEfdoEzkxc8H3tQ1joLdkw9j2GjS1LY+wdj+SSa+0j3Tl+prIhJP
	fP+Cy6oOf1PPgdN5gdNQFvWCzkcAMsDLR307q4n5uMI84KpYZjG5vGawqYvW1X/y6K2prP5USS0
	FXf2KA9U4J7EW/jwRxBctMQtlQs3M58S8wR9K/WowFvs7FtBvX/pIFmeOS/wRbcx/UrCaQXMCd7
	ULNK5sMS9fxSTIW4Vko3Put1prkWIbn2i6mHcp+3sBmCy8YvKlenjblSOF2Fx2MfB94wLQLZI4z
	PmLv31bjcjpoZ2DHP7oZ4xVDuUm51RKOsvvGQHgFXVRwhta2Dz0LcTB7TEUtiONkYwuCM7QNnwC
	BAvD55661zAlxCErNe7LMk1Is5KXPko4xYlo3P0Fh6Czm7ZP8bVO5HSIVojax6eto1nVQjpYeFL
	QHlF6yWQQR3TtM
X-Received: by 2002:a17:903:26cd:b0:2d9:4358:73ab with SMTP id d9443c01a7336-2f548b6205amr24121815ad.19.1797533249114;
        Thu, 17 Dec 2026 10:47:29 -0800 (PST)
X-Received: by 2002:a17:903:26cd:b0:2d9:4358:73ab with SMTP id d9443c01a7336-2f548b6205amr24121655ad.19.1797533248622;
        Thu, 17 Dec 2026 10:47:28 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.47.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:47:28 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 04/36] media: qcom: av1e: Get the power domains and the OPP table
Date: Fri, 18 Dec 2026 00:15:52 +0530
Message-ID: <20261217184700.2460913-5-dipayaan.roy@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b242e42 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=I6dgH6htqeRECEjJU4kA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: -5wQV1ysnc5XFIRLUyD4vp1rMJZs6YUU
X-Proofpoint-GUID: -5wQV1ysnc5XFIRLUyD4vp1rMJZs6YUU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX5UJmS2Asi9hU
 qjq5rSWH9Ha/knjUqeagegRIMRRAzpsxdy3nyJBsWzjYBVCSLnsX/1wuzCGJZs9N5s7E1Hu5zfz
 4yZlriVawjysTNFVxQNhI6JihLOl4JmJTi9j2wO/+CYWZu8HI22BTm3lITGy1cjVZ+kI86SYSK7
 3KslVUgtvPS/o6kK+bw+lurbJDsF7/Vfy9Ik9DFX5yeUIothSkm20gFsn1e7mgZKRDU2GCPg6oD
 7eVOy48yDTNbNFXcCDMnBLLW8OABWrfkO0WjdNAt21ujdTxvfseujlTh9rH0etmfqBw/nQzqcCq
 4vKH/NrH7ZPtH1hPbqAEC7leTCoRUJb7oDO4CS+8cE8hxs65BNUXpWwLgvrTj2YJStVx6DLC/tC
 NL4sDluLwyCboGHX3vlcL9Bskn37sE20ugXdN852Ed+wcMKxcOxr3MJSWBuScMCy+tR6QJ61mVd
 CrYhIPi9a18g3z6lhDg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX5r+XAmyWgiK7
 lHPmlkDP79lUiEJ6ZZNEK66d+OR8VMsqSXwrRphHTmM0CFDVlC7A1Elt9sTPrbbihXCUISEnxxq
 epGow8cXVPINI6QD9E3R1z22lSRVcKU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170074

AV1E has two kinds of power domains. The AV1ECC core GDSC is switched
by the driver at power on and off, so it is attached without a device
link. The MMCX and MXC rails follow the device and get their
performance state from the OPP table, together with the core, core-axi
and core-apb clocks.

Attach both at probe and add the OPP table. As for the clocks, nothing
switches the GDSC or sets an OPP yet.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/av1e/Kconfig      |  2 +
 drivers/media/platform/qcom/av1e/av1e_core.h  |  4 ++
 drivers/media/platform/qcom/av1e/av1e_probe.c | 63 +++++++++++++++++++
 3 files changed, 69 insertions(+)

diff --git a/drivers/media/platform/qcom/av1e/Kconfig b/drivers/media/platform/qcom/av1e/Kconfig
index 2ae23ba452bc..8eb2a4aca172 100644
--- a/drivers/media/platform/qcom/av1e/Kconfig
+++ b/drivers/media/platform/qcom/av1e/Kconfig
@@ -3,6 +3,8 @@ config VIDEO_QCOM_AV1E
 	tristate "Qualcomm AV1E V4L2 encoder driver"
 	depends on VIDEO_DEV
 	depends on ARCH_QCOM || COMPILE_TEST
+	depends on PM
+	select PM_OPP
 	help
 	  This is a V4L2 stateful memory-to-memory driver for the Qualcomm
 	  AV1E hardware AV1 video encoder found on Glymur SoCs. The driver
diff --git a/drivers/media/platform/qcom/av1e/av1e_core.h b/drivers/media/platform/qcom/av1e/av1e_core.h
index 9c8d44b2b6a9..598b8d25be2d 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.h
+++ b/drivers/media/platform/qcom/av1e/av1e_core.h
@@ -8,6 +8,7 @@
 
 #include <linux/reset.h>
 
+struct dev_pm_domain_list;
 struct device;
 
 /* Clocks, named in av1e_clk_names[] */
@@ -25,6 +26,7 @@ struct device;
  *	offsets are all relative to the wrapper.
  * @clock_tbl/@clk_count: clocks named in av1e_clk_names[]
  * @resets: block resets named in av1e_reset_names[]
+ * @pmdomain_tbl/@pd_dev: AV1ECC core GDSC, switched by hand.
  */
 struct av1e_core {
 	struct device *dev;
@@ -34,6 +36,8 @@ struct av1e_core {
 	struct clk_bulk_data *clock_tbl;
 	u32 clk_count;
 	struct reset_control_bulk_data *resets;
+	struct dev_pm_domain_list *pmdomain_tbl;
+	struct device *pd_dev;
 };
 
 #endif
diff --git a/drivers/media/platform/qcom/av1e/av1e_probe.c b/drivers/media/platform/qcom/av1e/av1e_probe.c
index 6f6803dd2e1b..7c8277f6ec6d 100644
--- a/drivers/media/platform/qcom/av1e/av1e_probe.c
+++ b/drivers/media/platform/qcom/av1e/av1e_probe.c
@@ -7,6 +7,8 @@
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
+#include <linux/pm_domain.h>
+#include <linux/pm_opp.h>
 #include <linux/reset.h>
 
 #include "av1e_core.h"
@@ -65,6 +67,63 @@ static int av1e_init_resets(struct av1e_core *core)
 						     core->resets);
 }
 
+/* AV1ECC core GDSC, switched by hand */
+static const char * const av1e_pd_names[] = { "core" };
+
+/* Rails scaled through the OPP table */
+static const char * const av1e_opp_pd_names[] = { "mmcx", "mxc" };
+
+/* Clocks set from the OPP table */
+static const char * const av1e_opp_clk_names[] = {
+	"core",
+	"core-axi",
+	"core-apb",
+	NULL,
+};
+
+static int av1e_init_power_domains(struct av1e_core *core)
+{
+	struct dev_pm_domain_list *opp_pmdomain_tbl;
+	int ret;
+
+	struct dev_pm_domain_attach_data pd_data = {
+		.pd_names = av1e_pd_names,
+		.num_pd_names = ARRAY_SIZE(av1e_pd_names),
+		.pd_flags = PD_FLAG_NO_DEV_LINK,
+	};
+
+	struct dev_pm_domain_attach_data opp_pd_data = {
+		.pd_names = av1e_opp_pd_names,
+		.num_pd_names = ARRAY_SIZE(av1e_opp_pd_names),
+		.pd_flags = PD_FLAG_DEV_LINK_ON | PD_FLAG_REQUIRED_OPP,
+	};
+
+	struct dev_pm_opp_config opp_clk_data = {
+		.clk_names = av1e_opp_clk_names,
+		.config_clks = dev_pm_opp_config_clks_simple,
+	};
+
+	ret = devm_pm_domain_attach_list(core->dev, &pd_data, &core->pmdomain_tbl);
+	if (ret != ARRAY_SIZE(av1e_pd_names))
+		return ret < 0 ? ret : -ENODEV;
+
+	ret = devm_pm_domain_attach_list(core->dev, &opp_pd_data, &opp_pmdomain_tbl);
+	if (ret != ARRAY_SIZE(av1e_opp_pd_names))
+		return ret < 0 ? ret : -ENODEV;
+
+	ret = devm_pm_opp_set_config(core->dev, &opp_clk_data);
+	if (ret)
+		return ret;
+
+	ret = devm_pm_opp_of_add_table(core->dev);
+	if (ret)
+		return ret;
+
+	core->pd_dev = core->pmdomain_tbl->pd_devs[0];
+
+	return 0;
+}
+
 /*
  * Glymur DT splits the wrapper around the AV1ECC block at 0x20000:
  * "top-noc", "ubwc-rd" and "ps".
@@ -99,6 +158,10 @@ static int av1e_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	ret = av1e_init_power_domains(core);
+	if (ret)
+		return ret;
+
 	ret = av1e_init_clocks(core);
 	if (ret)
 		return ret;
-- 
2.43.0

