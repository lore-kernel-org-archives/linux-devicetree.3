Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797821727;
	b=ZJiWvI2k6Drk2VkhaH+lPKH32FqGYpM8dqQ61GEiev0btiFrgqsd3byEk/INGt13HKb5
	 fVvs2B+5f2Jm84EHa74tz749S72skX49mG2VMEb/m2lQ/gfewPvWVxBCdmphReBlhQiPQ
	 Oj8oqVwpjdLmndCdQMiHzkF1Es33kt1u8R7C0uYCECk07UoD1iX/lysm0auTA5SkARTZ9
	 CF7CJPh23L5jwvIAvNnsbPlTDuZqGsX7D16BXIkcAxguJ7CZLKaNluBWwQB5RJIzK3vA+
	 AAvRPY4YGeZC+EFViGDPJWI/H6PWqt4uzy3TV3/zdf4dqA7fUTzkhNegK19/gnVbX7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797821727;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cLmxZTFieg7K/LDR/h92VQ8v7nQdF0kJ1iYcLniAcnE=;
	b=cbhM8Qb1AnZ2/ouhTyJwjwjPhnWe2JvHGwmlUnIiqG0FS2q3fBQoJN2P7Ro+3jCYX41O
	 6Ql/lGXm62RFew4pOBuktOtz/ryjOksusFyxCO+5CMuivbSaaCPWpeCGTK7lp5jqrdJr4
	 nGySLb7cEh4vz85uVQOpVCu+9B4Ym8nv9jzgv63Eu6uMtO/k5zzZKI9UcX3hwO0KaIQj2
	 ZsPnsVfUINZcU0WfAsf5WYJ0/YxRvwikQXwEf8F+pj5IrnLi0+XLDSH8e8N5SDjpfk/s/
	 hyc4il4vnZkynC02REtHqI1aJ1jPr/gkWoyXddh6p5e/ASEttnw5RM3HP0pFqnw4o2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hzaCfXvW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G5SfM+tl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0496606A333
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 02:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0496606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hzaCfXvW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G5SfM+tl
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL0vD9j2655474
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 02:55:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=cLmxZTFieg7K/LDR/h92VQ8v7nQdF0kJ1iY
	cLniAcnE=; b=hzaCfXvWpw3CErbuQcVkoh1J+dvA+eEHlEaQIdXjtqArzzBUORw
	ViW0XnSwd6rrzrMTNo382nl0fpHKf5tY2rIsDsidIR4lOJoxstSwxN/czEZfetx7
	uyOjQHA0eG9Nmf4XVexeybHK9siHcktRxAWoWEIaa3UJ000LamtQjYnJSUtwtFD+
	0lHi/SMiY8f4hvl8puu/qDFmH74yhkZLTJBWpGU0CVjyPnlgXurc41ikjKA8NiDl
	RUfQhn9rcSbfbbF6WaWs63S4H3RueqHJ6CMaFpTgMf9Qcz+gxwg1ozOCILsji9HE
	WCpK4/bQ08eswxW42IS5Bkw9MgOaKYVedlA==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnhgymexv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 02:55:25 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1c04a487203so6720324c88.1
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 18:55:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797821725; x=1798426525; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cLmxZTFieg7K/LDR/h92VQ8v7nQdF0kJ1iYcLniAcnE=;
        b=G5SfM+tllM6RBe4IPPZ25y7mo6bB3O/Aez16Ea4l6aJfGfXLQlLF3N0O1sTwb0V5z3
         H5oChEK1pbtEpAlvEiCpysIiA0cJGiUzaetc3K9ALc2WstuzatcQn2OKEqHdgaWBN9t7
         lK0NHcQeoIZA/UvTl+gRecxncvyms0y0G5/HbkB+VGxi7cfjbHLedz/XUU9Uwa1BrprD
         mW1Occ0QbgcAQcqmk4vU6Pdp19AAB4YBEt07a4+hHKSduNsKckJG+yfMwJ1pghaLqJH/
         avr9Kyg9TAfzTz72odHe4AIZa2H7+/tMyZn2WHVI2f2+od6u66jC04cg0MCvowC4l8I8
         eFRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797821725; x=1798426525;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cLmxZTFieg7K/LDR/h92VQ8v7nQdF0kJ1iYcLniAcnE=;
        b=uInly52qftwnSliy3ClyHLMfrsciY/+NrzTyH9kOgoYsMGhFWZL0pXVCXNRmSeqSrg
         9V0kMzPuFjgU43mu2BEe46RGMWdHOjcsYpzz5QzubitEJFIRk6x1Frpj5oWQsdgYrQ5i
         0G8RLpYH8J9CYJyqFF/V1MP/4EfURHgOFn0dStAkMrbylVuOxVmzdtRXlKMCNIqggSkT
         kM5z4pMtN2BaSpESSWmsJCUD89Ra40wsB7PDbAub27UIw8uKGkbcz4roa7L2z3pU2V5H
         xPa716oSkhSnT1ytHvVzplemCtchJ/cQlyRh3CXZG0ZkjEsawplwff1FEoK3QfUCW201
         Ay1w==
