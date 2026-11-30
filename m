Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035823;
	b=B+fsGocecYD9UeuNe1Qf4fD4CJ/NKn+O47ditRFpYFFD2ScwjCeSLu4FCmfMMgQJatV2
	 Xtv+uKbra8klgw3ZmZrxSZL475HPe//9qgjgqNCxHrWuOtlRJcfBTG8RXEWDfopXmXhwR
	 7GrwD+58Yn3eMk1eABwF0NH0iQrYDje82MeygAzHkupvzPEhh/YJbC+sK0G+YnvXQRl2/
	 celxA1JsWtIm4WwsxTXa0RJmoyHQWip2YDyAlfC2ZaUu5xqfYpXItIu/HPCCqAHTaJlnF
	 rF1mihwl7Q4aN5Txo2qGxHZJgJpSeOlyj2XMV325nyAuhGqHCRTs7+GD96/RzQhXQtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035823;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WV1LIWnVkjbBLLUEtBZX/lZjdaXlWqoHK5ypm6O96Co=;
	b=5euajBkVvXZfvvuNmfFV7X/MSMyZaw0lpMHBp/U9deKuealXQ7QuIQT42xCATUHY6SYg
	 cB2Vj4QKfRBwmlTahRGfhxz/Wj5BZebaLz2jNL9A7iell4bL1y20YymsK3RME/wo56//4
	 CQ++d1ODG63j7A//irys1K2lS+wJ74exut8zuHCUf9lhfgAUx3vOzT7JTCKmgNJ9ty5Oq
	 F88gwvYcYkKsBLZeFuNV3XPDi6Pwb1afB9RQgInpoe7OaYmAPMQ/4Dyc+UmIk6MUf+8NC
	 FMRgEA5LxRSCR2r1FyAgdhmXRWeV+LQ4sF4GeB1kKKCsM28kfqqsajxxnkROC37cpeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IV7yXnfX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YbwUQ73T;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA9D2606A320
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA9D2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IV7yXnfX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YbwUQ73T
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V4ZO2004175
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:50:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=WV1LIWnVkjb
	BLLUEtBZX/lZjdaXlWqoHK5ypm6O96Co=; b=IV7yXnfXjZOvbWc87REDN+zJs+2
	FyWPoUUpPQNftBcyla+HUE7HTDiFyS+BbUNuJgrDp3/pJ01lfbo7arM5n6SE6+zK
	kbxJoftaZ9jiHi1zND0bhWsrBDFXquFWi9FPjuRMjp/ZW948iAixdwQvfPCw1Y8r
	T5tixnP8UgftaDREbOI1Q4LxmmLg3eSsiX0G+yFzxf7fBH0ZQMSKJeEdDJxlbGG6
	jBNWfl9y7Vd6ivtRuUM1GCFOejC4+eKcMDsmwF+oowF69sw7pMMk3dxEFP/w+BZD
	s5vTPBDl2iDb8y666pE4xV39vbDwvQBOxQZYoZ6XNhCsuTzGwhMOKybzyVQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477gxjr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:50:21 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9495c71055bso1002144285a.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 02:50:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035821; x=1796640621; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WV1LIWnVkjbBLLUEtBZX/lZjdaXlWqoHK5ypm6O96Co=;
        b=YbwUQ73TPvB3Wqm5Qjiuk1Bk+Ny9D6+4R/eeT7x/uUMtdI0D9y75X0Sj6QVXYd6xms
         f585+P50P0Se2EhJcnrAmf2RhLTs/sceEim6Nk5+rxIGUWAJJm71VhPQALwdGx42NwrZ
         ZdCszCLGTMtNNt7ChsE2qs6KJB0xTG+FTYMpQwnCg5I3tpvk9DMTCcPHFJo4bFmlwDZ/
         BO0hYhIZfVE5xavJJHgKLmXowzTqHrrf6a2zekDHqQ93YePrfmdtZ6mjzmmaAIBwSuEm
         X+AqRiuGuo2yJCjOW6dTwTbP+DB+nH7IqNLrev25V5nWiY4m5U2MwQtdpZceYuaWpx95
         UQyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035821; x=1796640621;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WV1LIWnVkjbBLLUEtBZX/lZjdaXlWqoHK5ypm6O96Co=;
        b=jY5tXnt94h+0VCxc7r0cdavOIBd1i6Nyfzzq7M3j1cjeQQXeJOGo6uhS+OJrirBiyI
         2q0Nq+dKX2XG0cij7o6jhHMOfKDTlwMVPc8C5+hshXW+LMg71Mc0Q+tiCsiPrNLSa4KN
         9Mqk2dkB5xpNNQol9HKlt3qeuO+Rv+7OXikaDPvtYLnOtQntd0MndlampIvPT0hSnthP
         PkN1xjURmET4j45zg3QI8shw0T2A72RdTiruq76QufQUUyC8pjvJNFhIVu0G/V5BlHcb
         OJBmJAsXrfB5ea6MYHU0KCL514brcM/234kRexfHmTVV7D6cquqUPl3HMlJOL0S5soet
         kXaA==
