Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525211;
	b=fpb4dPooXQTJrDtsA6dYGy0bBHjAMWfyzMr9v6sQ61tkmMAJH3inpD/bA/gQ6DQXtgbe
	 VvJZgSxB3NCSi2CThrR9pURKb4Z19ksIQCHKRzHsGzEJyq6EXgoPykXDjegw6tNp++pAP
	 JnkfE/4Fg0WHr999jkCl+Yp/qOaVW9wc6emCtb9xr/tXA7eYDVf8PdJcchvkHqQAFNsjv
	 mART70I+kebcYJyaSb4RBzwaVTh8kwQtfvCwujzWLO3ReC3kiv7dQz8Vt20DJFXJj6RjD
	 Ghzp4b6CPbbmJ9zMZ6jlhA4U6KpsVIBJZOT5FxYgROZoDHQ1RwPjdFSJVnV+xFBXF6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525211;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=i1ut6rzayPAAlvd/PM9+lZRFq7O5EYdrV5dOfPTXBcA=;
	b=Qh/5QQPNHPKrELNnvf/DCf7mH37C0lnxOLnl1JO3ecyTICQd+8NSLkERT45FQOZZQFNi
	 UGRBa4Qy8f273EPzlmvQNXaMwHOGA/l79DwIDn/NKscBlTktEywBGbtJE8YJ8i9cUIHDd
	 VYt5tERbLat75wV0cHp8QKis9qxj2BVG6At5vEDne6JFgTxstN3OUOFefG/rZXiMwq2NC
	 wA9l0MaptgFEYoRU0ZdisaDv5YRU/cfTRwSkXkBQEyljXlHFtqGcYAFfSy49c3Fu2jie2
	 LLvi9Z0BD6rD+A19tB3uenYXbZ1rL2ckCvkepviuhQ8bHopjuNUaIGXTahmmyn+yK/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="b/PlVH8Y";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Me10PmkU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44213606A333
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 16:33:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44213606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b/PlVH8Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Me10PmkU
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFcadI3484364
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 16:33:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	i1ut6rzayPAAlvd/PM9+lZRFq7O5EYdrV5dOfPTXBcA=; b=b/PlVH8YymoHRR5W
	YBCpuuuF+a52fm3diTKs1T6AAB66ogw8T0p+d9QwWm32jD6M+KKCVmQlz6jFloIC
	J3Vq+r/oyV/WqUtfiE4dpJvZInEflVZ/wSfHyuqmeMqFN4tzDCiCN1vnVU4LDckt
	zsrrd6NFEA7POaYNiT8GAmS46noKrPiQal70MC5/5XN/EVO87o104D309P0S+yup
	7KMyr4Mab0YHvvMRyGrxWfFNfczBE1XhmFeXrbaM1TahR75VMyS0qbT2k5IGGNmK
	tTPg9/G4OSq82uinSstTa/fEnlUFP3x6Q9ziBQ/D6aCw5R9jfpM+Pu3kwvZzMlSr
	HXhYAQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhjwrh6m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 16:33:30 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e2c860dbd2so868678b3a.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797525210; x=1798130010; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i1ut6rzayPAAlvd/PM9+lZRFq7O5EYdrV5dOfPTXBcA=;
        b=Me10PmkU4BT4USS9L+hYx3qFETf0GrPaaFBWxsfSMXNcxTpIwmTlR9BWenUhKMOWBa
         oJ3F9FD3YEiYCh8rtklHJQ1tMXUo1JM1VC9ZF1Ln3ose/VFguORTtd0st1cQnDS3d0or
         p5hXlUtOhamXyE0JwvqXjZl2DUimMJZEynUdmPtATpBVEThjoAj/g4TzOI2PkhAFXVSa
         Su8uuKjhGXovQV8XXGwRbpLkNBl3L0XCuqRLH1ST4+gCBHDur/MtuBx/IfKKl8K7VaHU
         8vxbXYiVSv3FZVIEBZnptm0A8XAbG1UlXa0rWaG5+HXTxIlaSGyWqGZARyQbnKDCpCm8
         T98w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525210; x=1798130010;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i1ut6rzayPAAlvd/PM9+lZRFq7O5EYdrV5dOfPTXBcA=;
        b=1fwiDwjD+g68qAMFwRjAsWfKcsx3vwz3PXMLkoEC/WGTxSkYJCSp7qvD3Brq9equHM
         pLoIBWUn3GPWaVVzvfp7f489ZAKLOzjOL9HGqTSG32AILt2K4fHBE17sUOa1DO+6UxTt
         m8BRNgpn0hbbLcH+6nh1G9x/DzVFKo11pfxn1TRLqBiz09Hl1tarCodVEVq1shdDjHQ3
         UIOiRXVEJf65FnZWEDSFdhDtGbzyVY1CqrrpbyUMrt/tqdWVzHu9h6SFnpfGlCibgYh5
         rFNBT0hUccrgno/Hh3yME2NMW3yUu75rYUgBSSJBiOMl2/4gdibmCBtrtaBBxYf5VUEH
         FvnA==
