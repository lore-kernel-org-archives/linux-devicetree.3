Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929345;
	b=UMiZr8vrcmQ8gXzPqUidjaB+4joCH450wO2erQSN5nBefz+ubjcfOQ/EKeXwwK954pV+
	 QanofiU/FGoU/cmybrduICkF3zvupYHnBztPuzshUuDc6iJImu/jUZ3jgYGpl3pU/GjQc
	 RIXYUuhqmctDWmT4WpS3mwhb+CDzOOCHp3ttU/snFtoRWTMkMUJsauEA3jiLMUMS0bkXt
	 Tu2tYJcMMV1r/t2+yA1kD7svEVaQ5nOAxemVHe05Xr65MhTYMw35RvMVjqeuNcb54fH6e
	 x58Uw1HZeIcjjN/x9idmdDS17UbkHA6Iur52SWSNlSfklSMDLlGMNqesKGx62cvSAWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929345;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TtkKNatuzVjxDTqQKymsKQHhdRCXnrop1PTDoobJkjg=;
	b=5LfgapgGTepxCRBjAsFAjWp5E4lvMO1jHJ0zv98HCQDnAzDNhm+M1LumCyk0EFquKqIT
	 3O5OdN0SEhEXMFSZmRpQsyf14+STCwIr7VUN/waxKIQ9x/plUnDFowzlFDh3XltbktisM
	 pi3mR+g4OfL731uBKD69w2eXYWnTI5Y4p7SlyuKkv/yIdX6dMoCbGgq22JmLReusRH5j3
	 +GnysYnfzQFpENzxIF3oI0Jvqk82YN/uSQAXcznRupFOJbF1dmZ1CPxIEL8pLzEG8cjup
	 DFtm+pSElgfTCjTyVd1luwgJdCpycNz31iZbWDPDExdMQcn8/tIFtn/xDQYYELeRDAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=epAvlOOT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IsGHUhhI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CAF2606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 19:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CAF2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=epAvlOOT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IsGHUhhI
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAIhX3M3177826
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 19:02:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TtkKNatuzVjxDTqQKymsKQHhdRCXnrop1PTDoobJkjg=; b=epAvlOOTa7VEgLpS
	EOzqYOfUQSNw8TnIKzjYE/UkWYCsHvczg84lwp4SX0O1KlDL489Ajn9U3Um9u7og
	T2UOU40jzscXVd7jKNUsTJ7OeOSmmeC8mGGGNtSe62bNx4PsIfpVAO0Vfur6Guk3
	UZmTLHlj2EzVnlDYM7ljMa4WzW8XZm5rUGxxs7RbTRdy5SZx+i4DqP9Jae+c3V4x
	Cc6Pwp0PLZUbiYUNbyW1bigB6hb7hwuEbSZ4JSUiHVGnKkn5+9DNoj9E2E72d+Fj
	6Gx477EASjYBGBQlr3jCyGbaoU3MMLAm1yc7MQTYJOuLQp9ltKLElHfEyJ+o+wNJ
	+HucwQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8k3p4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 19:02:24 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41f4ca1bfso102045a91.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 11:02:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796929344; x=1797534144; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TtkKNatuzVjxDTqQKymsKQHhdRCXnrop1PTDoobJkjg=;
        b=IsGHUhhIKUMurnMs9wOwfOWurZZWoinWhgNt2Ip0qNwxTXGvaD9+327F1wVVRHb0cO
         gKfxP5106pBv4Mqc7t9QE6Ih5Yz0D/piF+0pxLrEkl6E4dgBR/ITyjfINhJjH7IP8rKh
         NMXunvIgAwbTn4CXIOBDAx6mHydzkn258ggA8daSNonysi0/g5pMktAC4X01LWo9Ma9t
         6HVUg1Dc+kw6pQb8RGW3Cp6JZ01a/v3Zvd7mTgIzBFK3y/jU95o64cMQIRF/jVJAuSr9
         jjjF1YZx7rM9VTQf1Hvsqgy0J95Rp3TEd6KoMB6zKVp0TOdkE977eVeFxdDyCGvPhwmM
         A54w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796929344; x=1797534144;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TtkKNatuzVjxDTqQKymsKQHhdRCXnrop1PTDoobJkjg=;
        b=q6L5WetA0qWw6GLlVejyTHASCMGYrVC6qyqHApw0EP9Hq1MUUkzkQ2SeH7gu5Am00g
         1OmEM8sMlgXGVPgnfMYKEREy2Uiz5TCB85dc34/L7satXbauCtPBdUoZM/y0mm7t5/bW
         JTTPhPbeutZdIDMGPE85bJQMBeDGxFAhrC4OQ9nKqD28lXCss1bYab5FOmIid8WePsLx
         PjFf+cHRjzN0vBCuWZIphohw0N12d/4Vtbw2s8bGS/PeOzxXgU36s7E77DkmkqW+ymeE
         w40UWf1eZDb5ncGS71MGtGt4p5tg1Z58IX9SDZ+Lbyeu/IwrnCgwOqcGrdHzB6DMIRE3
         iRBQ==
