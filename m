Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725491;
	b=pS4/AFMi0UKQRioJK5UnARx+wvdavotKsP3CqS23Q8IJT2U4lx3OG6QMBl5CUrGN2//3
	 0/vHjvCm2ImoIzm+8hvX6UATGgzXEZ+4mfcRsmSkZTaToRXCtaEqfm5NGZW6SGA9nxHR3
	 lKwaM0xKtCqUhE8hY/E5cPBgQUad6XBByzqJjYZlGFaPvQu4Nxiof4hG2WswjhANOPnpl
	 6mDBTvCT40IAP4pPEKi76aN2heIPdBwrn/5aJI0jCkZ3ZXH2H2UGtV5djftYlC40eyQ2G
	 YI16R4bQ2thwqqzLuClS608pi9niG4b2R2FximhyWUYDiNH+Tt/EMzAxljy70XsiJxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725491;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=M5/x6tDHQEWvcxQHQtgapaqhEiEc/wvpDkc/O9aTQvM=;
	b=T+haZUsRvjXZPmzdiqe1tYtpWEIA4EB1J51sSFW2vW3eTyOyzi8k5cD6d43T/gd+70o3
	 KlZTxLrKw0snviYU5WJIN7Jhd3BeKZyisU4dlvNQz6LBnD13rnxs0tTZ1IaC/5mjL3ub3
	 d5jRUhbFOYfkN3Dfnb+QAWd5AVw2HxMolM+QXrGXTy9FzdiTNLyEVXQq8rEHe/CcuLzvL
	 i6JIJHxk76KW4U/98nirhmhIXZtD/2BdiS+8xxrCZMd8ZqcPK6SJB6qC2Az1IeppjVQgF
	 XvW38r4Ob16o/DumW46qakpH+vQJfA47jkc7icIn6mCo0CwCPb5VqjT72OfIvdfrLew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qni9xavW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aqoQ9Whr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1AC2606A330
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 10:24:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1AC2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qni9xavW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aqoQ9Whr
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88Gck4135846
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 10:24:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	M5/x6tDHQEWvcxQHQtgapaqhEiEc/wvpDkc/O9aTQvM=; b=Qni9xavWWPFjuFWI
	Eawd6qX0C+RLOgSBHjAURwCrXFC5h8tdC0+5TLnnSIinw/V/63+8vrXWk36wKVlY
	u03gbQ4Glcfqekq0qtdMNBqPh3TsBWKOZ9J3vLzJf7fauwCyv7S8s3kear1BcvPP
	nRSnwFTBuiCOR9ajqs1niGCljadI+K8xp3p81+ceKJ+lLL/QJERR/zAJQeVk6ktz
	Ssevaqj7MD0FJ5xWppItl95vDF1ji2CiAOS8MSDFowoF2Czv6XpYmgvkCZQa5XZB
	u1qVbUm+yAL7JJO1sS3tan/B3JBQb7FbhTFyUbamCGEajk7IvR0u6eC3PoiH0OFi
	aEmXzQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee890f4j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 10:24:49 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55daa76673aso13601651cf.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 02:24:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796725489; x=1797330289; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M5/x6tDHQEWvcxQHQtgapaqhEiEc/wvpDkc/O9aTQvM=;
        b=aqoQ9WhrryQuEdR5DACZbHmJLukn2E+HkMvq33huh9jiOTxe1Q0ycVNbqcScFFzoAm
         0bxf6bsWmi/xs6t4CrHK/083W+1zTw9oWPdZRAvFiD5Vf++/bkiiJ/4NfAIugJBYP0/Z
         wC00lV1Nd87TIkPDpnX/L4rXGmE/2aBk7cUXwhFJbWowJY7UIWL+kVYbV7vXS+tWKEkc
         oViUIvzX+IacTzpJqfpEF8SmbRfNCoAvxyadaRumuSGZkCePc5wmd+gLmHw3RKRft5bf
         gOT1sz/ZArCB466qeC6JtZJOMucUuEfNkAN62V7BWDjhNbHqG/Os0uT617fTd+kmvyWN
         KGBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725489; x=1797330289;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M5/x6tDHQEWvcxQHQtgapaqhEiEc/wvpDkc/O9aTQvM=;
        b=K/K7q8T/AkexQNNe/Y/yk+DdC9a6h7QuzXcH7sAbLTsi2rrzN/CtU9UmyBTL0Z1iyf
         SeP53u0fmrmfahaqeq2rbxNTPHSIxV60T88mmC+aS8IbhQQSRk8m5dJYsW0CzT7Nk00q
         vIDJh+YmKhGBEA5XyPdmKiaoxpi52K8ouxOlAOzIviFV/ueOy9NWCJT5+TCQHBY3SFBb
         I58v2+ROLrQdbCFRVemesnVquLO0Pcxyvw6GR8655UBRXiAZADx6EYfvzOGb//OUgUOx
         cZuTaeO0S68J+0XUjRx7MLYnSrs6BHTlwfAZavZVsiLTcnVxv640KaIvyEE/8jBXUpm9
         rKDQ==
