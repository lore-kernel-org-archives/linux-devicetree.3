Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318816;
	b=3BwgYwQ1r1wRRUi7fpFTzXr/iN6aQOmhEF4xa9Z8+ij0ce2RyJqpPmkhhOHMflCl0qvM
	 Yo4IL/f0Djl4KTOQo7ZNK33Xask2jJnedn1AfMXBDcK5ShdUA70ks1flKFvWimmVihCbY
	 xC90C9lQNtN1jy9ZntIwpadhk4QbgRU56qQfnbb5LJzGk6MQdImCh2ksNVbxFoKQRbvG4
	 AOg5yf2IJKJ2ClxTdlarB/b5h5IguMPdl5wCCpAM4Mu76cxNLz/BFOnXSPmr5rp95Rjcd
	 vnaRVxr0ng6Vobi5JOag1oEWT02DRJYBgLfMB3M3Im0XBennnKs52lDJafZlZdzJXiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318816;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BlirIxSZf6bmxGq7YpyQGQCf/+GhsuDBl3EyEkecXdk=;
	b=iGrq40bDIfbFx28EW4Y9hPtvs/P4jBXn1oNDU5y0cL/46lTjDEZPy7m/xWnrqQrELjgc
	 0VHmbt9muX1S187yTbfosvo9P7/jgy8nr7N7ZNt3s6T89kgKURUubQ/NhvVBVZIvPJQu+
	 Yez82how4Gji/e4JiQOtytbw1qmVn5IEek4np3P3XNqkoyBXrnsOGPych8L7mzCyAFJ0m
	 dK5vzqUx9FuLWm3zJyoCQ12W/mM5lUXOxUo/EMfPfc1WdkNAkKqK7/pr1iddzg+TUunAW
	 hvGyda93BFaF0OHvEImWxJgYFRS9owx8rVz55Trv48ln6+7aX2jXuZK2X2iMJ9XsV7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="n7kYr0/2";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T4+iu4w0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C26A606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:13:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C26A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n7kYr0/2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T4+iu4w0
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF5XwWf4029526
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:13:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BlirIxSZf6bmxGq7YpyQGQCf/+GhsuDBl3EyEkecXdk=; b=n7kYr0/2Tb/pS9nO
	P4mSWSCFjSw801b6hx00sBmXn8RD6aLWhPPsg/kClJ3W/Kk3Pff2P4lSzqWBGaxK
	kaPyAlAevw4dEOcFgOp782EGM0vG1VNa40TjjFTh4klDCm8q1uSPs3egjFp6LYWT
	v349L++TdWN7k5tZqEQLff/c87VCb5dKQUC7UUDOsOL/THh/2Tcw7Tkimd3nY6CC
	T7HtWyC9T9cWk5ue87V9PqWFIUK8eNund1NaTs+8pv6jstVapW/YjXBj4t9YYd2N
	AAXQYGkYTbb0/Dj/O8GG97o21KwxryVLm6FYjIkkL/z8TOT3Q/t8GHiZ/GpP47GV
	ngzoNg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh08b78-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 07:13:34 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so523754a91.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 23:13:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797318814; x=1797923614; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BlirIxSZf6bmxGq7YpyQGQCf/+GhsuDBl3EyEkecXdk=;
        b=T4+iu4w0BHRqWe7Gp3MbAr79UZ063OeTtW4iosBmNGu844J+T113/4VkzVUBlz4HMb
         3jQaYHKNXqPfhJeOgLBCRn92rv6IDYQCYyWukMVt9Z0utj9KJTxYP1Np+9U8xLDrvTV5
         2Jy0sGNh7MenQTwnIyS0XMI8Lsv5FoRRqNDnP7ubH9Vpy/pnpHNgEmsmf1wIto/sUh9U
         KV+s0cqFFd7aE/gsRB8UYNMFe6mloKTI/uG8CNRdjtFdERT+AVZhSJlCLhOODLLZ26Uo
         bLHezx/+7Gf+tnfr7NaxfubRzSg4VBZwR/alcpwGq/gHsWj57KsTc9B7SKqjsUUQFBcF
         HByA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797318814; x=1797923614;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BlirIxSZf6bmxGq7YpyQGQCf/+GhsuDBl3EyEkecXdk=;
        b=EVnpC2yvD4F3Y5ZN1/1XZDQgyfzh1n+8d9AwqHS/hcDY7mD+ADxJBIBGZVDybiaya9
         TBcDnxeNOb3X8jcef0NSeIeWW7AjUWHpilKOYSfIr74mTE9SLHh8Jy3ecfdlhsxUGycJ
         BgVdo8OCxnbSz2FWdFJdCuEH8Mw2Il3Wz0NGusHTtwgGZYa+hUkcMXiRO/APasqLa9Rv
         g+IMb/K1avRksz4i1ZfPjshwHBvRVqXwEqQ5L199grSGixlj2dqUP6KEKI0SSoDmG6re
         +PQzHar+mOcdSypVwHmzRJMYtw0G2UvxxOpnCMOPYDo5q+BV50+m8AT1WIVeuMgmBgkM
         Lu/w==
