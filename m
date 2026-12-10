Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900105;
	b=zkFTBPH3MwKs2SgaYsASf9nOqtt+6eGCJ6tU8hKBpzhMhuXKW5f99aPIYD5PbEsLctjq
	 nSqQfmIjquv3gUtThcKmFEeX2ZMlQtSinGghkywBdTGyT89jd2VO3i1gBUJRuqxt39wxF
	 qDtpyQUCIRCJe3FzLPHbKjdcVQnilH89Fc4O9wx5GYEYZ1zdZyQG1oS5SpYGaCkS0pAUc
	 So6933i8AyzpacjIbb1tRKmDy5K3rMMScdczURmEHaVU2wd4c5FPuqu/m2/P8Df66p5cT
	 6teQZ6IyudVemlE+Kg/3pmjUylB6nIBao+S9iB8cg4U/PUNPRIvwEua2AQz9bEa6BXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900105;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=B18ktfv/B1uKQtpHnnYWNx6QhTcbRqXmSB+XWWEL0IA=;
	b=VuGdUiczvGz+v81gY/3Wyiid5stt5yhPiGwNluMaqgHv40V0UeewEtvh5F+hsvBOizUR
	 TEyKTks/ax6Fh2P2tfnTU3dKRN04SlkljheQCYz1KkDbSKuCfLdbSJ0j9gbWnmrFfoE7O
	 KmS83+m4vE0JTe3nJl4+RX3KrnRjvm7/nHLvg7sDNlLAC+Fjv5eWra+c3y1VIlm0z4yGG
	 Z5BtU/USuO3bjYjh538tFk5MIWPTTbFqr5hHO7X3rpbmIsCHVAeybO9yv+EJIySait0eu
	 RTPn47obSeujPV0FBK6naVdiiH+wQni6vzir4WrZ9tNt16/doCO/xnE9Vx8IszW+fyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IhUz+Dp1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NmMawTcn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72527606A32F
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:55:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72527606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IhUz+Dp1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NmMawTcn
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7NsCq098037
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:55:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=B18ktfv/B1u
	KQtpHnnYWNx6QhTcbRqXmSB+XWWEL0IA=; b=IhUz+Dp1PEaV6glFt8MlwitfCOl
	s3GX+zMLmtychMqPvou9kuSc4rcZPuku8nRLTlajXdiFHsT7sWSObI1ZMlh0XK6+
	UxyTruhnPe+H2ymjdrKEFV2FZu6nDyQC1RVLxKpu5Ay+MO0J4ZUCN8E6tRvqz0Jn
	cl+Ea+dH+1aI/kZ9DZ+B81vaDJC9Wf/tuYPfZxIXG/qIasPGaGzRjK2qnrhixPPl
	V7Akc/+B/N7QKfiuw7HyJe59KMXOrCaLTscATXUw0QqPwfU5GOyg8+HeRYGUKU2o
	gApRDNrgZYKhNsdfssIvdSMzVspmVm/IU+nsjsdxiUD0TStJvf/gPWoHLpA==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnggtvw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:55:04 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd652c0385bso1276638a12.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 02:55:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900103; x=1797504903; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B18ktfv/B1uKQtpHnnYWNx6QhTcbRqXmSB+XWWEL0IA=;
        b=NmMawTcnVN/Hi1h3mOyzHkyJrVQZ81KEpn9WXRMIbtCUeZwFOFsVXodztDF8HI/cpY
         byHIdFSgYDVNOjGcXmeTi8DPem6xW1xmzqsSp401Z/VQhISU6lm5GDb4JnX9TF3Q6N5H
         gObLS00HfhN6v3ZZbnh9oSb+EzFbSbiJDEb5n3dIaOFNoWTmmU1dGgyR5pukPxtdhJjh
         yw2zsQhog6YKUxEyrBWgI+fhTCaZEw2AT/BR4Nx+awFfjkwpu+Lv42HTIJWV9/m4OuxP
         VqIcvJ6IqZJgqITfiIiikTWsh7qnQsJ4o789tNy/GGtCBAwjYtbVy4yoCb8WBRzLWXPT
         57OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900103; x=1797504903;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B18ktfv/B1uKQtpHnnYWNx6QhTcbRqXmSB+XWWEL0IA=;
        b=tdX/WV+sbzSYCOkQaEqZGf7UXeItACx6FgXIcE8EAJtAk42B6wk+hdkx8WnedseWS8
         Lkc6GqPJ3+1fKi1qavgMjXVL3xF+h78z8sxTezBYjPcorsxkSOmdywCSKX28D98Ip+XT
         97EFXC6ZflZwFyvrfoBbwDQbXisDgolAWl6zkzeMNA+in0VEsfKf13PflXQys/JxfPec
         mU3zf0JyTAqmUtAVOQVaVxdN+crkRvKwpS/qXqclotV3yQf04AEGvvunbgb/fpXq1Fyg
         V9V4Qu5B7Xcma29us1b/UJfNf/D/2I1pOBSlqZHPHbN05ZVI4F/6T5Sqd96bs+oyjUtu
         tSlw==
