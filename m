Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621834;
	b=wzYFX7c4+veQ9TRmXPIRLCuZJZRhLyjHD/OMk6LL3DgElacammevPaT1927BDM55xFjy
	 kB3rtraGrHs+G0WIPqnompRJgZUEMAJCL5UoCx4obj118rI4ZFtO78g/0hsAxj1+asYla
	 yG/g5k0V+/lh26H9/8xl/sCOWzvMITElxx8GCo4zPUaO4Cc1WoerJKwi4BUnWb8KUK2Rn
	 FwqQqY1cUqdZXPEZcubIVc2Uzl4do/T+Ms1eQidw9nznScwUbJz2sWDUeKQxjWzTpF4zC
	 1IQmeNWe0PsLI884CZfkwcXCLQvyUwErBs7DbR2z7f3YtJ6GgRGD0+YkjNcsm+e/fDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621834;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GvUp3rTSDezR1nkM4rN9yAPnz33fzUCvWQwJXQSbuSE=;
	b=j3wCU/4MDTf59kH3oPyD3COsHNurfA79PXoOfLsfV0bZvOVTy9uQW1jHJv7MInJct3GW
	 +YcXN6cEmPh0AzYL/2Hvsl9xOaLIg5egmgmlZw+RWQSRHwIISDztNioC8RYasgkuvnzuH
	 ing+ExeJ6//aXq/y3PHFQdoXzI4gxBtp5r1ivuIncPZPqjrr91DK0IF5i5O76bpfWPLv/
	 egGGiE45wi6w9aaZM+I0eHA4/0B7HcbdVYD+UnhJhVxr9fHjJe02DSUqDRr4iUYMFuhHc
	 anL3+XI4De1LaxzpTnhQdkP3ETGOkqGsj7tiO7nP2SXqAfELDI3CCA8Q+cRc5hHr5AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mzpNTPoS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OpW07Qx0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C85606A685
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:10:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86C85606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mzpNTPoS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OpW07Qx0
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6aBJB1325257
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:10:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GvUp3rTSDezR1nkM4rN9yAPnz33fzUCvWQwJXQSbuSE=; b=mzpNTPoSHOLR+q5M
	07XM1jiSPC0umaCtE1jBYB70zCbiHc39KVZPfggFGb5WnoFpw7SjP4FBAOU9Nmi3
	dVeK77AfTHPRw2BgkbQm/K05Dgcr8lDxmKDUoj+b0qUPBROzr1Oik/H1scPJBOwk
	XSXhTVONp4RppWmxfe4EQxmbbqpC7cd3a02N62vLkAj93YvWnYwN+C0eKa8aDA1a
	5puMoSFfo85zm4q3sbUlLszyqwxeMne84LT+Lshn7lzeLsJY4D5aTB7nUxd08cO0
	J77vsBTqTUe34oCLhiO08ppOz+XU0sAO479EagLOjdAGXMtl8wEozei0Ehqg0XqJ
	Vg3rxw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnm26cf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:10:32 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f731a544d6so102036525ad.2
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 01:10:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798621831; x=1799226631; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GvUp3rTSDezR1nkM4rN9yAPnz33fzUCvWQwJXQSbuSE=;
        b=OpW07Qx0dh93hi0D09UMgRQQypocn4xK+5O2/za93fBnJcFQG6RTYUlp2T/d9OHuBt
         sFOi43eoWwhDB1zssf0DFaLRlYlWMXCuzMQ/lNuuvlu7B3x1NmiO09lXpEgF6fTIRm3O
         Ed28vMV6Qop9uaJjgHb48jsrZ9zydleOaiFSQISzx68O0XIRcNwcJyBW1lGaq1vTPrJc
         3DV4v8YJecwTTqSz3x5LPbB1UVyq4MP1MmRs6J/g73ZxoaNqroYgtVNJ6APJty9uGDAZ
         F40JAgDM1alpxfk++nA95GjUM1c58/HiM2SIVMrWg7jRKMfsi01AkDzbeSASa/Pd33zn
         O7WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621831; x=1799226631;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GvUp3rTSDezR1nkM4rN9yAPnz33fzUCvWQwJXQSbuSE=;
        b=PwEdv1K0jvQT+Zij0YLlp4GUetLss4Z/66BmhLWHSdQY+Eg8Sejq9VVPLG5Y5lvhlx
         6boJBU8hR9M9H3z4GLUkpAc/Gr+/VL2ihxtT3h1njl/6kpMLE9cjKkw2u8utzbFyl4fZ
         05oVW9cELQlpEvZM68LrEq3e3G1PCsWkl/8Vgz+V7aai6VVSY84zfgYfY8oiBl2rXAf9
         N9oqQcead/ew/LJ3v8SH1AADjzXyQ+WMenVmgUmCTL6FtcbNBQbm40H0AQ3Jyvgg+QhZ
         bHoQHeT6VBCsF6HuUMnkG1T/FDFqgUTOzmD8pEGcpqZdTlH5ddyJqlzCydS9LxGIgVJ3
         pwoA==
