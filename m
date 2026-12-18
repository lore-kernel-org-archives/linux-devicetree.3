Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597362;
	b=wExrpiH6q+qL7xJRvY8kihmxj/FMZPmVKz+9+Fvb3IvqU6m2dqh+18KibSAw+qPA2dLA
	 y9J7iSYas6PBkwkmm+v6JC4iDkXPL3JbQj3dgRNvX6viJCUFgjH6qiQUsBfrQzMfYUH2q
	 PFGQNaWpJ/WS2C3qouXY8KEbeoYD8bHlcjlOKTLxB1vazmfk4zisOAMbR4/oaYoeS+5XT
	 ueeA9c0byYX3tNG1siNbITFS0hy5lSCHO/1CU3NNJ6fQ0E6zmlXO9mPBE19Tjr2tKEb9Z
	 qrZ0vNbmfLNwvCrKaeIXcDu+iIe0A3gQwLYwJAn9yBpbFqrqDLrI0sqZD0/kRTFod+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597362;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
	b=LitoZsX7dRsZBp5OWWgVXdwEqNxj0k3iQt+RGSbKE+QZp1Q3Yl71fXHQF0OJ+XEVCs2Z
	 CoyUc87/nCPga65FTNmynrcjQWRCTKSqjW4VmnNNHGrsqv9Ev+Fzw/ByKN4/9B5PrRz1+
	 bDyQfbDxytSz20yoYkZDuS+12e4DzarbZDpMbZ6PmyHJyuoo3ZWRI6PziC5dvP/oI77BK
	 dTkuMDHh9+/JeQIZiHbLUmrF6IDP5dD2NpxgTs2C4P3KJ26hUBUADSV+lKxqFOYBptm27
	 h+e8uEZL6QQWHhQpVhndkaHIwCALzPXnr3uSg26ZqDVhrqDsZqC+7wjZF4enLS1zDdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TWuEoF13;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fp+z5p0x;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E224606A336
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:36:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E224606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TWuEoF13;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fp+z5p0x
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICS4f11633528
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:36:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=; b=TWuEoF13/MoqouCu
	+wr+GUWsUVf4yBGkmjvlEJu3A2EsZUNURWgfzqOniv5mOncsaQPm0vdVK74MIAbG
	HeSsADDD0V+oTCcsigrn/3ELEPj60oAT5aSLm5TBFMes1YbV3jP8G/3OYVIyzvzp
	Aedf8xD/b9ndZAfBHSxeLkNyuA20jlBFq566X5jIGZ6q4OKgbG9/36lly9f4bz/4
	xjaZnPKf3K9kkrt7GnIOhqtM1w5ARrhjG+WSJXTah41+D0Cq0Co6BzvZLlaejJ8C
	87dm91Jc5MbuFrtR3fY8W5SkEdSQLvZYh7xhob0XN9aVkBzXCIIYsLxmLJCrthsk
	a402ow==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn4v3r1bs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:36:00 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so1693321a91.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 04:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597360; x=1798202160; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
        b=Fp+z5p0xd0UXipPLKWkkwhdvBRroMES39fMQz8Rx667YLGuqmbNG6HJHSyZmF+git4
         VIydIMH11SeYbP8LrIloZiNCh3c/EgAvm38CFwarTUD1jcPftM+D73a8gDZEcJk2delK
         C2zKr99BqnDZKK08YRgVBF3ChFFj5+9M4gI5OUaUQkQGk9LErrlSQaV05JHdl5drxtJf
         MyTldCB8QDJMg2JpVNWviQ0RXyYX61C4zxTNpAGZWnL90j9/J5v5MiFK4wtI+yI1tFoV
         e7ofliHojVTxd6TQwzPZc12W26g7iNl3O7Fjh7kiWoIC76CGBT5Y9oVQDIt/Kd0C/RI1
         b/Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597360; x=1798202160;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
        b=LiwF1f3WuEC9D6iYjnCy63zLMNypx/zcFCwhGzaoFupWWndyhWNlCc0gvBq1MQe8Vz
         aQSNB+LseDKZ8MNA9j1TmiSrN3vU00Vo5g12J0694fEsNwORBf6D96myuvI0mZKmNoeD
         6M16xjOpwkKLXh777IhHUc394/gtD6rFJdTuLFWbmvIzizHVCMlEsgPKHLDzl+WfXU90
         KEn4atPsPpU8SWCEeyvvUIjja39jXmzCSut8fcIZHkCGCVq6Yujm2F+uBJOjo8U1CbdP
         zO/PeRdxvY7yAIwQw2qvk6DocU8OCNY/zxsHXb5gQ0cWuH47S76pvUg7HRKuleJXSYxf
         bBgw==
