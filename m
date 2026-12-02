Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222554;
	b=fytz762wv6voUJy5dhSFVNRIjQA8hNlEmnTjwRp33IjcxsIyGo+SFDyqStfe70bEx096
	 3fXoFUj5vdWj8CyJULKoIeG+vsLDEHjsH5QBCkWrNHD3n4OQsvJEIoeh5shm91uADrQzR
	 5jqaro898MtYixf7YXJ///AYBACPCtRdwnO77aeWElVPI8dFtsyMdCG9blpi2aF6sOHuE
	 rxv8zI1YTx8YooItsRLgAs07IqHkVVPaiA+HoCdLJTkSfIkeclgJG17L1E7LPXxR5YpZc
	 PCXSTaNLTuS9PmJNpLdlyE0jkUs18S+KK80U26r5Hneh2TsMWx267YIKlipVaGnj2Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222554;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gPjFbXidmvme0oHw+r0w6X1HO/cOXWKncx62ewSuO7U=;
	b=IqshQyfhjhJNUU65LRUGRxQdY6iullzhEVv2a76PAw+Md21i+fkaYEey/L1jgyXLyGgo
	 kpmdeXEamvDwWzTTk+FT+0YcQUVVBkv7G0SPo6CMic9SnmnFMoxX7r3zbr9/qv44r0fxT
	 vX9Cx3XDUDll2JhLMH0Luq6c94SAeRvELasReaEa0jh0aiFAwYGIbbJ5/boUd4Jjq7EeB
	 R9KuojiXqMgqq7dFaFmaX29dhHBGa6c9GVaj/OoO5jEJf2CK2XNjmHTQv0s78cDKFrxVD
	 07xQU6g1WY/QVfgC7RUtWzt5FseQVYrHo+eNfmMwNQRDVJ2eD+UWlZvSM2nOnoddSHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lzlIsd1b;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V1NtS+sg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B2C606A681
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 14:42:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67B2C606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lzlIsd1b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V1NtS+sg
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQGhg3230088
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 14:42:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gPjFbXidmvme0oHw+r0w6X1HO/cOXWKncx62ewSuO7U=; b=lzlIsd1bjuqmHvE8
	yqy67oC7SuTgMDhzDT1xqU1ji8N4kNUBXn31wuqLJRtPFk/Yk/8yCgIbG908Etty
	BddonmpVMz1y5LW7vFVoRxa96A0cUjBsxBEIHmWhcbBi/7aSsKHFAJRW1K2k+Aj5
	2hpHqmbxEhybJ8qlF8TQ3kKcOqm4qt6WI2k+amilrdU00MJaFhkwUC0Nz0BLOhrZ
	LmTaqKjfPqaCHwKwlebPfYJh/czb7O1J6kZhLo+b/jpESUdxk7Juom8emS9wAZk3
	QiKv7n4t0EfkJZi5lkMmGpoL5O50QLlJebjpZ/bixVQJ7J3eIFfMCQas1BUX2w9z
	s8ONnw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3kbky-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 14:42:33 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386b8624cf7so2105893eec.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 06:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796222552; x=1796827352; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gPjFbXidmvme0oHw+r0w6X1HO/cOXWKncx62ewSuO7U=;
        b=V1NtS+sgj+za5P3qwqwgGA8POFIjW86jdWzLJ9Yirz5G6yTbzrKKe4oNO92TOU38kU
         iN3wIFdveC8BQ36w2qWctlR0nhJIRCflPKkJuQ+0yI35Cfpt2+Jm0jgSbF7UQn6u3mg8
         vq7XwqPDdBmNoKBT7y6Jgt4eyjWNgkiZojKRlYWsUc/4UXCMhYbPXFVU7IPvR0iEaz6J
         NrJEdMmvrYAjIoCJg+8BlxgmJaAWgnIb889LQfrsnsvCGU/P/VvNBw1imGv0XZ0LqKGH
         vMZnYW/r/qmyhxjzWSyME/8cwarzWT1xNrex3yy+j+wiVdMkVkJ0Vw8IAtNTM2W1rmEh
         Zp0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222552; x=1796827352;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gPjFbXidmvme0oHw+r0w6X1HO/cOXWKncx62ewSuO7U=;
        b=ZJwZ+DAaDYwz3RwqpTAhdAwmyRxp0CYKp423H5MnbZU70LMMmMIGvRp5YSjg1ex1al
         cnux/dPVPx8/0dlZ7qiAJaDX363uK5HVIqynmra8F0+q6md/cuNE11o+XuWsPDFzBYq7
         7jzVfz67mWOcAmxvj/3EekgOzAEpzxLEhsoWds15E4y4ech793qXi4V/J7tENCxOsG9u
         gseEHAVqd271n3Pa0AcC33Tgx7NDvrUVFvDSISvtIvUikXoq/rEzF2R+Dc1JnxO38Wdi
         koj0e+U6slxaOnE6v8Eoocyac3LhSzwycsNXzCr2SVExB80QMiYW5kpjkmGJu9neJUd/
         uUZg==
