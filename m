Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336570;
	b=ep7reNgIBc8kwkPbqfUwW6GFVWLMSGvkE7VZo7bncI4rzlSxRf6SXlmCZ5Kk6JrdMKBE
	 4ajecwZkqPrSKjOzlT1W4bZKIRtL8sd/0uEeR6Q+ah8ti7c/2gmeZ+0cKJNViNPBJ2FzS
	 Ve9uDItcvgqwdoZfa0VmyX6KTi3GPs3f57z2HMUHxyw+1dlMfrPjW+rp0zHNl1CedSTwh
	 hMjYyFbQ5nA17/z4fqc0PEFTNXDf79d9tDGT7T5Gc/Mn49CJngbMRzoUiqHqJGGvIHnJa
	 KKRAk3+XGGU4iiDI/1VJVbPHzagOtVuQwOeGe5Nx1iiXabAkKGHn8Lg3zyiaCH5J3DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336570;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TZpOtENkcEwmBZKAzM277HrOXMhGHKfJcCMwXH+WhO0=;
	b=U+YEFOIt0Odr3T+Cwbu9pzbb+WGfkzIcZqs/Ttq/MtD5SsyiIuDIjuZgA77kM/l2ByXK
	 /OUVXElBnGg/F9TwJ5OyZuEtR2kMnyqKjHvcecYXOkMuVxqmvom1EMEYlaePUhFneuNDd
	 g2g7ThQnwjha/IMThUHr2QynPnszBojGgztF3ByHnxswm/3is5/MxdXpKSghKmdv3RiVk
	 0XxC0ZvHwKKJlbtY7MAdmDrW0Kc/JgC1QUY8MiyjX3OsAATv3ma6VHUBsVICOBron1/uy
	 e6nm8AB7TaS29D7A1bxEMMKW95moyenZEN73NdxNEjjC3bhXvBC3xeKXRJkghy8novQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nKGU5QNE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j70GF8Cv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25AB3606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:09:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25AB3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nKGU5QNE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j70GF8Cv
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9Hmkx726367
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:09:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TZpOtENkcEwmBZKAzM277HrOXMhGHKfJcCMwXH+WhO0=; b=nKGU5QNE5gzJHY3P
	UmKLACTIB5FFsYqjDzwPFM/E23ByY/xo9qzJyGcuf8BUBQhXQtan1tcF6x2zvttf
	YX77Na7yYELYANTiYNlpy5WykbMk5XC71CYa2u9G8a9cBDbnCyZCS98ADxsgc9UN
	5RhuVgYZUFrnUDPOTpF2VaHLxJ/jlpIf/uWgJcm5wY9vQhUf02BFi0UO6IqZeD/m
	XFsuvJCFiQpv5eX9rkPlLGoG/1nWRuolqAJBrlqp3HlNL03p0ZudIR6BEULneI6Y
	zegQfrIRq1H1jNN3JQLYVHHOH2zop1FvUWbw/81tw23OrUddTD14efiWhIMPRKTw
	AOdeTg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhtnyw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:09:28 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so587110a91.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 04:09:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797336567; x=1797941367; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TZpOtENkcEwmBZKAzM277HrOXMhGHKfJcCMwXH+WhO0=;
        b=j70GF8CvDP8KqmoVT9i2LG0V5avJf9v+wh0kSZoOhHAq+Qb4H0pnCflPCiG5F8CUkr
         6oMl4fJVXAz1028MXw92R/iFGVIfdl7Sb6t53V0du2s9TNrcpX5cQhmwWU4+boHoA34q
         JhYOluJ8LRYb1sX5xMv9qArm2FQE0cFJkX2eFoFapWKUwZRKNdaV0K2s0J11OPVoxtud
         0hfdiMJ6Nu1+ku6mB1DIpnx/R1+PERNXqJy7uNpo5NRzqg1tG59h3tdDJwY1yz8Emt45
         qO1cgni0HlY8lSb36uk3GHX7QEyRP26v4YbD6PMJyEnMXn30UsIx+KubnCNmGO1D5/bD
         qEVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336567; x=1797941367;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TZpOtENkcEwmBZKAzM277HrOXMhGHKfJcCMwXH+WhO0=;
        b=c47Tw8bZ7i+uyDtRqRQWcrtkPFGx1Akx5A52bEWGtYxUhGze3aUGVUJ1GPHuW3m2Yr
         v/SuzXKxrLuwGx0gR3PnltxbMiqN6RbnVRnB3QixlApEUUAtU8rNJjfdVSGAQQDt4XEx
         cdHpOs9dacAV5w+yLyiGn+l00EiDsMmqCngRYhHPSo++HFVIhO+fTyAXOm9+UqYNHR/b
         EKEaaJUt35PDvlTGM1Hn7alRAIJZWcykhMGdc9XqKYFVJU/IUgFelBsSMPG2vLFmrENa
         smxs0nvFizTi8mzFiCHOO8aYrwT08hz6ia4gmQ5wbrQya3gjxOpHTJbD7NZIwGSrDhBj
         Q7Eg==