X-Forwarded-Encrypted: i=1; AL+hErFu4NqRJq4ce9fuZylLpwqTXgPWg9WeVq+wE0cwSpLK6TxK7lcgdwkSooaIjZxH2J07poGLmOrhfPGU@vger.kernel.org
X-Gm-Message-State: AB4q+uFAT854nPgIDBtbzq55NxhJLsdal/nSfkwjDrrJHj9qeAD/+OUY
	J0Ej1QCQa71aEGepQ8d+AaPCALMvzmj0hOrqCco5I8lt656AX0sysjt7xxgsZvQhLKsel4oR9B+
	TbtdAwxcWfz6D55K6wteBZbiF9fb04NSTQLglmMzI+X6ocQ1PIAEa1g13uIDRHg1E
X-Gm-Gg: AZFdTZekVZ7cOpxu5ONjfjDtGjll1DEn57PLIdAhh94Z0jyIS1I5SmHKkoWXc5Oq0ir
	WnMjR7gRd6jjop8Spo1GEZwe9joddUIrlJmp1pA2ttlyZT2oMse8apS3IJfimNhJi5b3+LetErG
	QoC2draUpO8R85Jg7NtGBP1yZ7nraVjS950OYi+gMDAEzn66/N0TbJeveYNlexircHdVctKm5jt
	aJf0pCL4PS/APdLdyHGEWPwMaa77ijqKao+nyS2+tnfwjgqOxtmlZchEw4/qg2BNVduVzvLisGx
	ZcBRv2BI5bAOfANYMF3IMJC6t9JbhkKlX/xd1R10cVQIxiIoN3G+LgIQ4ofUILNOT1ZM/8qWrCG
	o5c2N3iv0frTCqMYopzy2fGyFzluVPViYSJQrOLu9s2tAvpRTN/ogNHRGTfakDF/nX70SP1qGSv
	sFSbRexJjWGlA=
X-Received: by 2002:a17:90b:2805:b0:3b3:b92a:aff9 with SMTP id 98e67ed59e1d1-3b9702df4femr4627878a91.56.1797597359874;
        Fri, 18 Dec 2026 04:35:59 -0800 (PST)
X-Received: by 2002:a17:90b:2805:b0:3b3:b92a:aff9 with SMTP id 98e67ed59e1d1-3b9702df4femr4627857a91.56.1797597359394;
        Fri, 18 Dec 2026 04:35:59 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78dfsm21599067a91.5.2026.12.18.04.35.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:35:58 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:05:36 +0530
Subject: [PATCH v6 01/10] dt-bindings: phy: qcom,edp-phy: Add DP PHY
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
Message-Id: <20261218-nord-drv-dt-v6-1-ee40272a9c80@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797597341; l=1366;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=htFubjaJPIibVGGK/b3gnFKqJhVT4tGAGnQz5T8JsPY=;
 b=FipNF8DV278DQC4VC3rg/RWiuRHoSFTNzMjMXwS/K2Y1I6Wil5o0tWlNGePSd3EZA7iXJ12WW
 1MhhBKrzrQ+C/DofO0d4MFqy+NJ1Mn+3jrds2Gd2ldhLGI5g4YrZUIX
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-ORIG-GUID: BCdzZ5lzza322mwpP0GW6lJesA680_xO
X-Proofpoint-GUID: BCdzZ5lzza322mwpP0GW6lJesA680_xO
X-Authority-Analysis: v=2.4 cv=dZYVTnXe c=1 sm=1 tr=0 ts=6b2528b0 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=kfPMoZk3nD7OVdbVor8A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfXxn8fj/q1EJVh
 cRw8kjx6nSDR7ab3HBnZnR5Jbb1mZ14IMh5V3rxV3Kt6WriTr7YT6NPYKVtWsmtBSAFhJquXQM4
 x+KlqRpvoZXNhB5ZWRYWyMevSbFIDjxnxXkKYkcMcqRmsHkruq9KJg6HnOIF5DEdNoXq/LbXRwn
 FoL5tD2QfjKOG95l5FyG4ppzaNcE2H/ehcElwwO64F+RP0yMYQST/L3++RZodLPXVxlUMVR2XpO
 ymsQN/jJAjeNM0pb1LdIypOqNm5po6lzhRrUjhIIq6fuvuRq2xyQnCGPyzmqypnBdVcDKpl0Hyr
 UugOkUyMeK2n+CqahFicFlzDmtdyAVepVOnyng93DzFjptiXlC54d7jag/13WkiPUj4EhYDX5DL
 c7vId6DDFr8WbQIkMts+1H0tCaK/oTnzOOtXO002VNTXxEDwTBdtNjHBf2c+KNzWIsaPM7ascks
 bb8DGfiMe0gHch8xBSw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX2IsmQxLksvc6
 4bkaNS2nkUe3H8W+96B+g2aeQm45/fMxWHFHK8j7dekYpsjL4U6xqaMzxHiJHIHFPIHZMzZf637
 NByip+ctJsLma/KVYKlIW/DsgZbVScs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180050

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

