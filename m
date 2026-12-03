Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294209;
	b=M9cn4A2yAvNpFMgsNtelJ3Bw9o/fV5o8auLNu9BaPdy7VA63qcp80Tm63xLsQ6fUgbxx
	 NeksuDsq48rb8wAVkISZFT7FDAevUo3fI5DNJzuH9k75ZXA9TOMVvu72mQ4CeMrq0FSRY
	 d8JQYuXDsCvCVsWmggFQpVKY8J6zrBg6X1qe48hhqEIrJZ2pRGNLIqSYyV2djoHmlngy0
	 HFTljZ/zrTh6dOEix0rNO/4noo/iRw/HTgxAo01LQToh3jsocpBielXLA1ljyjK98HrQI
	 Wyk5vWobWL9ac2JX9yX+U5kC4CmU1rxobyN+kFgl4028XkNdeIWNrkVedwU+bgV5UVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294209;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
	b=f+GQHAT0mNJppaqsR9nybGegunH1Ck9ef8obRVTB2i3pfsVr2wAHqycG7wmDW3q2892a
	 IUxoxGbMCIJ1CjMn/3Z8stxeUziTwWE+KckAY21k6vze3dz8kr4W6EuYcJSkLJpz30kve
	 HSS74T06ZtAw2Q3tN5U6OiwesNHgqZafMErw92QS7HwHok8gEjpiuJE83Pkhr4f4Jx1kl
	 PHra2apQLQ3dl4xECmGWQmodMc2hUjMrBSXxpZ6vlCBQbLjSQg+17wOOwgMiGwy751FiY
	 i6w1RK5HAO7uYFsExWwVwwcKxZAWu14al034JRA8lFc+bRI6k6qLGurGccbhE/mOoVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SaLkgfsp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OVikviJX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A179606A32D
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 10:36:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A179606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SaLkgfsp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OVikviJX
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGiQV3073763
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 10:36:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=; b=SaLkgfspDARs8Cyf
	oT5Pf1hbM5cFRwm6I6ReZqw4fo0S0k+sWf1c27aZ7Gbz8pRESn+6jLuRVwbxiPqf
	N/Y9V4r5oWbHvv8iEr1sZvKmQxItpn707y1WpIBE8RIF2EQFLj8ioAAOrOlF9djB
	k5ia1s1XZHIHTJ9dto+5TQw60gJDIvSn8jMItI/YyhbxUgUchiVmhq1bMbXQ1HH7
	geupBWOMwJYEnvxZMT4RK/j8aFrtn9IJw8KACfDQEr9Xe/IxcUV4UjME3AycC4jK
	QynthzpdgwZBJIbfqlW8QGKj7GH19SRExXIcjVgCYkHCUoNs/J/1g8Dp9bLD9wqX
	PYPHrg==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g40yrx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 10:36:48 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce0f6cf2a01so2169964a12.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 02:36:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796294208; x=1796899008; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
        b=OVikviJXTnZBXtWhiY8wnxAO3GaYD7Z+BOnBWIiWruX77ZjYm/FTAR6lKf9J+xPxHd
         xMuzz9OpUXxUuxMpSaVQ1RsLLRgMluIAP99Qn2Gkjs7TFul+O2DKr6Jr99hPy6Pyk1nW
         xT64KVE/b9giWJ9a2gGCELMswaj9nC8G+o52/sWbZy6UfHAEgNMTunCUOpKbvO6TBhOJ
         zINe1WfE+xwxdFXmFan65z3V0fYsMCWkjIOqAYaazyLEP18Zz5LzV8oseuAKOmA10Ft6
         4qHyKYaiC7916+uqacC0OAp5XUIq4MiO2waj2JMMqE3HPYQ/MRSr2PRqCegJFnamyRie
         vsgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294208; x=1796899008;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
        b=ZvW4WbAby3Wl4mjlrkOINZX98LU6aA/xM5sP38XXMaXHKMmWnqZMAQGGX98KP1PtF9
         46ZoWcHP0AzHOBPNjEpq6dT1mqI1itUvJ4A51pCG68Ce6qjspmGj/lRlnfxl8gZDGOwK
         A+dPS0INZB0dds+6aHCTWCFH8TZ9MNKuPUShB/wjDF8h4ed/51lNP5jpbzZY8B1gazvj
         P37ThonYT4FqSQTTIchI06nS5ij2uGdwsm/PGTB0nfxcFNkFv+mwMLnjOpZR5tOpZz2O
         qbc9AzpRSQCLt9+1FJA6flBbLzBlwtwYwDA+yIUwQsxBYWdlwJDTpL7ybUSsgD3IOono
         r4TQ==
X-Forwarded-Encrypted: i=1; AL+hErFzDNUotCqXuzkmqK4recwB/5/GQs9MwanrgHIDeBcfbqz6mvEj/2xv76ZyxnHvB4cr9loNwOJzb0w6@vger.kernel.org
X-Gm-Message-State: APuU4Z+ToPG/E6Et/5PfMDYycp4rt2E7eMEwdw0JXTqAn9Sp0MICXJ+c
	C/IpLliCHN84kUEqSI03GX70L2PBlzE6r/1ppESaMoQoXw8Hk4ePyXR6P3IEYQ/i/6zZg5Xla2u
	/dklbCc5VVRadhwnhY7U2yAC7CI+fKnoMgUgPUlDgvjqefSWZ7/zff4A0N+4Kw34j
