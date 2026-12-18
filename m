Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579876;
	b=MgclumOvj19bSEzHvTtdwxIDjS/gXIj1HquYT8AbZBhaU/LgupHch66GCdtmXqCevBzC
	 wyFp0i8SdcrfL+lZAkSd8IN5HuoV6W6ntiyLQSqeyxZvDJBiKD22Qxira5MMUyqGxoyoG
	 YPOcN9/3d/G26QDPkJOStTwH5fe5H0wglCj7WlVPbjSn0kHef7gG42evJcsrNUWUhntb8
	 CTJi3gPV/Ha6ORX/Ac5e7PQvnfqi+/7vqn+LmQDvnK3ojDfi0en3cs950j+Y3FGYbg3Qc
	 349nJLrdpf9ZsbuGMRRa4Yc9gdXztauDFDGtBTIlz4BVv3mzYnDes5v2Nrpaj1nKFKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579876;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Xu+q/No20cnAr/QS996cOJqasYQ/DhP01Ga+lfyJNR4=;
	b=vt7qb4A+JEKnRNxtHyxGrcrnT7bfHEU4p5ASzaYPs7kDFV08dU0A+49i+I440bGXCwnw
	 xC9fp7CcqflNgiGZR+hDibjMCd7s/DSCij4+LKuRCi0JZMme4OpvetklMKM6Xr9FkEDcy
	 Cynqg3KmgSUPRNgG8m4KWmpvpdikt6a5KSO8M52gG9071F/o8RAXxh7yMhxcklO05xEc6
	 HS3aG5oRnvtRSvHTjNPyhkV5Z9urD0jzWnaQFnz6GFn2dvkPrs9ooDRU3vWOPXLv7Kx71
	 ml8odqse26hrdSRO63mBUstnU2GS/hXR+/OphYPPV6ZBySOL0huUZIPmxJXsZ56Jf4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dqDAxpPh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kLoVUAv0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F351606A336
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:44:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F351606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dqDAxpPh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kLoVUAv0
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QDc33126115
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:44:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Xu+q/No20cnAr/QS996cOJqasYQ/DhP01Ga+lfyJNR4=; b=dqDAxpPhdS7TJ6JM
	J8t07/jeHh1GwyBox2oCk0s21xXlMxpC4zcKM7iaay8IY0xOU2pYNQ4oK39lxc8t
	iu9JgeoTTIBWYssXgBMZVnKklxb0kyj9qkHO/+2rpL7onCisELmi9FN/t/zWroeH
	INMPDc+IgxdRTzDpUR8jnUm7dIrKYFzdisSj+q691h0JE8zw8z27IjiLFujz1qDU
	jmh0JQQzZSDFfDvADfgLFcOfOmRedEhjjSmAoHuk9QVP43atmT2BzgIV3LnfrQot
	dy0awRBV5xlLzqNWZip4/bGCg1qCdQ8Rq2jJHbKsykc1Fvtrq3qFkg6TN5Vm/MPw
	h1DnZg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea8a0v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:44:35 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f1426c0ee8so30254125ad.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 23:44:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797579875; x=1798184675; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xu+q/No20cnAr/QS996cOJqasYQ/DhP01Ga+lfyJNR4=;
        b=kLoVUAv0ypDccyQDEXeyRZLnzZolc+yIhxfI60tQMuza/ezJEEk7BFLIzoTVFgYIBm
         RLPCWw/1AI47Ea1S6zrsd7JoMkFgbgQ0CeKiLQd3eXSCnLLLEl4mUTjCcmb1fzANAajq
         16pY20h1r+U+XZPu4UtfwcvZKfgNSioHDuUID6fDNoU/iZa6oU0PL4n78Ro49iih5k3g
         JNGPL81aiKfxKhZSbpl1Be9woD1BfdJAw7OO2OtuZXlyj+kS9TR1CkwRfchRhdALaA+1
         eFhb9k14K5UosDYdLNviRlGXF6n2OHj59KolmsyhcXVwKq3+jTSR7MUPB3tQf6Xops1I
         WrGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797579875; x=1798184675;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xu+q/No20cnAr/QS996cOJqasYQ/DhP01Ga+lfyJNR4=;
        b=GyXso9bWsRN8JRA3FqqBJvr8ZwvfovW6KamoAyFFvfv9m7DWQsDKN/6Xf2kN5MEIM0
         EP9ZQ7RTmI3j5Vsv/kQI0gi3H/YouG3oCiMShsUBwGndyFtaxbA3KU2xf9rAeVm3whHg
         PfEVRlNlkbi36j2ITUk8M0rZmRHIn6RRYgZiL1XPJ2dnRsmZqelauyguUg50O1xWjyEk
         GxRamrWsCVOdIjRxrTvtW3u/jnu2kJnselvBkJfmSmd/a3ipeILALySo/z71Ciog34Nz
         64lA0PuIhmF35o4uRyAmf/IAfYoc5Mbp+amN4sGeD6cDvyzpybmDvkJZEUwXXTpZNjsy
         GQsg==
