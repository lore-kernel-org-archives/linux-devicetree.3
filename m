Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018708;
	b=Rne+D5jv3REoMmtZxiGCDW11V8C3FCGC6aAW0igxu5hSwd1YcfhTxd5a4Zjxjy6dANxm
	 5gLRe+Jk0k+z3+PiECSG72eEJQ0RWkax0kJ6BxpuVm1KnLRzW/R7nVKIJLqnRTp9R1Oao
	 hgBZx7jt/omKrDP6JWUBLyVxnDS9FTmrJAB4hdZ6/MbKhAV5G/a8T4hpQNEC3THyvXQDM
	 8zDTfhMHR1gFF0rll9TyE9Cy710OFgIumt9tABJ0wt3GHwzE+PZEnxF6mHERo+HaXgsFP
	 vwts/IRJPc2NDweW1x3cMgbuvlDalt64gR9nKJjxsadmM1y87GSbP20DRYJ+S8ZZ6hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018708;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=s1B3QZ8rWENEg17Uri09RH2fwBQIJbuNEzw3ni1AlCg=;
	b=ggBuKAUEAQ5dDSNfzysBy3k41lcP5JjlGS/yPpUPHhOimkYdmVjMSQzKfrWrwMBu4IiR
	 eLScsuI7WH/mBDwLB9zU6at+TqyMiYf5Op9i49iWCmVOX3olq90zsMlk3lRp8qzwREJgJ
	 P+TCM5TO12S1UFU6X8w8pscNSHbRSwEaTIs62GqwW2zUQd0IBJ1HZ2xYoe+cada3tvkue
	 DGd5rgXeMEM5tsDwjNWLDDB46Gp7LdwHZRP4ejE6ostpoIqg5YTDYBD7CJeeE/VFKX0Xf
	 8ng+Ui+4gUT19VUZpRc9DWan+zVopKFGU48lxXP9at3NmZDm6PUQm021nuXq04DPAcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G9LfV3TS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NyDlj+n2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A1A5606A339
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 09:38:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A1A5606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G9LfV3TS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NyDlj+n2
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pOUX3637737
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 09:38:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=s1B3QZ8rWEN
	Eg17Uri09RH2fwBQIJbuNEzw3ni1AlCg=; b=G9LfV3TSA/YauItw67zl54I6LNV
	x6kVYzk7ZUBgZPVC4Cwv/oQk10dZ7g2u3hwUMpee13uDBXsOp5btKs3yZf51kMFZ
	DyBherJEUO76oqfO2Tq+5TXaJm2z3R9DR5xM+sKZVpaGjj12DuqYGDSmATZg+sj5
	pprysW3TSHKXhGA36uI4RQ/ebQzg4TZs1W/QztC+bqOxFFcVYpvXKeQb0EZvYe9V
	C/A/wtGqm9uWiug56vdgNPrdqVGoKlGi2jpwGbgZaKSsMOMREpFQeM746Jcfhk/C
	uI0jW5kAtYW9o1kUCXWZT5djeLOgH727ZZIxxFCFqynUbjmT0fVXFVtLycw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr3jp1s1x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 09:38:25 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33713e5e6daso2310669eec.0
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 01:38:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798018705; x=1798623505; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s1B3QZ8rWENEg17Uri09RH2fwBQIJbuNEzw3ni1AlCg=;
        b=NyDlj+n2/fcEHMb310PPCgW2atAZG+7ri89AqVIx7phpRrWVev+DNM19Gqgp2nvvip
         yeyYoahaiJBY1p+YiygQq/FN4MLepdcNKg9wFtWIbFO9lOkTCWW7iUuE/6dB8cWeFL0l
         vcf4tlsYjl7fGDI69EDEpMMgNBrM/68ApNLwXzIvZkRz62GBNPHZuaqpgbopNjU+QlDn
         CwYorecrOljYzHWs54u4Hh0yZqtHTQp1gntG0CJW11G4rKbgzmvkxCtLxqqbPj1946j2
         iR65qY3qcctYcNtaOuB3eas/4A+ODLqCtI401FVYtsSubm2kaKCr5ctfzAnro3NJ4W8f
         g3Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798018705; x=1798623505;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s1B3QZ8rWENEg17Uri09RH2fwBQIJbuNEzw3ni1AlCg=;
        b=S6ZZmch9r/acVG+18AaRuOLj7SoNyzwyIQ/G5KOT3bWc0/klLj/ZHFZdwm+vSnjJFv
         9U2MkpYv5qntsBw5DSMy7zWwH25RUOww7ZiZwTjtWJ+EaavIOLRxhx+t3lVki1HVPgAz
         Jvv4uquqR8cPd1Zzp0lttQW99tl13eVQ7VgmzQlQDvwfs2yBZ0h7JIB2TyevOoJ7TVf1
         Y4udX7gdVTcHByC9t4ZeSkGE0sUNM1QCQb7txLN/FOao3Ic+i8hA27ehjlRLXMBxMS2C
         MvUq3K+poZxZFTQ3xGdeJc6VKvm5s7fWMhaBJiIwwKNKWLHn15EkW5Pm7ltS+KtcUCdm
         t2Vg==
