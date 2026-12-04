Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365361;
	b=Ex7+952yoxBB3OLNsm5U4YWFiebL8pyFkXxPal5aVBoqIvycWN/hMLJe1+zFnUazE1eB
	 8FlGjKJCIxfiCUQnVTS4DotBH/iFs57cDX2ZaShjX2Nc4CUCKg182wblirong1oEOeBkU
	 5U72CP7WcX/9XjQbyY5eipNq8Z1JGJwegqcRaYga/IdVTMVvx7D+652wolczcqBqjD9ll
	 Oh6Ti789dCkJQoi2anY5bhut9CgwSoD2hEIy1TuQL2zUafTORYhCRj1r5R4JjdShZ6iYF
	 Z5m6crpe/ckw3bZ7IWmby9WAyjc3VWcZffBPaYRK/X3zgFjCOm0AMwCa16S3UJ/Vm1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365361;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1L7YPTowawjPjkmUAbxjbd0cAo5GRJW7ddP2hy31qP8=;
	b=FSdus0icO815CT8JU5BfbaUkkEZjl0tmA02+LxvNWTQ6KbIgsXtUaB9facPLggledmgh
	 jzSspCrOIcae3Lib2jCMUMWOJtjmNWVyLjhcVGUccoc56qzLRN2yZBmyP0R56BUwXSVGp
	 slDvydipt3fqAqOD1cqCYLPXQBe+xjdt774EBYK1UGFIboL8bw9ZQAdOH1acWtsf76BSw
	 G614fgwdjxlLx54t+11lnQOwju0bPgMpEcSbPUYY3JFo+7BvvFsNGCs14pW/EZOdsSVk2
	 3RMZFJ/s3nbhrTYPAyRz0RuZZQSHjM45sMMB0HlA73HFxa9OE559RtxaIZbcG3KB94A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lEzb2Raq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d8I5mROq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F1FC606A699
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 06:22:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F1FC606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lEzb2Raq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d8I5mROq
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45IRbX1541399
	for <devicetree@vger.kernel.org>; Fri, 4 Dec 2026 06:22:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1L7YPTowawjPjkmUAbxjbd0cAo5GRJW7ddP2hy31qP8=; b=lEzb2Raq5FeYCs2f
	Xi5nkv96aogfni6Z0o/fUvlC0McghXCNJ1518KILAbNVitSyl2LnTXi1nfEoZ4aj
	apRqqLEh0+24oE2Y+3SMOkyu2v5/Loxos2H3Z1/wxpxz2yka4Uytwd1+uqZbRKcq
	2YruQJm/I/yt38Yb/77Cay9hBzulf0izSTlQC6NfKCppOQtcS6DuxU77GlWTV9yr
	iQFTOR9m9dW5YBOkFARxT5sCmZTMYFLPdWtCf4Ia7alToxqakpw/WH8J5eWKEoZ3
	qIbvttIaMDNS5PASXn6bM+uMJAZOUKveW7UxaQrJ3N9gW/AM/8LPsMx+0OJFmKvR
	s7ACUA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq8ng6ha-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 06:22:39 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8d3a6306dadso422580b3a.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 22:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796365357; x=1796970157; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1L7YPTowawjPjkmUAbxjbd0cAo5GRJW7ddP2hy31qP8=;
        b=d8I5mROqKEOc25cnKi9yxrZPp2gNaDCyOvNghNCcrxQmLRLvG5jWLxufMB3O0kqVQz
         NY0Nn8BFQTbPxqgyMXqvuJDh00YAVXa8jcDfgkCjCct8lLRTlydub40zGO33DEfJXjuZ
         ACjZMECzL+6lt1ok9l/lAl+Rtd+p2IwwtjN0+B7K/vPMPUPmsm8H/aCCa1utDluA9PNw
         7PW7bWs/cTqc5a/G/xtDXcdrSt0k8TvCePGNkhHOYF/IcaMY1DhPDGP1FU5sKleibtCU
         2QLkeLqJQlsLhAjqejUzoE1pxfEfVh0HQ2UVHkwjjrUVstaBRGmDEZ3y+J/pRN3aCpqP
         xRrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365357; x=1796970157;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1L7YPTowawjPjkmUAbxjbd0cAo5GRJW7ddP2hy31qP8=;
        b=vdbB4uwSuu+Qs+l6Q4OYu3PXqHG3BvegJdeMA5pTjL0ubYnoMCD4lXKk4NoAbtyZEq
         zhRZau7lr5cNj1ixCKo3NGA+SBxR9PwsKT7llGYvIAwRaTyFbags4zYj5AvzkxNSUkIO
         ZghmD5nrByDvC8W08jLxaHyP4ZNd9UuRco923029jYox5H07FHoQ5sBMMy0Fa1Adm32H
         WAS5l8jwMs0SFtNIExRbQgwJ0749EU+CvIe3KfUGlMUGgvV7adpjvF5xsmoWNloohU6a
         eIiaSB+a8Sd3wN1baDipT8vq//8pe6oWVs5BPyvDdM5w5D8ICNBKenx1cBuQxGdJaIQZ
         vVMA==
