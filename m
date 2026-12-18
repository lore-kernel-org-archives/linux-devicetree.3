Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612803;
	b=v1SdG7BbD+kYAL039Pp2BchudGSNWjwu1/wu5iFRLr/pTpsmJKMBiDwXmwDKphB3cBEJ
	 J7CTvSI9D40sp1j6NAYqmODiMhrSndYuVFF2DstAC+Vc9I2CZTIZqNlDvXI+IxUDavpV4
	 1Ynf3fgIGnXnrvgABoIeWk7KFRgjhrlnBYkK24CWih9HfoC4Xeqlx50I5rclkDxH0B6kN
	 U0kOsAKmgMqOAE9FYFL6xQE2pFaZoC7UVx31+qeacpjTZdcptZeyWMvzIABkjIUVebJbk
	 R0glcrChHHEHbr9jkyI8ITa4VCCFrn2TVElynqP+JgsLoSAAV/YBzB+DjVNFTzKeI8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612803;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WjmmMZvR9Leh22fvuJF0caJg4rNohskXrsEX0eNiguE=;
	b=lJ+V4r21HpfYEb0cMUbmaeED6HKeiubK631+oTrwLVNKSv0StVv1KPqQz44uQ3fWsZrV
	 OgNBP9ZLBN+9d/G9zV2o5Tns+AtvF50sHpQidBD6LOfoXu0giWMS27GsYdmYuBUFmPufE
	 0JT4woyUT3F6ZFumOAf8YX2eMpMrOTTM4Z5ZQM/xd58mk8CwlIDPik+kyp8tU6IQK1PRL
	 YlCewLMxB9qXj2AxoCQVJdjXHr8XNCmg6uo3IFyWg0EocLARZDrKF+MNPsckWppa03x5V
	 svf47qZ+tnI1vo7v2Osu7NXFM6GfVWFIyeDenOatvqYB2BcCGlOpWRcNDuUZ4/2WLQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aZL8FUs7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OvrdxQcv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 178BC606A691
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 16:53:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 178BC606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aZL8FUs7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OvrdxQcv
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFtuIm2106266
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 16:53:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WjmmMZvR9Leh22fvuJF0caJg4rNohskXrsEX0eNiguE=; b=aZL8FUs7+/J+xu4Z
	YidulG2Ym9JmDQT9/kzRPWgrJWBwkZNRNM2YKvRaSKNZQqG4Bw5QHisCsYp/cIgZ
	/czftw5bPkgbOwUjW/zsuGHjMXN2esNc4mXUQGMLGzvYAQHLDsoQS+ArTrg+/nlM
	Ls/gZgqRrCMIuFXzjvnbcP2y0fIKYHjvwd6LkS4OPIqXmxQpAGuw1dPma3rfVaaY
	0SRS2kFRWKCqU6DGlXuNKwhkzTqL4bdWrl5XcY04MMOoPQO/U/vhhYgC2rTq7fXX
	GU8uTuQ6XWAjS1fIrcsAVhRszVG/bXvVi3nTo2dQxW1eV7C5J38VCpxevtPjMATG
	4e3otQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn4v3s0yh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 16:53:21 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b933ce3f96so1901492a91.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:53:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797612801; x=1798217601; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WjmmMZvR9Leh22fvuJF0caJg4rNohskXrsEX0eNiguE=;
        b=OvrdxQcv3dnzfdDnwMdFw0QeRp5sUOfSqL1PQG1Ba+oMvQskFzjZo6TPhSBcawi/FV
         vejG08I+gbbuGcfWU0/u/lQ0NNR9rEFHne1NXgwud2CSQXg45J34XyHvoa2wJ4+K96Du
         fFDnn5e3L13k4S0DNTRM87zqJnk1a/4vOo9EgNFRNhOGXubU5Bqnade76WPLfUcygTZb
         vax+AWhvX7CtMTC2f706rgzzuZq8p/X7gzgyyk0379Aq3msceBGlEvNM1kqEpMrXijRF
         n1R/NXcmWstdkZ5NAJymnNzDsFldngF65sDv7SmS/mS24UcOOVcNFoJiClVL5Oq8OTeJ
         PysA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612801; x=1798217601;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WjmmMZvR9Leh22fvuJF0caJg4rNohskXrsEX0eNiguE=;
        b=zrOmk0e3b9cvNiOuIT5l+iUpxJXE53Ko4evsjmV3gefMCugOSKCHUYhZfFpC6ll8Rw
         vKqWFXRBh2EEeG+4tLv/tFGezwsH29nMhr5axXjdk/lOaxO6tOYYP2Yl3B0W+EaYHo18
         D3rVB8q8/gKcrBJ//lSJjBiTy/f4qA2qkuDsPOGxAhhDInZcV5+zIw6Od1fifIY7NJmD
         gP4F0kg6VnUmyGSujNjna0Vt6T3u4bB7gPzLdT6S+5QRgOAQLCsLT7WSa64FY80trrpx
         sKpVcAl8XWqC+jg8NvALsERLQIhEb4/NBnTK1TLRv3ABV8vpoPfsN1PGiKDotDY6nZoB
         07rA==
