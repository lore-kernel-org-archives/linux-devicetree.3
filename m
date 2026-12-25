Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798182564;
	b=D8O4n4Lm5PAOGzNVmN8OPdVjMqPB9ib80pS0D1yNpA+AudhhznizQkJISE+WlA+UuZCJ
	 v+TP+mZSDQiU34SAngZq3yteXUea64SPzUyNGELuKpYccMt2/L81LD/ZK7XHY6BAOVrMZ
	 zNxJC7j+gSZsE54ESjz15HBHQWJlDzga+Oqs1IxMs59cCWe8vt9/4Nj8uQUujIX+m6YKV
	 X+sy4KnSNuITNtS/+2XDTlRZsMXn6vAHcOH2j4gvPuxFtnngEnyFo8i0TuMyxu0+d+Avx
	 tBB4zZ5qyWkV4XtpEe2Ti4ggvYJfKzVdQnc68eCHHrGX4wpnKtD7DtS06rTcNnhVQSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798182564;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=B16Ia2kBlcClxF2PsA1YIK5ruRBnFXmzzXydgwq/lFE=;
	b=g1wA32FGkYTGjboWCxYVGU7e8LIA6UvML+uzrd7taL/rJR+Q/gtXKtrDIwFyrw5p69cu
	 FVNLIOfbfG+xBnRCRERbHGM7srfLSduKuJjxp8bvS/OXdP+W9k+pzJzp8AANj6l0Rpcqq
	 dBxsTzmrj5xVxBgoWsjaCSoFEmey19aZsJnUo8zheG7lZbOWAyJEm/BjOwFbbNTSzJybf
	 ViCjQKhWjzuZwUL9JbZtaLAVSlz524WT4TbdB5CgMc7XAa9g+DG3zrWvzIHntYRbAPTFY
	 EjJGFpsmlBIVm0X4sk2WgduAenbTZON1c00NsD1+O3Rgz3riyDCmntjudsZutGzqVlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=etWVh8x4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="d/cdfCFC";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6BE7606A31A
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 07:09:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6BE7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=etWVh8x4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d/cdfCFC
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP6IeOZ501026
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 07:09:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=B16Ia2kBlcC
	lxF2PsA1YIK5ruRBnFXmzzXydgwq/lFE=; b=etWVh8x4K1Esgy4QP4moeyDyLgW
	7Ro3DHJYtO+bmgJ64QmXWL43rDuUxWy9u6M1gaHLsc77wReFex6eCD/ENGiG5i5r
	LuDBg6HYtueUvwSVLszOmmCIu0tqZFJxbKKXou+IbKioT/zXTASO2+KkmI+aTPyK
	/Ole05scCLSAPMdoMN7pt/ONTw5IGOthyeULX+DDg8SFU3MY4dmVBC8WPIswGrd5
	M4d6nx5ZdxnvU3fWvIo3hOTFKvlYTs+38nT6S8CxBFHZaDBeKgvqgsJsg6qslBrq
	mB/xGG6Ur8w0Hn9dmyhh/4Uv1EJRFAQMwSVW06IS2kqFFT5PWCg9A1KSivg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk3wg3fe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 07:09:22 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38aae88a7b5so10885711eec.1
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 23:09:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798182562; x=1798787362; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B16Ia2kBlcClxF2PsA1YIK5ruRBnFXmzzXydgwq/lFE=;
        b=d/cdfCFCILMK/EcNLiewzwy1Lj+YombxI0NuKfJWKT9uloQXA20edwT7VwNM57g95p
         oy+bX7KEKt+MGHUXV2EvmxRjdI4YFfGHfCjADq9Z7DLjT8OsxqCnLAP9apWKstn+HjV5
         at/2cv3LA6GaLi/pFfoSEjGNVn1mIhDkKKNacOHDqnx1i692MU9Q2eDS990WoIUGbANf
         4tQQMhyhRJqV72nruGvwF9iqjUEMF92Fc1S1Jx1zv0q12hFSnI3gBIJ96NKkStI0/z5h
         WNaa0W5G3OZAdprRZVXPTijLkzWojQCtfndlCUFkE6pu/Z8AwiyvykAAgxSu86AIghnN
         kICA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798182562; x=1798787362;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B16Ia2kBlcClxF2PsA1YIK5ruRBnFXmzzXydgwq/lFE=;
        b=S50Qts76hzzB9ZfbGNuUfgHPFfPS8X+ARsYo6yVHP2e+cUxwgPJRDDlBvT6W7M0LbS
         UGsBF37OMSF4/iSS1IUEl6VVocrkKomq7hoRdmqOZZRnc0h9P7lxhxa97K1/5iw7KXyo
         SXMNHeMPizaqQHZPyZB2+Pxzu7DGL8U5CDwhScbjLRHfgXgE5VfhBE27vod7disjwq3N
         AgQh+uIUFHFU6DOQTx9XXH6HKjA/sIG1dNe1SFdEqrwniO7X2AFb+KLQvo9/rxqIhnwp
         XmZXp/JizlvNBI9VjseYkogDCTntmc9+lsf45wNsZzxX1U60w2SGJTgSI8IkKpOzzRIi
         jmaQ==
