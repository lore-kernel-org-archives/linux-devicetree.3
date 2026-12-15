Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315844;
	b=iwmRWr43TRcLd6NtcHiloO+j7Q8sqhYzdocHHIM2PceuiJnO1FHSQzWa7wuIAs3CGTmP
	 u9Abg3ZJJlTzOW0nlnGpe7dGC+zNipJLefaWQosvnpK58qW+2Z046eGvw85MRtOjzFH74
	 KGJY14yFypL/PwqumHbuCJoczCWVAn2tk7W66ipiveBLDxh+L24PNb+aKiAHeFPyfG7Mh
	 1Cs/Ea/4tFFPaFVKSt2ytvkzWCLvFKmjX7AeF0udWGLY+UNPhb3fHaQw9xOHqs5Kpvtvm
	 pxaUSdnA3v6TWoiASnByU3BSoiLgxxgbysU7H6lBX3GuEijyYa7tZicdhygG7Ie1eBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315844;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=W9haql/jKRBzS4yr0nP8glOsbNgUcggbfQZ+CT+L7vA=;
	b=d2ZZqCJREzQ9thLUCI4dTkNSO67QMOnHefMFnwb80kgvHurQGgAg0TWxG3VUkYtL/KgR
	 7iCxiVWRAfGpyqwhKbOu4NsfV0VZfneuO+02Y+79Q7o3bW+BQK26rB6dQmQNx/bn8roUv
	 PA3p3zZhyFKCIdbexeZjlXcF2MOA7UcoBn+4IpDVbSZzm5n2P81oA6NUext7PURTfP0sb
	 bHDBPAi8vl+5Tz0WMk0JwOcts/xS0ObgjEi3d6Koxewu7FHbeSgZ2RaY6sPcGT8rnPPK+
	 +dkrV9rvcz06ydr2wr41VRdBS/AycMe6J2QCnLKFDWUTPYztEyvY1Qc12hScWSv6q8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YgElxqkb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xt7HOMGO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD59606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 06:24:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFD59606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YgElxqkb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xt7HOMGO
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3Fx7o2170010
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 06:24:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	W9haql/jKRBzS4yr0nP8glOsbNgUcggbfQZ+CT+L7vA=; b=YgElxqkbSrtN/1cG
	RyrvDCvQGTtp7ZcDZCW3zoWew0x5R4lsrQ4UZhrmaDSVGdvmoc0ky6jaW1G92cmu
	ARXAZajePaLBgddJxjCshZOSA9Rc5+dWxphrwJm2eE9wP36FPZv3vZaZN927CoOP
	mm0s4In0CV422qHdXSshSlmZLlOPmjpVtGkysCUSI10ppKmy07aFh1ElsuJhUX7l
	YPzJ1NbNSSwEH4xBw2WzYIRcizseb8H6wpbS1NHCieEHYFSXxRrOvjTRzJjyOT3G
	LzuIDwsLwm5oNCqu3BTKVI6J8zVBR6K8Ya59N95DOw6bv+A9K5TUit7Z61hC36r1
	mqY2zg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvja8s18-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 06:24:02 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8eab13d75efso256636b3a.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 22:24:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797315842; x=1797920642; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W9haql/jKRBzS4yr0nP8glOsbNgUcggbfQZ+CT+L7vA=;
        b=Xt7HOMGOH8Cug+zWzCrkGHKP0t80GmuubwHsIdL27hImxdzDbmpHt0fELXd0QDGZ++
         Ea+R1DwgZm+tJWvTFV4FNpvL5d4W+mc9vk5Kf6yvG6Yg89S7LPmIvnP7FWzF+rRUuUsz
         5UF+eF2HJBmfcqXmbdPfmaLoSDX69NRxvYbIhs+9AuiP6S3yVdE8hPHZSB3dXFt0Ko05
         xUEWgCQm/QLL8jBP3fQQsYdGmSOnYpRZDV7cT6nkaqH85l4PCDrEKXJC9xzwjsW2sxwh
         51akCO/qkswk/84G8Gu7fnosK+0zhN+HxHLBD7CrdpocFlnCNd+kLdaycTEMq//vs/86
         1Qpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315842; x=1797920642;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W9haql/jKRBzS4yr0nP8glOsbNgUcggbfQZ+CT+L7vA=;
        b=JApsQF6dwL86+x9HI1Z8m5lvrTvB3P5l7gRNZFjSdMce3xNRQnM1sCsjTiYGklJUhK
         Aj1eE2mn1foRBRcw7IyWS3hQ11npkYfPYsGX5E9NQN4/1xRbD4iDMBidBHZoTIg7Ro+Z
         W1LK8JsfXWypeEhidOl7HK4EpikhqZLLDNPLMxxnS8KNasPHonI5E+Jyf7PY/Q68r1zS
         jrwcoTfLRGU9U5WSm72xFpI91PJW8YFkSar/55vYH4JP6Od6H4dKekur/AalJDT8p94s
         Sm24kYi4MWu/pQOrCh/PmUvdwe79Owz//Ao/xNpSTCq9hdzM0rNid5X1HJn4Ev4Pc7Ij
         Shzw==
