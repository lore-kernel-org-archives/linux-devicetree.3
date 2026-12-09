Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815734;
	b=zM3ZPvgHKB30jvdDHQHGYs0jJcn7RKmyCA9nQfovl7AIUkO6JJ7t2JlVVYPnmAB2bk/9
	 +az/I7oCejybqBeJOsf8Kos/psuiX0/xvTSWT3BKT1J1ulEsqrjuWfqZa/DhvqFc379TX
	 3fdfuiPKZ26X4Y7R/pRx9r4OIvBISOP1uyjkaU3Nx0MVQ64VTT05MogkkFt+8KexE2Imx
	 kYyYayLSLBOuITeM0uTbTlHJSKTvgF28gczaZBl2WhOR4ujzG24RGCBcHlFlHgmu9JbnH
	 d2+QSGXp4vAkEbDBuRIO3kVyp6+huQejFLV9lZy94ciXAtVyTukoQChLv+G/fCGHvxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815734;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=V0aYO+mYwZUviu2Xxf2SMD9TuvEdlZpBjGHmVy/wSGA=;
	b=22bpLfBpXPLwmZpubJs8RNUN8vNy+lzuXTAiFTp19K/ia3cfH2XftDU+FWX/jgA098gM
	 5iY+JnhHNvug+yN1GLhZ1iGwlanfEOj++3rLoIkuSS6+ZukzMJj7mFRSA6oE36wk3vJ3z
	 7q04rpB6PWaiDQ0MfaXtWNtw9bR0bMhgHUqJJsfWMhAxcHdVzW04veJXCuGW2GsFSoq8u
	 EcjQV1FoLYG0uGJ0RGyqYl9YqwZpU1HVz1cV4VEPyliytEmRQE1jbKwMoNo8YQrfKsWsV
	 xauue3YrFXdkwbCMNcNJbpf+A1id+bVtlJkfb7ZYz2gWEH5ufr4oWsDqTTcOlcRpTtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="E/pWofdA";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ZwWjOE/T";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC2F60A2608
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 11:28:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EC2F60A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E/pWofdA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZwWjOE/T
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASQWq423353
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 11:28:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	V0aYO+mYwZUviu2Xxf2SMD9TuvEdlZpBjGHmVy/wSGA=; b=E/pWofdAzDIFHjpz
	WUhHkd8PFEOSZjlBGs5n760PoqVPRmzDLRRdiwrNhI09+OGzkpfX33i0V6hHVWzN
	p2Dbi0h3r1lPV23Dq1r+dUhS47OVpatvxAajD0M1YmuU7A5MvvCTprs9XnsModZt
	T2h31vV0bGAVAXhdtYy74v8BcqyqbpF1t7vsFFB1qkAWZh2HoaLvtfM+RaO//Gmy
	s95dNtF5BHtwvarlrufk9BiAemhP6nDlVjrTtqI0OU19i+W87pN4Lb2cwi654t+r
	p/j8vW64z+gpjxUvEtlO9udWqiaLwhkuMJIZvbe2blOmf9OTcWN+qFRXJbknrBBp
	zSrUrA==
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqbv3ekr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 11:28:52 +0000 (GMT)
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4c467e19391so1114451b6e.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 03:28:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796815732; x=1797420532; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V0aYO+mYwZUviu2Xxf2SMD9TuvEdlZpBjGHmVy/wSGA=;
        b=ZwWjOE/TLFQp68PSgpIXExVcquKn0wm16xD4j9v6e4M+bsTPRS/1/4pELUe7rjIFcQ
         lcPpVzHGM8ARHqwxlDret0Ib0X5ak2Ve1/63OHxry0ti0GsaCs9+vJekT7Xpx1n47yP/
         /vgUJp8PQbuyQRB46AT3Y1ABiGHRqNIaUD3g2X3kGIq1sNS9UkRMOCtll7QVeRJRz7b0
         IXFw1LfH29J5nCK+7fayFOEdbCtvMFrvYjWjrUjjreh7oM0P9rRqPgmdpv98LikJ6OQ7
         vj0//8DURhsakzId1XHJvAYfiKyvEquqIV+xDFcHNDaLpoPpifgiZg7hbFu8L5KplVCt
         0BJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815732; x=1797420532;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V0aYO+mYwZUviu2Xxf2SMD9TuvEdlZpBjGHmVy/wSGA=;
        b=H/raEMX8riRISsMySG49rd33+MAqgn79bkYczdF5/sTfsdNqq1Y4XPOss77ULs5cSS
         Q5zRza1boJbgc+eSpLsWVbowvzjwbOnJSR7j0VEBDjMENTvEJC+NMJZ0Tq2c1xI4FRfi
         I9h1PgRTGjlLp9Umf3PPcLy3Q/n3CtBW7j99rv1dfbUtKShnCPxu/hoE6sTo4qaeW6i+
         xfJTiJ4l9+o+Z3Ym/w2sGLpgBLDSrHjpXTDT9nC21GwYlJszKeuJvnlK/h0ldl8nR+9R
         65qQkdthQifUESpw04yqjqLewUanqWCJPi3tYXJOnRsFVUp3O6TgMoti2w6v7/8iCjUx
         T21A==
