Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482035;
	b=31aMFGvzyNHYNzz27UGxdSwrqkKrfWYYf1+GM3RushjYTs467A//HYK6AYTwOfPuqn6n
	 8oLiRrLyxpvrE9mUy8rMLkRksm5LoJlnktiWO9Tf2T/LBJPf/CXP8BLx3CSVI9Dg0FSGT
	 NLeP4mnaI2U78XN13W7WF+QADUx+6zOB9dmxzRS47m+y90qG6MED9gCMugRNaiAN6qxcL
	 fjPhLGbaOFyKsMg+Fz7W0iGtiOHtx4+UHTVZ+oGISttAZeRIZMQqyY3WvlpxdZ5kFO06C
	 In1aw1i22FnAu8JwbmmOlNYzfEWnHhhM1u2wdEWGhbQQ+vQ0ImW/XyEe6wL8YW9G4mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482035;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bWDSGyRQvh8zzs1sEUWtYXLN2I25wosfLsbZv46PdNc=;
	b=vJyFn6y+CwDUcnCxQEa4zkJdaUPNoJZwWV7UtFnFRaVBIQ11kfE+FszJhHgWKv5qOPN/
	 W452h9PIXj8/CPi6ueZKn7r5vD/kkccGFHAh/535zVFydGB0mME7IW6GOBGSBTqCyZDno
	 fKuQdRK7Jw6WYOnOjkJuDOorKxx0b+UUmXXFBuZrVwkt6iqdvvS73bt7+tUduTgcqNDMA
	 na0zZU+HHQKGSs11xCsz4iJemBJupEQvwBiIhjHsIhL536GosQsmjsO9Cqv7MO2rTGNSW
	 C//WQBXPT7qyNhW/oiIQ7W7fx5pWBBRvzk8trEdbKHjw8buZg4nZSDWniLSuoJrCJkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ba8knErv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iYfA4p6e;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CAC3606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 18:20:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CAC3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ba8knErv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iYfA4p6e
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSH6laZ2602062
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 18:20:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=bWDSGyRQvh8zzs1sEUWtYX
	LN2I25wosfLsbZv46PdNc=; b=ba8knErvIistXPL4x9uDV1B/HxNVwjB6qs9GAr
	rL1qNoad8pUT6MLo/1Moy3wm3oaLmDVcW2QkQj12OLx3JLV/f6amcGT0rAD3kIkF
	k8Hf3PunK8MKwq3iAtQxuC29lPYciT7SN61Rmfafw+jQH+U5NvXauDiRsdMqrvtG
	8Q+069oz/GSqlf86yiV7DuLZwQV6YbsaobD/RiJN0mkTUo5GscDrwgq6ObYMbZb4
	iRMbBE2IXW1yQe8yw9PRLv7ieI6XqvjTdFtrWezwcJC4UvFWNfsMcoXK/g4Yk6A+
	Bl1olb7yO9ozBdq79n50cUA7XQV/vW9UjP2ny1oyk2jaC6hg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuvs06qb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 18:20:33 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f79999c4dfso8433455ad.0
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 10:20:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798482033; x=1799086833; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bWDSGyRQvh8zzs1sEUWtYXLN2I25wosfLsbZv46PdNc=;
        b=iYfA4p6ejlgSdQlQAfK9ZIwg3ppw1Gxst+3djaZtSq7Ezil00p43oVHJpv9BoVPB1j
         KyjH8fnPkhCsoP5oaxQPWVf0vMPok1g1UfxZcFShp8gwQgFRR1ty+21zO8Ixghhrg4D3
         faRWvOb7WBGFUgIKQF0HT2mM068RkIO3niX602wLjCHPa6YlZ9xwPn6HyiYO0PDJi7m0
         +qrmb++rr9fXBdAx7BJdMFrDBslbYBcrAv1Vl4AQV7H7iMOP1/yYh0N9qSzt8TA+gvdr
         KFS9af5u70bE5xLUN90DIzXMm8lgh8ZNF4ccy+QpG6SLeYkDEFctshG5dsNm9Ame+dql
         t7Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798482033; x=1799086833;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=bWDSGyRQvh8zzs1sEUWtYXLN2I25wosfLsbZv46PdNc=;
        b=YK8mqhyjbsMAFAA6ijmbfamMjjfKj0RhjuUJ3W0PycpJZLNN10wfB8ifaCCvT2SEdE
         ZMu4A9OiDLXHIxGG2WbFL/jcBFvHzkyK+X9xoKV+Sn3nDQdsxd5rHtWbMc5vvgR98b7F
         mCwFa7deBB2+qdZy8MlZiXtzTvAVu8y/8v1D9JuRZalWMBXM+zQB0S5cP46dPK6FxBFo
         qKa5jpQFj4d6X6LHhO5igqOZg00tNnbOoc/EKbD689ftosjtJ5breQnq5aRkX4LPjKvY
         Gg2Nj/nIQ39bRtRT7hQGaqH5rtHtC0AVCHv21RMXdE6EM5Qz5cxvQIq3jdsJ+5BVneIb
         STow==