X-Forwarded-Encrypted: i=1; AL+hErH/l4xHqQVd+nLzxdarRRPklpbk7TkMgSgz6SBfyXaBJFPK4srBg/Yi4whym9aEeSrk0JGU/891D9IK@vger.kernel.org
X-Gm-Message-State: AB4q+uEhkZ7G0yn9Cn2bdzQ2r+iXkb7t2SC4ibij1EdErknB8I0gZciN
	W71vk2K8642dSl4tJux194LCHnUDhawmr1ghoQoIRHHob3Doqn0eTJJ3NcJAet6RyDbFd87EEla
	LztkXI96l1PHXUqq4x4FTVVrSs8UOKlrY5XtArjBh9WaEw34O3PZVla6r5LuzbgkW
X-Gm-Gg: AZFdTZf+9p+xTwHkgLiGhVx3oPtIFgGyMVv3Jopdc79yu8zfY9GTKm/ZKVt2YPCan0T
	S9FYHYv5RnKMPuWqe9PqAUErbCSPVMBunnRJTTkjU2PNzLlFYXle+R5ZWjTe6RSTwuiz3I2pRpp
	ko8ufN0+lZ+pHrSJaopVx9Kr38cSQAdLvFjzvuapQ+XjSzpj/0N70ER5SZocK79NheUbs5SuTBX
	bY9oWCmV1/sGBDFtO6RqndDB3oM94RPwyZRu5z0FERHA7YlrELaQ+s5Q1oxFF9wurlW/DNRrtqP
	hj7syYP4x/V0v5rQpmVbCILXew+9VR6YNnlP690yoKTfmQfPN8bqeOHrt1xbey8Wj7AmvWeHf8t
	2Bovaam7esFoQpJ9PQO6G1jXyqJ/loR4QtWBNKkmN50U+tjoGVCAqGxq9paGqAlQhUNuFij0uh/
	P9nfPeqzlf5gaxJohqrrM6sPMqVrNKqtubgvOvX0rQp/Q=
X-Received: by 2002:a05:701a:cc48:20b0:1ba:87f8:1975 with SMTP id a92af1059eb24-1c1506b3e49mr5532122c88.30.1797821724587;
        Sun, 20 Dec 2026 18:55:24 -0800 (PST)
X-Received: by 2002:a05:701a:cc48:20b0:1ba:87f8:1975 with SMTP id a92af1059eb24-1c1506b3e49mr5532081c88.30.1797821723958;
        Sun, 20 Dec 2026 18:55:23 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm19938800c88.6.2026.12.20.18.55.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 18:55:23 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v2] arm64: dts: qcom: nord: Add DTs for "AD" SKUs
Date: Mon, 21 Dec 2026 10:55:09 +0800
Message-ID: <20261221025509.555162-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAwNyBTYWx0ZWRfX3WLYS9qXWatc
 9ROdW3Gjm2rnCDfHuEkFhpZnucL+gqqv8UrGy8vpbQgGavH2C3PeH+AiTPZtN8Jc0ror/ozNHjV
 Mj5RdACwtzEjxC+A+rvqDj4U0z6EB4o=