X-Forwarded-Encrypted: i=1; AL+hErHArLPVUU3A4kPhLEt9kTsvYxj4fewVNVNh/3/3+NwX5/eetBSwzB3uqkezWQI8r6WH3FTJMdDW/P+T@vger.kernel.org
X-Gm-Message-State: APuU4Z/BBZW60yY83ht0kGQqmVQ6QGDYYnMq1s7flQM8O9lbVd0TcYpZ
	BlGhrtVD9PjQU3Ne7O25WPa7xWV8tFrWKfu56Xo6Udotbt6bczYSMoUcDVYab3CcVY28lhgOh5o
	Ilq1C3EnAzua3RzSGIULhOdl2ixgUfoAiasPWv/wPyVswcEGWjSHNsWA/N3F914G6
X-Gm-Gg: AZFdTZeLtfaz3of2AxJdd91+mrRpbhwZOPTuCZqRGx4zkkv9s+OUISmctqjQ9Q/SEzD
	0mCIc4QGsVrP3a4Q86OxCJ3bvQ2oYTyFYNm+bpOgdAUdHVL5WVgEAWaeCUM05HgTaOVNj7eigqi
	lxFuwEbONpjivCy9a7FeL8m3KZQtvmnaiOBocnlKHYCkwnysiMjluhUGciOD162l+YHc4HfbuG4
	eu9Goj2x2DKLxsnzDDspMh7QKYuaBi5oOAJWBK6XqtSvWBf3Di+uayBP4hn3YTrtVmVlSHjrQAo
	N29gLUyZp5S5DBaQQ52UDgk9CcJU+0CM2783jNARP9khootWlH08diXYioHA826UdavU6V7+KUb
	ssVC3GzNO6c3CIhNtJMqwBBkZcvy5JkUta8S9Z3Rt7vab18hg/6uAGwbExXkaQy9VEU0mN/Ispo
	ggAt6ztKGQ77Pn830gmtvYY9yBiwUSeRsB07WGt5mLpTR5UDN1833A1/4BItY=
X-Received: by 2002:a05:7301:df48:b0:386:a5d0:15d9 with SMTP id 5a478bee46e88-386a5d018c8mr33287903eec.37.1796222552448;
        Wed, 02 Dec 2026 06:42:32 -0800 (PST)
X-Received: by 2002:a05:7301:df48:b0:386:a5d0:15d9 with SMTP id 5a478bee46e88-386a5d018c8mr33287878eec.37.1796222551715;
        Wed, 02 Dec 2026 06:42:31 -0800 (PST)
Received: from hu-hangxian-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm147714345eec.10.2026.12.02.06.42.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:42:31 -0800 (PST)
From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 06:42:25 -0800
Subject: [PATCH v26 4/4] arm64: dts: qcom: kaanapali-mtp-camera-s5kjn5: Add
 DT overlay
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
Message-Id: <20261202-kaanapali-camss-v26-4-1b7285860a7d@oss.qualcomm.com>
References: <20261202-kaanapali-camss-v26-0-1b7285860a7d@oss.qualcomm.com>
In-Reply-To: <20261202-kaanapali-camss-v26-0-1b7285860a7d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        jeyaprakash.soundrapandian@oss.qualcomm.com,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.1-dev-17221
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b102e59 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=azXR8Rw6a_W_3m1MFLIA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: BjkBueES5Xlp0tz7Sea0sBXbK4KTfLDZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX9GiP2YiEun5+
 yC78tnEbsHX9bK7ND0YYMbArk7KmFMw7tdNA0WR4990j9aUyedbY/+k3Gz5RqHJHOSd88Z1x1BS
 uK2HOmfWcuPPxbgkfV7tljxrp/oDygU=
