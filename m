Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902481;
	b=vVMAlyURVqGBwNnLpO0znqzgvmhtmVHlMAN4F8DD3aF36mJbZQPYOtzcZ5o3+tPzEud/
	 u4ooNukvGt0pkQgLL5ijbs29PokJU+JlOuRsgmVx64LAscFK0XbZeD8uRjp7n85x6uq1w
	 KPnw7olPrTtfJRaJFqUEn/aPHMHW/6QEtALwTOptmbkf4qS0EZ7vyYvC1vDJRxaMpf06z
	 Z+O1gGoCVWPabsvtMX4LRYx9AMuF5r+93tiPPHR84SfvG7Ob4BQegWMM9PaIXLzKMJb1/
	 5JLgcqlqGkxJ4EBV/HitrM+DMGtIRT+HGAhbseHeIszv0NZn7qynIXL0vUVHKOEEl+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902481;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VEO1uPmxqfQx+DMm00odI66O2j+lj7AD7bSec8S91oU=;
	b=cdiR/eKkBCyJoq2/ZvQ8DSRoahZqrFkWWo6vCqLochUDYNrZmPZXY9M9c9XojI2qXGfV
	 Ye5e1QwwINerJ9a0ieUuc/rHVnzlz30oXhPLd3nGvAlzAfLOehBYSC12Gff2qL9fq1En7
	 c8Cxns0osTYi27zUZIGpY03qlilIK3Wfrnu/6IRW4fFEgkE7ZEOzlyb46gNTLaiNtCii9
	 4OR2UdSFLenmt4HNAh9nHefqGl2ZtPXMbMq9aeRH6ttOoraI0VArcAVvqpxUdwMFmrUX7
	 r+PL409GvxVmaaaAnT0wRR5iB5QAH69JHlfpb3+f5O38JQY4DG5LfjtyQoGW0B3KL5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PRGPCwWh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AJfhjsaN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10F74606A334
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 11:34:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10F74606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PRGPCwWh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AJfhjsaN
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA8srSK008294
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 11:34:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=VEO1uPmxqfQ
	x+DMm00odI66O2j+lj7AD7bSec8S91oU=; b=PRGPCwWhVZ7ah+o0HvhwKtyKXps
	1nGqzlUPNGKAGUbYSI+REgJue3A1V8tYWkwQUmpx3/cYBZwHNPdVxpDEs2+cRdje
	CAiCrm30ctqMP6rDp8RF+sVsoTC7DlcBGS6jz+OaMoYsuUNs+DHUy5OQY6yYx2nP
	mNzJZS2b910V2Er3q/BY8dWcnrQE9VZfmNfe/j5mqTi0G/5wTqd3aw6MTBF+stDF
	/5c71yWYxzB4trerpDn0I33aOPCyITpViHaq7bgtNq0j0gvGjJXZ+OC+/F1YV9pl
	3Qw+1DL+FkgasJi4K5YH+QkQ+5296AiFSfqx3W7ImneQ2asHmqCK4Em9Pbw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfcg03bmk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 11:34:39 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f3fd180b58so25784305ad.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 03:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796902479; x=1797507279; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VEO1uPmxqfQx+DMm00odI66O2j+lj7AD7bSec8S91oU=;
        b=AJfhjsaN7KWbEBSN9Z7cbTJA4SPyNeeICegB5twfthSyQIW9nxhtvJw/bOHI74jbs5
         ugHPju9UYTF2XNsbs2aZldsYP9d/ufAtzSYLxaeIcFSD/bCaDBUxuzVy61md6t3cBeYM
         n+MXynXixC62fvF07V8UGa5GWCtJL8kKJx0Yy+BGSjVcN1RzBZ6tiosfZgSxlOZjLSeb
         CvNbeNTe7+VAcyvdwYL2SBNJ56sY7TW7gJVCb3ZOKWkFxP99bxypqNcCCJ2pag5g3iWu
         8244Utm2418Q6NZJ95aX13o9dyVT9vWamERQ4PWg46w6NJm2iFwiao2CsLe9vM4R3cp2
         93vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902479; x=1797507279;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VEO1uPmxqfQx+DMm00odI66O2j+lj7AD7bSec8S91oU=;
        b=E6padvsx12oEEua181UNtudxjAi94wpOortlP6o8xThcQmmJKw2DuWhUaNyx1BMcND
         EVY6DUu7pYqPowv9aIn5kKOLIHOKkS5vBsMzAkugZlD5FYknJOK6fypnIQ6/Srad7nRz
         KjH3Rp3//H+j42cyltHI7CJ4P5VBTg76SeurlOidEcKYe4TsxsNB0BKYn5Vn5f2zIcrF
         tZzhuKsOj/40E9C6c5K+mPLIkRuy39zYmfXlMaaUGFQSgXqUjxo0f0sfN23Dl9BOh7KD
         EuDJSPfGhzX1ukqkhL47o2IYIddo9YZzp4bWzwtWwUKYMFyOjG4wrO1+h8Y7xN5/EB4j
         w9vQ==
