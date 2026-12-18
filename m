Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599535;
	b=il/wOMHN28r661kFYbpbc+7Y85UcF1W/VRGWZx6L3iYa7hyjbnc8dQ0oIKlYIyvVqHaq
	 cUA5028nl7J4H8riDAb42YNGFtIpMp2vd9R/j8eNcJcNjQp2qoTqlqQ+g8qE3hFk2tufM
	 vMaBipO/wFi557X9T2aExkKoFfO6VC2JJIgopc6Dka2Z714pa2lJYZ9ou52Pazn8cszVz
	 4gYB3bCJwf0CVmj+MZb+6esTeVKOqME5zjb8NYpoN99DO1iQ0m6MeMRey0EqVJPLY/RiS
	 2zh2jqizeEceD7eBPJcvyECOU29wmINd8Wn1UAMWfSnifoiMl4RdRgl7LhEmvsRcukQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599535;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DBl5EoPqPN6piaA0/QxF6ONFrxwKG9UsrIkAno6wXFU=;
	b=INP8SE8lHWRQQON45RtqMwqlZkgi8xkVyvAcooNkzN9khjvyP0WXxRPzZLACcGAbBtOM
	 9PgA2Dy6zE5oC0fwKdbNOBuOOTajzDWeVs8Okdh5u4gDUbXZrNS9s+KIWPfvAA8tT0n65
	 qketYfF4nXT9QyDdHRCGkSTxRW/hfq+kaIoY2PiJTHf8V8xpjMZfTmdytQlzbCSGDYvXx
	 jnChVWc1JJVCn4tz60vlzA4CqDOrhky+HMowXrkJc60WczFlBWI30GZzeGI7H2GWgEFKl
	 NIu54DO4MHoZk0mYb2TTfwe3OuGad2+kCn40+jcPk7PfER1RGFnZSFasIE1CHIw/tmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FzXXZ3nf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ClemmzYA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39854606A690
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39854606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FzXXZ3nf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ClemmzYA
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICS3fw1633362
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:12:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DBl5EoPqPN6piaA0/QxF6ONFrxwKG9UsrIkAno6wXFU=; b=FzXXZ3nfb/0hbuNR
	MqhgJBp0z3hjQ7XtgKobo5mEfWF46VSGkLdY/VXp1ljVN6Z+MNMwTRBIuxyxHpme
	H4Wt0hoxY5lBXUtWGoGzxvi1MmngKcSc3DxNqpSvVXBJ8bWrVLnN8Xvhc2meUn+Z
	LFrX51Xud2hSoniJ/XxXyM3WIam41Ywa9bz89GOmdejMioF95N7FmO+1t1o4nJNa
	8xmQAblAGwoMiFVRROZRx86AZnL6iyT8ErmyIbkEQzPrbmqZ5+7u8EtBgNFEM+iw
	d4WT1pdiQPNQHu4xVEc7QZJOQZjYhiS1bIvYYC9DDlet3JxPlee/Oyt3wlVfS8Uw
	TPpm5A==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn4v3r5tu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:12:11 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f51aeea895so27262725ad.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 05:12:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599531; x=1798204331; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DBl5EoPqPN6piaA0/QxF6ONFrxwKG9UsrIkAno6wXFU=;
        b=ClemmzYADwaXpUbyI+nUpe0ds8ZMTsA/6OqIqsn/lc3cAkI577lkdy7gNiiYuj3Bjn
         l5N1GZY3Zdiaeahe6jbZg4kzhl7Pg6Y42fEHj8TboNJEtSDyLWLIOL2/CJ2L4ToK3T0+
         P9QxhntyrSbmKXjNPudK7N2AG8I+n+qUTu4MGWmOgljB8dzMQcNbxE7lVN/BQb23oqvq
         3urNi1G6mIYxwn2GfC4ieILKR2QzwdWqkxm4TjUS424CqOqUQWxXnmc4a8EPoGipJp8A
         4MSzgSB/eADNyLT8/8JCtHOhWpWVzfTx7611mt0ZZzhCgDZPEo9WPMRzHN8pIzEzk2tz
         sUUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599531; x=1798204331;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DBl5EoPqPN6piaA0/QxF6ONFrxwKG9UsrIkAno6wXFU=;
        b=S3+MmF8NEjfF3JpNcrXwWO+BzxkzmBbhzw1NVlLHEnPojaV6F8bHzLEJbdKBMn8Z4g
         AWlSpI7tRU/jrcMgz/LdAYldmPtecgqdW2C78aGu2Ekl5vZlnyMeNJRas5iNFFNcHPmk
         G5vL0/gNma/FTqgKvpdDuxkRLtRqoLnKemQWym57z08Nr/2VIC3ibOT1beQKkATAsYwe
         NBl+XhxYP5kCLCX7uQQ100f86rgBUPNYETosU/laribOLrH3+siOLcMJnzGyH+UXLz5+
         1WNLVXizLXUMnGw8WUBLovAUd6Mnaik3vpjcv4iODLbeYKAAn8tHh4WccxxTfInc5KzB
         cG+Q==
