Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796104851;
	b=Co+PRJBd3rAO5tK9lmVml0SIGVqCqtr5GGOx4mW3ge8h5BmcSYuEruQO+JsUzZjQUdGe
	 I7eFIP5pylbi7TEztAQoFHFlyzc3UqLghZwhJhIQwnlVxdPYzyPeUG5yj/spQrVJqXcHB
	 gTJ4jBxubQpUZjVp4MlfqimIUkkK1ezA+z9PTpdZKNDsrO4pAwV9KK5UaQUOO9CmIRa56
	 YBcXfCuQAQl52IdrZbGcNzQ5DmrlNHe1UkulHNV/tiETZaffYWpetYxjWBLbRIrzgHcSr
	 k5eQE80fex0Kg+OSk8Wv99J8pCyKqO6gG/+hl/xFKAouQk/gYYb71XadD3mfqkQ2uSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104851;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=e7M5skYD07cMz8116TSok1G6IIJNd2THAmTflPNBYto=;
	b=aY+T0/mq4HUSkHcE4yquvDDWVxMcaFUwsqWzRlTMyLQFqShS894UbsZbQ9jPnKJJ4Dto
	 pDndO6TPS8bI+ASHYZCqBTc2+uMisGbq6gq2eMru3GvaDWfy+fqyPnMNdIB7NM97An6CW
	 EMrSGfbiuJ4Rgh9Qy5fiNxlGd0tu8K3S24SyCQ/bfCL5VRqu+T9FgUojW2oXPtXdGC9QR
	 ubT4UGhLfsSzhdIYLRFvCCq+1QsmyYkES01GRI6H4ziDnJHqmQzu7AMbzjtPEhlagF70W
	 wj8BFFp1Y2oRtfC6xauaY6MwoADJv9jy67bcSo8moQiqDrcWQJlDcirRRiG1yZpQQ1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VrZHnonI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XzehTXcT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59ECE606A330
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 06:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59ECE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VrZHnonI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XzehTXcT
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L4IB024504
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 06:00:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	e7M5skYD07cMz8116TSok1G6IIJNd2THAmTflPNBYto=; b=VrZHnonILhOUnDAU
	B5gqYdtA9NMaLYJIDSJ5b3dPGB5/feRKtq1A7XSO1xqvZpkjK1TvEYz4z10i6eTU
	vcZehoM9OAXY0bgHXqJJkUbqbU7zdWgwwpXtPzgZ54OTSV+tRjUXJT7JAwAdaxi9
	2VJzfZDfx0piMf0laetdHfHd2b8nIYfxYayQobelDrXZ9fEEwK0Y/kdKhCAEdPIk
	uv4Rpk3ilkePXQK2NyHPaPMomnW33mydUk4pAlheHDmPmMafaNJYyY95Gp+RS2MP
	GkfifuS4/W5czr3EKfR7sIn2r+HrWudPnyzTE6eseAgBJivc+Dr/NpIyKp2M2YSr
	kPciGA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ffgsx30-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 06:00:44 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b6463f95a4so8898387b3a.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 22:00:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796104844; x=1796709644; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e7M5skYD07cMz8116TSok1G6IIJNd2THAmTflPNBYto=;
        b=XzehTXcThPCFYhgWXnVrWp25C3nX57QR4fKKzxuoVz4FRUKYKu3vs8o7hPxQ+99Zc/
         30+cz/8XxK4Jhq5eNc8+njqwOnQPhPGuyDb5aAqkbcEVMyrN1P/F2vf9ei/6myf4qfal
         hn4I3Fwj9htCklQljd+60HAjhqBPKGTAigmsII2ZSteI90m1prvNtORFq6K2E7Z8MrR0
         5FACZryq0Q/BmFQXTLN2yLurvhwmFFr8QP/gqxcMSXV+4NJjQ0x5rqwkxRgRsoWDAsO8
         U4FUQB90Cb8eWnrX/xdcD1QjJEY3hflEAMknu2u+svK4soTXEIMdq/nIerAyL40NUAT7
         Fwtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796104844; x=1796709644;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e7M5skYD07cMz8116TSok1G6IIJNd2THAmTflPNBYto=;
        b=fBTwGcv4LwyrDFkij1eeg/ASqsqHdm/Rz4MMj+A9uTVop5KYlFAt6buviXWf6kG0MO
         foNsKn+hZ41b47ChHxgLC9wJqeuiNZTkc8Kfu9BY4YDdmGhjq4V71ZgXBUTIDVFhJv0l
         XhW/1t1J5jQbyiQTLWIeGXb5BZ5gCMDzAUS8+Z6X6/OtBKMh8Fbx2hnqrgJ8qbd2lqJa
         Vcl9iZzGcYgToLTKsNiyu6+GkIbsZ3SWFvNpPD1QzfARddFkjIrb8fBeAFpkcJNpSQbd
         6ohxzjkwn1+DK3o9bKrC5LiMAgOMRDitatwcxEn25FbxsDXm1wCpXEzqsZd6byPkm4dh
         oxCg==