X-Forwarded-Encrypted: i=1; AL+hErFPdQptdrTuMrptW+fHmwYJqVJPVL4Sj99IyebI0zViub6PpP2QOgiIMTZaoUgDOLWrkpz6U5YeGC5v@vger.kernel.org
X-Gm-Message-State: AB4q+uF/YBoyldsOanuTpyHhNxZEgXfVjqLpUBWJerddEVrjPCS9dYp6
	60+4ZkSCl5NN5wNuM9AxMmE/sEOCK8AcIRLdqpZDX3wbJMcM9hff0FFrdA4c8lpNa4s7OWkx1GY
	9bo0WgKo4RtQa5A7sbEVeiNQ4f52+O0AGSAdk44CMAIBfk0pQkTx6rXNDaSDT7mI6
X-Gm-Gg: AZFdTZfh4IfbGFd09Hr+QVwJCE/iPXUbtXAtbh58uI+CGWLflI5qGYdjUGU2xjYi75l
	eYzxjDZdXh90KBC36P4SqcaNg/xnYP8oV9uT/+6HzoyE93FcEHQBFzA1wEPBw/Eq/iKWXSYTprI
	qGya4QaM8rpYenogbi5n6syBgRji6jZhQ+vFc1ypVCAIJ9Zy5hi5JZjUIJHev2bh6hD9+BX6SRv
	2CYGtIYpcXWalUtR8wqx1WLPSojYMXFqj0aMS/pfqgWwFHXv/sUt68zmESmeUUZ12c/EAdpZkMt
	yZ3F6ybmFb5EzxwZX/0ZPNeiNKBi2D4xjwT4Aj4qQytitN4ooWC+WGSgoTva6VBt5hAfYUQL7A+
	6EPfwu+Fi+AQl22h33+H4ryNthU/iVvYFUyJUzYJUDAFDq7UJko36H+U3SdMsxCLy5xQONyxNI/
	UgZYsryg==
X-Received: by 2002:a17:903:1b6f:b0:2f0:6576:280f with SMTP id d9443c01a7336-2f42c3ebbafmr61969875ad.19.1796902478795;
        Thu, 10 Dec 2026 03:34:38 -0800 (PST)
X-Received: by 2002:a17:903:1b6f:b0:2f0:6576:280f with SMTP id d9443c01a7336-2f42c3ebbafmr61969535ad.19.1796902478299;
        Thu, 10 Dec 2026 03:34:38 -0800 (PST)
Received: from hyiwei.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c4124bdsm38329545ad.73.2026.12.10.03.34.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:34:38 -0800 (PST)
From: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
To: sudeep.holla@kernel.org, cristian.marussi@arm.com, james.morse@arm.com,
        ben.horgan@arm.com, andre.przywara@arm.com
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        reinette.chatre@intel.com, fenghuay@nvidia.com,
        arm-scmi@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        yin.li@oss.qualcomm.com, Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Subject: [RFC PATCH 2/4] dt-bindings: arm: mpam-msc: Add arm,mpam-fb property
