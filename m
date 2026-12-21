Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833750;
	b=dl7eevPU8CQdKCxRPdqLk5F2O146RHIKNYwAjvD7NNtLi8EXOZ9q+2Rmgqieo209abyq
	 jszkFJH36ALBywZTvSBoyoe+cqXc9HLJ+/4LZHyD5uIUk+fwYgJRmVafu3QR61mSo+nOE
	 fH1U1cJJYc2mb0VIEES1TEzN2ZV0tovhRYr15oW40O/nv6SlktZsdPQc2qYJlrzwRPAN8
	 Bg4PzD4Xw90TnlIeeNurNCRaIZokW8Gh98Pr6ZpyNOY9mefRPKJ25QZqPN+ZdCzBhvrgX
	 XgDOE6VmSqjaV2ZvqwFUjSPAHyVx08oqC/PBeiAM0sNTGAJXfCZIb7NomSG2ksMVi7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833750;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=btlcSdqV5jTYTQSssW3pWW39iKegzCvI972FmwWqElw=;
	b=CnwKrjYrDvvPWbaCK0+7dB/Idx+4UR0LWPKLu/EsLztsZf83lwgy5U5ajUoMZxZyYPDk
	 A4tkRPv3cuS3v7aDI4vPN0x0C328xgPHDzbDI0bFkpPGhAJwNlog34D1op0Xz8moMBuzh
	 9ptmMymt3aJhlKHS6VhvhN5S/LH9e6xDHgV6PnmZMJ+h9RLoA5ooXocFpH9/0483bbmmX
	 oefMK7Oj4mbj/l6vOW9F7S/MWCo/5DK597jDJlY0gOqjsa7pl9ibwrRz6Mytr3WyRfpKr
	 XiNhFxfWKVOq0BKuL5LhBNY1KpcHf9ydEBtsFFk0E6aTM1+fG2IpyQxwlBEXlan6WAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dhuU8ai7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WVlcBCQU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA1DE606A333
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:15:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA1DE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dhuU8ai7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WVlcBCQU
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aXwn1986138
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:15:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	btlcSdqV5jTYTQSssW3pWW39iKegzCvI972FmwWqElw=; b=dhuU8ai76ediYUuF
	TBPCtdVa0ARgoQfPZZDc1GAGJsVMN2Ddc0natEtRap2l1wFXUuLKzxbp4NTiExR1
	o5+cqikVVUp0Oddk8TKRjuE7n8GP8Wt1h8B2G0W56f3M8sPYTu9mxWbA82oBcQQ4
	HRqResQd72Ew/m+bi1F6vSxEJ8m8OUbwmTOJkATc6xrt9hVipCT9NQixTcPAJGgq
	5Yfayhkhr9WCEKCZMMvwWkgmf0vIHkHwKiRAekAFlLnY060VJ4DeXsv3ZYpSD3Lq
	0O5DnG5fEO2unOkNCBssIOUesJ/9XVLcyDCEUIr8BOm61vdgYFXNHL+jwWY3Edxl
	iv19/w==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrw3q0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:15:49 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0578f1d51so63356275ad.3
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 22:15:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833749; x=1798438549; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=btlcSdqV5jTYTQSssW3pWW39iKegzCvI972FmwWqElw=;
        b=WVlcBCQUX3uWIwr3GI2tJ5fZ8levFTJiinQ/wVL6BOjoO/ci6XI880J6JAlWJ2o2ot
         FoU+J2RVRUY49/kTg7/BpIYddPyQ3dBU6xwCl3yUY9wkGo63nxUJQsg7aG18T86kHhpe
         YYx9vETKgy/jFvf+PLiDlSQRJrJF3hxs85rhnbIz19ewIEnoiT/ZQN3BoY5vdSzj41NF
         rAGrj/s5vQKWA55j3YOFLTmF6lGGKSaL+ZvZr3TlnXW8HF5U4fogD2KlxdGfz8cwRQAs
         pvnpvBh1o0OQ7hI2Tu0TpHzZr/7n4S07r74fkCKw2hJ9c75u4z9YYsKp2epxLoiQ99Nn
         cptA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833749; x=1798438549;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=btlcSdqV5jTYTQSssW3pWW39iKegzCvI972FmwWqElw=;
        b=ixZ7tkcURbHQ15N1ps9Knw6jbefLwMbT/c2GPuKDZf5K/S/cl0jUm9M4rhIuDYxmOP
         Elhi4x3wz2KKWVNZ7SCUMC4VYhDJpLP7y1cWOXmeSjK/SwSJ1Zl2iffkaHTiLymjQ2+4
         NlfgDBlRdJ21SEoWhBtaT5ZEiDhDh8rV0fsZqS5ua9wj9yYJj1VTcuxsh8JBNv85pp9W
         qRghkp68evXhHLBoYokzawx/C4yDCJltvJC8RNnz2zLbdkJQKF6BcP1hO/ohm26rGMJK
         551NT3yMf3T3z+uvqpWILxhy9L/r/B4Rsi5n7/8DQev8ETiqWRquniuP3uxwoixUvQ37
         soUQ==
X-Forwarded-Encrypted: i=1; AL+hErFrTx6myUrdaOTOFA19FDHyfGyObrgb/x/C8RIV0rjOX8YvtlpPcruRmPZJx0pqe9CDs2thY2uVRf8T@vger.kernel.org
X-Gm-Message-State: AB4q+uHXnGL82cEcJw4talgDVEQzMl68RbLSoUWSka6/Yi0gaXUMPXs8
	7EHMEjWV5tW1w8Bq+nXBk7hHO3cs1YkBdXO3RbfK3OttWsPsLBKCbuP7i7DRYUIEUksxeQOb7GE
	CgX2ICrL+QJSCnu9/GRUeTmCPFJIgJrLPXj4fXXnSILRANwcjFj+zYtnINLitoZo/