X-Forwarded-Encrypted: i=1; AL+hErFDo456Y2ak43hU3ZXvtHZ/s4k1dRSJC2FXD4ofgw7HwkIS5vBv3shyTLA2zpG9dB1koezUes94aVRt@vger.kernel.org
X-Gm-Message-State: AB4q+uHlDZfbnoWGqApKa2LhJFumOqzaSrz0bHJpseQfpGSRWIfRIuTQ
	xioPtUFtGAPj+o48RfSLmnL1u7yWkeazMyFdTADeipcHemJ9KmpkpLqnVs6D62fC/nsQ7FSWcXY
	qoCEjkaxVCkiDGN88EoJDnq/75JIkDh58O94NUsRzpU5DnZNClMcpzz0e3E9LImOW
X-Gm-Gg: AZFdTZfTgCkbx98V2HCg03Ux2I26Duo6uelSebnZYjPDoQsp1ZwX46gYT7pFiHn3x6p
	NnosBH8cWEQ8v2M41O9SYMkyGUc9FAynXedcergelfBJzxMgWvvGpMh9ONY8e6xy90TL3toHwWZ
	TncBYxNOPz6hBBRKAYAlPQcNSgGfKacIwc2R/rA5j0kVrs1QKesXtjkxOd2/ymH2AgzsVvR5zSe
	sj52t8KgJ0zz7gITasZxbrw1eUhAcCuREBxjqVxSpSVIVhu5wgO/6yxJ47emMiCu6ikluZyzpJd
	h+Tjl3k4nYLcpGgvsiw85Abn7V0B+fSpmkJwAFzRC49U/9UC1rMiO8w/Bz6ACobKdaDUFR870QW
	/WT3BXoJ+WXsXRp06kXtdJ3h0skmOy81KSVO5HSz8ZU9fAppAB62k1OHtjxMtKCHIHchLPN11q/
	UK4tgfuaxgXg==
X-Received: by 2002:a17:90b:1a82:b0:3b3:cde6:d8d3 with SMTP id 98e67ed59e1d1-3b8ba821c44mr19272a91.38.1796929343432;
        Thu, 10 Dec 2026 11:02:23 -0800 (PST)
X-Received: by 2002:a17:90b:1a82:b0:3b3:cde6:d8d3 with SMTP id 98e67ed59e1d1-3b8ba821c44mr19123a91.38.1796929340765;
        Thu, 10 Dec 2026 11:02:20 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b99ef49esm161497a91.13.2026.12.10.11.02.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:02:20 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 00:31:47 +0530
