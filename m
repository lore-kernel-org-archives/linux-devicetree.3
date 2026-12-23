Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985111;
	b=lE5nFyNq3W7L2IB/fY/pteyRfJ7uCGVeXZGvpwzwvsEuaH6hMtD4uGQzQ26kmpJWvBvF
	 0YBPFO3Xnsju0ShuehvpmzDi+hNDdI7Bgkbqb5G6N1uyJizAfRedUh8xSHv5XoJXOzfJD
	 J/PRe5sm1eVwBgg/tIsfvXYAqL+izAfVXqosVsBWtL6rfDRufD2IH+lYj/LJctREzBbR/
	 GWzfgeHha3EsrMophKtSbOgBGriCACUMPPUbOaI/P3Gzh9SEOWgTxzyfE4l1JAiJt4iLJ
	 lZqWS9qdSWhXPeFeV8Ni+ydkqngCtFxu01ubVwG+zoBwwpflYxhCSof3jh/l+LCDrlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985111;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=h7iS9JBj703d1Xk1PW9qhCMZjQ9fm6lqOTLVCbLXmOc=;
	b=IzO7xA4LzWonAolIzgqowGjIVkuim1xrCoLuGiO/u+PMl3Pg2sAKaZKXyTdInQ9wV3/g
	 oNlkmU/avNGkRCc4/Wm9VJMEadlclMH5m95ZNeJEwdUozkxUE4eRXA56cAuaSab00oCIM
	 V7EQb1ZWqm6ULJPejTAYP+w70khr1yM/voqlmn3djqdAsxsfi2S/ihTxibIBEAGg457Vv
	 rAoxBJPBFElkK98ffS2swDSn8E9pYCJSTyZwUJZuahfYjILheOaIWYp0YFgLqZyppphiG
	 a/4FpRRoXzfqXdIHs9JiEMPefPJrYKsK/D3LnhdNQiPmcjFCmNoRjv7W1DMoyE+TMFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LcSLDHhn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aMkYsysr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D0BA606A337
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:18:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D0BA606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LcSLDHhn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aMkYsysr
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKbM7T135427
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:18:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	h7iS9JBj703d1Xk1PW9qhCMZjQ9fm6lqOTLVCbLXmOc=; b=LcSLDHhnaMBgfEa8
	SZbxySl7DnAJICRZi4Ro1BL/gOV4RNsr0f2s73xQJUfFpZi1M8VQe5XjNu+FbLBK
	516UbtPVKU9dsUQMM5MTvLnKtGILowKUoIpk4xeUDVmrIRMUzMxOOGvhb40O8t+/
	ufPD1Y6nHK8Ajq8DPuKY8eY15rp8UXB7jS1H8pe8y7awkq3Lmn7HBy0CuEqL/TVs
	jpCfVZmFuOczLH7vraMgiLji4smwYsYypXJe3PiSNZsyXYk9/mgzIYWREeUvrdnD
	TO91hs4N3kHKQDkI/RkjaMwsJBYPOooJJ4iX8ePchAzIZ+8qS/5db0V4ogAWpWyu
	6cXTzQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujb1r1v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:18:30 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9531089004bso239553685a.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 16:18:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985110; x=1798589910; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h7iS9JBj703d1Xk1PW9qhCMZjQ9fm6lqOTLVCbLXmOc=;
        b=aMkYsysrDxT14wZyvvb8jj6wymHihUanvoq3Mv3xoaTpCbQwl+l1TWT+bQOMkU6ilr
         5N4ykMJDwCawuUQ/AgepLtT3Ba/xw6UbqsbVureALTu0vjwc8oC/kL1DLhjEArw76O+S
         GBksG/fqqOPt+67NOKEr1iF09uSrbWjn71KvcytVkDHsEVFRobhpBWQABiwpgSW4Xm49
         W6mZV2Je2K6ToNM3xBr03sWMD90b6EMtI5EJSgnyDqnCW3gM6/y7T2Sjpyyo/GUeLU5U
         wl4LI8i4jVD3gB+lb3f3H8tk8o+c5mqh+yWEwhkScYwOApnJfslFxaHBDPgtQvheEjN9
         JVCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985110; x=1798589910;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h7iS9JBj703d1Xk1PW9qhCMZjQ9fm6lqOTLVCbLXmOc=;
        b=XX7Lw2XUBodITQ4KH2J26loTAJv71QWaH3Ai8kxrZj3yfFxyZ3Q4xr6MoV5o0l9qzP
         Zqdp7Yhurkf09JyRAS1+d0t2GbPDeQO9/uf5RNRj0g9DrA6WsbbdF501OGvaGKSsmBuz
         6Y55g3cwguBr5V3kWkazfu63/8Qt+jFu9PQc1V0FS+AhLIf3gBE0z6XqaNdyCiMZQJ8H
         wURKBZjrO7J+n4nDTDR08DawggE0TiHechbTiAw2bbZ0wOxRHpYdGlWrCyeRAUrzrY4o
         GFBkDEIYs+6h1iRPQAxH7xXnYQqTTOSHM9bnlp2qOcMcqmda2DDTpE4d1cDQtM4LOj2z
         CnrA==