X-Forwarded-Encrypted: i=1; AL+hErEhetsIzhGrNp74U32fEFEuRiVZDaR4//EtF2NsyoULVBJK+GqEeePCqo2k+3U/gwx0iKnHUxEczK94@vger.kernel.org
X-Gm-Message-State: AB4q+uG/TGWMshpcXGL6XZlOPKEpzlc1MVOrJuuUiP+Y76CTodOt0+z6
	J1gpDWq7lg6oJ+K5GVndd/W6NYnEdBd8MHG+CQrnsvQLlstEH7RhReFoNxVWjSfGWtYkfSV2gju
	QHLwZPrhLnlDt28YgL/HNUNvDTsvSBLpHCG4q4Wp6gbRvTSmR5CSeGzTAxZQeaM8pPGzad92A
X-Gm-Gg: AZFdTZcQT0w27IYCbTURHJFN5vc0G8xvW5/sFbGSHzJkCnlBJxBjczxIVrkrNF0c+Xr
	chzHFUlx44igE4k+Broedmiv8vJo88EI2zQaSZJSS7ZKD0YQb+vE534Q3lpUN2zYvtah1IMoEwh
	BkGY3bt7GyDt63vnTstT8mK7YBVZTyw0Hqe0a7kywPBzM9oG5lX90KpoEmX7qx0bL8eKs83wh8W
	WCFJRnzxuADEdxPd2T2hhcdppUPN3H8qeV4MPV5n40hPniKO9c06PSn/SWjOrHiH/X63UO0dAH0
	J0Lb7g1whz5uti81Dpkn3MKVLrAAWNbPiPlUKfKaHWDuQzchjqccTkBch1EmUdAJMnVYgnDhjq2
	/916PYtWyW5n0MOICOu+R/Dau0Hnr2UOMznwDuTKuzOzEPu3i2umiYCW3f34kaHrfhNCUNVpg61
	EJVIls1LuPJP7j1wukiXIm
X-Received: by 2002:a17:903:985:b0:2f0:6a92:721d with SMTP id d9443c01a7336-2f548cc55bemr47348535ad.36.1797599530741;
        Fri, 18 Dec 2026 05:12:10 -0800 (PST)
X-Received: by 2002:a17:903:985:b0:2f0:6a92:721d with SMTP id d9443c01a7336-2f548cc55bemr47348215ad.36.1797599530262;
        Fri, 18 Dec 2026 05:12:10 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f55970114asm31724415ad.74.2026.12.18.05.12.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:12:09 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:41:51 +0530
Subject: [PATCH v2 1/2] arm64: dts: qcom: eliza: Add LPASS RX and TX macro
 with SoundWire support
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
Message-Id: <20261218-eliza-mtp-audio-v2-1-d2783c6eb803@oss.qualcomm.com>
References: <20261218-eliza-mtp-audio-v2-0-d2783c6eb803@oss.qualcomm.com>
In-Reply-To: <20261218-eliza-mtp-audio-v2-0-d2783c6eb803@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797599523; l=6274;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=qVc/OMSWgieukTr/ponZAI8vvKmHFLA6RsN1U35MBdY=;
 b=r4C5CreSnOw8cwZYrDf3sHOfUZ1hyloWUouY7galmo42/v0rc2hjGS/wwMrM658l3el9kuGXv
 JViiDCYHqbABxzPiI5npU5ehvoYP5uEeAU+vgdZwdBoSAdzk2qZ7Ds/
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-ORIG-GUID: PyOpcDhJCTe5fZXLlGqbFdc8CeTkYOLc
X-Proofpoint-GUID: PyOpcDhJCTe5fZXLlGqbFdc8CeTkYOLc
X-Authority-Analysis: v=2.4 cv=dZYVTnXe c=1 sm=1 tr=0 ts=6b25312b cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=xYfeDkFehIm4E4crD8IA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX3uilXqfu5HKJ
 1KujYxhiCHfX4Wk9tafqbiaWjYqspRa62Fe4NwJAxxgpOtEt7xs8Y95TArxt9FQhC1o4bHTko6j
 ZVB8VcENAg+/8MsGEsydsWehdXuTabX5dnKOAYjd2SWUZl1UIa4pLCqYSChsRzLPa4pCISkUWKb
 kIj9l3e/2WWPwFHCqcpHj9Q664zOZE5CNyMVIhtCPSP5WN6w5/RD08yw1mMnBlKGjz6NsEMt+CK
 vtcBmWD6fcZjqi10nVo9/sfcvNdkkQb8OfU973OTJIAV//SIRgtsbq4FSD5AqKi7NIDkgks2auG
 KSkUmOmR/3HpY6cBNdZCxKo0UODSElu9eGtSpB5olU1Cl81OcKdfCntMEq0fYQSdffHUHle1RkE
 xQ5EwN9nl/KPCTS0VyWab+4abP+6nqw4tafgij0EKeAIR1bYbFOH8WZrArcTVl5RV0WecMhHnRC
 fEFgJ+9MeFETYgHYZ/Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfXxY9hOQu183Mh
 Yn8pqjh928bBqZMP6agCDu5OqZ3X00b2JE6EVUcLkV6nh3dF0yRqEM+XGXyUwYB3qAm71YVSimT
 V+OrmCv4DCcxgrMCZACZVFqzExV+rKg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180052