X-Proofpoint-GUID: nX8KCqv5jXIlBG-wDo_3a2Vjm97vL4WS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAwNyBTYWx0ZWRfXzaDeXhKTtDaG
 SNyelVLYwzQ+5jgHJBrH2TqBZafG3yKzcNJRUJU9PHZlcOqy04Ki0ZtqQXBczTY1GVzsB0MsAdU
 VvbZnovgPKYD/z3koT9dv/CVl5haooE4jshpDW95j/CypGzGkFmgYeEDJ6/nqqHW3jC35EVN2jV
 cQT/T+3+aDJ7XijKXBrzTpJ+4iMg8fArBB3zVH8A41jmXJjgaOvNM26LyKe3IYVUZWrFGcipv3H
 M8mGv8dl2HUqvfMNYog9NweorRBwOlsTGSTVAmtqqrEdVB9Y+lTDbZe8MC1rb6GvDjz6wdc8s8r
 fYNwy5rThan8elhu9TRXKewXX1d/TwUPkbyrsw3oCVKzyyiEktOdHyG8yuJAHMAMsx0yJjPkivN
 rS1PqYXTTWSKyQekpRS51/LJNDxeh8YbhPs3q7NfmqNb4E8JiqJoFCyjRihY2v4i301z23JCBcg
 ti1glbCV8xqEy2u76Sg==
X-Authority-Analysis: v=2.4 cv=RYAFmFtv c=1 sm=1 tr=0 ts=6b28951d cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Vx965ILQehnTELMknTMA:9 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-ORIG-GUID: nX8KCqv5jXIlBG-wDo_3a2Vjm97vL4WS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 suspectscore=0 malwarescore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210007

Nord "AD" SKUs, such as QAM8797P-AD and IQ10800MD-AD, have NSP2/3 fused
off. Booting them with the full feature DTB results in crashes when the
kernel tries to bring up the fused-off remoteprocs and the NSP2/3
CoreSight nodes. Both RRD and Ride boards are shipped with AD parts.

Add nord-sku-ad.dtsi, which disables the nodes describing the fused-off
hardware: the CDSP2/3 remoteprocs and their SMP2P nodes, and the NSP2/3
TPDA, funnel and static TPDM nodes. Add nord-sku-ad-<board>.dts for
nord-ride, nord-ride-embedded and nord-rrd, which includes the board
DTS and nord-sku-ad.dtsi. Add labels for the CDSP2/3 SMP2P nodes in
nord.dtsi, so that they can be disabled by reference.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
Dependencies:
- [PATCH v3] arm64: dts: qcom: nord: Add EL2 overlay for remoteproc SMMU mappings
  https://lore.kernel.org/all/20261210-nord_soccp_el2_dt_change-v3-1-bb20e0b5dc62@oss.qualcomm.com/
- [PATCH v8 0/2] arm64: dts: qcom: nord: add CoreSight debug nodes
  https://lore.kernel.org/all/20261218082531.536405-1-shengchao.guo@oss.qualcomm.com

Changes in v2:
- Rename "lite" to "sku-ad" (Krzysztof)
- Disable the nodes for fused-off hardware instead of deleting them (Bjorn)
- Add labels for CDSP2/3 SMP2P nodes to disable them by reference
- Add AD DTs for nord-ride and nord-ride-embedded, as Ride boards are
  shipped with AD parts too
- Link to v1: https://lore.kernel.org/all/20261211074334.988348-1-shengchao.guo@oss.qualcomm.com

 arch/arm64/boot/dts/qcom/Makefile             | 11 ++++
 .../dts/qcom/nord-sku-ad-ride-embedded.dts    |  7 +++
 arch/arm64/boot/dts/qcom/nord-sku-ad-ride.dts |  7 +++
 arch/arm64/boot/dts/qcom/nord-sku-ad-rrd.dts  |  7 +++
 arch/arm64/boot/dts/qcom/nord-sku-ad.dtsi     | 52 +++++++++++++++++++
 arch/arm64/boot/dts/qcom/nord.dtsi            |  4 +-
 6 files changed, 86 insertions(+), 2 deletions(-)
 create mode 100644 arch/arm64/boot/dts/qcom/nord-sku-ad-ride-embedded.dts
 create mode 100644 arch/arm64/boot/dts/qcom/nord-sku-ad-ride.dts
 create mode 100644 arch/arm64/boot/dts/qcom/nord-sku-ad-rrd.dts
 create mode 100644 arch/arm64/boot/dts/qcom/nord-sku-ad.dtsi

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 238f75831f78..29d43dcbcc72 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -218,6 +218,17 @@ dtb-$(CONFIG_ARCH_QCOM)	+= nord-rrd.dtb
 nord-rrd-el2-dtbs	:= nord-rrd.dtb nord-el2.dtbo
 dtb-$(CONFIG_ARCH_QCOM)	+= nord-rrd-el2.dtb
 
