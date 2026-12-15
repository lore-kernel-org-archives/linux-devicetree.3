Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315850;
	b=jDOXnErwqdJOMdNg5BZT+/ZaC/lUajq/HVOHhTwkuUtLNutoNdmUVPhA3yH45+lhjmxY
	 cThNwFI3TGO9fztOGdJPUpqJ3VTuEfOvyF7IWBF9LZIhBriImdQ4aAmhoiYDs4FEwA5Y/
	 nKsr5dy+v5z7Dxp6UGcr8F5HGpz5Z1FWsP5VTsUAbze93Uk3RlxCsiz+V9OEhFJsQwSEi
	 GUovJz1JZt2gN7oUPHnLYuL1P7QbiY+ko4GEaIwmoxfj6tIl4NgaPt5rA7Hr65mAnCgyP
	 t0vFhPiEZhzjLMnto38MU6qBHLMLk7EEhXUxNhkx75EKFGRzDATIs06L4OxiLQp1m+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315850;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZrK5PC0cQAOTMsmsjN60VGdcefYcf0h1WkEbHOsnkLk=;
	b=SzxRXJp6TFPzUk6SKgytjNy1tyd5bTtmwwijV1I9pNvGO926KhP1Kw2ODAeq1Q74RSzK
	 TtvGfm5ssrNTlsWsqXgbYCCOJaK2mq76G0pIVkfUXrlcqvipRxp9RKorK7PaACKXCbkDl
	 P/pq0+BbPn/Lw91wHkPIXEqFCcRN4SVjLm2U+AXHFd1/f7uJKhnQakkptQqKjCTPZnLsN
	 84NjH2INkxRM7tXZPR4BTHNcBKDfXakJ8Z55wE//O00cAjq9wfUD92jtA5OCIp82sPfLw
	 Bc5d+XCMDJ8OAW3WnnNOYHoXFxxIG6BKoTWACYKhin4+cw0Jk0yGQyLINTY8bP51+Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fEKR3CpN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cxBo1Kex;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71421606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 06:24:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71421606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fEKR3CpN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cxBo1Kex
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GDwg3333482
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 06:24:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZrK5PC0cQAOTMsmsjN60VGdcefYcf0h1WkEbHOsnkLk=; b=fEKR3CpNQSEEP3vU
	szz4UX6kLyQ8l/MVcYUzt747FCRxb147p7/iRhobjlsYX7811wSQgATJqHJthkfg
	82qWEDVDDYcKl2ggrtbUpy8zfBN3g48lg0PsDEg8nRsdJklmNTtEVfPVqJTNZCcQ
	43ogfS4PFi2jeqCDnY3WJfb1QjQBhUBCJN0Qc+kMesBLuaQ2gJVhRMY0PoL1Pvyd
	6n29L3f/6Nh4w1YS4Tc5ug48/kGlM06VaWOfEGY7SFnheV5gN0MLmtnuy1YRpgA3
	3YKn5Vym1ep1j5cnmD9WgDC16xzkbPUZ48VqQGQItunTzIpFZp6sdsqEuABp69Q/
	Mo/RWw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9fc5un-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 06:24:08 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f4dfa4b9d6so4288775ad.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 22:24:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797315848; x=1797920648; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZrK5PC0cQAOTMsmsjN60VGdcefYcf0h1WkEbHOsnkLk=;
        b=cxBo1KexrkblRHlovHQZyma/4EjT8WHhGDo0DfbQMLvNZHRuOF3KA/m/NP9jLN2iP/
         67ecuXzX2S7ygyYgrcwUCE49IjquKQhXR1dEV5P9uyoxWEDS4EAm4DMHkFmsGVpdh2Wn
         Mb7sGzg1phUYIPq+4bFOQX9kvWVsn/urelTjEzIZhZzC2+MYaY5mlsTmmOZ2hcVZ+kua
         BQVyhHOKaXWc7L64ED+Brwo9IWWQIgln5IecFZ+c9ggFSLL+vQBN1U6LmUxn6cioayFd
         VYs3frzO5BPTsZSPC3HTMF+eaYNdn7clLFdeHZNfO4jq0Xkkkn4sMbg/RfGN3vM/a589
         h8Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315848; x=1797920648;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZrK5PC0cQAOTMsmsjN60VGdcefYcf0h1WkEbHOsnkLk=;
        b=t7mHQyJPk7Ns0XgtSJ6uxMTDw2faSDR0qypkHcIkhI0IP/mBflwxE3llbCXf4rWHce
         sgSt5zLUL5YIhhIkn36O7cIVieVMjpcPXRNEe5Zk8/dBSoOPvv7MfL1k79kdcb0dC98B
         34gA8zhFI571rd1gL35J49/9EALgoBesnzOJX0dYccfodVU4lr2N7z/JAZMuMAmkFg3J
         Q4DJ7jSP6BXM7UjHrxSdIGT56bmh5nyHFr/yMm3nKL3JiXSp/SP+gY5LTgHXIvRUVvO3
         MIjOH0IsqtguE6u5FjPTKHR1dJ3JG77w41pSsOk8qpOsL2nHTNCRa2NYusTgBGua403/
         RYnQ==
