Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833802;
	b=wkyXzD1e1Vio7/BR7WOC/Xb0Cole1deqWRpyOAMQGxYJNLprP5B54UeMGar/eOEenxwP
	 M1rFllGXplbq0Cbe6G910GyYbRRFrwcDYERwjgME4d3UJsCOs7WA9F4wNdi2X4Q55wbn8
	 bjYaOnCNJXQo2P4th8j+R4G3Yca8NF2MUnVYnlSF4kC7QtM2ahYd1N48IshvF/ZZ1Fnom
	 B//zxXnUHq5BhK/Yr2ab9PdFWB2LVvu49DevqSk6XMe+alFzRMbf5OtsEMa5XIqt8ZZFX
	 yE8kKjBxIIW3lXFHkVj9AG0+ZRGekp0VG3sQuh3XOwGHeiEY6SFTkybv/4bgxxomkCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833802;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ML9tCq3/n1qFsbS04uPlTWAzQeW8dZ7EFn3dXWXTCpo=;
	b=KfFR5uBHWDHxyaZimBjs+OD3+KlpGCJa9qaha1DKAUaMNyGUdaoYEW4OTL/mG+brZCFt
	 5UfExVS62uN7WaYvY0mFGOJKJ2FFki56yh3s7D2T9Ud8r9NuB5cm1Fv2K9CXWEO/iFZJ4
	 OIUgryM3hleMk5LVCJivTj74YHYwGJ5DOW3OxGiKplcrB9/ugEsfgqiZ9Cl15rfsjbQTF
	 gwQdGX4rSY0IMOQyJZmRDv8kbq0u/acUJDR4RQcpCnT2KNw5Zt+jGU3dsq/rS6zokd3K0
	 WXOTTGwv/BGzjoGZh0W9cISxwBSPSWWhvaFyLH/QagQ54ZMfvpiWhQZrdVu6JFH6TNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="GNl/tlrF";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b4ouPFe8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E807606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:16:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E807606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GNl/tlrF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b4ouPFe8
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4afmS3602938
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:16:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ML9tCq3/n1qFsbS04uPlTWAzQeW8dZ7EFn3dXWXTCpo=; b=GNl/tlrFukqYZBDs
	h8Z/xO/hIGsAq0MvkeOirswTIzcgWdvkeHoscsrLHPHcXR449VN2RAgYG9/T0XZ6
	gHWHoM5DLxLXFY8gIkknfCiT3RZn+Ot/oLZblpzD1Oqm0S+nZcoFZM1x6Oo1569O
	Pamprc8B1RjLqn/ynp2C/FxSdyDZAyO3o1JTg/yYGvYiPy8DIuij/w2BKhbkBxpb
	3Fug2wEWOx6tDPeO/Ib/fUxv0FQFbZBVCB7cPh+WTm+sfbY+q1MXNCJwNcffKxi0
	rLZ3tciCrlvx6ItKgsiYhwlHUn1lMdNjkr+QZmGhIfwQ3deugD+QS5CXrqII+kTa
	CZhnCQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k4rxw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:16:40 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e0d2faaaccso2683428b3a.1
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 22:16:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833800; x=1798438600; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ML9tCq3/n1qFsbS04uPlTWAzQeW8dZ7EFn3dXWXTCpo=;
        b=b4ouPFe8jvw0inP5HFsB3/MZOkNbTDfQWr2BnZPI249tIjPGPB/R7Sh9R90Cj28hu4
         cvWL/GaFD5txaMdzMJBZKdEefXxle6NBrFS+CR4VkHnovpEvuAD7tyHjYGbv449ea7tq
         YELWYm0g6qUdQPkD8sxS5jmQdDisQnaqAOow9g/nsMb99W11kb0hKZQm7CskTVOO3+Uy
         Ekgyqbr+VNQBPqI0Y460nFQGrna+J0JydwgwlK/hCvCPo3RzfOnVcl7dnt8482xCQ88f
         UI4qRJeidPpRzMkGF45knwrsg+kB5PVG5k1E6tFnkGoD2fTOPMOiomOwJaZQUwsyIidy
         ktqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833800; x=1798438600;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ML9tCq3/n1qFsbS04uPlTWAzQeW8dZ7EFn3dXWXTCpo=;
        b=PwHFck2iHkkPkcNN7YKQR1RT5j1dFik4anBCuTQeACbXj+d6Bk+ywGzbVhZdvPgUMO
         bK6g4tY9EX7LYxiFu5g+p/p80ypMFVgWu/FL7QyQN0QMi1oOdODMDA/V0os+68I/v7Rd
         YobKYhoHo/o9VpIIvYVpYMnImXXdHXIvXpvcddiQoBhfm3RRzL59Y4SBdloonh30eRs9
         4+Rx47pn2yeUEYSdC/ju6ifI65z6n2ac3civJN/xeR8HKMWFUmLmKwIsxdbljH93W0w4
         QsUWPLYmmdS65GnajF/jM0kE2VWWRWAt4lzMlv8WQWG8Pc5wGMfwf1f+MUyGVpywKccS
         OOtA==
X-Forwarded-Encrypted: i=1; AL+hErGDI8yMSPMRCU/kSh20YuQ2ejwbOUoDNfyCOvg7/WpLZVj2IHBx+2IV5Eqw/WAHVhL2VDIthZEHBcMI@vger.kernel.org
X-Gm-Message-State: AB4q+uESHVvrLr+dLkhevjSwKobgbLc+20Kd2RX6tL30lESnjCum1AIy
	tUCaqSPlhNgEQ5LsGIFEAZ1eAJApXhzBPm7q+eUo9mXdc/0F0IW05+UQcQB0aQ1MGCZp9ngSq2e
	mTMzn95cP2ddvKyRBFSnAGEqAEBTdJKhOc8yMEG9/X6BkgJKNDG4KQ+k62iT/gkaC
