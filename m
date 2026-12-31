Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713806;
	b=l9I4VeM8tFH4TZ+19+vLapZfGIlvzmi41qGsq+HfRkBjdcY6KofeGhLY6nGvBJ/kK7Jj
	 Vo3vxd99mn6OB4lgaFeQUP3V2XPTBGlKBrfQjx7sBRZ1XTEnFpUN9Ql1hYaS9Ip5nnuje
	 s7GyLVUb3n708BC9bXvH4wXVgcfxH6fyga6RCWiCIyKmPkJ37M9Jbm2KO3UgH6w/2ZDTy
	 JE0Nm06olKBGpOSN1zcZpCImBDNUk6EPzahUohyneysi6+8sAd3wxBxmXFYXW6QqYQ6Rz
	 3zfsmMQTfadKVCZ7RBblRfHgi+rwIvHqKShcnvAGN5DdML85HMmskBy4tZoo1F0YKdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713806;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Qqb3zZ2Va/kKh7+ZnXidsmRwUK47a+sDD7gKSph+OSE=;
	b=dqWj6DfUhl/VxtXzHqcrTn3+s4Ys+JwoVJqeqJdhPqKHynXWiy41PfKtGfWRqqHcb9wG
	 rEKgSqStH8Z8dbrGuxoY18rX6lh+hnRxNNdb71ebqYyIHuZiWyk8ypwMb4i7pJAWJQ2+9
	 3BrsEmjdq3CD4EeyF6PBAlbj8AyUrV+NHcgBy4fsTq03h/47gFsvSoJiG2xwznvW7NByT
	 i3suNedvbyA5VUzIRF+bI55WD8jzW7iFfsQZcRbZdMnfAZw6cP30ljff9TqbqLaaR87xx
	 /VbsU8HcmQ5VPzYkuuCvowcvntOjRm+etBK04X2G2T7zVLDqEje9UCiYm5sG9WBiKYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mNCfX8Tv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="WA4QN/sZ";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F363606A31F
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 10:43:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F363606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mNCfX8Tv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WA4QN/sZ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVAZGA12874231
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 10:43:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Qqb3zZ2Va/kKh7+ZnXidsmRwUK47a+sDD7gKSph+OSE=; b=mNCfX8TvS0BZ95Qq
	RCZ4YLVObePkB9BF4KsQThtPHqI3q8M9bWUYyCfZT2sJ3ZT74OorSZ4S86IfbZph
	Ni5ZS2HzJp14YQ+kBybmocvW2+/tRJCVZMwKuwSP1x9wb14zNQhpq4GFCAFoGZdK
	yOgsnsKka6DGAVRiJ9fYd1op90wtm+sjIp1UfuPZadLPflw2NCvkjHbFcC5990L9
	Svhbn6p0pbdP5jM4k68L4McMo2nuVV7359/rcXeNLeZw0KjWW2OC57OrPFLMrNid
	XYibudI4xqjrRRHJo5AQfwQy81oW/FtOFWvOoud5rnTH/sx9rlCuKzaPG+SzRYkX
	OjPJGA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m6tmaw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 10:43:25 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bd2015ef14so120030a91.0
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 02:43:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798713805; x=1799318605; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qqb3zZ2Va/kKh7+ZnXidsmRwUK47a+sDD7gKSph+OSE=;
        b=WA4QN/sZhvPZvvCgjFahxVCL+u6+4QZiswvTYlRLCcqT5xxXOlU5S7qqb6e4sqyfZd
         m78ItXDQ0uYEjWeMVSfd60yjEPLQ12sNuVo5QnFRgkHjyi1rTOevA+sFUmia13XfPeCQ
         d7w1fLEVxe74NypLfcZsxFS2WTK+6AiRPn3QfpEVgGhJ/i7eiHH5MNmC+xDW2UG8Ltwd
         zIlRveGu1qKlB5YK0EIVlYaiGMDi1EG0/4t8k+hIj359g2NV9bySjVb7SrNfxf4lby60
         0eHTRuqqHAfK3ltvSfAPYL8g+L0hi66GO+mNz+faPi9gTzm1N2KnoInrxvBVLCiVJYy6
         lR/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713805; x=1799318605;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qqb3zZ2Va/kKh7+ZnXidsmRwUK47a+sDD7gKSph+OSE=;
        b=YDiLwChEQgUy2lVrmPi3sS4+sA7xmNNREl/mFWRWKoOQqBWdJ+87RHvoITfQRuEZW2
         C4Dz3hKfwUjrlHCwWmtgNZd+1pelmTNtMBDVVv+GuZ/6NVLfn4BN3uhQntE6xK2dN7w0
         z4Za7a7ddt1/Ok08IOvAIWdX2eyto0araJyU1gPtdCHdmCybgSD0ko/Xd1n47u8keKgX
         HlvxsFtoiKQ2t2GElOwv5gWnl74HyuNXrUTGvRUeWI3rmnHhxNkyAadMGGfjrl2/KD6d
         PPeqMmtvQmJ31V/dMFrzQWHcsGyOsO3qBoSGDLa4WO73Bq7wakE2V4MWmPF0HhW6BE80
         cxXg==