X-Forwarded-Encrypted: i=1; AL+hErGf1QyMYVfJ6IK4LCR+DA9V9EPogH67U+VvR3J6XNNr7m5JOjSmdtYx8JuJrV+zC9/7EvyyI8dnLUiB@vger.kernel.org
X-Gm-Message-State: AB4q+uGYylaMsQhoPiRy9dcfiMTlrKdNU/HlTKGnaCXdWvcKOIcilxUX
	Lgv4KBSWOgnIc1viYh2zzpcEAe4ALHMMAfwUNTf2z4G8Oex6B/Q52Fc6GcC9+6slCYGyMvRYqVm
	G625W0HGHcoQxMe9o+NQNhE5k9KzKNXWtkJBRwyxxo0lV/Da9g8qBvwj3rO9W3wc2
X-Gm-Gg: AZFdTZeFVrhC4Y31JVIxYg2MNvGHeO9g7f/VT0pz3kzH+D5NvFaeNuMedyTwggpYr8r
	pCxKvCU8L++32YzijHSczN08l2zyTGZN33UkWk04nXCPQKsH0hqjPUPlj+CVPJahi1TeVWDjlLW
	+w15oP3PNhbD1xBzvwvhIkMoHSV2OjjF/pj7MlckzllenN+drnqluoR5/HYISjsGQwiau7X3R3T
	tNPCrQK+k+LXIHMwk2MwO3nHLEjHTR9kecavsIWoKjqxg7cAE9HsZYfsTH2wVNJq1dAkI8RnELW
	BzcOBcMa6KRkVEjqC/fKdIjoCvKdFJHxYEXcZGhruoKUytcZkadNCYIxNbGpMUfxzCA1FHRvTOX
	sc0b6AiOCNAkN04vlFked9fy43hT52wJHryrbfU8oXbBscsYPdvjTAumbHB0wjLS+L4pIPtwjNz
	w9Eo+FIXtKqKy0qA==
X-Received: by 2002:a17:90b:3143:b0:3b5:35eb:5e88 with SMTP id 98e67ed59e1d1-3b9702026e7mr4785801a91.27.1797612800523;
        Fri, 18 Dec 2026 08:53:20 -0800 (PST)
X-Received: by 2002:a17:90b:3143:b0:3b5:35eb:5e88 with SMTP id 98e67ed59e1d1-3b9702026e7mr4785777a91.27.1797612800037;
        Fri, 18 Dec 2026 08:53:20 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c007sm11748102b3a.3.2026.12.18.08.53.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:53:19 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 22:22:51 +0530
