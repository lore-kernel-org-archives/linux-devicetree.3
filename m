Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568015;
	b=3v0TewrU+AqGvtJB/od6txFbD0M/7IrKAIOkgoSQTcmy/COEdFlOvh3gs1TvP0ACjY2c
	 QCFdCTIzf76Ggn6S6R6gLnlzrWgsLxog/rDQ3ioRuSW4O8ftWAbBACX1xrqyDCKeVfrXA
	 nltkJCpMu2uL8r7Q70MKfbvx2rP8zYwDWqWeKbmaqZD9S6/PmLmkQYXWS850nASMkNVm+
	 /4bFB3ALAW6605qfoif8The5d/fvauLX7yFdZZ/r7ZNiTEBphrULcbFcioOhUHs8PGb05
	 s5dmlP3Cw5Q0fHMlKFVjsM5MQ80QcuXPyR1E2TGYSOrDxAZBkGy0mUDxedbsuxv1c9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568015;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=DUJ5FoDzlFctG5NATLwZ/MWQgshoJPRcwl8p54GFD6Y=;
	b=fkPO0gF6pZDRa+s2Da1LDoWyR3JkiM7GgtNiVqXdiJE+bC5MqqNPis15idncosF7RhEZ
	 8wd2hgIAM5ELOfMZqoGySv2RGUcLdamXMml8Yp3nFd57jy0Exlh9qXG61+cqrLMCVlY8X
	 cDsFCIEbraX2kktVeYCFI2cUaLqWpjLYwmdJnbysSE6Sj4idwWSFfII/I4IBm3RpTQ1ob
	 ltkVERhFua9LabtA8L2OkcVWnTeVxumTywR61GAS8yUKIW42BX0LU/2kbFuYpqOQvPKXh
	 h91xvTtYYNABz0wzf9CdPBcIPSMuJEO0SsYSGo8aZWmHsJ0ANo9JGx6wroP9yEdioBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KFXw5Tj+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S4lCGNFu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69FC2606A336
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 04:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69FC2606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KFXw5Tj+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S4lCGNFu
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3beOS2598512
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 04:26:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DUJ5FoDzlFctG5NATLwZ/MWQgshoJPRcwl8p54GFD6Y=; b=KFXw5Tj+fiB86lo3
	PoOOxfYYyHTpouyiMs9e2STSRVQ1lOu2Hi0VDKQhO/vBbhlJmarwv7qSO32SKVE0
	AKb/0LDzPogO+GF+yuUCb0r07il+fQUleuPC6fVdQlaTIOIKxOvuI1i7nRzALG++
	jR2NW5tUrawk/WFzEBabLNSpLS3mkinQUly9TOFMOnyfUYGfPvihaUMzGMQNIZM6
	qrbG9v0iOpTiUZjXgbgrAg2iQa+2vmPgo2+06VFbj+suWAldefb/2aoe35l25Pum
	xhDX1HG0ycMsDxf0vhFM4X6N28kmaTsYBBMcAkQV7u+FyEC1dN5YTGD7EwlDc/30
	Y5P6IA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunuy6c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 04:26:54 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdb86c39250so1101806a12.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 20:26:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797568014; x=1798172814; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DUJ5FoDzlFctG5NATLwZ/MWQgshoJPRcwl8p54GFD6Y=;
        b=S4lCGNFuv2AM2wtkVnyFFcSLQonbza80JkiEqeh3bp40h290uW4Ag8WCTcwQv9J19H
         0dlc7iwibjpjJVjhE1JPSKEBl1neSoxCMshInpXuyaGb9zIRpWHuSyYmPnspDezRo5DX
         juQLGge0pcz/YZJ6IwjssAnKreH6jP+/jdVFSpsjaJq8ApMStBzXUck4OnURlDdZRO2S
         XTo/1L6bS4+w/n6P3KDhCkQEfuCKH+lXR2TWPy1HWewQEw/3vK2iTrQ38R3RxPQ2OuJq
         ZiRAbZ/cogGPJ5GCFTj4ewbqCRK+O5AfSSDAkhHdgY3TxeIrRldnS9MrwGGnIANxAbf4
         M5Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797568014; x=1798172814;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DUJ5FoDzlFctG5NATLwZ/MWQgshoJPRcwl8p54GFD6Y=;
        b=lWJRns6xPiovgWiqNFKJ9UEKqOl9mAXZDzFxXbb/HPcPKdDr5jZXIXunfBp2bOypw/
         foPdTLOhAMhZXh8Qs4PGCzdTgOesk2Mo1UtLcdEx6sxj9S7q0q9A4lbWBGZcQXs6Kcxx
         Mzc5e7buHMqB6I8LsAsnxPVjGMGHINaJlJkJKSuHYEcL+6lSONij7is9QVLDKAYCtjSJ
         qePjZ/18qx38a7fMOchxFU4sA/6v3ttG0QXGNoVZoHKvtNTSWxabE536Yfx1G58uy3bD
         zE1A2J0MnPk7xnSOD8+aeg5vzyIXlwplIb+ywMz2E4v0YSQbm0Lv2im1SvaJ57QEXNtr
         xNow==