X-Forwarded-Encrypted: i=1; AL+hErHJqAjGvANrmNe5ZhH9a0T9+e+QXB0P/CB5WxlNYVC41rgHo5K56VqMpu4HR/2yL1v74XZzrt3yM/7I@vger.kernel.org
X-Gm-Message-State: AB4q+uEedXN1mYkH/0sMzAVqd7pcYjQGIaHz/Lyitid7bcQ1yz4L4gxL
	gaOULC4aKkSLeCIH+ov6yS6+x1XNanCk91YVbgkQvDB09hBgPF2V3yXLXeluEd3n5I2ztd6mk8Q
	+sN7vu5DWUbqlo+WWQSRKds09NW1W0Vg8b+GinR0Zdlp12/bRZVNTFYhgFtrRY+u4
X-Gm-Gg: AZFdTZcshZf7AkgbAsU/4zDJaNPafMh3DVCXJwOgy6pE3HQf1jKh7ajclsYuhAJPCQK
	Otfenu4GiFDND/nMEJ+HGxxTNG4lJIKvOh+r0E/Q4fl4f8zNSrN0bA4HgV9ZdueZFVB8OT/SNWy
	Kg7nujVmMJWtyaZae451kF0qqzEXBttssLLhqdc+v1RVszT5LskGTJkAW+QnElruNoe/ynkQ4og
	rN1h+FIWenLBAPq0Fmh8cUqn/9GJ+MXM/9R0wczxkswzYyjrwEz/61p00fYeZ2FyD40YJqLK2uu
	cUBuwSwkXhE3eGaiTm3nzdwRKyWZWRwKzb+Ya8mgqKJcwJlR9DT5mVQdSRfUTpEyzwYImUp5fGo
	b5u6qemDpoaHphvxGDENHfuuGYarenbfs0JZ4pgyhWEx8DsO2v8i2T5qEb2dwcjBJiCSX2j0S8U
	o294w=
X-Received: by 2002:a17:903:46c8:b0:2f4:9a77:25c8 with SMTP id d9443c01a7336-2f5047affb6mr11367315ad.32.1797315847427;
        Mon, 14 Dec 2026 22:24:07 -0800 (PST)
X-Received: by 2002:a17:903:46c8:b0:2f4:9a77:25c8 with SMTP id d9443c01a7336-2f5047affb6mr11366995ad.32.1797315846879;
        Mon, 14 Dec 2026 22:24:06 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a29f49sm7765865ad.18.2026.12.14.22.24.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 22:24:06 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:53:38 +0530
