Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205724;
	b=Wm7O2Dgptmtzi9G3H/lQzPNx/h7yO2G178SrNfHBGGdgCjEov6N3pd3+AbqAX6Yj+xVb
	 3hgjS2hz1QR40uFIArs2l7NLNyy4Ah/WgUo9+JmrgHaJJxdow7iHCwX0CfSeLc1uGEEjt
	 N+Oy0mNKImQDfoSDxTJj1yQ4hCMWhFRdIA6PFpY8TrtrMQdSIKkKULGHDEVOeIVFSNftJ
	 nAGL2Q2d+eCD3kWfaSIL9j+byThXZK+nwA+gL3nRWaPAaVcb54Jzkezc1BP5PmQVVdpFN
	 KDZ6DGkHR2n7CFmupy1Jgm40pfkR4XbojebOu6jsqiEvfs0Dkag2FYItT4c0DCNCNaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205724;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fj1z94JxqSds3r0vIaXv+xtcm3CZF+MADHPaOLDAc8o=;
	b=ou2Sda4roxdyM9S3KM/n6ZueC6ntZ2EKcPf09SntYZYfdUQT5hTR614J3cUGgUOBFFjR
	 Vi3ziXCfT09AE7Pca36UwBXZYaYTljrrRvIDriExjwAfAiWcDsrqt9Dp+g4SJWbh6am5d
	 j2Ho2gAleAV7PRI9wt17OV+gLLFk7gwGj2dzV82R2UEHyOQFllsQmW5c8KyEvgnWxEk9F
	 iah4iTabISz/meQCrst5KvMJTxqCSpcltxBi1/CaCDrCahruV4/mRRjDKZ9NonPy7QQmb
	 5scK+8GafPfgiXzQVHt5cERy5Cb8blLHYTeBKPb3+KEAeSapF+7anbnzNs4/RJFbFbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="bO6cBu/q";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TDo8+MbE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E73A606A327
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:02:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E73A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bO6cBu/q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TDo8+MbE
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pLV23193177
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 10:02:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fj1z94JxqSds3r0vIaXv+xtcm3CZF+MADHPaOLDAc8o=; b=bO6cBu/qiO2rJbPS
	ZMrOunPOZrWjwuVBl1AJ1LH5r2vi+DZ0RzWG2J4JGd0JWQvzNzF+O7Zk/HbYTUtQ
	4eO1nXJP1zBz2D/ICizOVR6hhAYBDR5/u+DD21aoEqnFdApMdU+ByvGobWkN1Faf
	FSqmah7Ogjw/zHywaCaaorIUHCwGcI/Hm4CbiyfqoAYxhe/dVAe0uFkPauI8dUQo
	HYfe4aBkynDXvDwIKhu9mezc8ksviFQnZLBVkQbOWGPqm0S86MgKCMGmxJXTquth
	gSCkD6i2v8R+GAigUnuVxbAzqB3IzS/a4zs51vFMkMC3v4Mc08A2Sbf/zMnvfPOc
	KYQdBw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m93122-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 10:02:02 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94975041698so2760319585a.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:02:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205722; x=1796810522; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fj1z94JxqSds3r0vIaXv+xtcm3CZF+MADHPaOLDAc8o=;
        b=TDo8+MbE0CkZkP4iSwnOOBiI0JbiO8BCRuh21Ygizic3yK4QfAL0EE0ysWx/vEMJ5u
         cZPoX/4WqoaQYjQ+5MHFW2k/wgLm+wdexVDI0Nrs8cHaAnQ5aDbCJ84Hq/AV4E5iMHJc
         f3ymhldOSAh7rP3krJqSk8mG/e7NWp4Did8cwxd5z2yayd5Y4wb/sm8g4pmCYORmpoEa
         7j8wL/OqYXseKK6tuXx7KAmx1hbUpH2pMx2yNHvAfdL/isuRjcpNiVDRgQ/YGNTTWijo
         TgLWENOFlqi7s1aOBU0P64cXM+U5jrMoK8ODQwfmWhArOEfc4wpk2+mc5m+7+ubd7Q1U
         AwkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205722; x=1796810522;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fj1z94JxqSds3r0vIaXv+xtcm3CZF+MADHPaOLDAc8o=;
        b=UnjY54KaYn46nHIYY1uzpCKPbY/rks4D2ZOwsgUHTsrgA/rfRaoZ1SWT6DbEZD9iyH
         BRQXgid0A7w/x6LRY9torgRhpRc6sie57d68/oVNDAzHjY6ahu2RLeFNqDa9ZIU+zniC
         DSG0gSU8gtw7sf2e7gdNozi+HEVxgF/6qiew1K4anFU7YuYBByfkMUwrKOirQUcpcD17
         zbNto6A3jFD3/Ttl1cfUXL7blHCecQCaiDE1bKSaOjUNeMn1SLxBd8dWD73AzX1aSgPG
         TVehmH2WPY1LYMKQwbQoMTYG/oTn4nKouIL+LKWaF50PZWDyIvQcyyPFa34ffOE4aKp1
         1UkA==
X-Forwarded-Encrypted: i=1; AL+hErElcaLAwdysa+eEbfhqVquM1Fa3VJUQ1M5ET7PjpsnBSzCkjb/FqTBnLijko8xztMRpZWiE6Cd1bpJF@vger.kernel.org
X-Gm-Message-State: APuU4Z80NuqWJxFIEdCiwWaaDNYZDVarZqgDE3rtQVlBvMmaoj9JwDJV
	6WD2JrkElZe+tQt5zqRE8qdRvKj0Ta6YszV9Qxu3JhHjYl2hAbERE035tVvSYLBqvv3g6SvIIye
	NiN6cu41qdbQMq8PXefYQOG0REweOHCuZQNhfW7MHzEcljhbpiLy9NeK+Bv9+hGso
