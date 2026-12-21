Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861843;
	b=UX70JHX/L9ftoRgGzFEBeGIW7fjPoQ8DcK6qk/xXmX1V7pNco63ZCcvVEDyDKIljpx8I
	 fLGmJB2Il7YSKxCME8QEvYuC+QtxFooa/BPmLL+K2uXwIYmvAtRGI7+EiuuZtStfMXwAM
	 E8QJ2SmI5cofStR6hJmYaMu1Q7zfCfXrRU2a9LhqDKWV8iSz+MDtULcnDINIh6vwbc+OQ
	 8Cgs+GIgu0G9NmwqJwJRo1180zZ3NGVVQZFjCGFcEN0v7tf1M/klx0rUN5bXX0hqUoQ/g
	 1IVz7bNUtyJTFw1GWvw5wKuyjofiZTiN4B1oOx2r9t3UL6QMCLDcLd+/2/DfR/mgjJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861843;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mJY6ink+p1pSxqTSRAx1Qi2wJUFYniouoe3tU3BVz2c=;
	b=kANBNaVhrxnSxFrciy77xOD2a5JW/mCC4aFEK7ArkfPL3Bspq3aHS+bclGcQGX8eS8YK
	 15Gj+Il71LuUPIjT5/yqUznAuaK3sJsgUwd08eMoq6fEOCc027Kj9qEPozQBzmCUyD9PN
	 uw06ecGITre2bb/LsgpoDzChwk8iRW9ZaoRjR6/gmkcprhf00HA/qKOX+aYrmpmhdeGra
	 hPblXToIpEpMZYvjNv/+fqljugSrrWJBLR7daLMg5FLWtGH3LRhNC9hrOm5QmGq36Rgmc
	 XfSm4OyrmfTELWtwnvsFBrcMRxCw5tO0Rhwp4c51lmoPSTtG/j+7p6JYp6E6A8nKgvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gWoJf+Vk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RtaqIOtM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D778606A692
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D778606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gWoJf+Vk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RtaqIOtM
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVAK12349940
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:04:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mJY6ink+p1pSxqTSRAx1Qi2wJUFYniouoe3tU3BVz2c=; b=gWoJf+VkLJe7140M
	8KSJf0Tw6CKd4+/ajsln+5qqEm8Wqn3OITjnpEmjd+1YevQZwCOT416Do0R2f9Vs
	zs61WJmeTCG0Zkat7xte2w6d7r6ooimg5DMhlaANSAzQajbiVWr//wsUfJGFHKcT
	cRQXK0FRwEyNyMWRNc+juqbjsfA6kHWXUX9Kz3UBpVIijIFY4fv5FtsjKfKvi6cC
	Ln2EQV9o1s17koNiO0wM/LRSyk31QTR1rRMNQVNclfs/ZmVqBA0TSku+/a3V0ZRh
	gIpeZQv2fcEGxmxewUY88zCLkXd/sBDK3u0Ti8yzSPM5ywExS98lUkToIQojhtt+
	tvKXdg==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j9f2c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:04:01 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7dd82e1a896so223688137.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:04:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797861840; x=1798466640; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mJY6ink+p1pSxqTSRAx1Qi2wJUFYniouoe3tU3BVz2c=;
        b=RtaqIOtMkmyZM2BNxbYWPYQxWIkpzWXOJj6rW3RpMN5at7PgY0b5bzw3/dOVmacEMw
         +DvXE+BJukEZ0sBngqv1oiH9bxCLYpjTEhodLxl4ESGiyPPIopwXj4x9H1oyB05z0eEB
         eih7UpYpD7YMSTdD2KOAFWs41ayXCM7PBnc6+23fJuZI2spfU2cLNVSyTO9lOjZA9Gfp
         l6Bm2eTfYX/sTaZJc52KjT0nsPamStFZ2WAbtua5BcVnb6GsZ40E0yM4FbxyZSScuym3
         Ns7ZL+h7/r4wJ+o0bDHNyhogEu7E0VpS28A4EcdDb2c8qq2s/SvmQr37j5HabIFGN3V9
         FejQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861840; x=1798466640;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mJY6ink+p1pSxqTSRAx1Qi2wJUFYniouoe3tU3BVz2c=;
        b=IPaHH4/OdBInQIRncZMJURcKIkjriPjFhjIvJMbA6Wmykmhqebz63ReUAhVA6sbokN
         sBJlZQQLl40OP7I4MeNnD+ZaKZEFb+9pY+wu/xkShiSLTnCToLyuqYWntLEwmL2Nej4d
         VDZ5bZK2Januhzyl879FcYmR41EJCHcEJc0RFoHBxeCz7VZjrkuSNsYo/TDx567MFmLQ
         IAB7caEgVHIH0WpaMBxVGm2nwuB4MnCpq8gcQKTigaj1MxH+BnzatErW9uFRWqV96dmO
         jSRvcZfBJNQvcm8k0fXCYAQkO/EvdZPTj/EJbUtUHFXlfQtv1yX5y6Zt+O+uaK89FI2y
         GRbw==
