Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798361225;
	b=DR3Jnj4bZxuwIyHcosG+4xhXvS4hfhoPioCNT2RebGm4YEjGb9a3bLBRzVHuJDrT3+11
	 2QDwhQHO0YX5t59wB74ZJhhurkFJPnqrzF0R7Jjq/odquoeNDblmgzYaqRreMXNdVrGao
	 pQlTvdnqWrbELvIs/j+svkjpa4rceg3LpWjAeC8dINynBRuzS/yfs+l25xvIhTs6rKu1D
	 blpc7Kzp6FRL4DM6wnv1BR7dSjVRJxEnztsArFHwmDp+QFfVikpbDOw1pFvBuLQLO2/Uz
	 +65K/MBB8EjhVvRf1VooH0cNwIXhAzyXKR7StfSDFxwv35Z1nU+q3BshDMkdnjZmOng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798361225;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+fgIFsmZmOqLWf2KgzmAbiCZucZ3uFSwHvlW1qjQ55M=;
	b=WCjVe64SnkmPIaD5VZLFHTHiD8PnUrtrNpEwchti3PMW8YLCV1XkOp7bGpq+dCqZKsse
	 Vx54ciYcwwMY1OPdld7ZNXA9YPrOSPHXe2l7Q1b3JaJdp3sSt+PCKbxB3rzVXJschCIPS
	 AdhG4bsTsiknlBViGM09zoahLz4lwr4d2dBnFHMkNGXSPhW+4wOf3IG8ukhDbQLiHR6t0
	 pPa+Jpu3F8NLMToiQGwhcb9JFBzj5sXVpb/6biSk8KIodjzCnMmvn8+bK0+k75EI8HAuH
	 wadwTeo2G2UFEPhykhKtijkpBkXJDqWXYCdzeF1We0EhGL6F7yNa9qXpjCE64g8ElOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MYcUNdG1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K7FQ1NhM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D50E606A321
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 08:47:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D50E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MYcUNdG1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K7FQ1NhM
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR7vSAR1747756
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 08:47:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+fgIFsmZmOqLWf2KgzmAbiCZucZ3uFSwHvlW1qjQ55M=; b=MYcUNdG1jK5mgb3J
	T/GLr0iGc+CzjRpLPWevcGMstifMNrhaLUKHihIY/tIWEY6hm4igXLnx+f7G74P1
	8+coArabr5ZkKbmvVlBeslDKXmBN4rvHtWdLJGFcwOvBI0dFrmOJwbaLcxFk6Bzn
	AQOHNjSrjsB7kf0Bj94FNCFqJKOgFlqiR2pcct35lMLoA/DghgjEhBXzH47HfRln
	vQlqNIOtxm4+1W4tw41Bcz3YsfUDUn4mSgZOCbzNjQCkCcpbP5YwQsbTrcG4MzCG
	6eIdrwicV5a3kQuXyTMu/EI4FUYv3G7C7/lxUQfZryDxCxj8u5UyG3hlkz2cd/HC
	Ymzhsg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6rjt2hr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 08:47:04 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-953c4593936so933484485a.0
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 00:47:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798361223; x=1798966023; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+fgIFsmZmOqLWf2KgzmAbiCZucZ3uFSwHvlW1qjQ55M=;
        b=K7FQ1NhMYzn3Q0qvYXTllXvPYqURDBpkteWoqewZ85tPk8mXlC7gY24wlO4UvUJK5H
         TyCjxxYXHHvCEYGdWwaXa1Io4PkqNhkSnPDjYHHaAfBV97LhpuX25N6xSjplqx25XXuq
         kdxkQkYMZKXLOFJFFwVatdDBh4CjaWivjMJ0F+rExaMh+ZED2xD00ihjx2h0aNlkpeLG
         Aa/5IPkZdBVqfiQ8JCsTWmJ4RcXLoRe8nZ4/CDk4DwPEhoX1gxKWIoud3IskCTgMs9Mg
         i1RLlBq82SVd2hj2uP5CXy7wPF1PD5J4xns7aqAlcPStf1ZiPvsosAr1Jyc/C2axtoHD
         nCGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798361223; x=1798966023;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+fgIFsmZmOqLWf2KgzmAbiCZucZ3uFSwHvlW1qjQ55M=;
        b=znMUXCAMZeVQpcRMc/PxEMDbZl9nygKDYYtWTx1PzKiY/qDCUpuVseuy/2/tiz2Kc4
         jH0gK66QKCgOhzvHnRrgwAWxTscNxz7JYka6SO+Hkl0YcsUcNGE6WQ1uzz085F/AkkEs
         gnEeVLYQgeFs9vgWZ6lw5qsEDWY1Ar5sD5Cfq+3dtWq9OJlOMoY6bHQmeU1jPc9THKj0
         HyKxU+Wco/X0+KtV+yhzMHcDDAYFjBrTwNnI47liaUYm9vHKVq1fJEIfWr46LJjLhNkr
         uS8a6So37Dko3GHqs/l2mlN/h8QlbH2jciRoX2d/DlHoAQP+Dho7RKRn6J0NXu8CtPmi
         9OFA==