X-Gm-Message-State: AB4q+uH5l5yX9Xzgq7YgPg8PO698QbYgUtM1w8zGWFR2V+teeudmlAiN
	Rpkz80qEA6t4m7FYYTQTl4ZPjTevwtlC5KfnE90A/+jO1jCUFfCkJdCZiOxNGBadLilDjvwY+wd
	yoxgCIzAi2RJrEPqpxhVNRMV1mOydyzyxCudnuxJPdwXbDJhprtZCaZJIE2zpqCua
X-Gm-Gg: AZFdTZdk7slVD3tkTACzXqWsd6+Wrb+XUruQ3aGqStrwCQmWLzhjhqCNjoG+eBq+Ho2
	3JFVwew/fXK26lr7jK76NARAZ4Yr6Bj5ukLOWIddRs3NF+wuEdYch7rYJiemgxS+e48XXu+E/0P
	Wq8ERTRkDxV3ofsDjCAWCujXqq6S7dDb3P6qTT2DiRddn83SQSLXX9Q+gkne0Qc2aTWSVUCsm3H
	o/wvBC9zgA9QkK9dHiLr0ICPFBte4sGkAZUsFebGGE86f681ygNUpC34ZqiYBQL7tfpSGhaPG8q
	IKZtztY9J43T6v5dEcvLKcgarAGsNNztPbybvdBuIhHkUFj7vdVisq74n+qXF0z//zpTojVAzZs
	VSWtQHbqQO1tTed5Eyv1P7DqLphV7enT/ygaDaFsJQiF43cbh2KzHG5Gogxs9PEGjaq53qqAetf
	HVCfT95QmB5QzYZOJC
X-Received: by 2002:a05:6a20:c701:b0:3fa:6965:fbd7 with SMTP id adf61e73a8af0-429ea19f369mr3925620637.43.1797568013884;
        Thu, 17 Dec 2026 20:26:53 -0800 (PST)
X-Received: by 2002:a05:6a20:c701:b0:3fa:6965:fbd7 with SMTP id adf61e73a8af0-429ea19f369mr3925595637.43.1797568013291;
        Thu, 17 Dec 2026 20:26:53 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae6489csm7249657a12.10.2026.12.17.20.26.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:26:53 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:26:40 +0800
Subject: [PATCH v9 2/3] nvmem: layouts: add Qualcomm EUI-48 address layout
 driver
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-nvmem-byte-mask-for-split-macaddr-v9-2-9529640df916@oss.qualcomm.com>
References: <20261218-nvmem-byte-mask-for-split-macaddr-v9-0-9529640df916@oss.qualcomm.com>
In-Reply-To: <20261218-nvmem-byte-mask-for-split-macaddr-v9-0-9529640df916@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797568002; l=9817;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=752cvPIaPgCrSBnXwe8QFSTS6ep7Rq8soEN9olEHTh4=;
 b=3JSEZKaJMLfmCj7aRsBc0BPW216kiXDXvwRZqHz3BcGhxtx+1P5w/4oihNOn5szepVTQoNjqx
 wLu7IzlvCV3ABzOVfGModV1P+gsuMLsIbhqrqe7JO4mv69XiHDPg0nG
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxNyBTYWx0ZWRfXw/9EKtP/AwyJ
 GacgDImssts5alrLcwUOymscoyNpjC8vzFmmVEfazcH/WMVnLXV72NOXv+VK8ictnf3kyR7ovdN
 JxrIrw2XJndSM+A5OvNm9jGMxigLJqs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxNyBTYWx0ZWRfXyum8rMOFiZkv
 XWMBykzuama0AsroD8IuaYvm2uVo2mL8SHoUg5OxZQKhHNzuQtcpAMqk20RyRNA/aocN1w5QYbj
 NHv1Wnnig5y1zNYBCwo1Lhvkh6xKjAZl79wz1LcvVnkP5RErP/hErPf1TetJA5i2lnZ3CHp/2qi
 slqgNhchbOChPr+PiRw5xQAgTSfkN+OZEOnAP1CXak2LCXFC3OnvwwIQnrWGkH18mKdKgu8MgWw
 KM9FOcYAq5yjCKpw7olqPjsYlzk+K31R22aDX9PFow57zU45uRfPTzaPRhl+C5n/j062cX8nD/R
 FzUgcQqhB53klGb2a++75qYdzADCaHS4NDyPRzja0kqUEDiFyQ7WfS+qyuNi0l30bnqcKnhGbqj
 GPoSfPvXdbENL4v18xsx4Mb7zQsNkAeRovYVcQEBQiRnuiEAtvGLFhBs8JyGERDPiZZ8uNMyXL3
 m42yu3MiLS+RtjXGCyQ==
