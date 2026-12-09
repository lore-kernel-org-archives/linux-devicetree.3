Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808569;
	b=dC+r5GIxDA7ZKsXwvCDDwfadJHNICmmIOtkR0raYB188PAlL1DGgnCuRl3x5Sa2p8WMM
	 jCeBEII/8ZF05V7UBS4WaGo3kjHW0tM9SmJjSX4aAGMd/xOTK5SUxZZMD0SPNgryXvkJp
	 irMBdHPn55PwHcEwyWMZasNibrLvZOMLhuIswaOqfZ1O6TUhOgAwzyQ44L2IapmV3ewKb
	 aQr3ctKiRSBE+fInXTL8WIfhWHqzjjZF2TeSWsByElrVWLJFTFZFk573qyYpfWMhqfxq8
	 U3sJG8s41q6yVXpVKSyEN+mbBFutQKyv3o+VrrjPqRDzQwSYnn/mRPXqRMDd03P3Nzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808569;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iVLRVM2osefunzKyjZakgRnK59M9eBgj0T0QdnXrQhA=;
	b=RvMy4i2UOEwKLN9e1weV3V5S4Ko3CzUOGk70K0dNNboM8nohd6v/JM4kMsPcj6e+V7Pv
	 ORXJz6+sa6PwS18sI8dqHdKDoM7jXJ8wHyrtENhvXOIWxFwtuqUqgJnnkvFIDyNOqmq0T
	 bJjYDXic66zOunKpJWl8ND3nuitfhjRxrNrRgJ+UYqzBVbX29LYa2P9UPJy8vy5nocr3X
	 OEFPGLhRZ1WYV3zkN3lK4XuGzgqBB+SjOa0hoqCvl1vzeGzxtcAMa7II9hfZXRE3Ogx95
	 J9BYfIqFJK6V5Zatt55BIjhKtAhB2+AW6ev4gO+2PiOA845i7fKeBjz2uVuyknEc0lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ofVr/DIL";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ITj8nHwH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F2A606A33E
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 09:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76F2A606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ofVr/DIL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ITj8nHwH
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aKhc568931
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 09:29:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iVLRVM2osefunzKyjZakgRnK59M9eBgj0T0QdnXrQhA=; b=ofVr/DIL/ZJsA6SD
	Al73dw0T2IJkyD7GbNhRzaP1jr22xbOPrb8CoAQloBPZC0e9oNQNpMuabdcYvlnm
	HCNmPpPcLW+4IdGaYQrj9W/vUvcEF76XgITcV8XdHVXmBa4gTCm45wNNL455wIxD
	ggTFvrHc+Sv+e3tfC5SHmx6Wj5XtUpKLO8L5nloHzpYmUkrx7NSUG9wm1LgS0VK9
	lhZ5d58fCF2HnEoVCxiTHusmdWuJRI+VjosQYqNvOTuiEgax4BncMBDjPDFDl2Qf
	LMIjJT+6GEGvpGgwd6DnMqVs/kNhH/+CzNr3YsTwSC3hiVgA4Jy5bL4HGnemlciG
	5SDU4g==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerfh2nrf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 09:29:27 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f05b674e3eso8178685ad.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 01:29:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796808566; x=1797413366; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iVLRVM2osefunzKyjZakgRnK59M9eBgj0T0QdnXrQhA=;
        b=ITj8nHwH4RVD02AR+TW9z7SZZ0ga3p490XWcVoVSbQA5B7Wk4z29ZGpUvp48wYJzDC
         W2Bg9mmzr/TmAM6yZfJDmScoo5MKdPg6PbGkWz82N4RJFisPD/0mgMGyvDFFIZqF02ge
         c+oFu8AxJ6ImHsXUb0V6YlvwkrFbAK9t5eUFE4HCLYLb6YfSnbM/gr8H+1/s9/cqtc+H
         z8mOOaucQudDA7Hm9bvLg9S/LA/6l2h0KeVLV/Xa9L55aibiflqmcVM+i6DQk1R/3ko3
         U/ph3U1Lkzi3jIuXH6EgoMZZh2THKKQNvgFJ6JyhpjJGvmmz/jig4SHX6+QinHYM6pWr
         RhWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808566; x=1797413366;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iVLRVM2osefunzKyjZakgRnK59M9eBgj0T0QdnXrQhA=;
        b=0xoKadZzbBYaYcT44AB6jrB4r9GsXPOVdyna+3KN2KrmQ/WwgDMjMq04Y4BOgUP52/
         bn9QaMJawPodSGDE6l62ALDRHECqCUdPoFT2Pyxz/pr/cpZfh68wC+/E9tjGk2+O8OLH
         nQCOPC0zO9DYP9gl65/M/tw+3iCEB0PqHJajJKXYrrGGDYY7WITgBuoGkDwZiozPYP7B
         WzIxbwsMH1wTixaW/77QaMbofAN52dYG+1JhjtdvC9wKaWy6LmXwrUU90FQPuaYnKWff
         91TzJUnU2QXKUwnbgwrXs/hSxN6qry1mmqAcMh54Dz/wPanwQ2SvCQirYxsEYTWgeGl2
         miXA==
