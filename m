Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649585;
	b=vdCHCNrUQIJBB8WaY4xPD1wmRfItvyKr4vzelWoeKUel2NaDyLRSI1aJHkhmyu41G740
	 nbVDK0z5a9hoq/0vGxd5NHecPOG0ZQW+PtmqpXt+5MV5CEu8lIbtH2ZLEWq7Sg482cPKb
	 xS/DM7uBSUm2wxmuwhIDQhjYl1/KzuHDPfJSfIHQ5neBf2uU8Wn23uzMlaeIDfz1JBQ6Z
	 nk1Q+9XxbGZYGtO2TzU15nltEFeKsrr1YT7fcupTU6VKfCa+Q9WkBIz9eLz2yMe15xUxv
	 55syeOMrrQW3x0TF4BOYe2zaLsa/2Cfmwv+hx8XvL9kEM+uUE1oVTqgwtCaht64IcHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649585;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ze4aQ4cI5zG0Bg0BC2aWVi18otUNs8LCgNGlmeKbO+k=;
	b=ojD5fp/3En+Fb1PNzFCqaLc5kh5SvNqQo6/yfaY9r274rORyaolk6f9QxOAuRqh6liVM
	 0YNwxBcBOsHeWSvDgUE7xyGkXBCD3kgla6F2hfWNRbwbP9U3FW5c555ooK9pZi5g3ocfn
	 apovNW91QJ+xbGSPSiTUm/kX2/1LG8gJd0naZiBb9Q4HJPk5prSliYu7mBaF+xfpDC3sb
	 cL64gVgO5zJhOkIWQxOxks07vQioheJvKTzrLqopyqHncUTJImj2mn2wxXv1pZXNfm+ND
	 LsQb9wsVRtyMK2SG3YdjTd98529wIfvU63Nk7YUH5ULlYVl65KGM/13+OFISFF4JGMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hQ7H6XJR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GNgk1r05;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7493C606A687
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 16:53:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7493C606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hQ7H6XJR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GNgk1r05
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUGqbGU1173261
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 16:53:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ze4aQ4cI5zG
	0Bg0BC2aWVi18otUNs8LCgNGlmeKbO+k=; b=hQ7H6XJRKpGPjSX8RyFmfFf9sbq
	gDFRTzov5gTMp6p9dGshIukGj1nDP+FlCrauLtjjUCB2VOnMwNPW5me+Eiu/X0Ey
	5F4eINgdEFVVu9bW7poELl01HCv5PHtHlM+F0UezX6tFD1QNXLNOh4/NLrc4fWso
	zrclDcAASoBPaoh/rqRKvb6U+fotuosx6/B7L/yqUSFrYagNeW9v+hH8U+MLa0I2
	KMCtHsXNSk8EU+M38rqkkNKiE72HNUBCfUgFdGq6pOIlO5OvEgBFahABzKhF+TiP
	XO/R00GdAoSv94LsfjwGZsuagbcsaZS+VN5B7q+FZ/Np+xdKqjnj4W+Vovw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvmawk0n5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 16:53:04 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8f246e6eeceso5261087b3a.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798649583; x=1799254383; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ze4aQ4cI5zG0Bg0BC2aWVi18otUNs8LCgNGlmeKbO+k=;
        b=GNgk1r05xzxO4egqHImAAj1NNuFfLFgg7UdTUcjm/hlZ6C0YrXu5aVa1gnZjGfUa+d
         s3KkNr1qUHXspVkeegISx9fJ9Mg1k7vUoFWJ5VLxK+f3KiYXv21xWJjlBVTv64gxzQFk
         HwNfvuQXWHPKeVUP/c1swwFk9AVqAb4OxYVzp+PYGZZqRnlA9ohUBNoIfnuMeHrBB/Mm
         V1lg1tM3brkHgH1A5P3wumpUrgRA4c/cItGwX4hJu6Z5mu+HVcPuHXmFusM1XkSL2Xhx
         IWRb+4R+6PrZGB7rOc6b4ozBYXXzNxw68zBtvXqrHlVfzNPxjHfAv8O1Ez6nTYpeFOww
         M66A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649583; x=1799254383;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ze4aQ4cI5zG0Bg0BC2aWVi18otUNs8LCgNGlmeKbO+k=;
        b=v+cMXAxqSZOz/cd4KskwnMj7aMSXiurYdHbBDYquNxePcCgO1FuBY3O4A22Rv5TOsD
         gdJCsMfQH6r0TNEm3+Kgrabj2h9w4vflHMTvmDQd7xQAKd8qIXH9T63GS2yje2D52gh9
         qHu0eO3kZoGF8wsBOad0rwjNOBlgngAkq0b2ixjLosRoevLL8tOmT6EG7RyAgXJjUa4f
         uekt3NaJft2Vtb9FFkTVNdLWwTqpEbGdd834+9qmCfQXNIg0duE97Smo6kl/GdjyDOcY
         7oJYY6FanW+DOqdAvgcgtxYHEnSe3jZ7TVYKYZ6wdVMdbk2wFDbv6ngScRxei79Y+Cjo
         WAIA==
