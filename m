Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603452;
	b=GwY9HFuZ26TBGLcJrj9Vl4Gru37g2AC05xu2IHO87wLw5CMD1P058Ol0se4f+vWDLwIc
	 J1tb6EnGJ+4yCQuQntKFPuDOfaGsZZhl8XY+eMEgBmgvLu6bMPFeumfOExZ4oPVrrI5uy
	 D5s51z0VhFGotuFFEqF6XNS0DHCe6XiOgdBSE0/XJ1JW5BLpSGrzCoK13Nbv/yprY7WId
	 4vWSPy/gfFooPIc98M09SJ8AQDg+V4Ke3qMHJN501fMEKv5ZNpacCPJQg2M9JX6M5hYd3
	 09/Vsmo4jJxJEJ9lt2QLk5gI2/hfSZSE8yJkyGhndbiI/44MtXZl8/0XqPZT2sqLzJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603452;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zJ20h22hvR0Tly+fWopVoxsfZlnFCr3drDSEI0jpipg=;
	b=01mLcXxM7Ca2KQnvwvQs93v/38RfGn8C/vBsoIbENU1dq1DuLEgkKUOnWQydMS7vibHN
	 o6BfhyY4J4eB7k/igIr/QYT76XFNyBJGWWvLdqegV+0/QczWMe6HChUhgYYJUikwolQAf
	 rCocXewU8F3ToWDLrYoPIFpR0OVoAF2jYtQplPcPwxo/5yEbkEkkPtd0wtMBCdGgXPFjb
	 OnDwvcKAxLq7d6Ruc5eZdBFB3VS4PNYleoGdyXg/37HnkxtQy5XEP3KUEz3kFb/eMCofh
	 Jz5LU6eVlklaqFOTLlMW8F9eDINidKM2w8jpXrHQgE5J1LYxCAR6uHgKw6s2aufCyRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W4Ngl9AO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gagbTQw7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41899606A6A0
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41899606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W4Ngl9AO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gagbTQw7
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBflet3460769
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:17:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=zJ20h22hvR0
	Tly+fWopVoxsfZlnFCr3drDSEI0jpipg=; b=W4Ngl9AOsi+eMbo5SXu49ty9Rqk
	xtDLr4Vgljzv+bmH2hpYEc/PzFAAc0Jsk9GLE6G02g2sAdA3hDj9wS0pS+fkV0m+
	ytCpFYzoZGv5pvEIFK/0lYu0WmYDCfL+1Wvwu1Fyou1ANRQMkfLVYQk7hxCEnio7
	maurLJe8SK+9mPdROyf95cp4O6TIDETkenfcE6SHjXr0m6L17rkvUq6x8rTU9o9d
	mmsBJDHboWcK0odDsl/NchhH/SoMAJWHvB/727r8H1yaygHNezdyKHvuS82Zm4vV
	9dkolLUSETq1gUZi/wsR/n/wmJHAAaVmk8a0JWUg1i3+JLNcFNqxNlr7eVw==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb9vyp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:17:31 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7dd80a5917aso121990137.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:17:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797603450; x=1798208250; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zJ20h22hvR0Tly+fWopVoxsfZlnFCr3drDSEI0jpipg=;
        b=gagbTQw7CisMnapJH1srjZiHVWlqaOBPEtyFxtM5+m2HTZBrw5XIlFjuo5jAaP1qmk
         zkpG+7Gk+pBCeGq+tce96Bt4TTG21tuuMkUAYbQxbHkhpADU9bxY3cra52to+n24kao2
         gzRgHflSfdfeIBRLI6WZgvluvMreS0J260Yx36sXmZ2/hWB1TmNVa9Kc7ZHVl8BQN2Kx
         UrMOrIGo7KENjzK2D3SmI7Emh7rpuOvUCCJZgHT0spqiZZVP4RvaJ4NC+rmrp/UA4LlJ
         Kn4DaqZFqvfjeu2x6l1HWLarCBkcZ/1sLZUiPZx29axOp0k7PHqn9zcD6NdPdJ1Ht6ou
         /ecg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603450; x=1798208250;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zJ20h22hvR0Tly+fWopVoxsfZlnFCr3drDSEI0jpipg=;
        b=BUhGxMJxxDy9xh/oesvG4vJ3lfusaW7KT4w05N+ZdjYV3NiMqO/qZS++Egc/Mb0pXb
         Zz4t4PUYhzjWxRgnq7Zb/6bPPYaoSbqLHCAKHEroKAWM3aPD9WTkztjiMNBpbyMdju7m
         UWZlFzTGTGMopCNiRjxuzYujOcDT0ufUotFx38T5DXRUTR4Ssg00e3ggz8guiT1OcWv5
         t6LytpflFrR3ANPJFthJXb7sPmBKkGkHY6dTYBKAo6/jtkn7tYWhD8cOLLMz3MgmU2gM
         sFPfb3VGV6XViz7DVpg3QDMzIs8k1gVMAJyq6kRIGJi/9XpBTH/fgGIHkfi1Jcs8e942
         rMxA==
X-Forwarded-Encrypted: i=1; AL+hErFLX3QQS5tJ0ccHS/CKyQKQrrGfO+1c7D+go9f+cwAyXmfsjbgKojxLv03mIbsxDNEo1/FtuIK6Ubmo@vger.kernel.org
X-Gm-Message-State: AB4q+uHfwMbjTKcWYZrQfXqpmWkRBVfCWJxTW2uCNBmreRIlDmN6iduX
	5+zSlC63e13uf+ItbvOKa+lzwjPZjcmI6z/hfCk/8JtKmQocD0PnxzzgOOfR9Qmt8o3TUuObvTA
	gWlXlsOspwFF4/B9LHvs8R2b8sodjLA4hmcgBSB+FQIGZnybPyBlWdp0CVnXFYkny
