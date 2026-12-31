Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713815;
	b=WMZfFbw5seVo1bpsoTOhtlemPNQRqyGvSDMGiRE9eu+y2wpmPCDiEfYqb7I7Ba2YhdIS
	 e0lFITVr/Q/tyQnR/Qs/mz8j58sFP3sQ2RBnesrKaAFCECHxgOzYiHGX+SmTF+wktgG81
	 5icWwrY0+R+yP3dwwYpxl8QHVd0yhVZBVw7xIJ/PQANdTVh8KV2+Y9v7cgEuQaGMQgTHi
	 qdN3wJTq1qrT0NBT93ucH+FYpHGUyMeCIzRF3aMUtR8MQljXYExsC4rsvodtgT7tEpEIq
	 b4wRbyItMwG1rhIPUq0zFjP/GfnUtlpmzPO2lGNQtOnAzh4dEbEONS4aioMfV5KmBig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713815;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Bl+6QNQ0gdJneofQq+MeU4F39Z4uoMeK5SE5ouqINVY=;
	b=J0hM0tnzEpx+UsfOZJ7fMgSG+/tA7FdVgVkjwSeM1wkZvsO+FRCXdxasa653GnEnhnUD
	 YwEhPj6ib/6wudQhFIQ1IoEyJ1aag89+TgGLIqs62L6d9lVPGf6Bos0R/DnMLI8iBPnYx
	 J2SUWk/htfJUNiQMKJfB8f6aiVJwCgQq7mHPWHN3TqkfEKA0IlHUdZ5I2yTx7JVm4qS8g
	 XP3VauWHY/m3ier669m21QANS8UmRjiwJLr6e4MMkH1b4awCRVDraWiQTMNmgm7PtCM5S
	 4pZCjyhEv2MQlLTadkAD41fBPVco3fitJmr6VfbLjFP7VBDJDm8go+C0/7UeblnDHxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Li7hJOj5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PvoY0dxT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC5EF606A689
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 10:43:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC5EF606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Li7hJOj5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PvoY0dxT
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVAZVxo915643
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 10:43:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Bl+6QNQ0gdJneofQq+MeU4F39Z4uoMeK5SE5ouqINVY=; b=Li7hJOj5sEq6lj/R
	RiCwreTnQ4LwompaSInIiucaPnJJ+h/E+HAdY8g7bP3u+QKuQQLViX5LCxJkbwlp
	LW78Pe5ITI98Y9O7YlS88rBiZsy+iSWxwgncwCPhOWx3bULXoFAfa13HKoTZ47r5
	GQ1nqogJgfsqbfxLMEgTUOwieUaM2snQl8oUBq1vG0+HsMD3yHqATTzdBTEhnPmf
	IDCSvkQrdaLHRNgaokoWPCTNvmw1Uk0GYTdLlZhR/K4W8HTZKLzYxKy1PqxSgVFX
	EcLtzRDF41NzO/iZ8YPcxpPGCmyiPSQVNYJpltxxV2WlhAa/BB3CtWoLAayJTo3G
	Bm6Uww==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvsa44gv1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 10:43:33 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f71fe5dfaaso105955415ad.0
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 02:43:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798713813; x=1799318613; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bl+6QNQ0gdJneofQq+MeU4F39Z4uoMeK5SE5ouqINVY=;
        b=PvoY0dxTrLAIIfD/nXrDJl2lr7C5lX+g8R8VX1723ALH+QjmYkLUWJZfkGmER+j7nX
         3sPnWqmEK2EhKe0wx//QJ/wSUCGDAGWIoKuzkUVG5Sjvtj71SQjbyhQYPifuvdSf1OED
         c+yA1INLBgq0Otp5zhGG1L0vWzLEcrbW9GXNMjnyhwnRP5JEjtD8clzvxoxT0RK/Jg1f
         L9TErrw1V7RVJX9cZQ/WAHYHU5hE/tqd2acQHC/ZvVPB6B2Tm8FBnsavTZCqWeNOMqY+
         aRiFanxjZhHmq1Xr+NdDhM5jD64cfeEoR+W2QpFUgrxIGSkFxjf/3O+T4x4yvKkTvxoO
         NfNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713813; x=1799318613;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bl+6QNQ0gdJneofQq+MeU4F39Z4uoMeK5SE5ouqINVY=;
        b=NHwugDhDMHttERBgZRY60doIqOR9JKomk5tX5ZS9Kvc9eiDrQZ6y7PP1hni3/A+AS5
         20ynIN6xZuscG3jAhvDJpqxia9wXcblVcoHbvNtnQGb7Mi1mzQIU/tiXZx05NBuJdvI9
         JBJMwbas7iyH+uEVI+Zil2YxxT86O09VjkMVSxa6YMqHIJqg609qbiHaa06xsmYsEQTi
         +lYnhTPCr5czlFn2UGV7svZ/sQiEIi+Eqaqw3b6jmcmAjYiarsyebm7X693sEXhfKyKB
         Mt9KiIMq4BL7Ki1rFoHXw6g0Q4FPE8sVLBumWvbixrvLYufMCnTcQlgCYDWI90FQPxiQ
         IBkg==