X-Forwarded-Encrypted: i=1; AL+hErF8RQzdLji3k4EHQwAgeFd0TLy8v/qCFPvDlpN3qxyqGfB1FBD5MoquE01Nf7FLZVfFAOCUIpY/imOp@vger.kernel.org
X-Gm-Message-State: AB4q+uE/Fo4JPMqHfz9JmuHB+JzUqljLXvzrD7cmGPRL6OemlirwNqVt
	DxOwPW4nMaO7tEzzAVvaCsK9ORtb85Z5YyMm3IAkzOc0J+l6snMWcledrUwmjhVhyF4jDm5d4pb
	Onjr0CQn6rr+Avb8FtzyQjq+JXShT9U2gInKh3lCC7YZFD1srAPzTrxwplgZ1Ndsr
X-Gm-Gg: AZFdTZcTNwbQ3QhtuKcc4itHgXJuGgQfx5JNLLpC0tXWC1QJdYGcERaDExb+JIcJ4CC
	nM/ZF2gFTaQc/y/xaw4RF+gzsppVGp9ge5xAPUhWiCQayTMQELUlOC6kd2JkvaJFpH+CF66CuYF
	roayXW0MK5Tef9z7qyZcfvNizp/howGODKkKmUCdmJ3ypllWZS+eu0ADW8G+YEnRG8KLluW8iZv
	M+yZsV6kkYwdsFWO6kk4MrPgpKXs03lZfkP/cOpWKLh62ILnx9Fk08oC9RH5hCQAlVVO+MbT7bv
	aTc5J3LW2s5c1Kpk2ef0Pi+T1v+OOMZDt0KbNHmTpadLIeaPlfbrsm4aRAmI53cvlx7cMLV7kMT
	/17YwHyf72WCLBKpiWGGAfAQMlANOKWVPTtE3LTir9LG4s81QFU1/8gt2cyOdVEIwZSbHAW/rcX
	iq9gEN6gZ1FoooNcsuNekH
X-Received: by 2002:a05:6a00:2d11:b0:89e:37b1:b820 with SMTP id d2e1a72fcca58-8f20f861678mr1525747b3a.2.1797525209855;
        Thu, 17 Dec 2026 08:33:29 -0800 (PST)
X-Received: by 2002:a05:6a00:2d11:b0:89e:37b1:b820 with SMTP id d2e1a72fcca58-8f20f861678mr1525721b3a.2.1797525209294;
        Thu, 17 Dec 2026 08:33:29 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2f7dsm8976692b3a.29.2026.12.17.08.33.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:33:28 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 22:02:52 +0530
Subject: [PATCH v6 1/5] arm64: dts: qcom: shikra: Add soundwire and macro
 nodes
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
Message-Id: <20261217-shikra_audio_dts-v6-1-d316a60a2e4e@oss.qualcomm.com>
References: <20261217-shikra_audio_dts-v6-0-d316a60a2e4e@oss.qualcomm.com>
In-Reply-To: <20261217-shikra_audio_dts-v6-0-d316a60a2e4e@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797525201; l=5549;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=2vZV11ptTkpGKAt2RwZq6WZM5QCs2ckTkqbEJ5K+G0s=;
 b=XgW2bn7TaNjUFkkWFEjeZbUiznd4rre2LyWOhQSr48ABd5TYVfTDO9CtWCWMt2SmDGxs2jCZw
 KGgxZtbXg5EBtdh5dpbtpi6tm7Fb7jTHMxwwAeeAt0nOHMIS21V1eW4
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX3fBTwSlKpZxY
 yapbdAkZLZmGNaOVQ0+lkCzkKaZX9ZyyI5OIclZB2I3tlsT4JLcDmrWilxZu47bTn1xW0x0vdo8
 CKhCtd/8fPjFbM6uhyz7ZqJe2QwHJe8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfXwhUlyYhbCgTs
 wOe+4nqyxOl3bnV2WRCxgsNSea3S8LYViBcXXyFJCWSgPw5tIeHoU/a5Bz1zRBcIRy3HxUraWnn
 HakqWB/Fc0GuU+t3P82s/AmYgSSLOxRCT6T/GZWjdMJlDKmt+1sbrQRXzWGnh+eM1/jV6ZsFPx1
 jBKe7V+NaWz6Z5McpCCYYBAg0A5fg+kZlNP18EqLXs6rVmKFmLaXRFV8ZSi2BY0wfCHzoBfTckE
 GsTZY/2pkG0vst2/cZduRvFH+tyADM9A61dH5h4qJSfm15e+HJiZoCOPTxp48ENptmhcfoK5xdO
 CbfLOgXLbSff6ow+NiP00hf4O3FaQbFMHOZFfCi+QA+LRqlzzbz7SfuDq8hMxPhDxRtz3K9rjR7
 YNVR++1fYUjVa5erQ11nPHlJqKmemKercdc2pyZzl9UXn8JzrI2RAd4IRy/DmS74NLQxaQjKpG/
 fLalWD9cyFZoFpSj6yg==
