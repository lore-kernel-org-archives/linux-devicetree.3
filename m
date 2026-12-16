Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407416;
	b=CCAAtedLRT1ZK3kQlpz5D4te2gF/O0VmzJZ8zjti38njY592fYwINS+YhuRkEYEyLHKc
	 fFyS0Z77zWJ63AQI7fyOKfYvZWLjPKhWn/hSUG4KRhFraoFFMueS/oJ4G5YIbCvsSaGui
	 Ht9jGZh+0mKo3A+QeEaX8BkmsCPQQP9HbWVxQuMmWaHf1RQ9lIuz+h3deVEXTh1C5Flkd
	 80fG7p3BrmXc9YJtAhHaGekh0S77HQQp82NRoaGcp6Rbmy9l7DQrXIXEdYiKvgW0hPniD
	 ATE41xFwJGduWzM6JD5NluNUAl4zRfqDC/vJTjgqKv8RTbxWJhwJe1jOm8vv3KbdpXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407416;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Mailer:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AYNIcFA9Lovv6rURCwkgC3CYW67J4JvvdvZbW8PGhwY=;
	b=dBkb0jCHuUBnMzFNJe4/C6szd6qibF5yQKvdkyFOGyPpqJ9B/6D+3fNc20hhoTMnmpu0
	 XEiVwJvNhw9XXB9Y0JkDuIag0OBXvkD5VK1DxaF9i5AAueUKsGUxlXInqJW0j2B2B6e6P
	 /PecYnlBbpmxOyhJMuGVqe5lpX6BuB5j4sMdk85i7f1zRihakylpONv4G8ReM1m4fuHvG
	 vGOxVfBrHePaqJq8v3HNt4e/atg0hefD1uM/YeVqOdEUq49ROS8QrQ+Qcd/J8Il1rnaMK
	 zzVgCVf4rbI/u0Mk+JT4sNnrlB69ZoUhLFXQ74sRck4nOmbaprSS59CB/61I6JwM5Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mNxjftJD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WIwHi5ao;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B07606A322
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:50:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5B07606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mNxjftJD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WIwHi5ao
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7fZom2939868
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:50:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AYNIcFA9Lovv6rURCwkgC3CYW67J4JvvdvZbW8PGhwY=; b=mNxjftJDkpa8BpRg
	sr2yEUC+VLMlk7EsX1tSMiHvrwhtAT0wcxggaF5NHcHe4fYYI7U+KBaXAWF9skSL
	71UHoZrgvY5QSrqwKxbSVOMB+zF0mAB0pZv8i59YwI14/mrXM/pk/Y/HukZ+Iwg2
	iORKcJt2qiqzl1Fpe4NW5/+eCYVOF+H4yaNiptBw/fmDaScNprd4zErTDXb0ftt/
	Q7B9T4XoSMELOr48YyFQ1WBlGnpJKjOfnWO9fD8t/Y3E3Hi082cxb0fc+Pui04IQ
	gOQLSLl4e/cXW91Ym+S9j5/CopB+K7/6BWa89CnV5b4Ru6BCtmTg4b5RB7AZkiZv
	iOWgbQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f2p43-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:50:15 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4be864bd5so313798a91.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 23:50:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797407414; x=1798012214; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AYNIcFA9Lovv6rURCwkgC3CYW67J4JvvdvZbW8PGhwY=;
        b=WIwHi5aoSutGlW2YthvC7tSMQMiJuXkTSnJoM9zzhpsM3fA5pt91HGdXfdDEuzzGrZ
         Shd6ZCi9U6abROAJM0/EPmgM5Zrz+g6zGUSlv6V2JLfk4ML6nXMS5JG+9OXqSXjqDxLq
         VtXsJkOZp1xgePCDl+XLQPlHIN7iqDfZYF86lWbMkrv0DBYVatHjyDCHKOwmqQ6wxSvW
         wxKVZQWawFNT5Z2GGgLiYCBoJYKxNNC/cAg8JnQR4zvsjSK61Qu7q6Fnq/NJe9h/fNzN
         nfVYoji9cfOep3lQib53fJlJFOftgBgN0V2TgNpPcMgjA1GDsWmmEld+0iVj+KY2Ycn9
         13Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407414; x=1798012214;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AYNIcFA9Lovv6rURCwkgC3CYW67J4JvvdvZbW8PGhwY=;
        b=rDrP3KXJFnqpTx/MgZpCuWkmgdcAHx3MBLxMGj5JSiSu4FzvtYhJ2D+TKPRlNl4Rah
         mlg2av//l8frT9MOXk//HaQ6V30saD/tnl6bKKvv6vE/ruSdz9d/q8n2TECXJtA8Gdhh
         6wukIFRpVNcIBajF+hhO7it/ksyGfxxEmKt1dk1ii3aaIw8oNmVNQ7DmxfjfdhbwRRTj
         CScl2as5qc9BFuiqUqzqmyDWmSwyjLyDE568YG8RHT1hGb3N+p2Yr5WP8MxPWKTjJZQe
         ieSuuuUNDQMR2P3o9RLpHkXAo4WULp3PDhsHDcI+lVveid2QEZcMI99mx4DkC0MctsdZ
         A4ig==