X-Forwarded-Encrypted: i=1; AL+hErELWSb0m59/Txe10E1LHF5nZ6ka3klJ+w8kPSn8u0UeFD64Q7YvbBKOsXaG35AiJm204HNpMztUWmRK@vger.kernel.org
X-Gm-Message-State: AB4q+uE6TVL+oL7fNRXn7mXSmaFOyZ95qEDZmYHRiayDZBnyUyFFPbRL
	jrj1+A2OpiK3E5hDNyAmuyTgzoscKMDsl8nbJ+fWgpGYI5FO6oBT844KLoBvoesGtKCVfBTe7Lf
	TCiDe1i4WFKgD4wgMccMMo0+XIl+KNR9rVQ3BQsIGMcEomS7sRgH+BLha8UiVGguQ
X-Gm-Gg: AZFdTZeCcZ5EnPnZJlpiy6tOwPLPeu9NexPbtNGaXUGD8gNcMO4Ytlpa1xw9XcsFbHg
	TAnFhS2p8Ay5+sRTkywkBPN2C3tISWt1SGmQyTROGrHWHoLm8X+xJPS3WJDquj1tgiTByf5zDct
	dktAsaBhG+l6js3+eCIb9zAdq+ohpYF7nzqtN+PEbbUK19vaowWTn3BFk8W0I7pj2KQVl1wB1eV
	rsT1DRPecKnhyx4YVDs7/1XH7loBZYAx5fbOJA8uuRWyFk+TcAsL5NgnFTPXomV7QHcRClBpFBU
	I7ITbjS/zowf42xbKbmhbKrMh47MMvvSzeCM8imZYIUI97ty66YFozqAMrknJgPcPuTbAXT4neH
	PdzgavT393zqA99Rx+SpIDD/1FEJsbxeLLMO6zBhqsiMhaPXUpXUg6L0HLEzgTDwqOHyB94hw5I
	gNhnLMcPS76tyGhA==
X-Received: by 2002:a17:90b:1b0f:b0:3b9:c67a:e4e6 with SMTP id 98e67ed59e1d1-3bbbb8e34demr21361199a91.60.1798713812088;
        Thu, 31 Dec 2026 02:43:32 -0800 (PST)
X-Received: by 2002:a17:90b:1b0f:b0:3b9:c67a:e4e6 with SMTP id 98e67ed59e1d1-3bbbb8e34demr21361166a91.60.1798713811362;
        Thu, 31 Dec 2026 02:43:31 -0800 (PST)
Received: from hu-gkohli-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm59935444a91.8.2026.12.31.02.43.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:43:31 -0800 (PST)
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 16:12:54 +0530
Subject: [PATCH v5 2/6] thermal: add hardware-binning trip-point filtering
 support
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
Message-Id: <20261231-thermal_bin-v5-2-215c58f5d3ec@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798713789; l=24121;
 i=gaurav.kohli@oss.qualcomm.com; s=20260302; h=from:subject:message-id;
 bh=2mOKhXrwkXgetvzroQSuR+teVnJiMXIWMf4W+X/9ots=;
 b=InHABh/t2D72JpaNLG1rKpG7rGQAtTHwXfss3TTScpDb7tTce8pJMyFbAFC7XcDPVxI+Gqng4
 G7X61E1dWPsAtLddrW1pYEMCF5Y9OJ+xtYuA2Rjo/QcivK39oH9xkKd
