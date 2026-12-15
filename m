Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340677;
	b=wAa1yMWWSWjDGaT/oiOhnrmI++7HsAXEErgbzbat+BTKLn5NsddTmyeiW1IOg7a0fBU1
	 PzN38gsxKwhFwO23eEmew9wgG9ajM4yBwNYZGNrBZszEWRr0eGFdxiK3RzVpKNAVT7vlu
	 NTqjSEUVxUpyBjaocwamU5xscuc+CnqNvYubRT1JvVAREfhmQqfI4U39wpkQRchu5aOCk
	 VRevLcT6SM/Fe2jnhPwoy6p61dkGbiO58UYuuQOf7v0a9LmPx/Cg2gxGVxtTXaM97coCP
	 m5e08cXr9eJcHNsKev900AHsgAhzeUvKaGsp9QUKJiLt1UA8yTh/8vMxQ3q/IHllH9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340677;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=amXtRpzbLkTObSq7mI99bYQ84wPB4rgiz8DGtx1pEJY=;
	b=IxO8h/xYJp5H35pOyASOP11rtN0vKxHQFSdcICVEXGBl3LrD/atqVUVUKPXSV1GMYgR0
	 +lfCPeZO8Y3lwPel2BENSISdgSRIn/1qoyroGhAktYSFPLperSq/CxHImySFL7p3i9qiu
	 bWH7twd3bGnU/jMttH7CrEWqHI54O9yN67GeM58ozfaBAHaKjJ/EFSU3rkrUcjdwqvqHs
	 bAQyEB9jLv92DfK0Scc4LCag8leahR1ybCZEBOAH2/pKII/5knRrsGpMQjk9de0TkZRvw
	 viX/bZnE3AhrcWlS3Cn4JnySK2vyRTg3ST7oNYFPyTjt7c0uhh+/lLUwiN7GyQH8Nfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="maWfE/n6";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UQuF90Jc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02658606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:17:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02658606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=maWfE/n6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UQuF90Jc
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD2aGV2052213
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:17:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	amXtRpzbLkTObSq7mI99bYQ84wPB4rgiz8DGtx1pEJY=; b=maWfE/n6WJNwhha7
	BNvLsqeTL0NtYBvHkgPy41E3Z4lKXLwk0hqFP/alSuNloJ7pjTeujmyhPWVma3cM
	949M51Kqs/f8m9bP9XmOv4BZGRZinW8Z3s0ldjxg9/c8pbWilXQDkmHX9+FrPe0y
	UyMoBzwmkRYFsymcrIBFDKpPLPsBnlVA2dXLaeoUWFwP7GusgoXSSZPLSQ74EQ/Y
	4WSiStRH+wEajbMBxI4kGUXbIQkrp4twYJpvGWKrhXl+KLrhtwbXFZoc2Puj60uo
	PVpEwpapPKrmIzyww50dmVZPaHwsGGcNXKn87Wl9wXG07THLkEmZXS7873bTr0sa
	elcN9w==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhtwvx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:17:55 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b608b74904so728419c88.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 05:17:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797340675; x=1797945475; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=amXtRpzbLkTObSq7mI99bYQ84wPB4rgiz8DGtx1pEJY=;
        b=UQuF90JcfFaymympr//ggTgUbqeDHwjUPBLircdfA9/+YFJvN3CDSI830OgaAEkRgv
         dDL0HPq4WJI7VC4DKp+Ny9T5kCwVoADO8/n1SbVRY5d6K1hIgUydOXDTVsIWPxJYQ8AA
         ZHnDTgtkaJVavOKWB3wq3/LqMlttvf3wF1FrU4CNYr+2TWtW+/2Ffrye9YkFXsjDELMs
         UlTtaouTQL/6a4IHs2DQVhD8P+gqMAwMAjyqiGMGooCwCyn1Bzg7uJ/dMf6dEkcfDQaQ
         iytfxXI3am64fC7CE3F4GeSZPmHg9j/zEjPBBAqgAMQSnH4PIZZFY4R/QXIGewmGkfea
         3StA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340675; x=1797945475;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=amXtRpzbLkTObSq7mI99bYQ84wPB4rgiz8DGtx1pEJY=;
        b=mFnKI0jXTWj3dO3rbX/Va1A/a0+JKxASic3p3vEqujjpKuacH71GOlyy1yI7rXYe3l
         77Vd/taQMNmtiSJkBkBduu67LReZh9xC3tWz67FbX4WOtkSW1lHFUpuSq++BzpwOmmi1
         j2rPwCdQWmip2XPYN7ndmjH9neOJo3DC9wzah11Nxa6hcFqP8rAJpCmJHm4fycRcGCi2
         0HsQ1Qv0R9Gm8YBSpEl8qBbQV1dQIWHRiD4rTsV4MXWKy/ZZ9xpKWvVvnAhgs8oVVyxi
         1cWT0rrYftZvqbjMU6LTC0YsL/kWDl7/xHYGMMZMeEVEA9bHA52b/SbW6wUkaYmiJgie
         vyBQ==
