Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018698;
	b=McIV4UlRdNQJh9Rm1oDbD7po2oX/UyFc2WU/wJl1Xv74DBdQcdnuzBieOWkEQ56QPZOS
	 nwWOw1DFNLSfukmloewtCpHEy7ei8uoKUEnqXLL/E4F0Esc0Yuur+6APt4qul16b9+pWY
	 /4UeOrfP9hZfFxMtCcTWRe/x/sOoYdkd4fdpAOq6djYoqSkp95btCXolSFlS3/Jrt/IJi
	 AZq6qyyblBu120czHh/jAmfb4aqfpKYCAQN49iN1tge92Q/j4DoYQhopiJaA1w2y9XIka
	 5C/yTvsZA2ScJUaLE97iaILmj3D2VyioPhtK2YeHnIgbjcztV6+hsGPz90vhN0nrCsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018698;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pBMuMKqwIrZoDUiEMejyK96y91C8nHAdxH5MUFR20mc=;
	b=1c0UTuP8ocdgD5+W/tp9HxHVkHJscyCHlBddNrICvXnyWxRCAHukVCTPh9+AyDHlDc7B
	 o9+72QeI8qPMpZkalgRjrGxfzllZyzq+JFr1gEVeoPrRq5xV7GwtbLOf8L1bezdr+Bcgf
	 qWLayPZAWYvhnOpT3Y0cDcmxxlQUeAD/2ldkpI8YAXvk5NIlV+spYqe5rJw8v4eu7tZM3
	 ccVPeh3nyruOi68jx5lc2BAH8dlWJ2fEAuR1gW4DHdEe4x8FLleRYS5ONw4lj8our4mi+
	 fikXfxLIgNgxDMCGkAymtiWzdJUkhyS8g6M14gfURv9KAtYVYeGD8R7stO6kmZu622Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QVx2gkLc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NgPfMh18;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA2A606A339
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 09:38:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AA2A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QVx2gkLc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NgPfMh18
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pH171864210
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 09:38:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=pBMuMKqwIrZ
	oDUiEMejyK96y91C8nHAdxH5MUFR20mc=; b=QVx2gkLcHYJaVvSv+TbN5FuB5A/
	g3InVQTW/67XHwJqrjOBiMwZAxWCP76DXptZcrbVzw48A6b6yEkjlBmes7WqpXFm
	BIKL8BtUvKQM7HxZKrW0KZjRdgt1SsoA1W1WUdHAKrC9Bvafv3wkgDHitDS8XTaE
	OhxsWEQfScxckPO+71NsTNY4RzWWN6vP9aq9lTScDas8BXXtCt1YdtFJpwg88He5
	x5caZFvFV2VYhwvP1fq3tgOPAA4bze18ziFXqROGRZfAc1KSbstdF0nnQ7Sa9MVr
	Zy3HajA3wqIXIitIKqMdIftcqrGLCK6qrApXxYJW8HlKYIOz5AnuQtlsojA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr0bgacv7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 09:38:16 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-383ec96a7deso3111396eec.1
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 01:38:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798018696; x=1798623496; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pBMuMKqwIrZoDUiEMejyK96y91C8nHAdxH5MUFR20mc=;
        b=NgPfMh18IN1ihTd3nw0CpyYXEXnpMK6iHE5sCqjjrbVZ4Gelnf9jdpbXRSWEESumIA
         xkZHYII/l2XFCIACrsqKdNZnDDRuEf70XujJj3fSWJ3PctFU95sKD/LWPHS/Fekvnmg4
         EXPb7ZtfABez6CH5LvfOF344ZqenlEg/RgzeLCoMYrp6Cnl+T+JwqzLyEiUuIt0jhsDm
         QsX1ZbvKeVzBSwsLxrwydMrMfeS4+o7E8F01T2MQkrk4k3UgxIylmxqX56KyivuWBEIm
         bHG08AIFENjg8p5LnH3RXdDn06S7PewC9+Xk9ifro84A8lYO+Aigd/e1z5lhFCDbc/E7
         zFWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798018696; x=1798623496;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pBMuMKqwIrZoDUiEMejyK96y91C8nHAdxH5MUFR20mc=;
        b=VKcyhl55FYJTbgfWVwce2Mw5vcLE2W2J7ncKPK96ql2XqP6y/IXKlGG7TKxD9mkNWF
         RWEfV2m7wY4RpE+fXDjTZiC73OcfsVvhzoDKIvsp917y+5VAvd+8YLckiC0dbMGr30jA
         YuS8KtcnVfqelxoAhwUEyPMGtbwRZQ9p5mw32mISJnJllrIf+dvNfj66FmbRoAVm3ojd
         eyvskQPe8BcA10bHBgWycuKHSl8xcABWweaRi1Ev2XjBD23bDblzuo/u0DHvpUrLjyLj
         RveWRSXIL/tt68Q87ZdEiI5bZIWEpnhl96Ci0cPtBZ4kUjTSD3hguOtoeti8F8rNPJ3D
         /OUg==