X-Forwarded-Encrypted: i=1; AL+hErHduZXtx2SznrdmWDOHeAKs3URRN3OFIPBS1QYMYMU7pfPi/DQEL5kF9qSP7oeZnMinCNYgumngb0Th@vger.kernel.org
X-Gm-Message-State: AB4q+uH9VOozHY6Y0E3yNW0kKglvZu04BKNpDOLlh/sBimkmHDhlQKGO
	eWOzDoPb3DlK4JPJsO6I6aZwT9NM4kpDO481+a9lJCPsX2YqlW3N1IYe6Ot2ZT/iKGPHtpkJkXM
	4jfJ/cIWkmKCjjw0mpHfNqTWLoor3azGjhzdW+KLI2qyWRMIuCBunwyABST3Y4Qxh
X-Gm-Gg: AZFdTZcpbS47k4/tLPi9Jg576YKieqeLKyb/r/qESi0XOs1zE3cA3IU8Kms0wEJDZS1
	HQLg6ik/F7RdVhA5m0UG3ule8sj5PKTwL2z2P8AzVk3VGP1raUnHWas2YWlu1CL3YVp8Ac164Er
	MYXNhBxGtH7V/tmIMBo0tvjOrdrA8LuO/4PtVg7SQboUWQPsjgFGsK/GCqA5k92rHT0/Ly3y6Qe
	Snl2C7j38qfgaCGjhwJe5cfMjiqNzrexlzLz/XaB60YhHsPNUU51xGoPtCcnl2MfC90CsSa7hzx
	v5i5s4Tz9Qt1Yoy9CI3A23quXz9kWjlFffR8BGG+rzq9gZVVyvdmb2rt7OR2LE4P3i9y53vatTQ
	Dyj2gzUNeTU7R5YVxaGuMTvWMYqTiTscfWK+CkvYWjcdtlRssAcLJ7D0/woRWZ1Hhml4359LUYs
	OyjXdyuIa9b9cMxMbVcYzQ0jxbL4KpnykMuSENSL+MgasEN6C7/neIdvirFmv7Fkg335lmgWbS
X-Received: by 2002:a05:620a:c42:b0:94e:5529:5eea with SMTP id af79cd13be357-9562bf08157mr2927379985a.58.1798361223531;
        Sun, 27 Dec 2026 00:47:03 -0800 (PST)
X-Received: by 2002:a05:620a:c42:b0:94e:5529:5eea with SMTP id af79cd13be357-9562bf08157mr2927377485a.58.1798361223084;
        Sun, 27 Dec 2026 00:47:03 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c6a0bf3dbdsm17072521fa.25.2026.12.27.00.47.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:47:01 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 10:42:35 +0200