X-Forwarded-Encrypted: i=1; AL+hErFr8weIDkmrIGbjxvcZg+s8vozcyR6jwllHPWKUGAscT/Cp1A41WUF7wjllsUCEevZUr66vr0RCtOvM@vger.kernel.org
X-Gm-Message-State: AB4q+uGP8qIMYd2mlgdg5heB1ybkomfOIpjC7OW2lgQA4df7gcYDTXO4
	SLCUxjUY0e1plTr/gtNrD7F74T6PHegOh4OTfrc2D5DeX5ZnFeUWkD2Ed5vV+R+X4QlUsOZ506V
	3itcB7/h499IBn3zQbHJqkHyeojuik+4DQjGEWojuYOXM9ODKdkDGdtIs+u0/eE5i
X-Gm-Gg: AZFdTZcm05pN8IIMqKb0i/k75/w7NezYTHEmo72LuI+5Q1o0sUZwItQu+UyQQqczAwu
	VObdTnw5e8fTn1J/0R2xoHj5cTJCFaginwtzFvWdJ5PhYB1ePv1A/gCQOmNMctirI/A02VNr3GD
	YhHSzN/czcoWZ9hKRYj6nlJ0r0DjPXpqgifU6gA5sFGaJgtJ6TWqCDsgbq0lY2gP7f6ido6OUpD
	BYneBsKMIPFxZ4EteDAJfVBbp7OfRdVCyZc7KyLdwInh6PS/h7bl0vaZsLhTJE1a6kgfqGHNNl9
	tvU5vWRqZPpvvs9yNkcrx5h1aB0g5Wpl0zULI2uPozpgHFQBeYTISQVUT0hfAZm4tFRpbsKrPe0
	5xiK7sY7XrTvMB/f2Gqh8ZrEMmPF2hzfB+uToV1aM3OxfJhpqD3LnPGtPVyEhEh+Mg18H79TMfp
	vM7SmjMYIbsCrRCCSHtBXHMJDulM2Ax2e3qYopYqYT9bU=
X-Received: by 2002:a05:7300:5b83:b0:38a:9c53:d583 with SMTP id 5a478bee46e88-38b27893cfamr6868305eec.9.1798018704875;
        Wed, 23 Dec 2026 01:38:24 -0800 (PST)
X-Received: by 2002:a05:7300:5b83:b0:38a:9c53:d583 with SMTP id 5a478bee46e88-38b27893cfamr6868270eec.9.1798018704240;
        Wed, 23 Dec 2026 01:38:24 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm2902617eec.8.2026.12.23.01.38.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:38:23 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v2 3/3] arm64: dts: qcom: nord-rrd: Enable Ethernet
Date: Wed, 23 Dec 2026 17:37:42 +0800
Message-ID: <20261223093742.1029267-4-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223093742.1029267-1-shengchao.guo@oss.qualcomm.com>
References: <20261223093742.1029267-1-shengchao.guo@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=X5bHu2Te c=1 sm=1 tr=0 ts=6b2b9692 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=gIG512RHl6OACX9OBTEA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: _Ah0F_HrHykgqNol2xEFwnoG-ri2OkT0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfXxJO3B2AH3LcI
 sG84JdazAUjI2/DDLsJ6Le2YbKPkSzVAm93B6WkgLMsDUkwJtBVwQgZZoOFX3yizF4dK02WuwuC
 BOTiNZJrn51apYZ4W3cuGYfXzI+Q9IE=