X-Forwarded-Encrypted: i=1; AL+hErGI7F8wyB6U+D7Gu/i+zbYScyZYq0wWRLzldYNElSXS96NqZC9usbK26WCPO48MQpBTNi+03tcGsRoV@vger.kernel.org
X-Gm-Message-State: AB4q+uHeH2arIts5BGKJ95TK1k9rrOw3opg+oCLDhXydgRP4loRUD4xB
	M1MSboiygMQDfx4brFd4Gpqoa0Y1lvlxwb+3Djfpx4nszPqa8o7Z7uo8CpbhMiLm1ZZc0f/Fx6+
	U/v+eQjo/DvSlnuHaOX9gk+3K2R0kQFTSiu2qieJxOakMXLp0S/D4cyKnixZwoVHk
X-Gm-Gg: AZFdTZfKT8v6C6YHBFFulF4qd58XWaO10CENo+MG8Fuvi3DKcKsS4kUgjNQYT/sVwn0
	GyhB5gCf5SmxnZZ5tNhtPVZF5vBIbwljW1vfsdgSS5SK5ntgi5tylOaBGOe3akQ1wDkIL/dsHeX
	v/QQdm3es90z9Ftj8EmxoBreMEggzIU4kKf5d++Sn46xblYoCIkQ1nToKmZXOhSPCIia42592FO
	23KkSHcaE39TfLzKdURCn41whkKXFv6uKQNJNtsgbU9y3cGgYYGxjUNr+jX8r6TrJ76cIMBeR+a
	LLm6UqFu1Vm/YCYBnTxS7VnwIYYhT37loEOioBy1WozpgE6lTLq5JsvkqIzF07zCnwVe5zHvgRH
	8U02PK9nOqhKf7BjtyX4fs10Pky5rSbSLq455p2vJIseBL/qKifs0dSJNEmA3TjdQe+bTEp37RX
	fiuk6Cmdt8NTmsvg==
X-Received: by 2002:a17:90b:4d0b:b0:3b8:adaf:db13 with SMTP id 98e67ed59e1d1-3bbbb6b5841mr22440638a91.30.1798713804779;
        Thu, 31 Dec 2026 02:43:24 -0800 (PST)
X-Received: by 2002:a17:90b:4d0b:b0:3b8:adaf:db13 with SMTP id 98e67ed59e1d1-3bbbb6b5841mr22440609a91.30.1798713804217;
        Thu, 31 Dec 2026 02:43:24 -0800 (PST)