X-Authority-Analysis: v=2.4 cv=JeQpPkKV c=1 sm=1 tr=0 ts=6b240eda cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=SBFx_aHcOOkmsUdThYYA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-GUID: Z4lzaI3MsfV4UYOpsobAoGb6BThjNLwt
X-Proofpoint-ORIG-GUID: Z4lzaI3MsfV4UYOpsobAoGb6BThjNLwt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 clxscore=1015 spamscore=0 phishscore=0 malwarescore=0 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170065

Add SoC-level SoundWire masters and LPASS RX/VA macro nodes, along with
DMIC and SWR pinctrl states required by the audio data path.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra.dtsi | 172 +++++++++++++++++++++++++++++++++++
 1 file changed, 172 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
index 6860db175698..3e2d5467f4de 100644
--- a/arch/arm64/boot/dts/qcom/shikra.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
@@ -993,6 +993,70 @@ sdc2_card_det_n: sd-card-det-n-state {
 				drive-strength = <2>;
 				bias-pull-up;
 			};
+
+			dmic01_default: dmic01-default-state {
+				clk-pins {
+					pins = "gpio96";
+					function = "dmic";
+					drive-strength = <8>;
+					output-high;
+				};
+
+				data-pins {
+					pins = "gpio97";
+					function = "dmic";
+					drive-strength = <8>;
+					bias-disable;
+				};
+			};
+
+			dmic23_default: dmic23-default-state {
+				clk-pins {
+					pins = "gpio98";
+					function = "dmic";
+					drive-strength = <8>;
+					output-high;
+				};
+
+				data-pins {
+					pins = "gpio99";
+					function = "dmic";
+					drive-strength = <8>;
+					bias-disable;
+				};
+			};
+
+			tx_swr_active: tx-swr-active-state {
+				clk-pins {
+					pins = "gpio105";
+					function = "swr0_tx";
+					drive-strength = <8>;
+					bias-disable;
+				};
+
+				data-pins {
+					pins = "gpio106";
+					function = "swr0_tx";
+					drive-strength = <8>;
+					bias-bus-hold;
+				};
+			};
+
+			rx_swr_active: rx-swr-active-state {
+				clk-pins {
+					pins = "gpio107";
+					function = "swr0_rx";
+					drive-strength = <8>;
+					bias-disable;
+				};
+
+				data-pins {
+					pins = "gpio108", "gpio109";
+					function = "swr0_rx";
+					drive-strength = <8>;
+					bias-bus-hold;
+				};
+			};
 		};
 
 		pmu@c91000 {
@@ -4192,6 +4256,114 @@ qaif_cpu: audio@a000000 {
 			status = "disabled";
 		};
 
+		rxmacro: codec@a040000 {
+			compatible = "qcom,shikra-lpass-rx-macro";
+			reg = <0x0 0x0a040000 0x0 0x1000>;
+
+			clocks = <&audiocorecc AUDIO_CORE_CC_RX_MCLK_CLK>,
+				 <&audiocorecc AUDIO_CORE_CC_RX_MCLK_2X_CLK>,
+				 <&vamacro>;
+			clock-names = "mclk",
+				      "npl",
+				      "fsgen";
+
+			#clock-cells = <0>;
+			clock-output-names = "mclk";
+			#sound-dai-cells = <1>;
+
+			status = "disabled";
+		};
+
+		swr0: soundwire@a060000 {
+			compatible = "qcom,shikra-soundwire";
+			reg = <0x0 0x0a060000 0x0 0x10000>;
+
+			interrupts = <GIC_SPI 330 IRQ_TYPE_LEVEL_HIGH 0>;
+
+			clocks = <&rxmacro>;
+			clock-names = "iface";
+			label = "RX";
+
+			pinctrl-0 = <&rx_swr_active>;
+			pinctrl-names = "default";
+
+			qcom,din-ports = <0>;
+			qcom,dout-ports = <5>;
+
+			resets = <&audiocore_csr AUDIO_CORE_CSR_RX_SWR_CGCR>;
+			reset-names = "swr_audio_cgcr";
+
+			qcom,ports-sinterval-low =	/bits/ 8 <0x03 0x1f 0x1f 0x07 0x00>;
+			qcom,ports-offset1 =		/bits/ 8 <0x00 0x00 0x0b 0x01 0x00>;
+			qcom,ports-offset2 =		/bits/ 8 <0x00 0x00 0x0b 0x00 0x00>;
+			qcom,ports-hstart =		/bits/ 8 <0xff 0x03 0xff 0xff 0xff>;
+			qcom,ports-hstop =		/bits/ 8 <0xff 0x06 0xff 0xff 0xff>;
+			qcom,ports-word-length =	/bits/ 8 <0x01 0x07 0x04 0xff 0xff>;
+			qcom,ports-block-pack-mode =	/bits/ 8 <0xff 0x00 0x01 0xff 0xff>;
+			qcom,ports-block-group-count =	/bits/ 8 <0xff 0xff 0xff 0xff 0x00>;
+			qcom,ports-lane-control =	/bits/ 8 <0x01 0x00 0x00 0x00 0x00>;
+
+			#sound-dai-cells = <1>;
+			#address-cells = <2>;
+			#size-cells = <0>;
+
+			status = "disabled";
+		};
+
+		vamacro: codec@a078000 {
+			compatible = "qcom,shikra-lpass-va-macro";
+			reg = <0x0 0x0a078000 0x0 0x2000>;
+
+			clocks = <&audiocorecc AUDIO_CORE_CC_TX_MCLK_CLK>,
+				 <&audiocorecc AUDIO_CORE_CC_TX_MCLK_2X_CLK>;
+			clock-names = "mclk",
+				      "npl";
+
+			#clock-cells = <0>;
+			clock-output-names = "fsgen";
+			#sound-dai-cells = <1>;
+
+			status = "disabled";
+		};
+
+		swr1: soundwire@a080000 {
+			compatible = "qcom,shikra-soundwire";
+			reg = <0x0 0x0a080000 0x0 0x10000>;
+
+			interrupts = <GIC_SPI 328 IRQ_TYPE_LEVEL_HIGH 0>,
+				     <GIC_SPI 406 IRQ_TYPE_LEVEL_HIGH 0>;
+			interrupt-names = "core", "wakeup";
+
+			clocks = <&vamacro>;
+			clock-names = "iface";
+			label = "VA_TX";
+
+			pinctrl-0 = <&tx_swr_active>;
+			pinctrl-names = "default";
+
+			qcom,din-ports = <4>;
+			qcom,dout-ports = <0>;
+
+			resets = <&audiocore_csr AUDIO_CORE_CSR_TX_SWR_CGCR>;
+			reset-names = "swr_audio_cgcr";
+
+			qcom,ports-sinterval-low =	/bits/ 8 <0x01 0x03 0x03 0x03>;
+			qcom,ports-offset1 =		/bits/ 8 <0x00 0x01 0x01 0x01>;
+			qcom,ports-offset2 =		/bits/ 8 <0x00 0x00 0x00 0x00>;
+			qcom,ports-hstart =		/bits/ 8 <0xff 0xff 0xff 0xff>;
+			qcom,ports-hstop =		/bits/ 8 <0xff 0xff 0xff 0xff>;
+			qcom,ports-word-length =	/bits/ 8 <0xff 0xff 0xff 0xff>;
+			qcom,ports-block-pack-mode =	/bits/ 8 <0xff 0xff 0xff 0xff>;
+			qcom,ports-block-group-count =	/bits/ 8 <0xff 0xff 0xff 0xff>;
+			qcom,ports-lane-control =	/bits/ 8 <0x00 0x00 0x00 0x00>;
+
+			#sound-dai-cells = <1>;
+			#address-cells = <2>;
+			#size-cells = <0>;
+
+			status = "disabled";
+		};
+
 		audiocorecc: clock-controller@a0a0000 {
 			compatible = "qcom,shikra-audiocorecc";
 			reg = <0x0 0x0a0a0000 0x0 0x10000>;

-- 
2.34.1