X-Proofpoint-ORIG-GUID: _Ah0F_HrHykgqNol2xEFwnoG-ri2OkT0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX5CGreCNzh0L2
 tT1nP2MM37AbxWtAFj0widSTCk+pDPwnoS4XMcBTet+ZH9DEyiXyH4wZQwK3usZDXTKQK2gCcLo
 2cr7df55+l6bJV0ZwMWKfV7th6WZ4TKVvijaUTqPNMvuTTr9GZk9wzmJeqWQ8w/+vvdghjMeCRO
 z4gvsIMPL1pzamOPUZGQV/IQeK+UdD+88kNCSzZ5qgq9wu75sabXniPVQGeqXeGvyGtwmVGL6rS
 /2VU16L6K/9f8DAxF11MNix7PD8BHdt11s3IVP0n0u0dSrf4gLvdqmiqv4Y905L57W4vjTIMylv
 JYrjYCKNQKPmsNeF+adQKJDuO/W6stIUhg70/d9StZxFkGaTWPiLk1jx/sq726Bfv85OPHBpf+U
 h4tb0kDHa8BfZzkuZI5XsCohGYbS8FIMBXgDFyhwoDnZWvmk41APzhS1yr3xloAoOkSIsOK5YSc
 KjlaLBMZjQtIxfmNiAQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 malwarescore=0 bulkscore=0 spamscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230036

From: Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>

Enable both Ethernet ports on the Nord RRD board, each connected over
USXGMII to an Aquantia AQR113C PHY managed through the controller's MDIO
bus.

Co-developed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-rrd.dts | 80 +++++++++++++++++++++++++++
 1 file changed, 80 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-rrd.dts b/arch/arm64/boot/dts/qcom/nord-rrd.dts
index 8606e8d17647..57e2f51a0f9b 100644
--- a/arch/arm64/boot/dts/qcom/nord-rrd.dts
+++ b/arch/arm64/boot/dts/qcom/nord-rrd.dts
@@ -622,6 +622,56 @@ vreg_l3l_1p8: ldo3 {
 	};
 };
 
+&ethernet0 {
+	pinctrl-0 = <&ethernet0_default>, <&ethernet0_phy_int>;
+	pinctrl-names = "default";
+
+	phy-mode = "usxgmii";
+	phy-handle = <&sgmii_phy0>;
+
+	status = "okay";
+
+	mdio {
+		compatible = "snps,dwmac-mdio";
+		#address-cells = <1>;
+		#size-cells = <0>;
+		reset-gpios = <&pmau0102_e_gpios 5 GPIO_ACTIVE_LOW>;
+		reset-delay-us = <11000>;
+		reset-post-delay-us = <70000>;
+
+		sgmii_phy0: ethernet-phy@0 {
+			compatible = "ethernet-phy-ieee802.3-c45";
+			reg = <0x0>;
+			interrupts-extended = <&tlmm 141 IRQ_TYPE_EDGE_FALLING>;
+		};
+	};
+};
+
+&ethernet1 {
+	pinctrl-0 = <&ethernet1_default>, <&ethernet1_phy_int>;
+	pinctrl-names = "default";
+
+	phy-mode = "usxgmii";
+	phy-handle = <&sgmii_phy1>;
+
+	status = "okay";
+
+	mdio {
+		compatible = "snps,dwmac-mdio";
+		#address-cells = <1>;
+		#size-cells = <0>;
+		reset-gpios = <&pmau0102_f_gpios 7 GPIO_ACTIVE_LOW>;
+		reset-delay-us = <11000>;
+		reset-post-delay-us = <70000>;
+
+		sgmii_phy1: ethernet-phy@8 {
+			compatible = "ethernet-phy-ieee802.3-c45";
+			reg = <0x8>;
+			interrupts-extended = <&tlmm 55 IRQ_TYPE_EDGE_FALLING>;
+		};
+	};
+};
+
 &i2c7 {
 	clock-frequency = <400000>;
 
@@ -830,10 +880,40 @@ &remoteproc_cdsp3 {
 	status = "okay";
 };
 
+&serdes0 {
+	vdda-0p9-supply = <&vreg_l1h_0p9>;
+	vdda-1p2-supply = <&vreg_l2h_1p2>;
+
+	status = "okay";
+};
+
+&serdes1 {
+	vdda-0p9-supply = <&vreg_l1h_0p9>;
+	vdda-1p2-supply = <&vreg_l2h_1p2>;
+
+	status = "okay";
+};
+
 &spi16 {
 	status = "okay";
 };
 
+&tlmm {
+	ethernet0_phy_int: ethernet0-phy-int-state {
+		pins = "gpio141";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-pull-up;
+	};
+
+	ethernet1_phy_int: ethernet1-phy-int-state {
+		pins = "gpio55";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-pull-up;
+	};
+};
+
 &uart4 {
 	status = "okay";
 };
-- 
2.43.0