X-Gm-Message-State: APuU4Z/J92IY8TaGRSO2pkEdXjE9PBPcKfjYm/y99Uyi3WoxQE+Ck09x
	hVRLME5X8nTITi4IpDphWOkSan/bByPCWa7frpO4oASyzwBSIVar56+lSh9Sf6QhISx9WQxMDEI
	TTg8rkfV9QieXAjKbSQPEtjFQWocnq1dy5NpRoqI8ZcopR5rqc/93N/W29qfxPciL
X-Gm-Gg: AZFdTZc9u9CvdAqXsq1RTSsQ/HYkul0WXXYpq7+V6HEnOcZV7hxagkMY9mxjM5d6luj
	Jzyv+GvRTsgxWy0GrI0lfDgDKP4g53WVTFrtzrHh/Q/1/iguSrvQKUIrh7Daw2Tz58QMrvZUbX3
	H8cwfXR5CoKJmWhsbXahDzwrB/Q5UrzcqSyatwPZ31DOe3LpfTiEioK+w7i7JnRVjTPg3kxzLf6
	804C7yKLIZnHNIDAfnVrxHeFh3+0KHMaC14Ekw9+jrtMLSNYUV8osHB2XXm33AXKglPQvoJVxB1
	lAI3hnUjwAlAfT4GzfsyjHeWN99Iy/TsrFdwmTHc+Y5JrpsjsIYgudGNc0i1PoubWceO96PEu/B
	sM4f7ypzkV5INpxS+NDKJKrPly48bNzbln/7jmzGl66B0CwsI6OOqO8TlpV+XCW68NhSzNR7vDC
	qI/bBh0XtWyoXe8X7WZs8RaeEQrXH/Jcl/
X-Received: by 2002:a05:6a00:2e97:b0:8a0:7c97:52a1 with SMTP id d2e1a72fcca58-8de2e5cf6f3mr1089997b3a.48.1796365356477;
        Thu, 03 Dec 2026 22:22:36 -0800 (PST)
X-Received: by 2002:a05:6a00:2e97:b0:8a0:7c97:52a1 with SMTP id d2e1a72fcca58-8de2e5cf6f3mr1089970b3a.48.1796365355902;
        Thu, 03 Dec 2026 22:22:35 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de1397d865sm806197b3a.56.2026.12.03.22.22.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:22:35 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 14:22:26 +0800
Subject: [PATCH v5 2/5] nvmem: layouts: add Qualcomm eFuse Ethernet MAC
 address layout driver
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
Message-Id: <20261204-nvmem-byte-mask-for-split-macaddr-v5-2-13c12a99383f@oss.qualcomm.com>
References: <20261204-nvmem-byte-mask-for-split-macaddr-v5-0-13c12a99383f@oss.qualcomm.com>
In-Reply-To: <20261204-nvmem-byte-mask-for-split-macaddr-v5-0-13c12a99383f@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796365347; l=8543;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=Y4jrHFshy5XRXDZ20J4rvKCbcILpx91keizEbtERYn8=;
 b=9hnOP0Z982ef0rKlLnq0E389sY8s7KshnTJzcVKJzDdtHFaKbg15DVB4M8xuKcZGFCk3OGyG6
 doLRZNxmahnDblmbBsRD1B3CV5HaPMji46gBQgqc8vGnvqiyFUGVT23
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-ORIG-GUID: wglNo7lIwo9R8xNUjgcBzfh7wt8sspWl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyNSBTYWx0ZWRfX9PkG9xGBGuTD
 LjAIvwUZEHFdsQA5DdYwe+/2EfutB1h8o15dD7HGdMWDUcaDeWJ7lTfVcgExIn6raIMPaEtbEGd
 W5fowhCWpJFSK6Lb4jdI9L9xYzUzbLM=