X-Forwarded-Encrypted: i=1; AL+hErEgQVQr+EK4fxce5ppEC36X3Nxc0JR5l9IpOAzclMnlRTQa9YlH/bRXCJjPsGJ1ebGbXCepNbI4vDtb@vger.kernel.org
X-Gm-Message-State: AB4q+uGBRPoq7reOS65it3M5vix6Za1dcR9vVlYNshMubcs1Axm+fYs6
	Qc4zSSI+FUn5J1R0PYcFgA6KU8NpuhmHOqe5SO0AyBJRwG0vT/GJiFFVvq5hVWU6MDKqgSPo9en
	WdzxE5gsDsat3G+S4GXoVD9+tMEytwBGdVlA1jLPWr1SPSGgAFfxL5/YrWJ0v14WydQk0Qkar
X-Gm-Gg: AZFdTZe+k9ND+Kaa1D4UoLJ9OXVbOXY8iwUjd3OJo5G+MK91ocTNU2zaQNlYuDmagNP
	3A4gX0plERPt+sntZVLrpGXlMgLgxFNa+nh8+UVzBVKx6kvBh54mHdbcqSEw3ewwTLDbjUCs4bL
	0p9HfCC+M5cfdN+OgXmWHW4LzfZh9FyPjmBE56dLJ8jOvPbYyc6Xgv259hF/3f7zqpt81KS6iB6
	xoHWvMnXxxJQet+hZILCbnWNsvhAq1nG+cVY+MI652KsvyD7O0jfvbvQdGFfvdJMInyTCZx7zNg
	7kEFDdUARbytng41ePU1UcaCJ4xKTYZBrhuSqhQMbYIt/HM/RpHejA/X7R+Hpq+C1Sh2azKCxvT
	mimki5S6gYYYwZZ896obnXRgDG4GfaZWLkYs5T6RsNQ2ThaZ4/0YLFGAZisdDVhiIcfcCgPYAEd
	SkixlFZvRckpyi8sQ6cJUMZLYmZQz2ADVOBLmsr6aZTFuWSrL7pUJQfbe7/RGzRlR/Lmn+nXVWV
	Xw/k1KWeEQOlPOhNOLAKtabIgD1c4UOqWsb1y4=
X-Received: by 2002:a17:902:e811:b0:2ef:ee1a:1383 with SMTP id d9443c01a7336-2f7722fc662mr281481175ad.3.1798482032918;
        Mon, 28 Dec 2026 10:20:32 -0800 (PST)
X-Received: by 2002:a17:902:e811:b0:2ef:ee1a:1383 with SMTP id d9443c01a7336-2f7722fc662mr281480885ad.3.1798482032378;
        Mon, 28 Dec 2026 10:20:32 -0800 (PST)
