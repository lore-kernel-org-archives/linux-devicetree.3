Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796619649;
	b=U6zm6Sx3I3rBKR1VOf6AaKoU6wKsMdqOYmPlppzq//U86pOa2R9yRJRdLy066KZz2lIf
	 DxdKbN3SXCz1tna2yvKKXlZSnXPMuheiOvno3arzlHDd18FkCFjbwjktY+Fhp3vU8izN6
	 IP1nKTsKE+ypEJkfC6oeJlkiO8hL4iCUZdjav04be1vyvyaQz3CnqxTMoWIZMHNsMw0Ly
	 GhXPHqrEr+ZPkA+h5GZxToS6YS5qokN7jK5kCGmOGzZfwjoFfR7IMtxYXink6t++2weCC
	 9tkfMfuJVh54926y5Y7GXnCLaaMAmlkSz6BdYqmN5mgWXf4Yjksycuq4Syz/gGk/r9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619649;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QxjuBHW5cRqN17pZYarRFncS1vqVJ8iaOjyvyS2LMek=;
	b=0ZLho9U1KPIEY7nmB4ei+3kyGEtOpMkEmjZcCAnsfF7o46+sujlowkhcoqhGsX4rmYVi
	 I9Hb5cjnhsuB5xMX/ZoYG/qGsQYEMqoOYyfPx2o3JTmWLP6VAZ4IGQCM0moBfCqGv/f5V
	 jc8dddyZtaLPK0dQuSwaYJ21oT0coTOIVB9ryxoo7ZllE2hzyoTKzeQy/X0NALGyiHD+x
	 3J7CU5hOjrdP4viPO56SPEJqWPZPEi0+ByFitF0EeKmK5KfyV5kDifoAivyDl/rvv8QjB
	 DoAKuieeOyzOFmM/fclYKLhEOan4Xwra7izxNzWum5gWL96ERm8LdetYNTABf0fbEDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XH1ym6c0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZxPfcxTI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD81D606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 05:00:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD81D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XH1ym6c0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZxPfcxTI
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746IIA2916515
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 05:00:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QxjuBHW5cRqN17pZYarRFncS1vqVJ8iaOjyvyS2LMek=; b=XH1ym6c0e+CMgZLN
	6LyHxtARFBZit2my2uSpKlhKCTMf9ZiDin/MGfjC4bq5Kpf7DUn91Auktz8gU5us
	25Pb2otxHn3suY5fFOqZn4rKmTovHPJnw+2xa6I1DN8H4lI8lSyti5G7pjYj0f4h
	IoNhJmySN5zQ/XeRNrUFCmW9zOfIXKW6EmBO1qVUwBOrX8xCpFoaRk/BmeJ4xGye
	ZbKSKeVxg+guj0SZb9YYH+4igk2/O0Fzr1uNzk1w5c/Cw8YTlpmzpc0irccjGK78
	75mrtJ+MaIcHd0yRJ4tL/p35C2N5l9IkSeyqb641+Wp5bTZ5fimlKnlYDQAlfIhp
	4f1tKA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4wskc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 05:00:48 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce1405fb451so599817a12.3
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 21:00:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796619647; x=1797224447; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QxjuBHW5cRqN17pZYarRFncS1vqVJ8iaOjyvyS2LMek=;
        b=ZxPfcxTI0FqTMc7q4Bp2PfXodAP+URuBsADMSU2bsrS45ZNqtsQWlb0N0PI9CRtZm0
         lFAExGJq6ykLxxgbFKjhYxtVYoD+/vSVPrVbGKpYsmJbEFpDEkT0cWOqcLmAZYZRcyAn
         LuL0a/Cit0JMIxVm5pqs0AAmIPMe2Kvr/EawKPk3pRl7cbvvhBYH9O+nT2shodb7UcRC
         W6BdW+/OaM4q24hcsPBG1AHi/Ublt1JiVUGqYxjZf2JKQAyEEWabxJl92+FRZepzA7oF
         OtM6P0qKjBuxLT/7GHzav8mCLhywR0M3bmUKXZM1osRLU9SArxlYTqRAKC+RFkTBKQqe
         bg8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796619647; x=1797224447;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QxjuBHW5cRqN17pZYarRFncS1vqVJ8iaOjyvyS2LMek=;
        b=mehgM22x63fFoKo9wLt0zNNiHTmbagN3racaT+eBHLryEhZe15BmcZKtfDDVrr6hFl
         mCnKdN7Q6jjnSyy069WaxxWLNqLGTZAkKO4Hr1+LBvqDItPcB5iCgjOcHxezOoytdmgu
         Ypo4+lxWJczirFmssQb5HdC2DoB+cCWKL7enXxSECXz46CrlfvaOp00fwRn9L4VSClxs
         yW+UR4veZyXq7xnleiezT4bEcgYpwnkBcWPvnovtsL8hxRzgLBmL61OdjxJhKHB9wus6
         wC7/vANNmbFkTrCELAE7JkzYlqE7sgKewhq1Kn/aMKMx9/kcXHxg3zwDrZlzS6eHyVFR
         bFAg==
