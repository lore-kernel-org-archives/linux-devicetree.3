Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216110;
	b=RndHxS1yKU+elxXp+CUKAxtxtfTOl9Q7w1WiwEcm8hcX3HpOISGTQdPWVDbMiG78mKBJ
	 mRrHA5pi5s4m5IGtwjJMb4pAzqThZmIBnNx5rm4BDw4XkBsbunY4UYoJ1sU2eiMLlmIp1
	 OeP1XypoZDDiV7UqPwjcyWxcHyFFYmZtq9izHQNP8HC1EasGd45ovcHeduHbP0fRBIG0l
	 EUva/imG9u4VXat/nGCYGDBBl21QbM0ab1tP9sy14h3YZXOS0adxGUjFPWwJ2FMsypOOO
	 U6hAOiO1pcM2wfB+fXmDs8my+54cvQOmamwpmMt0rrDFZUlJa1H2MvpGkkPkV1y7iTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216110;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BHTZZBqHy6rKLJrAOSLyv48wCntjDYxJniInyEGt8BE=;
	b=qmm3EItMKzM17QIY6GYD1X3DNmeynnLhEm93DA/VPqAOtoTyXlBLSEZCPuDahrgBJs/q
	 UeDcemqRfXT3V6o2EDJB8arFsmCFFJN4G/nFTMywqiGeNAQp2X6GLtT0mWIgB92dpWkqA
	 bHr+lmLwmBQZKKxOYVrQ7wGim4yO/yqBY1w7o29qmpTay3fbW4ef461zikS5mWburlcRt
	 G/Q5bv2sqb5JiqcDZUwoCF5YGej0JrphtrrUw+eipm8SsvfsaejlK6CL+PVbsJvrJ1psn
	 DdA34xiUHg/Mk/AMChvPS/gkV4ktpUpdOdNluUKdvXFvqgpujmGRbTG+7BcHxFSEH9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H5C92dCq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VGKRuz2M;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CE60606A321
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 16:28:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CE60606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H5C92dCq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VGKRuz2M
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG1Ghn1040631
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 16:28:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BHTZZBqHy6rKLJrAOSLyv48wCntjDYxJniInyEGt8BE=; b=H5C92dCqAUbap0Yy
	DDcIssR0hQ9Y1tvUVJXIhwDxltRQEXfto31dsmU7bKNwhlELTY5SO5WBBxsTGRWl
	kJv7z5hgfF1NwoOr8iWNbS6n5G6DREPlbveC995/a0ZcVk2rAq7g9XeJ/mVjcf9y
	dfyFdnCw5HEcehv5T7kAN76yVw564/JQ5ZSyEpOHIbkxTwbr4ayhWNIrw8sZnyX/
	rY3q08FNSOCRiQdgRSTW9cuAyRJ1sSSogehOxldp26TpfnCwEX2qhu42GL5Rrdta
	FpxtmJu16PLSx4rnyIPleecZWCE1DmlyKIbwW5ZWFP5ak0j8qMiiJ060ZClkRAvR
	z/tTYQ==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js278bmw8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 16:28:28 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1d1abd4ed9aso1961255c88.0
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 08:28:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798216107; x=1798820907; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BHTZZBqHy6rKLJrAOSLyv48wCntjDYxJniInyEGt8BE=;
        b=VGKRuz2MjPzSGcB6fLLEJYQ1khw77bUARf4vu3hiBq07fKE4wav6iyn2JoEzs57x01
         xfWjOI11QcdKJZetaAweinR5zKg8bezNxdADXs4yK5CL9l2oSj7NZx0f8nZ4Vl+SY5rx
         jLHuYaXQfMS4OsitEY9SGkbpbHkcsWVE1suYX0IkVWIH+iTqD35Ez/6mnjCQ2jmPX0/V
         Vl1bnEMW4L3bQ6MMZaSLoaNY5rThGlKrcPG02bbxgZmmlqks9dfMWFnnlHG2OnzPPT8r
         Cgc1C7r+3SIMctgnkHmLGyTlOaWRfRAY7oFknGxEivyr9KD9W1w5XaWel0+64suxnY4d
         jgaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798216107; x=1798820907;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BHTZZBqHy6rKLJrAOSLyv48wCntjDYxJniInyEGt8BE=;
        b=P/0x+6R5YTyH1cETSrMJ4+6W+/Y3TPzRryt7gT6CHUZ7iVtSkP6yomqqOjAHSqvuwg
         Mxea73PKLOfkhhNWt5/oarLuipp7xhhqe5QMd2l9tUN4lRE+Q2IHUHCIAYza5BcaJtTe
         gwQEPj7H3E8xemyPOHrCXu98GHHeWUr/7wL69CKyhQgWZY/z0/v0oxoK1SrKSltNd1YC
         Cc5Hv5W/adgLf9i32D2TQOHNjqCpvERz/9LFow9o1e5qH3ZW0PuiDVGce13Z1pmv+He1
         bYoqbldzVQl1N/U2ks1fBtam3Szd3V+035Pu6vEQkp1kTdbV6vmPEEnhGDlX4pnA7H0m
         J06Q==