X-Gm-Message-State: AB4q+uEetjyOAonL3bBtSya7FlB0NLht1RGbwPJV9MpHTE7zvgEOsJCm
	hjw5Koxx4tkij98vfXCcrWZIQs3smHTEDqFAZoFhDz8F/gnhL1cPjHq4fgNQrl6zWFL2AonJE7B
	djUCr9H8O5uQjr1is3xTKIhL9igvTubPfcFe91KRw2nU0Tylcr0HEP9FBIWFfZGl0P1LMEPd/7o
	k=
X-Gm-Gg: AZFdTZeKWz6Nd0NLOFL2b2Qz1liLO+UUg4cM9Pq+6R6wS82ZrRTl9WThtaeZEESE+OP
	VDZC6YhFbW+PsJwv4oJThhfiqRmS6DAu4iOiVxJuG1n0Xnat9IZjoC2et2lAt+/h/GPfIfamRem
	cJ2TFw4I68mfxWLvLXk0M9PSUMa89WgHdrraFxYzgQIjk6F7WC+apgw6ixY61avuZGoNf4Bu4Ss
	gf60j5lQUEiOy6eoPhFpllW4YSiBkxRyEm2GNC8R7GFranEmwpDy5P4B9ugrj5kUtra+kI4XmhX
	5ppX08eOA4v9yhtUDG8aX8+LyihoJCuFwUcOHl3KfnkNx8JskbMmRY14zAnEHuy4rYFbgclO7gb
	/yVXaP1O7Cr6VdfTQfDqUcBvTDit6pobuYrp19kUmdFUC0UJ1abR93D7Imqo/YXeCkQostYY1/m
	WB6LIKWndyEvq/gSSgLlsAv6Sicq9paDSh19fQLp+xwYWFn4m8h3Q+2+gCSRkDxDXYm3euEzNxe
	o8=
X-Received: by 2002:a05:6a00:2d0e:b0:8e1:b5d8:26eb with SMTP id d2e1a72fcca58-8f26fc1f68bmr16141548b3a.20.1798649582871;
        Wed, 30 Dec 2026 08:53:02 -0800 (PST)
X-Received: by 2002:a05:6a00:2d0e:b0:8e1:b5d8:26eb with SMTP id d2e1a72fcca58-8f26fc1f68bmr16141530b3a.20.1798649582400;
        Wed, 30 Dec 2026 08:53:02 -0800 (PST)
Received: from hu-rsargar-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm24854615b3a.10.2026.12.30.08.52.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:53:02 -0800 (PST)
From: Ram Sargar <ram.sargar@oss.qualcomm.com>
To: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        linux-arm-msm@vger.kernel.org
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>, mfd@lists.linux.dev,
        linux-kernel@vger.kernel.org