Subject: [PATCH 5/5] arm64: dts: qcom: sdm845-db845c-navigation-mezzanine:
 Describe the IMU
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
Message-Id: <20261227-sdm845-imu-clk-v1-5-13d6b5290782@oss.qualcomm.com>
References: <20261227-sdm845-imu-clk-v1-0-13d6b5290782@oss.qualcomm.com>
In-Reply-To: <20261227-sdm845-imu-clk-v1-0-13d6b5290782@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Mike Turquette <mturquette@linaro.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1525;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=t6lX+bIVeaKJflx8MaP2ndH5TmGqbSdsuvFwa8NzaUw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMNBvTqrkUIVXNCSBkEDL0MQ5xi73sQsllPH+p
 sUhD3LPnxCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazDQbwAKCRCLPIo+Aiko
 1WWWB/9ecyvGUay6+ZkFP5PE9aaiTyAqmlqLc2N+bFLvKlRs52kPcLkKfScviOhLt+TSPSWUr3Z
 Tpbxf/WbzBzejXMyGX3hd1EglzOQnLMAz/pqp1ApAujoL+zFV31uosD1NJSb6lKqImTQutw3VN0
 XH1FPvvEPtXvER7ayD+o8Fw2jwAZ2WcOxWC9nS6oHrn20d9EwGPcETnyt+NSo7P6Kj8pOSXJ4o8
 ab1jJB2kYikEkG5IzVLAP6EnVWb6lbm6Frb4x38tg+hgwfpFozSGr2ODv4axKWcMhbRWIMlcR8E
 8+vPjApyhMZHfJuaTOAdULNAPdZDRbX1FiNJYnGJulfUyxfT
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzNCBTYWx0ZWRfXwXO4cBAtasl/
 3ZWBFXX0V9/yWUBo5zClOMIy0z8oo1g4VtzX0dSnPJ6VDfL9sMJjbXhqGuQbJ+v9847vwgGcIw/
 6EJmrPf/KrEuQm/Q2zYxN8rpmwD1Fz4=
X-Proofpoint-ORIG-GUID: MefRqV3M82FyxVOWRdybsgyIzdn8qlQ5
X-Proofpoint-GUID: MefRqV3M82FyxVOWRdybsgyIzdn8qlQ5
X-Authority-Analysis: v=2.4 cv=DYGCOftW c=1 sm=1 tr=0 ts=6b30d088 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=9CCvu4nUjUr5VqY3dH0A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzNCBTYWx0ZWRfX2h9GYWr3r2YV
 zifSNLAnCo+5dQn/Z/SKnvAvc1Q4pIdvAyFPXboCiBPYodM73DgOBG5kQQHaBucB5EdqRn21Cq4
 d0MY0JZcX/iOkc3vyICPtoVAW0dIMR+JJkBZIjW1fHawqzh0k9e9XbgUzQ2OJl+8Rg7G7/GHBjD
 RkWB5QtsYUPrKNBZztDQaZAIa1wtOIy5AFCtESPIxbVm+lihXo8PSrVdXle1GYPs2ijachqJFPI
 AWCzBJJ5sobqswnmQreS5F2lNUCEj8PWUSxocBwkQpV8vY2roxuDsmEqusupMTrkKMzYHdJm/Up
 +XGpKYHq1dgxs6yV8fMeksvTdVEAm64w4WBfvSh4c/kG65wNZjV+w6ELZwyn5WfQMKccGtI8hic
 QMuehf+p6hECjX+7N9A/A1O64jb7jHty5Mx8LUeLlgtHfHxKSGq64kuuih+geMQ9zVHC1w4ekGG
 HPGd3nIMnbDAEqbcV2w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270034

The navigation mezzanine carries an ICM-42688 IMU, which is not
described and so stays unused. It is connected to the low-speed
expansion SPI (QUP SE2, chip select 0), with INT1 wired to GPIO10.

Describe it.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../qcom/sdm845-db845c-navigation-mezzanine.dtso   | 27 ++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm845-db845c-navigation-mezzanine.dtso b/arch/arm64/boot/dts/qcom/sdm845-db845c-navigation-mezzanine.dtso
index ca47ea5d91ed..80ecfcaf85c7 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-db845c-navigation-mezzanine.dtso
+++ b/arch/arm64/boot/dts/qcom/sdm845-db845c-navigation-mezzanine.dtso
@@ -8,6 +8,7 @@
 
 #include <dt-bindings/clock/qcom,camcc-sdm845.h>
 #include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/interrupt-controller/irq.h>
 
 &camss {
 	vdda-phy-supply = <&vreg_l1a_0p875>;
@@ -80,3 +81,29 @@ imu {
 		status = "disabled";
 	};
 };
+
+&spi2 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	imu@0 {
+		compatible = "invensense,icm42688";
+		reg = <0>;
+		spi-max-frequency = <10000000>;
+
+		interrupts-extended = <&tlmm 10 IRQ_TYPE_EDGE_FALLING>;
+		interrupt-names = "INT1";
+
+		pinctrl-0 = <&imu_int_default>;
+		pinctrl-names = "default";
+	};
+};
+
+&tlmm {
+	imu_int_default: imu-int-default-state {
+		pins = "gpio10";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+};

-- 
2.47.3