X-Forwarded-Encrypted: i=1; AL+hErFY9rDQEDG79h0B6KS13YQ4MriB/ejNc0Laop9/Slto1OsxJn4tUQFt+5XUlbZOwXtzXsrkozMaOT2i@vger.kernel.org
X-Gm-Message-State: AB4q+uH+d7ACjVh5R32ag46aaEoLF9bOmhmS9OA3DsXiRm9fLNhr2I+/
	pZboSWpDgN/bFfPV8rPDPoWYH01SUrV8FUA7FAJeUm4xz4aeNOYHB1+OgZLKlHfENv2cI85ONZv
	qG/UZ7Ak99IdR/U3vWiOBASwQDcnxqP2ei6F44zb3Ad3d7Ytwk8QXJAoNulLmAf6j8+F+K3Ll
X-Gm-Gg: AZFdTZf2nZPiH/YwmISemkGbpdpA4AdlzvMM79Ez+Tr4/DIUMd7NRsYzDOdXzuImz93
	CwcuE33HA83L9NOoHgwUt5aJCC1k9l68DtxjJ9XbpR2HUZDeBrsbyaIEpggLTha/yphtJttda0N
	B3H8Reb2/stWINYR8KAncslssxx6qcWhxnuIIpb135Wgi+wdpQJ1AeqVLeb5IWv2YTQ1/5Uvabu
	taM9IoTEQxXegYv8V27axJCJaY1qFIN1Q9bxM8zAR1Mt/CA46fZVYC2ZbmBR4fGcOw8bd2+wcYs
	fWthxfwsfhIQK0Go7U2ZU8F4affKyj5fNHE6avXpt4n5NOEcEQNHCfv/Fys8U6rkqXF5gHPVPPe
	OpkRWRFQ2+8yYcUsqjyjf5rLzwpIuPw7ydl6j+3rlOCs6WiJD7ymrbS9+OcISo0ADzyMQyDhhBh
	k6OJVZ5SZsKTRav50=
X-Received: by 2002:a05:701a:814c:20b0:1c5:17fa:3e71 with SMTP id a92af1059eb24-1c9b373467fmr11112734c88.1.1798216107497;
        Fri, 25 Dec 2026 08:28:27 -0800 (PST)
X-Received: by 2002:a05:701a:814c:20b0:1c5:17fa:3e71 with SMTP id a92af1059eb24-1c9b373467fmr11112703c88.1.1798216106939;
        Fri, 25 Dec 2026 08:28:26 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm59840220c88.1.2026.12.25.08.28.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:28:26 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 21:57:40 +0530
Subject: [PATCH v2 04/11] clk: qcom: common: Add helpers to control clocks
 using CRM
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
Message-Id: <20261225-cesta-sm870-dispcc-v2-4-236c24399aea@oss.qualcomm.com>
References: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
In-Reply-To: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Michael Turquette <mturquette@baylibre.com>,
        Stephen Boyd <sboyd@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX0MuzkknKj+Ev
 iD8/dWQx4p1cRuUGkODFgejxQrY34Zgp4oCqT9M65tFE6ow2ST1wM0aLRyg6BaZD4UQ7yMHwSXI
 bM/JFGpSqbuG+iR/xfqckmIY4rJeYOcCVzehCvePQUgt6Xv1bzjH04owB2H4K7N8Gmud6+mR7y3
 +nweYD5opjbb7tK8HuQQwWL7awf5NdCo5rVV9KRoYEAiuwi12UkGMJgu2ALGRJhhE2wqDO7x7Ip
 xiXUJJt9NqrRtuhxAfkL48Mjdz4aT9zRM5yF/GzmKMKkeXXQgDMZesqfhoQde+3t8Zk6GKzfsqT
 3KTjEG7v5CnhZmMb10lyPATbPE85VTlYnFDd74Rf+daAnlyUiSgiLaDV7LvBCUq5oWKuS5roYU3
 zUvsstcuLloXMzuXoxznLmRbhn9Z0CguMWwH/RT66n1OBdBVXJcYJATqFJ6xBQifW/rQC9pTKBl
 H+c0hh4n853vo+iCung==
X-Authority-Analysis: v=2.4 cv=FP6OVOos c=1 sm=1 tr=0 ts=6b2e99ac cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=XAWGUUl4bhrTOGz7H64A:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX5bxoiFNDKbQv
 l5eDQzjJgAhbmak1woahlnxVNQtUm/oWU9OphSUdqU4ZQkgTqW8MJAYHhMi/EtH7IyQSNrAcopW
 CXcwLr8BhLzt2RRqc/WQ7sHZejybtL4=
