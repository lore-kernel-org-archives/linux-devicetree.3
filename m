Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644151;
	b=3jSArshim7Z+iKZmce73y63s10BlLBW6S4zIaV5iZ0dKkLO3M8zH/dP/uOR0GVzKCSh4
	 ZesYNw1NUMNjJar7K5XApaq7SYwAqkNPV/hd8bCsdDN09+SfRGpIPtWOe2ZDJBPBGRJMM
	 JNcwIVyyMwccACsK6ideOEINPIrnuFULZCzHrF+oZc3ls3lByR3l3ehyJZkkjkPpYztjs
	 sfLxO6dwwpg8xu60c1qKyVCz4lN7lJuu1Jk5IFN5jcVNcZYqgeAfrmQ0btFqxkLh2BGIb
	 7aBg9NFyTUrbA5ydQBMBLKhki8Cm3MSF3DF053At6oiL4N8RQJgnzce/9R095O8vBuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644151;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=88uzHf6dWoX3j0807rYS5PX/FxTZriDzZUvEhoYVRQw=;
	b=vKgMxkrYbRAP6dK+C4IZMNFJX7CqFGj7gmJK59K2KixwL79xGRv3qMFGPj0gky+ekTYn
	 SCXhM6DpgQCwF7cPZ1zVdU5xvEPMsj1+iDZ3NssM+ztBAk0WbtvGBoGLFshGkQ7mIfQ6d
	 JE7bsXdtWjj62CcmurHYGTvcdEq6YhvmtNA2BpyLJzFf9HN76fWexbrQm060EJ8d4E7NU
	 GpqXtKF2Tl8xrumVl29AkJhQtBR9QMZEAVKxzHOz6a6ycqT++9WQ6OeEYCn07KBcp5yj1
	 Bxhd+uZQwrBedf6c9NLI8CxPFioeWCtB6tzKsjUjl/sZZjbmjzzD6XfTPO2uZc64Oqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VlqPCHgJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SVvBWRu6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A498606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A498606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VlqPCHgJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SVvBWRu6
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINQnrY3676512
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:35:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	88uzHf6dWoX3j0807rYS5PX/FxTZriDzZUvEhoYVRQw=; b=VlqPCHgJbmoxFzwo
	xNKM72gn5HhuxMjMZgIJd3QIn2ZNT0S9bgZ6gn8DIzj8iIx+/nNi3eDTaBdkRn27
	LdVJDJmeklJq8HVLfAktkJsBOBDuHRgFTSN86MjSBDDTrg3bfe0xhRWiZUWuQmNZ
	QhnDvOJiUwFHuf4rA3EC2xLmQIobKmlOh5DLtFrAwWSwN5nGSZ6uPX8rhXgm8QIQ
	2iAlWMhvVEReoQO2YK3R7KayUISX96KiX17BEH41MjPErvj3c4jmFoFf0ihQK1GP
	3Drw+gVInE4uDqFCoqPzQR6fHq7yIizx+iIoNN9V60SoFFyFbDxHweKOjxIb61Cr
	3hSXhA==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb3c8ys2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:35:50 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdebc913d7cso1918343a12.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 17:35:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644150; x=1798248950; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=88uzHf6dWoX3j0807rYS5PX/FxTZriDzZUvEhoYVRQw=;
        b=SVvBWRu65FgaOxzOStFwEYDE5tb4NjF4QrieVuJ2X1+uyyz9S8L6dmhP4U9R5V65ne
         jrjBY2d4G5323R9V3Ej/nxYfolPRXuLeYTT1yzLXPl/uUh3exv6gIpc8jcNB6fNgVwz1
         x2Pz2pYYIHcBMPZkeJi8VEIVOkAuc/Ma4P1D5N6pAFFKxY+VjFuEypuutlYG5W8YDFe+
         94m+z3PhOfozxNDGoShOuDJVCJpL3sM2D1w8LvIu3IvdMcblLX/LgM/fnNWci10DGEyI
         43gLMnxhWQwUlYvewhlNu+k+F4NUGQNrgX/E6KtHalToqkbidqXFhRQIdUtv7P2sg4H+
         DC/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644150; x=1798248950;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=88uzHf6dWoX3j0807rYS5PX/FxTZriDzZUvEhoYVRQw=;
        b=0C5lMKK8P41+sKBtu6hwe9fXiqx7q35Y/gh/UByOVfGGogXDEOupdsHthbg82JKQis
         Og4hZ3rMEz6C9AIxlHa7C5a8vGWci+uK1xYlSy3pdMWtJy1koXw1713kILAfNha+YUU6
         Q6kwO60Q8FHFsOtTOvWxp0sq1h9z8ieIaQluGB8OQnVCwy3sJ9MJJrRMz7U4YkRAdsXS
         hdfU8aK4akVH6x94ZU0YCa6PoA1e5Ok+X0ZWiPyyCmuB4JD0pd6FliW+Uc8PWxsF97Qn
         UZ1ybhw32wZ3AqIwqpnfnaaSH5oM/Hl1PQ947DxDUYrfL6FHBVDpddRQKJ/Ml3lkIEBX
         NRgA==
