Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613145;
	b=5Q3GYtSFZVm/AgSwdFk1wYmgwqxwgQFyjQ6cacXC4w/randQW0V/EYT4HX6Vo7ZCr/pe
	 8hQLUS/lpSvfvYgnp19cy1525ypTyoD0z4YlJBiKm5vzzOPEttzEdsCSSv/hST/x2R6wA
	 fcOU28tp7zUqYoQFv9c+qNdombuibuehQyQLZP/s74UuiByiI+ucW0rGPSAVrA0nmWmGv
	 GpODs+Xgig93fTSnTb8GahyDI+8eCANCx+NS0a6TljGhRQXm7/v81kuon48IenO8hJh5z
	 LrZt5kCeABF4Mb1jSFrU70RTw+xIFZXituHm2Qw6tCFo6KKgbSkzOkl6HfDc9oNEaAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613145;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UPtZHEk2AlsNB0KUFcSCPmRvp4nS5GuNPCen9X9JHvs=;
	b=aLojF0TsHrsesSUsOX2x1DwPcqkR3VlEN6ig3nyX73lx4ZAHCXtYvKXJES+dzJ8gADGg
	 dIIHM06dyelsHIdjL6dApM5Lytv0FQRQoQ4dFh/OhfPG4XU6Bvkl6LCQUNyybYtVG9L44
	 oj7baa2oXJbuyatU5VMBvPSg3xe98xmL4wGCYGvjInZInIBTl3xg2NH2PkPBSSjwrSJ1Z
	 6kiuSWWDzrWqSMUxeyS7xEcsWOeGN6iMe8F/sYnNtEncssdAyfcHiybLC7oFJS7R1tIj0
	 NeGoEChBCHNwHOAORMSP+wdLsdtv0eYYgBTivXy/GaAQPKpJHHq6Fo2WSe1kX6zG8mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BtoRUmUF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cytBVedP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFE0E606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:45:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFE0E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BtoRUmUF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cytBVedP
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6a2TP339719
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:45:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UPtZHEk2AlsNB0KUFcSCPmRvp4nS5GuNPCen9X9JHvs=; b=BtoRUmUFlIKQxyUj
	mlIKQy+mIVCMOTZ3QAiIaoUFtuDks1eGLiyEW1exkeEBKksX6pxwmldFy9m6bKUz
	yREmpQUtfEaxCDqx294Araie/BSy31o9MXbODIzkCQ3o7fWw4Zid/OA9u3PzsLns
	DwTEMpIDbUlvQ/q5/pzHeZ2g9GfGrSotsM3rMvkH35+f/Bh+/WiiuX5S9RdZT2a3
	V/UfMUlslDx8e5ZJWDdIQSXWKly7s0+0s/z1bSorwE7fihsuMK7d03JWsC0Wm0ez
	g/K9BFSSREtY5Ti7jhWDReozPWD6M2ZhF+HiHIpaLcD1Td9CI1mLHGTatbrxHry1
	vZ3wgw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnp9rbk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:45:43 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bbcb19c339so6543716a91.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 22:45:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798613143; x=1799217943; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UPtZHEk2AlsNB0KUFcSCPmRvp4nS5GuNPCen9X9JHvs=;
        b=cytBVedPY0fkXX+jTENaM0Sc+AMPwCrUw8aXCB1Ihi37aOwI4VNHytQkSHMdKc4gZ7
         80kLsEiPfe0Wx2FP4us/0CFJTvHk5gcdkLAKpaAY8ItEGn3+Fi9u3qRei7P8STWU76Mv
         xFKe1yW20lU8yw7gugVYqI6OseBJwZjxNUmtes368ScDTP8+i7lh64kpFNFGHrXf/xbr
         ZDi+s33e6uWkYMBtDGG809iyYTNh0L3RpQbL6Eh/49D6joOFHp4j4NOn2U74JZhcZqdg
         Etl1IkPgg+KC/DoOIwnGtCHZorTmi+lJRe66TR4sVsvmjN0jmxuQOc4ZtHiRjKHhjo6W
         HaVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798613143; x=1799217943;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UPtZHEk2AlsNB0KUFcSCPmRvp4nS5GuNPCen9X9JHvs=;
        b=ENQAaTYw2wPvS2cii7Is1zjmHWXAVTkowqINK4141AT4jl003UVjgv9N5NHRgbICQK
         OK2w6BlYDH/W7jG0vtMdMnHgnV/iSC6yWzaANoBTK178tCHE5nAfJqEsKovR6Xepfx+K
         3DKAVIeynSyOP6TFV2KatVdcfDsMwAQUjn92kK6hBOxQIMPe3emJNeqnKWcVlsnzpNZy
         9ETlESSXqOv5s28BxJYM86ejnSIP/oCxR0JGLR3yQtwZH8dWAoxfwsnjsLwkJrDN5iLF
         8xbajgQlLrZuUM59xE0+AWWLBCkYyhOjpUfaqwz/0xHyBUf4v1B2B9z/O0PQiHn7BZ4E
         R/aw==
