Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336564;
	b=H+Jel6oAxuSz2dO6hOn0/Iuy19Oo3Ad5LxeO7T8pVAPxLLuiTpm7CEY2RrtlJ0XsYR9w
	 pD20eq/RZEyjDhYOFYOkL2W19cBDYS2IYnx0BQRbN64BCbNxn7GJKbRVoz1MG8vyd+uEY
	 zzg8yezufuFE+J2pXUbXq7ChLzCBXlQsko8vYO0cAzQEWuxUREKaWhA0zg6yYVtv1WKmn
	 fVkDpGu499zj5Wxwl7Fp8QTCtSi0S0wpe5tC/eSnqgj79ka/qRn/XpT3wZsdTjvjCafKM
	 A4MFWcu2YUCAwRW2Ub3YTOga5KCcrrThLqwRmzeWB1a8VPDbLyjBFTOzhotF3ASJt9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336564;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NEYD/L5D4cBrA0R8xTMH3lpZKVwWSEMqyYShqM8DUMw=;
	b=c3JBFv0RUCP+ndJLrqOpWq1JvcTI9T0Nea8e1PgBupiqpOlFAMR9Kx8gXpFWpeLQeyF+
	 f03pt3QjUKn2M8C3I7rDWiuWE4CBbdG+lJTOfg4IdWgT2MQy6xP5AzoS3Lxkn7pPOWZFp
	 ZvUVWZgdIaJAWdWEu7OEEzw7a0WiOG/A3uUHHmQmHG7MYvl8J/zOStB/EcMdHlGHRZFKD
	 rba1ZQcn95ipHCAFOR+n/f77MMUwRJNmzXnTlcjj2EBybpiEuU9xyTaavE39j+7ca0yUC
	 AXlZIcBVCSaPmAqQ9qD0dzcpImKfriqQ/qpA9L+EDm5BJqP2+LL8YtfrbHamIXd9Srw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TB56umjl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U0d1GRuU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE92A606A324
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:09:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE92A606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TB56umjl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U0d1GRuU
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U3SO2434005
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:09:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NEYD/L5D4cBrA0R8xTMH3lpZKVwWSEMqyYShqM8DUMw=; b=TB56umjl3R+DeB38
	Lp2CBZF1blDM+suV7TEFR7Kd/P+8bYrvRhOXoqAglEFZa4lrwcwNAEFElMix8UpK
	RNaKRlvOnKvZNqYztMHUCy6JaOkIsd/8F0oXqZjLEdcsWMZx4JWg1L5l6wQ/p06+
	DmLqEj2ABhF8xE+ZU25RuJq5/Q7tJuAK5Jwjx5Fc3uR8r4gFcVdrxzXqyCCQvftz
	A77uiy++0APgBXZ25wa5h/hGIkfQcFwPMo7dJRVgwGvVbR6M2BiLpmeUTfUF8xtw
	FsG0uIadGG02dsSPIx47ryZxMnAX/BpKqxeQh2MQpnBY9R+8l5V8Fw3zPwIVA8ff
	LpkPDA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e18tw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:09:23 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b933ce3f96so622986a91.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 04:09:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797336562; x=1797941362; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NEYD/L5D4cBrA0R8xTMH3lpZKVwWSEMqyYShqM8DUMw=;
        b=U0d1GRuUYiy8Ft6L33fEdkDz80kn7LgrvrPFqA2jluJAHdi/iQI8GUZvacaXoFgPGY
         Sa0UwoQan0cSLN7DQ81fjl+BMwbvdQt1XqtIYhyKapoW0B4oONxLnM+h9S0UmRZjoXw0
         7jZxkGvRD63NdaWx4zzuWN1YZp5JO9J2bhCevD31kchpWlyV+WWJngBUfm8cKsmHDFcM
         DrTIAteXA3V2Pa9kRBcm9Jr1GdHOIfftmetHew/Lhux+91QfSxUdw7wuaam+Um/HBAPq
         4kdbai9KaqchAtROfcwXum7LLg0sSEgSBlV2IRIFYC2wEDqrFdRojY4bTwzwqNuuJ1zG
         25XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336562; x=1797941362;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NEYD/L5D4cBrA0R8xTMH3lpZKVwWSEMqyYShqM8DUMw=;
        b=a+Le3LZul91oJJkUqN09QeYLFAE5/8lyanUHY5Uw46xdAtHY8xCBtvO5jBWveHRz3g
         lqf/kWDQmfALoT7yudIx6j0iVAyNZ1FRi5wQNZLjpdwakIoVVMLHqc2bgysytD92+rwJ
         zhGQbVbUIj01SThO0EjHixMfJeNo8YY3szr8EWm1nxg+32HsM2JnckWgPZsGvh+6E9B0
         Rrc2wXljIGTtnv6u5tWPeTovHr8SxKowInTW6sZzB7u0cWBfWzbNQ58rjYxMnsM9CQfK
         a06uHJu4KtEBK1f5lpRNQNQiRTsfP2Ig//pkzGX3Fm95QxCF8dWHqKvlECOKLhiz0Maj
         kLzg==