X-Developer-Key: i=gaurav.kohli@oss.qualcomm.com; a=ed25519;
 pk=IdNsqe8rWsF6dbpGHfwPEH9zM0nbOdRH72HxUT9qPak=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0MSBTYWx0ZWRfXyb43misnKzYY
 i7qAcxZrtW3Gy6QPgxLo0lqDnl41yLbxBGJjBmrKyS5YdkNtaixA6Ad33xg8jnR1dUPj5Su3Av7
 Ru/3almX1ck6E3RB3eKhwp7j8B8SQ3ao/WAyB2jWk1DUpbqMxFj++4TugZ1Y57IfmUQMAz4kcU3
 4i6rOLb9JxAB0bx/pyrSskOU7EZSsNW5ZihbphW/X/D+X+qUx7Gv1PukWChK/HlZ7DzsgImXupo
 WiWwENtEpbMumgrBZ1xS7R5SwuOo4eNibd1lktxBfNrLcM6F/dQtVI4v3O5+dsVLa/YAuFOw+7J
 rM5NPzDDpykAOzf2vI7/AmieLsKGDt80IeZPZHj21LXcmTwKAMYDadksc2Wncaxy0aUEUrELf2t
 oiEVrYuyXLSOeU1lY2NKPNSJqOQE355iGh3Oc32JQtGDbTNeKqM+wg4A/K2Hk68VtEQvILxjbYy
 tpQ8B2JxQv1AHe2LrGw==
X-Proofpoint-ORIG-GUID: lMAM0Bcl9UVhzIv8inLVBQnmeU-Mcjju
X-Authority-Analysis: v=2.4 cv=GN2dgeNK c=1 sm=1 tr=0 ts=6b3631d5 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=JtJxC8CPrxDFjiUJ-tIA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0MSBTYWx0ZWRfX3gVqtiPgZXru
 XR8YUgxRqWBUmvEYXrudPgLbKNTJJLqzbocFsOuFTXzp6FUTLyYyA1/qf3Phw0ECGC+MLik81W8
 Pv0LmNm7h9Nh/SzGngSjn6NgnYGNkDQ=
X-Proofpoint-GUID: lMAM0Bcl9UVhzIv8inLVBQnmeU-Mcjju
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 spamscore=0 phishscore=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310041

From: Amit Kucheria <amit.kucheria@oss.qualcomm.com>

Differences in SoC packaging can be used to provide multiple SoC SKUs at
different thermal and performance characteristics. The underlying SoC
remains the same except for how much heat the packaging can dissipate,
thereby influencing what is the critical trip point at which the SoC SKU
needs to be throttled. This is the basis for thermal-binning.

This SKU-specific data is typically burned into EFUSEs during
manufacturing. We can read back this information at runtime to populate
the appropriate trip points applicable to an SKU.

Linux support for this has been modeled along the lines of the
opp-supported-hw property in the OPP framework that already allows
similar mechanisms to allow/disallow certain operating frequencies for
the processor. The thermal-hw-bin property allows multiple SKUs of an
SoC to be configured for different critical trip points based on a fuse
mask.

Add thermal OF support to parse the thermal-hw-bin and
temperature-bin-millicelsius DT properties. Platform sensor drivers pass
decoded hardware-version information to
devm_thermal_of_zone_register_with_bin() before trip points are parsed,
allowing the OF parser to filter trips and select per-bin temperatures
during zone registration.

When both temperature and temperature-bin-millicelsius are present, the
entry of the matching thermal-hw-bin group is used. The plain temperature
is the fallback when no group matches or the platform provides no bin
information; a trip with only temperature-bin-millicelsius is skipped
when no group matches.

Signal "skip this trip" with a positive return value instead of -ENODEV,
and keep returning -ENODEV for an unknown trip type, so that callers such
as qoriq, lvts and hwmon see unchanged behaviour.

Signed-off-by: Amit Kucheria <amit.kucheria@oss.qualcomm.com>
Co-developed-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Signed-off-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
---
 .../driver-api/thermal/hardware-binning.rst        | 119 ++++++++++
 Documentation/driver-api/thermal/index.rst         |   1 +
 MAINTAINERS                                        |   1 +
 drivers/thermal/thermal_of.c                       | 261 +++++++++++++++++++--
 include/linux/thermal.h                            |  32 +++
 5 files changed, 388 insertions(+), 26 deletions(-)