X-Forwarded-Encrypted: i=1; AL+hErEOfVdZVC3MUU/xf+j0SpoAJxaANEb0UfLAQyBcbJ1XZiqKeo3Yu9l3RFVpSb09QZDPOPFHbTFU8OC8@vger.kernel.org
X-Gm-Message-State: AB4q+uE5P27AM9CzyWEeS+AyqKZMMhVDdwLio0UWWV4B7C7Knici1Rh7
	rRDR3+7JJQN7xRx0sWTxOiUK1SMipI7Gk92TeYaf+654G54mJlBVSx35O/yWaO4Yzg4Rqz35+Wx
	dASRFatHcs9Xx9/p7iUbO0+tFt43+BU3vv2lL+qv0q26AWfDxUQ42v4bHWqIoqQV8
X-Gm-Gg: AZFdTZeCnq29QAfuRMJjreJTGtvSTFNMsOUbRATTI/+6XX63uv30UoI7ssblE8nA7to
	z/r4I06UheUZSM3uBI46aj3P75I0H5HySQegJp99XOSoEfVUAKqdkjdOb0gnHOvgcO8/+wRHMl6
	uqcV0WJ1nnQUVQGIiMAJXiTUmWepJCY1ggpW1DBuGfKcLAKd4/XDXeoYSU2MG/OznIQY5lcLoU7
	tqGXElpPFhAwdEWkoJiul7o+95PrzGDWy0nSrxCPQJXMNaYIliwUdF6MXeZOHt6BUhkJ0MBiZUl
	gRsC6SthiRNp3l6a/lVwjgR+1LkKo4tOSAG9hJrYMzyeUhyksGbJXYz13TsSl1TrPtKEDy0VLae
	IHCewwd0IjeJSk0JRZ3HTgn4FtaRZr7bopPOWNIoxrLqnnrfXBHbJ+MNqIjx6QMtvF5Bp7WRwBZ
	XGJQ0X1rNpQmmKhlrx3lU=
X-Received: by 2002:a05:6372:4591:b0:425:fb91:cc00 with SMTP id adf61e73a8af0-42cb6a9f6eamr327243637.17.1797644149934;
        Fri, 18 Dec 2026 17:35:49 -0800 (PST)
X-Received: by 2002:a05:6372:4591:b0:425:fb91:cc00 with SMTP id adf61e73a8af0-42cb6a9f6eamr327226637.17.1797644149443;
        Fri, 18 Dec 2026 17:35:49 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.35.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:35:49 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:45 +0530