X-Forwarded-Encrypted: i=1; AL+hErHq7qx9M9vBa8TW3vYz5I/ZcdioSGcVC9YSgTBtmRy+obQEoxjxNjCTOUffgGRXejHQQAdWmdPv8n9/@vger.kernel.org
X-Gm-Message-State: AB4q+uH+dVZekF3HKPP9WAa/+7qguHdyKIL9EOsjWHY7uVHPXURSEdj/
	3zBd3bCJnB6K1jnANELThV0guPhOy/NPsAy/w32ik38pGoJTBpbYAvLOP2slXuvRAPeThbbStYl
	VeOZaIhndo0tTXdKdAWzljYCY/DZevMfe2ZJRYRvgSHKjiqtQmp6QobMNFUNXWXfU
X-Gm-Gg: AZFdTZfWsehGoyTEThjZGTDwfXzVPHFAV77BXLBMuyxDR0oFvaVY6cFx4lRlFVp6IjL
	QbCgKe9DCRPPySTW8eABooW3rMLGVIz8RzAy/p/xxsyOIFM7iWd34TcceyOecBYXsv0a/AY42Gc
	6PvTCwPYusDJt5HryX3G2wD9mufYXaZE0lIwGpb87T7c2U0xUlC+Y5rMf4XYsj+b0hvI7ny1usB
	D/3l4noU07lWmE3lsalyn0SuWE1HGDF05WaTGPLRXxhOhnffefO+OdX4vIW5Uq7ZciZB/FN9QYw
	bq7JwrMtOTeo8Uui78EFnQm3Y6kXPi0A8LnykLEFk98En+NEsYxZ2I8cmZESsrN5aEumScsPSVP
	E1/H4HAQunHJOZvxJaPiPZyd4OS7aAOTlzqa8INupFMcWCvNZVjc6BFVNxbUJAIIhatztXHMh0M
	BbjIq97aoNtElMhHH2
X-Received: by 2002:a17:902:d587:b0:2f5:626b:6fa0 with SMTP id d9443c01a7336-2f5626b7188mr24150955ad.12.1797579874942;
        Thu, 17 Dec 2026 23:44:34 -0800 (PST)
X-Received: by 2002:a17:902:d587:b0:2f5:626b:6fa0 with SMTP id d9443c01a7336-2f5626b7188mr24150765ad.12.1797579874481;
        Thu, 17 Dec 2026 23:44:34 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f54d44129esm33757075ad.59.2026.12.17.23.44.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:44:34 -0800 (PST)
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:43:51 +0800
Subject: [PATCH 1/3] dt-bindings: phy: qcom,sa8255p-dwmac-sgmii-phy: add
 SA8797P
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
Message-Id: <20261218-qcom-sgmii-scmi-sa8797p-v1-1-c16e2ca405b7@oss.qualcomm.com>
References: <20261218-qcom-sgmii-scmi-sa8797p-v1-0-c16e2ca405b7@oss.qualcomm.com>
In-Reply-To: <20261218-qcom-sgmii-scmi-sa8797p-v1-0-c16e2ca405b7@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        bartosz.golaszewski@oss.qualcomm.com,
        sagar.cheluvegowda@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        hongmei.xu@oss.qualcomm.com, Jichao Zhu <jichao.zhu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797579865; l=2777;
 i=jichao.zhu@oss.qualcomm.com; s=20261021; h=from:subject:message-id;
 bh=I7z4nhoMv+PMqYh63j5xRxc9prI2qZHg9jnmw0aYa3U=;
 b=f37e6Yxm+wKENCqKpen96PGtlD1kZtGEExaXm026dI4IpL2rjTGhT+67tlap5XWtHyIi1q4As
 VVRV3FOdYZMBPrNlOR3NH3ctcWJh2KClTD6+tuL/kNrsIHfAbEm9G5K
