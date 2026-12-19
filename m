Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655121;
	b=vYbFEqX5ZMoVBcxy+q37suo1+P+E6PbfGlrbm/1lF1hxrGD7Q2HOyioFNf2WB6ruoLvb
	 vkLT4wFIbODBmWNrLneNu3AN6+EM972jZ0aZmrF7TsZkwcsENmUOuueBESSGdFGrO7P3O
	 W1VgnoayG/JBX/qiMug3nsSGWAZhiz/Uajfj7fpHeYzWCh1Efih0P/gQlMTnNObiQgwMQ
	 Xv471FQRmw+UQpuH673gRPY12/WQyA/wWbtor6y1l2Njwu7ORRaGrjB86gQ8T3Tvk7ow6
	 J2HKQ/IOfSm1APJ2FZAMCGYQeav0KraEtbcPtb+JXus2jS3GM4mwBgLMfddsaHrCneA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655121;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3QkkUZ6lFDxdTvDw39foG7YrKoJPoSDefojc7WEG9ls=;
	b=JZ/vZ4EMtMqOSzm5aUjPIg8YAW2HfoCYgIRg8Dkrt0UDMu56377uRuXRN7Ud9JZoG2RZ
	 g/tzb5xFvwK6yvLT4Dt12GwlMDTneZnueNu+IPtgmloTy6BHSTrDKO3MA+1awBNdRWEe+
	 lPdQOUtOEhoP1JgFBvsVvoWKH3ecUa8LeSZaejs83d/w7hdQcaCIiKXPCGldeNXDSlbLX
	 uQ3jyfkgNM82zjKBuaH1teY10VuOsRyECOCpPbrzWDpkmKoJ7tSRppw8Q/nIH7Xsi60MD
	 cxYow/X3P0TseISoe0vKkPLKiWy/c0now1f2D36ay2Z1XZAbjHXkdHunO7B8X95zEmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SRhQOkh6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y1SomHgs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F044D606A32D
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:38:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F044D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SRhQOkh6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y1SomHgs
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ4BqHZ2388129
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:38:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3QkkUZ6lFDxdTvDw39foG7YrKoJPoSDefojc7WEG9ls=; b=SRhQOkh6cpZzw5Wx
	Jhz1PnkQoQS+AftI1sHTVSpwVzhrk6BU3rwfpcGKgJ6esmjRXYU+j590jua4NBHC
	AflFFTU8XzWMRd/0ZMtXhgF0aDJcyJxyUsIQNPwitJeUciSyXMS/y4WlmPtW23KH
	4WEv44LRR+ev38r/DtDm/2Vk6NI3ZTNtyAWaPCkFD0ZMHnymq6jzHz13XyfqsHME
	XLZKnaP5RtPyyxn9gPIlS9fv2MQuKjKXhB9CxBOoFBttlphIboOwBKWVpt4baTTw
	7Nk7GoEtpBMnD+KGcBomPq6auiskKErASXy7fz7MHuoCkE4208BJ4bwPMPd0Ki1A
	prUYwg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnjpf81e7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:38:40 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38a9d455ee4so368135eec.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 20:38:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797655120; x=1798259920; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3QkkUZ6lFDxdTvDw39foG7YrKoJPoSDefojc7WEG9ls=;
        b=Y1SomHgsDrGxaM2f7ycmAQeNLvA66QjPJjH1Oqst+Tae73nJjhyBRHxO1+dyaVzmDT
         avK9nht0Jyx4ysM0NJP7ibowATZS40Wnt3AkjSmRP+ylbxXPqGhZqwrm5SvAbL3ru/7+
         uwn5dBhP8iUuId4kkL5hZJBtw8Km9n4+BJnRQNbOR7UpP/69wZgmPS83Fv5E6J5aWMYe
         8eh2u9t5ENPesOBStwqWpQ4+rrze+XXsly1sjqy7P3bMVA1Qh4f/w0vbofICXfQb/XMS
         XyLphPu0D5Q6mEr6RiGZrKFjsftfgWvjCHVpAOVUgnmjI7HTWM6vE1mRoYbxTbUo5rXQ
         mH2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655120; x=1798259920;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3QkkUZ6lFDxdTvDw39foG7YrKoJPoSDefojc7WEG9ls=;
        b=QPRJT9UvWf4R8oPhdRLiLwUpAUJXYGxRQfVU97PreEwcIkqN6/bPEFs/XKF3zY1mEW
         KHiWRbuRoxYm344cw+c7H4IRu7Anazx8UYJLlo85JIt890j8mZG5pQr/sEHksnMNSpUy
         DENEj7I93KB+AiBhAavLvwFvoN74N8JUcfzMfAKBlChtsPzG3rdm5qi2DpxOfpaBixO3
         pNHLg5otcnsxFNYNxcI15+gKFceDn4VmxQT1QtAToH+oDrYMgoHiKtdRhe1gMJirdOcD
         jNMUUhUBj6kuRw/P+3lsIpzjTBwTq8UTEG6eaIrK7C+z8M6hm5bQy0tB4nXMNOXOsUp7
         AK1w==