X-Forwarded-Encrypted: i=1; AL+hErHZLcSHGFiEIBrR/zbKi70CxCdc/E/yMaXcMy+s+cxC11GohTi9p1UQyLoq/5xxzQWU4qXHAeANj9Qf@vger.kernel.org
X-Gm-Message-State: AB4q+uG4wDOpyU0q3qi7SGKmBcxdZG3+DeGpnGC2+80pPlgBbGwG7uKo
	qCTmeJDMKIay0+z2HwA5V7ltgLr8IoUWbla1zDoj0kkSlH6SD2nOeXKZ8RGWLkt8hgRmiP6hANR
	8m+eH3rWd6YFKdmyDDtuWTt4MpGv0+cCGEBxM1v90xhZ/TaXENup1fLAbyOraa+UC
X-Gm-Gg: AZFdTZewSeitGv6GDu6YWbH+E4qu4M90DUU5/FObJFEi4S4qiswGE/8k6TcfdgeOWrY
	vIa1rruv4fA3sAzDB73oTB6CRXIsbup72mtxd7QcoqD+LZCa9mPyw2XpcwAvkdr3OwX2bJGB6OO
	q+AZ+HEGobO7y+FggcqGM/D7kxEdBfLd4gn/5b34iQJpEEwgGqUhxuWNW/SNtBXFzmcqeV3CnCT
	rPQVFd4lSSFiPB823RhVEq2YlzDE1N5y7GGNl0DDFC+I9tUx62M+/fzhQS0E5BQytXXwqZQgjNh
	8lPBko4ZlyBfW+3OT05PsKQpcDyOAzAs5RVsun5CW99T8PPYJPqB2/Kw9JatD9RwxEybz8aZ3+q
	/6zw1qSB/RNiDAK1zMYlsaLQzk1swd/VfsEMbY3RSStuQ26zl/vKAKtsRELu3qEDqR09CONpA5A
	Or
X-Received: by 2002:a17:90b:4aca:b0:3b5:728d:2d22 with SMTP id 98e67ed59e1d1-3b931499134mr1202236a91.31.1797318813977;
        Mon, 14 Dec 2026 23:13:33 -0800 (PST)
X-Received: by 2002:a17:90b:4aca:b0:3b5:728d:2d22 with SMTP id 98e67ed59e1d1-3b931499134mr1202206a91.31.1797318813441;
        Mon, 14 Dec 2026 23:13:33 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbe5esm1995588a91.16.2026.12.14.23.13.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:13:33 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:42:46 +0530