X-Forwarded-Encrypted: i=1; AL+hErGFZkt4W/gyBohwLkpNimdM0H8J7RRZCw2WIyhK4KJufwcE8qFGnuQTX4N1UHfrnkPXsS5cdYn4MtfO@vger.kernel.org
X-Gm-Message-State: AB4q+uFIyC8VW7FnfwVrgoiFthF4zb3RAWF7NI3G9r+mSSu7EocfLk57
	Vp1ZIweWgP1Gk83PxSl3JCJ8nRaPRMNA1mReLFNK0/7Ji/2ievYMVk/Nu1PZ+4wk1zSb4Wjq1lv
	hM4o9nOINytF6F6H/1EyaS7p51azc1x6wjr1JiV6Gohz2ZfJwrGyyFKAlYW4D/8Pb
X-Gm-Gg: AZFdTZfomN9Ps/QN91rcbyGAHAtIPMwIlvDHKQ1z2Ywx9aua/LWkspffKMy1k7/23io
	BHR6Hwte50e8Ksv9HmvSjfbqGJT6e9G/wbGzJBlc/LuRJhJUlzKnU/ybrrd5Z84XrB/L+aeJfeS
	ie8v1EQxkyHQCZiHTEjZK+hfCDG7MIBhmriJsgG4YgeOeZHkY6i2KrC3h7+QcJKuNEZtIDq+Vqp
	r46sssjxV0qkgDAHZ3LgBm8a5OrCgM7Rh4E77E3Nk2oSvwjwDiWIYG7L+6k4tmCKTzl6VfVqVjZ
	rOUt+faWwGXKJ+DEdNKII3/LKPYG5Ge7Nz7dQge2IABY4lO2LMoE8fmOTMfox8cx2yS7uVFIJsJ
	Q8p/ZeKRgJcC4BlDXufxI5ZXWn3NEpN8EnQXMxPd2xo8QTLHsYlJnFVlhxXh94SuVDnMAx6TXJF
	wKnUg=
X-Received: by 2002:a17:902:d2c1:b0:2f1:639d:99d1 with SMTP id d9443c01a7336-2f42c579cbamr21909475ad.57.1796808566418;
        Wed, 09 Dec 2026 01:29:26 -0800 (PST)
X-Received: by 2002:a17:902:d2c1:b0:2f1:639d:99d1 with SMTP id d9443c01a7336-2f42c579cbamr21909235ad.57.1796808565973;
        Wed, 09 Dec 2026 01:29:25 -0800 (PST)
Received: from hu-gkohli-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f6d84sm12161715ad.58.2026.12.09.01.29.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:29:25 -0800 (PST)
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:57:30 +0530
Subject: [PATCH v4 1/6] dt-bindings: thermal: thermal-zones: add
 hardware-binning trip properties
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
Message-Id: <20261209-thermal_bin-v4-1-5edbbcddbca1@oss.qualcomm.com>
References: <20261209-thermal_bin-v4-0-5edbbcddbca1@oss.qualcomm.com>
In-Reply-To: <20261209-thermal_bin-v4-0-5edbbcddbca1@oss.qualcomm.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>, Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>,
        Amit Kucheria <amit.kucheria@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796808552; l=4916;
 i=gaurav.kohli@oss.qualcomm.com; s=20260302; h=from:subject:message-id;
 bh=MRBVxmyDFMFreujRKraWX3gYc8OOcWZuuejB+X7XRHI=;
 b=wz8Iz3sOuVwWc2+n0jOV39FlC6TMGkSIufxb7Ggykju8kGeV9tV8L6xg54iCVfoZVK/FW4lN3
 ljrChjIorKAAoN3ZfCPKmoJ2QvNR7cIRCvBNY3L/QWHF0a2Xrux6B0D
X-Developer-Key: i=gaurav.kohli@oss.qualcomm.com; a=ed25519;
 pk=IdNsqe8rWsF6dbpGHfwPEH9zM0nbOdRH72HxUT9qPak=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfXwerqKy6f7JRw
 VgNyb5x7A+mOxfg2V/FG4lTDdvjwO/vHCI5RevY7QmxXjwI8OO+FwqGiPXps2kfguVxIzA0yu7M
 7XwIKE7hiIF6t6KxNgm29c+0cdCKRLZrYdDRA13Owo4OnZGY9kSmfEMZGreoqaHGUFJn2iddpF3
 G71nVP08PWq/XiCqBIbnIPdw+IPJ+b5gNl+sb11NX08Ycj/zLrmN/DpLtNDDGUSJ1wEqY1joH2P
 3dIsEMf5UIgM8zauzbSFQZgIC2OPLsE9OhMMxHOhfXWacTn5as6i2fHxtqVRxigc1SWGaNgFze3
 fodOoJBT5x93bGjyjl3/+SEYQ5GXxwD4L4jk0SE8FcgEH+ZxFYpRiMtL3+qEbCDZMBp2kxWAU2T
 8EIKluOHl4ER5zTSaUYYZ4uF0Jic4DFDX2sLT+qFXLumYYkDoocx8gRJ5z2Gv5YM6PuZASzkW7B
 fHp9qHcdGz2urc1Op7A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfXwcVfImH4Ad/x
 0MyxuBQPbXI30916iS1ZAIKgDdHGnR9p10xTEzFPxEFniQnXiDl0Zgt4SWRcYzaKqhXq3DJgJ2c
 dkxGvAaFrD2omA3sPlqi5bgGPKnLVtc=
