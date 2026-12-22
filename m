Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937123;
	b=fwzkIgl0Bo7kp+UFnA/zawOvSmN9Ni8fY5JOkNLBh4FV5/fzfw2emAh6duxVRVQARdoC
	 k3dHpWhzwnCAdAnoNxch2tPFzB3WYjv26SK3Z0GMwvfVOjaQzNOf52jN0nkCcDaX56/NB
	 SL9Z6fR4odKqHzbWpfBIuIt74T8lhSfDAopKiz5Nhfv+8zy8qIWPARg6iLPey2/6mXtZW
	 +Lq2zyAdND6I5CfZBZbQz/MiWPQ5j7k/voHo2jvz/0EZ69KIQIK4L78bcsaAKOv+7zyez
	 DmsOdwChgQiBFPYb6xkhnnFGyxuVJvKv7VBmrrCoCqhAQMW2ocWuJqYvAPbsYym3YaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937123;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ablr5FAs//4VmLDa2TgKyKXIM6rDvO38vCrG6VZ/sYo=;
	b=RGylbdLNh1GwSaDzg/GjHp30oh2OSeMK175oQz87ZGaBvfbU3iv/cB9+R55Rbu7eNWwB
	 IIjNRh05udishhNj4RqjuPnKyg+Z9fWJZGh0cwSfnZHPfrDrqFw96CP8gQE8Z/fuPnT5g
	 84B0xtYuhwAGKNAmn6tYSfeKjHwEK/RKy2L/WlOJPVU5qTONOdOgP4zsYHGFao0BMV0Op
	 fKUQfKGyHiMtRoTFO7OQsPUUoqCs+AeOaoE8gBByaT+xGj0sSM3yV8vlgcCMlJ7u6xnTw
	 fZDd6K/Nixj4kWYNaGfl1riSGpTmWhapytXkGAepKhRGqhtpFASc9HtfyDaFZlbsolg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g6MB24iu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gomH3GKb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3231D606A334
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 10:58:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3231D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g6MB24iu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gomH3GKb
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BlGZ2187583
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 10:58:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ablr5FAs//4VmLDa2TgKyKXIM6rDvO38vCrG6VZ/sYo=; b=g6MB24iuYUfg9S0/
	p3aEMGAxOZJTp2pMles+6UNiWnhobZ8i8m3/dkhJNTy77OqnOUpbgyBGj++s7h/e
	FfmfVqXjw7IGXOSBuZgRss4lo1E15rvVB7JqAh+LX1j4dOvJzt8bmTjvFdPs3g6B
	vgtz0/BTNh7gkBiMS0F6s7rtEfovzJzAJ0BjKnLMdEJ7c4972wuN1GxnRD8TPkGv
	5NSRqYwTiHW9QWIshKPbYiaEjglHiktvz1A8caFZZArrUoRw+70ukA4IDRA9VJpD
	gDyGq1DAFfOpM5QTzvb+j0Z9B2cLP72A8sadjuyUSA1HSnCgxmPRmIkeXxXhyTsj
	tO0lQQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpc40bfd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 10:58:41 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f596583959so6835855ad.2
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 02:58:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797937121; x=1798541921; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ablr5FAs//4VmLDa2TgKyKXIM6rDvO38vCrG6VZ/sYo=;
        b=gomH3GKbyNdnn1YIXtJU1iMLLNwsxkkU3f0xQRto3xA0Xvf4+WokZPBCwHkZ6sSz1a
         IUBIJuJlEQTKg/bjkndTvpiv8J2pMpUW6fMlIO1Hf9XyO5AAFwudrtQGTJLEq9FSJbQe
         5nWi82nJPlUF744jJIzCiMhnxNfJzUUOvo41v7I/UqVkUOh38Rw+TMaACp1DvJLL/y81
         EHO3bVM/MjtGOGip5lMPumdAP1ACzWQ+KkFMiiQwOc7aNTE1kmxgJIU73xKAUwMVRgm7
         65rpIdL13wFPTO7znU3UWLPI8SnU7OoYhJXK2fthbwmaybx94uCL2gB+zGN9xMW9JcC9
         5JOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797937121; x=1798541921;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ablr5FAs//4VmLDa2TgKyKXIM6rDvO38vCrG6VZ/sYo=;
        b=DE797JiY9wJMoWnPIA+1q+bmbANbm3FOyeFNUozOLi3qcSddrNzB0g9vrKhKzUMD6p
         rI+BEkXWVs9yERWcPUW1z74pq9sX12sJHQCSrKM0l5HBoK1qom3WWeKLf8SKsg2RVsqr
         9jkPd5qBiKPksz4Zo/1Cv8+26Mlm7AkeeEJFyemqcIeTH6j6JHPhuCMdK7rY7nmMQczB
         N3WOHAfKf/93bYcJp/8Fj1Ljf3crWZJ4ksrvOu+wiIQktM5cQqy0/T/ptgJbbHoGWxzF
         TdJY/PkgdSuePGZAT03yF9Yoa+eP2ndaEeVck0iX3VZxiMrCJtPmnWnf9Axo5JNlUBR0
         +M8Q==
