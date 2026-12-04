Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370843;
	b=zwkiUidC0Ylvs5KJ8mX0bHXtqydTmdPgCYVWKybNpFBb97bbu/8piyGYs7iJYJwps6hD
	 lovShNPgFSqTyeyJaFrje5tqfDQeTCVosSf840B8ijkQBRm9e8H9mhP/q7RvnxFSolmV/
	 RoYzhdO0G1uUTwcSrSuUVCsemUPmTGlO841PdNYuSjaggejugR1Ac6sM6qVnGZfQqg8hY
	 6IJGlOI8kI4fxqB+IhCdg4yG1zaRvWSPn6wdRbZVgt0Zt7pnZ3x2Hen8/7WM0wTx9Vz8g
	 N2WLVwAvS/wCzIRC81IMUJv2Rbwxnsa3bxRfGeOhUWXlsAdxzLECy/LEH/wsNqBKI7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370843;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Nqk1AK56p7WyvSp3guswzCwGFAIGdiseRsn0GuJ3gng=;
	b=O71hbhlsZeN0AYWe9NfIUT01hWdAXYww9ZwHxTEHOl3ugMGLag8sPRnSOVIlBq07aOY8
	 nFYVMChmJzUQhHqAayIXQc5ArmrkxbhaxhLMLTd2stBgQlHkAmGwBhkG4mx2G8ziofp28
	 Po2K0a+F3U2rArCthALbWeg+hOyEB2hyDcd2DCEEHB4SossvhO3WEGwQCFvR5m0rkWeLQ
	 LSjrogaevdhRMVypzxiyS6cmZuoHUXndWNjWmQwanWRP/CbjFxV5JiBEW9g2M2Rxmhfu+
	 ZAIQ7yZgre0ftEnnX6YSdJbBoQ077bz2aLG4VK3gi4VcCyq/Ypz/SRvqEYXxv3dE9cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PwxXB2df;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hy7tNo2M;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A01F60A2606
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 07:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A01F60A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PwxXB2df;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hy7tNo2M
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GJTJ2911639
	for <devicetree@vger.kernel.org>; Fri, 4 Dec 2026 07:54:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Nqk1AK56p7W
	yvSp3guswzCwGFAIGdiseRsn0GuJ3gng=; b=PwxXB2dfeYFPSLWHZ3pTBe+myD8
	E71khtht6BJh8cIOeHZE7Lah5DfrOrtkX9caetxS307zMB54cp/+Rd3AxcryLPEb
	Usqz2V/Ncx7/R0B98/4qHonebiifwyEjLF/NsXW62mirLyiUdnjW5Vz0TPxp+OMC
	0Ep7YCWDdDHAa0nZ2YkjeLM7bi7pKTA6CXKR/PdGziYLzn7DdS1jsWr/It2QJ+v9
	gr3s/+TiWjOm6agO72VgwAqzLqPOX8IBvhbM0fM/WHPxNNqhJ/ndpFp7NQJGHnQj
	bIqgDkiX5pnTbm7gWh56GvtW/g/EXcnBku7sNYuX/+62fLnWb8UJX8vkMIA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qreqe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 07:54:02 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99e0ee0db35so465348241.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 23:54:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796370841; x=1796975641; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nqk1AK56p7WyvSp3guswzCwGFAIGdiseRsn0GuJ3gng=;
        b=Hy7tNo2MWCike+2PIASvu/y+5jMMgxlj3tA2y3pUoA+SWNK5WbRFNtwN6CHEOSdfgl
         7y1A0kSE6ThjlmHVKk5UrjxIXVGeTwLcWjn0YHCnRpQPQ96R0ZyLXkVfsWEkEbZaNazy
         1j/mVDu3bnsJkFnMFbIhAg/UMSGCJwHN8j7lMQh590zn+FZRDpntTAomK45oPwxV4vBx
         XdJ/lt2IjQ9e6tBRGMNHJGnIs4JuJ6dqE1rXi7VP92mkj5gmvfvoMA6gbhSfIj470Xzc
         ErVD8uFNvwptLQqs/n/tHTLB5dJwn6/vdXR954L15gh2w4D7Nih7+jamhTZrbypJEHO1
         bsLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370841; x=1796975641;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nqk1AK56p7WyvSp3guswzCwGFAIGdiseRsn0GuJ3gng=;
        b=pVvsOBBxP0ryl/WVa3sYazTCTYxmAggtw242jhOjxyz/3f/L2xoeBHZPy9JP5ky8ht
         IrHbLS+uQh9ziEElh1tcuqGIPMAHFU34cVBM59L2Y+wy0GBf5mmUT28SXMCllW9lGRWB
         p69EQx82HpskYlhSPsGdD6cAewdB2n7ofWE9XpkG+NStfENU4/2fdu1Rm/0HI81QRBrU
         hYQD1DUlMBYlyrVWW722QZKhmbgspokG/ZfPG9wOT6aVE57ZsuTO8mfI6Y99YTr6R7Sq
         Q9XrCYdJ7o3SYI5vUcgb7gxUF2ltP98LvNdO0f2yp2dgqXJC0xVEAVsTp9dPYE+lPXaV
         7n+Q==
