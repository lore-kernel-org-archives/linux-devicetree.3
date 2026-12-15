Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360723;
	b=BRXDorEMDS66lJ9JppDvxRzfllfQ1L3DlB9vbzgkjb9FCtgqCJohOwrau5N6tLfa3B5+
	 oTdXV70u+8sT/FeCi+nZ9BYLCz/WpLjVFW/gzLqDNcs2F8lt1NZ5UeXz2JXRokL/InLQS
	 I7ekUBfzoVRP8x7jEzgfYL86U0j9m9mtQVxHd37ph80EkE17KGF8ID2vlV3S/8brEv1dn
	 8USY51wehKbV2iWODA8aLu1wAXb83GBAY5SDmJqJav11L/lRcJxQWDAbwFj25A2kBhNwU
	 Epb+YLqzDscVTlY5t1D5iFn+JgQg+rNV2Xqkcgg0UjuoFm/IEdGefJqk4aoUTRfTlrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360723;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZIoN3+s28hzG4KOh+7LXbvao2Hhl6eYWyws1F6TDjz4=;
	b=Av7v8M7DcgnmbBVej8GxINQVS5iHjwplc0nxFwOTDQ3AJgpJeJPpWDGBdqkPOFjAAi9f
	 wT5h6NzSyAy9mqjcRTNd8D7UH3Fd7b1bK0aDuOuhF38vPdwndqxLE04SaIt3/L8mJTMQs
	 1ppYMvXVCeylXRuZpz49pNtbGY8JSkIA7bksKL+E33D1kaYGv8MDPcv1t+bWJIcI1ihmZ
	 8z4HEZt0b534gYsscmXmIhj6Cp8oI6cWc+KGj0lqpqXiny42qHElNe3K97dFwppOzmVNW
	 v/pIcjI6ri1r8rj23DiLVMmgmPPdtekrOg6qmcXGi60AS6wvkZtP9MSliqCTEZI7ULQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LwyY62jd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CdbMKpcs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FAE7606A329
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FAE7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LwyY62jd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CdbMKpcs
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFIe7uL2028761
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:52:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZIoN3+s28hzG4KOh+7LXbvao2Hhl6eYWyws1F6TDjz4=; b=LwyY62jd/bgNP1rp
	SSjUFIt51RxMYop4eVFRP0VeB3SUUDyQ8HQjCfRxx34//ZCxrwDIntc1CaJ4lAw5
	XPNgtsdoJuWXV6J+u3GVZ+bABbFblVYpTDfhczI3I6xMIttFw02jDygEmJDl6X/y
	OZ4qfjWfKwKTeH/QuZXknhEGSmHKIaIpiI66FYZ1jZ5U0YpCYxA4c09cqOiCRe/g
	erj3jPTrZirbqYpza1P4cipiZB4AjwsjYyf5S7sEv4UQFZ/CXpAe7Ro18WPdnULK
	gdoY08jpNA1HHVC0tev2CobCO4S0RZjsCvkIPN5LLcnCkir3dpOvi9+5nnjHOL5y
	o5FFjg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f01d8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:52:02 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55ea8213ca4so10930431cf.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:52:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360721; x=1797965521; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZIoN3+s28hzG4KOh+7LXbvao2Hhl6eYWyws1F6TDjz4=;
        b=CdbMKpcsatdwNFFm/oPbBeKRTaRmCGAHdRg0CBcAzrgNanGBkySwlOCGTZVtdzTcf0
         xQtQ77tnqbO0ikv8eQBgISqVBMo50tH5JeE6OslDSVWiMZUlHIRI5/+7CAo1OH18i109
         f0z8xgPhiRQCtBb5WvFpxspHJcSRE3YwJt1hV6IrGMgeoZvNIo8neWaSHQVQEQ0BSTIJ
         cwwZmSr0Thz8cUuQbFwwDUdi48l06cKjmzRIa5We18l/alW7pQTtchCJ3U66qkK4rX/k
         4VWciqxOGyzw6XH1l+BttqnFX112OFSnembWgoRjzZpfXXV3T1eumFjRtrls8OUk0PVm
         GgsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360721; x=1797965521;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZIoN3+s28hzG4KOh+7LXbvao2Hhl6eYWyws1F6TDjz4=;
        b=Qe1NehZ5Kd/h7JbjPldnuZSh5K6mATi1S1uidceVHdVsRObNyT65D/SZvS2x0Bd9I1
         nTZWTqonBfSqwIKAxnl67W0SP49NWCjk1q4io8F2SHccltZveImHGB9F9SxH7casQPV8
         tUWJc4S5D7yr8JV0NnyQYu2XXHTVLINzFrY4pk7cXYZ7WVmn4c1/Tud5MRqqIuGonQ/6
         hCTiv0vko1+O0MgYM/bdoACxkMJ8cYEJAzSXVnjhtd/plv2B0RAgqEIJYBtNQYN9hIri
         zYgtuaQ/4MKISxpIURO0ubdr8SEFgHd+HW6m2eVZk7EFs/8Pn9A+snO7vl7Ngm3NNy64
         Hhzg==