X-Gm-Gg: AZFdTZeuIqUlXsERjhLfz7xuT7W3kPJBT7Zm8zx6Z4Mi7T32kdiUxdHnunP8lTJEqTl
	qN31STGakkScozqggM1sxKSQghv3P10xAbONbYBgjz5DnVWJm1N4lLnx6cJCOk1s4Z62YGZ4roW
	nCMSGe08t5vxagD6eCjp3FXE8W2Xdym3HIUqgS6p0GYf8oAfT5lXSAp7byk9E3as2KFkfqluuqM
	uX56ZWyaBVXbtchyGO+fGGbazPgjUPLB2/i79YLu4ezw3tXuRPKNh8ZyohPljqwdlnwYAiSdeUN
	U9EZ+8x9bNJ/gzzmrt+6o+0mKYqlXNPHaRUtwHU7a9xoL/qVGPB2bjn/KEXxEt7YJvPRR6Z24ww
	oDAwOxIdypzYLy+Ng7JE+Z4Ej8g5QXfXpz8BNazsu65tVBuqHPQ3syipfxXbqsiRy/0LJljUEIv
	unNhHnZkut
X-Received: by 2002:a05:6102:5347:b0:7db:320c:8f1d with SMTP id ada2fe7eead31-7dd6c1c1bcfmr2477135137.20.1797603450492;
        Fri, 18 Dec 2026 06:17:30 -0800 (PST)
X-Received: by 2002:a05:6102:5347:b0:7db:320c:8f1d with SMTP id ada2fe7eead31-7dd6c1c1bcfmr2477097137.20.1797603450025;
        Fri, 18 Dec 2026 06:17:30 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm11700015f8f.55.2026.12.18.06.17.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:17:29 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org,
        linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: [PATCH v3 10/10] arm64: dts: qcom: sa8775p: add the Titan camera NoC node
Date: Fri, 18 Dec 2026 16:17:04 +0200
Message-Id: <20261218141704.3506896-11-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
References: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-GUID: NELDmp3s8y_UpAuJHfPcS8hau81iTKc7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX9gpyHxaf1ES6
 FVOi28a+mYQK1MJ/S5PjhOIvZyKNIvvl27VFig6zsNcn0Rec7bHCIeIUNNuLlVA3yGfkwZLibGi
 RCSXOGzhtZDUnV9bECGbTTcoCQ91ex8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX5mQXm26SiUoY
 1OHaxmasQTuqWKtAuUMRjYQPVGlPj8uBf5ogDiNHQlkTfQwDa+IoSIM+fRc87Izkxqd+Wv7nZ+I
 WwEEfs+prcB9mHzAq6OZB3ys+n6AcZ0emN5mb4Rn0Viv2K8+h3IhM//75yawwgLcDuhcSJP8oCg
 rKq4BVxiSGcCp/IdTZ+QCiwnrzYjosFYMZVn5q3M8S/gzfCxej0KXaKeDuV3fsrTanRd3IW4MDC
 KG7HTM++iAT6KksRRfxjOeEkt1mdLkba5sUsSahEZYb3aAqVJVPEoxMqeyL/0Ema2/abr/Ctql6
 gSx30BmxplHVl6j+iG2uLjau/tilcmacZ3L8VKjozxI2qDvBBOIqS3lFhG3jlVM/c4ATqRdrDGw
 6HJtE451THDRVTkNhg/mlPELYs6rvPpPl3UxpDQLXTAmxcbOdTMZk2zevnrAb9xutZMl1OUg+4A
 e7u1UVeXUy831cG2GXQ==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25407b cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=_uaRI-vO2fFeZr6nDEYA:9 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-ORIG-GUID: NELDmp3s8y_UpAuJHfPcS8hau81iTKc7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180056

Add the Titan camera NoC node. It registers the camera NoC
interconnect provider, so the camera clients can vote bandwidth on
their camera NoC ports and on the camera AHB node.

The node is disabled by default.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
index 0be39bb9de1e..83f0e9c84fa0 100644
--- a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
@@ -2001,6 +2001,45 @@ videocc: clock-controller@abf0000 {
 		#power-domain-cells = <1>;
 	};
 
+	cam_icc: interconnect@ac1a000 {
+		compatible = "qcom,sa8775p-camicc";
+		reg = <0x0 0x0ac1a000 0x0 0x9400>;
+
+		interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+		clocks = <&camcc CAM_CC_CPAS_AHB_CLK>,
+			 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+		clock-names = "ahb",
+			      "axi";
+
+		power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+				<&rpmhpd SA8775P_MMCX>,
+				<&rpmhpd SA8775P_MXC>;
+		power-domain-names = "top", "mmcx", "mxc";
+
+		operating-points-v2 = <&cam_icc_opp_table>;
+
+		interconnects = <&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
+				 &config_noc SLAVE_CAMERA_CFG QCOM_ICC_TAG_ALWAYS>,
+				<&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+				 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+		interconnect-names = "cfg", "hf";
+
+		#interconnect-cells = <2>;
+
+		status = "disabled";
+
+		cam_icc_opp_table: opp-table {
+			compatible = "operating-points-v2";
+
+			opp-400000000 {
+				opp-hz = /bits/ 64 <400000000>;
+				required-opps = <&rpmhpd_opp_svs_l1>,
+						<&rpmhpd_opp_svs_l1>;
+			};
+		};
+	};
+
 	camcc: clock-controller@ade0000 {
 		compatible = "qcom,sa8775p-camcc";
 		reg = <0x0 0x0ade0000 0x0 0x20000>;
-- 
2.34.1