diff --git a/Documentation/driver-api/thermal/hardware-binning.rst b/Documentation/driver-api/thermal/hardware-binning.rst
new file mode 100644
index 000000000000..83ac6414e197
--- /dev/null
+++ b/Documentation/driver-api/thermal/hardware-binning.rst
@@ -0,0 +1,119 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+=====================
+Thermal hardware bins
+=====================
+
+:Author: Amit Kucheria
+
+Overview
+========
+
+Differences in SoC packaging let a vendor ship several SKUs built from the
+same silicon but with different thermal characteristics.  Better packaging
+dissipates more heat, so the temperature at which a SKU must be throttled (or
+shut down) differs between SKUs.  This SKU-specific information is typically
+burned into eFUSEs during manufacturing and can be read back at runtime.
+
+Thermal "hardware binning" lets a single device tree describe the trip points
+for every SKU of an SoC and have the kernel pick the values that match the
+silicon it is actually running on.  The mechanism is modelled on the
+``opp-supported-hw`` property used by the OPP framework: the platform supplies
+one or more 32-bit hardware-version words decoded from fuses, and each trip
+point declares the hardware bitmasks for which it is valid.
+
+Hardware-bin trip parsing is part of the thermal OF helpers.
+
+Device tree properties
+=======================
+
+Two properties are added to a trip-point node (see
+``Documentation/devicetree/bindings/thermal/thermal-zones.yaml`` for the
+authoritative schema):
+
+``temperature-bin-millicelsius``
+  An array of trip temperatures in millicelsius, one entry per
+  ``thermal-hw-bin`` sub-group.  It takes precedence over the plain
+  ``temperature`` property when a ``thermal-hw-bin`` sub-group matches.  At
+  least one of ``temperature`` or ``temperature-bin-millicelsius`` must be
+  present in a trip node.  Keeping ``temperature`` as well provides the value
+  used by kernels without hardware-bin support, by hardware that matches no
+  sub-group and when no hardware-version information is available.
+
+``thermal-hw-bin``
+  One or more groups of N 32-bit masks selecting which
+  ``temperature-bin-millicelsius`` entry applies to the hardware, where N is
+  the number of hardware-version words supplied by the platform
+  (``supported_hw_bin_count``, see below).  Only the mask format and the
+  matching rule are shared with ``opp-supported-hw``: a sub-group matches
+  when, for every word ``i`` in ``[0 .. N-1]``, the bitwise AND of the ``i``-th
+  mask and the ``i``-th platform hardware value is non-zero.  The number of
+  sub-groups must equal the number of ``temperature-bin-millicelsius``
+  entries, and the first matching sub-group selects the entry that is used.
+  ``thermal-hw-bin`` and ``temperature-bin-millicelsius`` must be used
+  together.
+
+Example::
+
+    trips {
+        cpu-critical {
+            /* bin 0 throttles at 95C, bin 1 at 105C */
+            temperature-bin-millicelsius = <95000 105000>;
+            thermal-hw-bin = <0x1>, <0x2>;
+            hysteresis = <1000>;
+            type = "critical";
+        };
+    };
+
+Here the platform registers a single hardware-version word (N = 1).  If that
+word ANDed with ``0x1`` is non-zero, the first sub-group matches and the trip
+uses 95000 mC; if it ANDed with ``0x2`` is non-zero, the second sub-group
+matches and the trip uses 105000 mC.  If neither matches the trip is skipped,
+unless it also has a plain ``temperature`` property, which is then used.
+
+Platform driver API
+===================
+
+A platform driver decodes the SoC fuses into hardware-version words and hands
+them to the thermal core, which makes them available to the OF trip parser.
+The words are carried in ``struct thermal_hw_bin_info``::
+
+    struct thermal_hw_bin_info {
+            const u32       *supported_hw_bin;
+            unsigned int     supported_hw_bin_count;
+    };
+
+``supported_hw_bin``
+  Array of N bitfields identifying the running hardware version.
+
+``supported_hw_bin_count``
+  Number of valid entries in ``supported_hw_bin`` (the N above).  Must be in
+  the range ``1 .. THERMAL_HW_BIN_MAX_LEVELS``.
+
+Pass a filled ``struct thermal_hw_bin_info`` to
+``devm_thermal_of_zone_register_with_bin()`` when registering the thermal zone.
+The hardware-version information must be available at registration time because
+the OF trip points are parsed synchronously during zone registration::
+
+    struct thermal_zone_device *
+    devm_thermal_of_zone_register_with_bin(struct device *dev, int id,
+                                           void *data,
+                                           const struct thermal_zone_device_ops *ops,
+                                           const struct thermal_hw_bin_info *hw_bin_info);
+
+The caller owns the storage referenced by ``hw_bin_info``.  It only needs to
+remain valid for the duration of ``devm_thermal_of_zone_register_with_bin()``,
+because the OF parser consumes the values before the function returns.
+
+If a trip uses ``thermal-hw-bin`` but no bin info has been provided for the
+zone, the core warns once and ignores the hardware filter.  If the trip also
+uses ``temperature-bin-millicelsius``, the core cannot select a bin-specific
+entry and uses the plain ``temperature`` property if present, otherwise the
+first ``temperature-bin-millicelsius`` value.
+Platform drivers should therefore provide the bin info before the zone's trips
+are parsed.
+
+The Qualcomm tsens driver is the reference user: it reads the named nvmem
+cells described by a per-SoC ``struct tsens_hw_bin_desc``, converts the raw
+fuse values into hardware-version words, and passes the result to
+``devm_thermal_of_zone_register_with_bin()``.
diff --git a/Documentation/driver-api/thermal/index.rst b/Documentation/driver-api/thermal/index.rst
index a886028014ab..5f858fabc865 100644
--- a/Documentation/driver-api/thermal/index.rst
+++ b/Documentation/driver-api/thermal/index.rst
@@ -11,6 +11,7 @@ Thermal
    cpu-idle-cooling
    sysfs-api
    power_allocator