Subject: [PATCH v6 3/3] arm64: dts: qcom: talos-evk: enable ethernet node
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
Message-Id: <20261218-qcs615_eth-v6-3-540d2af629e1@oss.qualcomm.com>
References: <20261218-qcs615_eth-v6-0-540d2af629e1@oss.qualcomm.com>
In-Reply-To: <20261218-qcs615_eth-v6-0-540d2af629e1@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797612779; l=1895;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=OUwtzN8SYAX2Kx1n8LEmOSMIybeA01BYwgspIEyD+zI=;
 b=oYPFvIlIvQxQL7njTQ+xJJIds2GRa8kW/bulZPylxOdG3LHWH0xkAmXKLu9k3KoGWLA4nm1Fi
 jGC2jw1oyaCAjb5ibPCpkCk330gZWrCE06RSs5NjYPRXJgzULGGarRl
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-ORIG-GUID: BUrRtR4fdWtSXGFgTnXy8q7tE4o7H5qB
X-Proofpoint-GUID: BUrRtR4fdWtSXGFgTnXy8q7tE4o7H5qB
X-Authority-Analysis: v=2.4 cv=dZYVTnXe c=1 sm=1 tr=0 ts=6b256501 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=O-PAig1LgHtqCISyW_MA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2NyBTYWx0ZWRfX7NaApqHSJWau
 GE1mbxfiXBOljLV6keNPUQBeFJqi1RH7Y3h6z4J40SVRwl1T1xmc6L2TPCS/cWjke+dAIV/Cnic
 WrlrhzWn+/qBByW1JM0N514z7y5CWdiHRX+6iSBvsY1o3ZxrUK3x+EYafPRMoE8I6Xut9wDpCd5
 n4Jka7IVqHCYD/h500Q5rVqar4RStv0/hPbghozlRJaScKbJaUxpuZHRFYECCtAqpnOGMSyhUud
 ygzEb65MZaaiH9NywevRuXgQhryGRJ48cndmwW2umw4q9Fl+xGgS4V74iAsHRfcXuygVlJwaIaJ
 yhcN+SgBsOnTGOHd4wSk/h81KmucWPLTs2VZAApTJc+h4VyukVbjbco0F0PVNo+YyRMyc1oCgwq
 Jqo7nT6UOHYHkWLDqGkV/nLqAe401V61NOiLM4feBzPcbEILe0X6Q//Xp+Q249wVXnGGn9epb5U
 h2FtZef+W52iw9mJzaA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2NyBTYWx0ZWRfX7A16w2QXCJNK
 4jBunEisl5WpZHG0ITRmxI2MzVJrePSPxkSDBfrh/Zakt8Fyse1+smI3WgH3n6IIRAIYwCdzdMH
 X3vBJOLqFAOsrMWYYXgK7/3Kj/QoqrA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180067

Enable the Ethernet node on the Talos EVK board.
Configure the RGMII PHY, its reset GPIO, and its interrupt.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
Changes since v5:
 - Move PHY related pinctrl states to the PHY node.
 - Roughly sort Ethernet pinctrl states by GPIO#.
 - Use "ethernet-phy-id0022.1620" for the KSZ9031 PHY on this board.
---
 arch/arm64/boot/dts/qcom/talos-evk.dts | 45 ++++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/talos-evk.dts b/arch/arm64/boot/dts/qcom/talos-evk.dts
index 2ec3710a227a..c95ed55eab6b 100644
--- a/arch/arm64/boot/dts/qcom/talos-evk.dts
+++ b/arch/arm64/boot/dts/qcom/talos-evk.dts
@@ -112,6 +112,35 @@ vreg_v5p0_out: regulator-v5p0-out {
 	};
 };
 
+&ethernet {
+	pinctrl-0 = <&ethernet_default>;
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
+		rgmii_phy: ethernet-phy@1 {
+			compatible = "ethernet-phy-id0022.1620";
+			reg = <0x1>;
+
+			pinctrl-0 = <&ethernet_phy_intr>, <&ethernet_phy_reset>;
+			pinctrl-names = "default";
+
+			interrupts-extended = <&tlmm 121 IRQ_TYPE_LEVEL_LOW>;
+			reset-gpios = <&tlmm 105 GPIO_ACTIVE_LOW>;
+			reset-assert-us = <11000>;
+			reset-deassert-us = <70000>;
+		};
+	};
+};
+
 &i2c1 {
 	clock-frequency = <400000>;
 	status = "okay";
@@ -193,3 +222,19 @@ &sdhc_2 {
 
 	status = "okay";
 };
+
+&tlmm {
+	ethernet_phy_reset: ethernet-phy-reset-state {
+		pins = "gpio105";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-pull-up;
+	};
+
+	ethernet_phy_intr: ethernet-phy-intr-state {
+		pins = "gpio121";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+};

-- 
2.34.1