Subject: [PATCH v3 4/4] arm64: dts: qcom: glymur-crd: Enable HDMI output
 via PS195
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
Message-Id: <20261215-mahua-hdmi-v3-4-be6111fdcc8e@oss.qualcomm.com>
References: <20261215-mahua-hdmi-v3-0-be6111fdcc8e@oss.qualcomm.com>
In-Reply-To: <20261215-mahua-hdmi-v3-0-be6111fdcc8e@oss.qualcomm.com>
To: Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Andrzej Hajda <andrzej.hajda@intel.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jonas Karlman <jonas@kwiboo.se>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Nabige Aala <nabige.aala@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797318777; l=5462;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=37UsKuIwaKWHcFBVzJZRBAMRKKeqrpomz2ljS87crks=;
 b=s5x4/sEVXBwCqtIMqmzzdBhwvVnpH+j/LxoeoLTObXCyTYABVQ0BvuggDRRDGUsFVO6rB22Kt
 eM9WCXF1tjbAnTRCDJ9FlJMod/4TVEqaqbH5r62F18dnUGwUioeytNK
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfX/wbQ+4axhTgk
 RXxJhnErVDvKZRJK0bmq0THCa4za/7R5OwazHLKeyheOojNT9XriR/GpzBxM87u77Vn3P0n6GUY
 jJ8rdGHC8nGAmDY+4oBJRhMGKHzkOe123EjrHheOO1esl6HNFENHNk7ZLHgU95frRURMFMtMSnM
 kQpwkktLFiO0FOnUszEJh/mA1GtbcYI2bFWsHcMlfuATL4PXFMKfGwexN2pzw6iYXKSv/7EoYLv
 0/tm3F5kwPUylMW/EfgGSE9CeXaRvKbcBXayvatJ5Rnx3rRlfnGJR+wcXEw3NQg0GBKUCC6RBdN
 99vkiysG+hiWjKWEK3i5Db0hTueGnI1e6NHAaxCkS3s6EmtZgIS1o47l6481UrEeOr8VdI6ysTe
 ajpecVuDjxYumtbtmOp9qKe2FKuMxr0IusAx3X8kxMM+5LKCtpxL2Pi4Ljb+n9o+Xa0I4FI8UXt
 zzHI+XtOP6il6q3626w==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b20e89e cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=4OHBDxuNJHQT2aTpCosA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfX5X5IOTtfEZPz
 WJrzt9sNQmE8fo6uhmNaNyUbMiOxaO0Mg/36igdx/YPHiGNGSkyOvn1ebRF8zZvlZ4VwME6RUps
 gcNSrG2XFslrpuVAKsUwCTTpCQu9H5g=
X-Proofpoint-ORIG-GUID: IWquvn7u9RkFnUZ90CiVwbPlAAAgqNBu
X-Proofpoint-GUID: IWquvn7u9RkFnUZ90CiVwbPlAAAgqNBu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150028

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Enable HDMI output on Glymur CoB/SiP, Mahua and Kalambo CRDs through
their shared glymur-crd.dtsi.

Describe the PS195 on i2c13 (qup1_se5, GPIO52=SDA GPIO53=SCL). The
PS195 GPIO11 is pulled high on this board, selecting I2C slave address
0x48. Add the three HDMI power supplies with their regulator-enable
GPIOs and pinctrl states.

Connect the four-lane DP2 path through the USB2 QMP combo PHY to the
PS195 DisplayPort input, and wire the PS195 HDMI output to the HDMI
connector. Add the GPIO126 HPD pinctrl state to glymur.dtsi.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 147 +++++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/glymur.dtsi     |   6 ++
 2 files changed, 153 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
index 5960980a67dc..1b3f36a050b4 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
@@ -63,6 +63,17 @@ switch-lid {
 		};
 	};
 