X-Forwarded-Encrypted: i=1; AL+hErH1dtfFoT8f4ef7N4g1BjZeDqTp7WdNyiPZcNeoi691qds4gDS4egwMwmoESHXLAQmWfOKzE6pr2Nsu@vger.kernel.org
X-Gm-Message-State: AB4q+uFvGvTprDc3e2Ss0M887ZoAKElpSScd0Wl17j9XzfGUtktWKWXj
	A0OtV7Km29zJPs2iGOo+Ywnq+ZqMxp7SLT4P7qx7ZGf2rlOkVfj5ZAsYJUB45g4hkbCdbzq5eNY
	OwoY5EAhgB1TqhfrRW9yeimAFn4GMHBZgdE790zfnZu/un1WMiYqVLdE1lhPD5N2N
X-Gm-Gg: AZFdTZe4dqWpMA98IlGSExPeJP/O5o9mBVyFyXFeQ+FHvSwl3JwLrfxaABlgYD07ykn
	ll1fbgoWdlrYXanHn3487Ouaf4XpvNuJYTlAaEbqCFJpA7lH0+gvVw/Nc6Av0WeA0G/kgXqOsNc
	YD9mYzvYW3A3uFP9VAu6FLE1fjwQqARtlTiCDhrmDIRrIHXYEriTfa85S2VWvS2fQwrOQAK0QHy
	trDA8JaLOKeL5/On51GfIBZFZAELQOe3Ya2Ql8ix5Ok5w+Mmx9tZMrcwwB3wAcXVzm9VEKnwYQ8
	9r82DhXeOjQfAa9zJ64ngXNyBHGcTmrR6l00MGxh+8+hmouRGz8x6IMAh2Lqeoh2puBFxqGqIgq
	AWYGtgVurS1RdaOIacblyE8UDYRMvkfbBEEuqXk9vpCSguDtMGhNFYX7K4bLLIv9bBEf7yPaEqk
	Ows8mGIThw+BMmGhd9VOj7fg2C+i9X1wqscc7Q
X-Received: by 2002:a05:7023:e5b:10b0:1b5:4eec:14e5 with SMTP id a92af1059eb24-1b62518d2damr8032262c88.6.1797340674339;
        Tue, 15 Dec 2026 05:17:54 -0800 (PST)
X-Received: by 2002:a05:7023:e5b:10b0:1b5:4eec:14e5 with SMTP id a92af1059eb24-1b62518d2damr8032212c88.6.1797340673585;
        Tue, 15 Dec 2026 05:17:53 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm3821438c88.12.2026.12.15.05.17.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:17:52 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 05:17:49 -0800
Subject: [PATCH 2/2] arm64: dts: qcom: glymur: Add EUD node and route USB
 connector through it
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
Message-Id: <20261215-glymur-eud-support-v1-2-e451f2cf9d09@oss.qualcomm.com>
References: <20261215-glymur-eud-support-v1-0-e451f2cf9d09@oss.qualcomm.com>
In-Reply-To: <20261215-glymur-eud-support-v1-0-e451f2cf9d09@oss.qualcomm.com>
To: Souradeep Chowdhury <quic_schowdhu@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Elson Serrao <elson.serrao@oss.qualcomm.com>,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Cc: Sibi Sankar <sibi.sankar@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797340669; l=9436;
 i=gopikrishna.garmidi@oss.qualcomm.com; s=20260102;
 h=from:subject:message-id; bh=4hB7FsU89Heb/8jQoAz3MCGqHOEaz/u0Pjw9uuFm60s=;
 b=ZVIZByAVRYanj2lyFMicafetURwS3lTDBdU7VAi40eO6tbXCzHU93eWME8n7O7WpduL7EEW4/
 afwRzlO5pqtCwIttJdgqRdz5ZRcD5gJ3tZl2TP8L1FZHP/zJGOXrikU