Add SoC-level LPASS RX and TX macro with SoundWire controller and LPASS
LPI pin controller nodes. The hardware is similar to the SM8750 platform.

The SoundWire controller is kept disabled so board DTS files can
selectively enable and configure it.

Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza.dtsi | 160 ++++++++++++++++++++++++++++++++++++
 1 file changed, 160 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
index 9d0eacadee3f..2b3b4dc6135c 100644
--- a/arch/arm64/boot/dts/qcom/eliza.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
@@ -2546,6 +2546,93 @@ q6prmcc: clock-controller {
 			};
 		};
 
+		lpass_rxmacro: codec@6ac0000 {
+			compatible = "qcom,eliza-lpass-rx-macro",
+				     "qcom,sm8550-lpass-rx-macro";
+			reg = <0x0 0x06ac0000 0x0 0x1000>;
+			clocks = <&q6prmcc LPASS_CLK_ID_RX_CORE_TX_MCLK
+					   LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6prmcc LPASS_HW_MACRO_VOTE
+					   LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6prmcc LPASS_HW_DCODEC_VOTE
+					   LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&lpass_vamacro>;
+			clock-names = "mclk",
+				      "macro",
+				      "dcodec",
+				      "fsgen";
+
+			#clock-cells = <0>;
+			clock-output-names = "mclk";
+			#sound-dai-cells = <1>;
+		};
+
+		swr1: soundwire@6ad0000 {
+			compatible = "qcom,soundwire-v2.1.0", "qcom,soundwire-v2.0.0";
+			reg = <0x0 0x06ad0000 0x0 0x10000>;
+			interrupts = <GIC_SPI 155 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&lpass_rxmacro>;
+			clock-names = "iface";
+			label = "RX";
+
+			pinctrl-0 = <&rx_swr_active>;
+			pinctrl-names = "default";
+
+			qcom,din-ports = <1>;
+			qcom,dout-ports = <11>;
+
+			qcom,ports-sinterval =
+				/bits/ 16 <0x03 0x3f 0x1f 0x07 0x00 0x18f
+					   0xff 0xff 0x31 0xff 0xff 0xff>;
+			qcom,ports-offset1 =
+				/bits/ 8 <0x00 0x00 0x0b 0x01 0x00 0x00
+					  0xff 0xff 0x00 0xff 0xff 0xff>;
+			qcom,ports-offset2 =
+				/bits/ 8 <0x00 0x00 0x0b 0x00 0x00 0x00
+					  0xff 0xff 0x00 0xff 0xff 0xff>;
+			qcom,ports-hstart =
+				/bits/ 8 <0xff 0x03 0xff 0xff 0xff 0x08
+					  0xff 0xff 0x00 0xff 0xff 0xff>;
+			qcom,ports-hstop =
+				/bits/ 8 <0xff 0x06 0xff 0xff 0xff 0x08
+					  0xff 0xff 0x0f 0xff 0xff 0xff>;
+			qcom,ports-word-length =
+				/bits/ 8 <0x01 0x07 0x04 0xff 0xff 0x0f
+					  0xff 0xff 0x18 0xff 0xff 0xff>;
+			qcom,ports-block-pack-mode =
+				/bits/ 8 <0xff 0x00 0x01 0xff 0xff 0x00
+					  0xff 0xff 0x01 0xff 0xff 0xff>;
+			qcom,ports-block-group-count =
+				/bits/ 8 <0xff 0xff 0xff 0xff 0x00 0x00
+					  0xff 0xff 0x00 0xff 0xff 0xff>;
+			qcom,ports-lane-control =
+				/bits/ 8 <0x01 0x00 0x00 0x00 0x00 0x00
+					  0xff 0xff 0x01 0xff 0xff 0xff>;
+
+			#address-cells = <2>;
+			#size-cells = <0>;
+			#sound-dai-cells = <1>;
+			status = "disabled";
+		};
+
+		lpass_txmacro: codec@6ae0000 {
+			compatible = "qcom,eliza-lpass-tx-macro",
+				     "qcom,sm8550-lpass-tx-macro";
+			reg = <0x0 0x06ae0000 0x0 0x1000>;
+			clocks = <&q6prmcc LPASS_CLK_ID_TX_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6prmcc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&q6prmcc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+				 <&lpass_vamacro>;
+			clock-names = "mclk",
+				      "macro",
+				      "dcodec",
+				      "fsgen";
+
+			#clock-cells = <0>;
+			clock-output-names = "mclk";
+			#sound-dai-cells = <1>;
+		};
+
 		lpass_wsamacro: codec@6b00000 {
 			compatible = "qcom,eliza-lpass-wsa-macro",
 				     "qcom,sm8550-lpass-wsa-macro";
@@ -2579,6 +2666,9 @@ swr0: soundwire@6b10000 {
 
 			label = "WSA";
 
+			pinctrl-0 = <&wsa_swr_active>;
+			pinctrl-names = "default";
+
 			qcom,din-ports = <4>;
 			qcom,dout-ports = <9>;
 
@@ -2631,6 +2721,40 @@ lpass_lpicx_noc: interconnect@7420000 {
 			#interconnect-cells = <2>;
 		};
 
+		swr2: soundwire@7630000 {
+			compatible = "qcom,soundwire-v2.1.0", "qcom,soundwire-v2.0.0";
+			reg = <0x0 0x07630000 0x0 0x10000>;
+
+			interrupts-extended = <&intc GIC_SPI 721 IRQ_TYPE_LEVEL_HIGH>,
+					      <&pdc 40 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "core", "wakeup";
+
+			clocks = <&lpass_txmacro>;
+			clock-names = "iface";
+			label = "TX";
+
+			pinctrl-0 = <&tx_swr_active>;
+			pinctrl-names = "default";
+
+			qcom,din-ports = <4>;
+			qcom,dout-ports = <0>;
+
+			qcom,ports-sinterval-low =	/bits/ 8 <0x01 0x01 0x03 0x03>;
+			qcom,ports-offset1 =		/bits/ 8 <0x00 0x00 0x01 0x01>;
+			qcom,ports-offset2 =		/bits/ 8 <0x00 0x00 0x00 0x00>;
+			qcom,ports-hstart =		/bits/ 8 <0xff 0xff 0xff 0xff>;
+			qcom,ports-hstop =		/bits/ 8 <0xff 0xff 0xff 0xff>;
+			qcom,ports-word-length =	/bits/ 8 <0xff 0xff 0xff 0xff>;
+			qcom,ports-block-pack-mode =	/bits/ 8 <0xff 0xff 0xff 0xff>;
+			qcom,ports-block-group-count =	/bits/ 8 <0xff 0xff 0xff 0xff>;
+			qcom,ports-lane-control =	/bits/ 8 <0x01 0x02 0x00 0x00>;
+
+			#address-cells = <2>;
+			#size-cells = <0>;
+			#sound-dai-cells = <1>;
+			status = "disabled";
+		};
+
 		lpass_vamacro: codec@7660000 {
 			compatible = "qcom,eliza-lpass-va-macro",
 				     "qcom,sm8550-lpass-va-macro";
@@ -2665,6 +2789,42 @@ LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
 			#gpio-cells = <2>;
 			gpio-ranges = <&lpass_tlmm 0 0 23>;
 
+			tx_swr_active: tx-swr-active-state {
+				clk-pins {
+					pins = "gpio0";
+					function = "swr_tx_clk";
+					drive-strength = <2>;
+					slew-rate = <1>;
+					bias-disable;
+				};
+
+				data-pins {
+					pins = "gpio1", "gpio2", "gpio14";
+					function = "swr_tx_data";
+					drive-strength = <2>;
+					slew-rate = <1>;
+					bias-bus-hold;
+				};
+			};
+
+			rx_swr_active: rx-swr-active-state {
+				clk-pins {
+					pins = "gpio3";
+					function = "swr_rx_clk";
+					drive-strength = <2>;
+					slew-rate = <1>;
+					bias-disable;
+				};
+
+				data-pins {
+					pins = "gpio4", "gpio5";
+					function = "swr_rx_data";
+					drive-strength = <2>;
+					slew-rate = <1>;
+					bias-bus-hold;
+				};
+			};
+
 			dmic01_default: dmic01-default-state {
 				clk-pins {
 					pins = "gpio6";

-- 
2.34.1

