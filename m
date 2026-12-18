Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599537;
	b=gxAfxJh+wS72DgZvbtyo5IfWGbOVg+5GqX6v3y9GufuElYq427OQq6eRv+//ibgbbdn3
	 nDsZmDti0+nF9M36uai3ufeum55oZpcdMnYvIT0LbQvhiE2mSMgvUhsTa3L+XlG5QiM4P
	 PWKTKaZSSpe6ECM0DTU0fcJi6Dl3nEL9o+gnq3bCf2Mn4Gv+6KN6dFjgGPwASzArEoZQW
	 4c5wxBYBUt7p4ez2VYWqPlqr9n4BvN7lrtRSY93FEYXwTDb3OqdmzT+eECtLnDGdWNyOQ
	 +ijGLsmc0arwMEiW1ezTVZRJeu84m9jcabD0ZZz7aKKcISFBFkImlzvyYk18uUs+FBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599537;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=h0+a+U0+thgyz91SpPUm15hDxA7t8rdvZI8aFQ7mbbM=;
	b=ZC24+EKwyoSm6jTzGypJRcNndehfb0dp+y30kBQF6+b6LIsOoeWuxcZPhx/8fExwy40K
	 O+e7hZzi1sdHavMvPHI4MPY2VB90ujX2RGnYdSAoZLl6MW6qM3YZ7FCHL2aWKplecFp1H
	 si53jbb+yhye8tiOVS5D7VEfEHI/iOmkrlTLfSQU7e14ew0ytQMbx/S/0vSey2y6EeFgq
	 qa7VmsT+KxKnQ98uQaawtJZAZQktCsUZ9Mb5DaOW9TJytzquS6ueRT/bUSuNSGba9IFjJ
	 szTuU4tw3W/OX/khghXLjDP5t68we/f3Lsmziz96jOAQ5sTb5y69oy4Eh25GehF/95w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FWw2K3fq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eGxC+Tdt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 150C6606A698
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 150C6606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FWw2K3fq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eGxC+Tdt
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfsNe2436754
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:12:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	h0+a+U0+thgyz91SpPUm15hDxA7t8rdvZI8aFQ7mbbM=; b=FWw2K3fqsnE5kXn9
	QJgTbeGbt1BIrfF8RtnYVdcIbQ2ziD4AKLanB9TWcT58feVKOvYGh8AxlT6bV23s
	IboRB7VGh8Aamko4E+nEF9dZyJuixRL3YXVjb4ldJ0u2AemTMTh9CEFXUUWXty8B
	o7JEGkMwh3dj0LmjC1RIzyCc3Rl9vBQHZu4d3IZjCatNP6LzAHpfZjZolh0xGn30
	V5GAyhrJNBwNjfyoyD7TdOzlWKphThZSgCCaRnOW8Qxs741igo9iLN9Br8m3ZiHJ
	M8FIlzgDRDOegj29EyzEtGIs+dJ448YHRkboUDtbkTKsSxeREbP5Xm34DUUAiPMA
	cdxi9g==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a2s60-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:12:15 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0578f1d51so30951455ad.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 05:12:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599534; x=1798204334; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h0+a+U0+thgyz91SpPUm15hDxA7t8rdvZI8aFQ7mbbM=;
        b=eGxC+Tdtjpleuwwjiiprbga5mZg/fa8B45bML+CkinVNSouz1rL/zuuI3GXgD6zhpq
         +NXRGTcUvKi09VgIm5OrEUqwJKbILMcnMfTMMuV9ULkSHqPQ19jsJPCV9P+DvtSpwU1C
         hpvKThHmK/N1Mt/vBN/C30bXPqMgQiGwC6St9EJsMoNPIQaHsa3kEdmdBXfuSHozt2+v
         QkFuXROaQqYy5f9ntU3ilSO1G/rmY8NU67HwD9cJCE/oihKmdG4q7NVRAgevjbnYZ2kf
         WhKR9aCJItqDlv0Ig3s1dNfCQ2xrych+vkoGmSJHHPDMWmlvI83XuAIyMQ9ZI8QPorte
         OmFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599534; x=1798204334;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h0+a+U0+thgyz91SpPUm15hDxA7t8rdvZI8aFQ7mbbM=;
        b=QjIXViJgYMm+/UbPIlgnVNuBuL3ShNLIc5/X9e/0FDcmN3463yLGgm/nqLiZpnTRaa
         +vp3i45zokFsogEMkbyXl1sFARaeJ3y6HGmbRGRJby4NahHrFsUWlkTCxTPIGopy+vFp
         CvVeAPGfZ8TiaTq7htxG5LAEU9We1ibUtHbVUi9g6AVYXktKGe6MJ67zzkVM9GNT9eax
         5ypBU5XQCWG9R6zlUmynEWa9vMQQl+ep/2u1RLfp8/+ftpUab9QYOVQfkDhGt6w0QvCo
         FTP1wtGx3OXf0o+/mZdVqCQnVyGEeVyW7YgAdQ0RbXM86AdJOucIUv0cAEJT7EDXKWR5
         7+yg==
X-Forwarded-Encrypted: i=1; AL+hErGheqGfNg9F3g34jZAAzqk0VCxhFhDM9itjpZfwy1LHetvxWvw7mImxGok1OYkSUh3fyjsFN8XgpQ2A@vger.kernel.org
X-Gm-Message-State: AB4q+uFGaxcfiNMoK27xVzsUl9+TnfawV8117cEuE45GBwPvR0Ed/wks
	UDzF/89iQavkK4kQvTnWriiP+A6vY6Yayi7U2LJBxWXr+83wYn9k/moGzUNfXwadIAsxg8p7XZZ
	EduInhii4TfE4hKAxm8woItMy3S4ox/K9sSFPLvb/QUjw0Iq+yKrmdlHzNbSwguS/