X-Forwarded-Encrypted: i=1; AL+hErFEsn756xJQeUjoLKKg92Cfnx47f+NB18ta8fmo1HUeVJCf0f+TccEWNLLk/P1EPX3QKydToDYhe3jM@vger.kernel.org
X-Gm-Message-State: AB4q+uEN2wEqPtxMWEXMB3m8xR7101U+iikfT7RKdGXn6yqfkziIxscH
	2Kz+uqxmOIvD1MCFOqpp4V2A7C5PelGrWnI1gOVlZSJc6yBuuHCWn4JbF4qr+MkI9CCLETBi+g/
	envQD8qdbLsmrSaz+EQeq4qPHAfghOVGlSBG1n/f48mojE7z01/0ctORUYLwNj/S+
X-Gm-Gg: AZFdTZdkOyd6OY7HsTX4zuQZbn+gKIMLe/6pU6dHsqRnWhZMNQDgOZw5mIfwQvRgBar
	K+rEUZAa5BFZWoSSQbhVtiGNTWZc2mgmdf+6uOcjoBIIjyZ3cqH1ySRF2VfNNukGML3njdYXeVf
	/bR9eNiyBAK71ENTNGXvOgjeL2FIM5+NMy1yDAus6cx3wimVFgLsCDnqRVDntZ0RhvsGCIq58Q/
	M/9Gjsx4N6caKT5tCeZiVVlIhU7hKHUD77u4F3EuTxmD1ZcgXUidM0g6zc1Y8zqdXYjFWRF9zks
	ytLq0c6th5uVFmbqmYeisVP50WXfYo+5Mxfo4IQsuSl7mTNSctQ2EqCHtuRNlBuHaj0bKam/ZQu
	4OKAhEBLsdoxwPbl8Iv3n04dXDz/mYjr0AwVEyCAuExKQ+/5ZygaK62c5RJKQIlkpZibERJZWi/
	lKxc5F+A==
X-Received: by 2002:a05:6102:918:b0:7db:21f1:67bf with SMTP id ada2fe7eead31-7dd90891b50mr1806044137.17.1797861840140;
        Mon, 21 Dec 2026 06:04:00 -0800 (PST)
X-Received: by 2002:a05:6102:918:b0:7db:21f1:67bf with SMTP id ada2fe7eead31-7dd90891b50mr1805989137.17.1797861839691;
        Mon, 21 Dec 2026 06:03:59 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:de8f:de25:7769:b324])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d077ef6f15sm939444a12.26.2026.12.21.06.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:03:51 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:03:34 +0100