X-Gm-Gg: AZFdTZdX4gKEUvrGgCYRlNLJAqlTAurLB9XhRtIiRAx+/iw0jMhXcrCP+U9CFpVUaOT
	/66z82svVL4JklMW1Y5KCQl59/VdqisLn0Npkw6tii/eszmqoHcChRT2orWlcDPAismBmtCWFpU
	GtbFK1MXO5CsCnrHyLV1xFtm6CSeN6GtDWsD7MLzsw/h/2JuD5B968rzyZOFQdS8dxVFp45Plly
	OGuolNtXQTwv3Emim4km2uRC4FhGGYYbCR0ahrWq0jJOfJ+yotH/qqPfz+SkzCPwcwYY9acSj47
	uT+mHkip8Z7qkjbvEtPbvyyvy6UvHLafIxvhat9OGkZKSaTXmCCQ3GiVxoW0a6ne7u/U4yI4jkh
	l86Tzh0/BcyF9X8is6cI5WxUuu2l3V6X8JQNwmA+S6slit6kF4Adig0pebAdP3fztA48zA6crli
	vmk9TTqVd6VHIAvG/DZR6JqXZ6T3W5m5yTFLVz1lCWWg==
X-Received: by 2002:a05:6214:acc:b0:921:1b2d:39c5 with SMTP id 6a1803df08f44-9212e0785e2mr685334596d6.8.1796205721871;
        Wed, 02 Dec 2026 02:02:01 -0800 (PST)
X-Received: by 2002:a05:6214:acc:b0:921:1b2d:39c5 with SMTP id 6a1803df08f44-9212e0785e2mr685334006d6.8.1796205721353;
        Wed, 02 Dec 2026 02:02:01 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.01.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:02:00 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:47 +0800
Subject: [PATCH v8 15/23] arm64: dts: qcom: sm8750: Add camera MCLK pinctrl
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-15-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=2166;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=opL002I7FM5Ze3Bel3zEd7kxXzinmfJAolEl00WY87M=;
 b=yDlsuG0su+kNG85agKGh3be/3qw9LL9dfP6IzIZ4gLJ7LdI5shrlc4aHXZC3xhRhq+bh5J1NX
 7oz8lW88ZKMBa2xZPcdWuUAJLuL3n0zHrfE6RF1AnlI4yaJTWvAXaMP
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX1cm3Y39/B0zH
 SlliHQtz2EBj4Q9qAu922oQpr/ldsWb/OYt4vQQXspiR8hBXpfXJrcpS80lNbctAm/EPjHtCOFw
 HURhZdIzId6X7/1rmE8vK1Df7me22NkADCghO9Utsik2P/EQRkH17fSNcoDXfiFDrfzc6MrZ3oB
 SZcAINPpa9i1cI0jBNNWniwQHVxN5ciAA/bJm3hc48Egwv5m52DsSHR75uAqmYPoKXkYEOKMxoG
 QVyMCXKXis1kKT0LKC0eJavnAQr2Si6AhX6ZcQp+xIfkIlD3XQksNJQJDgP+rILfeJl0ZpLKDxL
 2UKWkCb/DpHo/EdprXlKkyJ1tAZ5vzlH9hcj8GnAcZYiipejbvjR0SEjRFDRoqAaiI+Y5S+FRjq
 ZZeoEC9LXtO1oMVxsmhO0Ui5qT/QqoapmwL5RIgnYenAZz5TCc9rX5uQjJvzdJOzg/6tNpNEMc1
 eVyeXqMi9hMqVDNDFQQ==
X-Authority-Analysis: v=2.4 cv=S/ZMU4sP c=1 sm=1 tr=0 ts=6b0fec9a cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=ZY3ACuDlzNLtHqm84dYA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX0mDOaPLTPxB2
 7rsg4FiWuL6FOi6Midr2KeliHlHcsCos+7jqg2+KFaxarWAYj7IvHpWzh+KMUdeToCUHPog73LX
 2V/vSfdPT4h0makKy8fltVb4gToefm8=
X-Proofpoint-ORIG-GUID: xhL0Ze3lgblB6Tok56KoRajid93v7gwG
X-Proofpoint-GUID: xhL0Ze3lgblB6Tok56KoRajid93v7gwG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 bulkscore=0 spamscore=0 malwarescore=0 phishscore=0 clxscore=1015
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020039

From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

Define pinctrl definitions to enable camera master clocks on SM8750.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8750.dtsi | 56 ++++++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
index 91358e5d1406144b762176e584d14ab56bddc8a4..46622f392c7f4cbb5d4b28f673167218c42e45ce 100644
--- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
@@ -4428,6 +4428,62 @@ tlmm: pinctrl@f100000 {
 			gpio-ranges = <&tlmm 0 0 216>;
 			wakeup-parent = <&pdc>;
 
+			cam_mclk0_default: cam-mclk0-default-state {
+				pins = "gpio89";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk1_default: cam-mclk1-default-state {
+				pins = "gpio90";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk2_default: cam-mclk2-default-state {
+				pins = "gpio91";
+				function = "cam_aon_mclk2";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk3_default: cam-mclk3-default-state {
+				pins = "gpio92";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk4_default: cam-mclk4-default-state {
+				pins = "gpio93";
+				function = "cam_aon_mclk4";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk5_default: cam-mclk5-default-state {
+				pins = "gpio94";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk6_default: cam-mclk6-default-state {
+				pins = "gpio95";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk7_default: cam-mclk7-default-state {
+				pins = "gpio96";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			cci0_0_default: cci0-0-default-state {
 				sda-pins {
 					pins = "gpio113";

-- 
2.34.1

