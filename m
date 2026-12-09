Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778337;
	b=L4AcYMyU0DkDB7neUWW40tXjcXrdNw3JnAFvdkz0ChXU8Vogg64OGGrQI4gba4bXiL78
	 LJLpPxwjZ6CTFR9+JHsDuoykd4GDO/BxD//+gduz4reoqEchM4Xkacz5e3U4cKd6ykC1E
	 vTpzCDdXJH3bskrtCt99bqoyCtduEwcUwNzksTFX+vIN5pzlLzGLXA3A/vz+pBVsEeyAZ
	 rZv6LZjh+eFRvogG52JV50T3REfleQirinKyvdjZZfU5J5l8LZljOGcDTa4ErfSfwbvb3
	 bgh5/rIATm+5czBHpEOV0XH+JKfdVUqA9QkZSnpIN94Nv/EUl6/uju9sKoJOCTREKvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778337;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=esDncjNWNQL+FUEGTzl1ho/mJLypwVnQf99TVPdkyYo=;
	b=upntx5zokL1BZZve5z4M5oeTHAR66xiRAtE5ZmCGDaSWuCMndXshG3YwzF2RoirG65ru
	 0tJwaS6SOk+nGA1SLIZtJgd7x7qPMFnVO3jCK6VPWBNMT6CvNtjYDh4eb0mEm9wwAdYyh
	 ++/r4t2DnxWSqxzpSbwtEmuuTQ8/3/5GolfaG80Q3uwWuMXhHlbi+uhBPijfWKrofRKAk
	 ywhcp+eBNwr4ezqNa4yOtVeElpdcwIeznN03n0o/OvFI2Ak2nMHl4sDbl3dDUoSDD8v1J
	 0HYyUZ0QOfWTLn1uAquuvdik/HQ5v7NkUKBc9plcsVjK0FpZxfY/H53FFZxGWvSAK4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YgsHLJY9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XCZGA9a0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C298E606A32D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 01:05:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C298E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YgsHLJY9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XCZGA9a0
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8KkI3V3467504
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 01:05:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	esDncjNWNQL+FUEGTzl1ho/mJLypwVnQf99TVPdkyYo=; b=YgsHLJY9Da15Dmjj
	vGknMLor4ANr6e/yeNizpR7238LfMmUXgS2ckOZjqndNJ4dPBTyNRMTQkkzw0+mX
	tMs1Ky88uoyZ+8hNSj1Cti+o1CbXcE+FuHCZK3O3jkXDZrtQz/pxGG5tRhKU2ddg
	jAZsyqKpiVJkj/uQ/QgQk0hBCWld9MfSXVaE0wr8Lkdf/bMV595zmCXIPprWwRkD
	icA88umEb67kcmeFuc/npMqJfIz33OqiJroHPybN2RVo1VtwA9hP8cZz4gFJ5QAN
	5N+/40NhaVDOucA/Pji5747Ih9rkoUyJZeJbC49DasgVQPS5iAsoXIUz22Dp2ptw
	x9vOjg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh90y27-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 01:05:35 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-339628f2bbaso63747eec.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 17:05:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796778335; x=1797383135; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=esDncjNWNQL+FUEGTzl1ho/mJLypwVnQf99TVPdkyYo=;
        b=XCZGA9a0Bw0b/m1NodmYSbiv4WnlLAvmHMag0cL51cIKwczK32AXo6ehfUCtRPRAy3
         ke5JnJ+5tmQ0dGPS+iLwAGOVbGwuEwl9nVAn1BIUk9VQrWy7PyRej7mp+Qt1R9VsOwTS
         EXvKB3qylB7DDauBM2QcFGjFmMiM6VuzDjqgTnas4M/3jLXIC84ExmYKGuW0uWEuXCma
         oLiY0vQrg/ArvYek8GTUhlna/In8a4TvX0DU3NFNlwJewmM5zjBUQlxN1Rsrr1hKFAXL
         WRWitSgh52zzoAR2mYUFlWG7QBZzGcqOFgvZFVTBe9CVCwj9yQsQiPjt8gVVm1s7rhZP
         NZxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778335; x=1797383135;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=esDncjNWNQL+FUEGTzl1ho/mJLypwVnQf99TVPdkyYo=;
        b=t/y5y56RJs1HAKJZcRq1kScRV2tQEp6E7ELKTgPSbQOusvD7a5imCzbg/fpRtux5rU
         NpXYv+49r8JjtvawRv7XiXz8/f4BgvVLv83OoMuNAmCDN+MvMJxo0PJWfkR8VfomR6sc
         Hw2T85hu9f74UTDF8knBVlEmcs6UP53DiwvOWlLjb7WaCWIYJjFFatHgKMIT8Ilnuqls
         vB7h5ihG79kf+wM6kjgFzEBjtqAmfE3xM+UO9IQzET/CKaAtbRrDYlcfSH0qIlbKF0ho
         yU5a4IOg3bKUg3PdvCnb92RmiRCJ3WyNZE14Mazz57z07uGvyQ6ZGWwWfdhC5aUFHffG
         bozA==