X-Forwarded-Encrypted: i=1; AL+hErFtALer0gTJOtL6ou2LGO8tvpKzhPXbr3LQLmh6mnWIWyXVXEUh6MmcYyYl4E7aoLXiygpCZl3rguXk@vger.kernel.org
X-Gm-Message-State: AB4q+uGmOg9lj2GDPPDAdV/Vjyf7P2/auFrC6zgyKnL8X/yhrl9UL450
	udfeeUr/CmlnOSRAXyAliouotmQycEC8hBuwD8kLdqplkbr1VHl5ssqfbaYPRFGAVTQkceXoZQz
	AOCEFFT9+VAAPu3KVW/YqaFGSockSIvgc95z2pWnh2oAKynfrAcMel56RRHgzfwcc
X-Gm-Gg: AZFdTZcqgGrTtjmYNYhnk25Fg62g/oD5cU04iYYFO9Axv3q5k+g6lMFtE98qEYeAsU2
	W6FN2qli0UUZSsK3ymD1YVMy+9+4ScAg1W3SLcfMu3JqgBzTVMPGmhDSB4Wg8N9ci3A4IUX+0vS
	rR5/0mMHFEFQCa1Gn+PDwJSfVwizFFe2D7P2druv3rAqJsrYn7ezh/sp0q2XodfdpXi8P9BbVBu
	A61Mt/OewF5BMRBnBeiPftzlUMqtVNknR9SxKy5Ldaq9ZCUVE7c0GnVW2D7iQgTTMZqXa0XJns3
	G3T7I7Lt7aBZ7/rUtqWxzbvL+g5qgrph8giKprabwCFCA3C0qOpmijcpcpWk2eF75ehs/+hucRF
	ZxtHuQKANyc9msxXGfxrOeFsIIZpVSkZ7hiYmokP4hJZNahvMuv6zSAX03pDrWW4V4/8C4xi4mM
	r38IQZaq9k+yzaGBU0Ekh3sTIw/fUpHJr46xxg6JgFfsmd86ybbxHNZE6pw0RpWNJFt6zodlC/d
	tZu9LE/mEunRNb8
X-Received: by 2002:a05:7300:f692:b0:389:d22b:8c52 with SMTP id 5a478bee46e88-38a9a042643mr1143690eec.13.1797655119404;
        Fri, 18 Dec 2026 20:38:39 -0800 (PST)
X-Received: by 2002:a05:7300:f692:b0:389:d22b:8c52 with SMTP id 5a478bee46e88-38a9a042643mr1143647eec.13.1797655118781;
        Fri, 18 Dec 2026 20:38:38 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm2093311eec.20.2026.12.18.20.38.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:38:38 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 10:08:12 +0530
Subject: [PATCH v10 02/12] arm64: dts: qcom: ipq5210: Introduce RDP504
 common DT file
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
Message-Id: <20261219-08-dts-v10-2-bb55f6058f9b@oss.qualcomm.com>
References: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
In-Reply-To: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-ORIG-GUID: 0EwfBEmQNPqwWDcIzwW_UtIProrYsk1d
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfXz3e/WQXSP/re
 YUJkQByog1WObfIp382nIJ8VO3x2mCQMmwh3Jgr8M+UKTzuInnZE8eVn7/Y1BLuAr8ImW+hhS+n
 BqLHpMPu2otInrxF3MdCGwBDY3fcFKY=
X-Proofpoint-GUID: 0EwfBEmQNPqwWDcIzwW_UtIProrYsk1d
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX4xe/uHCoD5M2
 yHTW5PneqRZQZ+f7KzOZNfufoZpDVfWbrg45JcoCKWCKHrO12ggwIuPkyD/dMNJoZtvA4Z6LNh+
 NJf+Cp0Znt6YV3wTOdoJ0lXyMX2iL/ZSVwRCx1HHwHK0PD9+piPZXkmbRuquVRaCKMv/5m2+/YG
 C8HskjUJhSsHsOIpsza7tyd4wQJ65eSIcOXyJ8Rd6uPAwNbho2a6aCAMzUMmfFZvthZ0NEKw5Ct
 szo2jrbOKre1WdOAmeVybfWRj8OR0XcEm+vkzTr8+jRLyST42jLshntNCd6SuqjTgIcyiIJoxZU
 uWzEyGyJY2VEVg4lPOg9dSLBGVDTWL6ZnMVRk9lcnJv0WxIipKTEw7PxLcEqDC5QLP1euk+d42t
 PcjaZxcq4fTzKUd27LwvEML9kKQq1hRxOXxbHueHSRrXWIadMjqsDztEnz3GiTualrDszYaVsxZ
 a7eiPCxdtgQBeBWqS6Q==