X-Forwarded-Encrypted: i=1; AL+hErGEEYT/eSNVoTbx8Pf+5zPgwe/SsM+fPluwcVAU4/2qwWdz87O0cUybP65q8Xr7d6nu+Xou0JH+IJcW@vger.kernel.org
X-Gm-Message-State: APuU4Z+nXMBQ2FlKnnGpXIY7EgeYiGqInoLQVO/ZctAS4wPhNWfml+tJ
	ep7/7APLB+GrqVe9mZAdZ95/kv+MmNE95GeCQYRRo5L8AW7m1m1ongvg/NrfTsfJbvAd6miy1+S
	C/CY89RTSmUL/Oy0dMaPenH+QsnrTowDHBmkdYoer/J6zty4wNyo7xunaBkBsycd9
X-Gm-Gg: AZFdTZdcsc3HvGDpNQoGv3E/BHwJQbRoIQIcQ7g6vULqLp7mIrdNe3nSaBFXdPYfYBH
	IvnS087LQkhvr8nNPPU7Ty1zlQLm0YnvbY18puSQZE1zJ+w6Yer/To7WedQ8z92xWjnY5JiLeja
	ya52Ee8P/DrflVfDsvBhS0P2bJNMxct1aPWbpGgTOrHUp9ZGUuQoFGWPT84sQuTx7aNuEisC1zZ
	GdSY+YoXG4KtWWFX+mBJCx4moYFTOZjh4aEWhSiiU8F6vONyGRMjGkbgvPJ0i1wt2ctMrJBJTNF
	Qb8QWzEiHzUSXcNRBBoRu7uzjAp2NiWgcGYgLqWrzAi1gBDottY+DOQPYLhpk1f4WQa8oVpEG47
	MI//uXIbCvHNTkcTTMCDcQa1nhroGc8LvJ6duPwz1hL9WWyo44Z7bzzYvWj5pr5NsIf2nYD5qVh
	ExWL4dQatQhrdDgHFOGfFRq67m8aae
X-Received: by 2002:a05:6372:4584:b0:3e2:200b:dc24 with SMTP id adf61e73a8af0-41562f12b9bmr9074883637.90.1796619647507;
        Sun, 06 Dec 2026 21:00:47 -0800 (PST)
X-Received: by 2002:a05:6372:4584:b0:3e2:200b:dc24 with SMTP id adf61e73a8af0-41562f12b9bmr9074862637.90.1796619647100;
        Sun, 06 Dec 2026 21:00:47 -0800 (PST)