X-Forwarded-Encrypted: i=1; AL+hErESAiQiokr/gQr2VQLxqqTuCckHJ+2utEYd07PNBgBoceBIV9FehZFgCqSsV6iculCtgMSrbiAVJbAN@vger.kernel.org
X-Gm-Message-State: AB4q+uHr5Y+9hsaCTOr0ERQEpfEfpNcIHX3QS8Gfi+HTT//NsKuk5GNA
	A6BrFxsoD65J3wEHlUuRPw9IEZq6AmuLqihpFZwVN7ashQ0C9kz9fUwnV5fx25IyuyQXweh2q4x
	+SbxR8F6mR+j+njlICdyDt4xyxJEza1WjwIpmMCXXoXNAYNG5t6sbzs2GPKVIDIHV
X-Gm-Gg: AZFdTZd4xtGI/G9uDJNk2xRcGDixd8/nNjR7zFTbe5pEOoCbVUS11UCLVZCQrw1TTxf
	BiVdupkACh9zeVBT6Lj8F34rsi94o/9pDawYto0jfzzI/1zug+mo3/77sJukGWGqJUy06xEb9+Z
	k6wmKGFVW3r+TcEsFh+WqY2bZ4mqHiDYZC1nTT7jZ6DN56nC2GIBA9ZzqDHICVYVXnQLFKB7Lnf
	mTFIE0YMlglxoN0eV91+gUs+vNwE4WhIM2wm6rVEVulAbq3g3NFpSB/TTK8I3YA3zsvcvRuDDUD
	9E49jhHTTKu9B/3nezoKbzY1yiJrzpOopxDYdc8uiO3WISqi1BkQFSjeQb611tqD/nSsBSwpOTT
	Bnhbmx807ZYiQr10ory95XmEPd9yW2JwOsVO27gniY6dKIVRX8uq4fJCnYtA7gBs8BiD+C2cbKc
	p+cjn78W0FbPj+10cfkcA=
X-Received: by 2002:a17:902:e805:b0:2f7:163f:e4c9 with SMTP id d9443c01a7336-2f7722cca5bmr219069445ad.32.1798613143114;
        Tue, 29 Dec 2026 22:45:43 -0800 (PST)
X-Received: by 2002:a17:902:e805:b0:2f7:163f:e4c9 with SMTP id d9443c01a7336-2f7722cca5bmr219069285ad.32.1798613142630;
        Tue, 29 Dec 2026 22:45:42 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f776db4c6bsm168282515ad.44.2026.12.29.22.45.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:45:42 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 12:15:30 +0530
Subject: [PATCH v3 1/2] dt-bindings: display: panel: Add Novatek NT37802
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
Message-Id: <20261230-jshekhar-nt37802-v3-1-4dd8e67520a8@oss.qualcomm.com>
References: <20261230-jshekhar-nt37802-v3-0-4dd8e67520a8@oss.qualcomm.com>
In-Reply-To: <20261230-jshekhar-nt37802-v3-0-4dd8e67520a8@oss.qualcomm.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jayant Shekhar <jshekhar@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798613132; l=2780;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=dB9IBb6B35eiudQ1RbNUyGtbIWcN1TpVxFZExaQbgR8=;
 b=N/yh8NyLpNWOfSe3hV+3zfMOvpvvuoYonK8eceKynfn+9IC891tYpULlac1Xo+3qV6wPZYXpg
 SSuWnxDahsAB848fZ4SKlarVZCKe8zAqlOlEosMAyvk4uLy6QW2TBe8
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNiBTYWx0ZWRfX38nRlPILMPSp
 K5vGFr3eZxO+g3lnk52WA1unwpoozMLpNWl9gYc5EGFlS3xcPZoqPjjSzkwV28dJdEHa5lhw21G
 cRZr8XItcXUmIrpk2zT/N4zzaLouzIs=