X-Forwarded-Encrypted: i=1; AL+hErE3WgSfsuBKdK3UaifJeAei/PqgzR7ftKHvrZ5OqFj7VsntW5qa3d4qwpjhbuz8Y6CmetXCjXHDvjtp@vger.kernel.org
X-Gm-Message-State: APuU4Z9Z1x8ylXrd+DU4X90Cguy38avyZkvXCpwpNizqElo4wcuYHEQk
	6jiTl9VXYyuSa8443VXefq/J31IQ9Zz+HFyzzfLoNkSUnO0toCO79JZ7r/+LgjgiFEYhOA6GIT5
	EC3ClBPOldNGYA1rAeQ/Bg8pZxkD1gStqA8cyavZ3pj4o1pg623Keh7nB1CPwFHdk
X-Gm-Gg: AZFdTZd8wX9A2k6GjN2BSNRRmGhjRZD3j7DW7X6XQ2ZQkwnFCKLOOFio1fO75S7Xbnl
	AK2WUxpli9ipCfH1OLRt0s9EKsgoTMxOEvMMrsUEAv4kYEe/nAvkY3NpOLdE6Aohi2A032h0AcP
	w9cziS421sYCxpgHfgMefBAknLyvsj737nDi6KQZrgP8/6PEX/QXiswq88W5Zx2mj23FC6XnUo3
	jveNPmJ3CHboRn9PRwCdwKq9jj+tJdAawmUsA/Jk+pHm8o6Rd/hZWLNCp5IHk91ujSprog23xRj
	dGpSBWd2QGJO4S2Mp1xQTX9F5+QnqF329ogVD1pgEGufnh68h1VkCDc84woUg87f2P9KNNAvrci
	ZvRlvvu7LEwd9/1dpKI3100naw3X61AAd/6xDE1y3BBXux/6ZNdZ8+mEe9UpEHPSXeISMln3e2F
	+x3JM=
X-Received: by 2002:a17:902:fda3:b0:2f3:f013:628f with SMTP id d9443c01a7336-2f4a91f1339mr69833275ad.6.1797315842094;
        Mon, 14 Dec 2026 22:24:02 -0800 (PST)
X-Received: by 2002:a17:902:fda3:b0:2f3:f013:628f with SMTP id d9443c01a7336-2f4a91f1339mr69833045ad.6.1797315841545;
        Mon, 14 Dec 2026 22:24:01 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a29f49sm7765865ad.18.2026.12.14.22.23.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 22:24:01 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:53:37 +0530
Subject: [PATCH v5 1/3] arm64: dts: qcom: talos: add ethernet controller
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
Message-Id: <20261215-qcs615_eth-v5-1-9866182bb24d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797315830; l=3164;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=oH8qSECcjhO2rLTILnyHdOlzyl46yK0UjoKGONALIPE=;
 b=Az4S+Mav7puvss2iriqjp8w+eBKaxYtJViK5BUgpRTxqkK89xUTBWCoVbcK9u8xiLFltL57qS
 RWZPgenAzPICvRgmmespfXU6qKJxTDEP8k0wq+BiKxydb/3MNpWesWX
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfX/+EMbvHUZxVA
 yTgC1l4JiwRN+HYdhENiUI0Fg4uex8bx+GBE02t2xtKCAAbticN6h79Y6Bq1qcLoPo3Ml4I5bAJ
 0EHgnD2uF0G07UVMxudM2xmsbLVo8ng=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b20dd02 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=ZWzSwBzrMbhtH_27vQkA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-ORIG-GUID: 4kw7waHpZ8Bb_3Sf_9SeKazrE4LsLi3a
X-Proofpoint-GUID: 4kw7waHpZ8Bb_3Sf_9SeKazrE4LsLi3a
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfX4p8/tA+Dp0qq
 7dwYbBFtocTDXONBmkhuv5FKYErtY0ukmfKe6h7kPehaXplVCLu1b6l/mmafJ+xfoCeX09sGfD8
 W+ruYa2yPgSChA+KB2WrpzlCg2EUM3f0s5PdTbVVT64808TK54O8sf1tDbSLzHpiv/3hH+cpNxm
 VMRdI3cUgWfezcmaso1zG8qgBmt+pEK6i6zglPet4iQ0Q0TSPx3CIxWSTX5vRqEBoIp0WcwhspM
 7Tk4ExkapTLFYw0uLpOwbyXKGf9Zs3ZOPw+EXlUFRJCbF+EfPU+OXoXx2wjkZyezFmwuYi0oo1U
 71/XTevKZ3TqNGvB2tD8kZzh1lFVUIqNHaSztMVHz+fYrYIYmHjuYf1CTjUyesS5gXQQ/0RYaWI
 cFt6FFro8Unl13Zjgy+dQgOKnCC2J+PSuWkj8KGlP5I75RA7fc++Cq+bSl9/UAGsOE7nlBlZoMe
 PfF/sI8Y7xeeIF83xlw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150025

