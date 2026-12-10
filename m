Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902471;
	b=N4vgBF6xmXVo/UPKkc4OCPH4O5judA3halslBi0s1oJ9n/q1IE5yqEEG/AZ0QygTda+X
	 C6lOQRoRMO6TVHCkn/VuX8TujU4TvqdL6rxb8eNu6GYTWJfv7icGwx2NMHD05uxpI3nbk
	 yTpoQ76U4JKxSf7UPySiuBM9jGebrBWsNWHbRn8w1JLuzb0CJ03Vf4g5UzF4HX7xdVFG/
	 gmoobCq3DxxT68ncztan/guL8kYTg+A/3tA2OkhMv3uOyZBbNriE4/nihWROctiHSeVlW
	 WSpy+PkNOEgPLleb96zP9FjGhXsNniB5HCsM+StBYw7a5+uAdonVHgJ453Xo+ip0QuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902471;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pyX2m4PbBcKnMs1NSKPt8iw+QG51NgonAhAvx115dNo=;
	b=nsRVceaNGYIPpcVvBItgrj+6LjkItzjPmaYKqJTb9jUeEl1Gp6aeV3zDXxyEX72odilA
	 Y3HNlZZ5oTI2t7AzI8voCgZr4QYmhGX7gH4J78QjJDK4yxHNc8bR1JlA95tFLe/DSTK9G
	 Sl9HwkGW4GP3jJ1SQpaC33VrUuQEDrcRpFhQYozf5QHgiU9xZh7/nHkIWdnJNFxEHjeEo
	 95i488+BFXJOl3H0OcY/WrTeOfTQTkQW61YDcOFWNEQzAnGAWTvkxsD4S2ZXsUXNEhQLb
	 BULo2j5u6uwUtL7AOK1Xdhs+Jjk9yEXZA0LfHGVzS54lv3T5WR2rLhKDyU+K+Z/kWfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WygcGSpC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Won6K+17;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F415D606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 11:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F415D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WygcGSpC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Won6K+17
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6U3El2749085
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 11:34:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=pyX2m4PbBcKnMs1NSKPt8iw+QG51NgonAhA
	vx115dNo=; b=WygcGSpCfzzOflma+n2jtWTWoF7k3YB9hyjKf+SfQzkDtZQUeMc
	r+qWM03FCyQZ6jSpm85TY112/M3MaQkhpfA8eGf6aThuLgrDoC7De66znNyMqYic
	vyCJhRxX9RKkcDbCkia6sy/avlin5jjhYZ/alwRhj32+NKn1POnIS2XsbS8PavyI
	rtLR1sgmcc7ZNfVORPRvYIpUJVCRHZ46DO3w6u+HxuP0MNH9IJDMGi119nHqeilQ
	lVZA9nwpKxyB1ZY7eqnQUr115eT8gBqVie5bIIrmI9yNiHw0+JaayCjIFvE3iY31
	kNzxNvuE1R+NfsdjSrrZEzVlK79id+i9geA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3bbygw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 11:34:29 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f040c6e0ceso18808345ad.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 03:34:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796902468; x=1797507268; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pyX2m4PbBcKnMs1NSKPt8iw+QG51NgonAhAvx115dNo=;
        b=Won6K+17/wYXjp6toinBcI4Q3ztx3Lnp4yAgbFy4Cl03thq1I5q/SiyIbGJDpAjzxf
         J6WZs2La4Ffh+9YJPl4c5i5o4Cskqm9AfZ+rXWRqPL8v6uSjhvAM1o53sq3fgefh1V7o
         k1ZDe09h7qi/KNA84WHo9Dsr/c+qsyiRAVAU88nlOgPgT8Kqxm6bz+oISywoBB+oE19e
         SIB+eae5UEv62Hwb+B40Cumcxjsd7Tt/R5YsJzAC1ZhVE5Q/vz4ZUXLzmKSyxM9bZJgg
         YELN8H3ZvtkUsQCV0DT99gPnp00mJi3+5Gb34u/o86s6CkGrCbtpYydP4H7MKhc4oCPE
         xzwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902468; x=1797507268;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pyX2m4PbBcKnMs1NSKPt8iw+QG51NgonAhAvx115dNo=;
        b=k/5LZ0wgr4Y4R7AJfSZuQOO9RA/YjJ1YaFBM3Qorg3Y+nEc+r/3nF4m+mCa8cGkN9D
         cVCp8kXifKgPFaN2kRjNAnBokQfRnZ2cxFKVz/rta2+LhEJQyeWPV9Tnw98f6flQBvnE
         zGQ5iKGhSn3OBtonWo40IEYHSNkH6qHm1oJOrEg6kMzHxIMdi/p1xcvzZ6rP0cMhxAwq
         d4wgeemlki2FeouV4ti4Mx6ZQZ4QeCpA4bHmipLf5zbv09Hn5tWBnVK4vNBGvWT4Z7DC
         1L+8WV/SReJV3sVztfXBhmdPNp7qQyO7VKoBrMCMfQH5yUn9at5wsAPcRzHCcksgP0I8
         dGMg==