Subject: [PATCH v5 2/3] arm64: dts: qcom: qcs615-ride: enable ethernet node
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
Message-Id: <20261215-qcs615_eth-v5-2-9866182bb24d@oss.qualcomm.com>
References: <20261215-qcs615_eth-v5-0-9866182bb24d@oss.qualcomm.com>
In-Reply-To: <20261215-qcs615_eth-v5-0-9866182bb24d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Yijie Yang <yijie.yang@oss.qualcomm.com>,
        Yijie Yang <quic_yijiyang@quicinc.com>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797315830; l=2086;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=J7cOI04TaLkJYmUHoB+CZoTTt+0XWnMcL3AOerMF7E4=;
 b=tyelbRG7l+NrE4v2hyo2U2RssCYSE9exnsvM2l7/eWHv+eoegZpM6sqP2NagnTcvxHqlXmmJI
 eOJJPE5uMcLDbxTSLx27HboUEG6xU/BYFZxVJ3Y328XaDoyvtszuTT4
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfXxK6sh+y9ucX5
 g4wNodXgXOYoqvSHktY09ggNpYxpgdNMa/Kqpib5rnqdYsaJx5ZFxEr0c81+36IfzcdM//4Rqa9
 ebxtfWxZ9T4pXROz1eaa2Gbbyxud/bQEHTsibJPRXBRDNrtJRNsIm1k7bqbU9Jl4lm3gmNenjp5
 EklBum5oAa1qvPv6SSBGsWSWJeHQMd0Y/hk1aUlnkpzRO5EklchCBYDY7uXJCUc+pMp2Infb2QE
 vhNwKL+I8QEkJx1IzwJzuTwXKLfD9xK4wvHwGfjtGsbJzpqtB+0Z30mBNEf4o/FcSAYHn7mTcLs
 2tVhGb+QanVD4AsI6U3qcfUz3N5OuMK2DcM4JA5LG0t27TAj1pmjZsJA21XaI08LZXaKeBWUeek
 ku7h473BfT+rO0GYsNOa5IvDlF+D0IRWvda+drGPWXjXO3yngTwTyrg0Fx5WE2pMkWGE0Xwq2k9
 FyEcKVFHHqoKrniOMag==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfX/IWiufk56Yx3
 bt4eEmHqSCotiXhGQNpy2BQnjFRfFNro6ut7fPM7m3YlGiXczOtXyuiCzdZeZN7ZUrkBJvdE2E2
 8vPBgFoDs7w4Duu8HiLHsVQTecxr3O4=
X-Proofpoint-ORIG-GUID: y8FEU-Qg_AoQCUf7k8KOODr_rHK6N96v
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b20dd08 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=pbGSgNb1Yt2m_JnWwEwA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: y8FEU-Qg_AoQCUf7k8KOODr_rHK6N96v
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150025

From: Yijie Yang <quic_yijiyang@quicinc.com>

Enable the Ethernet node on the QCS615 Ride board.
Configure the RGMII PHY and the board-specific interrupt, reset and PPS
pins.

Signed-off-by: Yijie Yang <quic_yijiyang@quicinc.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
Changes since v4:
 - Use level-low PHY interrupt rather than edge-falling.
 - Removed MTL config and pinctrl states already defined by talos.dtsi.
---
 arch/arm64/boot/dts/qcom/qcs615-ride.dts | 48 ++++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/qcs615-ride.dts b/arch/arm64/boot/dts/qcom/qcs615-ride.dts
index 142dafb04324..56a226906b6d 100644
--- a/arch/arm64/boot/dts/qcom/qcs615-ride.dts
+++ b/arch/arm64/boot/dts/qcom/qcs615-ride.dts
@@ -346,6 +346,33 @@ vreg_l17a: ldo17 {
 	};
 };
 
+&ethernet {
+	pinctrl-0 = <&ethernet_default>, <&ethernet_phy_intr>,
+		    <&ethernet_phy_reset>, <&ethernet_pps>;
+	pinctrl-names = "default";
+
+	phy-handle = <&rgmii_phy>;
+	phy-mode = "rgmii-id";
+
+	status = "okay";
+
+	mdio {
+		compatible = "snps,dwmac-mdio";
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		rgmii_phy: ethernet-phy@7 {
+			compatible = "ethernet-phy-ieee802.3-c22";
+			reg = <0x7>;
+
+			interrupts-extended = <&tlmm 121 IRQ_TYPE_LEVEL_LOW>;
+			reset-gpios = <&tlmm 104 GPIO_ACTIVE_LOW>;
+			reset-assert-us = <11000>;
+			reset-deassert-us = <70000>;
+		};
+	};
+};
+
 &gpu {
 	status = "okay";
 };
@@ -537,6 +564,27 @@ bt_en_state: bt-en-state {
 		output-low;
 	};
 
+	ethernet_phy_intr: ethernet-phy-intr-state {
+		pins = "gpio121";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
+	ethernet_phy_reset: ethernet-phy-reset-state {
+		pins = "gpio104";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-pull-up;
+	};
+
+	ethernet_pps: ethernet-pps-state {
+		pins = "gpio91";
+		function = "rgmii";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
 	pcie_default_state: pcie-default-state {
 		clkreq-pins {
 			pins = "gpio90";

-- 
2.34.1