Received: from localhost (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237e1730sm4472712a12.23.2026.12.06.21.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:00:35 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 06:00:24 +0100
Subject: [PATCH v2 7/8] arm64: dts: qcom: eliza: Add HDMI display with HDMI
 PHY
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
Message-Id: <20261207-drm-msm-hdmi-eliza-v2-7-844fad3d958d@oss.qualcomm.com>
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3332;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=IFZtLQLs5IB7h1w+V1APHiwq7KmE/OB3bEl3yPHbyF8=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrFj1uTlcqdLfXeU4jTTbYWZRJvn3JQ5YWqevs8
 IHw08F15hWJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxY9bgAKCRDBN2bmhouD
 1wtwD/9mI4adxHqPhwp2i1frRfekVGC7QJgcaLlMG2eJIaFovKjrTMU0x9FoAOiRTRQMPVFXDAH
 HoQT0wai/+AGRnfeVTmKsG8vPMJXqzOESBAhYTd7NF/xwwGxJpHc7CZnzGQRU+g9s4gxwPRf+Py
 bezNn1FJROmkljMGp1U7gIktQGLrrldLOkpkjEe7m/2f00JG3tSv1laZXQJhMKGoNZ8116dfl4L
 470nUSohXyJhKMUnmBzPjOWmSrxQ30f3AlnxV6fd94E+/B+PhYYO/wOn3XCzCBWMisvJgXtKciP
 Cr4ZFJJhS3HQwSbcvYQFmiJy6U6tm9LnNFB3qcXxRga9cN1FoLTUp1Ezvah3ANN7eM8K40RBeAP
 QCFbmvg4k7v/atTM11fFAdrDCh5LFMMcUuGN0BoUUz7RfHNYGJUFedSIJQeIHSVffLEdXpKpkE8
 p9zP0AQQ0dV0YGAMhZz3fxAWtHobOqDM/yy2xBA+ApmE5VEUy/ngsQOk1Qg4kSFOdxh+kZDQ4C5
 F+YQqydyN5syDbuE95xUxFvSUxonydokLfGlRyEz3WOGeQH/b6ARTd50A1dErSTb0wLNxCCJWac
 LP9vpQEAtlNrxJHHoR7w3WcZrL/3cHyNBpVZiWUgMi3vLXATV4c/jW0EPWpD9/9Xru6nhq5EYhc
 YOadqVYtZ+oU9rg==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-ORIG-GUID: xgJVw0rCU4ub_WVWhEW64ZKjfY7DpUCv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX1IzPm0aBl0rF
 sxFdndbkVBoQGVlKewmaNJmc/nHjTIovryegOvQY5XS7t2JBSSvRy+EvHjuU7udxxlxiNwE3qM6
 uT2551mgO+KjkYuSrXqU7rStTBWctPk=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b163d80 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=BhlsTWrtbvULCAht3EwA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-GUID: xgJVw0rCU4ub_WVWhEW64ZKjfY7DpUCv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfXwhlE9U9edUGg
 yX/rD/TIdp+/x9hxXZlkK2kKRC1XxaPAVsmi3BX/HttmSw2CJj/ZwQZM5uMfjbdvGqMLCmL0aa4
 2CU5EgBn35l8+zzW+Y3CbWhzDHgnpjyN8XHg+EZdQqMFEzKV+HGps2Y1G9G5e8lO+mQ8sATD62p
 pcaXo2ONLkzsylkEmdAmL5SHDtkGtpLVmol0mMPI7pe2sRDPBFs3W24mYWYqclEm8HMRH3PwTqd
 gaAPdeWfVkRMKalJctdEhWY/s7Ckd4XN2bU7bc0HaxjkKGWuBAS9BbNhaLRb2MFXrguknRv2LQY
 7WmQ4/7DnS4fFpYbD+ztSQuV2awZCrzTmw/qFPsWVIJMJLhz8fmXGSiUWtXCMOKvom2Ep5kdv6j
 XoghGHnP89FO8cZ0XjyKHiduaB1SUzepP/DI/a7hpaYfq7XpdMjsJ14cdqzddGNURWNjkTAig6W
 xnYiMQc0I7uBVG7qSPg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070011

Add device nodes for HDMI (similar to previous one in MSM8998) and HDMI
PHY (new Synopsys-based block).

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza.dtsi | 94 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 92 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
index 4a125ef386c0..289212c01c01 100644
--- a/arch/arm64/boot/dts/qcom/eliza.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
@@ -3051,7 +3051,14 @@ dpu_intf0_out: endpoint {
 							remote-endpoint = <&mdss_dp0_in>;
 						};
 					};