X-Forwarded-Encrypted: i=1; AL+hErFloDCJgxIo82ts1FklJateHTWoReQZciqcaDSnj0FBv0RfvafoXBvZB+zT4h/tJOVaaUoChddGDyng@vger.kernel.org
X-Gm-Message-State: AB4q+uG9fCHBP00LURTAz0H6xTHynOrxp1wVyGhlzwn50iIesTAZiC/A
	JE23WEAriDlDrqcuRrWRiygA6UvToPi9fzDZR9UIYekdzU8OGbFl8I/tlb6M5pz6wuF0TmjXpj3
	gd6JXE8lOsF6a76xGBtRxb6PjUSX0B1JwL5g5mGuwY6IlOpTUkT8Pjfq4LpOmSu0M
X-Gm-Gg: AZFdTZfffpM9M6c4/af5McOh/WPEP/z0ZRyZhsS1oy9eUfzV9HJ/keo2EyPxiZq2qBu
	+xArLBqvsDn5Q9gLG0EpqzYW6YXLOB50cT7XAjJXD8viegvZXE/vgVEjT862p+0KT7mHB03Ys8i
	b9eXq55NtMUR+fjnWPa0luGKawKGNJkHixdkrEoSnlThEWX2mH3xj5C7N+FMfatAYid3TqZGaVK
	HiUQZ94D4qvstNvltGD1nBB7eqwyQCFIWj4AcaT0NiKS+TBFVLuOh3u+A1v4dRQ+F8vylKZe3Bh
	J3595SaAPUOamir2SPWz2d18PUtW69i8JCJB/ctqOzbK1FltIk1jrOp/jk7csD8POBxXiM/N3/w
	Z3zOXOc39PqJvP5PJ4zqhsSSa2wYCZKx2KiLqJYOA/F+XVIP7pfKJJO7cFb/P1KkIRQR7XTfCB6
	7weTEjFiN/SvSUzt+3Wb1jcjFzLRMvI4Em6OHYO56fzSU=
X-Received: by 2002:a05:7300:214b:b0:38a:4c47:feca with SMTP id 5a478bee46e88-38b2790fdcemr16331528eec.16.1798182562284;
        Thu, 24 Dec 2026 23:09:22 -0800 (PST)
X-Received: by 2002:a05:7300:214b:b0:38a:4c47:feca with SMTP id 5a478bee46e88-38b2790fdcemr16331503eec.16.1798182561821;
        Thu, 24 Dec 2026 23:09:21 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm6031971eec.13.2026.12.24.23.09.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:09:21 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v4 2/3] arm64: dts: qcom: nord-ride-embedded: Enable eDP0-3 display output
Date: Fri, 25 Dec 2026 15:09:00 +0800
Message-ID: <20261225070901.1302584-3-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225070901.1302584-1-shengchao.guo@oss.qualcomm.com>
References: <20261225070901.1302584-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 2GsbIyy4TaX9JgPrKHdpFusJZlurUPPD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAyOCBTYWx0ZWRfX0otnxUyTNSKq
 AB096bNaaQkz1KbSm/76bXkggGL/u+tsFRmaDDMw15e6utY6zLxyPmO8PlTtpb8gz6JFOyzmO82
 5hy3Ll6QVgVvBft7XWZAKtREAB8mLurp5Jw716OcHnpUe46oVEbFGpvmXsdouwB/DoGp/B/2L+f
 I3zB726hGCy8ISBnSgfWGBATKvCqSQqXk8qzedhqCMemxWTzBXEl1IdMbVJ8EfRu8xBQaogcdRf
 diU6eMRif+v9+yS8mRpK6oGstozi6p74H0c908Npd8LcFJv1kw/MD34zYazf7LISgfpVytEJ8cG
 RUrBth82qaVoxnH2cBM3wG70YILkSbc0st1n2ItRMuA+g4i2IXXd26M7jngyVj7WqnH7Vco9kHY
 HqSBanVVx37anxOa5Q6jiujgWcEzrmBKOpYcfqzU1E26wY/9iE6tEzz7m8kHcbXGJ9vN0jRAJWh
 Gp1Gl0elLB068KX9xgg==
