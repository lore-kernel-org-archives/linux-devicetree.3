Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641138;
	b=L9bi6gwQHFKmq54SckqgxbJK9N77s8CR3eM0QtzC1vXil78S40rMD0UcCFJgx9wx5Sam
	 UmtFFaD0Xn8m5wngZQJvsI6QsY93KZX1B8ebpuYeE+/iMyAkQQ+qrSRlJqVFiFhbwWFo/
	 DHh51sHxqh9qViB4ghuKhx9bDmJEDpFNlbFWGySBXG/WKFmMqaq9UMEoVlFW3ZAojjvMd
	 Sz1lfJuKgoPHtb6MaTMiidcugvQFK7q4qc6cAqvI5t/le5Ix3r/SYX2Zr92WwOhF+Xp4T
	 cAm7PsopQX/t6eQzzPLUMhQehvaMlfUkoU2BtyjYYH2RrztFqaUgFhV5VPQ+xXIHaUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641138;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LP+DzyZqXt7OrWxihZ4ePNsrawW0fY64Bt3g6htd0JQ=;
	b=sXQyh6uPe4fRUCk45JPz59swNf4o7dlkaykyBGjpEnZXU9H0GviB507KFw3fTOdr6E2s
	 NQLG+IgRl9uLK/d3MoTbwq+yk3XNF5nQMr+PaF2LZWhWeJ0sH7eMFFmUj43H8N5oH56iu
	 XQDbuzu6uk+33U8/xVPQ4IDzl2H/oEGKJsoWZ7hMNfUj/M/zZci742kfHAme3usZb4Gw9
	 QhyG0dYvc7Rj7lxkgJiBBWBZwkO36890dvC31SHAjd0BVIvkwccCOr25FrV6jR/vjT8cJ
	 P/VJRLLNx+ndmFoyOmMKZpEF8fhuwSCdWDWOpUtiITDRzEmlPj9/Cvu2pezqcxpaRBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xuyrutc2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YUylxD4i;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A89E2606A33B
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 10:58:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A89E2606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xuyrutc2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YUylxD4i
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7APqfP1527211
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 10:58:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LP+DzyZqXt7OrWxihZ4ePNsrawW0fY64Bt3g6htd0JQ=; b=Xuyrutc22mxMMhlj
	/ZVba+fhyYbTalRetfvV6KoRSvoo5QA65MtI6+N+CMD7atfX53I1DTTJUNeiivMF
	hZ8uzGuJXrfQP+Tx+8wTmZIhtCxCOiuYMcnwiR29zliZ5woV8RDT0zL4eilxnSYE
	Zb/3H5zrNQ2QywSyuEceYfaqTxq16+pJYupxjGpL6lheB3QLLHUIKau0w2gBXoDV
	D46k+8hxRDY4VnZnEouyTyKrl0GbyuXrw9NWfPlrVzmtboJeTgw/OrmqV4Tj2hJT
	xrczgGqCYHPneKXryeYKXfZwBALdmVNlbp3kJKFYgoud2nCWFyJPzuXNHc3RLN+5
	MWOlzA==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsg676-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:58:56 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce13c91257dso736249a12.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 02:58:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796641136; x=1797245936; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LP+DzyZqXt7OrWxihZ4ePNsrawW0fY64Bt3g6htd0JQ=;
        b=YUylxD4iXOTVgLQMeKuHBlUfF90TIzyDXtn//iCX9YUz7UZr9VloQUlpvDSiAIkX0S
         uFgyUC6PY7plpRPKcvsekix5cOZkn684tHUV/FEI/0DtCxg5oO8qYAfSMieskRA6w9rC
         /QI11dDoNSM+qHufRSUf3iszFGiQqK2DbjwpX7sCMKERFnmdZ5NmQcActV7/boXvwOgS
         w8g/N31Vf3kHe+uIhGb/DJ0LuW0W7fGhX9uHdrxmP1O1clu4zxhKyJWbR8nXpBYppspP
         waCkJKWhKYFxjbF1sxYyqSM310l8J1lYK/Xh3R8XEmrybbV2jo/2JX0pe2Ew6Jxn90iD
         8XDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796641136; x=1797245936;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LP+DzyZqXt7OrWxihZ4ePNsrawW0fY64Bt3g6htd0JQ=;
        b=ynD6wAzXHRXBPPZxOfQFGWKztWxCO1EXhqx7iVHFAe+KqWJ/4z7MYWweSJELXowXa0
         mi3HgWPKG4hfu+k2ptu8YzLOf2Wpxk9yXXHrP/yi8oRaJ3MIT/pXaNDZkDrj+3HxSaU5
         VuS9G7YLAs1E+HtxcgvaydAh3kOoQ8MCh9c3WkbFOtiMICO4GjLdldRKa/ygXsZTV3AQ
         WVo+DEHL8XNOFq0e9/h4SJsZMocJi06z4TZh8TCH28xP38ZoobAMN/cscXOO9C6IJ8fA
         UAPdMGHa0N3Lb3BbPRvwbh9V+E8kpzvtMlKT+NAYsSVexXMa10Lf59IyPNLacF3s1brc
         u75Q==