+   hardware-binning
 
    exynos_thermal
    exynos_thermal_emulation
diff --git a/MAINTAINERS b/MAINTAINERS
index 89e33ec33fda..05082e2512be 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28486,6 +28486,7 @@ F:	Documentation/ABI/testing/sysfs-class-thermal
 F:	Documentation/admin-guide/thermal/
 F:	Documentation/devicetree/bindings/thermal/
 F:	Documentation/driver-api/thermal/
+F:	Documentation/driver-api/thermal/hardware-binning.rst
 F:	drivers/thermal/
 F:	include/dt-bindings/thermal/
 F:	include/linux/cpu_cooling.h
diff --git a/drivers/thermal/thermal_of.c b/drivers/thermal/thermal_of.c
index 9e96fb1b033e..8ed0d5654559 100644
--- a/drivers/thermal/thermal_of.c
+++ b/drivers/thermal/thermal_of.c
@@ -60,18 +60,194 @@ static int thermal_of_get_trip_type(struct device_node *np,
 	return -ENODEV;
 }
 
+/*
+ * thermal_of_match_hw_bin_group - test one thermal-hw-bin sub-group
+ * @np:     device node containing the property
+ * @hw:     hardware binning info (must be non-NULL)
+ * @levels: number of words per sub-group, equal to hw->supported_hw_bin_count
+ * @group:  sub-group index to test
+ *
+ * Returns true if every word in sub-group @group has a non-zero bitwise
+ * AND with the corresponding hw->supported_hw_bin[] entry.  The caller is
+ * responsible for ensuring @group < total-cells / @levels.
+ */
+static bool thermal_of_match_hw_bin_group(struct device_node *np,
+					  const struct thermal_hw_bin_info *hw,
+					  unsigned int levels, unsigned int group)
+{
+	unsigned int j;
+	u32 val;
+
+	for (j = 0; j < levels; j++) {
+		if (of_property_read_u32_index(np, "thermal-hw-bin",
+					       group * levels + j, &val))
+			return false;
+		if (!(val & hw->supported_hw_bin[j]))
+			return false;
+	}
+
+	return true;
+}
+
+/**
+ * thermal_of_get_hw_bin_index - find the matching thermal-hw-bin group
+ * @np:      device node for the trip point
+ * @hw:      hardware binning info (may be NULL)
+ * @index:   matched group index, or -1 when no group was checked
+ * @ngroups: number of groups in thermal-hw-bin
+ *
+ * Return: 0 on match or no filtering, 1 when no group matches the running
+ * hardware (the trip is to be skipped), or a negative errno for malformed
+ * properties.  "Skip" is deliberately not an errno so it cannot be confused
+ * with an error such as the -ENODEV returned for an unknown trip type.
+ */
+static int thermal_of_get_hw_bin_index(struct device_node *np,
+				       const struct thermal_hw_bin_info *hw,
+				       int *index, unsigned int *ngroups)
+{
+	unsigned int levels, count_groups, i;
+	int count;
+
+	*index = -1;
+	*ngroups = 0;
+
+	if (!of_property_present(np, "thermal-hw-bin"))
+		return 0;
+	if (!hw) {
+		pr_warn_once("%pOF: thermal-hw-bin ignored without platform hw binning info\n",
+			     np);
+		return 0;
+	}
+
+	levels = hw->supported_hw_bin_count;
+	if (!levels)
+		return -EINVAL;
+
+	count = of_property_count_u32_elems(np, "thermal-hw-bin");
+	if (count <= 0) {
+		pr_err("%pOF: invalid thermal-hw-bin property\n", np);
+		return -EINVAL;
+	}
+	if (count % levels) {
+		pr_err("%pOF: thermal-hw-bin length %d is not a multiple of supported_hw_bin_count %u\n",
+		       np, count, levels);
+		return -EINVAL;
+	}
+
+	count_groups = count / levels;
+	*ngroups = count_groups;
+
+	for (i = 0; i < count_groups; i++) {
+		if (thermal_of_match_hw_bin_group(np, hw, levels, i)) {
+			*index = i;
+			return 0;
+		}
+	}
+
+	return 1;
+}
+
+/**
+ * thermal_of_trip_read_temperature - read trip temperature, with bin support
+ * @np:       device node for the trip point
+ * @hw:       hardware binning info (may be NULL)
+ * @hw_index: matched thermal-hw-bin group index, or -1
+ * @ngroups:  number of thermal-hw-bin groups
+ * @temp:     output temperature in millicelsius
+ *
+ * If a thermal-hw-bin group matched (@hw_index >= 0), the entry of
+ * 'temperature-bin-millicelsius' at @hw_index is used.  Otherwise the scalar
+ * 'temperature' property is used, which is also what kernels without hardware
+ * binning support read.  A bin-only trip with no platform bin info uses the
+ * first 'temperature-bin-millicelsius' entry.
+ *
+ * Return: 0 on success, negative errno on failure.
+ */
+static int thermal_of_trip_read_temperature(struct device_node *np,
+					    const struct thermal_hw_bin_info *hw,
+					    int hw_index, unsigned int ngroups,
+					    s32 *temp)
+{
+	int count_temp;
+	u32 utmp;
+	s32 t;
+
+	count_temp = of_property_count_elems_of_size(np,
+						     "temperature-bin-millicelsius",
+						     sizeof(u32));
+
+	/* A matched hardware bin takes precedence over the plain property. */
+	if (hw && hw_index >= 0 && count_temp >= 0) {
+		if (count_temp != (int)ngroups) {
+			pr_err("%pOF: temperature-bin-millicelsius count %d does not match thermal-hw-bin group count %u\n",
+			       np, count_temp, ngroups);
+			return -EINVAL;
+		}
+
+		if (of_property_read_u32_index(np, "temperature-bin-millicelsius",
+					       hw_index, &utmp))
+			return -EINVAL;
+		*temp = (s32)utmp;
+
+		return 0;
+	}
+
+	/* No bin selected: use the plain property, which is the fallback. */
+	if (!of_property_read_s32(np, "temperature", &t)) {
+		*temp = t;
+		return 0;
+	}
+
+	if (count_temp < 0) {
+		pr_err("%pOF: missing or invalid temperature property\n", np);
+		return -EINVAL;
+	}
+
+	if (!hw) {
+		pr_warn_once("%pOF: temperature-bin-millicelsius requires platform hw binning info; using first entry\n",
+			     np);
+		if (of_property_read_u32_index(np,
+					       "temperature-bin-millicelsius",
+					       0, &utmp))
+			return -EINVAL;
+		*temp = (s32)utmp;
+		return 0;
+	}
+
+	/* Bin-only trip, but no thermal-hw-bin group was selected. */
+	pr_err("%pOF: temperature-bin-millicelsius without a matching thermal-hw-bin\n",
+	       np);
+	return -EINVAL;
+}
+
 static int thermal_of_populate_trip(struct device_node *np,
-				    struct thermal_trip *trip)
+				    struct thermal_trip *trip,
+				    const struct thermal_hw_bin_info *hw)
 {
+	unsigned int ngroups;
+	int hw_index;
 	u32 hysteresis;
 	s32 temperature;
 	int ret;
 
-	ret = of_property_read_s32(np, "temperature", &temperature);
-	if (ret < 0) {
-		pr_err("missing temperature property\n");
+	ret = thermal_of_get_hw_bin_index(np, hw, &hw_index, &ngroups);
+	if (ret < 0)
 		return ret;
+	if (ret > 0 && of_property_present(np, "temperature") &&
+	    of_property_present(np, "temperature-bin-millicelsius")) {
+		/* No group matched: keep the trip at its fallback temperature. */
+		hw_index = -1;
+		ret = 0;
 	}
+	if (ret > 0) {
+		pr_debug("%pOF: trip skipped: no thermal-hw-bin match\n", np);
+		return ret;
+	}
+
+	ret = thermal_of_trip_read_temperature(np, hw, hw_index, ngroups,
+					       &temperature);
+	if (ret)
+		return ret;
 	trip->temperature = temperature;
 
 	ret = of_property_read_u32(np, "hysteresis", &hysteresis);
@@ -94,7 +270,9 @@ static int thermal_of_populate_trip(struct device_node *np,
 	return 0;
 }
 
-static struct thermal_trip *thermal_of_trips_init(struct device_node *np, int *ntrips)
+static struct thermal_trip *thermal_of_trips_init(struct device_node *np,
+						  int *ntrips,
+						  const struct thermal_hw_bin_info *hw)
 {
 	int ret, count;
 
@@ -114,9 +292,12 @@ static struct thermal_trip *thermal_of_trips_init(struct device_node *np, int *n
 
 	count = 0;
 	for_each_child_of_node_scoped(trips, trip) {
-		ret = thermal_of_populate_trip(trip, &tt[count++]);
-		if (ret)
+		ret = thermal_of_populate_trip(trip, &tt[count], hw);
+		if (ret > 0)	/* hw-bin mismatch: skip this trip only */
+			continue;
+		if (ret < 0)
 			return ERR_PTR(ret);
+		count++;
 	}
 
 	*ntrips = count;
@@ -364,27 +545,24 @@ static void thermal_of_zone_unregister(struct thermal_zone_device *tz)
 }
 
 /**
- * thermal_of_zone_register - Register a thermal zone with device node
- * sensor
+ * thermal_of_zone_register_with_bin - Register a thermal zone with device node
+ * sensor and optional hardware binning info
  *
- * The thermal_of_zone_register() parses a device tree given a device
- * node sensor and identifier. It searches for the thermal zone
- * associated to the couple sensor/id and retrieves all the thermal
- * zone properties and registers new thermal zone with those
- * properties.
- *
- * @sensor: A device node pointer corresponding to the sensor in the device tree
- * @id: An integer as sensor identifier
- * @data: A private data to be stored in the thermal zone dedicated private area
- * @ops: A set of thermal sensor ops
+ * @sensor:   A device node pointer corresponding to the sensor in the device tree
+ * @id:       An integer as sensor identifier
+ * @data:     A private data to be stored in the thermal zone dedicated private area
+ * @ops:      A set of thermal sensor ops
+ * @hw_bin_info: Optional hardware binning info for trip filtering (may be NULL)
  *
  * Return: a valid thermal zone structure pointer on success.
  *	- EINVAL: if the device tree thermal description is malformed
  *	- ENOMEM: if one structure can not be allocated
  *	- Other negative errors are returned by the underlying called functions
  */
-static struct thermal_zone_device *thermal_of_zone_register(struct device_node *sensor, int id, void *data,
-							    const struct thermal_zone_device_ops *ops)
+static struct thermal_zone_device *
+thermal_of_zone_register_with_bin(struct device_node *sensor, int id, void *data,
+				  const struct thermal_zone_device_ops *ops,
+				  const struct thermal_hw_bin_info *hw_bin_info)
 {
 	struct thermal_zone_device_ops of_ops = *ops;
 	struct thermal_zone_device *tz;
@@ -403,14 +581,14 @@ static struct thermal_zone_device *thermal_of_zone_register(struct device_node *
 		return ERR_CAST(np);
 	}
 
-	trips = thermal_of_trips_init(np, &ntrips);
+	trips = thermal_of_trips_init(np, &ntrips, hw_bin_info);
 	if (IS_ERR(trips)) {
 		pr_err("Failed to parse trip points for %pOFP id=%d\n", sensor, id);
 		ret = PTR_ERR(trips);
 		goto out_of_node_put;
 	}
 
-	if (!trips)
+	if (!trips || !ntrips)
 		pr_info("No trip points found for %pOFP id=%d\n", sensor, id);
 
 	ret = thermal_of_monitor_init(np, &delay, &pdelay);
@@ -480,15 +658,45 @@ static int devm_thermal_of_zone_match(struct device *dev, void *res,
 /**
  * devm_thermal_of_zone_register - register a thermal tied with the sensor life cycle
  *
- * This function is the device version of the thermal_of_zone_register() function.
+ * This function is the device-managed wrapper around
+ * devm_thermal_of_zone_register_with_bin(), without hardware binning info.
  *
  * @dev: a device structure pointer to sensor to be tied with the thermal zone OF life cycle
  * @sensor_id: the sensor identifier
  * @data: a pointer to a private data to be stored in the thermal zone 'devdata' field
  * @ops: a pointer to the ops structure associated with the sensor
+ *
+ * Return: a valid thermal zone structure pointer on success, or a negative
+ * errno pointer on failure.
  */
 struct thermal_zone_device *devm_thermal_of_zone_register(struct device *dev, int sensor_id, void *data,
 							  const struct thermal_zone_device_ops *ops)
+{
+	return devm_thermal_of_zone_register_with_bin(dev, sensor_id, data,
+						      ops, NULL);
+}
+EXPORT_SYMBOL_GPL(devm_thermal_of_zone_register);
+
+/**
+ * devm_thermal_of_zone_register_with_bin - register a thermal zone with hardware binning info
+ * @dev:         device structure pointer to sensor
+ * @id:          the sensor identifier
+ * @data:        private data stored in the thermal zone 'devdata' field
+ * @ops:         ops structure associated with the sensor
+ * @hw_bin_info: hardware binning info for trip filtering (may be NULL)
+ *
+ * Like devm_thermal_of_zone_register(), but passes @hw_bin_info to the
+ * trip-point parser so that trips can be filtered and per-bin temperatures
+ * selected at zone registration time.  Use this when fuse values are read
+ * before zone registration (e.g. in a platform driver's probe function).
+ *
+ * Return: a valid thermal zone structure pointer on success, or a negative
+ * errno pointer on failure.
+ */
+struct thermal_zone_device *
+devm_thermal_of_zone_register_with_bin(struct device *dev, int id, void *data,
+				       const struct thermal_zone_device_ops *ops,
+				       const struct thermal_hw_bin_info *hw_bin_info)
 {
 	struct thermal_zone_device **ptr, *tzd;
 
@@ -497,7 +705,8 @@ struct thermal_zone_device *devm_thermal_of_zone_register(struct device *dev, in
 	if (!ptr)
 		return ERR_PTR(-ENOMEM);
 
-	tzd = thermal_of_zone_register(dev->of_node, sensor_id, data, ops);
+	tzd = thermal_of_zone_register_with_bin(dev->of_node, id, data,
+						ops, hw_bin_info);
 	if (IS_ERR(tzd)) {
 		devres_free(ptr);
 		return tzd;
@@ -508,7 +717,7 @@ struct thermal_zone_device *devm_thermal_of_zone_register(struct device *dev, in
 
 	return tzd;
 }
-EXPORT_SYMBOL_GPL(devm_thermal_of_zone_register);
+EXPORT_SYMBOL_GPL(devm_thermal_of_zone_register_with_bin);
 
 /**
  * devm_thermal_of_zone_unregister - Resource managed version of
diff --git a/include/linux/thermal.h b/include/linux/thermal.h
index 306ad17aed89..5862e179aa63 100644
--- a/include/linux/thermal.h
+++ b/include/linux/thermal.h
@@ -86,6 +86,23 @@ struct thermal_trip {
 #define THERMAL_TRIP_PRIV_TO_INT(_val_)	(uintptr_t)(_val_)
 #define THERMAL_INT_TO_TRIP_PRIV(_val_)	(void *)(uintptr_t)(_val_)
 
+/* Matches the maxItems: 4 constraint on the thermal-hw-bin binding. */
+#define THERMAL_HW_BIN_MAX_LEVELS	4
+
+/**
+ * struct thermal_hw_bin_info - platform-specific hardware binning description
+ * @supported_hw_bin: array of bitfields identifying the running hardware version
+ * @supported_hw_bin_count: number of valid entries in @supported_hw_bin
+ *
+ * Filled by platform code that decodes SoC revision / fuse information.
+ * Shared with the thermal OF parser to filter trip points and select
+ * per-bin temperatures via the thermal-hw-bin / temperature-bin-millicelsius DT properties.
+ */
+struct thermal_hw_bin_info {
+	const u32	*supported_hw_bin;
+	unsigned int	 supported_hw_bin_count;
+};
+
 struct cooling_spec {
 	unsigned long upper;	/* Highest cooling state  */
 	unsigned long lower;	/* Lowest cooling state  */
@@ -216,6 +233,12 @@ devm_thermal_of_child_cooling_device_register(struct device *dev,
 					      struct device_node *np,
 					      const char *type, void *devdata,
 					      const struct thermal_cooling_device_ops *ops);
+
+struct thermal_zone_device *
+devm_thermal_of_zone_register_with_bin(struct device *dev, int id, void *data,
+				       const struct thermal_zone_device_ops *ops,
+				       const struct thermal_hw_bin_info *hw_bin_info);
+
 #else
 
 static inline
@@ -254,6 +277,15 @@ devm_thermal_of_child_cooling_device_register(struct device *dev,
 {
 	return ERR_PTR(-ENODEV);
 }
+
+static inline struct thermal_zone_device *
+devm_thermal_of_zone_register_with_bin(struct device *dev, int id, void *data,
+				       const struct thermal_zone_device_ops *ops,
+				       const struct thermal_hw_bin_info *hw_bin_info)
+{
+	return devm_thermal_of_zone_register(dev, id, data, ops);
+}
+
 #endif
 
 int for_each_thermal_trip(struct thermal_zone_device *tz,

-- 
2.34.1