X-Forwarded-Encrypted: i=1; AL+hErH9ytwDyZtgIs+y7+gPriWm623yo7iauz+3DK4NMH71N0vri7Cv9fl0/WuiA7hMF2KzTe9tNq7NOk7J@vger.kernel.org
X-Gm-Message-State: AB4q+uETZ0iK9xYm5jd45FjNlff2WvB7V/XLhVQy4KeLKP1PsoFj5Waf
	7QUP7CoXTKSFOlXb4KL92RGR/wghZ9McpWxpMtEfXfHugBsY2jNpDhmjyqntfCTCpoZMrsD2fT7
	aVUOIojEG/v+/LcPtEEohcQI9YpPAcFNh6dg5iUXFSmk4JcLokm+ggjHw4PQyPNFZ
X-Gm-Gg: AZFdTZfYjtdxecxowoG89ofI5LG9RkRGjc+dbOkZQRRzlq7lXQY9zpM6Q2nRMR+9X7o
	29jpEqitT0GHb61U1ZVoqVohLPY7PtSfngUYYlR1sORWOazGnS7lNG5jgfSfDIaqAvPcduAeZ4i
	jHgYNPxtAM8wP32cP+QsvKrF6L9yJTtchj1+MCnH+87WDoZwg5pNHFIZXrkFRplG5F2a/PIVERG
	W8EQ4w6boiP9IxObdKoPnw0DJt6YsYpmV9k7/JxsWLX195gmvA96/1OmWg7fy32KHVKjEQSho3R
	BtB7kH1tZFevnozlbvd35KKNTCVi7GOxIWXwAGSXNOuiDbbMsL15MEHlz4H1otKSFZQGo1/MDS7
	Pxcyq7XO4KBpiL0OFAgpuDxyhrmZOHonWi1psMnMr3MjifUewYzcCIrV0js2didEvls4CUql6f4
	mFoiw=
X-Received: by 2002:a17:90b:448f:b0:3b8:adcd:7c57 with SMTP id 98e67ed59e1d1-3b931331377mr1790612a91.2.1797336567029;
        Tue, 15 Dec 2026 04:09:27 -0800 (PST)
X-Received: by 2002:a17:90b:448f:b0:3b8:adcd:7c57 with SMTP id 98e67ed59e1d1-3b931331377mr1790582a91.2.1797336566489;
        Tue, 15 Dec 2026 04:09:26 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4acesm3716665a91.7.2026.12.15.04.09.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:09:26 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:38:52 +0530
Subject: [PATCH 5/9] arm64: dts: qcom: maili: Add support for cambistmclkcc
 and camcc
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
Message-Id: <20261215-hawi-maili-camss-dts-v1-5-7ab989575adb@oss.qualcomm.com>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797336537; l=2702;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=7zBV99IH/PDZOwOwFhZSkk21T7J0NR+wjFHDX8ODPMg=;
 b=PAtBIQz7N7EEroR4KcV6r+FDrkyh5s4aXesQoh9tJv71dcpCPzmCQdQSBrfTv6rHI9q8w4h/0
 5adGBvUyGyYD5mC7IkGTRZ5bDMlhZVx76tQ3M8d4IpVVadPXbDa4mhE
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX0ZXKjS5cMwsz
 3ZD44yg4tS4CBK1KYVhQvimxDwwEoZBoGJH/3u9FzSzR4wNaaeAm6a6D0rpqmLBsN1QJiNjzf3l
 X7UH49AWkzsB9XKG9tLNms5Z9Ev0KnQjxzDlzWKcJ0Ts9B93COXNZyrPPQ8ICOQDJqwlOzTjXYm
 sBLgMZCdfUIMcCZ8jlP5B0vKsdYHMbPjD3fgQgSGXoOamAiDWfKhi3m0Vi+GJjwdkpCk+f/pw1L
 ejcvcBTyZaAobnhvSDhWxVfGAgqeFMkRcOOXBVodek2qJy8j/IWvOscUJrY239Oi/JfPM4gfUUp
 iBDYARWBt80w1rwAUuH9vn6pY2HrfGc9QM2yJwWWBvohw3IKp0/8CxKzOtAZ6/Re3R41q/om48N
 PVYesQNIqYkczgDuHm1hn828tlVbl3wK4A2gOY/HjIEfM1cbc/ahBdsTkKTfUoIxryUWw8fungc
 yyfLfrW0EznmDOwkq5g==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b212df8 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=jTegW29I4pkgtfKLuLsA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: H0lO-9OedP4ARgDdTnhPG1baXRLxRlpL