X-Forwarded-Encrypted: i=1; AL+hErGuowyidCIdwConu5HdMr0cmpt/jlqJ39tZmwFpdErS5ooPUdNyDgUpU37NfNddDgFi2ssOWM5EETDb@vger.kernel.org
X-Gm-Message-State: AB4q+uHo2yvY5/YjvP6ksBRTpcR7WxHIeiimXWYh7q3xysv8c0oUd2c2
	HWTMxmggEUnAhanPtmletdPI7dd1ZmxFl9UEL4HTOaUt1p1xJc55b0rDVTDMJtcpcipFV41BYfB
	qn/vf/Jw7GwJUw/K3la3rMHZGZMVuq5MVWvXftH303k9IiN4Itygjc3eYTODJ17rj
X-Gm-Gg: AZFdTZe961yPK+Mek4gqvSifcv4Jrnq07TWnUM43m7vb9kRwbVqGTFHbvOnYH29fwHA
	gkN9EUR6AbitgcQ4484x13lv+9HKkNr6f8Y5+qzRGdsAShqbptt1lT0A/3OqzolE7+Y0+Mo165u
	w543a6Au+5Y5v46af082PmLjq8c/cbfOIPib2kTzY6wt/zpZ6DVTh/JZaQskvMSoQZU5g76aFkp
	VPWi7qaPr/gCVEg7TlQJ619OgenQ+yww+6BqVGJmSE+k8k+tmD6tsCMmR+kt9at0DCVxD3IZI+5
	SoyLl3roVbfm3MRov1LpOFATFYmHX4iDGYJ7KigWsJc/E4qNlnoN3Rf2fQPuqHrXa15GpMKgC4N
	6PKxeT9Y+PNk5BSRSi4rRDepmG0wSV3jCEVctiB+rc4gtueCOd1T5xWdMOmXgHCh4vLtosK159V
	6TrExCnwz6/ieErOUpKKkufdOXnz41UDpvPw==
X-Received: by 2002:a05:7301:3d1a:b0:385:1a45:47b3 with SMTP id 5a478bee46e88-389bc346eabmr2174861eec.1.1796778334522;
        Tue, 08 Dec 2026 17:05:34 -0800 (PST)
X-Received: by 2002:a05:7301:3d1a:b0:385:1a45:47b3 with SMTP id 5a478bee46e88-389bc346eabmr2174772eec.1.1796778333746;
        Tue, 08 Dec 2026 17:05:33 -0800 (PST)
Received: from gu-dmadival-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef97905sm1812657eec.16.2026.12.08.17.05.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:05:33 -0800 (PST)
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 17:05:27 -0800
Subject: [PATCH v4 2/3] media: iris: add mahua platform data and enable
 qcom,mahua-iris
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
Message-Id: <20261208-mahua_iris_enable-v4-2-5ad2ebd6d2a8@oss.qualcomm.com>
References: <20261208-mahua_iris_enable-v4-0-5ad2ebd6d2a8@oss.qualcomm.com>
In-Reply-To: <20261208-mahua_iris_enable-v4-0-5ad2ebd6d2a8@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796778330; l=7954;
 i=deepa.madivalara@oss.qualcomm.com; s=20250814; h=from:subject:message-id;
 bh=m73ySzdA9FnzAjPI5jh0sJ9CpBEKNdD01Z41v/VEBWc=;
 b=h4NuBmfX8Wii3T/mAakDttE+r2aZuJ/8gM8JfALsQ2a+94dK1lCVHj9Xj92pNXTQc5Sd6Ylf5
 N/qUVl9/6wMDszri967jmad3kHA6hIV0Zdd+TWjI8iQhj/r9nK6+Iqh