X-Forwarded-Encrypted: i=1; AL+hErGPhJuwHcii1UXP7Y4HXuuRgY1k2p7DeQ3rfWVWddkSCzuCOcULHUhpjyvtuH1gDrjsLrlSwIm/DmFI@vger.kernel.org
X-Gm-Message-State: AB4q+uHpVnvCEpjzuFQRoaO0qkIRol3C4P0n86HKBOKCkThHYlDnqERI
	o+CPxYoHR+scnGMzq1xZHPHRcI5rrHj/xI/+2zfidKiQ8yBM1w4Gq205SWQLhyLc+dwncOakNKu
	2RC04lm9pZF0NkBrvsiQnQiMDN8fTNVgXgJC1rLGCd5aeL0u+saCbzffdQU2BrfqM
X-Gm-Gg: AZFdTZes8OfVyuTcBbdFZftwKIhPEuTwB2EfWZwWwi81yyAOEBh1sbgcS3UbR/hewpp
	tFGPzsLbN8dc/K7WIQLhghPW/yBkq3R5E31t/CNZGE4FUBm8sCPQK3BSvL3/irS9MDfoE5G/m2h
	iecpfAxjTYBbTaMrLkzzDR2gUdEZRt7TVfrAGYKAKOdhgt23gSY/r9er1crw8+O3RwnnZx7C0w4
	XOTq/iEv+RcDZTItah4lB4aIlIHazk36HjwNnpVesnbGDGtmOLzjevwGKnnPS7O46frOV9SGGSL
	v3eE112T8bYRP2gjLuyvLUpZhmhMixdZ8VXi+UHaHUZDfThj/Y4VIU+M4HmCvav4IM0C4M99nqj
	XC1OyTmuyvuhZHzKmLkTyCLpJWLxGIiCaeHqqHv91aJ9S6bba0e6szfhG69togzGgg+NU9pkoUb
	Ggtk+uLvcRv57x0A==
X-Received: by 2002:a17:903:948:b0:2e2:c283:354f with SMTP id d9443c01a7336-2f772320604mr204260675ad.28.1798621831520;
        Wed, 30 Dec 2026 01:10:31 -0800 (PST)
X-Received: by 2002:a17:903:948:b0:2e2:c283:354f with SMTP id d9443c01a7336-2f772320604mr204260415ad.28.1798621831000;
        Wed, 30 Dec 2026 01:10:31 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f71c35eb42sm207331365ad.38.2026.12.30.01.10.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:10:30 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:39:48 +0530
Subject: [PATCH v11 6/8] dt-bindings: mfd: pm8008: Make interrupts optional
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
Message-Id: <20261230-pm8010_i2c_support-v11-6-39427d57d98d@oss.qualcomm.com>
References: <20261230-pm8010_i2c_support-v11-0-39427d57d98d@oss.qualcomm.com>
In-Reply-To: <20261230-pm8010_i2c_support-v11-0-39427d57d98d@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798621793; l=2913;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=naORB7y5N81D9+FUYSOuQXXBrCiRddRCiwiJYH1wIi8=;
 b=aXPm26OGJn/AGORP7PNyCVHtNmurM+3JhJk34RBvFkgEnq4lCLNuHeBqhNiNC7j2BvFhQuf7Z
 ns+H/A+CZPACPTxwL8QcQk3WP3ng2H9IXO8L/gXRhO2/PVPWLjdrRmD
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfXwT8AZCVb07E+
 vyb4faUcNEkFJTI4svT23myusfnDcuEKvXqWdDjWMVDcyudkXOlc9dcAUlUn28SDFi+GnpAixoA
 uS+yCfFMzvKilzOQKoQ46WE4sB+XLxk=