X-Proofpoint-GUID: WHw2r5ujDmCF1QLOVdrhRQiM2MqD7CgI
X-Proofpoint-ORIG-GUID: WHw2r5ujDmCF1QLOVdrhRQiM2MqD7CgI
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b24b60e cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=ryQR_IISMLT5PO7ZSUgA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180017

Add an NVMEM layout driver for reading 6-byte EUI-48 addresses
(Ethernet, Wi-Fi, Bluetooth) from Qualcomm QFPROM.

Each cell node must carry qcom,byte-mask to select which physical bytes
within the eFuse span contribute to the 6-byte output. Bit i set means
byte i is included; selected bytes are compacted in ascending bit-index
order.

QFPROM hardware requires 4-byte word-aligned reads. Both the mask span
and the read length are validated against the device size at probe time
to prevent out-of-bounds hardware accesses.

A two-pass approach validates all cells before registering any. This
avoids partial registration when a DT error is detected mid-loop, since
the nvmem core does not clean up already-registered cells on
add_cells() failure.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 drivers/nvmem/layouts/Kconfig           |  11 ++
 drivers/nvmem/layouts/Makefile          |   1 +
 drivers/nvmem/layouts/qcom-eui48-addr.c | 225 ++++++++++++++++++++++++++++++++
 3 files changed, 237 insertions(+)

diff --git a/drivers/nvmem/layouts/Kconfig b/drivers/nvmem/layouts/Kconfig
index 5e586dfebe47..75b068e9f4bb 100644
--- a/drivers/nvmem/layouts/Kconfig
+++ b/drivers/nvmem/layouts/Kconfig
@@ -37,6 +37,17 @@ config NVMEM_LAYOUT_U_BOOT_ENV
 
 	  If unsure, say N.
 
+config NVMEM_LAYOUT_QCOM_EUI48_ADDR
+	tristate "Qualcomm EUI-48 address layout"
+	depends on OF
+	help
+	  Reads 6-byte EUI-48 addresses (Ethernet MAC, Wi-Fi MAC, Bluetooth
+	  BD) from Qualcomm QFPROM. Supports cells with non-contiguous byte
+	  layouts via a mandatory qcom,byte-mask property that selects and
+	  compacts physical bytes into the 6-byte output address.
+
+	  Say Y if your Qualcomm SoC stores EUI-48 addresses in QFPROM.
+
 endmenu
 
 endif
diff --git a/drivers/nvmem/layouts/Makefile b/drivers/nvmem/layouts/Makefile
index dd6c6c70b1a9..9ffaea6aac85 100644
--- a/drivers/nvmem/layouts/Makefile
+++ b/drivers/nvmem/layouts/Makefile
@@ -7,3 +7,4 @@ obj-$(CONFIG_NVMEM_LAYOUTS) += fixed-layout.o
 obj-$(CONFIG_NVMEM_LAYOUT_SL28_VPD) += sl28vpd.o
 obj-$(CONFIG_NVMEM_LAYOUT_ONIE_TLV) += onie-tlv.o
 obj-$(CONFIG_NVMEM_LAYOUT_U_BOOT_ENV) += u-boot-env.o