Received: from hu-gkohli-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm59935444a91.8.2026.12.31.02.43.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:43:23 -0800 (PST)
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 16:12:53 +0530
Subject: [PATCH v5 1/6] dt-bindings: thermal: thermal-zones: add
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
Message-Id: <20261231-thermal_bin-v5-1-215c58f5d3ec@oss.qualcomm.com>
References: <20261231-thermal_bin-v5-0-215c58f5d3ec@oss.qualcomm.com>
In-Reply-To: <20261231-thermal_bin-v5-0-215c58f5d3ec@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798713789; l=5962;
 i=gaurav.kohli@oss.qualcomm.com; s=20260302; h=from:subject:message-id;
 bh=qJVvnXOl69ZFcGw2Fyo+WP8tS6yxl8hSPWWJHYPGu4c=;
 b=QVQVVFJFQ3RSmoTaVTonGSSJnLCSFW0bKNXhkLyXb1mkkOgsq12S0bbpyPjP4dLjdXg6FtJit
 HwlCNcEQoAhCC20ayozAo7t70ssXQpLEHYo7q1Zz+kesNg1mKyAzTgV
X-Developer-Key: i=gaurav.kohli@oss.qualcomm.com; a=ed25519;
 pk=IdNsqe8rWsF6dbpGHfwPEH9zM0nbOdRH72HxUT9qPak=
X-Proofpoint-ORIG-GUID: 5ECpa65et9BcbiSbW7-xKb4cmnwtlB2n
X-Authority-Analysis: v=2.4 cv=G/uJgNk5 c=1 sm=1 tr=0 ts=6b3631cd cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=qYyYM4WGWDreDM9zcTMA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0MSBTYWx0ZWRfX8XuhjEPjNRxW
 V+TZ1lYr6ZtBUre2h/ZVRDy1UQkxQEYckmSvUHxYJkIbROSjgvJGjv5bekUw2eW3H0bVUjM7s01
 6rbLGDvgU5G1jp54r3OUPfjcAG1iWuo=
X-Proofpoint-GUID: 5ECpa65et9BcbiSbW7-xKb4cmnwtlB2n
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0MSBTYWx0ZWRfX06spGUOmhNtJ
 U8DYgLnEcyrj/I+fxAe+dNjJP5FPEoKMwT2RuT+I2GZ/FEXj0gRMb3jVtnf3ySjbvnhtYTKbB71
 2rwDnD58E7Vseg0SMAl3hzhlMc6Lj3hYc2AODqAzl6kDo9iIPsGlvq5ykI6lmAtesmjE7GbT9pl
 22GgbmRHc9lghvLCaLqRaY5zwbzWJl1176wf2CmkL4Hn0zKncLMdxRqy23PepTqL3YKY2rTHrhD
 3B8OF8jcE1CdRXmcbCFJ7xdi6SJzDxbaoV4TLYRmwJd+kHhCuDaeMd8XEd6qxBGwK2iElt2wk+o
 nU2QzXLCwW5q1D6LR6PWOVZOSV2m4GzsUW2WgF3fbmIik2/0X5PxpEz2OebaBVAwToLN1RJ2Ls4
 pfDjNKmwj1/8Z5i4rEFdCzUI5K2XAwXLqZGNrN2zPLGmBfrUMrwiRyIbSlh9cHPWpiCccChdAYk
 itVIMMKnerGbtI8IKPA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 adultscore=0 impostorscore=0 malwarescore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310041

From: Amit Kucheria <amit.kucheria@oss.qualcomm.com>

Differences in SoC packaging can be used to provide multiple SoC SKUs at
different thermal and performance characteristics. The underlying SoC
remains the same except for how much heat the packaging can dissipate,
thereby influencing the critical trip point at which an SoC SKU needs to
be throttled. This SKU-specific data is typically burned into fuses
during manufacturing and can be read back at runtime.

