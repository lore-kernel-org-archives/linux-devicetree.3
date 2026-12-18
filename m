Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574188;
	b=d6gNDjobhw3m107+l1PwYN8O2iqUMeMrI+GDHpmQonGDWtppeCMWylQvaqtpDdnaGBEm
	 V+aztiyo2EEvzxMyXOgUpo4t5mbOvtUo3N91ciruSGlqQgNXQB7WBBzPZGd+vGtCKLc2V
	 ouXubYjp4sY3lVDFe2L7OiRPqHYrMsHyKM2BcSDViVHMpHcQSbVBu03BvGdut7UZmv9kt
	 FighZx1x87eIV0eh55Yu9FSq4CPDNAG78nb2wi5IkBZV6RdqfDOLDzfp4KOqrsZ6Vgg4x
	 +GiTlPAVfHBDiWUJozCqDpG8L+SqK7YqTUAXTgkeZkI9y3XgCgtoG61r5k8apNJW2vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574188;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ln2P9sLzG6YeboOlHqZ+WHu1IXs8PD3hs0LtZEjWg24=;
	b=kO55hvnUjdAB9psg7KA9bQ1KdUyEd5WrrI0Gm8MbF7JtpGG5/kJl6wPIwNlr5CsLFJZu
	 niYEvPM1T8Yq0VHhUdwc4TRNDextVTi/asrF2j4YEl2jA2izVgKr+SEy1LqyzUN0fiLjp
	 p29sltUHBVaImqr3rL1Y8Uh6MriMToA4Nu3170fpwO6ZxFQGK5suK6oX1ubnBMRKxxr7S
	 g+8XsbvUdinV37ryP2b/sL54NcIHpSVHsGxI+786gFZpAmXKZ8HzQDz3r4NSihzvUFB9Q
	 7EyvUuy/pQdWva226EQJx19UewgK6yD1fDxxvEY31B46IPbuHsi09z0bxLqrxL+CnJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=esUIO+fx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RmTZOh7K;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C836B606A31D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:09:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C836B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=esUIO+fx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RmTZOh7K
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI4A3fJ3608410
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:09:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ln2P9sLzG6YeboOlHqZ+WHu1IXs8PD3hs0LtZEjWg24=; b=esUIO+fxUPe/0nX+
	ZNcVXKM8nO1DShnVcT3X8i0KDEjSC6QRJyMv3o7naO60+miT3ocK3ZIJbSTFciR9
	lIGh+AvvDyR4fLol1g/QandAU5hm6ppsOcHyfSTfex3rV1x/fOddwTmTc/Kn9r3t
	6ibig+F9F08tEt8G7u4NaszMWx+pd7hLzhuMuz8E9P5g4Ubu8j2A98HITvLHquf8
	u6KWdGiqmB1zpqOCnpFDafRO9uWYpu1UHsiJguVhIuTrCz0I15xzWGKW7XMn68/b
	0wLQNmUD/XTuvZKIB3EhdqFXXHJM1VBwL2jLBRJIjPWeX2GN6OSsTWfAqp01M5jG
	M/ibJQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp8erf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:09:47 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b075c37beso403747685a.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:09:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574186; x=1798178986; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ln2P9sLzG6YeboOlHqZ+WHu1IXs8PD3hs0LtZEjWg24=;
        b=RmTZOh7KO147xTQ0yhX4loQVZuLo6BJZM/S0y5k4PHgJQvlgIE2UujnJB55Wtm5Mq9
         aQftnUgFRGHl5IrI1qDsy6aAlJ9LEG7LhmpoKVJncgeOuUPKguNL0X4v6U4uSoeRsBJx
         80QCDXQ7tYjQLO7cS4hAXWqDGUhPcIbmCYdQhD1e4L/ZGJ6hiOYzeL2BJ79BiPWwu5aK
         nVtn21p09IKilJK7pPwuRQJYbK6Pm6RVXn4maPZgqjn6UM3uoKASjWJN3zZu8KumrxXF
         RRlZozgzmorbKWFmGQOOJZZDa2lzy/BFf4rCVG8ZRoJBkN+iroaiiUF7bp3WSmhLWLzw
         RQ4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574186; x=1798178986;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ln2P9sLzG6YeboOlHqZ+WHu1IXs8PD3hs0LtZEjWg24=;
        b=fW0d3wF1iVMX4aXNUMrTAo2wJ73ytA42JZllHuyVZtQ97KCe8cPAjQSewQ6jiZyAPm
         hA9cAVl0k3/Yg7nK5Io+zcO0qUPMXEAzJz617TnX+vJMLHXIBBm8QCdIqHl7ZiwqJkte
         REB6zPnYn2R8xl5h23szIhtYnUvfmIOiU/FGoOVlPFv2s5BCU8c0tPfvRCDis/1TE2mu
         i2RogzjmiOh0zMCOGaIkhk8JKmsPoOnNbEL4CqUk7gJ+9dMZ89ok6RAkbaICGhP4V2QS
         47m9mfCnybI1/izyBbu2Y98FsGloX7pbfS+KbrBq4y+AtSE5dCn82rIf6NPWhaD9xHMp
         7X1Q==