X-Forwarded-Encrypted: i=1; AL+hErFst3eOVMsEg0EpqccAnGHN3kyQTJETgkvpU6TiqtJPYk+m6P0jTaH0VTkeZ4HY8xTnceuTV0Aujb8o@vger.kernel.org
X-Gm-Message-State: AB4q+uH1AAMyqK63109szZYuySINyOVdTAf1H/qD74EB4crZojs3Y040
	ounJj2OoRpLYJiTWl2QL+k6pIUHQJt+13fsKsEbmE4k+w3kXegn1wQmT+mBa2fsjmudfKWSLzGY
	Vwc1eGjetIf+NESY4VVoXEuXnLgigP2wrtKy3pIufO0a+Z/Jh/fJEKW8u9sCB8cVa
X-Gm-Gg: AZFdTZeviqpyG80Rnk+Dac/2BncLpTwMvhKxgNh6Jc4kbLvs/3Ze1MtgFQXxF8E4h9M
	/3tjIjaoKMDpHpL+kEB5IuKaeUjYGZV/u49d9RotGAqzn9h7zOz11BAe1zVQuYrXSz3N8641b3i
	ltSmJr4sJi1TcO9glYffNIygqrVZ4SLoC44+zkYPxdfgir7kgyI8B1nv+h0w4PlBqwkUY9dFJGP
	l1SSQdPfiyxdqeU4yflerhtlpsBIytJnIDwzfam1eo3DPPQuZQAZdr4m7CLYB4U68UiR7t0khhj
	Vp6kf3U5vHX5aX0xD4DAPq0INSgKwo0MaHsoy6l4M8wK7HQPlK9+TxocC2zq5VNWDxofsHaSutC
	1uARj1twT3u1Du9Gusj5sidJ/Cqc93Gm8IPoE+D5XmiHJiGsB/l7Dzx5GZrfzlSOybpf/Ou2qBV
	teEs7zHYz+WnPpknuhP4y9Kfy2ta/2D2yJgdWTpAIoypndn3eKrhX6268r2rW+AIgl/WxYdlQ/
X-Received: by 2002:a05:622a:5446:b0:55f:5dc8:ba18 with SMTP id d75a77b69052e-5603dc95ad1mr4911241cf.16.1797360721489;
        Tue, 15 Dec 2026 10:52:01 -0800 (PST)
X-Received: by 2002:a05:622a:5446:b0:55f:5dc8:ba18 with SMTP id d75a77b69052e-5603dc95ad1mr4910641cf.16.1797360720834;
        Tue, 15 Dec 2026 10:52:00 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046a6c0sm647788e87.81.2026.12.15.10.51.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:51:59 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:51:45 +0200
