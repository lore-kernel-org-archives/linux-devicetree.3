Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861843;
	b=m0Qof/y6f8XxIebZhgFrgK4+qX2xgiR2kwrCL7fdeKF4cRN5bYcZ9/+sWc6X0XhootGs
	 YBlo2aPh6e2FAtPL3yAWCP+REeLungFPRg5I0y54InjYcS4bQ9JVARANl89adgHH8sYzw
	 uX4NzP1VG8BGHf4huRqPNVREQSDCAjMGS1wuzLiN9r/1lEsBp3uIxdbiylirpcB8OAcAf
	 7FUu8gqVpp+OH79EzC2j/gVKLsESSBp7ae76t3H0jedswgldTM1mGn3Bqi+zZAh7H9dH/
	 7/ym0EdPw407CrYYMoC24uddZHnnYOKiM4PMoHpXsfEjeAeLAVgzWdqxqPH0dsPpLpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861843;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=p+X7+42xZWuKZHF1OrspD4jtzO3AnvUbRBPioqPNP6s=;
	b=aE2mmrF10HGdPQJDr7PBsNf/w4eOZUYPWUj+EedbsFB50MISAHMwFgBBDKC8OusyVQQU
	 AsljjOCrbisFUQ9jIblCzeSNK2qltw3CFAVj88dljLqOH2NzaVhNnjvJbuBU7nkhGxw44
	 qd/Hix90Qtn2TDKdiNPumeMcEHDou0d6S82cvdUcyIr7bUdGieBDzYeMhVuGdKmO8q3a+
	 uGDaBvSaPWJMHkwRartnW5EGgcBRyJ/XfQex6JbAgFfQp9F90TOU8AhTEDSzzYi/mbJff
	 vrnJUUhkqU2wr/L8umirR+fofaz/vV+S7mcZChDbkhjq2fEkemPC1ZV5jzQfjQkuFvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QdKwiw6R;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MVyiuxbz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00D7F606A686
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00D7F606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QdKwiw6R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MVyiuxbz
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV3ws3247534
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:04:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p+X7+42xZWuKZHF1OrspD4jtzO3AnvUbRBPioqPNP6s=; b=QdKwiw6RXr4A42Js
	xdaFzU94jj7qWzzvv1qr3Qhdmlr8eoJSO0BcDb/oKeSi5XFO4kQSE9IhMlzTttzZ
	vSqJrigiaUeC69s1xPsGbDNLUYQ2Y5Wx3VLPa9vGVq+xLds13Novz53/x2kDcNTm
	PHKYQN/jTpCWjvENNuz0g0l1MstcngTM2Aj9rQnCJu4+ZiqqHw8ZSCB9n4Bkf+KO
	MVamN0TXqYMCRNDA+rDCEpWSTeyZrm3e08oNDE8nphJB8ef7koPkHXTuLSbv2J/T
	37YHsMyNM6LHvabD+YEI0X6xpPTCne/hCV1i9WrHkp7cR7sl16b8x+EIi5beElMl
	d0wQ3Q==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy189fu4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:04:02 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a12a786133so2732600241.2
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:04:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797861841; x=1798466641; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p+X7+42xZWuKZHF1OrspD4jtzO3AnvUbRBPioqPNP6s=;
        b=MVyiuxbz0MV29OzCJM4FlOoy3+kXXCsp1Ah0MLpzz6I1To3JYQlZArqF847IE8Jl4Y
         eledaCt3TqZqqesH1OmkmaOu1OKWKdw7cXRsdWOMgXPgdOF1JUjOBy9qH4dm7+bg54Ba
         /sW6DnOWGzynvfrk3S5NIu0liQ/t+kgEPgKkAEY8X3zZrANlRdybT6O1ygQVOW3T6JrD
         4f40BolRdUIfm6xWdPrXXrOZ+Li1NaADB2Q3V4Gw27D+/aPVzmbECdApiSCA8jPBoDIM
         iqrxTPQ95Uq3CD6VNQQAVkj4qeMwu/IWdqft/3xnTEaIkhuCzo7gYjtOGa6F8PF1W6B4
         qHeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861841; x=1798466641;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p+X7+42xZWuKZHF1OrspD4jtzO3AnvUbRBPioqPNP6s=;
        b=wci//bvD91gSlPpnrfTlzzpF0d8pDEreBP8VMmFNQs+G4hZDeZ94e+xaCO7VpmVJw2
         t7prN20YEIyLnhNo8+hl96U6wHPbvTFUvX6zFlNeOImIKHUIx288R+9R23f6E0O/63vv
         kyav5yRzxJVilJVO5bcjhYvZWWxVxDdKqhun7hCjNC7TpRNpW1TdZHn37AJiq5X7FDOm
         f2DbhFE9Q0gspHD6OcWL9hE57c5qNA3qm5As/NPr7ByrnLKEIhw6z89OnfNvQoSXphq9
         82OLNUGoag2S3VHsjWbVzKRdOj2o5hInLwIz0H7ks5g06QBNKr8MZDTVjjH4ztchcQ51
         s67w==