Subject: [PATCH 2/2] arm64: dts: qcom: eliza-mtp: Add sound (speakers,
 headset codec, dmics)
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
Message-Id: <20261211-eliza-mtp-audio-v1-2-6e7cea6ce035@oss.qualcomm.com>
References: <20261211-eliza-mtp-audio-v1-0-6e7cea6ce035@oss.qualcomm.com>
In-Reply-To: <20261211-eliza-mtp-audio-v1-0-6e7cea6ce035@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796929330; l=7542;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=q2fPEt+3tfTrP1tb0F985YqDbQH3xkx5+CjZ3BERkWQ=;
 b=RIsPxFxO5fTByhAEFVXSBLnribP4fAz4s1q6dWsO3pQSXb2ZWTxSMWtG0l4mE16GNTUuP80Go
 mTBaKwU/3jmAuLLi5y/Dqu7VZxcGIjRTrMxUWoGcO8AqAMRDBUuDePq
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1af740 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=nu9baKes-IsuLHFeNCgA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: J8-JUO5d2gSuIQRl_AphVxrO0OqdXeHf
X-Proofpoint-ORIG-GUID: J8-JUO5d2gSuIQRl_AphVxrO0OqdXeHf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3NSBTYWx0ZWRfX/R9EGhRn14JR
 hsQEn/AHn8H4mO/+W8j3R0OLbsR0r4Zsp0SM7Oa2krsxPgFv2HKiQNZMbNCxB5J1Sw5B/IuBG8m
 fx2+cjsQna8Y8BYrJFAAVfr0QmZTR++B2aykt4krDqZ+0FwriEnKRGsS26wwnBPjz0XlgjEcUr6
 RQyCqoLRCMGG7V1YGeS/dCQfRjVyrOZZy5O08ceThJWwN80h9wCD6mCg48kCj9UH/E4n3FHTuQ9
 ++hun2Zdp5mqxlvNr3vgF/0AwQtBFk5RjHkSspbQVK7CQdvFqsxt2zYk97l9WVCJsDcRBm6F/nv
 KJWxx1hFD2C3OwObYqJS7umSBpHd4nbLHhmhiSSrKWXdhf5cC1KEPh5dLLr880HA64VH1MufD70
 8sT8u+lGjpOlJZZiLzjT4VSQ6wDwSAHLpayDkkYb+mhDqyGk7dwJAWksF7q1AvzpCb8fXQZwfHk
 Xq4SHCYx4HWMu+ayWZg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3NSBTYWx0ZWRfX14UrCYzDVsVz
 gRLhj7QU4V5ds1l+2Wst8LhJr78M9YCnouVP+G7XtB+HXB3ERzhBVKlYISgQSC2V6eFdSPUXnCa
 7CMU84tmhhzM25KtacYO81mE/RwjV4c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100075

Add support for audio on the Eliza MTP platform by introducing device
tree nodes for WSA8845 smart speaker amplifier for playback, DMIC
microphone for capture, and sound card routing. The WCD9395 codec is add
to supply MIC-BIAS, for enabling onboard microphone capture.

Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza-mtp.dts | 235 +++++++++++++++++++++++++++++++++
 1 file changed, 235 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/eliza-mtp.dts b/arch/arm64/boot/dts/qcom/eliza-mtp.dts
index f5980516eae1..1af68a270539 100644
--- a/arch/arm64/boot/dts/qcom/eliza-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/eliza-mtp.dts
@@ -26,6 +26,34 @@ aliases {
 		serial0 = &uart13;
 	};
 
+	wcd939x: audio-codec {
+		compatible = "qcom,wcd9395-codec", "qcom,wcd9390-codec";
+
+		pinctrl-0 = <&wcd_default>;
+		pinctrl-names = "default";
+
+		qcom,micbias1-microvolt = <1800000>;
+		qcom,micbias2-microvolt = <1800000>;
+		qcom,micbias3-microvolt = <1800000>;
+		qcom,micbias4-microvolt = <1800000>;
+		qcom,mbhc-buttons-vthreshold-microvolt = <75000 150000 237000 500000
+							  500000 500000 500000 500000>;
+		qcom,mbhc-headset-vthreshold-microvolt = <1700000>;
+		qcom,mbhc-headphone-vthreshold-microvolt = <50000>;
+		qcom,rx-device = <&wcd_rx>;
+		qcom,tx-device = <&wcd_tx>;
+
+		reset-gpios = <&tlmm 150 GPIO_ACTIVE_LOW>;
+
+		vdd-buck-supply = <&vreg_l7b>;
+		vdd-rxtx-supply = <&vreg_l7b>;
+		vdd-io-supply = <&vreg_l7b>;
+		vdd-mic-bias-supply = <&vreg_bob>;
+		vdd-px-supply = <&vreg_l3g>;
+
+		#sound-dai-cells = <1>;
+	};
+
 	chosen {
 		stdout-path = "serial0:115200n8";
 	};
@@ -108,6 +136,90 @@ pmic_glink_sbu: endpoint {
 		};
 	};
 