X-Gm-Gg: AZFdTZe/BEQjyLbSFN9WvHrSKZTwaFImpZaHm+a+NmwoNFRhBFatXt73U0H3MqeoCiz
	QmsuSV14waRldb40ynQBCOfG0lNVZ5M2icaGjGjcJ2XMq00Jj86UP64YFtniflmAikFlqjYfjq0
	NmW9XXhVXM4Hkrj41ZrenB02WujWVDDlm6YpCoH6K1FMWOQxpt9l316mcAXkVaQakycpMn2E/eA
	YhMncNG6g34Rj+xwFwfo5EdZ+fPqS2GtpCaO09Ho0ChoxXkYtJUqOKYcglQVOSo9dNdFEdF8ZSy
	yrXLObxRh6iyriP/za+QxBWp7tHZG0Lum0w1hELYNP150KMry/z3XZCB5ClgmrcUFyB7XGjQS61
	BDthMNy4jwh74lqkVbt0iaMr54yLin2BQ3CIBocGZz4VTw4ytefNkwYpnMMf/hGqnLnCo/a4xcq
	2GpnhB4CQPPhXwB8/i2HFX
X-Received: by 2002:a17:903:2351:b0:2f5:38f3:3f1c with SMTP id d9443c01a7336-2f548caa856mr53293575ad.21.1797599534505;
        Fri, 18 Dec 2026 05:12:14 -0800 (PST)
X-Received: by 2002:a17:903:2351:b0:2f5:38f3:3f1c with SMTP id d9443c01a7336-2f548caa856mr53293175ad.21.1797599533942;
        Fri, 18 Dec 2026 05:12:13 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f55970114asm31724415ad.74.2026.12.18.05.12.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:12:13 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:41:52 +0530
Subject: [PATCH v2 2/2] arm64: dts: qcom: eliza-mtp: Add sound (speakers,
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
Message-Id: <20261218-eliza-mtp-audio-v2-2-d2783c6eb803@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797599523; l=7425;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=/YIQ9dJvUEUoKc/VwmuB4EzUhdEqLXzMs/QAm7RAoTM=;
 b=Gp+Rt1kfygFKiMRjXlPRLRzU3J/lWFLenc5ZQTMfkfytkrx5xVVyyE6nMz7KhCtMp1zQk+eKr
 wH1fSuoURT6CE0nA/jcjrf1utkEy1ws9Wb6sHsv0at/l8MrJk2tCD48
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b25312f cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=nu9baKes-IsuLHFeNCgA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX9H+CavqaPFjX
 35QeiZGnsT/WSANJn6rtIiPaH2H0+58o1/IuT0D/heI3DXHDC6X1ILbZfUlLbA8EwucI9qBslP7
 72hDYYKvFiyTuMedv+W+NE34H9N1HzrE4z4QpAQxCKJcBZQInuuyc2nUMf76ZY+xYWHs8mFC/ej
 fK3MsfAvxdsqAUMBzo1Zo0vXSBhZ/JwQ9BKsRTiilnCkpRhOJL0XnoyzMt/T2ls7jPOycr/7RuN
 gn/uZLWJeJq2QInRqdhHOv3ksTw/NzNdjTeunSex0yGK26++yyP8353aGIt1yMu2HdSeHayPOmJ
 DcqHW88F1RFVXwQ+1DrxKYBUT7wCqtvhgpd7k46Vjqrww4UfJV2bqvi3K9Vu0oKYYAn0PbxSxbc
 7jiPCQX3s3UVumWeIg9NQXyurMdgEwpY7rgtJ/SrwPAFkAyPeysQb489C/teb5uubunZkJyH8lP
 hWLC+ofcCCsZ3dOE3YA==
X-Proofpoint-ORIG-GUID: jo0-zSYdJClvs4OmMVoVlwlR-AinagoE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX/DIvpQrj2gnb
 3BDMMMfGB9YuyK4ahov9pTpT4lE3GE9UlCxQret9pqs/BgHHJB+3e4TkWB6qMoltD+5GlPgorPM
 3f/3Yr3M6QeURVZRl26wLc2GU+pPAqA=
X-Proofpoint-GUID: jo0-zSYdJClvs4OmMVoVlwlR-AinagoE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180052

Add support for audio on the Eliza MTP platform by introducing device
tree nodes for WSA8845 smart speaker amplifier for playback, DMIC
microphone for capture, and sound card routing. The WCD9395 codec is add
to supply MIC-BIAS, for enabling onboard microphone capture.

Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza-mtp.dts | 233 +++++++++++++++++++++++++++++++++
 1 file changed, 233 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/eliza-mtp.dts b/arch/arm64/boot/dts/qcom/eliza-mtp.dts
index f5980516eae1..dd79f63c363e 100644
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
+		compatible = "qcom,eliza-sndcard", "qcom,sm8450-sndcard";
+		model = "ELIZA-MTP";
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
 
@@ -572,6 +684,96 @@ touchscreen@0 {
 	};
 };
 
+&swr0 {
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
@@ -604,6 +806,20 @@ sd_cd: sd-cd-state {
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
@@ -618,6 +834,14 @@ ts_reset: ts-reset-state {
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
@@ -671,3 +895,12 @@ &usb_hsphy {
 
 	status = "okay";
 };
+
+&lpass_vamacro {
+	pinctrl-0 = <&dmic01_default>, <&dmic23_default>;
+	pinctrl-names = "default";
+
+	vdd-micb-supply = <&vreg_l11b>;
+	qcom,dmic-sample-rate = <4800000>;
+};
+

-- 
2.34.1