X-Forwarded-Encrypted: i=1; AL+hErHtihn5U9Nz++bsTuUHxSNLgTAUvW8GEKrq0zr41JO+eL4XRaMh+XMmxfSMlaOeAJ4t9pLHhC8q6kbf@vger.kernel.org
X-Gm-Message-State: AB4q+uEi18YD7W6w/Lqn7nesVLRjvMFOxMbNsGbJrm2XLxzOachgt7W+
	lGqTyIqPdYebuJzXiR80fVb4xFwWNuVR/A1RqbpubKaJQepHPf+hhIf21FzTPw9iTrk0IQswero
	TaErmzShjLzTd6mS3VjBZUGcLamaD8OJUQHIAcaRLypo6aZ0MkN2FLxO5E5bSSsWu
X-Gm-Gg: AZFdTZearD2IWpNPDU/5W+AIHkcqd7k8y+HiG5S+5U95aThDXWtGJ6A1CjmU6FSGeD0
	zO1GSfF5XfUcqPh2ywIHQqD5b4pcu8C9W5f7GrtMIO1nUNsZB30ptpeP0hl/lTvMDdtWjPEZt39
	RfmXLW9ZwoOUhLUnmDI1F4q/PdN2vydwUJspYGhzkDdwCN8yTC/wb8OAiW/hfYR3JLAwzC1ZtxS
	yRvz7ahDx/q+m/aHOxwtJt9h/noii5tRcBmLsI4Luw9Dv/CuAgtcR+EddRW7ScjKv8wQ1Idehvn
	WUxNsSUjS2D0HBOK/pMkgnpLkGb8kxEZQww8hpk4moy/IrLdUnBYGTiFf4Gas+MvpFTS9iDJ1H2
	GBQlafGvAgmfiihyC8zbm5F7PoJkxtnnggdxroH+hXvlNDj5U8SEqJLsBIVjKZiwIpTQev7nGIv
	qq3Ctw3FnrhAwekYuoBvKn
X-Received: by 2002:a05:6808:1583:b0:574:17be:1add with SMTP id 5614622812f47-57f93d5df15mr1824637b6e.14.1796815731698;
        Wed, 09 Dec 2026 03:28:51 -0800 (PST)
X-Received: by 2002:a05:6808:1583:b0:574:17be:1add with SMTP id 5614622812f47-57f93d5df15mr1824627b6e.14.1796815731299;
        Wed, 09 Dec 2026 03:28:51 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f95dc28c3sm1412365b6e.1.2026.12.09.03.28.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:28:51 -0800 (PST)
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 03:28:38 -0800
Subject: [PATCH v3 5/5] arm64: dts: qcom: lemans: Add qref and refgen
 supply for PCIe PHYs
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
Message-Id: <20261209-8300_8775_refgen_1208-v3-5-5ec36ece6dc6@oss.qualcomm.com>
References: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
In-Reply-To: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Qiang Yu <qiang.yu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796815721; l=2971;
 i=qiang.yu@oss.qualcomm.com; s=20250513; h=from:subject:message-id;
 bh=gktjcuf5XwcBv/AiipQvfQ+/mrGAVTtNsp1a46a0q60=;
 b=elslVAXEt91/R+NKVRaR/zaX3iQTd1mf5tbsVPT0MjDk6DyVYRN5HUk9I9yv0eaU0pmnnLwTJ
 mmvPEK2DjKWBVvmjjEFw062oZullw5T89vAKvGmNewoMBEmVG2d7nd+
X-Developer-Key: i=qiang.yu@oss.qualcomm.com; a=ed25519;
 pk=Rr94t+fykoieF1ngg/bXxEfr5KoQxeXPtYxM8fBQTAI=
X-Proofpoint-GUID: 9yCbOwZzctF-uMsFO_g8LVp4zMnEudR4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfX8d7lZcV9A6wc
 lyWbB0HhtW+/1I5MQlVgOPJjgtMJx/t6vGCDO6LrzZ4n/69SrtIAhtph7FcarMr/o5WYncBs5wU
 QdLeOOGHbeRTAeCfi8dgV9ly2ECOqC8wYnmeNvMuFiPvZoKu0pQHhiiN+AJh3uXrbnNHpDHeFk7
 wx4aQONWYwr5r6gp7wTgdstpIRCSvS21S15lGBH43ZpRZ7D8dfPM3nmx5ci/1F04gX8rFh9z9T+
 ZeDzGifIhKuMEuiGprQAdlEMRLeuAR1TlG/Wnlk+izdMXdFCWmkfQ99tQBwwoDEqh9RnV90ZAA4
 VGD0YENOC4ooOdQfdp5G7oDUXyHYVGTj+cYr6R7BIYmnJtTMhGM1Jo47yIaLY6etXolXRh01Y+g
 tPXYTwLoXusXQmQo1s65CcU0AcKvHpMNpddgjjUkYk7S21eGSdt6u8V+8GZRPygr4Dc4Vu+HJJ0
 QkYdO3K4Ukl7IpVGHnA==
