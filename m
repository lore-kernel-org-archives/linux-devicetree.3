Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042180;
	b=pPaNBdCWH0wKV/Mk/OV3jqDjQfpyJigG9EFmAySWEko6qVa52J6d0dXEqSsMO8PuZL8f
	 PR8P48Ulj8RpPrv2v1a7iXDv4b82DhP8pMJPrEjnWhaCt0eTukcToAwkciBEcMtOgrb5S
	 EF43Rx7VjxJKqTmzS5bLSYsT/snKyhkil4lpx4oNCKMdxMLG0kpud09h6mdbZtHnIg+HT
	 /oPMrOjCvrVedgCnfoOb0P5tOw0yQWadJZS81S/efpvCgP6cWjH30ZvAAbVuZ1uNZ1yUz
	 NiwNW80aqgQfeRUjDzBZBv5r5WZz0ugOWiInT5CO14jcYlC21uuyNXK2b7t6OBN/Vkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042180;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=r+paFWFitrbxrEB7v9NqCZ11XjXat0nQWpyoEk0yOJU=;
	b=DwRZE+M6jkaq78sywbQdPjncnPJL8afOotoS99UBrYdII+NsdteSyx/xZ5dgEWx6j6gG
	 oCXZPJjltO3ffym3bEfKW6SKRasJalSNHBmBRya5LlaorUk8L0psf5bk4SI2rF85qPd2v
	 0rOfWV0LvOnCYdGFg9AmwffW50cWroUAx2UXAfVLeA44GNZgT+U5Na0Ij5XewirvIlEYa
	 3eWx74eOwmVPOt1LaF9I/MWuWTGodPwVI6Aiy6UJdP8zD6Zh/Sh6gkxV+lE2TD+gspkTr
	 9Ot1Nz28rkf0tO5Xs70iwLNAr4ofRY8q2aJiIn9xXg/pUo5OCKWAqwMfqhMMK/0lG8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AZUxLL4w;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="il/kn7VF";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AFFB606A329
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:36:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AFFB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AZUxLL4w;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=il/kn7VF
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UvnL2375820
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:36:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r+paFWFitrbxrEB7v9NqCZ11XjXat0nQWpyoEk0yOJU=; b=AZUxLL4w3ayW/Wlo
	c6LO9/i3yHY9LHM3wj8bzo5pgRKI2B9KznJpJFmkRiO96pm/OXKN04umMUC+J5lr
	q0xOpKLP67UucWcg+x/WzbQM585SPF0Fkqxi5Xz1kwHkWw7d+DulAs5z+bBOhvZ1
	7hj9eHSY37xVgJNMLiFetByVCzyIoAZZIq2wm0OQH4OgCznm9P6QSTQ4fsue/YH1
	OUlTZ/CTK11vL2aoAxvnb9H0vpzt0w44QEtWxWbZIe+RiCb+GwNlXToAsNtQR38A
	chk7oCmxSMLM0lZPhNyswtwWgXweqZzgCgmpVjTQJviLuzNpctciVrhrG8/p/u0K
	CtG3xA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0rs98-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 12:36:18 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso702084a91.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 04:36:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796042177; x=1796646977; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r+paFWFitrbxrEB7v9NqCZ11XjXat0nQWpyoEk0yOJU=;
        b=il/kn7VF0+TC5mcJT8COBfc4eZ5ML9yL2klDhpoArpZYbszuUPWqNHcHQpmBpl1nW8
         N9bui7sQJGvD0ipWct44bomg4VF+vjgiBq7GA8bkLNQjtobw4vuVB3Io/FjYPEiyhbcK
         7J+IhXr4hHtg4AmujQDPZeKDk7PQ3PTuxgOv0Gh1X+DSJkkErYRiCZ07Glilpz+vK2Qa
         dPdi3TH0zQ1324wFqQnQPX+CVw7j2hwtCwmVvZJqd0QyBKlRRzDfwJUDjRhQGnNhOZlq
         XesML29ryJHd8vneSMhpOQmGoywUMnHVtm9NRgcxvrrowORfTsHI/LMnzGNhM9Vo/MQU
         FuDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042177; x=1796646977;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r+paFWFitrbxrEB7v9NqCZ11XjXat0nQWpyoEk0yOJU=;
        b=LQrxxLh/i60Qgi+9HH+7oiFjf16gdNHRK7qS5Vcqd1WxotOi8o47KT7KISiX4UAHW9
         5jOAz6Q1aNyO9vXQqHjwXvDuQR5D9rKgRagacz8cDHjxhEAz4N5BIcBZAvf9UsqY2UQl
         6U0TmCah72JIh97LWBjn+mG7Sxdgw9BCtmavq7I8umP3hZl/ROs4X4ncH+pWhTWMI7Or
         o+VYRbVnH2Y5kLXWa7kqrOfgPPjXaW611CAFiH9n+h1lgVoBaqh9uKgr54aqK+MB8fmv
         dwj8GwCvniN2FI5r04EvMM20wHHFO3dW8hwYKIbPOuYpWcvunr/CKpDR5LINN+b6tX6v
         ZD1w==