X-Forwarded-Encrypted: i=1; AL+hErEUOFbNQMZRcBmnIxBLUM8YQixL1eRxZGNPCNIxYeVHCkNRCX8Pqf8lzfBiSAunoNuo3douIpxEMkXr@vger.kernel.org
X-Gm-Message-State: AB4q+uHCsSZCeTYQU2078qXG3eCL2ROVMGzanAPawmEhtQGLuz/ckBA1
	K7wSxHHWVLtfEH/ApUyw+qGs4MNk0FG5AGzeKCmCanaAft/8lyD9s1JzauDaSsIiOTvzOSvTCrA
	Smo3TiDhFNxVaD20MREhECpN0xomMdF2X8SjJJDicaxXxdyK/NBjvR2qT+2hZE6oR
X-Gm-Gg: AZFdTZfvSG0+vzNj/1NA3pqzghVRJtn3WlbdI9j70An1TCADqMyQrndS7G/mcNR1dUh
	zu9LKmu6mg+89pBKENkcf2MTdWgBqqOM3hPNdonlEGC/ZnZ4kp2TMZB9tHNECCg4acZajtwqdsl
	NYBjgBNVmdqt7HkPlqq0oPYGYbTwQ750r+0NoNzEQ9cY//AsnXziLz9HgIYdmaQflFp1B8znNxN
	LTqxAR9TnE3+2gKW381dbdPIo5ri9I6sFPMoZbiJJhZtLaIR9A0MKZroCjDQwByYt37jdOEm/Zv
	JljkMSmAamRvfum3K//CXH8reEtZz2d9WpiKSHci/Te0GmtLZc7e7U8EW4l2Yc1IcWzPEfZ3CEI
	eGmsJxOOUzUGucZl4M+ti9WSQo6t9GvxEOXcJymg0FDlpCqXO0VIlCjPoFNbLoFFYCtk5L5rnLg
	9k0xc=
X-Received: by 2002:a17:90b:5390:b0:3b5:b5f3:5305 with SMTP id 98e67ed59e1d1-3b931af3652mr1829844a91.16.1797336562435;
        Tue, 15 Dec 2026 04:09:22 -0800 (PST)
X-Received: by 2002:a17:90b:5390:b0:3b5:b5f3:5305 with SMTP id 98e67ed59e1d1-3b931af3652mr1829810a91.16.1797336561878;
        Tue, 15 Dec 2026 04:09:21 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4acesm3716665a91.7.2026.12.15.04.09.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:09:21 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:38:51 +0530
Subject: [PATCH 4/9] arm64: dts: qcom: hawi-mtp: Enable camera subsystem
 for Hawi MTP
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
Message-Id: <20261215-hawi-maili-camss-dts-v1-4-7ab989575adb@oss.qualcomm.com>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797336537; l=2900;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=cKFQMSflPTpqQzTXqc9ijMrkw7kTt2XIjLq6hv90TM4=;
 b=jNyAYESqiXymTYntmL5uuyW31tTTLvkg77Xz8/nawkNUN//O8fg2xUg73SaaV3CTrEFvbLujZ
 +2XWtsBn6L8DZMr17qwzc6pEJ5T2mvgAjJhrLqO5vPf/zXuLWZgYgSm
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX7313BKbDVY6F
 sQy4y9dLE2PYbdE9KCJeGy2RYA9bThZvMXBP/u+AP9rXor/UzAJrupNm7IKHksuSWOTFDhXfBH1
 7xuG2V2em4w3kKNVoUXjkv8cN1fk3jk=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b212df3 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=2OLIcDlHICjy9cVqpt0A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: oyd55aNduJoXC16LkFM2124z4w-vBap3