X-Gm-Gg: AZFdTZf4Y7X4oUq7QZkEFgKL6ruTSHqOdcU9fhTZTEN4tunW96oItjEjj+1K8EE1Iv5
	aqzRfVI3xheXZomJd2E3EzI8MqOjc0WWaaoFY9f7QPNNiZecOR0X6e+Z7pgWHrWP0o2wKc88Wae
	H1n3iF7Se+fSQCgyrZ2zP45QorCTotwEcq562oYaNp+r2Bc0JdKjVRQZg6LYOmQ8j/DDgKkHa7B
	liAzQ0sfTNFaqCdW5uBHIXgCwezpa1/gNQu2FA5IYnbFZ7vBbi2TEIqb9CQFYLZ5S13/XcXxhae
	fwEaeWQIf6uEzGmG1ab3TzzRkYE2/TjgOxI+5jbrX+fQznjwizh6/kopIilDSN/h/qypA2sxmM6
	2n9jp2jOSB6JLXHQH7ywaA+eJOmxxVzRJP4oPCYgAW/rB3i7ZqcaWvSegNXXjaq0e7czNy2hIVr
	aabTHlgg+Y
X-Received: by 2002:a17:903:110c:b0:2ef:dd60:39c0 with SMTP id d9443c01a7336-2f58cca145bmr50981005ad.9.1797833800322;
        Sun, 20 Dec 2026 22:16:40 -0800 (PST)
X-Received: by 2002:a17:903:110c:b0:2ef:dd60:39c0 with SMTP id d9443c01a7336-2f58cca145bmr50980715ad.9.1797833799842;
        Sun, 20 Dec 2026 22:16:39 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.16.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:16:39 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:12 +0530
Subject: [PATCH v4 14/14] arm64: dts: qcom: hamoa: Add GP M/N clock
 controller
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-14-48b583f54dd6@oss.qualcomm.com>
References: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
In-Reply-To: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfXyxC7cGmT6ULo
 aIbHXPE7vytSXXt8xO+vbWlYyTvXmqeuwSc8DqiA1XNka/6vV6aplbYd6G9XzPtGb54MZzzqmyK
 DKYIuQEZ5T50z8FghcYFASirxsrvTeM=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b28c448 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=DO2NJgmpt7y3e2KGL1IA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: BFGme-5b3QynV_JSunGaX2U-oea_-8BA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfXzVbQ4QlbbuJM
 iEDNUYsMmmGJnqDwTU/AFjhlTzFkDdLtltMtKtLwuwekymQ0sFp5yTl7m0FSb1W49jAD77Ujp/R
 ExuJxgCm1+BiV0iXpvFxTUY7s3updMxZ/KQP7fR4PDytROXwl4AQLxaIVAZeqvU5LHrQLCI4aHq
 LaeQDV/3X+PRpFNrCwvh0QDYzXZOn1M3kPkUJkdA65egFiG5OjQfYgW/F6kffZ0CZ9t/WMNRPNI
 kebjj0nqa8L5px9eNtWsQ87kEZ7xyeR87Ol43hv5eBTOid/gHbwcdRXKvEWEq/YIatoHXe+DHCm
 2QflA5SFdAb+AIihDpP366a1aJk0ftRnY/f20nO6JwfWspBPoAJy7c0A9P09H1rWDZz9ybqdhtc
 z+tdC6SOLuCs+g+j4vD8BdvWRljWKDjJwBRVCqBPgmi4y3/Fb4ThHkDCBxGqLbB60OYIfSiIC3u
 PClgVZ+MbokTm/FV+iA==
X-Proofpoint-GUID: BFGme-5b3QynV_JSunGaX2U-oea_-8BA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for Hamoa.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio53. The node is kept disabled by default so boards opt in
explicitly before the output pin is muxed.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hamoa.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index 7d540e8394522471484bfecfd54af05dba036bd2..012f8960f433a900384b2d4c0fa374fe7f051326 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -5126,6 +5126,20 @@ opp-202000000 {
 			};
 		};
 
+		gp_mn: clock-controller@88d3000 {
+			compatible = "qcom,x1e80100-gp-mnd", "qcom,sc7280-gp-mnd";
+			reg = <0x0 0x088d3000 0x0 0x1000>;
+			clocks = <&gcc GCC_PDM_XO4_CLK>,
+				 <&gcc GCC_PDM_AHB_CLK>;
+			clock-names = "pdm", "ahb";
+			#clock-cells = <0>;
+			pinctrl-0 = <&gp_mn_active>;
+			pinctrl-names = "default";
+			assigned-clocks = <&gcc GCC_PDM_XO4_CLK>;
+			assigned-clock-rates = <4800000>;
+			status = "disabled";
+		};
+
 		usb_2_hsphy: phy@88e0000 {
 			compatible = "qcom,x1e80100-snps-eusb2-phy",
 				     "qcom,sm8550-snps-eusb2-phy";
@@ -6452,6 +6466,13 @@ qup_i2c12_data_clk: qup-i2c12-data-clk-state {
 				bias-pull-up = <2200>;
 			};
 
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio53";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			qup_i2c13_data_clk: qup-i2c13-data-clk-state {
 				/* SDA, SCL */
 				pins = "gpio52", "gpio53";

-- 
2.34.1