X-Forwarded-Encrypted: i=1; AL+hErGl8vCt100pUaargQyUol6IkLN35FhzUaizsR77Bf0+MNAqr1zX2kwTSSDfLzNLfjxPGSaxyzSwDkV8@vger.kernel.org
X-Gm-Message-State: APuU4Z+a17450D6rOTJ7NCuE8A36vB3Mx5mxpCIT7yv6TUxkIJ1e51PD
	7uKWjfQBIWTBRkvYKnV5DduOs6qV9V5KGjQ73dLUw0anFex4nL83nJq+cva556lLyvfx4SUAz8C
	9guEJlvZltsmA8kQNd3EjD6xAe4AdNKAmvM+teX6+RecdWDUsFDNYNoZwCwuRFDZJ
X-Gm-Gg: AZFdTZcg/JUc0zRQX/IYE9o1W/6naSk3Y8JX6CivBO2U8Sj36YNxBUb2HJPt5G/l3r+
	gBx3hz5egYJfkVFQiPzIAhk5aqu6pA6gBdehvEfRSpLPwVnu5g1OYz6QQs/plbMlCtTEqIw6GyC
	pQxZYrF8QQlXrzlu5kvMFQKbCy9ARznKzVLnoHM2nVaF006Ymo1Y/McJRcGhe7keyawFkcCAhhf
	KId+EdbR4G3FgtQqi8oB0JDSvP5qGKXIAgyzio4CGAMgBv/euzRJy9hlQgHM7VXiemt373NQxM3
	70chAbj788yTymC2RfUhOtlCcyUZU/QzmBoDYApJ9fGsQzgL1sGDnwD0ng99Dw2peTqy9i64u9g
	OrIAPbW6xFN7zGTUTvA2iCVI/cF0tnp9Z0JK2zSJGZALegB2bifxUCb3f7aAeodbL2J8sVoGxDA
	YTbc86Lvg=
X-Received: by 2002:a17:90b:5109:b0:3b4:e3e:650 with SMTP id 98e67ed59e1d1-3b41c9c40a1mr33537028a91.67.1796042176853;
        Mon, 30 Nov 2026 04:36:16 -0800 (PST)
X-Received: by 2002:a17:90b:5109:b0:3b4:e3e:650 with SMTP id 98e67ed59e1d1-3b41c9c40a1mr33536996a91.67.1796042176348;
        Mon, 30 Nov 2026 04:36:16 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b217a5bsm25665550a91.0.2026.11.30.04.36.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:36:16 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 18:06:03 +0530