X-Forwarded-Encrypted: i=1; AL+hErEUQ5xj3iw4oYum+j/NGCOea2ZrtwqUqZb0CX6CDMh2Pxu6nPF4SpgeUcS/Ig+rCsYrLxodoN+UaEkG@vger.kernel.org
X-Gm-Message-State: APuU4Z9C8qKsiJSWmjJn7+RxN4H3zkUyBYA2Hcq0utE37wrHeGBtrGTy
	y3OgOSJl8JzHW5gI0Zf9TupW8jakABAz0HOQbo6XCZ1HQKlL9YH1OfAfa9GAHO0i4Rr6Gf4lv1z
	vwKXhjlwlzZocQC1t91ZjTHbQsja2BMmFeTtmgQSuu8uhPf64v0DpNzKXN208KIOG
X-Gm-Gg: AZFdTZcCvHDumKZK3EfC/gOC9skTqk1/6o71YO8gYePLMXf8KQv8hPgQcZ69Frq3l2H
	WE9MIOemg2JkoT5GWUGRtEgBegVKlg4ynalz4Bz/EP0JTK3jyvD0sd1sQk7Gpxduu0lTG7uq5ru
	lgHPDiQuuNkfi/IwmO1MDLWkutzonKEghbiyHKy1eePM+BV4eqyKMsgOI9+xEs3lH0gSF6sOJCU
	WHU1HVm1T5m/AhRaC47tD7LZZIRqcIMEEs7gCVpTtLrR3FtlHd7AcFdfaQn2YzP5nozzKF0LXg0
	NDCpemhyJHtogVtoElNnh/fsrPrcbsuCcr5jGlAWPgq1rn7k7DXosNxun+QaFGx9yT/r3+SEg9g
	Da3zy6EdOl/7i8DUdCZYxF0qs40ts8slV/ovoAcBwQUGkHn5CsylwgV61HaINLanT4pmazNN8dc
	vMZfRjoa3p7cWHBCSllGoHbynPleZNNgiNYzCtvwcbuA==
X-Received: by 2002:a05:622a:4209:b0:55d:137a:244 with SMTP id d75a77b69052e-55e38957c64mr193746611cf.12.1796725489124;
        Tue, 08 Dec 2026 02:24:49 -0800 (PST)
X-Received: by 2002:a05:622a:4209:b0:55d:137a:244 with SMTP id d75a77b69052e-55e38957c64mr193746411cf.12.1796725488629;
        Tue, 08 Dec 2026 02:24:48 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e056386fsm111389676d6.12.2026.12.08.02.24.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:24:48 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 18:23:57 +0800