X-Proofpoint-GUID: oyd55aNduJoXC16LkFM2124z4w-vBap3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfXxSs9ixDg4O7f
 0uda+BYvMLPbqWz5MwLxFeCfA5vkmedrbF3JLewR0ySdQade1bK+PMX8OYGjM2XXRBa3Gfpw7BL
 LioIRCRp5Am0AB0nWPxPnx6+93C60xIdppz4pqaSSP7fKuZUQGr11Ic4CofTpHbjtaHpML+sPYt
 9cMfyUNgZTBY3RRc45ggGglZcPoTxJ/GG9wqMwA2jjRGA6FmO+XxcFEfD7EgSU6r6e/1ZiHIi8J
 2pm2TAhlE+uTdVfBINQVDLGO3EJN9+YqoywYHpnyjkIDY++dtdfzL4mAoB07nuzDpOS9ITQWmLT
 hOq/XdS+JfIs/YmR6BZRQpjw0PV+xJnIbL7ai3Ekzxtz6bpPJ5tNziUK4GR5nyPtoxGDSXm+R+/
 b3XkC9H+dfszmVPHD3EG4l6IndRR2eBko/Ary5svtIcEjuKBtO5xK/h17HmFua3CkYHcKEdJR4E
 CG9KGYSiaoP5VRiX2qA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150048

From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

Enable the camera subsystem on the Hawi MTP along with the S5KJN5 sensor
connected to CSIPHY2 through I2C0 CCI1. Add the camera master clock and
sensor reset pin states on the TLMM GPIOs.

Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Co-developed-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi-mtp.dts | 73 +++++++++++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hawi-mtp.dts b/arch/arm64/boot/dts/qcom/hawi-mtp.dts
index c38e5fab7a2cb29e9237c634d75c6a687a988ac1..af41044aa9cb2f7e9ef0b5393f62e1a9fd8ab1c9 100644
--- a/arch/arm64/boot/dts/qcom/hawi-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/hawi-mtp.dts
@@ -7,6 +7,7 @@
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/input/linux-event-codes.h>
 #include <dt-bindings/leds/common.h>
+#include <dt-bindings/media/video-interfaces.h>
 #include <dt-bindings/pinctrl/qcom,pmic-gpio.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 
@@ -780,6 +781,71 @@ vreg_l7n_3p3: ldo7 {
 	};
 };
 
+&camss {
+	status = "okay";
+};
+
+&camss_csiphy2_in_port {
+	camss_csiphy2_inep: endpoint {
+		data-lanes = <1 2 3 4>;
+		remote-endpoint = <&csiphy2_out_ep>;
+	};
+};
+
+&cci0 {
+	status = "okay";
+};
+
+&cci0_i2c1 {
+	camera@10 {
+		compatible = "samsung,s5kjn5";
+		reg = <0x10>;
+
+		reset-gpios = <&tlmm 3 GPIO_ACTIVE_LOW>;
+		pinctrl-0 = <&cam2_default &cam2_reset>;
+		pinctrl-names = "default";
+
+		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
+		assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
+		assigned-clock-rates = <19200000>;
+
+		afvdd-supply = <&vreg_l5m_2p8>;
+		vdda-supply = <&vreg_l7m_2p2>;
+		vddd-supply = <&vreg_l1m_1p0>;
+		vddio-supply = <&vreg_l4n_1p8>;
+		vddio1p2-supply = <&vreg_l2n_1p2>;
+
+		port {
+			s5kjn5_ep: endpoint {
+				link-frequencies = /bits/ 64 <1248000000>;
+				data-lanes = <1 2 3 4>;
+				remote-endpoint = <&csiphy2_in_ep>;
+			};
+		};
+	};
+};
+
+&csiphy2 {
+	vdda-0p9-supply = <&vreg_l1i_0p8>;
+	vdda-1p2-supply = <&vreg_l3d_1p2>;
+
+	status = "okay";
+};
+
+&csiphy2_in_port {
+	csiphy2_in_ep: endpoint {
+		bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
+		data-lanes = <1 2 3 4>;
+		remote-endpoint = <&s5kjn5_ep>;
+	};
+};
+
+&csiphy2_out_port {
+	csiphy2_out_ep: endpoint {
+		remote-endpoint = <&camss_csiphy2_inep>;
+	};
+};
+
 &pcie0 {
 	status = "okay";
 };
@@ -934,6 +1000,13 @@ &tlmm {
 			       <119 2>, /* SoCCP */
 			       <144 2>; /* CXM UART */
 
+	cam2_reset: cam2-reset-state {
+		pins = "gpio3";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	key_vol_up_default: key-vol-up-default-state {
 		pins = "gpio101";
 		function = "gpio";

-- 
2.34.1