Add two optional trip-point properties to describe this:

  - 'temperature-bin-millicelsius': per-bin trip temperatures, preferred
    over 'temperature' when the trip depends on the hardware revision
    encoded in fuses.

  - 'thermal-hw-bin': one or more bitmask groups describing the hardware
    revisions for which a trip point is valid, modeled on the
    'opp-supported-hw' property of the OPP framework.

A trip node may carry both 'temperature' and
'temperature-bin-millicelsius'. 'temperature' then acts as the fallback
for consumers that do not know the bin properties, so existing kernels
keep registering the thermal zone, and for hardware that matches no bin.

Signed-off-by: Amit Kucheria <amit.kucheria@oss.qualcomm.com>
Signed-off-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
---
 .../devicetree/bindings/thermal/thermal-zones.yaml | 73 +++++++++++++++++++++-
 1 file changed, 72 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/thermal/thermal-zones.yaml b/Documentation/devicetree/bindings/thermal/thermal-zones.yaml
index 72e419124f98..4b8737cd6e87 100644
--- a/Documentation/devicetree/bindings/thermal/thermal-zones.yaml
+++ b/Documentation/devicetree/bindings/thermal/thermal-zones.yaml
@@ -152,6 +152,70 @@ patternProperties:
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
+                Use this property when the trip temperature depends on the
+                SoC hardware revision as encoded in fuse values.  The
+                platform driver reads the fuse and registers the
+                hardware-version bitfields with the thermal zone; the
+                framework then selects the matching entry.
+
+                At least one of 'temperature' or
+                'temperature-bin-millicelsius' must be present in each trip
+                node.  When both are present, 'temperature' is the fallback
+                for kernels that do not support hardware binning, for
+                hardware that matches no 'thermal-hw-bin' group and when no
+                hardware-version information is available; kernels that
+                support hardware binning prefer
+                'temperature-bin-millicelsius'.
+
+            thermal-hw-bin:
+              $ref: /schemas/types.yaml#/definitions/uint32-matrix
+              minItems: 2
+              maxItems: 32
+              description: |
+                Bitmask(s) selecting which entry of
+                'temperature-bin-millicelsius' applies to the hardware.  It
+                must be used together with 'temperature-bin-millicelsius'.
+
+                Only the mask format and the matching rule are shared with
+                the opp-supported-hw property in the OPP framework; this
+                property selects a temperature entry and does not make the
+                trip valid or invalid.  The platform thermal driver
+                provides N 32-bit values describing the hardware it is
+                running on, in a platform-specific format.
+                Each trip node may provide one or more groups of N 32-bit
+                mask values.
+
+                The total number of 32-bit cells must be a multiple of N.
+                Each contiguous group of N cells forms a sub-group.  A
+                sub-group matches if, for all i in [0 .. N-1], the bitwise
+                AND of the i-th mask and the i-th platform hardware value
+                is non-zero.  If multiple sub-groups match, the first
+                matching sub-group selects the corresponding
+                'temperature-bin-millicelsius' entry.  The number of
+                sub-groups must equal the number of entries in
+                'temperature-bin-millicelsius'.
+
+                If no sub-group matches, the trip uses 'temperature' when
+                present, otherwise it is not used.  If no hardware-version
+                information is available, the trip uses 'temperature' when
+                present, otherwise the first entry of
+                'temperature-bin-millicelsius'.
+              items:
+                minItems: 1
+                maxItems: 4
+
             type:
               $ref: /schemas/types.yaml#/definitions/string
               enum:
@@ -179,8 +243,15 @@ patternProperties:
                 The active trip type can be used to control other HW to
                 help in cooling e.g. fans can be sped up or slowed down
 
+          anyOf:
+            - required:
+                - temperature
+            - required:
+                - temperature-bin-millicelsius
+          dependentRequired:
+            temperature-bin-millicelsius: [thermal-hw-bin]
+            thermal-hw-bin: [temperature-bin-millicelsius]
           required:
-            - temperature
             - hysteresis
             - type
 

-- 
2.34.1