X-Forwarded-Encrypted: i=1; AL+hErGyPG8xUwwwXEjTMwEs82qIn8ToYs5szLJjfCCIzqjwGX3rtRS9txS1flv0Z2eRKJP9JNSVPEHcHxAa@vger.kernel.org
X-Gm-Message-State: AB4q+uFjGrT/5H4HklHPjUzShrUrhpUtwur+yCdYYUzY2zJ5pi65TnBe
	eLkasZwfAxSzg9Xa5pWdV00Hd6c+O/jIAofxBlfEoECdkh94VSevoIK1Ra6/Ze/GS8cD45yIBSl
	fpno48QUJ89NkyjD/XkbmR8Wj9n0Ydenps18NafUoMStUZD2hvNj1+PNzgEQr914N
X-Gm-Gg: AZFdTZf0It5bkGaXswKSif3DVMAjmOyPLI2JwjxCk9wnpJNLoUSuDDetATwGdjLpKLw
	8egO0LRwROzJcHDiYDaBn7EuD+VdGrQTvHCJ1GGrFOD+YZTr/cQ8Khf42gb1RGXH70TdPZ86AWS
	Tilb4XIJkrKjWRgzXDczE5v4yZ1SFe3k46mgO2LZH1ScR0fEtC59PhqclxeMNG078A2/ohRb2Gv
	dGcU7BcSfeyqXxLnENjkO1qIepmNRbMyOyJmxtIzqm/GqYeE+Ele9guEKraGdSHSyd8CPQTgzOY
	/1H5CfzJ95TDRmT4ZqiV2V76Rucgozp6iGFMQ0YerJQVqgCsyszgvoEgp3yqtajZ/CE1G8HFt0c
	XjChF4B04exUFj9w9CJbZVl4PPPSRocYq9TuJVmqvPOpyKNERc+HvzNXYO1dm8J6f8U5Q/0cSCo
	Nazq4azyBhx63ibnvF
X-Received: by 2002:a17:902:d484:b0:2f4:98fd:922b with SMTP id d9443c01a7336-2f771d46757mr15369785ad.6.1797937120796;
        Tue, 22 Dec 2026 02:58:40 -0800 (PST)