X-Authority-Analysis: v=2.4 cv=G/CJgNk5 c=1 sm=1 tr=0 ts=6b193b74 cx=c_pps
 a=yymyAM/LQ7lj/HqAiIiKTw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=n9hRvNCmDCHn66tdKIkA:9 a=QEXdDO2ut3YA:10
 a=efpaJB4zofY2dbm2aIRb:22
X-Proofpoint-ORIG-GUID: 9yCbOwZzctF-uMsFO_g8LVp4zMnEudR4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfX0vDRvycKO5b2
 srmkWHkdQ0RJFuDpvHh0g5ElAa+EoiSuCK/Idm5t4STACxPNp4u3DU2x+C6S1t0GeXSvjEue3L7
 +qpZxlIvl1gD/CgTLAlFmEjtO6vkTDU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090042

From: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>

The QMP PCIe PHYs on Lemans require dedicated qref and refgen voltage
supplies for stable operation. Without these supplies, the system may
occasionally crash.

Add vdda-qref-supply and vdda-refgen*-supply in the board files
(Lemans-EVK, Lemans-RIDE and Vicharak Axon Pro).

Fixes: a975def376c2 ("arm64: dts: qcom: lemans: Add Vicharak Axon Pro")
Fixes: 94d7d37f6ac3 ("arm64: dts: qcom: lemans-evk: Enable PCIe support")
Fixes: 76326da895b8 ("arm64: dts: qcom: lemans: Refactor ride/ride-r3 boards based on daughter cards")
Signed-off-by: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>
Signed-off-by: Qiang Yu <qiang.yu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans-evk.dts               | 6 ++++++
 arch/arm64/boot/dts/qcom/lemans-ride-common.dtsi      | 6 ++++++
 arch/arm64/boot/dts/qcom/lemans-vicharak-axon-pro.dts | 3 +++
 3 files changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans-evk.dts b/arch/arm64/boot/dts/qcom/lemans-evk.dts
index 603a3fa18994..1edd169d7d28 100644
--- a/arch/arm64/boot/dts/qcom/lemans-evk.dts
+++ b/arch/arm64/boot/dts/qcom/lemans-evk.dts
@@ -848,6 +848,9 @@ &pcie0 {
 &pcie0_phy {
 	vdda-phy-supply = <&vreg_l5a>;
 	vdda-pll-supply = <&vreg_l1c>;
+	vdda-qref-supply = <&vreg_l7a>;
+	vdda-refgen0p9-supply = <&vreg_l4a>;
+	vdda-refgen1p2-supply = <&vreg_l1c>;
 
 	status = "okay";
 };
@@ -862,6 +865,9 @@ &pcie1 {
 &pcie1_phy {
 	vdda-phy-supply = <&vreg_l5a>;
 	vdda-pll-supply = <&vreg_l1c>;
+	vdda-qref-supply = <&vreg_l7a>;
+	vdda-refgen0p9-supply = <&vreg_l4a>;
+	vdda-refgen1p2-supply = <&vreg_l1c>;
 
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/lemans-ride-common.dtsi b/arch/arm64/boot/dts/qcom/lemans-ride-common.dtsi
index 277666a54470..f2f8dbe72d8a 100644
--- a/arch/arm64/boot/dts/qcom/lemans-ride-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans-ride-common.dtsi
@@ -980,6 +980,9 @@ &pcie1 {
 &pcie0_phy {
 	vdda-phy-supply = <&vreg_l5a>;
 	vdda-pll-supply = <&vreg_l1c>;
+	vdda-qref-supply = <&vreg_l7a>;
+	vdda-refgen0p9-supply = <&vreg_l4a>;
+	vdda-refgen1p2-supply = <&vreg_l1c>;
 
 	status = "okay";
 };
@@ -987,6 +990,9 @@ &pcie0_phy {
 &pcie1_phy {
 	vdda-phy-supply = <&vreg_l5a>;
 	vdda-pll-supply = <&vreg_l1c>;
+	vdda-qref-supply = <&vreg_l7a>;
+	vdda-refgen0p9-supply = <&vreg_l4a>;
+	vdda-refgen1p2-supply = <&vreg_l1c>;
 
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/lemans-vicharak-axon-pro.dts b/arch/arm64/boot/dts/qcom/lemans-vicharak-axon-pro.dts
index 430e7eb189b7..313884e11f21 100644
--- a/arch/arm64/boot/dts/qcom/lemans-vicharak-axon-pro.dts
+++ b/arch/arm64/boot/dts/qcom/lemans-vicharak-axon-pro.dts
@@ -359,6 +359,9 @@ &pcie1 {
 &pcie1_phy {
 	vdda-phy-supply = <&vreg_l5a>;
 	vdda-pll-supply = <&vreg_l1c>;
+	vdda-qref-supply = <&vreg_l7a>;
+	vdda-refgen0p9-supply = <&vreg_l4a>;
+	vdda-refgen1p2-supply = <&vreg_l1c>;
 
 	status = "okay";
 };

-- 
2.34.1