X-Developer-Key: i=deepa.madivalara@oss.qualcomm.com; a=ed25519;
 pk=MOEXgyokievn+bgpHdS6Ixh/KQYyS90z2mqIbQ822FQ=
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b18a95f cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=qMmPMGTIe4Jfwz3yK_QA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwMyBTYWx0ZWRfX3ZM80dWMn03X
 1VP9XCnEln+30fVkaOeiWJ0p8s/s1FRQx6dhmqNcNZ+dc2AlfafrhXIKqZ7vFGhsyZwsat973P2
 4jNHDkdzCLFyCgNC5vxU06n78p5+7IBl8I8nJG2Y0vJKUTlUAiNsy+g9YHWYnIpUS72gU6ZiX/m
 6ZQ2IhIxUMcrKWGcf/zfnPmr4635aeRKKNNh7s2ke5g0T67n0A1oT6ZJds7uR5eOsUQH3Y8M/Ne
 6bp6+i+tM6nvw+jgvr5Qjr5vzscX42E2Q7R4RD7jlDJv8FMd2jvZ0DbGFMa2heqGXPJoGZZJbdG
 tAF8wXN8uPKYIHyxC4tIDIkivdhM4sREWC7liv3Zjg744sxuECeP1IPD1QqGWYIteJZ/53BDPLa
 peNQuPElerTUvgk/SAj6p6cABTKvgmUaj6LV2Of1nf8RZDWMesilkBWj3R0fR5YP+LE0e2X1pHR
 YC1iXjC3bYhgUyDABng==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwMyBTYWx0ZWRfXysKUQqSv39nG
 1MY15XcteLWUVNPKJw9tp5qf3KN71CQlUAMOeF0McgeKXsQvBCFELLhLZ8zNlncxIfZcFpMakUv
 32ov+GZ5GwP5+R6Kq3CZxiPyzQA5Pr8=
X-Proofpoint-ORIG-GUID: XE_lLfzMV1xg5IuPN7dp2anZKAOJwPMA
X-Proofpoint-GUID: XE_lLfzMV1xg5IuPN7dp2anZKAOJwPMA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090003

Add qcom,mahua-iris compatible to initialize the hardware
and necessary Mahua platform data describing the needed clock
resets and powerdomain tables only for one core, vcodec0.
Most of the data is leveraged from Glymur as they are the same
Iris variant. Firmware, vpu ops, buffer sizes are the same as for
Glymur.

Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/Makefile          |  1 +
 .../platform/qcom/iris/iris_platform_common.h      |  1 +
 .../media/platform/qcom/iris/iris_platform_mahua.c | 44 ++++++++++++++++++++++
 .../media/platform/qcom/iris/iris_platform_mahua.h | 14 +++++++
 .../media/platform/qcom/iris/iris_platform_vpu3x.c | 33 ++++++++++++++++
 drivers/media/platform/qcom/iris/iris_probe.c      |  4 ++
 drivers/media/platform/qcom/iris/iris_vpu3x.c      | 10 +++++
 7 files changed, 107 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/Makefile b/drivers/media/platform/qcom/iris/Makefile
index 4a70e124e75f6ea3f46cd33021dcc1f3cd7bee99..e9dbc0c94a1b4797b56917917cb6bc5c43c670ad 100644
--- a/drivers/media/platform/qcom/iris/Makefile
+++ b/drivers/media/platform/qcom/iris/Makefile
@@ -13,6 +13,7 @@ qcom-iris-objs += iris_buffer.o \
              iris_hfi_gen2_response.o \
              iris_hfi_queue.o \
              iris_platform_glymur.o \
+             iris_platform_mahua.o \
              iris_platform_vpu2.o \
              iris_platform_vpu3x.o \
              iris_platform_vpu_ar50lt.o \
diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
index 1eb8f33a7564f9cbcab6d2eaf80afb50af597e2e..a68f49ed59feb802eac6be115991db834f2c81b9 100644
--- a/drivers/media/platform/qcom/iris/iris_platform_common.h
+++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
@@ -67,6 +67,7 @@ extern const struct platform_inst_slice_caps iris_vpu2_vpu3x_slice_caps;
 extern const struct platform_inst_slice_caps iris_ar50lt_slice_caps;
 
 extern const struct iris_platform_data glymur_data;
+extern const struct iris_platform_data mahua_data;
 extern const struct iris_platform_data milos_data;
 extern const struct iris_platform_data qcm2290_data;
 extern const struct iris_platform_data qcs8300_data;
diff --git a/drivers/media/platform/qcom/iris/iris_platform_mahua.c b/drivers/media/platform/qcom/iris/iris_platform_mahua.c
new file mode 100644
index 0000000000000000000000000000000000000000..14b085426ac29cf69824d1d0da142c026266a0bb
--- /dev/null
+++ b/drivers/media/platform/qcom/iris/iris_platform_mahua.c
@@ -0,0 +1,44 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Innovation Center, Inc. All rights reserved.
+ */
+
+#include "iris_core.h"
+#include "iris_platform_common.h"
+
+const struct iris_power_domain_data iris_mahua_ctrl_data = {
+	.pd_names = (const char *[]) {
+		"venus",
+	},
+	.pd_cnt = 1,
+	.clk_names = (const char *[]) {
+		"core_iface", "core_freerun", "core",
+	},
+	.clk_cnt = 3,
+};
+
+const struct iris_power_domain_data iris_mahua_vcodec_data[] = {
+	{
+		.pd_names = (const char *[]) {
+			"vcodec0",
+		},
+		.pd_cnt = 1,
+		.clk_names = (const char *[]) {
+			"vcodec0_iface", "vcodec0_core_freerun", "vcodec0_core",
+		},
+		.clk_cnt = 3,
+	},
+};
+
+const char * const iris_mahua_clk_reset_table[] = {
+	"core_bus",
+	"vcodec0_bus",
+	"core",
+	"vcodec0_core",
+};
+
+const char * const iris_mahua_opp_clk_table[] = {
+	"vcodec0_core",
+	"core",
+	NULL,
+};
diff --git a/drivers/media/platform/qcom/iris/iris_platform_mahua.h b/drivers/media/platform/qcom/iris/iris_platform_mahua.h
new file mode 100644
index 0000000000000000000000000000000000000000..fa30f33c5b03b515fa57e52a1b7413406cf5823e
--- /dev/null
+++ b/drivers/media/platform/qcom/iris/iris_platform_mahua.h
@@ -0,0 +1,14 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Innovation Center, Inc. All rights reserved.
+ */
+
+#ifndef __IRIS_PLATFORM_MAHUA_H__
+#define __IRIS_PLATFORM_MAHUA_H__
+
+extern const struct iris_power_domain_data iris_mahua_ctrl_data;
+extern const struct iris_power_domain_data iris_mahua_vcodec_data[1];
+extern const char * const iris_mahua_clk_reset_table[4];
+extern const char * const iris_mahua_opp_clk_table[2];
+
+#endif /* __IRIS_PLATFORM_MAHUA_H__ */
diff --git a/drivers/media/platform/qcom/iris/iris_platform_vpu3x.c b/drivers/media/platform/qcom/iris/iris_platform_vpu3x.c
index 6ed4de2d15ceca24d018628ec55b2cb3c42b3168..1962d27c181404998c4f31fbb7626bc9f0cc74bc 100644
--- a/drivers/media/platform/qcom/iris/iris_platform_vpu3x.c
+++ b/drivers/media/platform/qcom/iris/iris_platform_vpu3x.c
@@ -13,6 +13,7 @@
 #include "iris_vpu_common.h"
 
 #include "iris_platform_glymur.h"
+#include "iris_platform_mahua.h"
 #include "iris_platform_qcs8300.h"
 #include "iris_platform_sm8550.h"
 #include "iris_platform_sm8650.h"