X-Forwarded-Encrypted: i=1; AL+hErFpz/4h3mv8qVZjSdijzLsRQAdHRve1Tm8WS9UDoYkDrQ56ZOmnG1Z3uwHL33v4vNJq3kfAritIpf0K@vger.kernel.org
X-Gm-Message-State: AB4q+uF1uaY/PdGejT47PwkLz19xsoRy4NthTivP3tT1X3wT87fyYD0m
	2ledc7WNMqf/L0O3jDi4nE9LTMPdiIceaY/swGPZWA6zFJx4G3mSxJ/iUJAdtMMT8gLodEA4u2Y
	WyHMGUp7ZoZVAHDTNRfi7zcfNwwIeh3F/OdDg8sLkNn9W8d68U/zzLHE3Wp3bmBiI
X-Gm-Gg: AZFdTZejVVGfl6jPigkc9hWYAX+btOUYGfepDeT4/ak/p9gS1bqUgfuy7VZQi8pneBf
	bTWTUBj20BubC1cw4e5JP2Nn3DOgBJ19WCo8Kp2/H2tp958S+txF6ieVtf+JW0y7kSO/aGl6Ab0
	HyaivRzv/hweV/KM684IXjuGwz3FTv0/Lh7UHiYrsqq0cUCbbZEq6vnmXP0/u/84HgrxZTVfrf7
	t4RT2HBEm6UAPpcUumBu/lKD0624GrbptF0NF0QVUCRn5b006bzQHkXfUrgW6j0+bwJsVIlhzcU
	6K+WE2pA+5ZpQNstZcYEil7dNxtLxRBXphGAzjtUdj/xH7fTq718NpjHphHyVgyza4Kd58KCaRg
	9u7CDWwdaD7tVv5ieKo0zRsZj+7Pd6L/HG7LTaFOgehg2sf6mjbDK02fQy7kN+oVDILLThBEIOp
	neOBNDRubF/fMAO/+rO9DAthNMKAtALHlbeoPZpq7kR5tgfiONyV7+T81pV9jIDhGBwdWsAWRq
X-Received: by 2002:a05:620a:28d4:b0:953:7f8f:94c6 with SMTP id af79cd13be357-955a15b8af8mr901278485a.13.1797985109559;
        Tue, 22 Dec 2026 16:18:29 -0800 (PST)
X-Received: by 2002:a05:620a:28d4:b0:953:7f8f:94c6 with SMTP id af79cd13be357-955a15b8af8mr901273185a.13.1797985109023;
        Tue, 22 Dec 2026 16:18:29 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:18:26 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:13 +0200