+dtb-$(CONFIG_ARCH_QCOM)	+= nord-sku-ad-ride.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= nord-sku-ad-ride-embedded.dtb
+
+nord-sku-ad-ride-embedded-el2-dtbs	:= nord-sku-ad-ride-embedded.dtb nord-el2.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= nord-sku-ad-ride-embedded-el2.dtb
+
+dtb-$(CONFIG_ARCH_QCOM)	+= nord-sku-ad-rrd.dtb
+
+nord-sku-ad-rrd-el2-dtbs	:= nord-sku-ad-rrd.dtb nord-el2.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= nord-sku-ad-rrd-el2.dtb
+
 dtb-$(CONFIG_ARCH_QCOM)	+= purwa-iot-evk.dtb
 
 purwa-iot-evk-edp-dtbs	:= purwa-iot-evk.dtb purwa-iot-evk-edp.dtbo
diff --git a/arch/arm64/boot/dts/qcom/nord-sku-ad-ride-embedded.dts b/arch/arm64/boot/dts/qcom/nord-sku-ad-ride-embedded.dts
new file mode 100644
index 000000000000..a107eb771d48
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/nord-sku-ad-ride-embedded.dts
@@ -0,0 +1,7 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include "nord-ride-embedded.dts"
+#include "nord-sku-ad.dtsi"
diff --git a/arch/arm64/boot/dts/qcom/nord-sku-ad-ride.dts b/arch/arm64/boot/dts/qcom/nord-sku-ad-ride.dts
new file mode 100644
index 000000000000..a13ea5b9bd18
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/nord-sku-ad-ride.dts
@@ -0,0 +1,7 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include "nord-ride.dts"
+#include "nord-sku-ad.dtsi"
diff --git a/arch/arm64/boot/dts/qcom/nord-sku-ad-rrd.dts b/arch/arm64/boot/dts/qcom/nord-sku-ad-rrd.dts
new file mode 100644
index 000000000000..ca2accfec016
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/nord-sku-ad-rrd.dts
@@ -0,0 +1,7 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include "nord-rrd.dts"
+#include "nord-sku-ad.dtsi"
diff --git a/arch/arm64/boot/dts/qcom/nord-sku-ad.dtsi b/arch/arm64/boot/dts/qcom/nord-sku-ad.dtsi
new file mode 100644
index 000000000000..7c3e976bc14e
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/nord-sku-ad.dtsi
@@ -0,0 +1,52 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+&nsp2_funnel {
+	status = "disabled";
+};
+
+&nsp2_tpda {
+	status = "disabled";
+};
+
+&nsp2_tpdm0 {
+	status = "disabled";
+};
+
+&nsp2_tpdm1 {
+	status = "disabled";
+};
+
+&nsp3_funnel {
+	status = "disabled";
+};
+
+&nsp3_tpda {
+	status = "disabled";
+};
+
+&nsp3_tpdm0 {
+	status = "disabled";
+};
+
+&nsp3_tpdm1 {
+	status = "disabled";
+};
+
+&remoteproc_cdsp2 {
+	status = "disabled";
+};
+
+&remoteproc_cdsp3 {
+	status = "disabled";
+};
+
+&smp2p_cdsp2 {
+	status = "disabled";
+};
+
+&smp2p_cdsp3 {
+	status = "disabled";
+};
diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index 3d40ba850956..27a1cea55356 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -1013,7 +1013,7 @@ smp2p_cdsp1_in: slave-kernel {
 		};
 	};
 
-	smp2p-cdsp2 {
+	smp2p_cdsp2: smp2p-cdsp2 {
 		compatible = "qcom,smp2p";
 		interrupts-extended = <&ipcc0 IPCC_MPROC_NSP2
 					      IPCC_MPROC_SIGNAL_SMP2P
@@ -1035,7 +1035,7 @@ smp2p_cdsp2_in: slave-kernel {
 		};
 	};
 
-	smp2p-cdsp3 {
+	smp2p_cdsp3: smp2p-cdsp3 {
 		compatible = "qcom,smp2p";
 		interrupts-extended = <&ipcc0 IPCC_MPROC_NSP3
 					      IPCC_MPROC_SIGNAL_SMP2P
-- 
2.43.0