+obj-$(CONFIG_NVMEM_LAYOUT_QCOM_EUI48_ADDR) += qcom-eui48-addr.o
diff --git a/drivers/nvmem/layouts/qcom-eui48-addr.c b/drivers/nvmem/layouts/qcom-eui48-addr.c
new file mode 100644
index 000000000000..d563193ec6b4
--- /dev/null
+++ b/drivers/nvmem/layouts/qcom-eui48-addr.c
@@ -0,0 +1,225 @@
+// SPDX-License-Identifier: GPL-2.0-only
+// Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+/*
+ * Qualcomm EUI-48 address nvmem layout driver
+ *
+ * Every cell node under this layout must carry qcom,byte-mask: bit i set means
+ * physical byte i in the eFuse span contributes to the 6-byte output address.
+ * Valid bytes are compacted in ascending bit-index order; remaining output bytes
+ * are zeroed.  Even cells whose bytes are contiguous must set qcom,byte-mask
+ * explicitly (e.g. <0x3f> to select all six bytes in order).
+ *
+ * Example (SA8797P eth1 — physical bytes 0-4,6 are selected, skipping byte 5
+ * which belongs to eth0):
+ *   reg            = <0x0 0x7>;   // physical span: bytes 0-6
+ *   qcom,byte-mask = <0x5f>;      // bits 0,1,2,3,4,6 → output[0..5]
+ *
+ * QFPROM reads are 4-byte word-aligned; the driver aligns the read offset
+ * down and uses byte_shift to skip the leading padding bytes during extraction.
+ */
+#include <linux/bitops.h>
+#include <linux/etherdevice.h>
+#include <linux/kernel.h>
+#include <linux/module.h>
+#include <linux/nvmem-consumer.h>
+#include <linux/nvmem-provider.h>
+#include <linux/of.h>
+#include <linux/overflow.h>
+
+/* QFPROM register reads are 4-byte word aligned */
+#define QCOM_QFPROM_WORD_SIZE    4U
+
+/*
+ * Cell parameters are packed into the priv pointer — no heap allocation,
+ * no use-after-free risk if nvmem_unregister() races with nvmem_cell_read().
+ * Bits [PRIV_SHIFT_BITS-1:0] hold byte_shift (0–3).
+ * Bits [PRIV_SHIFT_BITS+31:PRIV_SHIFT_BITS] hold byte_mask (u32).
+ * On 64-bit kernels this always fits (fls(u32) + 2 ≤ 34 ≤ 64).
+ * On 32-bit kernels the driver rejects byte_mask values where
+ * fls(byte_mask) + QCOM_EUI48_PRIV_SHIFT_BITS would exceed 32.
+ */
+#define QCOM_EUI48_PRIV_SHIFT_BITS	2U
+#define QCOM_EUI48_PRIV_SHIFT_MASK	GENMASK(QCOM_EUI48_PRIV_SHIFT_BITS - 1, 0)
+
+static int qcom_eui48_post_process(void *priv, const char *id, int index,
+				   unsigned int offset, void *buf, size_t bytes)
+{
+	uintptr_t packed  = (uintptr_t)priv;
+	u32 byte_shift    = packed & QCOM_EUI48_PRIV_SHIFT_MASK;
+	u32 byte_mask     = packed >> QCOM_EUI48_PRIV_SHIFT_BITS;
+	u32 nbits         = fls(byte_mask);
+	u8 *out           = buf;
+	u32 out_idx       = 0;
+	u32 i;
+
+	for (i = 0; i < nbits && out_idx < ETH_ALEN; i++) {
+		if (byte_mask & BIT(i))
+			out[out_idx++] = out[i + byte_shift];
+	}
+	memset(out + out_idx, 0, ETH_ALEN - out_idx);
+
+	return 0;
+}
+
+static int qcom_eui48_validate_child(struct device *dev,
+				     struct nvmem_device *nvmem,
+				     struct device_node *child)
+{
+	u32 reg[2];
+	u32 byte_mask = 0;
+	u32 byte_shift;
+	u32 raw_len;
+	u32 offset;
+	int mask_ret;
+
+	if (of_property_read_u32_array(child, "reg", reg, 2)) {
+		dev_err(dev, "missing reg in %pOF\n", child);
+		return -EINVAL;
+	}
+
+	byte_shift = reg[0] % QCOM_QFPROM_WORD_SIZE;
+	offset     = reg[0] - byte_shift;
+
+	mask_ret = of_property_read_u32(child, "qcom,byte-mask", &byte_mask);
+	if (mask_ret) {
+		if (mask_ret == -EINVAL)
+			dev_err(dev, "%pOF: missing qcom,byte-mask property\n",
+				child);
+		else
+			dev_err(dev, "%pOF: malformed qcom,byte-mask: %d\n",
+				child, mask_ret);
+		return -EINVAL;
+	}
+	if (byte_mask == 0) {
+		dev_err(dev, "%pOF: byte-mask must not be zero\n", child);
+		return -EINVAL;
+	}
+	if (of_property_present(child, "bits")) {
+		dev_err(dev, "%pOF: bits and qcom,byte-mask are mutually exclusive\n", child);
+		return -EINVAL;
+	}
+
+	if (hweight32(byte_mask) > ETH_ALEN) {
+		dev_err(dev, "%pOF: byte-mask 0x%x has more than %d bits set\n",
+			child, byte_mask, ETH_ALEN);
+		return -EINVAL;
+	}
+	if ((u32)fls(byte_mask) > reg[1]) {
+		dev_err(dev, "%pOF: byte-mask 0x%x references bytes beyond reg size %u\n",
+			child, byte_mask, reg[1]);
+		return -EINVAL;
+	}
+	if ((u32)fls(byte_mask) + QCOM_EUI48_PRIV_SHIFT_BITS > BITS_PER_LONG) {
+		dev_err(dev, "%pOF: byte-mask 0x%x too large for pointer packing on %u-bit kernel\n",
+			child, byte_mask, BITS_PER_LONG);
+		return -EINVAL;
+	}
+	raw_len = ALIGN((u32)fls(byte_mask) + byte_shift, QCOM_QFPROM_WORD_SIZE);
+
+	if (size_add(offset, raw_len) > nvmem_dev_size(nvmem)) {
+		dev_err(dev, "%pOF: offset %u + raw_len %u exceeds device size %zu\n",
+			child, offset, raw_len, nvmem_dev_size(nvmem));
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+static void qcom_eui48_parse_child(struct device_node *child,
+				   struct nvmem_cell_info *info)
+{
+	u32 reg[2];
+	u32 byte_mask;
+	u32 byte_shift;
+
+	of_property_read_u32_array(child, "reg", reg, 2);
+	of_property_read_u32(child, "qcom,byte-mask", &byte_mask);
+
+	info->np   = of_node_get(child);
+	info->name = child->name;
+
+	byte_shift              = reg[0] % QCOM_QFPROM_WORD_SIZE;
+	info->offset            = reg[0] - byte_shift;
+	info->bytes             = ETH_ALEN;
+	info->raw_len           = ALIGN((u32)fls(byte_mask) + byte_shift,
+					QCOM_QFPROM_WORD_SIZE);
+	info->read_post_process = qcom_eui48_post_process;
+	info->priv              = (void *)((uintptr_t)byte_mask <<
+				 QCOM_EUI48_PRIV_SHIFT_BITS | byte_shift);
+}
+
+static int qcom_eui48_add_cells(struct nvmem_layout *layout)
+{
+	struct nvmem_device *nvmem = layout->nvmem;
+	struct device *dev = &layout->dev;
+	struct device_node *layout_node;
+	struct device_node *child;
+	int ret = 0;
+
+	layout_node = of_nvmem_layout_get_container(nvmem);
+	if (!layout_node) {
+		dev_err(dev, "add_cells: no nvmem-layout container node\n");
+		return -ENOENT;
+	}
+
+	/* 1: validate all cells before registering any */
+	for_each_child_of_node(layout_node, child) {
+		ret = qcom_eui48_validate_child(dev, nvmem, child);
+		if (ret) {
+			of_node_put(child);
+			goto out;
+		}
+	}
+
+	/* 2: register cells */
+	for_each_child_of_node(layout_node, child) {
+		struct nvmem_cell_info info = {};
+
+		qcom_eui48_parse_child(child, &info);
+		ret = nvmem_add_one_cell(nvmem, &info);
+		if (ret) {
+			of_node_put(info.np);
+			dev_err(dev, "failed to add cell %s: %d\n", info.name, ret);
+			of_node_put(child);
+			goto out;
+		}
+
+		dev_dbg(dev, "%pOF: added EUI-48 cell '%s' offset=%u bytes=%u raw_len=%zu\n",
+			child, info.name, info.offset, info.bytes, info.raw_len);
+	}
+
+out:
+	of_node_put(layout_node);
+	return ret;
+}
+
+static int qcom_eui48_probe(struct nvmem_layout *layout)
+{
+	layout->add_cells = qcom_eui48_add_cells;
+
+	return nvmem_layout_register(layout);
+}
+
+static void qcom_eui48_remove(struct nvmem_layout *layout)
+{
+	nvmem_layout_unregister(layout);
+}
+
+static const struct of_device_id qcom_eui48_of_match[] = {
+	{ .compatible = "qcom,eui-48-addr" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, qcom_eui48_of_match);
+
+static struct nvmem_layout_driver qcom_eui48_layout = {
+	.driver = {
+		.name           = "qcom-eui48-addr-layout",
+		.of_match_table = qcom_eui48_of_match,
+	},
+	.probe  = qcom_eui48_probe,
+	.remove = qcom_eui48_remove,
+};
+module_nvmem_layout_driver(qcom_eui48_layout);
+
+MODULE_DESCRIPTION("Qualcomm EUI-48 address nvmem layout driver");
+MODULE_LICENSE("GPL");

-- 
2.34.1