X-Forwarded-Encrypted: i=1; AL+hErGzVBhi2H1wPMF3SVC0urb1C3ak81uuVFK79Tb4GTU2MPsSXt8TNHefCRVIzoSzZXUwSTsI1sI6WBz6@vger.kernel.org
X-Gm-Message-State: APuU4Z9cI2PLGTmtY6svm9M4yvFODJIdCn2smUaA+iEDdsFp6yJexLYW
	/w1GuKU5n6g0Xz+jXw1fK18LyIqk5/7c09pc2Lnc0l3C9igbbdxVuGbRcW2MGjc2z/QW9Q0Y1m8
	sHRocpRwn0PUk7rs107icHG9xfYbAN1VISy0ng9IEDG/vIACl6kYOwqZgoJC2v8E=
X-Gm-Gg: AZFdTZd2sJ0eHoje+O2N+2y1/lUWXVGWHsQB2iRuHCRyj/41HsGOzPeopG4yf2+NQ2/
	sv0HklbRHuRtkWdsRy0jLAc+1Ngg08S/bUenbp1/8liaPdRnq2CPCV4Xhv3Rp3X7XOza+Q4SBbY
	thZp64hq4HWOb/w7dxb2WMEzVoPP9dnPxDP7vsSGTv6xQUwTL+thUzGRMjoS15jhYZBpDHXWCAi
	diqtU0R0O6g1jtNvN5ttfDe8YZjAVp14mmNqTDgfRhHiBzqR9MjYAzsm48UxyjzgpKg6T/g7naM
	Zi0gIwFbyolCZ44R2gVQWMjBo1EKPXMOcizZFwcf+lYStmyYXN2QKAMhpnHHYTd8tgEP00XJckg
	MWNAiaVnQ3aAVmZvVBC0GPiyAexpffbrA89MNDR+VT7SZNNSFdYCzVKVh5tdsulM5f867pYHpH5
	Bgx5g=
X-Received: by 2002:a05:6a00:28cd:b0:8a0:1a6b:59fa with SMTP id d2e1a72fcca58-8c87cc4319emr31588980b3a.37.1796104843486;
        Mon, 30 Nov 2026 22:00:43 -0800 (PST)
X-Received: by 2002:a05:6a00:28cd:b0:8a0:1a6b:59fa with SMTP id d2e1a72fcca58-8c87cc4319emr31588924b3a.37.1796104842770;
        Mon, 30 Nov 2026 22:00:42 -0800 (PST)
Received: from hu-kotarake-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8d329855224sm7332305b3a.38.2026.11.30.22.00.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:00:42 -0800 (PST)
From: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 11:30:12 +0530
Subject: [PATCH v2 1/3] dt-bindings: soc: qcom: pmic-glink: Document
 battmgr-interfaces property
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
Message-Id: <20261201-add_dc_in_support-v2-1-ce0714828365@oss.qualcomm.com>
References: <20261201-add_dc_in_support-v2-0-ce0714828365@oss.qualcomm.com>
In-Reply-To: <20261201-add_dc_in_support-v2-0-ce0714828365@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Sebastian Reichel <sre@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-pm@vger.kernel.org, raj.aryan@oss.qualcomm.com,
        kamal.wadhwa@oss.qualcomm.com, jishnu.prakash@oss.qualcomm.com,
        Rakesh Kota <rakesh.kota@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796104833; l=2418;
 i=rakesh.kota@oss.qualcomm.com; s=20250919; h=from:subject:message-id;
 bh=YZC0vL1Q4ppb4/rfqu6hz+gWaDgVBmTzRmhutv0ISdw=;
 b=PjCxPFxJsXE7XhAkCOAz8J1jkRef9OYJG9HSLQJtt3zBfUHX3oM8DPxm0jrtHK9aoc/uWa5tQ
 Dw1e4mCkR4RDdTdw5X647V/JztzVYLUwlumaYvAMKQzUUn+ju8QA7ek
