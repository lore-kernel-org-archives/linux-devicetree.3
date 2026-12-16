Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380823;
	b=3hjMD7Lzw+nQQOK/AbP4qK4REFzPwA8uzGdQclrwo9lNjJ0SFXuVQmArJ57tjpTR2qV9
	 H+kUJ6Ls+DETAxul3Wp0BB2VakoTHU3pYzTSMlsagTeOXT7OswJFCZYDreBYtSfHM7XHL
	 7wzn3Gp8i+92BBBaC2eAVF+xWq8V4OMU9blrl9GMp4GbtM/Y/BTfk/JTnb8JdzGTnHwK4
	 wC6vgZe/WUgYSF3Ufweqzo8SUUnvqweM0PBDlOMDiD41h7Dw5bJtH5Wc4pFTOzOrmDtY2
	 DWhJcn8y8glogxxoC0QXorr12uqe+7S5c9TYV6qGUCg4pUEv0gUs8EaIPOMPBLJfvQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380823;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZHPed4C9y0jY7qBOcsm+e+kjcujK0pyTqz5Lk6y7V7o=;
	b=Qwxco0DWhGl79FMTo3b+Qyk6CNPY9N0/F9M/rQXblAE3yz9l1FEMvwky6/lhNtteq9MY
	 RTJmXkLrbRK8NoQEM4hX+y7xfBrnhjWiBh5Lrq9iYH7MUy1yKBcafTnTCpSAGOulAyKve
	 AaTu4giK4NoQ7MbZgyr4NgDw6JSJ0CjbklXhH5Q99rKwfg9L+Pu25QwDo3fWecCSv4vv/
	 WZzQfiP4sPeB/zVuQ7nB1PH6MUsGwa4cR7Pc5ge7oDRDQPpju9wCVV3+wX5C7silQp5Mb
	 M0itj8uevFZBKyna5mLcebTVs7IqBjMbY7131ebiJkV1UeQT6t8y/pBu5TUdatDgvvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="P/aOAGIU";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ghqqPwVk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3347C606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:27:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3347C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P/aOAGIU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ghqqPwVk
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGPDs3683770
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:27:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZHPed4C9y0jY7qBOcsm+e+kjcujK0pyTqz5Lk6y7V7o=; b=P/aOAGIU3zEZYDJd
	R2FwGtBnC1NtzA/8OzXAeXtkazGMuwFXAPWJ3ov6MR3864YgzGpSttPBgtII1dT7
	lw7SVccKz0ELF23ZTVWz/hnEqg11m7ws4yGCOnHcV5locnvqhUkdMX/v1v/YNj3q
	kyoTeqJ8StU17VnhOZguEHdPvUj4A3nABGgGrz5+lQLmRn0p4AD41eWkPEOZAwPR
	0Pig+KQf3tE7zLjnJTXv95wVPfVk9J5vo9eLw3HeQ+MOFOklHJ26wf7GzCHbJ6BF
	ag5Lx1dLzFwL+7eJeOuGVgBTrZHQstOiaSfhOIHF0aXPOgmjpM49+/PdJrqeKrEi
	vZNLfw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp58wqg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:27:02 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55bb7f70b06so26674561cf.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 16:27:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380821; x=1797985621; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZHPed4C9y0jY7qBOcsm+e+kjcujK0pyTqz5Lk6y7V7o=;
        b=ghqqPwVkbVoI17GqOOa739BX26obqeiCxOyCKX/a1u2PuPQJcgi9ccPO0I9OZh16fX
         Pg/0a1r7CiFnYHO2znNOiNuGX7WaggkNx/m+G4crUFYyCkOUlcmbNZFcBJHCu8BMqq8E
         GYC1/6M7q4sIHfu9dCkvWKBXNbtH3ZBPIASd5efaGC8eZrnybmLAYPdWsoxk0ElgdIdr
         OdtekK7faRWXgs5zWujNF5tJppPJv+2lYmKzcp5q1OU9Y2ji41/QJYE9xrtFNCzp/gK9
         CnYdbTdAEMCf6K8hxmEfG788TLTO364ylhGmuJ64/I9qp+XR9dFK6qNFuvCrcoQQCO9o
         MgaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380821; x=1797985621;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZHPed4C9y0jY7qBOcsm+e+kjcujK0pyTqz5Lk6y7V7o=;
        b=UP79lw5GKvVQHg5hCerChX7HhCcWaRW2e227mdYThKfRgREzn9eXPIXS633t1dRnsR
         UzKJF7l1qt++9dnPN6cv1xKZjWEKbZXlpCfimXq6W84ayLHbuXwYREy2/IILnWGdXX4Z
         1/dUNV7/8BhDULJYE5JS3tr2dl6cxmZEQx47HmU+X3iULFS4j276UWuPsK4/iTKxWvwf
         1U1pyJclLDJh/gas3sMxncKN0UNbHNXbXIcjSsxmrFaP3PD4Dt0em1i0UmexQTBLuWem
         mGlPeFPy08g8an3xUzM4+WKXLRhr761wsJ00EsAc8kF82VljSDT2gjs+6rs8RknEbnnC
         Yc1w==
