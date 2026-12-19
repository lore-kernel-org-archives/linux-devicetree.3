Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680951;
	b=u2RbI1AhnIUxyduEKhhvJqyGma5kDKGxiWQLqC3GiDVOY1C90kZRGPOrGQbMb3+OFvCQ
	 P9aHbLvQJdXynUdXxYLxBHhto0cL4gXcjH/TRXlvj368ZFv8IU7kavB7eBYfhk+dVJarv
	 o/otnu2J4S+QXddn5Ipp/uAVr7x68utq9fty9bAu1jKq2gSPXFm6LklUu2+leZN/cQxpF
	 2GI4rc3HE1oV9zIy4TNLpH7Bi8QjPXxKRh9phCxxUaQluMpFxN8DJCL5Q5ICy9DEvmO0b
	 jcY0HMV1uXSMz5jCyFsXPcTOJEX58X9LFLDrAY3ckk/xYimFVatsM1VDlyIew/br1gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680951;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=U8oase6s2tT1GrCFPfZ9NLtx/ZdcXNXh8VccdmodAOE=;
	b=SWOhl1FIVH2ZNAClUOOCQYZEXIoT5LXa/W/LCoIJ4zq4wIWmmtGWmJ3vLoZywNFwiiAL
	 Bhffq7geKplzJKnMzZhG8wwRRDJe4WGhIWnajs3DGKasO3JQu1m94zuPi9ylTcdYFFoz8
	 B0zD6yQ9jnDG4so6H8ESGoVQaS2SyHcoq8yDvtYp22SOuSv4ycreVZwfGuafTEc63BzRG
	 q000SqE57JiKMSkIqqdmpKWcue1FoDUj69C6ju89u/4rpKywS4xmO56SHn2xuHW3JjpZL
	 sU0Ll9gsJV6zwdu2gYePuRl/xjwDjjv5Z+zHKtKqFJbkSnc0BtPBHLYGrqkqm9jQyAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ZSen3I0/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I+DWJ9Gb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EED6606A333
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EED6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZSen3I0/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I+DWJ9Gb
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u8fw3005023
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U8oase6s2tT1GrCFPfZ9NLtx/ZdcXNXh8VccdmodAOE=; b=ZSen3I0/GqHlh3ii
	Ldo9kFvLlcGM1t2hpuyEYmZnKwAfkv5gxgW31jrcMsMqUQX+H4IiBoKZY0Q40QhJ
	elzT7rgGai8/gY75AFFlpvVigK4XD7PQu2nOCKe6JQJX/JvhKjxNvLk+c1M6BYSq
	2048USy63mFlI2l7RiAqQx4656dHYRgtARQleKibbHS0MAX62gZJbfF7ypux+dwa
	QDqAT6l+MZZr3Us5XhbUCwGOzraEl7WGYRwRRzAPeoXgi+VrD6i5ux55FysLb9ZS
	iEZAjUYsDk+ymDve6+6hrTmJNLKrws9S0fQWURkMjNWYcMM5VaUgFN2cqnHV660Z
	+s7M/g==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79rm2v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:10 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-946038e22f5so686906185a.0
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 03:49:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680949; x=1798285749; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U8oase6s2tT1GrCFPfZ9NLtx/ZdcXNXh8VccdmodAOE=;
        b=I+DWJ9GbzH0VBCz9Y12mmrQL6vV2pVmMtSHLw2HJ1Fb9GOmDMtD7Uv6IBvuXGSwH3c
         7RLdDshwtKzthePGIffpAY4tX1whkRuM4dDYbxos8xtn8v2u47OERzBOeKFsoI58d85K
         TrZGgSS0EgXb73FrGkbgWdRAmxWnB6nBNvUZ+ct40TjFCS8pBTqDqWGg5Cl62BTrDh7+
         QU6zQde0sbt18b/Yp+91ghfKsIQyQat0n7AoFfv0ruESv9H6cFRoNeQclbbotiQrpo9c
         EjdYndF01wQA115QWiJOveWv/4fQtH16vPKj9Ro/hUH5Js+xhweWkTpqj/1OwTPPafji
         dWKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680949; x=1798285749;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U8oase6s2tT1GrCFPfZ9NLtx/ZdcXNXh8VccdmodAOE=;
        b=vKhBlRrqzjQR4dWoXgJNmtZhNkaxbmvhNG0fxpLvVWoCttBYLshb4fSCTX4DnOFXX8
         VnP/3LoTE4zU66g/PX79yFMPLd/GjtWgkjqdtsvN8+cWAktbH+LSvtybvyRLYf/KVcsQ
         Lx45prwi/s0yuzCgXHWPGNnXFKz+0Vsb3cFjNJBgpM2Im8NlB+kFKCHmoEuM5MEsQtTK
         ADGcrPTal5dNxzlMICrfgerIeuzPa2HuUYUU634Ep6aRZbMnbpLvVGvpFXhjPkHEXcpq
         SRRjzduno2bjGVrISu3wEeIzS+WDde9Z80b4VqjcUJevKxv/Koi/jrwaeSOS7lJ2GgCU
         jYdg==