-					/* TODO: HDMI */
+
+					port@3 {
+						reg = <3>;
+
+						dpu_intf4_out: endpoint {
+							remote-endpoint = <&mdss_hdmi_in>;
+						};
+					};
 				};
 
 				mdp_opp_table: opp-table {
@@ -3286,6 +3293,89 @@ mdss_dsi1_phy: phy@ae97000 {
 				status = "disabled";
 			};
 
+			mdss_hdmi: hdmi@aea0000 {
+				compatible = "qcom,eliza-hdmi-tx";
+				reg = <0x0 0x0aea0000 0x0 0x1000>,
+				      <0x0 0x0aee0000 0x0 0x1000>;
+				reg-names = "core_physical",
+					    "hdcp_physical";
+
+				interrupts-extended = <&mdss 8>;
+
+				clocks = <&dispcc DISP_CC_MDSS_HDMI_AHBM_CLK>,
+					 <&dispcc DISP_CC_MDSS_HDMI_APP_CLK>,
+					 <&dispcc DISP_CC_MDSS_HDMI_PCLK_CLK>,
+					 <&dispcc DISP_CC_MDSS_HDMI_INTF_CLK>,
+					 <&mdss_hdmi_phy>,
+					 <&dispcc DISP_CC_MDSS_HDMI_PCLK_CLK_SRC>;
+				clock-names = "iface",
+					      "core",
+					      "extp",
+					      "phy_iface",
+					      "pll",
+					      "pixel_src";
+
+				operating-points-v2 = <&mdss_hdmi_opp_table>;
+
+				phys = <&mdss_hdmi_phy>;
+				power-domains = <&rpmhpd RPMHPD_CX>;
+				#sound-dai-cells = <1>;
+
+				status = "disabled";
+
+				ports {
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					port@0 {
+						reg = <0>;
+
+						mdss_hdmi_in: endpoint {
+							remote-endpoint = <&dpu_intf4_out>;
+						};
+					};
+
+					port@1 {
+						reg = <1>;
+
+						mdss_hdmi_out: endpoint {
+						};
+					};
+				};
+
+				mdss_hdmi_opp_table: opp-table {
+					compatible = "operating-points-v2";
+
+					opp-150000000 {
+						opp-hz = /bits/ 64 <150000000>;
+						required-opps = <&rpmhpd_opp_low_svs_d1>;
+					};
+
+					opp-300000000 {
+						opp-hz = /bits/ 64 <300000000>;
+						required-opps = <&rpmhpd_opp_svs>;
+					};
+				};
+			};
+
+			mdss_hdmi_phy: phy@aea1000 {
+				compatible = "qcom,eliza-hdmi-phy";
+				reg = <0x0 0x0aea1000 0x0 0x1000>;
+
+				#clock-cells = <0>;
+				clocks = <&dispcc DISP_CC_MDSS_AHB_CLK>,
+					 <&tcsr TCSR_HDMI_CLKREF_EN>,
+					 <&bi_tcxo_div2>;
+				clock-names = "iface",
+					      "ref",
+					      "xo";
+
+				#phy-cells = <0>;
+				power-domains = <&rpmhpd RPMHPD_CX>;
+
+				status = "disabled";
+			};
+
 			mdss_dp0: displayport-controller@af54000 {
 				compatible = "qcom,eliza-dp", "qcom,sm8650-dp";
 				reg = <0x0 0x0af54000 0x0 0x200>,
@@ -3486,7 +3576,7 @@ dispcc: clock-controller@af00000 {
 				 <0>,
 				 <0>, /* dp3 */
 				 <0>,
-				 <0>; /* HDMI phy */
+				 <&mdss_hdmi_phy>; /* HDMI phy */
 
 			power-domains = <&rpmhpd RPMHPD_MX>;
 			required-opps = <&rpmhpd_opp_low_svs>;

-- 
2.53.0