X-Forwarded-Encrypted: i=1; AL+hErG0x+BgoxUigBoTWUNR56ifKtlRLj5YZSxNJBuU8WtwtmhA0VfZMwzJnHI3aYpr/BSaOyGxbUafcRaN@vger.kernel.org
X-Gm-Message-State: AB4q+uHXBXIqm0UEDMrhwFttffJiVLXPMxHsDzJSw30tHN6bu4o8Il/L
	84ux27rDhdj5m8/eQh4zVtW/YE+vvSmRgzmiwuqick9kcLm7kph3QAEPRxQToD+Njtu/4hp/oKi
	3+kdXDdDKair+y4mkttAzH5SMb8AgQZgbaNsZUaHWhZZp99FqVTd+dSE3u8xgsCl13klIi7LO
X-Gm-Gg: AZFdTZfxR2TVgkX/uH4Q3V893RR3glG6GXJyREdDtN4SYzb8Takkcn6NsoXmrcdJuKM
	MS9d7EupTmCy3NQcudrfehD2/1jSV2jFcN5WUBUio1h1ZZZR2QRsqRftOOgtYjfUdgorxB/b8YB
	q1SqteQv0tKu7mJmsqGDJ3M7ZiXVEzNqrVj8/eJMt3zMT2gAjavxJ3xmquvPTrUZXg6B+r1mYKE
	Bigv/TJxVZ1j6VzoazMOTN1ZRzo75urKfnkiqgCm787kWjTreE6yhRZhvSiCQhSGyMUZ32IQUwi
	vlXdglmFNAl0FKgafO1iC9nJc5urK/4sBOir4jUW3AlcNwugy6l65japeW5DAmLHwWR0V/Sj76M
	jITwDVOgvtCT3E6g83Wl6r4ifCQR0rc2i9o26VM/tEEbNaZqLZCBCS8IZMNAuhNTPZ6CBAigeNr
	5BJFqasGHXlDmqIPIJFq+qfQrT7VQDx3kz2nbE7BCiovKX6uQYy0wP4jtfOxcyGoA3kpcglIuYC
	YJfSQ==
X-Received: by 2002:a17:90a:2cc5:b0:3b9:576f:17e9 with SMTP id 98e67ed59e1d1-3b9576f1bcfmr106838a91.6.1797407414188;
        Tue, 15 Dec 2026 23:50:14 -0800 (PST)
X-Received: by 2002:a17:90a:2cc5:b0:3b9:576f:17e9 with SMTP id 98e67ed59e1d1-3b9576f1bcfmr106819a91.6.1797407413561;
        Tue, 15 Dec 2026 23:50:13 -0800 (PST)