X-Forwarded-Encrypted: i=1; AL+hErHADFXkiWYfFp1VUXUy3PkH88JT2kwEwDKK0UWDuLUr9upb0DcrKwV44pWRbeb/Wd8sp56iHKGhaz6r@vger.kernel.org
X-Gm-Message-State: APuU4Z9XCnh5LKURW6A6CqvnvPpg+e9JY9UcPCzbP+YdGKPCWCXUdCSj
	UhdXSq4XEyemOwhMwlfSrZ2Wwh57Hr0TkZ6aAgEUKYUbwrqfK2z+xCoXifFLomI/3+e9LnSRmdM
	c+Rogx5m/oQS8kt9VDu6yPLERoHv74cyZRwEqjTwRBL50u/shop9LtVzWGmURUiFL
X-Gm-Gg: AZFdTZedU5EMbOkyhRv9X9vDbJH7W/bWIY7qxxwdC8Q07JttHvCtW2NHdM85r6duZf/
	LmxSJc+7lLJdw6Fu0XYCjzGKzEiZnT5PIV2xbOrLXcMiMWi7Xp4Fxr+bVLxhfnE0OnR2EwviyHY
	64ADwDpDz3opzb8NRgfaI3buL51P9nHt5eM0ptYRX/Qbh4SLed1lZpj5z/waTPNTQiLoXk/kX/r
	hvKtkNjN7iHf5okPWN2kROeaMXhpppAeGM2qhxd9+PEG3i+ZXgyWaZfSHR7z8o0tbBxDlomvyhb
	ZJ/XC+pJfRUMKO2BWo2W+LogiR4ZtPYBnL23AQXVCWmMlMNYRJI8EPb6c8KQ3HLkZXqPVkpgjNP
	PGJ6txEGEiyvGyde4QP8ePylEnouQmXQ5F6ZUnJJaHodgMrR2tqAK+Ckn7Rt0R83/SrEDTkOeng
	==
X-Received: by 2002:a05:620a:2b99:b0:93f:dea:3b7e with SMTP id af79cd13be357-949ba9b7e59mr5623978585a.24.1796035820965;
        Mon, 30 Nov 2026 02:50:20 -0800 (PST)
X-Received: by 2002:a05:620a:2b99:b0:93f:dea:3b7e with SMTP id af79cd13be357-949ba9b7e59mr5623976785a.24.1796035820570;
        Mon, 30 Nov 2026 02:50:20 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm845401435e9.1.2026.11.30.02.50.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:50:19 -0800 (PST)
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
Subject: [PATCH 10/10] arm64: dts: qcom: sa8775p: add the Titan camera NoC node
Date: Mon, 30 Nov 2026 12:49:55 +0200
Message-Id: <20261130104955.1288089-11-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
References: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: UDXbVEuoPhLAyLj12NetttneZDZ-XSLL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX5iSSaVI7eT0a
 9MenaSPOqKAMuiG3LZZ/lLLMJg8QIe5tLJ/PgM+1YqWWLZAn6heyTIFC3V13t5WytH8idaaZD/i
 YyzreoTNWrt909tYKn4rrM/fOKXp1tE=