X-Forwarded-Encrypted: i=1; AL+hErHe5ANYIG8z8l9vMPKwc7+2h0PN1+ieq3+O8x/hN9kLi010h0U+/0RRK2ef1FcpvSbINRztxXZTHv06@vger.kernel.org
X-Gm-Message-State: AB4q+uHBguwunGQ3ASKnwcUbdmz/0wz0llRW3apQZc4vxS1E/2KSZAE5
	bh09w3ENJQaGaSpzEvxGnhBWzPJJzuI+uXAdFhrNi88ChGM3RulvcYA2fQbJEON+OKcJiVv28IR
	lVmWDj27YOUxvAevYeGr1ms/F4BLb1vsvS9TvDjuJC6Pr2kBdVQKjqxksv2LWED/WFZ1pB1X0
X-Gm-Gg: AZFdTZc3+eUlTNWLaOZ1lHYkk5nqF92rJ6suMCWEowVZdGV0bnR4uaxkTOGURXHzQGa
	ZXp+Whigr+xO/+kE5IKoPiBuhJWqkEiMx5eWc2BRKhQWMMVvy3XovWP2iASXaFql/fzc5uv3lFm
	tKTJB5GJcgsiOWrvg02ZYtTLIHb3T4m29WMmXi9e4i41tCgHeaHNURtbVNSVk2/VMafBjZfPv7i
	kNGZKAWdN8VFk/d7T7g4eXNgDC2Tfq7PGMdaEJykmVvj4rw7e190R+cPQPGFgraoqHbyqQwSh7o
	GsGVjBYbSHJH+oDyXJheJ2KQuHSLdj0611FSMxG3Ieep63Vy0v0xDVxHScVl+jdp5D17Jo6ZkJm
	IqtuMQ/XgOVNrY+ImfHrjDhmFO385CIG5x4X8BsQ3+GSrw0Lk/COhMGdEHgfeoOI7QpVk713FAR
	XJeWR6reSrLhbeF4p1aLL0zDpSxhCFJL8K/9wD4aiKemdYjvGA67v/zJjuSgqxFrzZhwCDQDo1
X-Received: by 2002:a05:620a:4692:b0:94b:890:cca6 with SMTP id af79cd13be357-9520537ecc1mr197595085a.0.1797680949518;
        Sat, 19 Dec 2026 03:49:09 -0800 (PST)
X-Received: by 2002:a05:620a:4692:b0:94b:890:cca6 with SMTP id af79cd13be357-9520537ecc1mr197592085a.0.1797680949062;
        Sat, 19 Dec 2026 03:49:09 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:08 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:48 +0200