X-Gm-Message-State: AB4q+uF6BDArN2zQFOK+CFyxmcfD5dwIekrVws2Q0jJV/BLwvsp2qjP2
	pKyeY5RWBeWSsdyuk3U10LH58kALNvPPUCserE9JIKWG3OCfEMuqVijOP274xW3mgSDG7ilg3pS
	sWuLN9+86GwXXiookDVY81CJhwNkg8l18WgV4QDKOSIszcihW0TC04mIKABPcxNiR
X-Gm-Gg: AZFdTZdEH+OpLbN5QkuVfmL7v5Q65UhGzV9XNKiiCYO9In1RqZLqGzW5t8YPtkiJyve
	B9KNhvZS/KhgMwcYKSGFcQ/OiMLPUxjVsLkvlFiKs68ZLi2T5cooDxiOcjioEAL1Lz/FxfM4Y5E
	CnYIJYUw6TERKglRjKKd/5Gj4AHDloDqN0XEhLH347j3HEiD6nddL3fyGtgfoC7gqBa52mqVUC/
	mp1S9Q44GYAQid574b6hgyhzRdwdgdP0/LfS4CDLIu785nn5SqkQkQE2eRaLmlB3+jhY6ncS99+
	C72VpFtbT9agoVImMqHKy7r7zDPwmoplsqKkMv7bFx+yr1y7K9kQfwmLyC72XIULq82h6bxUTZM
	Tt6Ridjc1jdoEwbBAsBJRFLzWrrZG4u4+VCfs7m9ro7ZDX+2HTjgaLeQvydl9KYfjEA5jcY5uW6
	pQst4PYzzuXjBtH4YJ9ub05kFJ2YWxt3lp
X-Received: by 2002:a17:90b:274d:b0:3a8:cb54:e135 with SMTP id 98e67ed59e1d1-3b5e06579c8mr8659671a91.19.1796641135755;
        Mon, 07 Dec 2026 02:58:55 -0800 (PST)
X-Received: by 2002:a17:90b:274d:b0:3a8:cb54:e135 with SMTP id 98e67ed59e1d1-3b5e06579c8mr8659645a91.19.1796641135198;
        Mon, 07 Dec 2026 02:58:55 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm21914978a91.12.2026.12.07.02.58.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:58:54 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 18:58:39 +0800
Subject: [PATCH v6 2/5] nvmem: layouts: add Qualcomm eFuse Ethernet MAC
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
Message-Id: <20261207-nvmem-byte-mask-for-split-macaddr-v6-2-a2598b14abbb@oss.qualcomm.com>
References: <20261207-nvmem-byte-mask-for-split-macaddr-v6-0-a2598b14abbb@oss.qualcomm.com>
In-Reply-To: <20261207-nvmem-byte-mask-for-split-macaddr-v6-0-a2598b14abbb@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796641126; l=8996;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=7enn7lHNnhFY9EEqHHO+eKIDgUmtnar8JRFnX9tsjKU=;
 b=uUfemyoWdr8cIL7ZtRdEZSh8XH12bpQy7P+pZB2C/NkoDxdnkOl0eYlW8G+s5xt0ZDxoToIM2
 GNcsVexnbDRAFXsep0XFj7qABO4YBc7Csm7AR7a46HtGjtEem6coPD+
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfXzHN8V0aafN3w
 fUvEovwaB2+phVoIOinqe3YsO1S41VJ2j/egM5xtIgpQJpQsemAIC8FNOmC9pq/78NAE5yQpG9y
 IHUwC9GRnqnfhMjFQh/Ypu2B9n0XmQ0=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b169170 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=0V3uAlEoowdFN_9lglMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-ORIG-GUID: mZY-E2PTthBJFhmviE7U60XhtbZGWisB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX61IBe2uIGcTD
 9fU6udNikh7+/KJQa3T088fmX3VuRFsSBEdTBJa8GVevOTiCbZU+8Q40j2jBkArKgryPoMtwpEA
 x0d//cl0BbWz9gn2v4/Mk01VUqDZcv7WQQpegYyX9WENOG+VI4twNZgym3KV9KZ9GFGkUIH3+th
 CW5vSRiB4ciWZERltrzasswfjz5s8b4QXVMekPvzKnSgcyftsTP2x+CR4zyuqKg2RYN6YnaaFuI
 OkQlSw/zbuu1+DqEcXYpKk2hxDRRAoQJqBb3YCQ4hytb20yk2MGXKfkFrGDp3GZidcwcIZDjexF
 OL4N+FT+8Xmk07o0Abv2e0A8cEGoWIVexLaccQE+mZ+5eG9zTkUgdYTuFU/B4sSUvO+ked35ESe
 C7wcOaMFOXjS/z6FSjPIkDDhDAUszlf8xCq3Os906BM3aGvidlxfRusFcdTVb23UpiLCYuppRiq
 cMFJj6SLRLy+QKCWtvQ==