X-Proofpoint-GUID: H0lO-9OedP4ARgDdTnhPG1baXRLxRlpL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX1uemuKE+9kly
 8+VlSuIojjmoXtWp0mnbT+rAH3PnhHYIVFr+8RDAR/UlVZZ7bZLEe5KeAypXivsEjws1Gsmfmn6
 KFh7/vArjWUcBI8xaDYkJaNJfK2ltM8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150048

From: Taniya Das <taniya.das@oss.qualcomm.com>

Add the device nodes for the cambistmclkcc and camcc on Qualcomm
Maili SoC.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/maili.dtsi | 43 +++++++++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/maili.dtsi b/arch/arm64/boot/dts/qcom/maili.dtsi
index 081cf052c77aca0496c3840f1b6fe4e45be20d06..242e6336496f8bfebfb4c90ed349e34a9a9fae8e 100644
--- a/arch/arm64/boot/dts/qcom/maili.dtsi
+++ b/arch/arm64/boot/dts/qcom/maili.dtsi
@@ -3,9 +3,11 @@
  * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
 
+#include <dt-bindings/clock/qcom,hawi-camcc.h>
 #include <dt-bindings/clock/qcom,hawi-gcc.h>
 #include <dt-bindings/clock/qcom,hawi-gpucc.h>
 #include <dt-bindings/clock/qcom,hawi-tcsrcc.h>
+#include <dt-bindings/clock/qcom,kaanapali-cambistmclkcc.h>
 #include <dt-bindings/clock/qcom,kaanapali-gxclkctl.h>
 #include <dt-bindings/clock/qcom,maili-videocc.h>
 #include <dt-bindings/clock/qcom,rpmh.h>
@@ -2047,6 +2049,25 @@ pcie_anoc: interconnect@16c0000 {
 			qcom,bcm-voters = <&apps_bcm_voter>;
 		};
 
+		cambistmclkcc: clock-controller@1760000 {
+			compatible = "qcom,maili-cambistmclkcc",
+				     "qcom,kaanapali-cambistmclkcc";
+			reg = <0x0 0x01760000 0x0 0x6000>;
+
+			clocks = <&gcc GCC_CAM_BIST_MCLK_AHB_CLK>,
+				 <&bi_tcxo_div2>,
+				 <&bi_tcxo_ao_div2>,
+				 <&sleep_clk>;
+
+			power-domains = <&rpmhpd RPMHPD_MMCX>,
+					<&rpmhpd RPMHPD_MX>;
+			required-opps = <&rpmhpd_opp_low_svs>,
+					<&rpmhpd_opp_low_svs>;
+
+			#clock-cells = <1>;
+			#reset-cells = <1>;
+		};
+
 		mmss_noc: interconnect@1780000 {
 			compatible = "qcom,maili-mmss-noc";
 			reg = <0x0 0x01780000 0x0 0x5f800>;
@@ -4017,6 +4038,28 @@ lpass_ag_noc: interconnect@8f40000 {
 			qcom,bcm-voters = <&apps_bcm_voter>;
 		};
 
+		camcc: clock-controller@956d000 {
+			compatible = "qcom,maili-camcc";
+			reg = <0x0 0x0956d000 0x0 0x80000>;
+
+			clocks = <&gcc GCC_CAMERA_AHB_CLK>,
+				 <&bi_tcxo_div2>,
+				 <&bi_tcxo_ao_div2>,
+				 <&sleep_clk>;
+
+			power-domains = <&rpmhpd RPMHPD_MMCX>,
+					<&rpmhpd RPMHPD_MXC>;
+			required-opps = <&rpmhpd_opp_low_svs>,
+					<&rpmhpd_opp_low_svs>;
+
+			interconnects = <&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+					 &mmss_noc SLAVE_MNOC_HF_MEM_NOC QCOM_ICC_TAG_ALWAYS>;
+
+			#clock-cells = <1>;
+			#reset-cells = <1>;
+			#power-domain-cells = <1>;
+		};
+
 		usb: usb@a600000 {
 			compatible = "qcom,maili-dwc3", "qcom,snps-dwc3";
 			reg = <0x0 0x0a600000 0x0 0xfc100>;

-- 
2.34.1