X-Received: by 2002:a17:902:d484:b0:2f4:98fd:922b with SMTP id d9443c01a7336-2f771d46757mr15369435ad.6.1797937120232;
        Tue, 22 Dec 2026 02:58:40 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f746e6667esm36723925ad.62.2026.12.22.02.58.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:58:39 -0800 (PST)
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 18:58:16 +0800
Subject: [PATCH v3 1/3] dt-bindings: phy: qcom,sa8255p-dwmac-sgmii-phy: add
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
Message-Id: <20261222-qcom-sgmii-scmi-sa8797p-v3-1-eed7fbaed20a@oss.qualcomm.com>
References: <20261222-qcom-sgmii-scmi-sa8797p-v3-0-eed7fbaed20a@oss.qualcomm.com>
In-Reply-To: <20261222-qcom-sgmii-scmi-sa8797p-v3-0-eed7fbaed20a@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        bartosz.golaszewski@oss.qualcomm.com,
        sagar.cheluvegowda@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        hongmei.xu@oss.qualcomm.com, Jichao Zhu <jichao.zhu@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797937110; l=2850;
 i=jichao.zhu@oss.qualcomm.com; s=20261021; h=from:subject:message-id;
 bh=51ZJP0IO/uCd9+UqvsyiHYnkWjOzeb19Ix3ZbXq0ENw=;
 b=wEaftk3E+FJMrfZKqqk2bjBOydbC8ogS0WyMN1rm/0R6V/y2inXryyasvUrzryNlOfHT9Rns7
 wL5p1MoWfAvAyO3E2J2U3+g/Ynmwszd4q/bz/+6nqsAVecoT0gA+d06
X-Developer-Key: i=jichao.zhu@oss.qualcomm.com; a=ed25519;
 pk=1s8jEyvQad1T6Qyynddcck8l8aRFphzV1wjxMOmG4NE=
X-Proofpoint-GUID: cPvqZD9QLICIxCsc4WEI3V0rkKu9CjuY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyNyBTYWx0ZWRfXzTeC17j0wVQS
 0CUYY0fTyvqu1S6OlQsdw3bf34P8B5PsM3WN44fQznJdUiLk1yP/KHHewiSJqgcBzepWB4bZDbo
 7wPjXQgoUFQ2yRH+V5BhYTrnnjtnimzBLdo46GIA2f1lK6izBcCyCHKrgvt5FwGKIzmivMKwtkA
 6T2bWUdgT6p4pJ2BYHYgvGyX6EkQpPOVDUXyG3sZcjuR9qqrCsuVgTKFU7LKPq7HnQujKCxX1yN
 EvGaBa4y59PUaxltmZ/+1uUxfBbgywrcfjjInOcftPLBiWfdNJgV4EMQzlDVjxMVEGOlr8fqvwh
 hkS6xocxkaYzh6DKe13+g8iGSECdrojNWvLF5/c03/V0Trxv+brn/lRw5/d6vqSB1RjScGBq6rA
 U8RLBwS2osuZi0eCitx9pW1muf+pQiVRhgPPvkriRhqHrg25E9yWhvmavQIxD0d0We20p8dO2xa
 zCvbLNx9B0hLAtnY7dw==
X-Proofpoint-ORIG-GUID: cPvqZD9QLICIxCsc4WEI3V0rkKu9CjuY
X-Authority-Analysis: v=2.4 cv=Sd5i5fRu c=1 sm=1 tr=0 ts=6b2a57e1 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=cEEe8-twDia8o9xtgNsA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyNyBTYWx0ZWRfX6SRspgkW8hIe
 tV8uSoD7Ez/laNgVjA7C2BRJ/JOrqVxdyxkPgYnLeDbgQt1DnKirYeaayA/LMsICHORwt+LLlBx
 X4fPCHPCHhct5H8ZJGN3qZp2wzHGjoI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 bulkscore=0 adultscore=0 lowpriorityscore=0
 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220027

SA8797P has a firmware-managed SerDes PHY like SA8255P, but it supports
different interface modes and its firmware exposes two performance
domains: one used only by 5GBASE-R and one used by the other modes. It
is not compatible with SA8255P, so add a separate compatible.

Add the SA8797P compatible to the existing binding. Require both
domains and their names on SA8797P, and keep a single unnamed domain
on SA8255P.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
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