X-Forwarded-Encrypted: i=1; AL+hErGXpHOMZROoQ5cmqqfMEMRDWJNzZRyNKK7JZLOKa2JFULmPzQ4RVk4F1MEWbkKq91TjyC4Jq70g+oIg@vger.kernel.org
X-Gm-Message-State: AB4q+uEJ0Dv/ldtbFw2h1TAW8CImZgSRqk5asQR0GDenyz9er0wbslOr
	6Ta6ljKmxV1cz0gW/vfTq9nUNClq5d/OozT7QqUcHO3311j78XDjeUslWybtmErKqDugcX4wNSn
	C67bpx/kiwbMKVKqA6cG3dfqxqkGDJLtMiQL/ErV3kLhTbcDWN2F3c8MwXMbteXhm
X-Gm-Gg: AZFdTZcazm6shxaN+e8i6ae+9gqxQSYcA7H6F+TRX3IfZ56O335XRQPB+KFO00b64L3
	fy1ar21hMJP/CTZ1lloraVNPIoBpxku/p8U0F/VRd4RoUbDCu7VMFiePKuLdLJEM8A6JXocv0bp
	mykrGoFGWoa85PnyAgixHEbse2UIMS+UBjFL2Ve41dlKbLuUCmT9wlosd296wW2mJ2/r3xhVsmm
	/LKhbsD47u5vhHG1snmVqwrarU2Fy+ASgXLPCVdzzETqRN7JxmTWx0kx9CovWmVZ0dXnVLdrlzW
	JZe4B9BsYBoURNjyyks7kAMhzl3bZvc2jqK+BEV7cWVYYoaXFhZcyitWAOPNFL0Ck1a4p2SvVhB
	w7YUENXfs3u8EYGlEh53e2d78GsYeVyiSyr8k+frzpjfLAq4DmlQSBUOhqwsy/CPpvjhbfxiSMZ
	R8QvNOj/wTeL+eXvdvLEGQ/Kq3gUBIEx+UXoKM1jopU5k=
X-Received: by 2002:a05:7300:fe0b:b0:38a:a795:b881 with SMTP id 5a478bee46e88-38b278b2660mr6333142eec.14.1798018695686;
        Wed, 23 Dec 2026 01:38:15 -0800 (PST)
X-Received: by 2002:a05:7300:fe0b:b0:38a:a795:b881 with SMTP id 5a478bee46e88-38b278b2660mr6333114eec.14.1798018695067;
        Wed, 23 Dec 2026 01:38:15 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm2902617eec.8.2026.12.23.01.38.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:38:14 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v2 1/3] arm64: dts: qcom: nord: Add Ethernet support