@@ -120,6 +121,38 @@ const struct iris_platform_data glymur_data = {
 	.max_core_mbps = ((8192 * 4320) / 256) * 60,
 };
 
+/*
+ * Shares most of Glymur data except, num_cores
+ */
+const struct iris_platform_data mahua_data = {
+	.firmware_desc_gen2 = &iris_vpu36_p4_s7_gen2_desc,
+	.vpu_ops = &iris_vpu36_ops,
+	.icc_tbl = iris_icc_info_vpu3x,
+	.icc_tbl_size = ARRAY_SIZE(iris_icc_info_vpu3x),
+	.clk_rst_tbl = iris_mahua_clk_reset_table,
+	.clk_rst_tbl_size = ARRAY_SIZE(iris_mahua_clk_reset_table),
+	.bw_tbl_dec = iris_bw_table_dec_vpu3x,
+	.bw_tbl_dec_size = ARRAY_SIZE(iris_bw_table_dec_vpu3x),
+	.ctrl_data = &iris_mahua_ctrl_data,
+	.vcodec_data = iris_mahua_vcodec_data,
+	.opp_pd_tbl = iris_opp_pd_table_vpu3x,
+	.opp_pd_tbl_size = ARRAY_SIZE(iris_opp_pd_table_vpu3x),
+	.opp_clk_tbl = iris_mahua_opp_clk_table,
+	/* Upper bound of DMA address range */
+	.dma_mask = 0xffe00000 - 1,
+	.inst_iris_fmts = iris_fmts_vpu3x_dec,
+	.inst_iris_fmts_size = ARRAY_SIZE(iris_fmts_vpu3x_dec),
+	.inst_caps = &platform_inst_cap_sm8550,
+	.slice_caps = &iris_vpu2_vpu3x_slice_caps,
+	.tz_cp_config_data = iris_glymur_tz_cp_config,
+	.tz_cp_config_data_size = ARRAY_SIZE(iris_glymur_tz_cp_config),
+	.num_vpp_pipe = 4,
+	.max_session_count = 16,
+	.num_cores = 1,
+	.max_core_mbpf = NUM_MBS_8K * 2,
+	.max_core_mbps = ((7680 * 4320) / 256) * 60,
+};
+
 /*
  * Shares most of SM8550 data except:
  * - inst_caps to platform_inst_cap_qcs8300
diff --git a/drivers/media/platform/qcom/iris/iris_probe.c b/drivers/media/platform/qcom/iris/iris_probe.c
index f5e5044ec3be01c23eb9fdcf54d144b91b03fc28..e784e3e5c2b6309450d0e899d1e46b8e301c7055 100644
--- a/drivers/media/platform/qcom/iris/iris_probe.c
+++ b/drivers/media/platform/qcom/iris/iris_probe.c
@@ -643,6 +643,10 @@ static const struct of_device_id iris_dt_match[] = {
 		.compatible = "qcom,glymur-iris",
 		.data = &glymur_data,
 	},
+	{
+		.compatible = "qcom,mahua-iris",
+		.data = &mahua_data,
+	},
 	{
 		.compatible = "qcom,milos-iris",
 		.data = &milos_data,
diff --git a/drivers/media/platform/qcom/iris/iris_vpu3x.c b/drivers/media/platform/qcom/iris/iris_vpu3x.c
index f7260eda7f459ed371b5579a3e8582c1691e4190..93bc222629d4aa6a809fd2785d82098a50b48b05 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu3x.c
+++ b/drivers/media/platform/qcom/iris/iris_vpu3x.c
@@ -365,6 +365,16 @@ static int iris_vpu36_check_core_load(struct iris_inst *inst, bool mbpf)
 	new_load = mbpf ? iris_get_mbpf(inst) : iris_get_mbps(inst);
 
 	select_core0 = core0_load + new_load <= max_load && core0_session_cnt < max_session_cnt;
+
+	if (platform_data->num_cores == 1) {
+		if (select_core0) {
+			inst->core_id = IRIS_VCODEC0;
+			return 0;
+		}
+
+		return -ENOMEM;
+	}
+
 	select_core1 = core1_load + new_load <= max_load && core1_session_cnt < max_session_cnt;
 
 	if (select_core0 && select_core1)

-- 
2.34.1