X-Forwarded-Encrypted: i=1; AL+hErHwX3bDbm/YoMgBroCcHjSR4S3uXONeGe9uSooAORwZtpS6vx03Yj4Bo6VEJwnSvA6hvNfXRXR43W6k@vger.kernel.org
X-Gm-Message-State: AB4q+uFBpWg/WIt6IMWHHDcDnjvthMxZLg0Mu+bykR092UbpXzDiC2Sr
	HLtWnGX0quPl/XOgNM1wzeKZsdqiGdsrmB9o9KSxjk1dVtl2tbEISNkUZ0L/4KdK/y/3j6jnqrU
	YjJOIeXW8SXAOB3VTKzybIFBTCrGd7QIXMkhLGuIRz/E/EmbHuuvaHB4ebNZRSAKU
X-Gm-Gg: AZFdTZeDoYcFQoykpzVBb5Bv0PkQeow7Y/+toFqIfWSWa4OJWqxDAmb6JgWGSYqkfEj
	SeZXqBPPPCdJUHQoqssx4/08IteEFUFWV5tckZ7L9iW/ZHKUNwJv8PIC7VHqzch7M9aUZovN7X4
	Qrf0Zd9YqDsE5wIvaVKPXTS2jicPzsRoT14x7PGtpVO1E7Ki1eEfNk658ZFV8zxgEOWxa2tMVr2
	oLo/GtueAMNRKDZhPsrTTB89ngMunuU7T0bj5NbLkMU1Pm0TgFORZ7TOMX3ldcJCCNVeGQZ+mbY
	rLJy3etnm4SMmGTbkiejfq2xZor8Vt/rbvqPzNM7lTtIikfi/Pbq/V/xMMKE33EEHPd+E7VsOOD
	Em/L+v90/TpxGSFIyNynZRNOz1GRlwD2OnK0Ah9rWI3yOoa/Q7dM2PAb5/wD6l7SJaG92AfbhIb
	mh3TW6bw==
X-Received: by 2002:a17:903:40c9:b0:2ee:81:1712 with SMTP id d9443c01a7336-2f42c54580amr48945835ad.58.1796902468413;
        Thu, 10 Dec 2026 03:34:28 -0800 (PST)
X-Received: by 2002:a17:903:40c9:b0:2ee:81:1712 with SMTP id d9443c01a7336-2f42c54580amr48945545ad.58.1796902467912;
        Thu, 10 Dec 2026 03:34:27 -0800 (PST)
Received: from hyiwei.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c4124bdsm38329545ad.73.2026.12.10.03.34.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:34:27 -0800 (PST)
From: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
To: sudeep.holla@kernel.org, cristian.marussi@arm.com, james.morse@arm.com,
        ben.horgan@arm.com, andre.przywara@arm.com
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        reinette.chatre@intel.com, fenghuay@nvidia.com,
        arm-scmi@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        yin.li@oss.qualcomm.com, Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Subject: [RFC PATCH 0/4] arm_mpam: Add MPAM-Fb support over SCMI