Date: Wed, 23 Dec 2026 17:37:40 +0800
Message-ID: <20261223093742.1029267-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223093742.1029267-1-shengchao.guo@oss.qualcomm.com>
References: <20261223093742.1029267-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: 6Dm3TIAQzI0IZRnOQG___Gj5akVa9NRi
X-Authority-Analysis: v=2.4 cv=c/0+0h9l c=1 sm=1 tr=0 ts=6b2b9688 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=bJs3Ilj82-A7u6fHOY4A:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: 6Dm3TIAQzI0IZRnOQG___Gj5akVa9NRi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfXzxbTocQpWDzh
 F4FQnd/x1NX1Qqgl/j39qj30o3JCC2xBtIRhd2ZnGIyv6P4kAZoM7gKGklyy4FIS6NKCY/7BQsF
 QkvZgAYuh8ao6HudhGiqv0e+BqV+Auk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX/g61yGmNpMux
 fs0GKLJTzMdRg69zNsT/+Q/SfUwpKm4vboIIfXQ+eNZjLHcA032SNmOxo47znCxB3WXWOYbNvvd
 97JdsKIZGsBzStnNnZIGw0mGLqthLJA+oVxDqcfb76IE7gjXyGqG/9Z2Dv5nawbzh3h9uX3Mo/E
 NBa7EcEpbCoHNqLMXccDTd72NZ5hzlxoPLkHWqgQZW23F+uDleeBwAIt5V/BrZHG47BOty+s0uh
 eojXz+zOUNImuchZYc+Lupo+UpUPRyFgrBkr/JCKgh7unKyFPZw7EixHg6dekxrqdYKxVWMtkLT
 Gz86TqrF1UGKhz+Qa7Yc1e9DrG/BKft1ilZV51xTGGsekqTtn/hX0ul7nPtaWLjLa59fh4/eHj6
 z0iKP2YaBQXPbYWffVXIx6rOFqYM8jlxqhY55kklsP18oquGZUV7dFMu1xVCyW661wdxsC6RqD1
 Tm3+SjFZ3D2S5RiHQeA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230036

From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

Describe both Nord 10-Gbps Ethernet controllers, including their XPCS and
SerDes blocks, clocks, resets, power domains, interconnects, SMMU streams
and DMA queues.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-embedded.dtsi | 108 +++++++
 arch/arm64/boot/dts/qcom/nord.dtsi          | 302 ++++++++++++++++++++
 2 files changed, 410 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
index bedbdac1dbde..429c4af3afac 100644
--- a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
@@ -76,6 +76,50 @@ &crypto {
 	status = "okay";
 };
 