X-Forwarded-Encrypted: i=1; AL+hErEMzejL2zOuod1SoVukqzD+iFfSruOyq+xlJuuZspBDjDHksD0x+f/MONZ0avnv8wnL1cNc8SxYACad@vger.kernel.org
X-Gm-Message-State: AB4q+uEMHcqOe7/3yw+TO032tmwIInrikmmZlIgGcL5z5TQA001ATF6t
	Vw/bnrrfR4GC/YIFLOjkYP+WG5JuTGqUX3rd/jtlwfsZUuwsZkM7Im+mHoeAgjAjvv0aoObX1dJ
	YBChkzYuprnLQEoH9j14juMkGUkkOaUBGJMdXcKkDvGnO1/hWH8uhxqVQtFro3vPW
X-Gm-Gg: AZFdTZez/AuhjnQWEBFSR7Vhn4BF5/VocN/Be7ww8VPnIwXuHwF3Xj4l4FvKC7zx71k
	P68k12V2MXSWTpkPGmhU8uUz1w85KSurdfnPkUXusYrAf37nP9P4WqX5RQpuZzzHg3WhoOawAf6
	c3immSKW4NXvsGBS90W4CzZC4slwISyk6spMCcz/blz//NdJYpou9/geZuZXQc9Cg5SihEHhJ06
	4nVl7uatpkXaOoKJNHTENmIqVN0prgM2ycg4kQHYHrGQon4m2VEqM/pWsNJRHRf/pCUnScytm3v
	PwVZ4Xoxa6ZNTFXPz9hAjo9QsghIDmYh1NCCltXkjbOSfZXBoQgnQRr5znI+b0zKeY9CI/rdh6y
	Y3xIknCQ3JMRfabSV9NMIrMNcdbCV+Z+H4giSA6TqVT2KpPwKhSt8ny+K8jyV0O2KJpZJoNWP07
	4xzOyo1wDfwzDbchmctp5PM7aFdPtSmTvZsU6sZ2xPD6Xmp6Uv8QEL80fon26Wg2K6lwDOVVEc
X-Received: by 2002:a05:620a:f0f:b0:94e:54ca:2d4d with SMTP id af79cd13be357-9504ed4ea74mr239235585a.76.1797574185946;
        Thu, 17 Dec 2026 22:09:45 -0800 (PST)
X-Received: by 2002:a05:620a:f0f:b0:94e:54ca:2d4d with SMTP id af79cd13be357-9504ed4ea74mr239231885a.76.1797574185379;
        Thu, 17 Dec 2026 22:09:45 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.09.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:09:44 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:22 +0200
Subject: [PATCH v4 01/17] dt-bindings: phy: qcom,ipq806x-usb-phy-hs:
 document the MSM8974 HS PHY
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
Message-Id: <20261218-msm8974-usb3-v4-1-c57330e55b5e@oss.qualcomm.com>
References: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
In-Reply-To: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3111;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=KbxQ6HRurmAHTCBIREQU/ufyR6HMFHjBOnon3sG4+2w=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4b0fHVOVBzHcYWh7B+zyZ5uP9Zx0k2ZiU7M
 LL4x0O1U8aJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOGwAKCRCLPIo+Aiko
 1SaDB/9zAY0cyCaBAD/tq/uPiaa6M+jsK4Bw+8IzheAwM27UZw8vGhGj9Ucv3hIAYv0agQWyV6B
 iuVxHlHtGYgqsJKBi4zKfDzt1fxMy2npys8oH0RCcOtw3ydrat7+mhEa4739PWSBtOKVxLSFydW
 xKxoSdaQHOTzRRlxP+tZvYpeHfJXTleSo49pisvvUMiBPUTrVVvROF7F5dK/WyYhMBXDiXJPtPI
 WamtXT9IhNj23F8RF7QkedQClVzPw23xzmr5LCMoJf1aJpxk6lzM4rRmDt4XdQ6k8+gFq32HbwY
 4k/xBHofmNEHaVKwwFSgzEu+vRoSqMgYM6WaoZ3JhjlFofFX
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX27wEVARlLigM
 /wqQPWXG5phnJKfo+QysPVqeLDteincP1WtWRDkHx7f8+gLLwVi1/XvsfFr7BT64LftOxQa3KAx
 DkH/OiLOUPxdwA9/K91dHHsvBn2YrSE=