Subject: [PATCH v3 9/9] arm64: dts: qcom: eliza-evk: Add native HDMI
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
Message-Id: <20261221-drm-msm-hdmi-eliza-v3-9-cc003c7f5175@oss.qualcomm.com>
References: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
In-Reply-To: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3266;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=toSudAqPceXP/FrLYK9rMDL/o7I8z9+YmJ8HrDCGs0I=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKTHFNjUyh4ZizAj5UnbijbEZbEmXWM3XB7bDV
 u3zyAO+2BiJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaykxxQAKCRDBN2bmhouD
 17WzD/9jCNbAsjuajuA8LAZ/y49Z1ffMmW/Fr0DU9X/z6N2AE04RwEcvbSWBs6KI41xpaf0KtBS
 Qq+oLHo9rcIrkx09Jr1hVrRcWZGUa2BJS+9tVhZRbr80fL+mHncQzIIBm1ydCC8zDL4TMaq79R3
 zoSqlcpvDhRshQWql+SZsvCQ7Bpy+Yzli1VGbaSXqtPojC9rKynALXZ05wzCxBL7W7E3QX6KVfS
 vbiXd81s2RS0exRAG4x+NeOF2gb3YiGZezqrbPkMpgBcA0XMut2Y66vDDZF5++WsOLA1JMNMcK/
 W6Lm+7guHTsg4kgNncdEh5YwfOqkf5FuJ/gGIwfSoD8xyup4cUMyq91Eh+YuZo7q+opBHgv366L
 eYunSP3WR28sFnX3d9qFmmw6O/19GGNIiK0xZkO9fLSXKaBqCjHxpoaOT6fMVrTYVCTbKqPQtGu
 tF46taWOgjf/T1UZelSZ/dyKQsqwgrhYmeCy295/qE1+/uBF9uMARAtWrN9UXs645CHxyXbZbwT
 /hj0chElydCcakgFY8Zi75N6dK2IvvZCPXgiQ/AEMe6J9VjvVVz1bag1BggQffZL1H93wjqjDHj
 53wuupuYiAroZiuIMrx2xTX47l61IDBW1PYgIfP67S85kDRdPQ0AvQswOCvoiUF0tF5Sr+HFcnA
 RlydXyONIpXuuyQ==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX7ZIJMPS2gPEA
 pJIAgHWl9gXTNeTCMKnttYNWeYIXY/IrDEth3/phujzNZEABjYQwDdRiSQ/74wOw584l2TXBmc6
 tHs2F0ZVvPZO+aydSZaHeqMOmk3CyE8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX8XaylMVYkpmo
 a0nPOHij8myMRRCgg7YK990ieraLS6mXa9tf9ugIh3YMGbpuIgUJkzJoOUQQtNcdcESPQrtwU3s
 /zwx2ru5q6KvW0JqLNyh6bXNPTQ1CYVMfCEmsgSwFJQ2zDhLMIe6FjlnzDnvEx/pkV4YCzBXBwg
 6OaeGOaqQ3pnL1Koc6vJ6S5mFQNbZkbv0wxMpVYVFAXxR8OQrUI2bgRPUHQ0FFEUL3DGL+DqDB1
 LgLOMwVYixv3IptC8GbG16EIWFpPmzIc1h8iYGR/q3xB7pptENH5TG/YlwLZflzs34bbP5BZKaP
 6NQ6reUklrlZzK1vO6+wJoN/NGtbECpj7y/xet+R1+J8SBYuPK7pTTjej9lEBobj8NZXNOnO1bZ
 vkv4I/rrMQ5pbwMdHkML2emVd3kUW8T7zP/JiqOlrCCeZO6q/eON26F7E7ckccW9xsFscGtwAMG
 q+zwgMAZsjJauL5/Q5Q==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b2931d1 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=zC-t_P1c5xh5SWU2YfsA:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: c-s98jf6MrI7m-nFKwhazoyABvw3m0pt
X-Proofpoint-GUID: c-s98jf6MrI7m-nFKwhazoyABvw3m0pt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210033