+&ethernet0 {
+	clocks = <&segcc SE_GCC_EMAC0_AXI_CLK>,
+		 <&segcc SE_GCC_EMAC0_CNOC_APB_CLK>,
+		 <&segcc SE_GCC_EMAC0_PTP_CLK>,
+		 <&segcc SE_GCC_EMAC0_PHY_AUX_CLK>;
+	clock-names = "stmmaceth",
+		      "pclk",
+		      "ptp_ref",
+		      "phyaux";
+
+	resets = <&segcc SE_GCC_EMAC0_BCR>;
+
+	power-domains = <&segcc SE_GCC_EMAC0_GDSC>;
+
+	interconnects = <&hscnoc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
+			 &config_noc SLAVE_PS_ETH_0 QCOM_ICC_TAG_ALWAYS>,
+			<&aggre2_noc_tile MASTER_EMAC_0 QCOM_ICC_TAG_ALWAYS
+			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+	interconnect-names = "cpu-mac",
+			     "mac-mem";
+};
+
+&ethernet1 {
+	clocks = <&segcc SE_GCC_EMAC1_AXI_CLK>,
+		 <&segcc SE_GCC_EMAC1_CNOC_APB_CLK>,
+		 <&segcc SE_GCC_EMAC1_PTP_CLK>,
+		 <&segcc SE_GCC_EMAC1_PHY_AUX_CLK>;
+	clock-names = "stmmaceth",
+		      "pclk",
+		      "ptp_ref",
+		      "phyaux";
+
+	resets = <&segcc SE_GCC_EMAC1_BCR>;
+
+	power-domains = <&segcc SE_GCC_EMAC1_GDSC>;
+
+	interconnects = <&hscnoc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
+			 &config_noc SLAVE_PS_ETH_1 QCOM_ICC_TAG_ALWAYS>,
+			<&aggre2_noc_tile MASTER_EMAC_1 QCOM_ICC_TAG_ALWAYS
+			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+	interconnect-names = "cpu-mac",
+			     "mac-mem";
+};
+
 &i2c0 {
 	clocks = <&segcc SE_GCC_QUPV3_WRAP0_S0_CLK>;
 	clock-names = "se";
@@ -1196,6 +1240,16 @@ &remoteproc_cdsp3 {
 			     "nsp";
 };
 
+&serdes0 {
+	clocks = <&tcsrcc TCSR_UX_SGMII_0_CLKREF_EN>;
+	clock-names = "sgmi_ref";
+};
+
+&serdes1 {
+	clocks = <&tcsrcc TCSR_UX_SGMII_1_CLKREF_EN>;
+	clock-names = "sgmi_ref";
+};
+
 &spi0 {
 	clocks = <&segcc SE_GCC_QUPV3_WRAP0_S0_CLK>;
 	clock-names = "se";
@@ -2089,6 +2143,38 @@ aud_mclk0_mira_active: aud-mclk0-mira-active-state {
 		bias-disable;
 	};
 
+	ethernet0_default: ethernet0-default-state {
+		mdc-pins {
+			pins = "gpio47";
+			function = "emac0_mdc";
+			drive-strength = <16>;
+			bias-pull-up;
+		};
+
+		mdio-pins {
+			pins = "gpio48";
+			function = "emac0_mdio";
+			drive-strength = <16>;
+			bias-pull-up;
+		};
+	};
+
+	ethernet1_default: ethernet1-default-state {
+		mdc-pins {
+			pins = "gpio49";
+			function = "emac1_mdc";
+			drive-strength = <16>;
+			bias-pull-up;
+		};
+
+		mdio-pins {
+			pins = "gpio50";
+			function = "emac1_mdio";
+			drive-strength = <16>;
+			bias-pull-up;
+		};
+	};
+
 	qup_i2c0_default: qup-i2c0-default-state {
 		pins = "gpio111", "gpio112";
 		function = "qup0_se0";
@@ -2972,3 +3058,25 @@ opp-403000000 {
 		};
 	};
 };
+
+&xpcs0 {
+	clocks = <&segcc SE_GCC_EMAC0_CNOC_APB_CLK>,
+		 <&segcc SE_GCC_EEE_EMAC0_CLK>;
+	clock-names = "csr",
+		      "eee";
+
+	power-domains = <&segcc SE_GCC_EMAC0_GDSC>;
+
+	status = "okay";
+};
+
+&xpcs1 {
+	clocks = <&segcc SE_GCC_EMAC1_CNOC_APB_CLK>,
+		 <&segcc SE_GCC_EEE_EMAC1_CLK>;
+	clock-names = "csr",
+		      "eee";
+
+	power-domains = <&segcc SE_GCC_EMAC1_GDSC>;
+
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index ed6ef7bdc496..ccce8a02b61d 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -1877,6 +1877,290 @@ rng: rng@10c3000 {
 			reg = <0x0 0x010c3000 0x0 0x1000>;
 		};
 
+		ethernet0: ethernet@1a00000 {
+			compatible = "qcom,nord-ethqos";
+
+			reg = <0x0 0x01a00000 0x0 0x14000>,
+			      <0x0 0x01a7f000 0x0 0x1000>;
+			reg-names = "stmmaceth",
+				    "rgmii";
+
+			interrupts = <GIC_SPI 821 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 704 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "macirq",
+					  "eth_lpi";
+
+			iommus = <&apps_smmu_2 0x1201 0x2>,
+				 <&apps_smmu_2 0x1202 0x0>,
+				 <&apps_smmu_2 0x1203 0x2>,
+				 <&apps_smmu_2 0x1204 0x0>,
+				 <&apps_smmu_2 0x1205 0x2>,
+				 <&apps_smmu_2 0x1206 0x0>,
+				 <&apps_smmu_2 0x1207 0x2>,
+				 <&apps_smmu_2 0x1208 0x0>,
+				 <&apps_smmu_2 0x1209 0x0>,
+				 <&apps_smmu_2 0x120a 0x0>;
+
+			pcs-handle = <&xpcs0>;
+
+			phys = <&serdes0>;
+			phy-names = "serdes";
+
+			dma-coherent;
+
+			rx-fifo-depth = <98304>;
+			tx-fifo-depth = <98304>;
+
+			snps,tso;
+			snps,pbl = <16>;
+			snps,axi-config = <&emac0_axi_setup>;
+			snps,mtl-rx-config = <&emac0_mtl_rx>;
+			snps,mtl-tx-config = <&emac0_mtl_tx>;
+
+			status = "disabled";
+
+			emac0_axi_setup: stmmac-axi-config {
+				snps,wr_osr_lmt = <16>;
+				snps,rd_osr_lmt = <16>;
+				snps,blen = <0 0 0 0 16 0 0>;
+			};
+
+			emac0_mtl_rx: rx-queues-config {
+				snps,rx-queues-to-use = <8>;
+				snps,rx-sched-sp;
+
+				queue0 {
+					snps,dcb-algorithm;
+					snps,map-to-dma-channel = <0x0>;
+					snps,route-up;
+				};
+
+				queue1 {
+					snps,dcb-algorithm;
+					snps,map-to-dma-channel = <0x1>;
+					snps,route-ptp;
+				};
+
+				queue2 {
+					snps,avb-algorithm;
+					snps,map-to-dma-channel = <0x2>;
+					snps,route-avcp;
+				};
+
+				queue3 {
+					snps,avb-algorithm;
+					snps,map-to-dma-channel = <0x3>;
+					snps,priority = <0xc>;
+				};
+
+				queue4 {
+					snps,dcb-algorithm;
+					snps,map-to-dma-channel = <0x4>;
+				};
+
+				queue5 {
+					snps,dcb-algorithm;
+					snps,map-to-dma-channel = <0x5>;
+				};
+
+				queue6 {
+					snps,dcb-algorithm;
+					snps,map-to-dma-channel = <0x6>;
+				};
+
+				queue7 {
+					snps,dcb-algorithm;
+					snps,map-to-dma-channel = <0x7>;
+				};
+			};
+
+			emac0_mtl_tx: tx-queues-config {
+				snps,tx-queues-to-use = <8>;
+
+				queue0 {
+					snps,dcb-algorithm;
+				};
+
+				queue1 {
+					snps,dcb-algorithm;
+				};
+
+				queue2 {
+					snps,dcb-algorithm;
+				};
+
+				queue3 {
+					snps,dcb-algorithm;
+				};
+
+				queue4 {
+					snps,dcb-algorithm;
+				};
+
+				queue5 {
+					snps,dcb-algorithm;
+				};
+
+				queue6 {
+					snps,dcb-algorithm;
+				};
+
+				queue7 {
+					snps,dcb-algorithm;
+				};
+			};
+		};
+
+		xpcs0: xpcs@1a14000 {
+			compatible = "qcom,nord-dw-xpcs";
+
+			reg = <0x0 0x01a14000 0x0 0x5100>;
+
+			status = "disabled";
+		};
+
+		ethernet1: ethernet@1a80000 {
+			compatible = "qcom,nord-ethqos";
+
+			reg = <0x0 0x01a80000 0x0 0x14000>,
+			      <0x0 0x01aff000 0x0 0x1000>;
+			reg-names = "stmmaceth",
+				    "rgmii";
+
+			interrupts = <GIC_SPI 820 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 512 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "macirq",
+					  "eth_lpi";
+
+			iommus = <&apps_smmu_2 0x11c1 0x8>,
+				 <&apps_smmu_2 0x11c2 0x1>,
+				 <&apps_smmu_2 0x11c3 0x1>,
+				 <&apps_smmu_2 0x11c4 0x3>,
+				 <&apps_smmu_2 0x11c5 0x3>,
+				 <&apps_smmu_2 0x11c6 0x3>,
+				 <&apps_smmu_2 0x11c7 0x3>,
+				 <&apps_smmu_2 0x11c8 0x2>,
+				 <&apps_smmu_2 0x11c9 0x8>,
+				 <&apps_smmu_2 0x11ca 0x2>;
+
+			pcs-handle = <&xpcs1>;
+
+			phys = <&serdes1>;
+			phy-names = "serdes";
+
+			dma-coherent;
+
+			rx-fifo-depth = <98304>;
+			tx-fifo-depth = <98304>;
+
+			snps,tso;
+			snps,pbl = <16>;
+			snps,axi-config = <&emac1_axi_setup>;
+			snps,mtl-rx-config = <&emac1_mtl_rx>;
+			snps,mtl-tx-config = <&emac1_mtl_tx>;
+
+			status = "disabled";
+
+			emac1_axi_setup: stmmac-axi-config {
+				snps,wr_osr_lmt = <16>;
+				snps,rd_osr_lmt = <16>;
+				snps,blen = <0 0 0 0 16 0 0>;
+			};
+
+			emac1_mtl_rx: rx-queues-config {
+				snps,rx-queues-to-use = <8>;
+				snps,rx-sched-sp;
+
+				queue0 {
+					snps,dcb-algorithm;
+					snps,map-to-dma-channel = <0x0>;
+					snps,route-up;
+				};
+
+				queue1 {
+					snps,dcb-algorithm;
+					snps,map-to-dma-channel = <0x1>;
+					snps,route-ptp;
+				};
+
+				queue2 {
+					snps,avb-algorithm;
+					snps,map-to-dma-channel = <0x2>;
+					snps,route-avcp;
+				};
+
+				queue3 {
+					snps,avb-algorithm;
+					snps,map-to-dma-channel = <0x3>;
+					snps,priority = <0xc>;
+				};
+
+				queue4 {
+					snps,dcb-algorithm;
+					snps,map-to-dma-channel = <0x4>;
+				};
+
+				queue5 {
+					snps,dcb-algorithm;
+					snps,map-to-dma-channel = <0x5>;
+				};
+
+				queue6 {
+					snps,dcb-algorithm;
+					snps,map-to-dma-channel = <0x6>;
+				};
+
+				queue7 {
+					snps,dcb-algorithm;
+					snps,map-to-dma-channel = <0x7>;
+				};
+			};
+
+			emac1_mtl_tx: tx-queues-config {
+				snps,tx-queues-to-use = <8>;
+
+				queue0 {
+					snps,dcb-algorithm;
+				};
+
+				queue1 {
+					snps,dcb-algorithm;
+				};
+
+				queue2 {
+					snps,dcb-algorithm;
+				};
+
+				queue3 {
+					snps,dcb-algorithm;
+				};
+
+				queue4 {
+					snps,dcb-algorithm;
+				};
+
+				queue5 {
+					snps,dcb-algorithm;
+				};
+
+				queue6 {
+					snps,dcb-algorithm;
+				};
+
+				queue7 {
+					snps,dcb-algorithm;
+				};
+			};
+		};
+
+		xpcs1: xpcs@1a94000 {
+			compatible = "qcom,nord-dw-xpcs";
+
+			reg = <0x0 0x01a94000 0x0 0x5100>;
+
+			status = "disabled";
+		};
+
 		pcie0: pci@1b80000 {
 			compatible = "qcom,nord-pcie", "qcom,pcie-sa8775p";
 
@@ -2379,6 +2663,24 @@ q6prmcc: clock-controller {
 			};
 		};
 
+		serdes0: phy@88f8000 {
+			compatible = "qcom,nord-dwmac-sgmii-phy";
+			reg = <0x0 0x088f8000 0x0 0x4000>;
+
+			#phy-cells = <0>;
+
+			status = "disabled";
+		};
+
+		serdes1: phy@88fc000 {
+			compatible = "qcom,nord-dwmac-sgmii-phy";
+			reg = <0x0 0x088fc000 0x0 0x4000>;
+
+			#phy-cells = <0>;
+
+			status = "disabled";
+		};
+
 		ipcc0: mailbox@9007000 {
 			compatible = "qcom,nord-ipcc",
 				     "qcom,ipcc";
-- 
2.43.0