X-Proofpoint-ORIG-GUID: kvFAD4sw3iY7ooPrRh5DGYc-pN2N2tVV
X-Authority-Analysis: v=2.4 cv=a/SlZkSF c=1 sm=1 tr=0 ts=6b34a897 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=4LWvrIubDFmFlJ2n6vYA:9
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNiBTYWx0ZWRfX1EEZapYg0uNP
 VMctSjM/JdA53gVcjO1Njbh7qbocXBP1LYtPtPsldOUTmR3AIf06sXxB5vOJKJrmOd70nFainn+
 qMUaYqJFuthq/qqMC7ODv4i7s6D+bi8mVG8H/jYXbOkilF6XcJlLyL5yPFMIiMoB+jk5Rgo0y1K
 D8N49lfN8KW82zXdOJe/3n1DILyY4eM6Cgl3hsDp+Lg0MsMToKmjXKKOfjFN7KbIQz5qtYrt2Qr
 ikeVC0wLdDPhdeJGQlMpGL0c2PMl9O1iri7Du9E/Rax38btevEDxBEwPLVWEZbCl2R5cPmIS5ka
 a/5Ja0srQb66ZYe0qjVHBDzt73U6TSfL7SQeoEHZmdflszIkj+aOBPzlE9768Bb1JeuV3BcSpCe
 8SquJTwErjQAxWaiL7yfYiBeyYEc2wk8Yfu0ia914bBfHQ46y5zXfnMATglKAjYPku/tNMKrmBI
 6ZzRwtIExFAHTG95YHg==
X-Proofpoint-GUID: kvFAD4sw3iY7ooPrRh5DGYc-pN2N2tVV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 phishscore=0 spamscore=0
 priorityscore=1501 lowpriorityscore=0 malwarescore=0 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300026

Document the Novatek NT37802 AMOLED DSI command-mode panel.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 .../bindings/display/panel/novatek,nt37801.yaml    | 49 ++++++++++++++++++++--
 1 file changed, 45 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/panel/novatek,nt37801.yaml b/Documentation/devicetree/bindings/display/panel/novatek,nt37801.yaml
index ff7afe5467b6..571bc5887877 100644
--- a/Documentation/devicetree/bindings/display/panel/novatek,nt37801.yaml
+++ b/Documentation/devicetree/bindings/display/panel/novatek,nt37801.yaml
@@ -4,26 +4,30 @@
 $id: http://devicetree.org/schemas/display/panel/novatek,nt37801.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Novatek NT37801 AMOLED DSI Panel
+title: Novatek NT37801 and NT37802 AMOLED DSI Panels
 
 maintainers:
   - Krzysztof Kozlowski <krzk@kernel.org>
 
 description:
-  Naming is inconclusive and different sources claim this is either Novatek
-  NT37801 or NT37810 AMOLED DSI Panel.
+  Naming is inconclusive and different sources claim the NT37801 panel is
+  either Novatek NT37801 or NT37810. The NT37802 panel uses the same common
+  DSI interface and regulator supplies, and additionally requires EXVDD.
 
 allOf:
   - $ref: panel-common.yaml#
 
 properties:
   compatible:
-    const: novatek,nt37801
+    enum:
+      - novatek,nt37801
+      - novatek,nt37802
 
   reg:
     maxItems: 1
     description: DSI virtual channel
 
+  exvdd-supply: true
   vci-supply: true
   vdd-supply: true
   vddio-supply: true
@@ -40,6 +44,18 @@ required:
 
 additionalProperties: false
 
+if:
+  properties:
+    compatible:
+      contains:
+        const: novatek,nt37802
+then:
+  required:
+    - exvdd-supply
+else:
+  properties:
+    exvdd-supply: false
+
 examples:
   - |
     #include <dt-bindings/gpio/gpio.h>
@@ -58,6 +74,31 @@ examples:
 
             reset-gpios = <&tlmm 98 GPIO_ACTIVE_LOW>;
 
+            port {
+                endpoint {
+                    remote-endpoint = <&dsi0_out>;
+                };
+            };
+        };
+    };
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    dsi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        panel@0 {
+            compatible = "novatek,nt37802";
+            reg = <0>;
+
+            vci-supply = <&vreg_l13b_3p0>;
+            vdd-supply = <&vreg_l11b_1p2>;
+            vddio-supply = <&vreg_l12b_1p8>;
+            exvdd-supply = <&display_panel_vdd>;
+
+            reset-gpios = <&tlmm 210 GPIO_ACTIVE_LOW>;
+
             port {
                 endpoint {
                     remote-endpoint = <&dsi0_out>;

-- 
2.43.0