X-Forwarded-Encrypted: i=1; AL+hErFTei9Ot2nxLjs06CSfJlveaN+cJ6D03SrlZSnfVFV1E+iAGKmrVQH0T8Y6JeDB8+qe+n4Ec1srKkrN@vger.kernel.org
X-Gm-Message-State: AB4q+uHl/hhbkszQ8gpZfQgN3m6SRl/b0xiOPU29QaH0ZojjA1KF7Xyw
	2WiARrJ87IM+s/V7GgatJ2dS52JzJMN2U0kcmpza7r6+/OKmS9jJg3JHwTipefPkPzyBLHw6xkC
	FAK65Q5pRa1jM6vLsrX7d+BxDg8ONbGFjNXro1jVnngv5lPOuE9hS+kt0/laxx/rv
X-Gm-Gg: AZFdTZcOEsNB7mCxPX8+fLNpet4OvaJCEl4JSRz8yJaCulx0EfDe8gr3EHNHqtv/dNi
	7EOAB0rgXg+4wkXdfK90oLwgSqIp+xUBpJl2YEURK7OBRkSZHtIv84lPphOR1HGGEUoNM4qyZ7o
	DM5mgeavTjlNjaPhsfg+WRQ2/T21VLNoZ64w3VCOQn5GURGykaXOh7IPhbYKKpKJ/xnmoYzgJtQ
	IxK9dap1XjVol1LmajL0//dhusWEvwsht+TNJpF7vHrSuotHBycVW+0u5i+cUAeajS86OpQ3S1N
	+irVjHs+GfGvPpbCcsnfibMG7182e2ryoUuD55KI2TWtPX+h40dHMe2quaz4xz7NNfS/P+zzN4l
	21C3Z47Rzft2N/n3/0MdreZtXtWhzyKwthDgWI29ZcWgj3uNuaVnATPrdvTc0QRxRb1tMUXDvv4
	nXos4Dqw==
X-Received: by 2002:a05:6102:41a1:b0:7dd:7711:6fd6 with SMTP id ada2fe7eead31-7dd9092f463mr2255727137.24.1797861840925;
        Mon, 21 Dec 2026 06:04:00 -0800 (PST)
X-Received: by 2002:a05:6102:41a1:b0:7dd:7711:6fd6 with SMTP id ada2fe7eead31-7dd9092f463mr2255671137.24.1797861840411;
        Mon, 21 Dec 2026 06:04:00 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:de8f:de25:7769:b324])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce43f618c5sm1966413a12.9.2026.12.21.06.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:03:59 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:03:27 +0100
Subject: [PATCH v3 2/9] dt-bindings: phy: qcom,eliza-hdmi-phy: Add Eliza
 HDMI PHY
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
Message-Id: <20261221-drm-msm-hdmi-eliza-v3-2-cc003c7f5175@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2261;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=oUHoFLrBPQ9YBrWu7Nl9tKBaI+Y10eohmJmpWhatEKk=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKTG+Md1BOElxWkJ7pw0Y0PRd5MF1FIoL7lbL3
 pG7FM3rw76JAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaykxvgAKCRDBN2bmhouD
 10s9D/0Y/XlH0z9xz+fMFDg6VTeuQ3gSfm7Zel5/WJAqGCZEd6tBBU28EaHbO+NYV8gKsUimbRl
 cCPBY7jgt+mZ9AyrVH21C4PHqIctXNBR+ZFtx5+7Z4Pk3+04/d42XrmOCoK9QYFIwINUJWiddmq
 wydHWun0d/QAGP0cq4LLl44Kv/1/ehCGu//73kn/waa5Oessx+dEsB27BfrBYGWMdoBguGZtfOg
 AZYsUXH+rO3X0p9uSnr9onfprfqIi1wSzyuGi288HrR6rC0Ga6HmrrrPLyti/WaX8uIaokNZlCK
 +7LJ68PBT794jRenVTjgInESBGV/mhZxTV3U9jpOT/1lA5sjnE3vRY2sy3+UyrmCsPehX25kfhp
 IMZUnBi8splRMmMs9zg2H9Xw8LyywNu6zRcdZdG1QYRyJ9WZZ4OA+7lMXICFXykZS3s15WW8x/2
 XrupyNCL2I/nbjs0ON2n5UFT4IYl2BNuE16gdNQf7xSgLMOx3z5FlA6YQwwsmdb2N6ERNx7YyWQ
 JhdhMo2INgcq6Sn6tBxdG8aA992qKqX9rdqzZ2jU+TKzHQSvOtmW+6o/j/kFhHTVLFW4vqcYHPx
 A2xv9CHJW2xmAO4p/NjozplhSzmP3Caztdujjy/feGNYenkkwYflWEG4+7HacwHyuD+9xarEElL
 /HqnvqblB12Yrag==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-GUID: lFz3YAfIRPywNhNjIo-oKy_-tv9J9M1T
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX0nRuP6Dnxg5L
 7p5FUz2LBsQpTb37uQiB8aA3XDx5g8OWO5VJQNBO0yVvv8zepM2A6tBjGaUHsGRZZpgZkjKM5AE
 TQq9yPL5RJVcZU/8YUSd+U86PI5xjWQ=
