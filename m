Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833763;
	b=b4ebpSkG3xEVm39ZegnP4KQmhkxqO2+anFZUkNGxSB1ybqs09tsXg6EhMQdCCMxd3R7M
	 OnbBnvvwOLvILtEKCIzkoZWx8WHvnh8+8qVihJ7JJTSisrCQV7bWJGEqNCeSMxjbrPocU
	 9U49RoHkebOtJDttPbjkXR1l6/F0ckiyrvq/mRMn4F1y+XAdZgN78CBF8ryAa+R9TsbuM
	 w/hfGJ05G7QkAeipbR12XL6ywYI8SpKDjBv5kdp4To6inSWTuUr3OiCSctlIAJTyFWVEI
	 3sZhRyViC6eGk0ew0wXuuB31or/jRNoIG3CrfOGhBvroX68IKDITBhU0W4N+wsnt8Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833763;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8ckrSPVsjExE0zofMEyb/7LGF90QWOS3C9OwQZge+cQ=;
	b=PZVwI2/LO0ZFihvfbSg5lHN+tQw2KCfcDb8agNUhiKY4qGjj1qvUGEE0XIfOe9MhqDp1
	 oBR8EJs+tvnlx56XeMFn55OtO7YyoIclvzX7gqwnP2k4a5/XmxUZWG3h+KTdzOOLGwFk0
	 6LvhOQXP0kcMDpQ/H70p0tIj8AF12AD7mwE1aE2qpfQ8EW8AhWA4Cqv8PCOryA7uBn/dL
	 Us3rMKuqeKqCifUl8VkvxC66/cd0Rir49yMIt7wATlzELiy5XTXYNdafxqJf537OqSJKS
	 Ru/ad8Y9tI55hqsPMe/Tdr9x0fFcLsY4wO1PpGh5KVmPEnCve6QVNiVRDK8HIunr15g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TPBrV1BH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mp5VKz5z;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F24FB606A336
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:16:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F24FB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TPBrV1BH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mp5VKz5z
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aZMV1414370
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:16:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8ckrSPVsjExE0zofMEyb/7LGF90QWOS3C9OwQZge+cQ=; b=TPBrV1BH3vQuBW9o
	lrc9IklS1b48DL03WePkp0bo1jJc2CoEWbW+xdtOjVoUubC/X8gVz8+jcLw0yC43
	d9GYBp3LJdqvax6KcMP3iCiE8md7U7gVswwnE4hX1Xv//73iyu2zV0TeAleA75Xs
	EeWGa5Rq8wSJab/X5kk/d2J0gNe8JWiLrhkYVkmWtj5XRMc9l6/dLM/PzUV2SMQs
	N0lLC9gPKuvow/xE66Qu1XmMxQCAyorrDHhVeCQ5KpXE98rHFtBku3/mEYGvKncX
	ZzX7VC3nvYQSjRkxbYjVYbhPpUddS+Icj+Wv8aw5iHfh+5ctqulV5kA3g78KD/jY
	gRRYCw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj544xbh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:16:02 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f533b196e9so49398235ad.1
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 22:16:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833762; x=1798438562; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8ckrSPVsjExE0zofMEyb/7LGF90QWOS3C9OwQZge+cQ=;
        b=Mp5VKz5zb/z45Gwp8u/TyTP3T4XEmhTq2h4IWtKpNy/83HE2gzxgw1tHVacjDZZgCv
         2Xj9ym69MchDfN5zZkEaYcZUOc2RqSzCyzowY3JXQ+Fvr2gks+cPtszM4pd5FTgmqdp8
         pMbe2tZC7CZNsIgAlOecS3lGozcMGsOTlrKqqq5m9RGu2EkxFGUG2Q6R/g5l0JooAT5o
         uhO0mlOyzUADeiyitWkEEA4RGkd5z6KaLPcUpKEjlG8HXcxRToHhcu4uc1mL9V5AVX0Y
         EZdWvHoWFpGYn2Y7Wa5YymDbJq+e4UGo+oO4WKccDTwxocZxeL7ZR+whpIXxHHNo3H9s
         k+Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833762; x=1798438562;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8ckrSPVsjExE0zofMEyb/7LGF90QWOS3C9OwQZge+cQ=;
        b=FRB602/gT6xBRDTXb6HfEHoFdGMKyiy6UvHpTvKegbzY0HMS4fsvKkL2zjjoEKKtaa
         kU7rkdSWVlmooRA1bclAA0sUmv9O4ajJinS7omyNJdyqMcCoP6Z1qY+vzMqDUEuVqAtm
         mjiBj8G2QmzwbRyOCtyZsGhCzkAVr7k12C4WuzBQygKGBwJ0TsT1JgHXTQ2i4ksUN5eY
         2u1ToBy4l/fE0Cc+rZeFhDnYTyd/Eq4Lt+SzwyTkpaWWJnC5i56JNWW3F0q2gFWv9Xi7
         uslkrd9KSCPcoHjRcWdxS3MBcU9eA/aLsWPnwPBdglhGWr1NtFvsxBUEQc0q4beAz1BZ
         6L7A==