X-Developer-Key: i=gopikrishna.garmidi@oss.qualcomm.com; a=ed25519;
 pk=TkSjNEhrfsj90i3wkABTZtAjLNr2cfYsujaTvyOIDsE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MiBTYWx0ZWRfXzWtEoi2t5Yv3
 ZPDAzM/xJdhDdDIpASjjWN7KrgoJkFYpUk9ZbRtoivULqQqLxG49qeI1yRrrIWnQYihK06jvdOf
 sD7u2Uu4NLJES9Dndlrr2wmqqHuoneWIx2pVeKF7IqgSbIV0Bc/SXPrpleUxkozo8DJGDMehWIc
 4LpISlTqhjVpomffqwLP2Tikr/W7l4EwaaZCSG1+T/JZueT2k4xY6uc0rIWA4OGp4bdjCvDZapr
 VwkqMgy+dt6J4OAT3stoxVoQw3QmYhddesXnNcC/XGZEdrRGTN5zkMTQDBBhJcjQHaHuh1sQ5OV
 9R0oRHpLgyiCkR5WURaS5vIwO/U5y0b2BfOZPqostXWIJY8eqdzpWpalqkcrDvXngv8iZz2NqHh
 pDLH2+s788UoYTEuuOwtDoRr2UejxdTezp4NrL3q6qYpnsRPoxMNiF3NehNjGey5UZHjM37nkiH
 fGiqBwIzD4VUUdtkqQw==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b213e03 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=KcRC3k6ckFmlPm6vDmAA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-ORIG-GUID: lOyk2lTZa5gnRPvfcXr0GvgWhyseQqLL
X-Proofpoint-GUID: lOyk2lTZa5gnRPvfcXr0GvgWhyseQqLL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MiBTYWx0ZWRfX8a0cWjnpYqgI
 edChOHD2dqG6RVf1rKiAH8PfQE88pvjcE6p9C5WfbRAJi564wJ93lfWVocWJpujn6EPyRhi/O/C
 RYuuvvWn81+oOcDsqPq9mMsNSnDewp4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150052

Glymur has an Embedded USB Debugger connected to the primary high-speed
UTMI path, allowing the SoC to be debugged over USB.

Add the EUD node with its register regions and PDC interrupt, and
describe its connection to the usb_0 DWC3 high-speed endpoint as a USB
role switch.

Route the Type-C connector of every board that uses usb_0 through the EUD
connector endpoint instead of the DWC3 high-speed endpoint, so that these
boards can be debugged over their USB-C port. DWC3 allows a single remote
endpoint, so all of them have to be switched together: the CRD and the
laptops based on Glymur and Mahua.

Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
 .../boot/dts/qcom/glymur-asus-ascent-qn10.dts      | 10 +++---
 .../dts/qcom/glymur-asus-zenbook-a14-ux3407na.dts  | 10 +++---
 .../dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts  | 10 +++---
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi           | 10 +++---
 .../boot/dts/qcom/glymur-hp-elitebook-x-g2q.dts    | 10 +++---
 .../dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dts   | 10 +++---
 .../boot/dts/qcom/glymur-lenovo-yoga-slim7x.dts    | 10 +++---
 arch/arm64/boot/dts/qcom/glymur.dtsi               | 36 ++++++++++++++++++++++
 .../qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts   | 10 +++---
 9 files changed, 76 insertions(+), 40 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/glymur-asus-ascent-qn10.dts b/arch/arm64/boot/dts/qcom/glymur-asus-ascent-qn10.dts
index d2989f65dfe8..300892988374 100644
--- a/arch/arm64/boot/dts/qcom/glymur-asus-ascent-qn10.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-asus-ascent-qn10.dts
@@ -98,7 +98,7 @@ port@0 {
 					reg = <0>;
 
 					pmic_glink_hs_in: endpoint {
-						remote-endpoint = <&usb_0_dwc3_hs>;
+						remote-endpoint = <&eud_con>;
 					};
 				};
 
@@ -227,6 +227,10 @@ m2_e_uart_ep: endpoint@0 {
 	};
 };
 
+&eud_con {
+	remote-endpoint = <&pmic_glink_hs_in>;
+};
+
 &gmu {
 	status = "okay";
 };
@@ -577,10 +581,6 @@ &usb_0 {
 	status = "okay";
 };
 