X-Forwarded-Encrypted: i=1; AL+hErEdQJ3drQEdfEjKgKhq9VzgKWl8ndodgvthY2uTZOSctldBzJ/NKXZO54QJcU+IZxCjWD1S4QF7o4VK@vger.kernel.org
X-Gm-Message-State: AB4q+uELYBM/XfxK87rrMj/ezV2GBFnpXFlBXG0WZzbJbXGQll88GiQs
	VIJjj+xu0lSUFFWwMEMZAl4VZ2zK8pp/1vwrhfD6YGeWLNG9ysi2xrm9TYRk0TCPumBoIUhoN3M
	2b0zjHf/DYFKRFtKOAFBHoD4o+S0qACJomIqBhg8Rpx38P18mRMOqaNsuMxL8mP5E
X-Gm-Gg: AZFdTZdvL5eJmbQojrbIkJTwULDihrv7N/Buam4BYdSNcXHJCpVS9WztE0e78yFKHWW
	bFFih/swMJphYOWD98HXnbCX3YptkjtxrI2GML0lnPovDTa3+/M+ALCGhK5xZ2SJVIwF/ilobty
	TsE+uCNScCBhQSeDQNVmAqmX4b7ztZZn7z15ALsPfLCpULmfcWqtDWYGFrUfUUb9EBYPIJEmYRf
	wOCZ+kU7Td+gg+PEcNJhN6UKvosuQFx6XowRyasaZLCha7eWySHs2ij+yJG6WEDSUlypYKS7WFF
	QIY9D4fZAporWgB/hT6c37St25ZSsOnfjzXh4Yn+t2PERL4UJGL2FwcWtO6RaHIYORH62jWu7Hz
	SHs52yr0DWAX0fWuempQbGoyoVb26Y37P0dykxjkDWAp/GJZ8JACKc0G0K29yDwpFE7pgsoj/Nz
	iwNrtDSC/4
X-Received: by 2002:a17:90b:1c05:b0:3b3:b71e:b2f3 with SMTP id 98e67ed59e1d1-3b86f731b5amr6290575a91.45.1796900102936;
        Thu, 10 Dec 2026 02:55:02 -0800 (PST)
X-Received: by 2002:a17:90b:1c05:b0:3b3:b71e:b2f3 with SMTP id 98e67ed59e1d1-3b86f731b5amr6290564a91.45.1796900102450;
        Thu, 10 Dec 2026 02:55:02 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17474d865sm3334365a12.24.2026.12.10.02.54.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:55:02 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
To: andersson@kernel.org, dmitry.baryshkov@oss.qualcomm.com,
        konradybcio@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, mani@kernel.org, tingwei@codeaurora.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, sarthak.garg@oss.qualcomm.com,
        pradeep.pragallapati@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        shiraz.hashim@oss.qualcomm.com, monish.chunara@oss.qualcomm.com,
        ppareek@qti.qualcomm.com