X-Gm-Gg: AZFdTZe0UOe0MvCNi7WtTIIemVFwJN+WTTYVu2axpNs/+JfJPloTRTkLBi2XoA4lwiD
	+gc6BqkzOWSQe9dN+XPf221AhLRLiR17p9KJeAOIT5cVH3ZDXt2bdoTr6ptdUzBVZdi7W1I+cYc
	oI5rcMJUwqilbJL/HyPRa4Os5M5LFStfPiw7M5/7mHlNYtRfgY98jZhZyAOVxsrraUYTrkf9tdt
	Ot2NmROGw1t6lU8E4wNlON6nKQWaFPr4l4z0oHMjdRkGU2aZTeGc7qknxBDZzl9LjZbckz5SAfr
	pD9hPsGP+txTc1wQwNVp8hFDpY/NyzHwoKTY6MbmxTP6c910G4cC5NECf/c3ewqmuGkwPufzVKo
	88W4ExSyJUYuR9itGS0o/PhjI/enyFNNGPEOnnkkgfpSBJ35i+YPmiskSi+UsX0xonTRP7bIsxK
	G7
X-Received: by 2002:a05:6a20:a109:b0:3f9:7db7:7358 with SMTP id adf61e73a8af0-4014b65a870mr46356563637.38.1796294207611;
        Thu, 03 Dec 2026 02:36:47 -0800 (PST)
X-Received: by 2002:a05:6a20:a109:b0:3f9:7db7:7358 with SMTP id adf61e73a8af0-4014b65a870mr46356530637.38.1796294207135;
        Thu, 03 Dec 2026 02:36:47 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872951febsm23361403b3a.14.2026.12.03.02.36.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:36:46 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 16:06:11 +0530
Subject: [PATCH v4 01/10] dt-bindings: phy: qcom,edp-phy: Add DP PHY
 compatible for Nord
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
Message-Id: <20261203-nord-drv-dt-v4-1-a899d23af07a@oss.qualcomm.com>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
In-Reply-To: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796294189; l=1366;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=htFubjaJPIibVGGK/b3gnFKqJhVT4tGAGnQz5T8JsPY=;
 b=chBWV14x1wI58GsAiStYfuLAg5oq0xOFqbId69uS3mSXfW66MKiXMU7HJMkGdk7g2ahNyRVIb
 T0grncM5qfICeiB+N+5uNEPc5nMZQs/MGbbBimZVx8ltREEOGMV+rzD
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b114640 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=kfPMoZk3nD7OVdbVor8A:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX42Sxmb5e7pOX
 YY+8H8RH0McA3CSxgnxEfqrFUn4hcoqzV8RFb2+FYqXmIJGSvK3A43ChQhIpPeFfi+D2DoC7LgN
 huBXaa2ijVnH3d/Fp1nRsfz8aHD56wEw1HJN34oeu/QmNkosTB+wa/xNBdfMDY22zh+4mKIUVuy
 isT0W1HaTrHcKVRqXsMnx+b99lWGPhwG6Mo+ULjenq2lkRFEyOjI0vYAZuV+nMcBnm87i/Uf2pB
 mVKLgIIdf9HM1NQtR3NACTDdqqY7WBMZWeXmILXEfKCjDtPBCEGNO208ljTp3JjtSIG2+W70HwR
 enuLnDiJDiVtC8sVsG+zywqQ6qPupuUojdsqFpdsLnaN8gFsnYveDF/5cb34ed8mzbcIGwozgpp
 3SBMqjbAXNiOTOxHGSg5T2F8dXyNjcFSGmujrh6B5CJvArDP1939iMtFWvNE8mFxD6KUEbwWHGO
 1FZCq4HXFZ4O4c5WHPg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfXzqzr5mC30hW4
 g+jOaXAg5f4o2AoA1n9es4uqk7O1VdudUrQ2bRzGsjNLLr587En5VIM5Qou90A/3YA17cM/cS0f
 Cx2wmaKkIrnmBhZAuos5I4L/XnX9pFE=
X-Proofpoint-GUID: KPMD2rxPXITc60Gg-4S-4WNCqvPHXQs7
X-Proofpoint-ORIG-GUID: KPMD2rxPXITc60Gg-4S-4WNCqvPHXQs7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030042

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Nord relocates several PHY/QSERDES registers relative to existing
SoCs, so it cannot reuse an existing compatible. Add qcom,nord-dp-phy
to the compatible list. Nord also needs a dedicated ref clock besides
aux and cfg_ahb, so add it to the allOf condition that requires
three clocks (aux, cfg_ahb, ref).

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml
index 0bf8bf4f66ac..0ff07ddcb76f 100644
--- a/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml
@@ -19,6 +19,7 @@ properties:
     oneOf:
       - enum:
           - qcom,glymur-dp-phy
+          - qcom,nord-dp-phy
           - qcom,sa8775p-edp-phy
           - qcom,sc7280-edp-phy
           - qcom,sc8180x-edp-phy
@@ -74,6 +75,7 @@ allOf:
         compatible:
           enum:
             - qcom,glymur-dp-phy
+            - qcom,nord-dp-phy
             - qcom,sa8775p-edp-phy
             - qcom,x1e80100-dp-phy
     then:

-- 
2.34.1