X-Forwarded-Encrypted: i=1; AL+hErF+DvYGv4OIkMmSrA05M3tmL06+V75NpNRcnIEbATkjSs8rMkErrkhN/GNNn6JHpFbmfgHgaDFrALO8@vger.kernel.org
X-Gm-Message-State: APuU4Z+I+ntX2TAoxGJ1uKuU1mS7anQJnWIE1Iy0yjVES16i9xO6piSz
	m42U5dNMLA8uS7ObZbeenaHdjdGWKqBrJqXlIZ/xTIH2ymrJaf9MATOO6dN/NMtzdJiPOMJzd7K
	tW/v8TcWfuGG/aWed4AvtB7BQeJtnVOGByHCMYVLkqXIJQUWs/tj/EVgIIfKim3Uu
X-Gm-Gg: AZFdTZeNAZbrqsZiz4BAoQZ1fSjQxfEyCE2xAR63Sc+WwOm93TQ/62cfC1C7Cr6PNcU
	ny8VgH03o4jp5Unu9FdAcfQgdicc0pjZdPpj2FxKjfB4jVkIUVYYqb2u5k7CGkBErmevvULa0kW
	sCtfYtKAa70yIbkgCRWHYhY7BYkjEijxWze3oxiZ30lyneiEiDXSpDoaxSs72XQJafDX5bUp/Jk
	F88XT1pyazjUkIKmmlk80/dVn1aYJ8STeFBXlMmgk0ny0ce3SKQw12tMg/jVBvvJ2+uGKgb4FCX
	9vIWwCtey2/gSt8l8XlK0VmKygUZLDMCKU1w957Dej9ZL5Nir0ln7KzIpOr8WAQFRaBljJu0yvy
	Nwjh/9DNIA/kiQ9P153CIKBxXjYVn18Q0bIFYFw2SRvUvlE3gS/yhMkn8rZ6xEHbRFl7ajDwR
X-Received: by 2002:a05:6102:1481:b0:7d6:3d9a:4da2 with SMTP id ada2fe7eead31-7daec8184cfmr838512137.26.1796370841024;
        Thu, 03 Dec 2026 23:54:01 -0800 (PST)