Date: Thu, 10 Dec 2026 19:34:17 +0800
Message-ID: <20261210113420.128-3-huang.yiwei@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210113420.128-1-huang.yiwei@oss.qualcomm.com>
References: <20261210113420.128-1-huang.yiwei@oss.qualcomm.com>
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
X-Proofpoint-GUID: cx3cTD2FTYleXnX6PwP6xuVT1LdmT4GR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX8hlm20uuJHbu
 flgZoLVqllF0DgQ3uZ+xCX35BK3EJyE56r/Ev41AvKXVmxqifpsAcKDOxoT72q6lM6eJiLTycAR
 aRw89FGGicgpD0VUY4nj+G+/dxAMGxnkL+EyEm5kbbe7umllio+rNCeasyj00OXHcEyQRCsVZjE
 Xo6b6UNXh/mlp70bthJKGELjNgaHNFPs4DcOJcYhFBjptPJPweqoJqFw1aJIWO/GEqHK/JlyjOP
 3FHYQuZQokkTkpzc+OobEhtEZZTmdqtt8VyQgKKzTlbWbccfD91FCubxcruiqd73ne7qxrVeo3m
 PiHpwyZCCF2AmPEtbq6UnI1d+6Y0pOQcqctiGznBYp41XzUxymNtOVuKY9O/605Ph/Q6s89VdI8
 dUT9vvNkRTx3OTqeX31xsEIc1rtVkvrsRA1bHWk+JPZrmNiyHOCciEytlsIJyeTzKRKHrVrmV0m
 RECooh/lAFHlAKc7V1w==
X-Proofpoint-ORIG-GUID: cx3cTD2FTYleXnX6PwP6xuVT1LdmT4GR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX0qx3jw9mquXt
 KOmd8zaIAXSUO0rmyURkGEXBBVBPzADrd1W9y9cufBFKpmCapTNaDJaySH6GaODD6xBhGHucwbw
 LdgK0qZHAqOHcSVekkICr8shkxcr/2E=
X-Authority-Analysis: v=2.4 cv=FoiQbGrq c=1 sm=1 tr=0 ts=6b1a8e4f cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=xHqfYA4cmVth5nbKHggA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1011 impostorscore=0 adultscore=0
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100045

Add the 'arm,mpam-fb' property to describe an MSC whose registers are
accessed through the SCMI MPAM protocol. The property contains a phandle
to the SCMI MPAM protocol node and the MSC identifier used by firmware.

Allow MPAM MSC nodes to use 'arm,mpam-fb' in place of 'reg', and add an
example for a firmware-backed MSC.

Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
---
 .../devicetree/bindings/arm/arm,mpam-msc.yaml | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml b/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml
index b52599b47a1c..78ce166f6692 100644
--- a/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml
+++ b/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml
@@ -27,11 +27,28 @@ properties:
     description: A memory region containing registers as defined in the MPAM
       specification.
 
+  arm,mpam-fb:
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    items:
+      - items:
+          - description: phandle to the SCMI MPAM protocol node
+          - description: MSC identifier used by the firmware
+    description:
+      The MSC registers are not memory mapped, but are accessed through
+      firmware using the MPAM Firmware-backed (Fb) profile over SCMI. For more
+      information, see the Arm MPAM-Fb specification (DEN0144).
+
   arm,not-ready-us:
     description: The maximum time in microseconds for monitoring data to be
       accurate after a settings change. For more information, see the
       Not-Ready (NRDY) bit description in the MPAM specification.
 
+oneOf:
+  - required:
+      - reg
+  - required:
+      - arm,mpam-fb
+
 additionalProperties: false
 
 examples:
@@ -59,4 +76,17 @@ examples:
         arm,not-ready-us = <10>;
     };
 
+    L2: cache-controller {
+        compatible = "foo,a-l2-cache", "cache";
+        cache-level = <2>;
+        cache-unified;
+
+        msc {
+            compatible = "arm,mpam-msc";
+            arm,mpam-fb = <&scmi_mpam 0>;
+            arm,not-ready-us = <100>;
+            /* CPU affinity implied by parent cache node  */
+        };
+    };
+
 ...
-- 
2.43.0