Subject: [PATCH v3 19/19] ARM: dts: qcom: msm8974: add the IOMMUs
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261223-msm8974-iommu-upstream-v3-19-4a3c5e71e61f@oss.qualcomm.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3922;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=RS26wH/cTtet5PWraTdbTnOFnS0yNR6n13kYbT+TtiQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxMHRPNtkYs+BhiPMXZG6ZniijMZp/WGN2u/O
 ivitroZG+CJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTBwAKCRCLPIo+Aiko
 1b4HB/97BRfWEf85pJTU4FPGEqmn8KjV8WsUGP2Zqg+n7oVApMTc0K6FsI2XRZ50bSOGfd7X7AQ
 3A68YELNQOKpha9yPg2dugIBboZj+lARYApXcipEbq/tZfGYsqZRl9/2C32F7b5UWR7Ik/HdVsI
 Hf5BUK47v9qXjokbxxM+t+NzgggoN98M6tk27DNeQZbV4mNvFCXcwzgxAVdgCymVzmemYdHHfcd
 XICf1zFkcpS6ixXhmyj5i5KuHoW4rLOCj+Y5qIOmQaeslUV5TgFPwmC746QrQgLw61fsvXWipqm
 v6A0vxuupipAcsc5OW6ghr5rYjDxp9wRRvH9m/LIwtuhai+Y
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: GG2n-aoC_ffHc6WclQUGGxelNFij0ivH
X-Proofpoint-ORIG-GUID: GG2n-aoC_ffHc6WclQUGGxelNFij0ivH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX4PR5BprK054d
 1uHG4I8HwtABcELU+b9bf0NGKi4kGXs3HtbAJEN0Z55kfAylJsBo5NR2f4WYsuIODZD6ZmugIPB
 7ykqFYnzcVaWBHrULUU1JR7+RRPt1QE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX8WauCn+LLkBt
 4EB5gDzOy5Brv4NDVVClIpSyroHgecHltYL+vq9BcezMxsnso5sqOIoRje7a/RHOdznecRBkPqv
 +ZRp6uVrSPnq3ntPFryXFrG7CMrruNq32ekunWdJd8fxAHyTqG3oWANZ/XvJGJtx3cNvf24CnXK
 MzZL0zhczyWEFA4+uIIZbJa3NBCWRu0fvhJr7Oo/s5NvtFv63/DjDRjxD7w1PON8/AwWR7w5sPv
 8+uZlz4Sm38He10QQ1gQRrqtE8UPfWPjM4fPeWk4lJqTnyBhlTsk0g8FzlVi93bufvy9XzOL2fH
 0+R4xbNMA7sWNqAzB4i3i/XtGUXlBcdPxJjqnNHGXe24e9+/ekSYFB9WkWl9iBd0iBPa+IvSdA0
 Geaer8VHn1eg8kCUEGkl2HxOfUF6ZN9bjoyTsxGTcI62e04SqmSIitDjaKqasbJEyfy9skddg2K
 SWPgfVPs6yvVAtZkoOg==
X-Authority-Analysis: v=2.4 cv=KKrPn1Fo c=1 sm=1 tr=0 ts=6b2b1356 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=5oyyMpkzxQLgYe2Amf8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 malwarescore=0 suspectscore=0
 impostorscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230000

Since the switch to DRM_GPUVM the drm/msm driver can't work without the
IOMMU, breaking display and GPU support on MSM8974 (and MSM8226).