X-Proofpoint-GUID: UTcTTS0VokEmbanHDvkkbrnuexYld0-u
X-Proofpoint-ORIG-GUID: UTcTTS0VokEmbanHDvkkbrnuexYld0-u
X-Authority-Analysis: v=2.4 cv=Wv++otfv c=1 sm=1 tr=0 ts=6b191f77 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=j3Ouay22MIlEJhTpI7oA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015 impostorscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090034

From: Amit Kucheria <amit.kucheria@oss.qualcomm.com>

Differences in SoC packaging can be used to provide multiple SoC SKUs at
different thermal and performance characteristics. The underlying SoC
remains the same except for how much heat the packaging can dissipate,
thereby influencing the critical trip point at which an SoC SKU needs to
be throttled. This SKU-specific data is typically burned into fuses
during manufacturing and can be read back at runtime.

Add two optional trip-point properties to describe this:

  - 'temperature-bin-millicelsius': per-bin trip temperatures, used
    instead of 'temperature' when the trip depends on the hardware
    revision encoded in fuses.

  - 'thermal-hw-bin': one or more bitmask groups describing the hardware
    revisions for which a trip point is valid, modeled on the
    'opp-supported-hw' property of the OPP framework.

Signed-off-by: Amit Kucheria <amit.kucheria@oss.qualcomm.com>
Signed-off-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
---
 .../devicetree/bindings/thermal/thermal-zones.yaml | 62 +++++++++++++++++++++-
 1 file changed, 61 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/thermal/thermal-zones.yaml b/Documentation/devicetree/bindings/thermal/thermal-zones.yaml
index 72e419124f98..f98e40a19c56 100644
--- a/Documentation/devicetree/bindings/thermal/thermal-zones.yaml
+++ b/Documentation/devicetree/bindings/thermal/thermal-zones.yaml
@@ -152,6 +152,60 @@ patternProperties:
                 situation where the trip gets constantly triggered soon after
                 cooling action is removed.
 
+            temperature-bin-millicelsius:
+              minItems: 2
+              maxItems: 32
+              items:
+                minimum: -273000
+                maximum: 200000
+              description: |
+                An array of integers expressing trip temperatures in
+                millicelsius, one entry per hardware bin sub-group defined
+                in the thermal-hw-bin property.  Each value is the trip
+                temperature for the corresponding hardware bin.
+
+                Use this property instead of 'temperature' when the trip
+                temperature depends on the SoC hardware revision as encoded
+                in fuse values.  The platform driver reads the fuse and
+                registers the hardware-version bitfields with the thermal
+                zone; the framework then selects the matching entry.
+
+                Exactly one of 'temperature' or
+                'temperature-bin-millicelsius' must be present in each trip
+                node.
+
+            thermal-hw-bin:
+              $ref: /schemas/types.yaml#/definitions/uint32-matrix
+              minItems: 1
+              maxItems: 32
+              description: |
+                Optional bitmask(s) describing the hardware revisions for
+                which this trip point is valid.
+
+                Uses the same format and semantics as the opp-supported-hw
+                property in the OPP framework.  The platform thermal driver
+                provides N 32-bit values describing the hardware it is
+                running on, in a platform-specific format.
+                Each trip node may provide one or more groups of N 32-bit
+                mask values.
+
+                The total number of 32-bit cells must be a multiple of N.
+                Each contiguous group of N cells forms a sub-group.  A
+                sub-group matches if, for all i in [0 .. N-1], the bitwise
+                AND of the i-th mask and the i-th platform hardware value
+                is non-zero.  The trip point is enabled if any sub-group
+                matches.  If multiple sub-groups match, the first matching
+                sub-group selects the corresponding temperature-bin-millicelsius entry.
+
+                When used together with 'temperature-bin-millicelsius', the number of
+                sub-groups must equal the number of entries in
+                'temperature-bin-millicelsius'.
+
+                If absent, the trip point is valid for all hardware.
+              items:
+                minItems: 1
+                maxItems: 4
+
             type:
               $ref: /schemas/types.yaml#/definitions/string
               enum:
@@ -179,8 +233,14 @@ patternProperties:
                 The active trip type can be used to control other HW to
                 help in cooling e.g. fans can be sped up or slowed down
 
+          oneOf:
+            - required:
+                - temperature
+            - required:
+                - temperature-bin-millicelsius
+          dependentRequired:
+            temperature-bin-millicelsius: [thermal-hw-bin]
           required:
-            - temperature
             - hysteresis
             - type
 

-- 
2.34.1