Subject: [PATCH v2 8/8] ARM: dts: qcom: apq8074-dragonboard: enable the
 HSIC host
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
Message-Id: <20261215-msm8974-usb-hsic-v2-8-f0ecf46d43bb@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1844;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=D/G7mgspmYbCoZtnPQ3DtBfVhOCXX3B+nx1Xa4IgrCw=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7Zij/35mP7O3Vayt8R+ltctDbEIVP2TGhPTeJApaE+k4
 6TmRxM6GY1ZGBi5GGTFFFl8ClqmxmxKDvuwY2o9zCBWJpApDFycAjCRJg/2fzrL/lxdYqd794Gu
 rfWsQ+e/3XPxfc8Wu29PTUBx7vLYNRmMt+xOvVlhkPQ4eUZM+O8H65tm77u/ySuJ51TWzr7EyOD
 KNKs9dTemzNmc1+019+IOTu4lC7vvPJZZ0SofJH/WZIW6uMh+drcNq5kr53qyLs0snhzfwySy4/
 6lZ9ki6ofjxSNfiD26cdN7rb/59MSKrN72UOMWa/aNLRKlxsVL3u9VU1D6d7tOJMrwxFY3rbRUk
 a62NWntxsKFOeuM/jIXWBcc22/J7Nq5uVHZ0DJn37/XTBkJZm99t3cHdZ9dtM37lEqa88lzhezW
 rvozblZxWMSucrNUysnYLXV9U6u7RKzTJRuzzoodb0oB
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: 1edHRAs7MMy01gePKUYwYKfvT9eqPFoG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX22bItADWRPXw
 1H2UvhwfqihzmlnWZLFAqcWsuNBb/CH4HuE5w5M9XUCoYLJD6A6tfwAo7bbk4y54lJwKgFroL/p
 2NJyaH0zGI/7QjDoD52oGtFemfe4RyxENAHH2ymQKCc+xMtwQrQrL14aeJcSqqzr1YP2zLVM1SM
 usOdt4k/VYagOy1J5o5nzXNv2YIDI0fFsTvAzQRD5Wr+KyT9/T5iq2hFyPqfY1YJ2tQ64rmTLv3
 X15XKmMkMO5hptrCQiGjv1UkXs/JHSbTV2qeiawfQeXrToK0p4QbGlWEcQgeQbsxm2aq+RWI29h
 lrDAK5g+kDWiZ41DmA9CJCq8lVoG7khZtbT925L5TVnZxwjRxn0PkuVUBGxxPsfREciSOxm/KtW
 1k+9s5o0cjKyoSTRD+9DkHwc5n3YEHDPIzzG0+6RISJ1KNxUu+a66u6G4JUF5Yc88P/QXbUpLhD
 JZ7gI4vPn5K+9QGQc7Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX0QofjxKZurZW
 mxmllSUBji9Uhpc/izEFbLpTq1OzuUq43NH7NeFZ5bG3FPnUyApxxVPwidFZH9ReQH8UGxuNjir
 KVMgVbIkE/iNNlG3F3tOdkG8Y3vBlt8=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b218c52 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=VFyZVMh9rlY2QtTs7IkA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: 1edHRAs7MMy01gePKUYwYKfvT9eqPFoG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150075

The dragonboard carries an SMSC USB4604 HSIC hub, but with the HSIC
controller undescribed the whole HSIC-attached part of the board is
dead.

Enable the HSIC controller. The USB4604 hub isn't controllable through
the I2C because of the board design issues, so reference it as a simple
USB device, describing the reset line.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts | 27 ++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts b/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
index 083fd8fa0aea..02183b37ddbe 100644
--- a/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
+++ b/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
@@ -158,6 +158,14 @@ &mdss {
 };
 
 &pm8941_gpios {
+	hsic_hub_rst_default: hsic-hub-rst-state {
+		pins = "gpio8";
+		function = "normal";
+		drive-push-pull;
+		qcom,drive-strength = <PMIC_GPIO_STRENGTH_MED>;
+		power-source = <PM8941_GPIO_VPH>;
+	};
+
 	msm_keys_default: pm8941-gpio-keys-state {
 		pins = "gpio5", "gpio23";
 		function = "normal";
@@ -487,6 +495,25 @@ &usb_hs2_phy {
 	qcom,init-seq = /bits/ 8 <0x1 0x63>;
 };
 
+&usb_hsic {
+	pinctrl-0 = <&hsic_hub_rst_default>;
+	pinctrl-names = "default";
+
+	status = "okay";
+
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	/* SMSC USB4604 hub, standalone mode (SMBus config not usable) */
+	hub@1 {
+		compatible = "usb424,4604";
+		reg = <1>;
+		clocks = <&rpmcc RPM_SMD_CXO_D1>;
+		reset-gpios = <&pm8941_gpios 8 GPIO_ACTIVE_LOW>;
+		vdd-supply = <&pm8941_s3>;
+	};
+};
+
 &usb3 {
 	dr_mode = "host";
 

-- 
2.47.3