X-Authority-Analysis: v=2.4 cv=R5OWitRX c=1 sm=1 tr=0 ts=6b2e16a2 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=9Fb0hRtMdPRZFodd3uAA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: 2GsbIyy4TaX9JgPrKHdpFusJZlurUPPD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAyOCBTYWx0ZWRfX28/IAWMjJ76A
 HS99MdEmtr8hGFaXucAZ3CvhfAHeNu+6SR3vAKdSet6QLJ1+UFK01gTQAwCHY/ZcjM41jnKRtUe
 JVmQa9KvfGeqIcx6qBm6SwIq3QDupyY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0
 clxscore=1015 malwarescore=0 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250028

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Enable both MDSS instances, the four DP controllers and the eDP0-3 PHYs
on the Nord Ride Embedded board and describe the eDP0-3 connectors,
their 4 data lanes and supported link frequencies.

Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Tested-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 .../boot/dts/qcom/nord-ride-embedded.dts      | 124 ++++++++++++++++++
 1 file changed, 124 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
index cc1c39a1680a..623db1dde2ae 100644
--- a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
+++ b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
@@ -56,6 +56,54 @@ bi_tcxo_ao_div2: bi-tcxo-ao-div2-clk {
 		};
 	};
 
+	dp0_connector: connector-dp0 {
+		compatible = "dp-connector";
+		label = "eDP0";
+		type = "full-size";
+
+		port {
+			dp0_connector_in: endpoint {
+				remote-endpoint = <&mdss0_dp0_out>;
+			};
+		};
+	};
+
+	dp1_connector: connector-dp1 {
+		compatible = "dp-connector";
+		label = "eDP1";
+		type = "full-size";
+
+		port {
+			dp1_connector_in: endpoint {
+				remote-endpoint = <&mdss0_dp1_out>;
+			};
+		};
+	};
+
+	dp2_connector: connector-dp2 {
+		compatible = "dp-connector";
+		label = "eDP2";
+		type = "full-size";
+
+		port {
+			dp2_connector_in: endpoint {
+				remote-endpoint = <&mdss1_dp0_out>;
+			};
+		};
+	};
+
+	dp3_connector: connector-dp3 {
+		compatible = "dp-connector";
+		label = "eDP3";
+		type = "full-size";
+
+		port {
+			dp3_connector_in: endpoint {
+				remote-endpoint = <&mdss1_dp1_out>;
+			};
+		};
+	};
+
 	vreg_wcn_3p3: regulator-wcn-3p3 {
 		compatible = "regulator-fixed";
 		regulator-name = "vreg_wcn_3p3";
@@ -622,6 +670,82 @@ vreg_l3l_1p8: ldo3 {
 	};
 };
 
+&mdss0 {
+	status = "okay";
+};
+
+&mdss0_dp0 {
+	status = "okay";
+};
+
+&mdss0_dp0_out {
+	data-lanes = <0 1 2 3>;
+	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
+	remote-endpoint = <&dp0_connector_in>;
+};
+
+&mdss0_dp0_phy {
+	vdda-phy-supply = <&vreg_l2h_1p2>;
+	vdda-pll-supply = <&vreg_l1h_0p9>;
+
+	status = "okay";
+};
+
+&mdss0_dp1 {
+	status = "okay";
+};
+
+&mdss0_dp1_out {
+	data-lanes = <0 1 2 3>;
+	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
+	remote-endpoint = <&dp1_connector_in>;
+};
+
+&mdss0_dp1_phy {
+	vdda-phy-supply = <&vreg_l2h_1p2>;
+	vdda-pll-supply = <&vreg_l1h_0p9>;
+
+	status = "okay";
+};
+
+&mdss1 {
+	status = "okay";
+};
+
+&mdss1_dp0 {
+	status = "okay";
+};
+
+&mdss1_dp0_out {
+	data-lanes = <0 1 2 3>;
+	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
+	remote-endpoint = <&dp2_connector_in>;
+};
+
+&mdss1_dp0_phy {
+	vdda-phy-supply = <&vreg_l2h_1p2>;
+	vdda-pll-supply = <&vreg_l1h_0p9>;
+
+	status = "okay";
+};
+
+&mdss1_dp1 {
+	status = "okay";
+};
+
+&mdss1_dp1_out {
+	data-lanes = <0 1 2 3>;
+	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
+	remote-endpoint = <&dp3_connector_in>;
+};
+
+&mdss1_dp1_phy {
+	vdda-phy-supply = <&vreg_l2h_1p2>;
+	vdda-pll-supply = <&vreg_l1h_0p9>;
+
+	status = "okay";
+};
+
 &pcie_phy {
 	vdda-phy-a-supply = <&vreg_l6a_1p2>;
 	vdda-phy-b-supply = <&vreg_l4a_1p2>;
-- 
2.43.0