Subject: [PATCH 1/2] dt-bindings: PCI: qcom,pcie-sa8255p: Document Nord
 firmware-managed PCIe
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
Message-Id: <20261130-nord-pcie-fw-dt-v1-1-117d03dedb1c@oss.qualcomm.com>
References: <20261130-nord-pcie-fw-dt-v1-0-117d03dedb1c@oss.qualcomm.com>
In-Reply-To: <20261130-nord-pcie-fw-dt-v1-0-117d03dedb1c@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org,
        devicetree@vger.kernel.org,
        Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>,
        Rama Krishna <rama.krishna@oss.qualcomm.com>,
        Nitesh Gupta <nitesh.gupta@oss.qualcomm.com>,
        Ayiluri Naga Rashmi <ayiluri.rashmi@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796042165; l=2086;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=HYZfgnFBQ7sFyZySO4GNSwqcTzN9S72HF9RGut6wuHQ=;
 b=KNotjvhfUPlJkOw8Y1cEnbL5h1J4RdZ4pt9SIN+wUjIN/a4UyAHMAQNF2VtgMHIn5VxCq9M4g
 zGQIwGNJhVrAfkoYBakeE0Ck91pPV5ZHHqrHRhSjfwps8VeDqv26mWq
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-GUID: K-EfXG6I-kgURuS-jvcBcE4Fss08Kdsg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX83W4ZkBs4n0K
 lElkZS6/NrzCYOAttms1+45l6GGoMgoDRZquFb3tQNvJy5izlI6cpT7AbLVGGX+en1gGuscqZEk
 ZP/3vHMS79aF6XoUitPXZ40S1boVMhs=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d6dc2 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=32A4OutYTLkuvZnKZToA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfXyLX/gJ0uC9fz
 nR5HnrOkS+x0n47aZPcuGHicrnoPL2smdGiXi1k3on1VmgInU6HGnxYaCuFl4EUAUjZISy74RCz
 vXkZIxLoehVqRw80fS1za3TWv0PEwqQwVhvcUwPSWBIOrKsXwxtEn75GVvcc+tHI6OEfIwsDbOF
 e3jOXQX+R9u5gGw7Z1xRYlUpnliNJl+e5SvmrUrIvOTha7S3y5UlJwoQe+7zzIJQWkSP9uJVM6s
 U1GIDWQpXtN8iktfBibKtxNxS32Am58jYulKucr/vBGKn/91wKeSQwQ5J5V1z9aAmoi32fT7tV5
 mvmse++PRlRot3OPTYLJ71UUYpMvRVeNc06mGwpfZ3TYRb5tQENdZyZ4bj6EaQk6npQVWYzbbu3
 uLd4hWbeYJSY23fXDDPBxPIi3VSFK36rz9pSPuupAhLdrwi/LdVEFV2Hj8RQZuIHq1LywvSCHvx
 EQLAc2MdvBSHg8gazuw==
X-Proofpoint-ORIG-GUID: K-EfXG6I-kgURuS-jvcBcE4Fss08Kdsg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1011 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300050

Document the PCIe root complex on the Qualcomm Nord SoC when the
controller is managed by firmware and accessed through an ECAM region.

Nord's firmware-managed PCIe controller is compatible with the SA8255P
controller, so add "qcom,nord-pcie-fw" with "qcom,pcie-sa8255p" as a
fallback compatible and reuse the existing binding.

Nord exposes an I/O window in addition to the non-prefetchable and
prefetchable memory windows, so allow up to three "ranges" entries.
The controller also provides a "global" interrupt, so allow it as an
optional ninth interrupt after the MSI interrupts.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
 .../devicetree/bindings/pci/qcom,pcie-sa8255p.yaml        | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
index 1f2d098b8638..349099e300da 100644
--- a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
+++ b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
@@ -16,7 +16,12 @@ description:
 
 properties:
   compatible:
-    const: qcom,pcie-sa8255p
+    oneOf:
+      - const: qcom,pcie-sa8255p
+      - items:
+          - enum:
+              - qcom,nord-pcie-fw
+          - const: qcom,pcie-sa8255p
 
   reg:
     description:
@@ -30,15 +35,16 @@ properties:
     description:
       As described in IEEE Std 1275-1994, but must provide at least a
       definition of non-prefetchable memory. One or both of prefetchable Memory
-      may also be provided.
+      and IO Space may also be provided.
     minItems: 1
-    maxItems: 2
+    maxItems: 3
 
   interrupts:
     minItems: 8
-    maxItems: 8
+    maxItems: 9
 
   interrupt-names:
+    minItems: 8
     items:
       - const: msi0
       - const: msi1
@@ -48,6 +54,7 @@ properties:
       - const: msi5
       - const: msi6
       - const: msi7
+      - const: global
 
   power-domains:
     maxItems: 1

-- 
2.43.0