X-Authority-Analysis: v=2.4 cv=dqdOmFg4 c=1 sm=1 tr=0 ts=6b125c2f cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=0WXaSwNvcwcRLOVIoC4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyNSBTYWx0ZWRfX+CoHGfIo8B65
 X8ZnnFJ7sCGqyw3u1i2KPuQstCTnP9Ko3LYFCEGfGUz1uNlX1d73FuOuw/HhDKDhkjNoY2bBvn6
 Hbtwf49gQ+IRuNte907AgWXuBxRbKl9rBQRvGr3koNJB+D2jWAnyLupKhkKneGXggScAxqpCkzO
 pwYX8bX68GmI8aIerWbN4Nub14NXXi20wBJ8dN8/Yc/P18zEVTJE5TB6KkM8yz6rdXxq6BKbqHb
 OsgQXje3rqV7bRsa4Rk0yJ/qFxJaIYTgTD01HkTF4K2F4k3y9Ormj2qjyrstmL+aWIUc9Qeb0Q0
 QAPPxu7k/f4J2MfHdlLa7XDSl0p3ifGfV36cg+TKGM4aOo826oT0dtKOZBGJnGP54/t7QQvEqvj
 4INeGkx2PzXTqVEOqLKEgY7FCloTjF1MCyvVhWTD3F+d8cOBEuLuzOc2X1XGw6ebLLHLZLpy7aQ
 iEYyMGfZI/lZRzeN7VA==
X-Proofpoint-GUID: wglNo7lIwo9R8xNUjgcBzfh7wt8sspWl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 spamscore=0 clxscore=1015
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040025

Add an NVMEM layout driver for reading Ethernet MAC addresses from
Qualcomm eFuse (QFPROM). The driver supports two cell layouts:

- Contiguous: six consecutive eFuse bytes form the MAC directly.
- Non-contiguous: a byte-mask device tree property selects which
  physical bytes within the eFuse span contribute to the output MAC.
  Bit i set means byte i is included; selected bytes are compacted
  in ascending bit-index order into a 6-byte output.

QFPROM hardware requires 4-byte word-aligned reads. For non-contiguous
cells the actual read length is ALIGN(fls(byte_mask), 4); for
contiguous cells it is ALIGN(ETH_ALEN, 4). Both paths are validated
against the eFuse device size at layout probe time to prevent
out-of-bounds hardware accesses.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 drivers/nvmem/layouts/Kconfig        |  11 ++
 drivers/nvmem/layouts/Makefile       |   1 +
 drivers/nvmem/layouts/qcom-eth-mac.c | 203 +++++++++++++++++++++++++++++++++++
 3 files changed, 215 insertions(+)

diff --git a/drivers/nvmem/layouts/Kconfig b/drivers/nvmem/layouts/Kconfig
index 5e586dfebe47..d60bce199b8e 100644
--- a/drivers/nvmem/layouts/Kconfig
+++ b/drivers/nvmem/layouts/Kconfig
@@ -37,6 +37,17 @@ config NVMEM_LAYOUT_U_BOOT_ENV
 
 	  If unsure, say N.
 
+config NVMEM_LAYOUT_QCOM_ETH_MAC
+	tristate "Qualcomm Ethernet MAC address layout"
+	depends on OF
+	help
+	  Reads Ethernet MAC addresses from Qualcomm eFuse (QFPROM).
+	  Supports cells with non-contiguous byte layouts via an optional
+	  byte-mask property that selects and compacts physical eFuse bytes
+	  into the 6-byte output MAC address.
+
+	  Say Y if your Qualcomm SoC stores Ethernet MAC addresses in eFuse.
+
 endmenu
 
 endif