X-Proofpoint-ORIG-GUID: BjkBueES5Xlp0tz7Sea0sBXbK4KTfLDZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfXzmWOVHErK6zv
 8REn2FaZtcczTaKu5qFmqaMASIV4sT9pj7xG9CA91m7ljJDNaWFGFwQn+ryNFD76zy1amzOd4cb
 y0z5q3X9Lq58+3BW3heKa3EaKUNzNdwXi5wzfwMyFOWzec9u1NWh7c6kfGXlyIv+lGWEeZhDRCm
 GcDhYENGxF60PtjCIVsHyPg7MKbl5TOdhAxcOJJ+52NCq+2wpxaWEeK2GesILuiAYEBBRsVLYxZ
 jRLLiW0smxv4Tzku35JzviXPV2k0lCDBzA25m5ShUURBXbRFf4ocyu6/ybRWhmaZfpbcY+Y5wrH
 4N3Cb6b5kSwnGHu2Xf7XDJBFkYxYwfcb5V9CPFuoIlbBkAIyREbMuecSIud/e3AjOGDlz5sRLcz
 GHL3asFUH/UykV0x8LtkmOwS30tMgwFBDI2AxREFeWqNzUDX1rM04/mFgFKatf0fNozoifO6N3D
 74fIyaDsYrV8iN1k7bA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020058

Enable the S5KJN5 image sensor via CCI on Kaanapali MTP board.

The Kaanapali MTP board connect S5KJN5 with QUP I2C bus by default. This
DTBO enables S5KJN5 on CCI-0 interface connected to the CSIPHY2 in four
lane mode on a rework camera module.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Tested-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile                  |  5 ++
 .../boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso | 81 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/kaanapali-mtp.dts         |  7 ++
 3 files changed, 93 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 19310879349d..07cdea5a74cf 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -61,6 +61,11 @@ dtb-$(CONFIG_ARCH_QCOM)	+= ipq9574-rdp449.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= ipq9574-rdp453.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= ipq9574-rdp454.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= ipq9650-rdp488.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= kaanapali-mtp-camera-s5kjn5.dtbo
+
+kaanapali-mtp-camera-s5kjn5-dtbs	:= kaanapali-mtp.dtb kaanapali-mtp-camera-s5kjn5.dtbo
+
+dtb-$(CONFIG_ARCH_QCOM)	+= kaanapali-mtp-camera-s5kjn5.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= kaanapali-mtp.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= kaanapali-qrd.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= kaanapali-xiaomi-nezha-cn.dtb kaanapali-xiaomi-nezha-eea.dtb
diff --git a/arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso b/arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso
new file mode 100644
index 000000000000..d0e39855e0e6
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso
@@ -0,0 +1,81 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include <dt-bindings/clock/qcom,kaanapali-cambistmclkcc.h>
+#include <dt-bindings/clock/qcom,kaanapali-camcc.h>
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/media/video-interfaces.h>
+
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
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	camera@10 {
+		compatible = "samsung,s5kjn5";
+		reg = <0x10>;
+
+		reset-gpios = <&tlmm 3 GPIO_ACTIVE_LOW>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&cam_mclk2_default &cam_reset2_default>;
+
+		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
+		assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
+		assigned-clock-rates = <19200000>;
+
+		vddio-supply = <&vreg_l4n_1p8>;
+		vddd-supply = <&vreg_l1m_1p0>;
+		vdda-supply = <&vreg_l4m_2p2>;
+		vddio1p2-supply = <&vreg_l2n_1p2>;
+		afvdd-supply = <&vreg_l7m_2p8>;
+
+		port {
+			s5kjn5_out_ep: endpoint {
+				data-lanes = <1 2 3 4>;
+				link-frequencies = /bits/ 64 <1248000000>;
+				remote-endpoint = <&csiphy2_in_ep>;
+			};
+		};
+	};
+};
+
+&csiphy2 {
+	vdda-0p9-supply = <&vreg_l3d_0p8>;
+	vdda-1p2-supply = <&vreg_l1d_1p2>;
+
+	status = "okay";
+};
+
+&csiphy2_in_port {
+	csiphy2_in_ep: endpoint {
+		bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
+		clock-lanes = <0>;
+		data-lanes = <1 2 3 4>;
+		remote-endpoint = <&s5kjn5_out_ep>;
+	};
+};
+
+&csiphy2_out_port {
+	csiphy2_out_ep: endpoint {
+		remote-endpoint = <&camss_csiphy2_inep>;
+	};
+};
diff --git a/arch/arm64/boot/dts/qcom/kaanapali-mtp.dts b/arch/arm64/boot/dts/qcom/kaanapali-mtp.dts
index 9eb02fd09dab..c70cd39bcb75 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/kaanapali-mtp.dts
@@ -1243,6 +1243,13 @@ &tlmm {
 			       <119 2>, /* SoCCP */
 			       <144 4>; /* CXM UART */
 
+	cam_reset2_default: cam-reset2-default-state {
+		pins = "gpio3";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-disable;
+	};
+
 	wlan_en: wlan-en-state {
 		pins = "gpio16";
 		function = "gpio";

-- 
2.34.1