Received: from hu-ninanaik-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm4368956b3a.38.2026.12.15.23.50.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:50:13 -0800 (PST)
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
Subject: [PATCH 3/7] arm64: dts: qcom: Introduce monaco-embedded.dtsi as a placeholder
Date: Wed, 16 Dec 2026 13:19:50 +0530
Message-Id: <20261216-monaco-gearvm-dts-v1-3-39a5230075c0@oss.qualcomm.com>
In-Reply-To: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
References: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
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
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: rFrLdFJAdlIcse9JzBh-DFiaj7kjytOy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX+LnhJH1VE1Fv
 oVxiodQLClVEWUFSvbylWjvmEGOuVr+nht70eBXZ0WCSVH8+z6gxdSi3dKh7/3xzDYihxXQlcxQ
 CPtGh/AW0JvvJaMKbiGR1NKQ4WLWgFFpA2ZDbijeJ8rfUKSPn5IKbaSBVxU7HA4baFaSoJWy4z8
 sxHW8Nc236DK/ZopWw8fEf+5t3lTYFyUoLfnsBWQSJiSzw4c3YLR0G29egJpq5OnLQX7KtV2seA
 KngeteFf4L2aMUT/G6XC0CtV2n3CCB/nA/HCKItp8LkIl+6eE/O3KWwAjjXZVS3E0g7UHX/ybND
 9kw+kdoef93jkZAt3hjg+2jHH9RLdC9xtFSr8imFAVXZqZ6TCutvDrexOtRxy8u2A+g4vTt0esZ
 +9sygloJ0xvZs/BEHDa0HxnTSH8lNaLmd1pqNgD6ulnAoFl2tBsax1FvfCZSvUk54UGV4h0q3re
 f2mcJxKUJKEUKmqjFNw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX5qNGg91hfpS5
 W967opLqASVkZjJXQ6TF5I+oXcGeAgqoN0QXsZ13+PEIZZmHTJNHN8ztKuJ23W82PasmB0oe5Rl
 6D2Q+5e9fdP9WmhhZJHJRF/TMp3CD/0=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b2242b7 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=B_4i2mNSNnvwaCToDK0A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: rFrLdFJAdlIcse9JzBh-DFiaj7kjytOy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160030

Monaco is a Qualcomm SoC family with two variants: the Embedded variant,
where platform resources such as clocks, regulators and interconnects are
managed by the operating system, and the GearVM variant, where they are
managed by a VM acting as SCMI server. The current monaco.dtsi covers the
Embedded variant only.

Introduce monaco-embedded.dtsi as a placeholder and switch the existing
Monaco boards to it. Later changes will move the Embedded variant settings
into it, so that monaco.dtsi can be shared with the GearVM variant.

No functional change.

Co-developed-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco-ac-evk.dts     | 2 +-
 arch/arm64/boot/dts/qcom/monaco-embedded.dtsi  | 6 ++++++
 arch/arm64/boot/dts/qcom/monaco-evk.dts        | 2 +-
 arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi | 2 +-
 arch/arm64/boot/dts/qcom/qcs8300-ride.dts      | 2 +-
 5 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts b/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts
index 395489c65242..e138b592114f 100644
--- a/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts
+++ b/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts
@@ -10,7 +10,7 @@
 #include <dt-bindings/sound/qcom,q6afe.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 
-#include "monaco.dtsi"
+#include "monaco-embedded.dtsi"
 #include "monaco-pmics.dtsi"
 
 / {
diff --git a/arch/arm64/boot/dts/qcom/monaco-embedded.dtsi b/arch/arm64/boot/dts/qcom/monaco-embedded.dtsi
new file mode 100644
index 000000000000..c2bb55cb9583
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/monaco-embedded.dtsi
@@ -0,0 +1,6 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include "monaco.dtsi"
diff --git a/arch/arm64/boot/dts/qcom/monaco-evk.dts b/arch/arm64/boot/dts/qcom/monaco-evk.dts
index 539c9c80a808..6906b13213af 100644
--- a/arch/arm64/boot/dts/qcom/monaco-evk.dts
+++ b/arch/arm64/boot/dts/qcom/monaco-evk.dts
@@ -10,7 +10,7 @@
 #include <dt-bindings/sound/qcom,q6afe.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 
-#include "monaco.dtsi"
+#include "monaco-embedded.dtsi"
 #include "monaco-pmics.dtsi"
 
 / {
diff --git a/arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi b/arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi
index dc2ef7e5b061..d74dc2f1f395 100644
--- a/arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi
@@ -5,7 +5,7 @@
 
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 
-#include "monaco.dtsi"
+#include "monaco-embedded.dtsi"
 #include "monaco-pmics.dtsi"
 
 / {
diff --git a/arch/arm64/boot/dts/qcom/qcs8300-ride.dts b/arch/arm64/boot/dts/qcom/qcs8300-ride.dts
index be850a23472f..f464bb0dcfb6 100644
--- a/arch/arm64/boot/dts/qcom/qcs8300-ride.dts
+++ b/arch/arm64/boot/dts/qcom/qcs8300-ride.dts
@@ -8,7 +8,7 @@
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 
-#include "monaco.dtsi"
+#include "monaco-embedded.dtsi"
 #include "monaco-pmics.dtsi"
 / {
 	model = "Qualcomm Technologies, Inc. QCS8300 Ride";

-- 
2.34.1