X-Developer-Key: i=rakesh.kota@oss.qualcomm.com; a=ed25519;
 pk=dFhv9yPC8egZglsSLDMls08cOvZKZkG6QQn1a/ofwNU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyMyBTYWx0ZWRfXwdtBD86Z9Muu
 CiwRdvXCkm0JdudjCr3bpzPiUWfTy20VqAk/GinAlZc6hIscaI834VWBHYRWqZ4FwFe03b+IlGN
 ZT8mR/s9+4hIItxl/dwqgLpwtYEqK2gm/InRO09WSQ/S2ezYuqImorOHurAhJ7DdvjtD5H0xjVG
 +sg3o7FWPN0g+HXzR8ehLD6RKOvrEvnJxKXd2Z7Q7DLm3wmaNy0D6mdne5xj6yvm+QHfIU9Q1r1
 xtb5cWCOOAM+Sr0gUULYzo3hPwYB4b2J7hRr/xPUofC2gdBLdFctbhRSbJLy0YvcGUGMD0sEeiN
 P1DUNfJkUyySTcBfvGPGYD1pByd5hkT7H6dVkGThbvqcJsVzertnQaJonfzt5myb6zEAPRlua17
 1eeZIkCW/s5dwjnp5/kmLpbyd4qbMOz5MCa96Pn6+WddZK6zvephuBbbfmzENLigtUcCb3ovx6o
 JoZ6hxYDjWhdOTEHbQg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyMyBTYWx0ZWRfX11Ho16cCov2O
 X9yC79sZChYAQdP+gvc7LJrK1x3biFNPDXlm5WuYmHqg7vCsQU5MfLVJeCGIAjFoTUBfe3Ycpiu
 MxRXS6h9oyKUgHKAZ5zZSSoplH31U24=
X-Proofpoint-GUID: UEmQN4h9FJx5dNx2nFJTsujbP9DVGhI2
X-Authority-Analysis: v=2.4 cv=dvpOmFg4 c=1 sm=1 tr=0 ts=6b0e628c cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=9grmcbCntpHDHzH5FGEA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: UEmQN4h9FJx5dNx2nFJTsujbP9DVGhI2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 bulkscore=0 clxscore=1015 suspectscore=0
 adultscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010023

Document the "qcom,battmgr-interfaces" device tree property for the
PMIC Glink battery manager node.

This optional string-list property names the power-supply interfaces
(ac, battery, usb, wireless) that are actually implemented on a given
board. The pmic-glink firmware is generic across qcs6490-rb3gen2-based
targets and exposes all four interfaces regardless of what hardware is
actually present, so boards need a way to describe their own
configuration. When the property is absent, all four interfaces are
registered, preserving existing behaviour.

This replaces the narrower "qcom,batteryless" property: a board with
no battery and no wireless charging hardware, powered from a 12V DC
adapter, can now list only "ac" instead of relying on a MAINS-vs-BATTERY
boolean.

Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
---
 .../bindings/soc/qcom/qcom,pmic-glink.yaml          | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
index 8ca057c4e3e6..4204df0fa4fc 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
@@ -80,6 +80,27 @@ properties:
       - const: charge_limit_end
       - const: charge_limit_delta
 
+  qcom,battmgr-interfaces:
+    $ref: /schemas/types.yaml#/definitions/string-array
+    minItems: 1
+    maxItems: 4
+    items:
+      enum:
+        - ac
+        - battery
+        - usb
+        - wireless
+    description:
+      List of the power-supply interfaces that are actually implemented on
+      this board and should be registered by the battery manager driver.
+      When absent, all interfaces (ac, battery, usb, wireless) are
+      registered, matching the firmware's generic default. This is intended
+      for boards where the pmic-glink firmware exposes interfaces that have
+      no corresponding hardware (e.g. a 12V DC-adapter desktop board with no
+      battery or wireless charging coil), which would otherwise cause
+      userspace to see bogus power supplies and, in the battery case,
+      incorrectly trigger battery power-saving behavior.
+
 patternProperties:
   '^connector@\d$':
     $ref: /schemas/connector/usb-connector.yaml#

-- 
2.34.1