Received: from hu-vishsain-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm188610165ad.2.2026.12.28.10.20.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 10:20:31 -0800 (PST)
From: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 23:50:23 +0530
Subject: [PATCH v3] arm64: dts: qcom: eliza-evk: Enable DisplayPort over
 USB Type-C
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
Message-Id: <20261228-eliza_evk_display-v3-1-a9aa66ef2eb3@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAGaoMmsC/33NwQ6CMAyA4VchOzvCCgz05HsYQxpWZBEYbrqIh
 Hd3cPJAvDT5m/TrzBxZTY6doplZ8tppM4RIDxGrWxxuxLUKzSABKQTknDr9wYr8vVLajR1OXEC
 ZY6MSCRmxcDdaavR7My/X0K12T2On7YUX6/af5gUXvCgxl6o5FgjybJyLHy/satP3cRhsRT38Q
 sUeBDzhlAGkMs0Qod6BlmX5AokkziUCAQAA
X-Change-ID: 20261125-eliza_evk_display-1285afd0624e
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        venkata.valluru@oss.qualcomm.com,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Vishnu Saini <vishnu.saini@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798482028; l=3844;
 i=vishnu.saini@oss.qualcomm.com; s=20251113; h=from:subject:message-id;
 bh=SYrlP3zFKmnewOVnhEKiU3IkxkXoyugevepZ5DLfEck=;
 b=jvxpal5xnWzF4mUcEyj8rabVzJpluIo6u8JNcqHY2L6hLrbSJbPnGsKfm1s05iP9LXY9OPa/A
 1lANZrvYBVzCLfKtTKfNv8YzK8GDRJWUI6TqlvgQhww95sGxhU/ddOU
X-Developer-Key: i=vishnu.saini@oss.qualcomm.com; a=ed25519;
 pk=8hlXlF8j/3GeOaDK3w2LYhkv9FanCQru0c7kRH/It7k=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA3MSBTYWx0ZWRfX1ujp+mdf0K/8
 qpR9HcvsQnsjkArMFf4si5mheZm3M2CWVH/agLy0bIbA5fjk1TrHdqXlKjiPAZhj9uPUA/v/2od
 4CJ2/tS1CIF0AjQBMcYWBk/sHa8JGA0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA3MSBTYWx0ZWRfX1OVr87/GsBcr
 LHLSd42zYuPN7Lp2TcfFhtllhnpJSusDCL1w0XL/yFFcs50xGU5JBh5bMLxbi/cug83Rz+FK8WQ
 tPJwowJtyDNLboWqb/lXh/FkPALFV0ug73Uvdc7lympXNK/waRx5NGIuyNIWIXFRD5Rkz9mzNii
 c4PUTIaJmqHQUYekqGLvMavlNnKpQ+JubEvdfFdpoytSR3jJtJbJLMpfKMR6tkK/F+4pvvcLybY
 0x0lx5TWbu3aWpWIoU7GI/bBzpZ7hlF1koTSA+NuQBvtMTUhI3IgEV6bmip2hCNcWbl+tSj1YFb
 WAlDlBi9y1VGNUoPnTV5+pMa3pEeMUaMUXzpMZSvKHFLn5gSXMzpcU3PgZCYJyPVmkDlB8VX2yT
 EqZsjJTdnI+Gh/l48ohdx+oIKP+nuVQ/IFRySr+4GwACkKw4DFXPqwQzeFm85DvdwkLRPh2vdsJ
 q6jM/CTOxx52HG5lv2g==
X-Proofpoint-GUID: --_KNiaWHEg78c0xLIgmnQXrby33O0on
X-Authority-Analysis: v=2.4 cv=fYM4WEQF c=1 sm=1 tr=0 ts=6b32a871 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=AIj_pAh4h62sHa6oVukA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: --_KNiaWHEg78c0xLIgmnQXrby33O0on
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 impostorscore=0 malwarescore=0 phishscore=0
 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280071

The EVK routes DP0 to a USB Type-C connector driven by pmic_glink.
Enable MDSS and DP0, and describe the SBU path needed for DP alt mode.

An onsemi FSUSB43L10X on the EVK board routes the DP AUX pair to the
connector. Model it as a gpio-sbu-mux, with enable on TLMM 177, select
on TLMM 178, and L17B as its supply.

Wire the pmic_glink SBU port to the mux and mark it as both a mode and
orientation switch, so AUX follows the cable orientation.

Tested with a DP sink on the Type-C port in both cable orientations.