X-Proofpoint-GUID: mZY-E2PTthBJFhmviE7U60XhtbZGWisB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070033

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

fw_devlink_purge_absent_suppliers() is called after all cells are
registered to close a rare but permanent probe-deferral race: if
fw_devlink evaluates a consumer's supplier links before add_cells()
completes, it marks the cell fwnode as permanently absent, blocking
the consumer driver without retry.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 drivers/nvmem/layouts/Kconfig        |  11 ++
 drivers/nvmem/layouts/Makefile       |   1 +
 drivers/nvmem/layouts/qcom-eth-mac.c | 205 +++++++++++++++++++++++++++++++++++
 3 files changed, 217 insertions(+)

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
index 000000000000..91ec5b513a52
--- /dev/null
+++ b/drivers/nvmem/layouts/qcom-eth-mac.c
@@ -0,0 +1,205 @@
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
+	u32 i;
+
+	/* out_idx <= i always holds, so reading out[i] before writing out[out_idx] is safe */
+	for (i = 0; i < p->raw_len && out_idx < bytes; i++) {
+		if (p->byte_mask & BIT(i))
+			out[out_idx++] = out[i];
+	}
+	memset(out + out_idx, 0, bytes - out_idx);
+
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
+		struct qcom_eth_mac_priv *priv;
+		u32 reg[2];
+		u32 byte_mask = 0;
+		u32 raw_len;
+		int mask_ret;
+
+		if (of_property_read_u32_array(child, "reg", reg, 2)) {
+			dev_err(dev, "missing reg in %pOF\n", child);
+			ret = -EINVAL;
+			goto out;
+		}
+
+		info.name   = child->name;
+		info.bytes  = ETH_ALEN;
+		info.np     = of_node_get(child);
+
+		if (reg[0] % QCOM_QFPROM_WORD_SIZE) {
+			dev_err(dev, "%pOF: offset 0x%x is not %u-byte aligned\n",
+				child, reg[0], QCOM_QFPROM_WORD_SIZE);
+			of_node_put(info.np);
+			ret = -EINVAL;
+			goto out;
+		}
+
+		info.offset = reg[0];
+
+		mask_ret = of_property_read_u32(child, "qcom,byte-mask", &byte_mask);
+		if (!mask_ret && byte_mask == 0) {
+			dev_err(dev, "%pOF: byte-mask must not be zero\n", child);
+			of_node_put(info.np);
+			ret = -EINVAL;
+			goto out;
+		}
+
+		if (byte_mask) {
+			if (hweight32(byte_mask) > ETH_ALEN) {
+				dev_err(dev, "%pOF: byte-mask 0x%x has more than %d bits set\n",
+					child, byte_mask, ETH_ALEN);
+				of_node_put(info.np);
+				ret = -EINVAL;
+				goto out;
+			}
+			if ((u32)fls(byte_mask) > reg[1]) {
+				dev_err(dev, "%pOF: byte-mask 0x%x references bytes beyond reg size %u\n",
+					child, byte_mask, reg[1]);
+				of_node_put(info.np);
+				ret = -EINVAL;
+				goto out;
+			}
+			raw_len = ALIGN((u32)fls(byte_mask), QCOM_QFPROM_WORD_SIZE);
+		} else {
+			/* contiguous: use a full consecutive mask */
+			byte_mask = (1U << ETH_ALEN) - 1U;
+			raw_len = ALIGN(ETH_ALEN, QCOM_QFPROM_WORD_SIZE);
+		}
+
+		dev_dbg(dev, "%pOF: byte_mask=0x%x raw_len=%u\n",
+			 child, byte_mask, raw_len);
+
+		if ((size_t)info.offset + (size_t)raw_len > nvmem_dev_size(nvmem)) {
+			dev_err(dev, "%pOF: offset %u + raw_len %u exceeds device size %zu\n",
+				child, info.offset, raw_len, nvmem_dev_size(nvmem));
+			of_node_put(info.np);
+			ret = -EINVAL;
+			goto out;
+		}
+
+		/* allocate against nvmem parent so priv outlives layout unbind */
+		priv = devm_kzalloc(layout->dev.parent, sizeof(*priv), GFP_KERNEL);
+		if (!priv) {
+			of_node_put(info.np);
+			ret = -ENOMEM;
+			goto out;
+		}
+
+		priv->byte_mask        = byte_mask;
+		priv->raw_len          = raw_len;
+		priv->dev              = layout->dev.parent;
+		info.raw_len           = raw_len;
+		info.read_post_process = qcom_eth_mac_post_process;
+		info.priv              = priv;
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
+	}
+
+	if (!ret) {
+		for_each_child_of_node(layout_node, child)
+			fw_devlink_purge_absent_suppliers(of_fwnode_handle(child));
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