X-Proofpoint-GUID: ktl8HhWlJDA0ZZhZuR59pfi5cuuOt-oH
X-Proofpoint-ORIG-GUID: ktl8HhWlJDA0ZZhZuR59pfi5cuuOt-oH
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b24ce2b cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=iZ_JjHW3keltplEHNkgA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX31FBbcx0f9zO
 6jaXD5VhZrjgalpOVY/BlXA/7klldmNRyf0ktkbeldWBYgrLXQX4Nv7Kw/6pjnKCAT/f3O3ZdfP
 V+9SDZCbAR7YXhZzdwITdW8vpXzDGQ2CQF7IaIuJ4bOCLklon4X+kziBe/O+c998UE7GtUJbxih
 8WD3iCJiPN2geCeZlERvdRwSG0OPWfY2oA2Xn4Qm7E+cn6u3+N5JYJ5Yd4ii+ioVKjBdJ2YxOZR
 PE2eKy3CIL2KDCfUivwQcy2xXwkiiH4uEOcPIVaJigZM5Z9RcoZ+Ehm2zfARCrOTvyqLi+Ub2X/
 oO01MxQznT4oWyzDTpDHWW1zfwu6BptlYCJVaC69DrpJhUiElRlwYtNTo2oTOLNymgHrALBHR6e
 EB7epjrEMjo626ajofhZAIAYiRTK6P49N1pr382/wqB93mmzp+KZrm7FBkZ1BpyHfgCCdboNXHn
 BUgreuoz53ANTkT3d5w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024

The MSM8974 DWC3 wrapper contains the same generation of Synopsys 28nm
HS PHY as IPQ806x, controlled through the QSCRATCH registers, but the
binding only covers IPQ806x, leaving the MSM8974 controller to run on
bootloader-configured PHY state.

Add the qcom,msm8974-usb-phy-hs compatible. On MSM8974 the PHY is
powered from the 1.8 V and 3.3 V analog rails supplied by the PMIC and
from VDD_CX, which has to stay at the nominal corner while the PHY is
in use, so require the supplies, the power domain and its performance
state there. The IPQ806x PHY rails are not software-controlled, so do
not allow them for that SoC. The MSM8974 PHY takes the USB30 master
clock, which clocks its QSCRATCH registers, and its reference, the CXO.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../bindings/phy/qcom,ipq806x-usb-phy-hs.yaml      | 54 ++++++++++++++++++++--
 1 file changed, 49 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-hs.yaml b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-hs.yaml
index 35296c588e78..ec756777729c 100644
--- a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-hs.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-hs.yaml
@@ -4,7 +4,7 @@
 $id: http://devicetree.org/schemas/phy/qcom,ipq806x-usb-phy-hs.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Qualcomm ipq806x usb DWC3 HS PHY CONTROLLER
+title: Qualcomm ipq806x/msm8974 usb DWC3 HS PHY CONTROLLER
 
 maintainers:
   - Ansuel Smith <ansuelsmth@gmail.com>
@@ -16,7 +16,9 @@ description:
 
 properties:
   compatible:
-    const: qcom,ipq806x-usb-phy-hs
+    enum:
+      - qcom,ipq806x-usb-phy-hs
+      - qcom,msm8974-usb-phy-hs
 
   "#phy-cells":
     const: 0
@@ -30,9 +32,19 @@ properties:
 
   clock-names:
     minItems: 1
-    items:
-      - const: ref
-      - const: xo
+    maxItems: 2
+
+  power-domains:
+    maxItems: 1
+
+  required-opps:
+    maxItems: 1
+
+  vdda1p8-supply:
+    description: 1.8 V analog supply
+
+  vdda3p3-supply:
+    description: 3.3 V analog supply
 
 required:
   - compatible
@@ -41,6 +53,38 @@ required:
   - clocks
   - clock-names
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          const: qcom,msm8974-usb-phy-hs
+    then:
+      properties:
+        clocks:
+          items:
+            - description: QSCRATCH register clock
+            - description: CXO reference clock
+        clock-names:
+          items:
+            - const: core
+            - const: ref
+      required:
+        - power-domains
+        - required-opps
+        - vdda1p8-supply
+        - vdda3p3-supply
+    else:
+      properties:
+        clock-names:
+          minItems: 1
+          items:
+            - const: ref
+            - const: xo
+        power-domains: false
+        required-opps: false
+        vdda1p8-supply: false
+        vdda3p3-supply: false
+
 additionalProperties: false
 
 examples:

-- 
2.47.3