X-Authority-Analysis: v=2.4 cv=J/o/fwnS c=1 sm=1 tr=0 ts=6b260a50 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=sBhH8NEu279NYU_71NoA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190018

RDP504 has USB, PCIe and SPI NAND devices populated. EMMC and NAND
share the GPIOs. The board has to be reworked to change from EMMC
to NAND variant. Rename ipq5210-rdp504.dts as ipq5210-rdp504-common.dtsi
and include it in variant specific DTS file.

Describe the fixed USB regulators, PCIe reset GPIOs, QPIC SPI NAND flash
and required pinctrl states. Enable QPIC BAM, USB and PCIe for the board.

Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 .../arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi | 231 +++++++++++++++++++++
 arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts        |  86 +-------
 2 files changed, 235 insertions(+), 82 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi b/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
new file mode 100644
index 000000000000..d8b6a8e412d7
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
@@ -0,0 +1,231 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+
+#include <dt-bindings/gpio/gpio.h>
+#include "ipq5210.dtsi"
+
+/ {
+	aliases {
+		serial0 = &uart1;
+	};
+
+	chosen {
+		stdout-path = "serial0";
+	};
+
+	vreg_misc_0p925: regulator-usb-0p925 {
+		compatible = "regulator-fixed";
+
+		regulator-name = "vdd_core_usb";
+		regulator-min-microvolt = <925000>;
+		regulator-max-microvolt = <925000>;
+
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
+	vreg_misc_1p8: regulator-usb-1p8 {
+		compatible = "regulator-fixed";
+
+		regulator-name = "vdda_1p8_usb";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <1800000>;
+
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
+	vreg_misc_3p3: regulator-usb-3p3 {
+		compatible = "regulator-fixed";
+
+		regulator-name = "usb_hs_vdda_3p3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+
+		regulator-always-on;
+		regulator-boot-on;
+	};
+};
+
+&pcie0 {
+	pinctrl-0 = <&pcie0_default_state>;
+	pinctrl-names = "default";
+
+	status = "okay";
+};
+
+&pcie0_phy {
+	status = "okay";
+};
+
+&pcie0_port0 {
+	reset-gpios = <&tlmm 32 GPIO_ACTIVE_LOW>;
+};
+
+&pcie1 {
+	pinctrl-0 = <&pcie1_default_state>;
+	pinctrl-names = "default";
+
+	status = "okay";
+};
+
+&pcie1_phy {
+	status = "okay";
+};
+
+&pcie1_port0 {
+	reset-gpios = <&tlmm 29 GPIO_ACTIVE_LOW>;
+};
+
+&qpic_nand {
+	pinctrl-0 = <&qpic_snand_default_state>;
+	pinctrl-names = "default";
+
+	flash@0 {
+		compatible = "spi-nand";
+		reg = <0>;
+		#address-cells = <1>;
+		#size-cells = <1>;
+		nand-ecc-engine = <&qpic_nand>;
+		nand-ecc-strength = <4>;
+		nand-ecc-step-size = <512>;
+	};
+};
+
+&qusb_phy_0 {
+	vdd-supply = <&vreg_misc_0p925>;
+	vdda-pll-supply = <&vreg_misc_1p8>;
+	vdda-phy-dpdm-supply = <&vreg_misc_3p3>;
+
+	status = "okay";
+};
+
+/*
+ * The bootstrap pins for the board select the XO clock frequency that
+ * supports 48 MHz, 96 MHz or 192 MHz. This setting automatically
+ * enables the right dividers, to ensure the reference clock output
+ * from WiFi to the CMN PLL is 48 MHz.
+ */
+&ref_48mhz_clk {
+	clock-div = <1>;
+	clock-mult = <1>;
+};
+
+&sdhc {
+	max-frequency = <192000000>;
+	bus-width = <4>;
+	mmc-ddr-1_8v;
+	mmc-hs200-1_8v;
+	pinctrl-0 = <&sdhc_default_state>;
+	pinctrl-names = "default";
+};
+
+&sleep_clk {
+	clock-frequency = <32000>;
+};
+
+&ssphy_0 {
+	vdda-pll-supply = <&vreg_misc_1p8>;
+	vdda-phy-supply = <&vreg_misc_0p925>;
+
+	status = "okay";
+};
+
+&tlmm {
+	pcie1_default_state: pcie1-default-state {
+		pins = "gpio29";
+		function = "gpio";
+		drive-strength = <6>;
+		bias-pull-down;
+	};
+
+	pcie0_default_state: pcie0-default-state {
+		pins = "gpio32";
+		function = "gpio";
+		drive-strength = <6>;
+		bias-pull-down;
+	};
+
+	qpic_snand_default_state: qpic-snand-default-state {
+		data-pins {
+			pins = "gpio0", "gpio1", "gpio2", "gpio3";
+			function = "qspi_data";
+			drive-strength = <8>;
+			bias-disable;
+		};
+
+		cs-pins {
+			pins = "gpio4";
+			function = "qspi_cs_n";
+			drive-strength = <8>;
+			bias-disable;
+		};
+
+		clock-pins {
+			pins = "gpio5";
+			function = "qspi_clk";
+			drive-strength = <8>;
+			bias-disable;
+		};
+	};
+
+	qup_uart1_default_state: qup-uart1-default-state {
+		pins = "gpio38", "gpio39";
+		function = "qup_se1";
+		drive-strength = <6>;
+		bias-pull-down;
+	};
+
+	sdhc_default_state: sdhc-default-state {
+		data-pins {
+			pins = "gpio0", "gpio1", "gpio2", "gpio3";
+			function = "sdc_data";
+			drive-strength = <8>;
+			bias-pull-up;
+		};
+
+		cmd-pins {
+			pins = "gpio4";
+			function = "sdc_cmd";
+			drive-strength = <8>;
+			bias-pull-up;
+		};
+
+		clk-pins {
+			pins = "gpio5";
+			function = "sdc_clk";
+			drive-strength = <8>;
+			bias-disable;
+		};
+	};
+};
+
+&uart1 {
+	pinctrl-0 = <&qup_uart1_default_state>;
+	pinctrl-names = "default";
+
+	status = "okay";
+};
+
+&usb3 {
+	dr_mode = "host";
+
+	status = "okay";
+};
+
+/*
+ * The frequency of xo_board is fixed to 24 MHz, which is routed
+ * from WiFi output clock 48 MHz divided by 2.
+ */
+&xo_board {
+	clock-div = <2>;
+	clock-mult = <1>;
+};
+
+&xo_clk {
+	clock-frequency = <48000000>;
+};
diff --git a/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts b/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts
index 519307c6b61e..7e5d46776219 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts
+++ b/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts
@@ -5,95 +5,17 @@
 
 /dts-v1/;
 
-#include "ipq5210.dtsi"
+#include "ipq5210-rdp504-common.dtsi"
 
 / {
-	model = "Qualcomm Technologies, Inc. IPQ5210 RDP504";
+	model = "Qualcomm Technologies, Inc. IPQ5210 RDP504 (eMMC)";
 	compatible = "qcom,ipq5210-rdp504", "qcom,ipq5210";
-
-	aliases {
-		serial0 = &uart1;
-	};
-
-	chosen {
-		stdout-path = "serial0";
-	};
 };
 
-/*
- * The bootstrap pins for the board select the XO clock frequency that
- * supports 48 MHz, 96 MHz or 192 MHz. This setting automatically
- * enables the right dividers, to ensure the reference clock output
- * from WiFi to the CMN PLL is 48 MHz.
- */
-&ref_48mhz_clk {
-	clock-div = <1>;
-	clock-mult = <1>;
+&qpic_bam {
+	status = "disabled";
 };
 
 &sdhc {
-	max-frequency = <192000000>;
-	bus-width = <4>;
-	mmc-ddr-1_8v;
-	mmc-hs200-1_8v;
-	pinctrl-0 = <&sdhc_default_state>;
-	pinctrl-names = "default";
-
 	status = "okay";
 };
-
-&sleep_clk {
-	clock-frequency = <32000>;
-};
-
-&tlmm {
-	qup_uart1_default_state: qup-uart1-default-state {
-		pins = "gpio38", "gpio39";
-		function = "qup_se1";
-		drive-strength = <6>;
-		bias-pull-down;
-	};
-
-	sdhc_default_state: sdhc-default-state {
-		clk-pins {
-			pins = "gpio5";
-			function = "sdc_clk";
-			drive-strength = <8>;
-			bias-disable;
-		};
-
-		cmd-pins {
-			pins = "gpio4";
-			function = "sdc_cmd";
-			drive-strength = <8>;
-			bias-pull-up;
-		};
-
-		data-pins {
-			pins = "gpio0", "gpio1", "gpio2", "gpio3";
-			function = "sdc_data";
-			drive-strength = <8>;
-			bias-pull-up;
-		};
-	};
-};
-
-&uart1 {
-	pinctrl-0 = <&qup_uart1_default_state>;
-	pinctrl-names = "default";
-
-	status = "okay";
-};
-
-/*
- * The frequency of xo_board is fixed to 24 MHz, which is routed
- * from WiFi output clock 48 MHz divided by 2.
- */
-&xo_board {
-	clock-div = <2>;
-	clock-mult = <1>;
-};
-
-&xo_clk {
-	clock-frequency = <48000000>;
-};

-- 
2.34.1