diff --git a/drivers/nvmem/layouts/Makefile b/drivers/nvmem/layouts/Makefile
index dd6c6c70b1a9..127a4aae420d 100644
--- a/drivers/nvmem/layouts/Makefile
+++ b/drivers/nvmem/layouts/Makefile
@@ -7,3 +7,4 @@ obj-$(CONFIG_NVMEM_LAYOUTS) += fixed-layout.o
 obj-$(CONFIG_NVMEM_LAYOUT_SL28_VPD) += sl28vpd.o
 obj-$(CONFIG_NVMEM_LAYOUT_ONIE_TLV) += onie-tlv.o
 obj-$(CONFIG_NVMEM_LAYOUT_U_BOOT_ENV) += u-boot-env.o
+obj-$(CONFIG_NVMEM_LAYOUT_QCOM_ETH_MAC) += qcom-eth-mac.o
diff --git a/drivers/nvmem/layouts/qcom-eth-mac.c b/drivers/nvmem/layouts/qcom-eth-mac.c
new file mode 100644
index 000000000000..990b096a0a5f
--- /dev/null
+++ b/drivers/nvmem/layouts/qcom-eth-mac.c
@@ -0,0 +1,203 @@
+// SPDX-License-Identifier: GPL-2.0-only
+// Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+/*
+ * Qualcomm Ethernet MAC address nvmem layout driver
+ *
+ * Each cell node carries an optional "byte-mask" — a bitmask where bit i
+ * means physical byte i in the eFuse span contributes to the output MAC.
+ * Valid bytes are compacted in ascending bit-index order into output
+ * positions 0..hweight(byte-mask)-1; remaining output bytes are zeroed.
+ * Without "byte-mask" the cell is read as a plain contiguous ETH_ALEN block.
+ *
+ * Example (SA8797P eth1 — physical bytes 0-4,6 are the MAC, byte 5 belongs
+ * to eth0 and must be skipped):
+ *   reg       = <0x0 0x7>;   // physical span: bytes 0-6
+ *   byte-mask = <0x5f>;      // bits 0,1,2,3,4,6 → output[0..5]
+ *
+ * QFPROM reads are 4-byte word-aligned; raw_len is rounded up accordingly.
+ */
+#include <linux/bitops.h>
+#include <linux/etherdevice.h>
+#include <linux/kernel.h>
+#include <linux/module.h>
+#include <linux/nvmem-consumer.h>
+#include <linux/nvmem-provider.h>
+#include <linux/of.h>
+#include <linux/slab.h>
+
+/* QFPROM register reads are 4-byte word aligned */
+#define QCOM_QFPROM_WORD_SIZE    4U
+
+struct qcom_eth_mac_priv {
+	u32 byte_mask;
+	u32 raw_len;
+	struct device *dev;
+};
+
+static int qcom_eth_mac_post_process(void *priv, const char *id, int index,
+				     unsigned int offset, void *buf, size_t bytes)
+{
+	struct qcom_eth_mac_priv *p = priv;
+	u8 *out = buf;
+	u32 out_idx = 0;
+	u8 *raw;
+	u32 i;
+
+	raw = kmemdup(buf, p->raw_len, GFP_KERNEL);
+	if (!raw)
+		return -ENOMEM;
+
+	memset(out, 0, bytes);
+
+	for (i = 0; i < p->raw_len && out_idx < bytes; i++) {
+		if (p->byte_mask & BIT(i))
+			out[out_idx++] = raw[i];
+	}
+
+	kfree(raw);
+	dev_dbg(p->dev, "post_process %s: mask=0x%02x out=%pM\n",
+		id, p->byte_mask, out);
+	return 0;
+}
+
+static int qcom_eth_mac_add_cells(struct nvmem_layout *layout)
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
+	for_each_child_of_node(layout_node, child) {
+		struct nvmem_cell_info info = {};
+		u32 reg[2];
+		u32 byte_mask = 0;
+
+		if (of_property_read_u32_array(child, "reg", reg, 2)) {
+			dev_err(dev, "missing reg in %pOF\n", child);
+			ret = -EINVAL;
+			goto out;
+		}
+
+		info.name   = child->name;
+		info.offset = reg[0];
+		info.bytes  = ETH_ALEN;
+		info.np     = of_node_get(child);
+
+		of_property_read_u32(child, "byte-mask", &byte_mask);
+
+		if (byte_mask) {
+			struct qcom_eth_mac_priv *priv;
+			u32 raw_len;
+
+			if (hweight32(byte_mask) > ETH_ALEN) {
+				dev_err(dev, "%pOF: byte-mask 0x%x has more than %d bits set\n",
+					child, byte_mask, ETH_ALEN);
+				of_node_put(info.np);
+				ret = -EINVAL;
+				goto out;
+			}
+
+			raw_len = ALIGN((u32)fls(byte_mask), QCOM_QFPROM_WORD_SIZE);
+
+			dev_dbg(dev, "%pOF: byte_mask=0x%x hweight=%d raw_len=%u\n",
+				 child, byte_mask, hweight32(byte_mask), raw_len);
+
+			if (info.offset + raw_len > nvmem_dev_size(nvmem)) {
+				dev_err(dev, "%pOF: offset %u + raw_len %u exceeds device size %zu\n",
+					child, info.offset, raw_len,
+					nvmem_dev_size(nvmem));
+				of_node_put(info.np);
+				ret = -EINVAL;
+				goto out;
+			}
+
+			priv = devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
+			if (!priv) {
+				of_node_put(info.np);
+				ret = -ENOMEM;
+				goto out;
+			}
+
+			priv->byte_mask        = byte_mask;
+			priv->raw_len          = raw_len;
+			priv->dev              = dev;
+			info.raw_len           = raw_len;
+			info.read_post_process = qcom_eth_mac_post_process;
+			info.priv              = priv;
+		} else {
+			/* contiguous cell: word-align the read to avoid read overlap */
+			info.raw_len = ALIGN(ETH_ALEN, QCOM_QFPROM_WORD_SIZE);
+
+			if (info.offset + info.raw_len > nvmem_dev_size(nvmem)) {
+				dev_err(dev, "%pOF: offset %u + %zu exceeds device size %zu\n",
+					child, info.offset, info.raw_len,
+					nvmem_dev_size(nvmem));
+				of_node_put(info.np);
+				ret = -EINVAL;
+				goto out;
+			}
+		}
+
+		ret = nvmem_add_one_cell(nvmem, &info);
+		if (ret) {
+			of_node_put(info.np);
+			dev_err(dev, "failed to add cell %s: %d\n", info.name, ret);
+			goto out;
+		}
+
+		dev_dbg(dev, "%pOF: added cell '%s' offset=%u bytes=%u raw_len=%zu\n",
+			 child, info.name, info.offset, info.bytes, info.raw_len);
+
+		/*
+		 * Mark the cell fwnode as not-a-device so fw_devlink stops
+		 * blocking ethernet on this supplier link.  Must be called
+		 * after nvmem_add_one_cell() so the fwnode exists.
+		 * fw_devlink_refresh_fwnode() cannot be used here because the
+		 * efuse device is still in probe and not yet DL_DEV_DRIVER_BOUND.
+		 */
+		fw_devlink_purge_absent_suppliers(of_fwnode_handle(child));
+	}
+
+out:
+	of_node_put(child);
+	of_node_put(layout_node);
+	return ret;
+}
+
+static int qcom_eth_mac_probe(struct nvmem_layout *layout)
+{
+	layout->add_cells = qcom_eth_mac_add_cells;
+
+	return nvmem_layout_register(layout);
+}
+
+static void qcom_eth_mac_remove(struct nvmem_layout *layout)
+{
+	nvmem_layout_unregister(layout);
+}
+
+static const struct of_device_id qcom_eth_mac_of_match[] = {
+	{ .compatible = "qcom,efuse-eth-mac" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, qcom_eth_mac_of_match);
+
+static struct nvmem_layout_driver qcom_eth_mac_layout = {
+	.driver = {
+		.name           = "qcom-eth-mac-layout",
+		.of_match_table = qcom_eth_mac_of_match,
+	},
+	.probe  = qcom_eth_mac_probe,
+	.remove = qcom_eth_mac_remove,
+};
+module_nvmem_layout_driver(qcom_eth_mac_layout);
+
+MODULE_DESCRIPTION("Qualcomm Ethernet MAC nvmem layout driver");
+MODULE_LICENSE("GPL");

-- 
2.34.1