+	hdmi-connector {
+		compatible = "hdmi-connector";
+		type = "a";
+
+		port {
+			hdmi_con: endpoint {
+				remote-endpoint = <&hdmi_bridge_out>;
+			};
+		};
+	};
+
 	pmic-glink {
 		compatible = "qcom,glymur-pmic-glink",
 			     "qcom,pmic-glink";
@@ -142,6 +153,53 @@ vreg_edp_3p3: regulator-edp-3p3 {
 		regulator-boot-on;
 	};
 
+	vreg_hdmi_0p95: regulator-hdmi-0p95 {
+		compatible = "regulator-fixed";
+
+		regulator-name = "VREG_HDMI_0P95";
+		regulator-min-microvolt = <950000>;
+		regulator-max-microvolt = <950000>;
+
+		gpio = <&tlmm 55 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		startup-delay-us = <1000>;
+
+		pinctrl-0 = <&hdmi_0p95_reg_en>;
+		pinctrl-names = "default";
+	};
+
+	vreg_hdmi_1p2: regulator-hdmi-1p2 {
+		compatible = "regulator-fixed";
+
+		regulator-name = "VREG_HDMI_1P2";
+		regulator-min-microvolt = <1200000>;
+		regulator-max-microvolt = <1200000>;
+
+		vin-supply = <&vreg_l18b0>;
+
+		gpio = <&tlmm 54 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		startup-delay-us = <2000>;
+
+		pinctrl-0 = <&hdmi_1p2_reg_en>;
+		pinctrl-names = "default";
+	};
+
+	vreg_hdmi_3p3: regulator-hdmi-3p3 {
+		compatible = "regulator-fixed";
+
+		regulator-name = "VREG_HDMI_3P3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+
+		gpio = <&tlmm 170 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		startup-delay-us = <2000>;
+
+		pinctrl-0 = <&hdmi_3p3_reg_en>;
+		pinctrl-names = "default";
+	};
+
 	vreg_misc_3p3: regulator-misc-3p3 {
 		compatible = "regulator-fixed";
 
@@ -558,6 +616,40 @@ touchscreen@38 {
 	};
 };
 
+&i2c13 {
+	status = "okay";
+
+	hdmi-bridge@48 {
+		compatible = "parade,ps195";
+		reg = <0x48>;
+
+		vdd09-supply = <&vreg_hdmi_0p95>;
+		vdd12-supply = <&vreg_hdmi_1p2>;
+		vdd33-supply = <&vreg_hdmi_3p3>;
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				hdmi_bridge_in: endpoint {
+					remote-endpoint = <&usb_2_qmpphy_out_dp>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				hdmi_bridge_out: endpoint {
+					remote-endpoint = <&hdmi_con>;
+				};
+			};
+		};
+	};
+};
+
 &lpass_vamacro {
 	pinctrl-0 = <&dmic01_default>, <&dmic23_default>, <&dmic45_default>;
 	pinctrl-names = "default";
@@ -584,6 +676,17 @@ &mdss_dp1_out {
 	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
 };
 
+&mdss_dp2 {
+	pinctrl-0 = <&usb2_dp_hot_plug_detect>;
+	pinctrl-names = "default";
+
+	status = "okay";
+};
+
+&mdss_dp2_out {
+	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
+};
+
 &mdss_dp3 {
 	/delete-property/ #sound-dai-cells;
 
@@ -895,6 +998,27 @@ ec_int_n_default: ec-int-n-state {
 		bias-disable;
 	};
 
+	hdmi_0p95_reg_en: hdmi-0p95-reg-en-state {
+		pins = "gpio55";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
+	hdmi_1p2_reg_en: hdmi-1p2-reg-en-state {
+		pins = "gpio54";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
+	hdmi_3p3_reg_en: hdmi-3p3-reg-en-state {
+		pins = "gpio170";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	kybd_default: kybd-default-state {
 		pins = "gpio67";
 		function = "gpio";
@@ -1105,6 +1229,29 @@ &usb_1_qmpphy_out {
 	remote-endpoint = <&pmic_glink_ss_in1>;
 };
 
+&usb_2_qmpphy {
+	/delete-property/ mode-switch;
+	/delete-property/ orientation-switch;
+
+	status = "okay";
+
+	ports {
+		port@0 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			/delete-node/ endpoint;
+
+			usb_2_qmpphy_out_dp: endpoint@0 {
+				reg = <0>;
+
+				data-lanes = <3 2 1 0>;
+				remote-endpoint = <&hdmi_bridge_in>;
+			};
+		};
+	};
+};
+
 &usb_hs {
 	dr_mode = "host";
 
diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 2e347c7e8f43..76c48d939ba7 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -7012,6 +7012,12 @@ data-pins {
 					bias-pull-up;
 				};
 			};
+
+			usb2_dp_hot_plug_detect: usb2-dp-hot-plug-detect-state {
+				pins = "gpio126";
+				function = "usb2_dp";
+				bias-disable;
+			};
 		};
 
 		ctcu@10001000 {

-- 
2.34.1