X-Authority-Analysis: v=2.4 cv=CK6/zhrD c=1 sm=1 tr=0 ts=6b2931d2 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=m4uPUOG36isBoBWOdqQA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: lFz3YAfIRPywNhNjIo-oKy_-tv9J9M1T
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX2Q+bmhDZgBc7
 iPzMIDOZVKXIU60wSMD4gunPFJJ3KtuEEb4CEZCiXz7LNNvUvfPUknNxzMP+hL6AML/0nXt2jDd
 uoWx8zodhiacs2EnS4RNWxQAEPtwuBmY/neHw5GyDL4H9AaTDnJCicbmpq+S1+KGo0Tx+vvrty9
 h5X08ya8w0RBN5GS88Bu74xy4LpAMB/ZRyI14K24nIGgO125JpnYChnTlEY5B7egQ39ZMRlCi0N
 QvK4wUJ38dje2jhoiFE75fyvR3tRdWYCJDGleyYNx4aHn8srw8cyZaAotl26mXJpk9vwFjrSsqf
 SRMvjpFE6nfcpjeIaFvNZPtrA09YcrX1zPHRQwIBGpajveWRoe1u5YmG7EXWahoKZSov5PZT52K
 ypeZJf/BHT3ogmN2Femmd0ab+HejtN+OthXDAuA2LsGMwyQD1x1pNDdS/Trae3UnDF7oDz9+Mg+
 loFvBDeqPypW8BKoKkw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210033

Qualcomm Eliza SoC comes with an Synopsys HDMI phy, unlike previous
variants with HDMI support, thus no compatibility is expressed.  There
is no documentation, except register list and register programming
sequence, and downstream sources do not point to any supplies.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../bindings/phy/qcom,eliza-hdmi-phy.yaml          | 70 ++++++++++++++++++++++
 1 file changed, 70 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,eliza-hdmi-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,eliza-hdmi-phy.yaml
new file mode 100644
index 000000000000..4153c5b13092
--- /dev/null
+++ b/Documentation/devicetree/bindings/phy/qcom,eliza-hdmi-phy.yaml
@@ -0,0 +1,70 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+
+$id: http://devicetree.org/schemas/phy/qcom,eliza-hdmi-phy.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Eliza SoC HDMI phy (Synopsys)
+
+maintainers:
+  - Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
+
+properties:
+  compatible:
+    enum:
+      - qcom,eliza-hdmi-phy
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 3
+
+  clock-names:
+    items:
+      - const: iface
+      - const: ref
+      - const: xo
+
+  '#clock-cells':
+    const: 0
+
+  '#phy-cells':
+    const: 0
+
+  power-domains:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - '#clock-cells'
+  - '#phy-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,eliza-dispcc.h>
+    #include <dt-bindings/clock/qcom,eliza-tcsr.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    phy@aea1000 {
+        compatible = "qcom,eliza-hdmi-phy";
+        reg = <0x0aea1000 0x1000>;
+
+        clocks = <&dispcc DISP_CC_MDSS_AHB_CLK>,
+                 <&tcsr TCSR_HDMI_CLKREF_EN>,
+                 <&bi_tcxo_div2>;
+        clock-names = "iface",
+                      "ref",
+                      "xo";
+
+        #clock-cells = <0>;
+        #phy-cells = <0>;
+
+        power-domains = <&rpmhpd RPMHPD_CX>;
+    };

-- 
2.53.0