Date: Thu, 10 Dec 2026 19:34:15 +0800
Message-ID: <20261210113420.128-1-huang.yiwei@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX/4sXAbxRfBJ8
 1U5tosRKMYibRlEJ7GzQ8X7Vo3Fc5tMF2EC8xiNoGzUeTMWv9ktZxy5ypG+Lmaet58CC+QRgBCc
 cTL3wLXlqCMDZIcriKrLmWKUeLVv6r4=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b1a8e45 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=8rNOQlbNFFdjXNNfj68A:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: aBEgCcIhR_0kPPx8m12rP3dh5Ci8-0En
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX7FZ8kRovgt63
 mdtThNCJCoOA3STvcU937zP8N+2gOvZPSD50E6E+fHqxJbICvarLdh8i8I4NlmiWNkX0E2xbJ8z
 sNjeEQiCu5/fGNtf6xGcQKrUbrnMhci9ctF0pXSOY30pBB5/zhzwuisjglZIGnHq6h3fdrrtLuI
 2DNWXb5/VhELYKW8432ew3uwMLZ154C0kqwaW84wVXW73E29Xh4BncNn5y5GU7gAuN1zdzsQOWk
 ACJasft3b5vWt2kDzJjUFwvumuEWvCwfI5vXF4FsFF+nSnZPXWyc4KqyJWzd5mEybQDzL+skI5R
 8pDYqlszcxlBdI4IeV8ALexZA0e/jvzxMYj5dbYnrzXkSKvd1bWfd6ZGs0sbxIhp0644mBaaVSK
 qGDM0QdSNyr4KNfgIBRXUN70v5B/R6EOQgdKgF0y9Xe/hcy+mF+cntbL16w2ly7APxZF/JO3vEE
 C7KcBzvb1zSSXURplbA==
X-Proofpoint-ORIG-GUID: aBEgCcIhR_0kPPx8m12rP3dh5Ci8-0En
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100045

The Arm MPAM Firmware-backed (Fb) profile (DEN0144) lets the OS access
the registers of MPAM Memory System Components (MSCs) through firmware.

The MPAM driver already supports MPAM-Fb MSCs described by ACPI, using
a PCC channel as the transport. On DeviceTree systems the firmware
implements the profile as SCMI protocol 0x1a instead. This series adds
support for that transport:

 - Patches 1-2 describe the SCMI MPAM protocol node, and add an
   'arm,mpam-fb' property to the MSC binding, referencing that node and
   giving the MSC identifier used by the firmware. An MSC is described
   by either 'reg' or 'arm,mpam-fb'.

 - Patch 3 adds the SCMI MPAM protocol, with the MPAM_MSC_READ and
   MPAM_MSC_WRITE commands.

 - Patch 4 adds an SCMI driver for the protocol to the MPAM driver, and
   routes the register accesses of MSCs with an 'arm,mpam-fb' property
   through it. The PCC path is unchanged.

Patches 2 and 4 are based on the MPAM DeviceTree support series, which is
not merged yet, so this is sent as an RFC:

  https://lore.kernel.org/all/20261109-mpam-resctrl-dt-knp-support-v5-0-150335a79381@oss.qualcomm.com

Patches 1 and 3 do not depend on it. The series is based on v7.4-rc6.

Huang Yiwei (3):
  dt-bindings: firmware: arm,scmi: Add MPAM protocol
  dt-bindings: arm: mpam-msc: Add arm,mpam-fb property
  arm_mpam: Add MPAM-Fb over SCMI transport

James Morse (1):
  firmware: arm_scmi: Add SCMI protocol support for MPAM-Fb

 .../devicetree/bindings/arm/arm,mpam-msc.yaml |  30 ++++
 .../bindings/firmware/arm,scmi.yaml           |  12 ++
 drivers/firmware/arm_scmi/Makefile            |   2 +-
 drivers/firmware/arm_scmi/driver.c            |   2 +
 drivers/firmware/arm_scmi/mpam.c              | 157 ++++++++++++++++++
 drivers/firmware/arm_scmi/protocols.h         |   1 +
 drivers/resctrl/mpam_devices.c                |  39 ++++-
 drivers/resctrl/mpam_fb.c                     | 145 +++++++++++++++-
 drivers/resctrl/mpam_internal.h               |  23 +++
 include/linux/arm_mpam.h                      |   1 +
 include/linux/scmi_protocol.h                 |  16 ++
 11 files changed, 413 insertions(+), 15 deletions(-)
 create mode 100644 drivers/firmware/arm_scmi/mpam.c


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
prerequisite-patch-id: dea7c3ecb6d7a73f606d340e5f9bbaf45bfb9351
prerequisite-patch-id: a1a862d0dba54bfee9960ee48525f09a1e0df036
prerequisite-patch-id: 648c6fa3bc170270daeb71d793ce761ea2645c33
prerequisite-patch-id: 0851f9cf75c8f7c84bc8150105bc885b46d8a8cb
prerequisite-patch-id: c530298351990d54fba91f4a9ae82f998b2a1754
prerequisite-patch-id: 5a7e0ca6c37c76920991e96d56cf71dba57c9765
prerequisite-patch-id: be39bbbdd2063621cb0fb2d8fda832974617394d
-- 
2.43.0