-&usb_0_dwc3_hs {
-	remote-endpoint = <&pmic_glink_hs_in>;
-};
-
 &usb_0_hsphy {
 	phys = <&smb2370_j_e2_eusb2_repeater>;
 
diff --git a/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dts b/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dts
index d8cc291c00b0..d278fe30265a 100644
--- a/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dts
@@ -147,7 +147,7 @@ port@0 {
 					reg = <0>;
 
 					pmic_glink_hs_in: endpoint {
-						remote-endpoint = <&usb_0_dwc3_hs>;
+						remote-endpoint = <&eud_con>;
 					};
 				};
 
@@ -339,6 +339,10 @@ m2_e_uart_ep: endpoint@0 {
 	};
 };
 
+&eud_con {
+	remote-endpoint = <&pmic_glink_hs_in>;
+};
+
 &rpmh_vregs_b_e0 {
 	vreg_l8b0: ldo8 {
 		regulator-name = "vreg_l8b0";
@@ -843,10 +847,6 @@ &usb_0 {
 	status = "okay";
 };
 
-&usb_0_dwc3_hs {
-	remote-endpoint = <&pmic_glink_hs_in>;
-};
-
 &usb_0_hsphy {
 	phys = <&smb2370_j_e2_eusb2_repeater>;
 
diff --git a/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts b/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
index 39d6706276b2..d84ffd8deaa1 100644
--- a/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
@@ -154,7 +154,7 @@ port@0 {
 					reg = <0>;
 
 					pmic_glink_hs_in: endpoint {
-						remote-endpoint = <&usb_0_dwc3_hs>;
+						remote-endpoint = <&eud_con>;
 					};
 				};
 
@@ -500,6 +500,10 @@ vreg_s8f0: smps8 {
 	};
 };
 
+&eud_con {
+	remote-endpoint = <&pmic_glink_hs_in>;
+};
+
 &gpu {
 	status = "okay";
 };
@@ -1090,10 +1094,6 @@ &usb_0 {
 	status = "okay";
 };
 
-&usb_0_dwc3_hs {
-	remote-endpoint = <&pmic_glink_hs_in>;
-};
-
 &usb_0_hsphy {
 	phys = <&smb2370_j_e2_eusb2_repeater>;
 
diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
index 5960980a67dc..9445b6cc053e 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
@@ -83,7 +83,7 @@ port@0 {
 					reg = <0>;
 
 					pmic_glink_hs_in: endpoint {
-						remote-endpoint = <&usb_0_dwc3_hs>;
+						remote-endpoint = <&eud_con>;
 					};
 				};
 
@@ -453,6 +453,10 @@ vreg_s7f1: smps7 {
 	};
 };
 
+&eud_con {
+	remote-endpoint = <&pmic_glink_hs_in>;
+};
+
 &i2c9 {
 	clock-frequency = <400000>;
 
@@ -1065,10 +1069,6 @@ &usb_0 {
 	status = "okay";
 };
 
-&usb_0_dwc3_hs {
-	remote-endpoint = <&pmic_glink_hs_in>;
-};
-
 &usb_0_hsphy {
 	phys = <&smb2370_j_e2_eusb2_repeater>;
 
diff --git a/arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q.dts b/arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q.dts
index 1fe26850f490..589deb9f2da5 100644
--- a/arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q.dts
@@ -76,7 +76,7 @@ port@0 {
 					reg = <0>;
 
 					pmic_glink_hs_in: endpoint {
-						remote-endpoint = <&usb_0_dwc3_hs>;
+						remote-endpoint = <&eud_con>;
 					};
 				};
 
@@ -285,6 +285,10 @@ vreg_pmu_pcie_1p8: ldo9 {
 	};
 };
 
+&eud_con {
+	remote-endpoint = <&pmic_glink_hs_in>;
+};
+
 &gmu {
 	status = "okay";
 };
@@ -670,10 +674,6 @@ &usb_0 {
 	status = "okay";
 };
 
-&usb_0_dwc3_hs {
-	remote-endpoint = <&pmic_glink_hs_in>;
-};
-
 &usb_0_hsphy {
 	phys = <&smb2370_j_e2_eusb2_repeater>;
 
diff --git a/arch/arm64/boot/dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dts b/arch/arm64/boot/dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dts
index cb74cc310c39..12fd56f4e932 100644
--- a/arch/arm64/boot/dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dts
@@ -79,7 +79,7 @@ port@0 {
 					reg = <0>;
 
 					pmic_glink_hs_in: endpoint {
-						remote-endpoint = <&usb_0_dwc3_hs>;
+						remote-endpoint = <&eud_con>;
 					};
 				};
 
@@ -315,6 +315,10 @@ vreg_pmu_pcie_1p8: ldo9 {
 	};
 };
 
+&eud_con {
+	remote-endpoint = <&pmic_glink_hs_in>;
+};
+
 &i2c0 {
 	clock-frequency = <400000>;
 
@@ -714,10 +718,6 @@ &usb_0 {
 	status = "okay";
 };
 
-&usb_0_dwc3_hs {
-	remote-endpoint = <&pmic_glink_hs_in>;
-};
-
 &usb_0_hsphy {
 	phys = <&smb2370_j_e2_eusb2_repeater>;
 
diff --git a/arch/arm64/boot/dts/qcom/glymur-lenovo-yoga-slim7x.dts b/arch/arm64/boot/dts/qcom/glymur-lenovo-yoga-slim7x.dts
index f2a318abb246..21b0ca180cac 100644
--- a/arch/arm64/boot/dts/qcom/glymur-lenovo-yoga-slim7x.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-lenovo-yoga-slim7x.dts
@@ -100,7 +100,7 @@ port@0 {
 					reg = <0>;
 
 					pmic_glink_hs_in: endpoint {
-						remote-endpoint = <&usb_0_dwc3_hs>;
+						remote-endpoint = <&eud_con>;
 					};
 				};
 
@@ -369,6 +369,10 @@ vreg_pmu_pcie_1p8: ldo9 {
 	};
 };
 
+&eud_con {
+	remote-endpoint = <&pmic_glink_hs_in>;
+};
+
 &rpmh_vregs_b_e0 {
 	vreg_l8b0: ldo8 {
 		regulator-name = "vreg_l8b0";
@@ -930,10 +934,6 @@ &usb_0 {
 	status = "okay";
 };
 
-&usb_0_dwc3_hs {
-	remote-endpoint = <&pmic_glink_hs_in>;
-};
-
 &usb_0_hsphy {
 	phys = <&smb2370_j_e2_eusb2_repeater>;
 
diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 2e347c7e8f43..23a4372e56fd 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -2550,6 +2550,41 @@ mdss_dp3_phy: phy@faac00 {
 			status = "disabled";
 		};
 
+		eud: eud@fd0000 {
+			compatible = "qcom,glymur-eud", "qcom,eud";
+			reg = <0x0 0x00fd0000 0x0 0x2000>,
+			      <0x0 0x00fd2000 0x0 0x1000>;
+			interrupts-extended = <&pdc 15 IRQ_TYPE_LEVEL_HIGH>;
+
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			eud0: eud-path@0 {
+				reg = <0>;
+				usb-role-switch;
+
+				ports {
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					port@0 {
+						reg = <0>;
+
+						eud_usb: endpoint {
+							remote-endpoint = <&usb_0_dwc3_hs>;
+						};
+					};
+
+					port@1 {
+						reg = <1>;
+
+						eud_con: endpoint {
+						};
+					};
+				};
+			};
+		};
+
 		usb_0_hsphy: phy@fd3000 {
 			compatible = "qcom,glymur-m31-eusb2-phy",
 				     "qcom,sm8750-m31-eusb2-phy";
@@ -5227,6 +5262,7 @@ port@0 {
 					reg = <0>;
 
 					usb_0_dwc3_hs: endpoint {
+						remote-endpoint = <&eud_usb>;
 					};
 				};
 
diff --git a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
index 574992103161..616eeceab793 100644
--- a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
+++ b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
@@ -114,7 +114,7 @@ port@0 {
 					reg = <0>;
 
 					pmic_glink_hs_in: endpoint {
-						remote-endpoint = <&usb_0_dwc3_hs>;
+						remote-endpoint = <&eud_con>;
 					};
 				};
 
@@ -413,6 +413,10 @@ m2_e_uart_ep: endpoint@0 {
 	};
 };
 
+&eud_con {
+	remote-endpoint = <&pmic_glink_hs_in>;
+};
+
 &rpmh_vregs_b_e0 {
 	vreg_bob1_e0: bob1 {
 		regulator-name = "vreg_bob1_e0";
@@ -1028,10 +1032,6 @@ &usb_0 {
 	status = "okay";
 };
 
-&usb_0_dwc3_hs {
-	remote-endpoint = <&pmic_glink_hs_in>;
-};
-
 &usb_0_hsphy {
 	phys = <&smb2370_j_e2_eusb2_repeater>;
 

-- 
2.34.1