Eliza EVK comes with two HDMI outputs: native eARC and via Lontium
DSI2HDMI converter.  Add the first one, with the 5V power supply.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza-evk.dtsi | 103 ++++++++++++++++++++++++++++++++
 1 file changed, 103 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/eliza-evk.dtsi b/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
index 02e58a4bc91d..5807402147be 100644
--- a/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
@@ -27,6 +27,29 @@ key-volume-up {
 		};
 	};
 
+	hdmi_5p0_reg: regulator-hdmi-5v0 {
+		compatible = "regulator-fixed";
+		regulator-name = "hdmi_5p0";
+
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		gpio = <&tlmm 184 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		pinctrl-0 = <&hdmi_5p0_state>;
+		pinctrl-names = "default";
+	};
+
+	hdmi-0-connector {
+		compatible = "hdmi-connector";
+		type = "a";
+
+		port {
+			hdmi_0_connector_in: endpoint {
+				remote-endpoint = <&mdss_hdmi_out>;
+			};
+		};
+	};
+
 	pmic-glink {
 		compatible = "qcom,eliza-pmic-glink",
 			     "qcom,sm8550-pmic-glink",
@@ -249,6 +272,34 @@ &pon_resin {
 	status = "okay";
 };
 
+&mdss {
+	status = "okay";
+};
+
+&mdss_hdmi {
+	pinctrl-0 = <&hdmi_ddc_default>,
+		    <&hdmi_cec_active>,
+		    <&hdmi_hpd_active>;
+	pinctrl-1 = <&hdmi_ddc_default>,
+		    <&hdmi_cec_sleep>,
+		    <&hdmi_hpd_sleep>;
+	pinctrl-names = "default", "sleep";
+
+	core-vcc-supply = <&vreg_l2b>;
+	core-vdda-supply = <&vreg_l4b>;
+	vddio-supply = <&hdmi_5p0_reg>;
+
+	status = "okay";
+};
+
+&mdss_hdmi_out {
+	remote-endpoint = <&hdmi_0_connector_in>;
+};
+
+&mdss_hdmi_phy {
+	status = "okay";
+};
+
 &pm7550ba_eusb2_repeater {
 	vdd18-supply = <&vreg_l7b>;
 	vdd3-supply = <&vreg_l17b>;
@@ -323,6 +374,50 @@ right_spkr: speaker@0,1 {
 };
 
 &tlmm {
+	hdmi_ddc_default: hdmi-ddc-state {
+		hdmi-ddc-scl-pins {
+			pins = "gpio6";
+			function = "hdmi_ddc_scl";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+
+		hdmi-ddc-sda-pins {
+			pins = "gpio7";
+			function = "hdmi_ddc_sda";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+	};
+
+	hdmi_cec_active: hdmi-cec-active-state {
+		pins = "gpio46";
+		function = "hdmi_tx_cec";
+		drive-strength = <16>;
+		bias-pull-up;
+	};
+
+	hdmi_cec_sleep: hdmi-cec-sleep-state {
+		pins = "gpio46";
+		function = "hdmi_tx_cec";
+		drive-strength = <2>;
+		bias-pull-up;
+	};
+
+	hdmi_hpd_active: hdmi-hpd-active-state {
+		pins = "gpio47";
+		function = "hdmi_hot_plug";
+		drive-strength = <16>;
+		bias-pull-down;
+	};
+
+	hdmi_hpd_sleep: hdmi-hpd-sleep-state {
+		pins = "gpio47";
+		function = "hdmi_hot_plug";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+
 	sd_cd: sd-cd-state {
 		pins = "gpio58";
 		function = "gpio";
@@ -342,6 +437,14 @@ spkr_2_sd_n_active: spkr-2-sd-n-active-state {
 		drive-strength = <16>;
 		bias-disable;
 	};
+
+	hdmi_5p0_state: hdmi-5p0-state {
+		pins = "gpio184";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+		output-low;
+	};
 };
 
 &pcie1 {

-- 
2.53.0