X-Forwarded-Encrypted: i=1; AL+hErHVrZ2lgQ+RyWNcS7RJcFkhFeEx3hraUBeTker6mcdGp+7hn5RYPH5GQI21BG2zlWBqR0w0M42SaPmH@vger.kernel.org
X-Gm-Message-State: AB4q+uEoA13Ympart0t5yhOqLKpT9DBNmK8vTEIDgb8NWySbqZgqyHI4
	lCdS25UtxEaWxTccABMOdMmwHy5aMpZhhCFyoulm7Q+s42nvgxPCjfrsTdRllejpIQNGpmb2KSA
	unHc0kEnO+BH7nEqsvfLHbBCDQygOWjkr4v3onV3C7NGuBf4gYYI63Si2nYPVQ4KB
X-Gm-Gg: AZFdTZcD0nKzH+40PmacQhtJKtSsK6i9QVzX5eBB544p0Zw/ns0LmKS9xKqhGBHjXJ1
	1YAwiY6bXimrAzeEU/UdzWc0PNT5cR+Z2hTNYVWUxkSVQqlN3T4x7Zi/qQPgCkCC5cagMKdS0g7
	c/HN68wvP3uMT+fpA4poTKA6TmoVyE3oJ7Ex0Pkktb1N9wunrfDQ0hebTt8pVVk9Av0cqwSiP+d
	1StoI0rJYYDM/MpZm4fchiwOcb9diq1lEIRHEmLV12N8oKA8C62NcERrBNFL0jRZrmiat9W9kid
	C37/hpOYTD29EJ2VJye960fKaz0j+Ixl0y5VNFisGVXwUYCCMhpZaitpi2N3UURRyFXHc4WoaQM
	sOtLp7W+K5uAySkA9UqYyYjoKdaE+rvloFh38wUULvS6Q5POLGjd7IxXlj0LNTv706UO99W4V6I
	NClTHZCrY7DDc4WZwv+xMMM1bCqp8qAQLSk697m7cH3i1tPwPWVvix85obkVgaM8kMNdXvWNi8
X-Received: by 2002:a05:622a:1a8f:b0:55e:2ea8:7d9a with SMTP id d75a77b69052e-5603fddd50bmr7238061cf.17.1797380821344;
        Tue, 15 Dec 2026 16:27:01 -0800 (PST)
X-Received: by 2002:a05:622a:1a8f:b0:55e:2ea8:7d9a with SMTP id d75a77b69052e-5603fddd50bmr7237721cf.17.1797380820733;
        Tue, 15 Dec 2026 16:27:00 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:58 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:25 +0200