X-Proofpoint-ORIG-GUID: TsfBHi9oSBUrR0_xo-TPA4QArmUoNjSQ
X-Proofpoint-GUID: TsfBHi9oSBUrR0_xo-TPA4QArmUoNjSQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 bulkscore=0 adultscore=0
 suspectscore=0 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250065

CESTA Resource Manager (CRM) scales clock frequencies based on
performance operating levels. Introduce qcom_find_crm_freq_index()
to convert a requested clock rate into a CRM LUT performance level.

Additionally add clk_crm struct which can be used to store crm device
struct, the max performance levels supported and the index client driver
should use to communicate with CESTA.

Co-developed-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/common.c | 39 +++++++++++++++++++++++++++++++++++++++
 drivers/clk/qcom/common.h | 20 +++++++++++++++++++-
 2 files changed, 58 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/common.c b/drivers/clk/qcom/common.c
index c1a76db94ff57675e577f230f6fb22626fc37286..5eb28393bf38fc846038e3105e6b60de7c75626e 100644
--- a/drivers/clk/qcom/common.c
+++ b/drivers/clk/qcom/common.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 /*
  * Copyright (c) 2013-2014, The Linux Foundation. All rights reserved.
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
 
 #include <linux/export.h>
@@ -84,6 +85,44 @@ const struct freq_tbl *qcom_find_freq_floor(const struct freq_tbl *f,
 }
 EXPORT_SYMBOL_GPL(qcom_find_freq_floor);
 
+/**
+ * qcom_find_crm_freq_index - Map a clock rate to a CRM LUT performance level
+ * @f: pointer to the frequency table
+ * @rate: requested clock rate in Hz
+ *
+ * Convert a requested clock rate into a CRM LUT performance level index.
+ * CRM treats performance level 0 as CLK_OFF, so valid performance levels
+ * start from 1.
+ *
+ * Return: a non-negative performance level index on success, or -EINVAL
+ * if @f is NULL or the frequency table is empty.
+ */
+
+int qcom_find_crm_freq_index(const struct freq_tbl *f, unsigned long rate)
+{
+	int index;
+
+	if (!f || !f->freq)
+		return -EINVAL;
+
+	/* Return 0 for CRM to disable the clocks */
+	if (!rate)
+		return 0;
+
+	/*
+	 * Calculate the perf level for supported frequencies starting
+	 * from 1, since PERF_OL 0 is treated as CLK_OFF by CRM.
+	 */
+	for (index = 1; f->freq; f++, index++) {
+		if (rate <= f->freq)
+			return index;
+	}
+
+	/* Default to highest corner */
+	return index - 1;
+}
+EXPORT_SYMBOL_GPL(qcom_find_crm_freq_index);
+
 int qcom_find_src_index(struct clk_hw *hw, const struct parent_map *map, u8 src)
 {
 	int i, num_parents = clk_hw_get_num_parents(hw);
diff --git a/drivers/clk/qcom/common.h b/drivers/clk/qcom/common.h
index 438fe5be56e1cca3d20db171885d75ad78df1c73..046644f584356845fe34f80513476518141da709 100644
--- a/drivers/clk/qcom/common.h
+++ b/drivers/clk/qcom/common.h
@@ -1,5 +1,8 @@
 /* SPDX-License-Identifier: GPL-2.0 */
-/* Copyright (c) 2014, The Linux Foundation. All rights reserved. */
+/*
+ * Copyright (c) 2014, The Linux Foundation. All rights reserved.
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
 
 #ifndef __QCOM_CLK_COMMON_H__
 #define __QCOM_CLK_COMMON_H__
@@ -67,6 +70,21 @@ struct parent_map {
 	u8 cfg;
 };
 
+/**
+ * struct clk_crm - Clock CRM used to communicate with CRM
+ *
+ * @crm_dev: Pointer to CRM device structure used to communicate with CESTA
+ * @regs: CRMC (CRM clock) base register addresses and offsets
+ * @max_perf_ol: Maximum number of performance operating levels supported
+ * @client_idx: SW Client Index
+ */
+struct clk_crm {
+	struct device *crm_dev;
+	u8 max_perf_ol;
+	u8 client_idx;
+};
+
+extern int qcom_find_crm_freq_index(const struct freq_tbl *f, unsigned long rate);
 extern const struct freq_tbl *qcom_find_freq(const struct freq_tbl *f,
 					     unsigned long rate);
 extern const struct freq_tbl *qcom_find_freq_floor(const struct freq_tbl *f,

-- 
2.56.1