Subject: [PATCH v4 07/10] arm64: dts: qcom: purwa: Add camss node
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
Message-Id: <20261208-hamoa_evk-v4-7-dd77cb623734@oss.qualcomm.com>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796725451; l=4138;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=KtKYszEZUir1OFFtx4AkYo/afW+HAPbbrM5dUHu3xuY=;
 b=pjjbI4ohwVY34cde3uwySQBQPqpiW8aalTLo40ar3hJaqja6fvIkheUXrXBXUj5MNm1CJk8sE
 /3pDmXy9MpdD2/N4I31w1NpvxYeReGvKA9DGcYMMlx3nS1GKeicOCzf
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-GUID: OIzISbBptqCjV6UFjtGPMiLNuTDSmUfe
X-Proofpoint-ORIG-GUID: OIzISbBptqCjV6UFjtGPMiLNuTDSmUfe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX06LDr5TUmwjD
 gEXS/WAdNtdd0xXfOVVfeQv9DQHHVcVLpYLC+LlmNtOLjtouE7unIlFzNRA3ocSTctSLvOYiBRv
 0dXbKvM+18gGyXwytBiVExKoloarWDjnMkOlNcl6DAlLMAPqrzpl2jfMWn4xtPEcn69kne1pc0p
 F70zjhYheQn6AkAPkQ0zXHCM0mVr1bGiX0y47Ob3UQPmreZl5WwJRBIugoIAJOtgm8o4z23rXNz
 zuYcjf6pRJCJTKBebGGCEwSy/rNP0RNfmtYf6y2u95vVhkbThwqLsGUABt4dMBhksT/hqe+iQOp
 BZPlcAnvc+67rS+QLDOai1cl8zwWE8pbKCxk9K0d/yJ575amj2lOviYW2DjQi1XCMEOKTFyVdFL
 mMedfHONrrBK+KOPKYe2mMQ8ahU25q1GIE76l+3AQGOGfRP+feWn4AAOjpk8FYMRzOozCIlZN2j
 cpYWGlZVckX41+6SjOg==
X-Authority-Analysis: v=2.4 cv=KIvPn1Fo c=1 sm=1 tr=0 ts=6b17daf1 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=enEnQwnD4QrxiUUDMyEA:9 a=V8yvMeUrOIq6HSHK:21
 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX31G7YkvPSycJ
 Gb1l7DWz665+7yInEoHhIH7oUe2v2YfU13dkOQRbtns4M8op1xJ42I06YFohwYxqg79994bVVm6
 yNYQ80vEldlTYv53O1SJwjOV0jzcNOo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080034

Add node for the X1P42100 camera subsystem.

The X1P42100 CAMSS is a cut-down variant of the X1E80100 (Hamoa)
CAMSS. Compared to X1E80100 it has:
- 2 x CSIPHY (CSIPHY0 and CSIPHY4) instead of 4
- 1 x IFE instead of 2

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/purwa.dtsi | 103 ++++++++++++++++++++++++++++++++++++
 1 file changed, 103 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/purwa.dtsi b/arch/arm64/boot/dts/qcom/purwa.dtsi
index 4348dd3d1dc5909ed16fc8963c2ecdf90f9f05a3..1f37512cef5cef0b1dd94350a42a11481e40cc89 100644
--- a/arch/arm64/boot/dts/qcom/purwa.dtsi
+++ b/arch/arm64/boot/dts/qcom/purwa.dtsi
@@ -9,6 +9,9 @@
 #include <dt-bindings/clock/qcom,x1p42100-videocc.h>
 
 /delete-node/ &bwmon_cluster0;
+/delete-node/ &camss_csiphy1_in_port;
+/delete-node/ &camss_csiphy2_in_port;
+/delete-node/ &camss_csiphy4_in_port;
 /delete-node/ &cluster_pd2;
 /delete-node/ &cpu_map_cluster2;
 /delete-node/ &cpu8;
@@ -19,6 +22,8 @@
 /delete-node/ &cpu_pd9;
 /delete-node/ &cpu_pd10;
 /delete-node/ &cpu_pd11;
+/delete-node/ &csiphy1;
+/delete-node/ &csiphy2;
 /delete-node/ &gpu_opp_table;
 /delete-node/ &gpu_speed_bin;
 /delete-node/ &iris_opp_table;
@@ -39,6 +44,104 @@
 /delete-node/ &thermal_gpuss_6;
 /delete-node/ &thermal_gpuss_7;
 