X-Gm-Gg: AZFdTZe5PrR6tcMNU0wW0HDT/oRjhXVm6n0/rumZJ5g8FC4AhPbcfTwRmVKWhrkrST9
	sEt3MvwG1pA+isvdTwmrEnLY+Z5iqH1uhwmb6iLdXq+iG2AFIbAcZ2c6O4nvxa4ADJsoIBopIP8
	bc4GQoJiaugz9sfecy0RZO767rpcu8oZp3eKPC2Rk3HkKvKxCXOOUbNwk4zQ1CG+EO9YvNmWESS
	NQYzqvQqLxQd9MwM0lStaIAHyFM5obPoeZKW/Cg17XQxjHtY9RV6dOZfGSFwpsRhmJ4keDcOwph
	Ql14eMW1lv2Lwj9NEVdbo5vKdu2Q5C4bKokOhsQhB/Zrf5SuXa/ibZrlFXH6e2bzv17+RMrh1tl
	r3vjPGdlMmw31aRvZryi4CghxNpVcVfr0KFIaJwpcNQag4ho6zYvUJ7aF4iSGchJYii/KZ1m3rf
	6x1JKv+sR1
X-Received: by 2002:a17:902:f711:b0:2e9:66f6:7894 with SMTP id d9443c01a7336-2f590d89901mr51217265ad.40.1797833748684;
        Sun, 20 Dec 2026 22:15:48 -0800 (PST)
X-Received: by 2002:a17:902:f711:b0:2e9:66f6:7894 with SMTP id d9443c01a7336-2f590d89901mr51217025ad.40.1797833748227;
        Sun, 20 Dec 2026 22:15:48 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.15.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:15:47 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:04 +0530
Subject: [PATCH v4 06/14] arm64: dts: qcom: sa8775p: Add GP M/N clock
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-6-48b583f54dd6@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX5nAnHY6czeMW
 dQcyeYHM93xkPoy4QqkSrDcZow3Jm15T3o+wT89Fz3oN0zdmntAPyz+VtU/9iqUaMgC0LHE7GwV
 MENu9e2pvVD/lVub8r1wGxL0c3YT7Ns+HskBXpPY/sR9591IQUyNUwAEuDWwDb5sdNvEAw1dp06
 A/pOXm1qck+wRm+8BYLss67I1dFeuIJYVfxnYaPoRKObct8Y6hqD4wcNvERYbDVnBLShLe26Xzo
 q7hduksamuyZ8kVUNFYZZehvNRCbHh34hbicSgx54kblcGX7qdD3mEmP80n4OBt5yQ7CKXYPYvJ
 UgWT319zGLA4w+oOXDNCXKQUjZtyipftX3j6Yw/9KwPw4Vf6Yvpc+8wGxIv86GMkCppEPxZVfzl
 haqnLPwNjn/SGWeh2a7Ooh3hsW0bK8p16D26AN1bBxxMrqCULLFJsG37bKVAhRqsw4rBbiaR+NR
 qmd10Ar5prP8SAcK2pw==
X-Proofpoint-GUID: Fb53dVvk4DlZkdmgofdWjm3OyYFDIbFn
X-Proofpoint-ORIG-GUID: Fb53dVvk4DlZkdmgofdWjm3OyYFDIbFn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX/2Xq+gDsooRO
 LCUcC4L9c7vhL2VUciKnD+vCtmePeuOSd1i2uUqzS2grKOvBd31GbDEM7Dn/nVJYkmRQub2Joa1
 vs/5VC3QW5IV9enprasrznJ03g9FWpw=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b28c415 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=qaJfFEnBwp12TzHMd1oA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for SA8775P.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio35.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
index 0be39bb9de1e1cdbb7d67a992172861a5a10a05a..4bba23df8a95d306867e22c49981dd8c22d4a6e4 100644
--- a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
@@ -1849,6 +1849,20 @@ lpass_ag_noc: interconnect@3c40000 {
 		qcom,bcm-voters = <&apps_bcm_voter>;
 	};
 
+	gp_mn: clock-controller@88d3000 {
+		compatible = "qcom,sa8775p-gp-mnd", "qcom,sc7280-gp-mnd";
+		reg = <0x0 0x088d3000 0x0 0x1000>;
+		clocks = <&gcc GCC_PDM_XO4_CLK>,
+			 <&gcc GCC_PDM_AHB_CLK>;
+		clock-names = "pdm", "ahb";
+		#clock-cells = <0>;
+		pinctrl-0 = <&gp_mn_active>;
+		pinctrl-names = "default";
+		assigned-clocks = <&gcc GCC_PDM_XO4_CLK>;
+		assigned-clock-rates = <4800000>;
+		status = "disabled";
+	};
+
 	usb_0_hsphy: phy@88e4000 {
 		compatible = "qcom,sa8775p-usb-hs-phy",
 			     "qcom,usb-snps-hs-5nm-phy";
@@ -2515,6 +2529,13 @@ dp1_hot_plug_det: dp1-hot-plug-det-state {
 		bias-disable;
 	};
 
+	gp_mn_active: gp-mn-active-state {
+		pins = "gpio35";
+		function = "gp_mn";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	hs0_mi2s_active: hs0-mi2s-active-state {
 		pins = "gpio114", "gpio115", "gpio116", "gpio117";
 		function = "hs0_mi2s";

-- 
2.34.1