Subject: [PATCH v3 18/18] ARM: dts: qcom: apq8074-dragonboard: enable the
 USB3 host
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
Message-Id: <20261216-msm8974-usb3-v3-18-22f424155c58@oss.qualcomm.com>
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4971;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=2GWC5/RQnQSXRZCW0xkBkL3WIc50vqdRmoK1chHz8z8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdquLWjxQQLJCC5XnPcPKQlon8gUipFNAyYUC
 9fPlVU9ZLWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHargAKCRCLPIo+Aiko
 1Yh8B/4kZrc57ercrWE6ldwOND0YuEbR83PPYvIXvyJ96Sk/hdvIkjAxRJQ/1cKa5O61ejVhUfy
 VoePBOc3mJeRvTyshrfRGkkH9vi9YUXTE3bxJP+UwMlnoNZfFWT0FHyDsPIzrMfrmHiNv7kVRPj
 ++b9G49VYsm/KrpK/jC1C0aFhwdR6yTMThY19Gh5JGUEnSqDQZ+pc2U3R/oPp1AoBmKac1bJgHP
 M8XBgS4c1k65dCS3ZUsvzB6kEPclf5lJMa3iNZTGeTT86dT2KErACbkdyGoqKqZWTWJJTy5ibSP
 0KtjGM4Nitk2kCNXoAUyr2+j/emROM2zGzDb4JRwEC/5oCwJ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX/7FFEVzwRd9i
 CqTTDjw9ijrQHKqSdXxxvRN7yUJpsB+NwaREo63M+gXsXJAYBz2nquwCcrHHnhUluVoMkl4e4Qh
 ZGHXeR0yobHZh0ulk9pcWvukAtv2VAo=
X-Proofpoint-GUID: RQ-uHob3Qf6YdD3QIL_TlXZLp7Uo_ot6
X-Proofpoint-ORIG-GUID: RQ-uHob3Qf6YdD3QIL_TlXZLp7Uo_ot6
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b21dad6 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=LsSa0ZnYZ5vObuzexS0A:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX6M8DMUQ8zZ5x
 jeugIiOdyKeCZW0Fp+vc958xQBZLGtjYhsaMdM59WN25HKtjO2mW76XKnxerxcMmanUvKoY73CD
 KMMvKF6XqkfRlnhpAJ5eiiPR80HMZOkF2TnWTP6AFIVI8jKSeNEAaJHHn8dNZBtw3o71ZzYgoZp
 3+FvcmvNqxsWjp6G5xYo6ybAuQShYXI4bYsLFH+OcPkhCuvKU1FYytLcsAbHYk8cxn6pJml07zt
 f8rzfmJRQuee4ZwmjMz8OsqCGOHvP3G4qsQPr1usKl/5kZHmlKXGlyKlLkPYQ4lEc30z/eCSpv3
 QxwXNiQKr1sG1en0izLQw/KPW3iPpLMmmkiuM1W+JXoDMjBscm6FlaO7hEZpEdzY5VOPMl6rqBH
 eLN9sHV+hxLltopuYmcQUckCiGLmf7/JBcH2xXL+ERahyPkmvYwm54kdxsaKZYjs9EthoCA8a+d
 lQr5m7caNdCQVujYYNg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001

The USB3 port of the dragonboard drives the onboard TUSB8040A hub with
the AX88179 GbE controller and the PL2775 USB-SATA bridge behind it,
but the controller is disabled and nothing describes the devices, so
their reset lines float and their supplies are unmanaged.

Enable the DWC3 controller in host mode together with both of its
PHYs, powered from the PM8941 L6 and L24 rails, and describe the
onboard chain as device nodes under the controller: the TUSB8040A hub
pair (with the EEPROM-programmed 0451:8041/0451:8043 IDs this board
reports), the AX88179 on the DN2 port and the PL2775 on the DN0 port,
each with its PM8941 reset GPIO, all powered from the always-on 3.3V
carrier board rail, modeled as a fixed regulator. Both devices are
SuperSpeed ones, so they are placed under the SuperSpeed half of the
hub, where they enumerate. The remaining DN1 and DN3 ports go to the
two Type-A receptacles of the USB3.0/RJ45 combo connector, describe
them, so that the USB core does not treat them as unused.

