Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985051;
	b=T6N0meHc+8jXWe/rrP+ofvor1HcVZ1V9m/qOx4ngtT4CyHfdBC2DVuJftc+YoEQFReFq
	 z5NhdVZ4WhoqTF434d/5kH/KdPem7oAOgDqjLn7hSuf9BQBVffaXsmbVj1D1asrGL2jrb
	 IKlYx3TacxWrHlfw4XkogiINocooHMacV2nRM+0Y4/KPY5wG06L5SdZ7sWJ1ReaoloU8O
	 k6mg6SixUK2bzyUdBViBgHDqVvfyzRL171SUL7Cujxm7PVPn04kAJOOuiiM8aWNpqQHUy
	 4YIvt+EkzZh+LDEsc8Y43nRNuWydOf7dCQBn3zdotQ9vWu0AuwBVv939v9FjQtc7BsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985051;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=so3uczXm4RJGfQdD6uPSM3CkII/rSMcTEl9A+IlBMpc=;
	b=aVyGlt2R30I3MEKzrVoneZZetmkzTZQzWNUTOz++m2lN7n6P0hu783J/a8ZuWxtFfctF
	 I7lS+BH5UvOT8tM6RgkvYERLP/eC4ruu+IZUyaoT+SHkpdsZ1eZh9FnDmURrgASYByZG+
	 o/Il1lN4PXU9ipr/TwiYH3o4dSRb/ase+X1/caHCcLFGY1hlmmJhkqQTxzrrgAEmlZAwZ
	 AYWX9m1oVbN6R/g22OCp+v3Yc0o01cl/WMmw7D1xzGIhaV65SM+0grGxxudDmW7mnfVfY
	 CJJBGsCRkeP2tATV/vdOaWgzL4Fr8uENmQP2DgZfTNVJ47YI17FP/2cqw75liQsmMNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FKpGXPbT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FJNyZlcJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A6B6606A338
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:17:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A6B6606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FKpGXPbT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FJNyZlcJ
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKaA143718247
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:17:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	so3uczXm4RJGfQdD6uPSM3CkII/rSMcTEl9A+IlBMpc=; b=FKpGXPbTp/YUhecZ
	ieOiY5ZTrpzIr8EzvYRimHWzPlNCBi+qSWOjegpWvElyG2hElFRFFn9IL8XfOp+O
	IJ6PiDoDWouiGv3Msy06+dBZbDSuAXlhJRo9/qzNU9lrQrkYnzRft2Cc6O417pp/
	1tjmG8WwfX0uzeO0ioTFe7nQMX7sQIqAsc3huNcKPlmD3OdCE2DAyjwJ2AwlF/iq
	74cbey1K7AzJOW6O4z/qm3e1rIaoEWUJIeTTGW2nw8pPZTXO8XyEu08sRRp2CNvo
	4jnoiALrWJ50dbghnz/0/H1fNzi1GX2GZ3GNQyHgp9E6VldiTAlLHN8kpTtU38es
	36B6Rw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpc42th1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:17:28 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f37c94ceeso269898485a.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 16:17:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985048; x=1798589848; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=so3uczXm4RJGfQdD6uPSM3CkII/rSMcTEl9A+IlBMpc=;
        b=FJNyZlcJvCRvZgmL2PlDzGpQ2/THcXd/NTdzGMb0tlr0toUvDpFTM1FbE78ytHngsd
         Lwb8Hw7DN6o546mfjK5TIvFTNEItB9oEoxFrvdOVMT71j6BEB9+UuALa76G1BQhhU9Sj
         bdB80y/vCLxtwc3PPCuJPOuxSiCJf86WlLKExaSQSJ6i5bgf0tpcBy6qK3RpOKFEDrSP
         oMworVnM7EFXzIfYfYRAlO3N/70GeOE9qxQIlGajb9BxNqBYhcJIkJcjs4fO0QtRCwf2
         XZ1GRiKYaQE5U6DmFelK5b5fqLgg50sTZE3DF7TW8/rJGbcXot5G2O3u+SdMCerPjcIb
         RzpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985048; x=1798589848;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=so3uczXm4RJGfQdD6uPSM3CkII/rSMcTEl9A+IlBMpc=;
        b=bYuz6vMd1yHalUsMxVRHv19gNBWKCAC17w78cJn2cFMy88PvjV7+mj3AAg2SYSwYVy
         67y/cVsjG04/jw98VUUI1BBO/cjEq1+cyzV82OR1j4ey1Mgg3uCIbZPjZJBHn6DnYRZv
         LU+ow3NvErQhMmsSs1+4nmMBeLi1UU6d4QCer7YSqeX8fohLe1GVMNLOd8oC1fS3LBNB
         8gy7idMreEHUAY8Cs/+lB/XlZFRSnR9csbPxp1Kp09BpXo9y1I5Q5S3LHtb8ud4LSV+K
         o3iwcjPaYxVe6Zklk+x+QWNYWHg3wo3BpgHFR4VVxrc/hiXfsUKi8/XvoNAvD6GgKM1q
         lmmg==