X-Forwarded-Encrypted: i=1; AL+hErFAKQMo6kFtMhMmGiTmpSwjpVwhuxLLucNv90RtmPMj0W8ipW+H9UnzoiMO/jtVfDAZVY4N1Bcqg5ty@vger.kernel.org
X-Gm-Message-State: AB4q+uGB26+APfW4AFSq5S4YiTSAEpFRG+88D7raTLfbthHH9gcVyX6j
	hyr9Vpo25N0Rhc3ty8lZhlV8jgEnr3pOgfTobSILLpiaoQ+T7n9rWPnl8OKnn+rLXoloYb3Jopi
	boUbuVxnBdtEUi99jqA5qr2luvecmMqCkjeP6j8Fvi7xLWtxyikZl0Xogqodc3R0g
X-Gm-Gg: AZFdTZeTt5o1khUfw9JPOI8l9NR8yuKtsdguFkV/762KDS5ZHc9bmEUAyg9LT6v7i75
	7AFiwc84AlslCL57Bo7MAX6kpYRAWf5dZJAIIL8tBvtBq7t3pTeVKel/ds8G4IZYtffxbdQxowt
	FN1ca100B3LtipFUl7HILAx04Ox8HPLzEHuvbyV7wf5miJjW74taZc3ORgqOqIvLTNMHt+z9eYT
	c6TQvBIFuB/j4E6JGd+VZJynG2gmhjxNWyZddC2x05lSBlmE8WOMmI14iECgkLXOk3mDsOOZCXT
	c8CfIDElK0aCGanvxxIp4NFBIQ905LEnb0tn3g5Cg7/G5dSpQOWKZHpKSRa/H9BPHGfCN18ifbE
	gXQ+9ZA0+MhAiuv1ETsVL4QFFXv5d1NxJh0ji2rJuEd5zmO1a1QyBGa1876mfTEszG9FZLOZyC+
	06n33QO12e
X-Received: by 2002:a17:902:f54e:b0:2dd:b795:9cb6 with SMTP id d9443c01a7336-2f58cfcc617mr54330065ad.21.1797833761533;
        Sun, 20 Dec 2026 22:16:01 -0800 (PST)
X-Received: by 2002:a17:902:f54e:b0:2dd:b795:9cb6 with SMTP id d9443c01a7336-2f58cfcc617mr54329945ad.21.1797833761102;
        Sun, 20 Dec 2026 22:16:01 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.15.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:16:00 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:06 +0530
Subject: [PATCH v4 08/14] arm64: dts: qcom: qcs615: Add GP M/N clock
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-8-48b583f54dd6@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX/sHRWXxv4RhK
 j6Kq/zfQPMOPnByc3PYt0OMnZJ8+g1ioGcnXrjVzWyTHB7ALq8IFXmVpQUvxUcxQAjITMLDRN4h
 ifIzhtzDoXu4eHPXRDZC8raLpIV94dJEaeKRoVZku5zpPPjxB3twC3KZKLCCRiwvlbAAQHSLF+y
 7Qm+mf6lkgqfkVqr5OwAJpehdw9betPHK6uK9ttRS3oBMJaVJ/XZ1gNUhgBfHoLY+ZmVqKCxn05
 Bw+pDrwI5HFPT2B91Ah0UVh6R8eltJ3K53AaUcd+QfRLJYEQicJNFUR0y25H8RVGULr9IYTBuQb
 wb9cKj6N13gWHwOv6kmAo1bDEeA1Sm0MXmv2ZvSqB80PSBGoZoK4V54sVePQKHMwvyrg410MgVY
 QQbSbyjqjQwKOESJNn2KPrFG/he6eB9IZ3Bg/1Fugl/hUVX6PUnHoS1qvRDFwA9D47Cw8iSr5FP
 kFNd88Ria07UNFqEOlw==
X-Proofpoint-ORIG-GUID: KvMrT8ZpwyQFsSmS7at2JoFXUsj0Nqju
X-Proofpoint-GUID: KvMrT8ZpwyQFsSmS7at2JoFXUsj0Nqju
X-Authority-Analysis: v=2.4 cv=SNXXx+vH c=1 sm=1 tr=0 ts=6b28c422 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=pimPiyicOD4MdmKq59kA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX8Je9nLKQSkMV
 JPmnD4ky+l5npb0XL8LNtLsS4XTkiu55AdyEYkdg2adVB8HjRFvG8vR2eA1ZxvwqD0K8IgXbfkG
 1ZB9FxBSuaK5FJ5depFH/zPRKHJ/qk4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for QCS615.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio29.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/talos.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/talos.dtsi b/arch/arm64/boot/dts/qcom/talos.dtsi
index 1d74e459f892e7aa65296850816dc9ebaddbe3af..a6f195509ac2e27a4862e49e82cd9a0fda67d153 100644
--- a/arch/arm64/boot/dts/qcom/talos.dtsi
+++ b/arch/arm64/boot/dts/qcom/talos.dtsi
@@ -1626,6 +1626,13 @@ cam_mclk3_default: cam-mclk3-default-state {
 				bias-disable;
 			};
 
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio29";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			cci_i2c0_default: cci-i2c0-default-state {
 				/* SDA, SCL */
 				pins = "gpio32", "gpio33";
@@ -4031,6 +4038,20 @@ opp-202000000 {
 			};
 		};
 
+		gp_mn: clock-controller@88d3000 {
+			compatible = "qcom,qcs615-gp-mnd", "qcom,sc7280-gp-mnd";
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
 		qspi: spi@88df000 {
 			compatible = "qcom,qcs615-qspi",
 				     "qcom,qspi-v1";

-- 
2.34.1