From: Yijie Yang <quic_yijiyang@quicinc.com>

Add the Ethernet controller node for the Talos SoC, along with its RGMII
pin configuration.

Signed-off-by: Yijie Yang <quic_yijiyang@quicinc.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
Changes since v4:
 - Rebased onto talos.dtsi.
 - Moved over the common pinctrl and MTL queue setup to talos.dtsi.
---
 arch/arm64/boot/dts/qcom/talos.dtsi | 88 +++++++++++++++++++++++++++++++++++++
 1 file changed, 88 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/talos.dtsi b/arch/arm64/boot/dts/qcom/talos.dtsi
index 1d74e459f892..a5290b16f2b4 100644
--- a/arch/arm64/boot/dts/qcom/talos.dtsi
+++ b/arch/arm64/boot/dts/qcom/talos.dtsi
@@ -696,6 +696,64 @@ soc: soc@0 {
 		#address-cells = <2>;
 		#size-cells = <2>;
 
+		ethernet: ethernet@20000 {
+			compatible = "qcom,qcs615-ethqos", "qcom,qcs404-ethqos";
+			reg = <0x0 0x00020000 0x0 0x10000>,
+			      <0x0 0x00036000 0x0 0x100>;
+			reg-names = "stmmaceth",
+				    "rgmii";
+
+			clocks = <&gcc GCC_EMAC_AXI_CLK>,
+				 <&gcc GCC_EMAC_SLV_AHB_CLK>,
+				 <&gcc GCC_EMAC_PTP_CLK>,
+				 <&gcc GCC_EMAC_RGMII_CLK>;
+			clock-names = "stmmaceth",
+				      "pclk",
+				      "ptp_ref",
+				      "rgmii";
+
+			interrupts = <GIC_SPI 660 IRQ_TYPE_LEVEL_HIGH 0>,
+				     <GIC_SPI 661 IRQ_TYPE_LEVEL_HIGH 0>;
+			interrupt-names = "macirq",
+					  "eth_lpi";
+
+			iommus = <&apps_smmu 0x1c0 0x0>;
+			power-domains = <&gcc EMAC_GDSC>;
+			resets = <&gcc GCC_EMAC_BCR>;
+
+			rx-fifo-depth = <16384>;
+			tx-fifo-depth = <20480>;
+			snps,pbl = <32>;
+			snps,tso;
+			snps,mtl-rx-config = <&mtl_rx_setup>;
+			snps,mtl-tx-config = <&mtl_tx_setup>;
+
+			status = "disabled";
+
+			mtl_rx_setup: rx-queues-config {
+				snps,rx-queues-to-use = <1>;
+				snps,rx-sched-sp;
+
+				queue0 {
+					snps,dcb-algorithm;
+					snps,map-to-dma-channel = <0x0>;
+					snps,route-up;
+					snps,priority = <0x1>;
+				};
+			};
+
+			mtl_tx_setup: tx-queues-config {
+				snps,tx-queues-to-use = <1>;
+				snps,tx-sched-wrr;
+
+				queue0 {
+					snps,weight = <0x10>;
+					snps,dcb-algorithm;
+					snps,priority = <0x0>;
+				};
+			};
+		};
+
 		gcc: clock-controller@100000 {
 			compatible = "qcom,qcs615-gcc";
 			reg = <0 0x00100000 0 0x1f0000>;
@@ -1642,6 +1700,36 @@ cci_i2c1_default: cci-i2c1-default-state {
 				bias-pull-up;
 			};
 
+			ethernet_default: ethernet-default-state {
+				mdc-pins {
+					pins = "gpio113";
+					function = "rgmii";
+					bias-pull-up;
+				};
+
+				mdio-pins {
+					pins = "gpio114";
+					function = "rgmii";
+					bias-pull-up;
+				};
+
+				rgmii-rx-pins {
+					pins = "gpio81", "gpio82", "gpio83", "gpio102",
+					       "gpio103", "gpio112";
+					function = "rgmii";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				rgmii-tx-pins {
+					pins = "gpio92", "gpio93", "gpio94", "gpio95",
+					       "gpio96", "gpio97";
+					function = "rgmii";
+					drive-strength = <16>;
+					bias-pull-up;
+				};
+			};
+
 			qspi_cs0: qspi-cs0-state {
 				pins = "gpio44";
 				function = "qspi";

-- 
2.34.1