The SuperSpeed PHY is required even for the hub's USB 2.0 half to
respond: with the SS PHY left uninitialized the hub connects but never
answers enumeration at any speed.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts | 158 +++++++++++++++++++++
 1 file changed, 158 insertions(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts b/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
index d3ae6c6a6f83..d272dbfc85c7 100644
--- a/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
+++ b/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
@@ -23,6 +23,56 @@ chosen {
 		stdout-path = "serial0:115200n8";
 	};
 
+	connector-0 {
+		compatible = "usb-a-connector";
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				usb3_p1_con_hs: endpoint {
+					remote-endpoint = <&hub_2_0_port2>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				usb3_p1_con_ss: endpoint {
+					remote-endpoint = <&hub_3_0_port2>;
+				};
+			};
+		};
+	};
+
+	connector-1 {
+		compatible = "usb-a-connector";
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				usb3_p2_con_hs: endpoint {
+					remote-endpoint = <&hub_2_0_port4>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				usb3_p2_con_ss: endpoint {
+					remote-endpoint = <&hub_3_0_port4>;
+				};
+			};
+		};
+	};
+
 	gpio-keys {
 		compatible = "gpio-keys";
 		autorepeat;
@@ -50,6 +100,15 @@ mpss_region: mpss@ac00000 {
 		};
 	};
 
+	pwr_c_3p3: regulator-pwr-c-3p3 {
+		compatible = "regulator-fixed";
+		regulator-name = "pwr_c_3p3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
 	vreg_boost: vreg-boost {
 		compatible = "regulator-fixed";
 
@@ -477,3 +536,102 @@ &usb_hs2_phy {
 	extcon = <&smbb>;
 	qcom,init-seq = /bits/ 8 <0x1 0x63>;
 };
+
+&usb3 {
+	dr_mode = "host";
+
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	status = "okay";
+
+	/* TI TUSB8040A four port hub */
+	hub_2_0: hub@1 {
+		compatible = "usb451,8043";
+		reg = <1>;
+		peer-hub = <&hub_3_0>;
+		reset-gpios = <&pm8941_gpios 6 GPIO_ACTIVE_LOW>;
+		vdd-supply = <&pwr_c_3p3>;
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@2 {
+				reg = <2>;
+
+				hub_2_0_port2: endpoint {
+					remote-endpoint = <&usb3_p1_con_hs>;
+				};
+			};
+
+			port@4 {
+				reg = <4>;
+
+				hub_2_0_port4: endpoint {
+					remote-endpoint = <&usb3_p2_con_hs>;
+				};
+			};
+		};
+	};
+
+	hub_3_0: hub@2 {
+		compatible = "usb451,8041";
+		reg = <2>;
+		peer-hub = <&hub_2_0>;
+		reset-gpios = <&pm8941_gpios 6 GPIO_ACTIVE_LOW>;
+		vdd-supply = <&pwr_c_3p3>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		/* Prolific PL2775 USB-SATA bridge on the DN0 port */
+		device@1 {
+			compatible = "usb67b,2775";
+			reg = <1>;
+			reset-gpios = <&pm8941_gpios 10 GPIO_ACTIVE_LOW>;
+			vdd-supply = <&pwr_c_3p3>;
+		};
+
+		/* ASIX AX88179 USB-GbE controller on the DN2 port */
+		ethernet@3 {
+			compatible = "usbb95,1790";
+			reg = <3>;
+			reset-gpios = <&pm8941_gpios 9 GPIO_ACTIVE_LOW>;
+			vdd-supply = <&pwr_c_3p3>;
+		};
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@2 {
+				reg = <2>;
+
+				hub_3_0_port2: endpoint {
+					remote-endpoint = <&usb3_p1_con_ss>;
+				};
+			};
+
+			port@4 {
+				reg = <4>;
+
+				hub_3_0_port4: endpoint {
+					remote-endpoint = <&usb3_p2_con_ss>;
+				};
+			};
+		};
+	};
+};
+
+&usb3_hs_phy {
+	vdda1p8-supply = <&pm8941_l6>;
+	vdda3p3-supply = <&pm8941_l24>;
+
+	status = "okay";
+};
+
+&usb3_ss_phy {
+	vdda1p8-supply = <&pm8941_l6>;
+
+	status = "okay";
+};

-- 
2.47.3