Signed-off-by: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
---
Qualcomm Eliza EVK routes DisplayPort 0 to its USB Type-C connector
through pmic_glink. The board also uses an onsemi FSUSB43L10X
GPIO-controlled SBU mux to route the DP AUX pair according to the cable
orientation.

Enable MDSS and DP0 on Qualcomm Eliza EVK and describe the SBU mux path
needed for DisplayPort alt mode.

The SBU mux node uses a vcc-supply, which depends on the optional vcc
regulator support added to the gpio-sbu-mux driver. That driver patch is
sent separately to the USB tree:

  https://lore.kernel.org/all/20261228-gpio_sbu_vcc-v3-1-cbc0fb2e6199@oss.qualcomm.com/

Tested with a DisplayPort sink on the Type-C port in both cable
orientations.
---
Changes in v3:
- Keep label references sorted in eliza-evk.dtsi: move &mdss and
  &mdss_dp0 to their alphabetical position (Konrad).
- Split the series: drop the gpio-sbu-mux driver patch, which is sent
  separately to the USB tree (Krzysztof). This series is DT-only now.
  USB patch: https://lore.kernel.org/all/20261228-gpio_sbu_vcc-v3-1-cbc0fb2e6199@oss.qualcomm.com/
- Link to v2: https://lore.kernel.org/r/20261127-eliza_evk_display-v2-0-e4223634aa2c@oss.qualcomm.com

Changes in v2:
- Add gpio-sbu-mux support for an optional vcc regulator.
- Make it a 2 patch series: driver vcc support and Eliza EVK DT
  enablement for DP over Type-C.
- Link to v1: https://lore.kernel.org/r/20261125-eliza_evk_display-v1-1-78a56df97a26@oss.qualcomm.com
---
 arch/arm64/boot/dts/qcom/eliza-evk.dtsi | 49 +++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/eliza-evk.dtsi b/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
index 02e58a4bc91d..7b0a003df98d 100644
--- a/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
@@ -61,6 +61,35 @@ pmic_glink_ss_in: endpoint {
 						remote-endpoint = <&usb_dp_qmpphy_out>;
 					};
 				};
+
+				port@2 {
+					reg = <2>;
+
+					pmic_glink_sbu: endpoint {
+						remote-endpoint = <&sbu_mux_in>;
+					};
+				};
+			};
+		};
+	};
+
+	sbu_mux: sbu-mux {
+		compatible = "onnn,fsusb43l10x", "gpio-sbu-mux";
+
+		enable-gpios = <&tlmm 177 GPIO_ACTIVE_LOW>;
+		select-gpios = <&tlmm 178 GPIO_ACTIVE_HIGH>;
+
+		vcc-supply = <&vreg_l17b>;
+
+		pinctrl-0 = <&sbu_mux_en_state>, <&sbu_mux_sel_state>;
+		pinctrl-names = "default";
+
+		mode-switch;
+		orientation-switch;
+
+		port {
+			sbu_mux_in: endpoint {
+				remote-endpoint = <&pmic_glink_sbu>;
 			};
 		};
 	};
@@ -218,6 +247,14 @@ &lpass_vamacro {
 	qcom,dmic-sample-rate = <4800000>;
 };
 
+&mdss {
+	status = "okay";
+};
+
+&mdss_dp0 {
+	status = "okay";
+};
+
 &pcie0 {
 	status = "okay";
 };
@@ -491,4 +528,16 @@ m2_w_disable1: m2-w-disable1-state {
 		drive-strength = <2>;
 		bias-pull-up;
 	};
+
+	sbu_mux_en_state: sbu-mux-en-state {
+		pins = "gpio177";
+		function = "gpio";
+		bias-disable;
+	};
+
+	sbu_mux_sel_state: sbu-mux-sel-state {
+		pins = "gpio178";
+		function = "gpio";
+		bias-disable;
+	};
 };

---
base-commit: 3191063649dbf7c0d0b768e1f3655e4c5fc6edb5
change-id: 20261125-eliza_evk_display-1285afd0624e

Best regards,
-- 
Vishnu Saini <vishnu.saini@oss.qualcomm.com>