+	sound {
+		compatible = "qcom,eliza-sndcard";
+		model = "Eliza-MTP";
+		audio-routing = "SpkrLeft IN", "WSA_SPK1 OUT",
+				"SpkrRight IN", "WSA_SPK2 OUT",
+				"IN1_HPHL", "HPHL_OUT",
+				"IN2_HPHR", "HPHR_OUT",
+				"AMIC2", "MIC BIAS2",
+				"VA DMIC0", "MIC BIAS3",
+				"VA DMIC1", "MIC BIAS3",
+				"VA DMIC2", "MIC BIAS1",
+				"VA DMIC3", "MIC BIAS1",
+				"VA DMIC0", "VA MIC BIAS3",
+				"VA DMIC1", "VA MIC BIAS3",
+				"VA DMIC2", "VA MIC BIAS1",
+				"VA DMIC3", "VA MIC BIAS1",
+				"TX SWR_INPUT1", "ADC2_OUTPUT";
+
+		wcd-playback-dai-link {
+			link-name = "WCD Playback";
+
+			codec {
+				sound-dai = <&wcd939x 0>, <&swr1 0>, <&lpass_rxmacro 0>;
+			};
+
+			cpu {
+				sound-dai = <&q6apmbedai RX_CODEC_DMA_RX_0>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+
+		wcd-capture-dai-link {
+			link-name = "WCD Capture";
+
+			codec {
+				sound-dai = <&wcd939x 1>, <&swr2 0>, <&lpass_txmacro 0>;
+			};
+
+			cpu {
+				sound-dai = <&q6apmbedai TX_CODEC_DMA_TX_3>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+
+		wsa-dai-link {
+			link-name = "WSA Playback";
+
+			codec {
+				sound-dai = <&left_spkr>, <&right_spkr>,
+					    <&swr0 0>, <&lpass_wsamacro 0>;
+			};
+
+			cpu {
+				sound-dai = <&q6apmbedai WSA_CODEC_DMA_RX_0>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+
+		va-dai-link {
+			link-name = "VA Capture";
+
+			codec {
+				sound-dai = <&lpass_vamacro 0>;
+			};
+
+			cpu {
+				sound-dai = <&q6apmbedai VA_CODEC_DMA_TX_0>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+	};
+
 	vph_pwr: regulator-vph-pwr {
 		compatible = "regulator-fixed";
 
@@ -505,6 +617,14 @@ panel0_in: endpoint {
 	};
 };
 
+&lpass_vamacro {
+	pinctrl-0 = <&dmic01_default>, <&dmic23_default>;
+	pinctrl-names = "default";
+
+	vdd-micb-supply = <&vreg_l11b>;
+	qcom,dmic-sample-rate = <4800000>;
+};
+
 &mdss_dsi0_out {
 	remote-endpoint = <&panel0_in>;
 	data-lanes = <0 1 2 3>;
@@ -572,6 +692,99 @@ touchscreen@0 {
 	};
 };
 
+&swr0 {
+	pinctrl-0 = <&wsa_swr_active>;
+	pinctrl-names = "default";
+
+	status = "okay";
+
+	/* WSA8845, Speaker Left */
+	left_spkr: speaker@0,0 {
+		compatible = "sdw20217020400";
+		reg = <0 0>;
+		pinctrl-0 = <&spkr_1_sd_n_active>;
+		pinctrl-names = "default";
+		powerdown-gpios = <&tlmm 59 GPIO_ACTIVE_LOW>;
+		vdd-1p8-supply = <&vreg_l7b>;
+		vdd-io-supply = <&vreg_l7b>;
+
+		#sound-dai-cells = <0>;
+		sound-name-prefix = "SpkrLeft";
+
+		/*
+		 * WSA8845 Port 1 (DAC)     <=> SWR0 Port 1  (SPKR_L)
+		 * WSA8845 Port 2 (COMP)    <=> SWR0 Port 2  (SPKR_L_COMP)
+		 * WSA8845 Port 3 (BOOST)   <=> SWR0 Port 3  (SPKR_L_BOOST)
+		 * WSA8845 Port 4 (PBR)     <=> SWR0 Port 7  (PBR)
+		 * WSA8845 Port 5 (VISENSE) <=> SWR0 Port 10 (SPKR_L_VI)
+		 * WSA8845 Port 6 (CPS)     <=> SWR0 Port 13 (CPS)
+		 */
+		qcom,port-mapping = <1 2 3 7 10 13>;
+	};
+
+	/* WSA8845, Speaker Right */
+	right_spkr: speaker@0,1 {
+		compatible = "sdw20217020400";
+		reg = <0 1>;
+		pinctrl-0 = <&spkr_2_sd_n_active>;
+		pinctrl-names = "default";
+		powerdown-gpios = <&tlmm 69 GPIO_ACTIVE_LOW>;
+		vdd-1p8-supply = <&vreg_l7b>;
+		vdd-io-supply = <&vreg_l7b>;
+
+		#sound-dai-cells = <0>;
+		sound-name-prefix = "SpkrRight";
+
+		/*
+		 * WSA8845 Port 1 (DAC)     <=> SWR0 Port 4  (SPKR_R)
+		 * WSA8845 Port 2 (COMP)    <=> SWR0 Port 5  (SPKR_R_COMP)
+		 * WSA8845 Port 3 (BOOST)   <=> SWR0 Port 6  (SPKR_R_BOOST)
+		 * WSA8845 Port 4 (PBR)     <=> SWR0 Port 7  (PBR)
+		 * WSA8845 Port 5 (VISENSE) <=> SWR0 Port 11 (SPKR_R_VI)
+		 * WSA8845 Port 6 (CPS)     <=> SWR0 Port 13 (CPS)
+		 */
+		qcom,port-mapping = <4 5 6 7 11 13>;
+	};
+};
+
+&swr1 {
+	status = "okay";
+
+	/* WCD9395 RX */
+	wcd_rx: codec@0,4 {
+		compatible = "sdw20217010e00";
+		reg = <0 4>;
+
+		/*
+		 * WCD9395 RX Port 1 (HPH_L/R)      <=> SWR1 Port 1 (HPH_L/R)
+		 * WCD9395 RX Port 2 (CLSH)         <=> SWR1 Port 2 (CLSH)
+		 * WCD9395 RX Port 3 (COMP_L/R)     <=> SWR1 Port 3 (COMP_L/R)
+		 * WCD9395 RX Port 4 (LO)           <=> SWR1 Port 4 (LO)
+		 * WCD9395 RX Port 5 (DSD_L/R)      <=> SWR1 Port 5 (DSD_L/R)
+		 * WCD9395 RX Port 6 (HIFI_PCM_L/R) <=> SWR1 Port 9 (HIFI_PCM_L/R)
+		 */
+		qcom,rx-port-mapping = <1 2 3 4 5 9>;
+	};
+};
+
+&swr2 {
+	status = "okay";
+
+	/* WCD9395 TX */
+	wcd_tx: codec@0,3 {
+		compatible = "sdw20217010e00";
+		reg = <0 3>;
+
+		/*
+		 * WCD9395 TX Port 1 (ADC1,2,3,4)         <=> SWR2 Port 2 (TX SWR_INPUT 0,1,2,3)
+		 * WCD9395 TX Port 2 (ADC3,4 & DMIC0,1)   <=> SWR2 Port 2 (TX SWR_INPUT 0,1,2,3)
+		 * WCD9395 TX Port 3 (DMIC0,1,2,3 & MBHC) <=> SWR2 Port 3 (TX SWR_INPUT 4,5,6,7)
+		 * WCD9395 TX Port 4 (DMIC4,5,6,7)        <=> SWR2 Port 4 (TX SWR_INPUT 8,9,10,11)
+		 */
+		qcom,tx-port-mapping = <2 2 3 4>;
+	};
+};
+
 &tlmm {
 	gpio-reserved-ranges = <20 4>,   /* NFC SPI */
 			       <111 2>,  /* WCN UART1 */
@@ -604,6 +817,20 @@ sd_cd: sd-cd-state {
 		bias-pull-up;
 	};
 
+	spkr_1_sd_n_active: spkr-1-sd-n-active-state {
+		pins = "gpio59";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-disable;
+	};
+
+	spkr_2_sd_n_active: spkr-2-sd-n-active-state {
+		pins = "gpio69";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-disable;
+	};
+
 	ts_irq: ts-irq-state {
 		pins = "gpio13";
 		function = "gpio";
@@ -618,6 +845,14 @@ ts_reset: ts-reset-state {
 		drive-strength = <8>;
 		bias-pull-up;
 	};
+
+	wcd_default: wcd-reset-n-active-state {
+		pins = "gpio150";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-disable;
+		output-low;
+	};
 };
 
 &uart13 {

-- 
2.34.1