Subject: [PATCH 3/8] arm64: dts: qcom: lemans: Add ipcc1-ipcc4 mailbox instances
Date: Wed, 30 Dec 2026 22:22:34 +0530
Message-Id: <20261230165239.3626774-4-ram.sargar@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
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
X-Proofpoint-GUID: uNWMXANvjYJl22qLDKKX3Cg7fCoIwAGG
X-Proofpoint-ORIG-GUID: uNWMXANvjYJl22qLDKKX3Cg7fCoIwAGG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX04d3Xv84elNx
 ydbF1wl51hF3p+pCWmjgFFkVv1/NhxPXBoxnGxz23HOQqx0LblRyHzNUYkRO9X9nbpxcGGboewI
 lhmXsKFoepOvPHWtz72Wg7gnZo75Jh8=
X-Authority-Analysis: v=2.4 cv=I+/w19gg c=1 sm=1 tr=0 ts=6b3536f0 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=XHSuieiFdQju2A9pwCEA:9 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX+x88XtscxCir
 Gog7+7ic/Bb9lLra2zQCG68mmVvF7JTF8qMn30CbPGraNLQ8T3x5px58I0arVXJCwO96uKbDEia
 ksYHylocFgs7p5MmEK8HuZGxou0jmyMEcXnHKhMVb/SlBvumfhOqEwRHTerIu0+jnIxHzw4UIYA
 RUkMpSPy6rECZqxIU+h3axpYSMxFPy0NgDQ9XGhdgd3HRvryt+Zsk67bqJrZgX3vI1ipGjkcJVa
 oZ3546s9UWKOtvNywD0p9pDdovSMCMNh6YXhXiAMmYDywVAmsfbjgAlhDQ4eKxSqG9mLs+zfTOe
 hwVhF5LsfkJSjEv4ZPo6PS/7O7CLM+OAPC0WVIYGsyVx2jebxBx+S4MqKCTXH/QKOj0qLxOZpe2
 HqtjtYneMyC2+UD0Fx3sdWAM3jEsHZiLYhUfpgc/v+UXrdfvU92elXe6osjw8zpVoPZvvGcGrXS
 85vUflQnSTbIY746MYA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 phishscore=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300065

The lemans SoC provides subsystem-specific IPCC hardware
instances for inter-processor communication.

Describe the IPCC instances (ipcc1-ipcc4) associated
with the RTSS IPCC interface.

Signed-off-by: Ram Sargar <ram.sargar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans.dtsi | 36 ++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index 4e1755a7f2cd..88db1863e306 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -740,6 +740,42 @@ ipcc: mailbox@408000 {
 			#mbox-cells = <2>;
 		};
 
+		ipcc1: mailbox@488000 {
+			compatible = "qcom,sa8775p-ipcc", "qcom,ipcc";
+			reg = <0x0 0x00488000 0x0 0x1000>;
+			interrupts = <GIC_SPI 231 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-controller;
+			#interrupt-cells = <3>;
+			#mbox-cells = <2>;
+		};
+
+		ipcc2: mailbox@4a1000 {
+			compatible = "qcom,sa8775p-ipcc", "qcom,ipcc";
+			reg = <0x0 0x004a1000 0x0 0x1000>;
+			interrupts = <GIC_SPI 553 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-controller;
+			#interrupt-cells = <3>;
+			#mbox-cells = <2>;
+		};
+
+		ipcc3: mailbox@4a2000 {
+			compatible = "qcom,sa8775p-ipcc", "qcom,ipcc";
+			reg = <0x0 0x004a2000 0x0 0x1000>;
+			interrupts = <GIC_SPI 554 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-controller;
+			#interrupt-cells = <3>;
+			#mbox-cells = <2>;
+		};
+
+		ipcc4: mailbox@4a3000 {
+			compatible = "qcom,sa8775p-ipcc", "qcom,ipcc";
+			reg = <0x0 0x004a3000 0x0 0x1000>;
+			interrupts = <GIC_SPI 555 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-controller;
+			#interrupt-cells = <3>;
+			#mbox-cells = <2>;
+		};
+
 		qfprom: efuse@784000 {
 			compatible = "qcom,sa8775p-qfprom", "qcom,qfprom";
 			reg = <0x0 0x00784000 0x0 0x3000>;
-- 
2.34.1