Subject: [PATCH V3 3/3] arm64: dts: qcom: lemans-evk: Add SDHCI support for eMMC via overlay
Date: Thu, 10 Dec 2026 16:24:28 +0530
Message-Id: <20261210105428.1539374-4-monish.chunara@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210105428.1539374-1-monish.chunara@oss.qualcomm.com>
References: <20261210105428.1539374-1-monish.chunara@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: HP9jwHxE_7cwbaxvaK-Um_vuXDGoHE1e
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX/H6YCHngRUg5
 bKz9QGFhVfp7e6Gw6MGfKIppF1LDJTotHP496D0N4ldWcu8f72isGO7NMEHIpboNFaW6rd3syXG
 STuZ9eIdK2+PF/+Zt369OEiUWHbsBioeny8VUb8jL0lUOeX+S9aR7CrXUxzpt7xqbZf1GsBg4eU
 CoKCRDDQjFBZPiGlHwUWRTmxFlqBAQLCbD1fCuPmic+7YV44oUAu/2Q/imgAKA2ir+157oEQnKf
 EcM2OP6nMFQvur73qe15RuY7ENfiuihL5bsT9FvVMRLk2SQ5xOzMfpmwh7/+Nom5Cg7ZCH7+vr5
 AaVEIszSGduTUIM+cLick9XUYM/IinQjB7Z+Ixxzr6QjA9qvrzWpjeCm5VJzvLmNgYlZ6/z8dAU
 RbvNsTtVv25q9VGFfSdK9FYAfap429KrPxHQvokwpyRNNDF8qfAYygnaXo3eTD+fplUukTMDl81
 1Dwhy4ejMFRRcfwL82w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX3pvXS2MGANmL
 4S6W6rhBLn7dZgbrGO7+U85h4IMgQPYUEh66EG2WIIZejQYSbS2IEJ1ylH33/aGvKjl/QLN4KAN
 uhiQDu5SnUvLEFNVc9P6//LuBSZmX5M=
X-Proofpoint-GUID: HP9jwHxE_7cwbaxvaK-Um_vuXDGoHE1e
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1a8508 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=ikLaPbefIRsjlPRXh0kA:9 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100043

The lemans EVK board also supports eMMC as a storage option. Add a
dedicated device tree overlay to enable the SDHC controller for eMMC so
that it can be selected dynamically based on the board configuration.

Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile             |  4 ++
 arch/arm64/boot/dts/qcom/lemans-evk-emmc.dtso | 39 +++++++++++++++++++
 2 files changed, 43 insertions(+)
 create mode 100644 arch/arm64/boot/dts/qcom/lemans-evk-emmc.dtso

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 5db3e55129bc..8f6bb1f3eb30 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -73,6 +73,10 @@ dtb-$(CONFIG_ARCH_QCOM)	+= kaanapali-xiaomi-nezha-cn.dtb kaanapali-xiaomi-nezha-
 dtb-$(CONFIG_ARCH_QCOM)	+= kalambo-crd.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= lemans-evk.dtb
 
+lemans-evk-emmc-dtbs := lemans-evk.dtb lemans-evk-emmc.dtbo
+dtb-$(CONFIG_ARCH_QCOM) += lemans-evk-emmc.dtb
+dtb-$(CONFIG_ARCH_QCOM) += lemans-evk-emmc.dtbo
+
 lemans-evk-sd-card-dtbs := lemans-evk.dtb lemans-evk-sd-card.dtbo
 dtb-$(CONFIG_ARCH_QCOM) += lemans-evk-sd-card.dtb
 dtb-$(CONFIG_ARCH_QCOM) += lemans-evk-sd-card.dtbo
diff --git a/arch/arm64/boot/dts/qcom/lemans-evk-emmc.dtso b/arch/arm64/boot/dts/qcom/lemans-evk-emmc.dtso
new file mode 100644
index 000000000000..5c514f86132a
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/lemans-evk-emmc.dtso
@@ -0,0 +1,39 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+/plugin/;
+
+&sdhc {
+	vmmc-supply = <&vreg_l8c>;
+	vqmmc-supply = <&vreg_s4a>;
+
+	pinctrl-0 = <&sdc_default>, <&sdc_rclk>;
+	pinctrl-1 = <&sdc_sleep>, <&sdc_rclk_sleep>;
+	pinctrl-names = "default", "sleep";
+
+	qcom,dll-config = <0x000f64ec>;
+	max-frequency = <50000000>;
+
+	bus-width = <8>;
+	non-removable;
+	supports-cqe;
+	no-sd;
+	no-sdio;
+
+	status = "okay";
+};
+
+&tlmm {
+	sdc_rclk: sdc1-rclk-state {
+		pins = "sdc1_rclk";
+		bias-pull-down;
+	};
+
+	sdc_rclk_sleep: sdc1-rclk-sleep-state {
+		pins = "sdc1_rclk";
+		bias-bus-hold;
+	};
+};
-- 
2.34.1