Describe the IOMMU instances and point the GPU and the MDP at theirs.
The display and Venus IOMMUs are TZ-secured and follow the MSM8916
qcom_iommu convention: ranges points at the context bank array
(base + 0x8000) so that context node offsets equal the context bank
indices. The GPU SMMU is OS-managed and is described as an arm-smmu
instance.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 74 +++++++++++++++++++++++++++++++-
 1 file changed, 73 insertions(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
index e405cf754c57..6b50782b22d6 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
@@ -1969,6 +1969,8 @@ mdp: display-controller@fd900000 {
 				interconnects = <&mmssnoc MNOC_MAS_MDP_PORT0 &bimc BIMC_SLV_EBI_CH0>;
 				interconnect-names = "mdp0-mem";
 
+				iommus = <&mdp_iommu 0>;
+
 				ports {
 					#address-cells = <1>;
 					#size-cells = <0>;
@@ -2136,6 +2138,28 @@ mdss_dsi1_phy: phy@fd923000 {
 			};
 		};
 
+		mdp_iommu: iommu@fd928000 {
+			compatible = "qcom,msm8974-mdp-iommu";
+			reg = <0xfd928000 0x2600>;
+			#address-cells = <1>;
+			#size-cells = <1>;
+			#iommu-cells = <1>;
+			ranges = <0 0xfd930000 0x1000>;
+
+			clocks = <&mmcc MDSS_AHB_CLK>,
+				 <&mmcc MDSS_AXI_CLK>;
+			clock-names = "iface", "bus";
+			power-domains = <&mmcc MDSS_GDSC>;
+			qcom,iommu-secure-id = <1>;
+
+			/* MDP_0 */
+			iommu-ctx@0 {
+				compatible = "qcom,msm-iommu-v1-ns";
+				reg = <0x0 0x1000>;
+				interrupts = <GIC_SPI 47 IRQ_TYPE_LEVEL_HIGH>;
+			};
+		};
+
 		cci: cci@fda0c000 {
 			compatible = "qcom,msm8974-cci";
 			#address-cells = <1>;
@@ -2191,7 +2215,7 @@ gpu: gpu@fdb00000 {
 					<&ocmemnoc OCMEM_VNOC_MAS_GFX3D &ocmemnoc OCMEM_SLV_OCMEM>;
 			interconnect-names = "gfx-mem", "ocmem";
 
-			// iommus = <&gpu_iommu 0>;
+			iommus = <&gpu_iommu 0>;
 
 			status = "disabled";
 
@@ -2212,6 +2236,54 @@ opp-27000000 {
 			};
 		};
 
+		gpu_iommu: iommu@fdb10000 {
+			compatible = "qcom,msm8974-gpu-smmu", "arm,smmu-v1";
+			reg = <0xfdb10000 0x10000>;
+			#iommu-cells = <1>;
+			#global-interrupts = <2>;
+			/* context faults are signalled on context interrupt 1 only */
+			interrupts = <GIC_SPI 229 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 231 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 241 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 241 IRQ_TYPE_LEVEL_HIGH>;
+
+			clocks = <&mmcc OXILICX_AHB_CLK>,
+				 <&mmcc OXILICX_AXI_CLK>,
+				 <&mmcc OXILI_GFX3D_CLK>;
+			clock-names = "iface", "bus", "tbu";
+			power-domains = <&mmcc OXILICX_GDSC>;
+		};
+
+		venus_iommu: iommu@fdc84000 {
+			compatible = "qcom,msm8974-venus-iommu";
+			reg = <0xfdc84000 0x2600>;
+			#address-cells = <1>;
+			#size-cells = <1>;
+			#iommu-cells = <1>;
+			ranges = <0 0xfdc8c000 0x3000>;
+
+			clocks = <&mmcc VENUS0_AHB_CLK>,
+				 <&mmcc VENUS0_AXI_CLK>,
+				 <&mmcc VENUS0_VCODEC0_CLK>;
+			clock-names = "iface", "bus", "tbu";
+			power-domains = <&mmcc VENUS0_GDSC>;
+			qcom,iommu-secure-id = <0>;
+
+			/* VENUS_NS */
+			iommu-ctx@0 {
+				compatible = "qcom,msm-iommu-v1-ns";
+				reg = <0x0 0x1000>;
+				interrupts = <GIC_SPI 42 IRQ_TYPE_LEVEL_HIGH>;
+			};
+
+			/* VENUS_FW */
+			iommu-ctx@2000 {
+				compatible = "qcom,msm-iommu-v1-sec";
+				reg = <0x2000 0x1000>;
+				interrupts = <GIC_SPI 42 IRQ_TYPE_LEVEL_HIGH>;
+			};
+		};
+
 		sram@fdd00000 {
 			compatible = "qcom,msm8974-ocmem";
 			reg = <0xfdd00000 0x2000>,

-- 
2.47.3