X-Proofpoint-ORIG-GUID: MDzupc_JYfaW95nLODSyVG3WJPeXDUC7
X-Authority-Analysis: v=2.4 cv=WNDqzXsR c=1 sm=1 tr=0 ts=6b34ca88 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=4cxIWt7mJY01c5oq_VAA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: MDzupc_JYfaW95nLODSyVG3WJPeXDUC7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX6jYSXrgLjrBc
 39EEKVbO7POgA+dGVWMIVGfrYWsrTEvLgRpvKj0FCYyi4vqFGu3duQN5oAmgwzEo0JLnYIy3A1G
 952fY/IBsLuztEZaLZgC0yPi8hVufZLQr5pOeE97HQwRTczBhVvM1/fJVO/oDytKfurZy2C9eW4
 eCQ5f3Gx3tWzpd1eawBJ1OEOy5o40ZY0cOMV634X2AJTdrf3uBgVAc/M/McDVuC8pKL/Q8Cn/hH
 Y/86xw/b2mfmxCgz5AyF6n2bsWdSjs4dbikKVzhTwtlA0+fe8BCshqxAbri0uvu+vseJX+zbYYL
 i/9fh3HZgs/64Mwz8dVE0HuI/ofHrEkaB8rldmeu6nJ2ipt91uJZrmaWyAbfxofgk3HQlx5UyTI
 cwF4xVlpjBxlS86UquhGj3WZE6FDj95rqZqKPNCX+VY8GiUUiCAwSOJLHJD7HOEIsocjE/fd3Wv
 0Z20s9mGSVngSBp6Leg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 priorityscore=1501 suspectscore=0 impostorscore=0
 phishscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300034

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Some designs integrate the PMIC with the interrupt pin left
unconnected, deliberately. That of course compromises some
functionality, but the core function of programming the voltage
regulators remains there.

On this PMIC, all internal fault and alarm sources (UVLO, OVLO,
over-temp, LDO OCP, temp alarm) are combined into one signal and
driven out on a GPIO pin. That signal only works once it lands on a
real interrupt input elsewhere, such as an MSM GPIO or a peer PMIC's
GPIO, which is what the node's 'interrupts' property describes.

The same sources are also what 'interrupt-controller' and
'#interrupt-cells' let this node report to its own children, such as
the qpnp-temp-alarm MFD cell. So 'interrupts' and
'interrupt-controller' only make sense together: a node needs both,
or neither. Use an allOf: if/then/else to require 'interrupts' when
'interrupt-controller' is present, and disallow both when it's not,
so a node without 'interrupt-controller' can't still declare
'#interrupt-cells' and pass dtbs_check.

The 'then' branch only needs to require 'interrupts': the common
interrupt-controller.yaml meta-schema already requires
'#interrupt-cells' whenever 'interrupt-controller' is present, and
dtschema already treats a required 'interrupts' as satisfied by
'interrupts-extended' too, matching the existing in-tree qcom,pm8008
users, which all use 'interrupts-extended'.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 19db1cec4621..4354cf8843ed 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -113,7 +113,6 @@ properties:
 required:
   - compatible
   - reg
-  - interrupts
   - vdd-l1-l2-supply
   - vdd-l3-l4-supply
   - vdd-l5-supply
@@ -122,8 +121,6 @@ required:
   - gpio-controller
   - "#gpio-cells"
   - gpio-ranges
-  - interrupt-controller
-  - "#interrupt-cells"
   - "#thermal-sensor-cells"
 
 allOf:
@@ -141,6 +138,17 @@ allOf:
                 regulator-allowed-modes: false
                 regulator-initial-mode: false
 
+  - if:
+      required:
+        - interrupt-controller
+    then:
+      required:
+        - interrupts
+    else:
+      properties:
+        interrupts: false
+        "#interrupt-cells": false
+
 additionalProperties: false
 
 examples:

-- 
2.43.0