Subject: [PATCH v2 01/18] dt-bindings: iommu: qcom,iommu: document the
 MSM8974 IOMMUs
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-msm8974-iommu-upstream-v2-1-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2379;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=rSb8yo+X/i0kMXI4st1HhQtnucZPeB4bc3almf1yASI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8mgJy1gtN1Sx9tmZ7CQPsul5t/1p3S6OEzm
 5x/uNVyD7OJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvJgAKCRCLPIo+Aiko
 1b2bB/9Ukn1mPuykH26L9OZLdaZ4WnNXemE7evPpp76JGQwgcESzKEAuxceWiRyY3R4pZ70EZeS
 aGN7UMX0MkiDokx54yhNFxu/9JxoA242wGvTjPBFLNsy3CWwSAP92HXOOGyl5yuyjf7bAH06C5S
 v4JXbeONcPBp87asSI7rgD/p8f+TgDUQodl+52I2mYGcQcrIJnyPoSGpqryA8alTMPrshvuwm+c
 jIZv6PnwAluhaZkNguPsx+H2DlH/5BG241bo7N5XW5aw0oM0+oBkUdrrgdI1+trxJIJG6onei8k
 XSe8loKK4FNNuqPv5drc81Vi3T7HsUhKQ3mLb4jR/x+kfZRf
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX1UAuqfHYbapO
 wZ9eWFYvKcC7bDYdTnWBG2wYV1t8ts5RWsZRbYbKUoA3D0LYklsW3YPg/9NSrTacv7KpjaiSY1Q
 HCS+rXQ/Hhe8vQ+ca6nu5T+mNXmPLmA=
X-Proofpoint-GUID: 5wE_-Tdm58AzuJs0wf9O2GWfRS1cO7mA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXzfKwoMdZ9ziy
 YbBVsGpMFX3VH447JgsMuXNelCg1A5CJLPpDHDfozPUK/fQkgioM0RsTAeK5J1QOswpTT1qYWqd
 BaH0uBeFKYa33tchnCCswWHTYtbbIkG5gVXo9B6xz9yXS/0mYwJKHcENF2czp0wexU1w0vANsaQ
 9ED/rW8fHj7C0rpYQ8d9JnWdV0zwB7AGruAaOT+zfFSGKzQZF5VAvG1aVOBkOIJZ0xbM9Lnsx2K
 Hie1nCtVokOBeHClNJhu/nR+cL+JwAULh+Wi2g2VtmhE1IlhrfLI15YNZEXjuXTNAdMH37OqzQU
 +4enrTzXUFb8L2YKhYlpkSYZcPKqgAbRyH1R9/QWTgbph1zOJqlneH29gjySefandEqQdcb8z7D
 QiqHGNyUx33Gi2fu3iIgJbyhJ1kAu9YR9aLmPuwdded89pkwqObERCv2lz6ppcnJyx5xgZpqNLq
 zOSn+MEVv/0NRq9g/7g==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b266f36 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=uH0Z0aBIs3YeuDoxASsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: 5wE_-Tdm58AzuJs0wf9O2GWfRS1cO7mA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

MSM8974 has several IOMMU instances, based on ARM SMMU v1 spec.
Nevertheless, the combination of implementation-specific registers and
the way TZ and hypervisor protect those instances make them not
compatible with the normal ARM SMMU programming sequences (nor with the
MSM8916 and later programming interfaces).

Add per-instance compatibles for the display and Venus MSM8974 IOMMU
instances. The per-instance (rather than per-SoC) compatibles let the
driver carry the per-instance prefetch tuning tables, which are not
derivable from the hardware. Document the meaning of reg on these
instances.

The GPU IOMMU is not secured by TZ and is driven by arm-smmu instead.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/iommu/qcom,iommu.yaml       | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml b/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml
index 9952b9da9a6a..e028006aa4e8 100644
--- a/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml
+++ b/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml
@@ -31,6 +31,9 @@ properties:
               - qcom,msm8953-iommu
               - qcom,msm8976-iommu
           - const: qcom,msm-iommu-v2
+      - enum:
+          - qcom,msm8974-mdp-iommu
+          - qcom,msm8974-venus-iommu
 
   clocks:
     minItems: 2
@@ -51,6 +54,12 @@ properties:
 
   reg:
     maxItems: 1
+    description:
+      On instances compatible with qcom,msm-iommu-v1 or qcom,msm-iommu-v2,
+      the optional "SMMU local" register region, used for interrupt routing
+      configuration. On instances compatible with one of the MSM8974
+      instance compatibles, the SMMU global register space, used for the
+      implementation-defined halt and prefetch registers.
 
   ranges: true
 
@@ -105,6 +114,18 @@ required:
   - '#size-cells'
   - '#iommu-cells'
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,msm8974-mdp-iommu
+              - qcom,msm8974-venus-iommu
+    then:
+      required:
+        - reg
+
 additionalProperties: false
 
 examples:

-- 
2.47.3