X-Forwarded-Encrypted: i=1; AL+hErGJhYMgpegjRGgB0AAEaE1klgjDsho84nR8w57yKdrfgFdpgKS3DcVrEOb5jo3E124t9XUr9Zkrz26e@vger.kernel.org
X-Gm-Message-State: AB4q+uGtC8TK+iWxlK+b9JIdz2vZRT7brEBgjW92WpqS+YO0xMML2zZy
	OlTlTTyem2tyqnHWRBOGkRBvQOazUmJSzAYD0pxYAc4IIGtyHWgWCMpBmx48X02Yi6zFqJxTz3L
	GsCdM28oiCoIrPGmlFzZElfT1MuRp5SV6TunYjRTy7+hUTTL0L9bkxv7aQjQ/BXP1
X-Gm-Gg: AZFdTZcRY8qwlHGuzXkLLB9oojpbTF5xC0eGOXcKliSoKouv3tqbaA5mDFDbK1RgmYY
	UPN6Xxun0E6LVtbpoOaV0zLw5MVO29MLGun99TDPxDkRDM1maDmpEJdaCzdCOqaDIC6ouvRLQfO
	cECSkCrcn9Rr5pTTr4699pZ9Q2nWmYw+yKCfMG6HfNheMdQ1HKUqlze697YxnkDZx4F6qu+t9Tv
	oZkGAO4KgoXjyVEj2C5pcGTGcXbApxxTPNGvk8I2us3YRKXUz+0bIZMaIvFIt77o9+LoRmrSWvq
	C1COgG3kh4PEmFvwmLSwk+BNSAM/CAcvGn/VZDyz4zBkbTjWcG8vu6hWUw+6HSCnoI8g8o3mOMK
	zckeUZTy9a9sbw+Y+32LDTtP6iytcbW23EygAqq6tp7vGpcqQ3PuGsbPZaUPoe4pw9IgluFYzze
	Kbui3xLebz5QKCl96mbCwS/nlxCq1T+/Yv4v9SOYy9m94hiuzfP7uuWekh2n93kPUVG5sXRDbi
X-Received: by 2002:a05:620a:44c5:b0:94a:7620:2b7d with SMTP id af79cd13be357-955a29245d4mr870370285a.33.1797985048265;
        Tue, 22 Dec 2026 16:17:28 -0800 (PST)
X-Received: by 2002:a05:620a:44c5:b0:94a:7620:2b7d with SMTP id af79cd13be357-955a29245d4mr870364985a.33.1797985047681;
        Tue, 22 Dec 2026 16:17:27 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:25 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:16:56 +0200