X-Received: by 2002:a05:6102:1481:b0:7d6:3d9a:4da2 with SMTP id ada2fe7eead31-7daec8184cfmr838494137.26.1796370840556;
        Thu, 03 Dec 2026 23:54:00 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm3994328f8f.41.2026.12.03.23.53.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:53:59 -0800 (PST)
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
Subject: [PATCH v2 08/10] arm64: dts: qcom: sm8250: add the Titan camera NoC node
Date: Fri,  4 Dec 2026 09:53:37 +0200
Message-Id: <20261204075339.4077387-9-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Ne9zRGD4 c=1 sm=1 tr=0 ts=6b12719a cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=Hf3ziJuzjxKbxx8xgMMA:9 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfXwDTcaGzJoG0G
 MYrIgFVHO5P7HWg0UqnlGoqY2GsW3O1JUHez9+pkoBizLeU+HTKf4xkOMjZHT518yo9CkEiF0Qj
 7rKeaxm/flALMYcoY5sVcnmi2VKf7tU/RNQgtLBJwiVbkbwBuSE72tf03iCWpsM+vPDVl3FwTVW
 m1Ej2O207uX2hQ9uJ7k/2+A+c+3tZ9k1Mx3NcWZtyk318yF+HwRhVAW4mVIL2V/wgPve8cUduek
 6Gi/L3TwoI5SW0IrIXsz5cahBXkrqGsZK8SBuv8/17mGI0a12w0WVgL6HT682Mn2FvJT+Dd4HG8
 G7Hd3jPaHHeK7iaJRSzYB+HxjaoU4XPJIZJqsmBLUdNvwhJ+cHOnRTCcWciM+2UgojIasEX/r9g
 vCg/Rzdi1WLvRao4Cf6lExKzgpXif0npLcbO+/uYRFCMZ6aJUY4GbhSClEmaSqCclksCzBpxpZK
 QS0SL13Mg+6aNvJ69yw==
X-Proofpoint-ORIG-GUID: m-2dvv2W8q3zh7QUMR7AdpYSVDnEWCfB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX7UVnccGMRpvo
 SdGO0mgt4TfZTaQUAcZKa99Gj2muW4MkXElV676pa54p2WutrLSVHPjCrTLYNFpy6yNj96YDSF2
 UEwOAXDTiZsRi7nJu58ujjE2mhqP9rU=
X-Proofpoint-GUID: m-2dvv2W8q3zh7QUMR7AdpYSVDnEWCfB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 phishscore=0 lowpriorityscore=0
 impostorscore=0 suspectscore=0 malwarescore=0 clxscore=1015 adultscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040031

Add the Titan camera NoC node. It registers the camera NoC
interconnect provider, so the camera clients can vote bandwidth on
their camera NoC ports and on the camera AHB node.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8250.dtsi | 50 ++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/qcom/sm8250.dtsi
index 992284e64d38..a8ed6d9847b1 100644
--- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
@@ -4407,6 +4407,56 @@ videocc: clock-controller@abf0000 {
 			#power-domain-cells = <1>;
 		};
 
+		cam_icc: interconnect@ac42000 {
+			compatible = "qcom,sm8250-cam-icc";
+			reg = <0 0x0ac42000 0 0x8000>;
+
+			interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&gcc GCC_CAMERA_AHB_CLK>,
+				 <&gcc GCC_CAMERA_HF_AXI_CLK>,
+				 <&gcc GCC_CAMERA_SF_AXI_CLK>,
+				 <&camcc CAM_CC_CPAS_AHB_CLK>,
+				 <&camcc CAM_CC_CORE_AHB_CLK>,
+				 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+			clock-names = "iface",
+				      "gcc_axi_hf",
+				      "gcc_axi_sf",
+				      "cpas_ahb",
+				      "core_ahb",
+				      "camnoc_axi";
+
+			power-domains = <&camcc TITAN_TOP_GDSC>,
+					<&rpmhpd RPMHPD_MMCX>;
+			power-domain-names = "top", "mmcx";
+
+			operating-points-v2 = <&cam_icc_opp_table>;
+
+			interconnects = <&gem_noc MASTER_AMPSS_M0 QCOM_ICC_TAG_ALWAYS
+					 &config_noc SLAVE_CAMERA_CFG QCOM_ICC_TAG_ALWAYS>,
+					<&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
+					<&mmss_noc MASTER_CAMNOC_SF QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>;
+			interconnect-names = "cfg", "hf", "sf";
+
+			#interconnect-cells = <2>;
+
+			cam_icc_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-300000000 {
+					opp-hz = /bits/ 64 <300000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+				};
+
+				opp-400000000 {
+					opp-hz = /bits/ 64 <400000000>;
+					required-opps = <&rpmhpd_opp_svs>;
+				};
+			};
+		};
+
 		cci0: cci@ac4f000 {
 			compatible = "qcom,sm8250-cci", "qcom,msm8996-cci";
 			#address-cells = <1>;
-- 
2.34.1