+&camss {
+	compatible = "qcom,x1p42100-camss";
+
+	reg = <0 0x0acb7000 0 0x2000>,
+	      <0 0x0acb9000 0 0x2000>,
+	      <0 0x0acbb000 0 0x2000>,
+	      <0 0x0acc6000 0 0x1000>,
+	      <0 0x0acca000 0 0x1000>,
+	      <0 0x0acb6000 0 0x1000>,
+	      <0 0x0acf6000 0 0x1000>,
+	      <0 0x0acf7000 0 0x1000>,
+	      <0 0x0acf8000 0 0x1000>,
+	      <0 0x0ac62000 0 0xf000>,
+	      <0 0x0acc7000 0 0x1000>,
+	      <0 0x0accb000 0 0x1000>;
+	reg-names = "csid0",
+		    "csid1",
+		    "csid2",
+		    "csid_lite0",
+		    "csid_lite1",
+		    "csid_wrapper",
+		    "csitpg0",
+		    "csitpg1",
+		    "csitpg2",
+		    "vfe0",
+		    "vfe_lite0",
+		    "vfe_lite1";
+
+	interrupts = <GIC_SPI 464 IRQ_TYPE_EDGE_RISING>,
+		     <GIC_SPI 466 IRQ_TYPE_EDGE_RISING>,
+		     <GIC_SPI 431 IRQ_TYPE_EDGE_RISING>,
+		     <GIC_SPI 468 IRQ_TYPE_EDGE_RISING>,
+		     <GIC_SPI 359 IRQ_TYPE_EDGE_RISING>,
+		     <GIC_SPI 465 IRQ_TYPE_EDGE_RISING>,
+		     <GIC_SPI 469 IRQ_TYPE_EDGE_RISING>,
+		     <GIC_SPI 360 IRQ_TYPE_EDGE_RISING>;
+	interrupt-names = "csid0",
+			  "csid1",
+			  "csid2",
+			  "csid_lite0",
+			  "csid_lite1",
+			  "vfe0",
+			  "vfe_lite0",
+			  "vfe_lite1";
+
+	clocks = <&camcc CAM_CC_CAMNOC_AXI_RT_CLK>,
+		 <&camcc CAM_CC_CPAS_AHB_CLK>,
+		 <&camcc CAM_CC_CPAS_FAST_AHB_CLK>,
+		 <&camcc CAM_CC_CPAS_IFE_0_CLK>,
+		 <&camcc CAM_CC_CPAS_IFE_LITE_CLK>,
+		 <&camcc CAM_CC_CSID_CLK>,
+		 <&camcc CAM_CC_CSID_CSIPHY_RX_CLK>,
+		 <&gcc GCC_CAMERA_HF_AXI_CLK>,
+		 <&camcc CAM_CC_IFE_0_CLK>,
+		 <&camcc CAM_CC_IFE_0_FAST_AHB_CLK>,
+		 <&camcc CAM_CC_IFE_LITE_CLK>,
+		 <&camcc CAM_CC_IFE_LITE_AHB_CLK>,
+		 <&camcc CAM_CC_IFE_LITE_CPHY_RX_CLK>,
+		 <&camcc CAM_CC_IFE_LITE_CSID_CLK>;
+	clock-names = "camnoc_rt_axi",
+		      "cpas_ahb",
+		      "cpas_fast_ahb",
+		      "cpas_vfe0",
+		      "cpas_vfe_lite",
+		      "csid",
+		      "csid_csiphy_rx",
+		      "gcc_axi_hf",
+		      "vfe0",
+		      "vfe0_fast_ahb",
+		      "vfe_lite",
+		      "vfe_lite_ahb",
+		      "vfe_lite_cphy_rx",
+		      "vfe_lite_csid";
+
+	interconnects = <&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ACTIVE_ONLY
+			 &config_noc SLAVE_CAMERA_CFG QCOM_ICC_TAG_ACTIVE_ONLY>,
+			<&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+	interconnect-names = "ahb",
+			     "hf_mnoc";
+
+	iommus = <&apps_smmu 0x800 0x60>,
+		 <&apps_smmu 0x820 0x60>;
+
+	power-domains = <&camcc CAM_CC_IFE_0_GDSC>,
+			<&camcc CAM_CC_TITAN_TOP_GDSC>;
+	power-domain-names = "ife0",
+			     "top";
+
+	status = "disabled";
+
+	ports {
+		camss_csiphy4_in_port: port@1 {
+			reg = <1>;
+		};
+	};
+};
+
 &camcc {
 	compatible = "qcom,x1p42100-camcc";
 };

-- 
2.34.1