X-Proofpoint-GUID: UDXbVEuoPhLAyLj12NetttneZDZ-XSLL
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d54ed cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=GqJqK0DqGAcY9q4-nOMA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX2gxN2GvWWHy0
 O1qc2SYeJgnztuUUrNKqEDb30stpBTuynaB4aGIK6f3xwNbLXBI6EaPutpUpz74x9ulIxBtzHfy
 h1Ls9TNMmuXfiMNu4votaO1W+iR1pe/oEF9L6XFwUscuDht71asLCB0/SS423wuynEd0hbqtBAR
 5iIrHSFyZ7R0blG6icwwc9VZOu2J9JQpRM8/0hwRuf5gdedWr3HAMqhSJ+IzXuBRgo6QTkGQLp9
 p4tj+2u1/Mtk1/+mUVnnhC0egj6OlSrs8GhwZwNCISrSVbHuDe8iH0v6187jjqpoRGA5Z5H8p+A
 WHdPVl3tAS/QEyVGPsIMSThekKx/AHzGwmcRSX8KhiKIX79dGv+MQsFmyIogxoT8uF3qFta5fNn
 32dxTBHARmWdv56xxJNDrYtL5w2KvFxey8pNm8lCdejlbSfsSpagzE5Ty7VpfmppnEjd27P1mrG
 ygZxw3hfDWaphCWxjgg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

Add the Titan camera NoC node. It registers the camera NoC
interconnect provider, so the camera clients can vote bandwidth on
their camera NoC ports and on the camera AHB node.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi |  6 +++
 arch/arm64/boot/dts/qcom/lemans.dtsi        | 58 +++++++++++++++++++++
 2 files changed, 64 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi b/arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi
index 91c97a55f278..ad7463a701ba 100644
--- a/arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi
@@ -3,6 +3,11 @@
  * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
 
+#include <dt-bindings/clock/qcom,sa8775p-camcc.h>
+#include <dt-bindings/clock/qcom,sa8775p-gcc.h>
+#include <dt-bindings/interconnect/qcom,sa8775p-rpmh.h>
+#include <dt-bindings/power/qcom-rpmpd.h>
+
 #include "lemans.dtsi"
 
 /delete-node/ &xbl_boot_mem;
@@ -21,6 +26,7 @@
 /delete-node/ &pil_video_mem;
 /delete-node/ &scmi_mem;
 /delete-node/ &firmware_reserved_mem;
+/delete-node/ &camnoc;
 
 / {
 	clocks {
diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index e298747c06bc..18148e1582e3 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -3348,6 +3348,64 @@ cci3_i2c1: i2c-bus@1 {
 			};
 		};
 
+		camnoc: interconnect@ac1a000 {
+			compatible = "qcom,sa8775p-cam-icc";
+			reg = <0x0 0x0ac1a000 0x0 0x9400>;
+
+			interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&gcc GCC_CAMERA_AHB_CLK>,
+				 <&gcc GCC_CAMERA_HF_AXI_CLK>,
+				 <&gcc GCC_CAMERA_SF_AXI_CLK>,
+				 <&camcc CAM_CC_SLOW_AHB_CLK_SRC>,
+				 <&camcc CAM_CC_CPAS_AHB_CLK>,
+				 <&camcc CAM_CC_CORE_AHB_CLK>,
+				 <&camcc CAM_CC_FAST_AHB_CLK_SRC>,
+				 <&camcc CAM_CC_CPAS_FAST_AHB_CLK>,
+				 <&camcc CAM_CC_CAMNOC_AXI_CLK>,
+				 <&camcc CAM_CC_CAMNOC_AXI_CLK_SRC>;
+			clock-names = "iface",
+				      "gcc_axi_hf",
+				      "gcc_axi_sf",
+				      "slow_ahb_src",
+				      "cpas_ahb",
+				      "core_ahb",
+				      "fast_ahb_src",
+				      "cpas_fast_ahb",
+				      "camnoc_axi",
+				      "camnoc_axi_src";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+					<&rpmhpd SA8775P_MMCX>,
+					<&rpmhpd SA8775P_MXC>;
+			power-domain-names = "top", "mmcx", "mxc";
+
+			operating-points-v2 = <&camnoc_opp_table>;
+
+			interconnects = <&gem_noc MASTER_APPSS_PROC 0
+					 &config_noc SLAVE_CAMERA_CFG 0>,
+					<&mmss_noc MASTER_CAMNOC_HF 0 &mc_virt SLAVE_EBI1 0>;
+			interconnect-names = "cfg", "hf";
+
+			#interconnect-cells = <2>;
+
+			camnoc_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-300000000 {
+					opp-hz = /bits/ 64 <300000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>,
+							<&rpmhpd_opp_svs_l1>;
+				};
+
+				opp-400000000 {
+					opp-hz = /bits/ 64 <400000000>;
+					required-opps = <&rpmhpd_opp_nom>,
+							<&rpmhpd_opp_nom>;
+				};
+			};
+		};
+
 		camss: isp@ac78000 {
 			compatible = "qcom,sa8775p-camss";
 
-- 
2.25.1