Subject: [PATCH v2 09/13] dt-bindings: PCI: qcom-ep: Add Nord PCIe Endpoint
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
Message-Id: <20261219-nord_ep-v2-9-1e2287dffd23@oss.qualcomm.com>
References: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
In-Reply-To: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Kishon Vijay Abraham I <kishon@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Niklas Cassel <cassel@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jingoo Han <jingoohan1@gmail.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=2688;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=4/FRjVdFxPPmWyB6hDlAiOERHV0+EVw5S6f+7IvxUPo=;
 b=pkbm9g79rd/9KBS5J4IyH+d+yOcU30VWhmplq+aDIezDU+aojVmVshFE80JyX9jOgtmyiPe5U
 ui9vD5NV9dXCz+r1uARgLX6mXupgLubeRsRPKbl/x3YDtm8EQX12iZB
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-ORIG-GUID: zAZKyfPhnMwTLiITse1R__8Kn3BtAg_V
X-Authority-Analysis: v=2.4 cv=Sa9i5fRu c=1 sm=1 tr=0 ts=6b25df76 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=BnhYePjR7n-mAfQZQesA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-GUID: zAZKyfPhnMwTLiITse1R__8Kn3BtAg_V
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfX+SzM1GbSsL6b
 WjqnKVVbltFPHOrZbMMNZfrPxP9g/GzsCe7kgQfUj7BsA7+5RX3dzOJTlUCmAzMtyiFzP5kZyIu
 RFANPHn9TtpNW+VzHRXU0Xu+sV1NGqg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfX873HzCFPVDVe
 BoaH7icAOPl9ZDNxRGIuvUuKgsWMyO6p82hV9bV/IhKnyv/xicY9H3TIRIYPHlGBPGFj58fqHft
 14mQ7TI2mcNRH7oKYTpgdwjxAhlfcxOPv0GaShwv5IDBx+P1BuITyqv7CH3NKMy+KFwxxHyntYH
 bsSKhCrhTMJBkQ4mr8yyYROjyEKlBjCUwuFM8YNYwt7IsrIHwihFHn5IfGLrmwaSi1Sykyu+F6P
 1LSCicpBRLfLOdBHo1GCPmSi4YhJij6+LlzEWgppZ7xwBuUdlQVXxyfDuEqTA+6pQzOIOxnHD3g
 cbmefiEUbl64PFLwK2y0mMFBqx6QBOm/BHgL7uRzPaHM6sj/2uadnmQDTUSE5eYM2GiProqNWdk
 MPv2Y96Tz+iGI/PtMZmgPYsA/X394GY09hfBjDYo0K+Y3BcFOUMQgUckV9uKbFmbfTuewhbHXXR
 ParJBin5qU0Uv24suKg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 malwarescore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190006

Add the qcom,nord-pcie-ep compatible for the PCIe Endpoint controller on
the Qualcomm Nord platform.

Like the other DMA-capable controllers, it has three interrupts, requires
an IOMMU and uses the same five clocks as sa8775p. Nord additionally
exposes a dedicated MSI-X BAR as an eighth "msix" register region, so
permit it to carry seven or eight reg entries while leaving the other
controllers at seven.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
 .../devicetree/bindings/pci/qcom,pcie-ep.yaml      | 38 +++++++++++++++++++++-
 1 file changed, 37 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-ep.yaml b/Documentation/devicetree/bindings/pci/qcom,pcie-ep.yaml
index bed9a40b186b..9a6a7f6f7f62 100644
--- a/Documentation/devicetree/bindings/pci/qcom,pcie-ep.yaml
+++ b/Documentation/devicetree/bindings/pci/qcom,pcie-ep.yaml
@@ -13,6 +13,7 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - qcom,nord-pcie-ep
           - qcom,sa8775p-pcie-ep
           - qcom,sar2130p-pcie-ep
           - qcom,sdx55-pcie-ep
@@ -31,6 +32,7 @@ properties:
       - description: Memory region used to map remote RC address space
       - description: BAR memory region
       - description: DMA register space
+      - description: MSI-X BAR memory region
 
   reg-names:
     minItems: 6
@@ -42,6 +44,7 @@ properties:
       - const: addr_space
       - const: mmio
       - const: dma
+      - const: msix
 
   clocks:
     minItems: 5
@@ -185,7 +188,39 @@ allOf:
           minItems: 2
           maxItems: 2
         iommus: false
-    else:
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,nord-pcie-ep
+    then:
+      properties:
+        reg:
+          minItems: 7
+          maxItems: 8
+        reg-names:
+          minItems: 7
+          maxItems: 8
+        interrupts:
+          minItems: 3
+          maxItems: 3
+        interrupt-names:
+          minItems: 3
+          maxItems: 3
+      required:
+        - iommus
+
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              enum:
+                - qcom,nord-pcie-ep
+                - qcom,sdx55-pcie-ep
+    then:
       properties:
         reg:
           minItems: 7
@@ -263,6 +298,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,nord-pcie-ep
               - qcom,sa8775p-pcie-ep
     then:
       properties:

-- 
2.34.1