X-Developer-Key: i=jichao.zhu@oss.qualcomm.com; a=ed25519;
 pk=1s8jEyvQad1T6Qyynddcck8l8aRFphzV1wjxMOmG4NE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMCBTYWx0ZWRfX01kG36UI/+oJ
 LGKbqDA19q+WE3Y8XNysDmOYMgbgjxJi391Xr5VOREuvCJvWZPrA+8kE8SzqUjmyPXmbxEIkA5P
 LvUQLrNy02moxzoDnObg05ACg4FMouhccg39Tq+6rkXr21+XQSwLjmUVxNfWFPFsNCuaZHgoya3
 EFP+5/Ngi9HAXskLg51sx0wxaIB+d4UWDmpmFc4cO+T+4piKmcWIRAMQL+12+T9MsRyLEhkCYsS
 tRyoC53nx3MKG4TqjLs4HIz7SOqbDWgfqtMg3n1T6p44Qkrl/b5T1ye56nKGdyDpB7upPZF+Sjq
 GM+S8o+N1ZDlv6WrJQG4+/uMI31iL/wepWmrUdkod2iwPndQ/iP6NjHU/DZURUi98x8PoruKr5g
 un5hxS+qKsblShj/KOw1UA54NYpPpupfFubTuL9vJJXXrSrgYgOE+pel0xcO3ZYvJs5PUP1w66J
 jpjV/oJeS1rFUf1Segw==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b24e463 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=cEEe8-twDia8o9xtgNsA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: BPMLMw8ihHlMp7P1DlVl0M9L-bnPSXWe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMCBTYWx0ZWRfX/nvfAGry17iX
 o9S55fV35SJti4cYHEx5oi1ndmjmZYbADTdrx5ICKCu0I1kTRnz0xzaQaxZLFnHSXHrX7Z5M5T1
 0QmsMpiLi14mef5BJMEqgE1opBDTGTo=
X-Proofpoint-GUID: BPMLMw8ihHlMp7P1DlVl0M9L-bnPSXWe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180030

SA8797P has a firmware-managed SerDes PHY like SA8255P, but it supports
different interface modes and its firmware exposes two performance
domains: one used only by 5GBASE-R and one used by the other modes. It
is not compatible with SA8255P, so add a separate compatible.

Add the SA8797P compatible to the existing binding. Require both
domains and their names on SA8797P, and keep a single unnamed domain
on SA8255P.

Signed-off-by: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
---
 .../bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml | 45 ++++++++++++++++++++--
 1 file changed, 42 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml
index 4cbf1c271440..e98a959f8676 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml
@@ -11,18 +11,30 @@ maintainers:
 
 description:
   The SerDes PHY sits between the MAC and the external PHY and provides
-  separate Rx Tx lines.
+  separate Rx Tx lines. On SA8797P the SerDes has two performance domains,
+  one used only by 5GBASE-R and one used by every other interface mode.
 
 properties:
   compatible:
-    const: qcom,sa8255p-dwmac-sgmii-phy
+    enum:
+      - qcom,sa8255p-dwmac-sgmii-phy
+      - qcom,sa8797p-dwmac-sgmii-phy
 
   reg:
     items:
       - description: serdes
 
   power-domains:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: SerDes performance domain, used by all interface modes
+          except 5GBASE-R
+      - description: 5G SerDes performance domain, used by 5GBASE-R
+
+  power-domain-names:
+    items:
+      - const: serdes
+      - const: serdes-5g
 
   "#phy-cells":
     const: 0
@@ -33,6 +45,24 @@ required:
   - "#phy-cells"
   - power-domains
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,sa8797p-dwmac-sgmii-phy
+    then:
+      properties:
+        power-domains:
+          minItems: 2
+      required:
+        - power-domain-names
+    else:
+      properties:
+        power-domains:
+          maxItems: 1
+        power-domain-names: false
+
 additionalProperties: false
 
 examples:
@@ -43,3 +73,12 @@ examples:
         #phy-cells = <0>;
         power-domains = <&scmi7_dvfs 0>;
     };
+
+  - |
+    phy@88f8000 {
+        compatible = "qcom,sa8797p-dwmac-sgmii-phy";
+        reg = <0x088f8000 0xe10>;
+        #phy-cells = <0>;
+        power-domains = <&scmi_perf 0>, <&scmi_perf 1>;
+        power-domain-names = "serdes", "serdes-5g";
+    };

-- 
2.34.1