Subject: [PATCH v3 02/19] dt-bindings: iommu: arm,smmu: document the
 MSM8974 GPU SMMU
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-2-4a3c5e71e61f@oss.qualcomm.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2577;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=1q0nZRii/C9Q/yDl5qe3H8jMSDrYCd2Zca/AzcnNKWs=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7a20F+3bJdVeRM3fk2w89dNWCOuHOfi6n1hTYV7W/Zru
 8wfuTM6GY1ZGBi5GGTFFFl8ClqmxmxKDvuwY2o9zCBWJpApDFycAjCRg5IcDPPlk5KZPhYsjZaK
 UNT3ntK6+rKYn+cCS4UbeiYn2p++M+LyX1F/qEI8QeevDMdkWeP1SYtebGh8aLHk/LsfKS/Vb59
 8eTb8nkV0Y5VlGcPj9jnHv6juT7xZbTlz+7qd9RtMeLj866dUn3J0efJP/FuE41NGtvduUw5/Yo
 rac+zvvVMu0fy8RkHiLjOafNSqT7Qn3XjzavuzRRWCa7ZyXxP3Z7mX6/ho4ufbnROOsltMlc6eV
 R68QMYuo11xnaJ0RK92ZuWZkETJ8uXmXMWizEK8lcKv1k7ZuXqiY/zFBClxI7sDXsWZM+57Rieb
 nfcq5GC10L4Wm2eq9m/dNB6JPQfnLNtv1akT+lVkH/smAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: IW0YQvlwl1G5jx4cZEdRTixX2vsbnt96
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfXyPxxdKcwxqgb
 AQLLKZRdB4CWcKPULl88p3Hwtq+nhYageXcvgObEskPbN5o66JUeNSm9PYi0vmU7ijRiTiUZOTA
 X8v0teNWtR0VtfmjE3TcvtjYrzWeiJmsDQgl/8gsoupk7X3aCAMzzRi5VFcoKLDlG7e5c2PD/Gs
 DdkKTBjLAUIBu8a1jB0hQZ6Ok+IRUup4CnHZG1IKi8nmLvku4mJLAeMNmXKkKGLk4oKSmC5Bd07
 XF3GDZxF5loZnNMYCa09pQyU56dDG/Wo3UzegU0GwxLM5bs/84GS0GzVNtqrfMksbB+rD0hQNE5
 1nRI9zx6m5Jk5J2VI4GmdCkYakJbrV9Dw797pr+gMntXo/lFIYsh4trnfd2IryacCI2+wdqCHNZ
 Yw9mZrilvdqw7HWXvsMBvDoQK/yjsUUY4JgxgoWhH6rpG8ElmdOkK/Q8gQ9C6lPhs2zJnjaMAgB
 SPnClV4ZW9iZAfERgBg==
X-Proofpoint-ORIG-GUID: IW0YQvlwl1G5jx4cZEdRTixX2vsbnt96
X-Authority-Analysis: v=2.4 cv=Sd5i5fRu c=1 sm=1 tr=0 ts=6b2b1318 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=-la5uaanGVsnxGgjJXMA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfXwOVv1NHXi2gU
 tIfcHchm0m/51TzxEOeDMPpd7e0IXQH40f1RMMFnI/5Eh2qytcKYXoprAH3hKU/9N132Oq4/x9h
 KAg37ggTTQwHP+Q5VqU3XF2mRwtzWZ4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 bulkscore=0 adultscore=0 lowpriorityscore=0
 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

The MSM8974 GPU SMMU is an SMMU v1 implementation that, unlike the other
MSM8974 IOMMU instances, is not secured by TZ: the OS owns its global
register space, so it can be driven by the generic arm-smmu driver.

Add a compatible for it. The hardware raises context faults on context
interrupt index 1, so the context interrupt list has to cover that
index. List clock-names before clocks, as the other entries in this
file do.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/iommu/arm,smmu.yaml        | 40 ++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
index e486d369c760..3799e46d0fe7 100644
--- a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
+++ b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
@@ -169,6 +169,10 @@ properties:
       - items:
           - const: arm,mmu-500
           - const: arm,smmu-v2
+      - description: Qcom SoCs implementing "arm,smmu-v1"
+        items:
+          - const: qcom,msm8974-gpu-smmu
+          - const: arm,smmu-v1
       - items:
           - enum:
               - arm,mmu-400
@@ -394,6 +398,42 @@ allOf:
                 - description: bus clock required for downstream bus access
                 - description: bus clock required for the smmu ptw
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,msm8974-gpu-smmu
+    then:
+      properties:
+        clock-names:
+          items:
+            - const: iface
+            - const: bus
+            - const: tbu
+
+        clocks:
+          items:
+            - description: Clock required for SMMU register group access
+            - description: Clock required for underlying bus access
+            - description: Clock required for Translation Buffer Unit access
+
+        '#global-interrupts':
+          const: 2
+
+        interrupts:
+          items:
+            - description: non-secure configuration access fault
+            - description: non-secure client access fault
+            - description: context interrupt index 0
+            - description:
+                context interrupt index 1, the one the hardware signals
+                context faults on; the same line as index 0
+
+      required:
+        - clocks
+        - clock-names
+        - power-domains
+
   - if:
       properties:
         compatible:

-- 
2.47.3

