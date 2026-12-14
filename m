Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260262;
	b=IcVN1S2hBO+hffLSZC76SOpsAxsTg8kklMTu2qfhWk8TuVVi3O8dnS+BDkLFa2CC2QwP
	 puj2UW3r3mZ8JKlWIE4mYgYAQI2QKHa+iC5wBqt481O7RSgWGyqppHHai1MI8EnVQYtMs
	 RgLKx98P9Uxx/A/KqecKUE8jykry0p27EWHR8KrxbtQffoQlMnhBNnWGsYCzF1osjSDT7
	 h726C4fN/8BjSR9x0IQOLnjoFPc53MLb/hKsRGkbzP36zFpOX5e/OfDN5qnM4z0bh/uhu
	 AkhszEak+L2EvB1jD2199ZBiPAXPM3J5hCLQAt5+5CPDizKdPKQ4JZvdiFPzibv+7BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260262;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=e9XzHS3s35YW3R4w84PlLEUy4Dd3kchl/YOkfGPOWTM=;
	b=Y2QMG0JGY5niKJOzcO74nz1v/+7ONzSKzb/HxQSh4GlkkgaEVmKxkevkw9JKioN7Pe7p
	 ggEE8ACx14ZcBt3olWNtCGRXdaAOpzmlGy9y5FvMMBEX9b/gnUgKMVEv2yQXBljyQF8D+
	 vHdAt3FVlLfzAeai80sequN0aG9mOE/2yLJtO0Itls6xjwuNZdPDmnPNo795CUh2FG+im
	 jxG0wukBUjf5UOiC6EazTYWlMOF+vuwBQqXT/5rAJKpFUU5pePyPihJydmuiCdOFLsz7y
	 6gWtoHVYD/3N1zRv70HLjEIlzPcgwWygwGFv5iveyf5BJGg6flMreIBSsp//FLMxMow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QIPUVNI6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fg3oOLum;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51D0D606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51D0D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QIPUVNI6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fg3oOLum
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjxIX2297637
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:57:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	e9XzHS3s35YW3R4w84PlLEUy4Dd3kchl/YOkfGPOWTM=; b=QIPUVNI61C8nEmqi
	J6DmdKP1P7SFednA7p2Wt/r1gDMvUvVH/AdNbJKwPYwibsoUvUdIV83swMJC/3qu
	M4GpLlj2VlE13W945ibKQbrwIBJ+2lCy4lBUGGYxxKVHc7aD+s9R1HIP7KCQut5r
	P2zeIKny089A1Vbb5S0GTz8o1yeVjPAbCXnHqM/GnM9GbwnBDqRae9w5O3/Yi7JR
	UWXz+uTbK/Q+qJRA5bm2ROpvrO276Y4W0Q3W4cDyN9X9rsguNS+V8L12hSH3+VU7
	uGOZqIL8gP3y3wMgB1WVm7+kuAD6BL+uMABXBA6Ac51U840P2g7DLMLD2bp0NfmZ
	YgniPQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu986x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:57:41 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so1610704a91.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:57:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260260; x=1797865060; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e9XzHS3s35YW3R4w84PlLEUy4Dd3kchl/YOkfGPOWTM=;
        b=fg3oOLumz+ybvx+jy6QELYrBs1AMf6UcDGCEYCPNpMH9ryPuHscYYUEYynS6KIPaMz
         96dKyMREFyoiK3yF+KZcJn4QBl8DFYBVGSI+5REHHiZxUkTu/mlkAqWR+p5XoqKAcjR/
         oXVcuiwrkVSMkT+q42ctPqslBYFaJQAuXLHxlJI0rzXorf8ETHaZ2hkRItx4uKeb6O4G
         6AiNYHI3xcD5f/NDpw7LvMgTihauGxlYB6Fol7SRSXCmJs8ADS3kwn07Gm6/8xoK0miw
         ekv2u54t+8hjjC8rNHlS7TnJLLs1wxaT1CqEW6K7dj75A/US4p98JKpTdbC/unCj5Uio
         YOMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260260; x=1797865060;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e9XzHS3s35YW3R4w84PlLEUy4Dd3kchl/YOkfGPOWTM=;
        b=bOjmwXNfTpa8CBcjGLbnVBc9VEAwsSId2tY2DfHo0w4Nz5mh1/BCiZYtJXUtjYXZHd
         w0Bbqhq9sgB3x9AJtPKmuDLwB6VW3keDIaTqsg+OkQPsjQTiGWKjWe9fs5bCB7kKSNDf
         KQ1E5cgEQehA2xTvYSFyIuxSHETTQqOfldEP4x1FkqkhKhopfIeObrXBNjc/R6o43ScB
         NAYlHIUcaXA/RuL/B6yMqukIOBh/d63eMLJmnBhvucXkjTOFdizk2idA5kYOo9VKgdsT
         ZRZJW5e8+jgFDll3TW9yDGFIk9Wd4o6Z8auFP94O3rvMIdFWQMkzkgKH1uR2Z/5Hl2T+
         G/Vg==
X-Forwarded-Encrypted: i=1; AL+hErEXgWLctCjwj69CCW3dqruhXhI+gxqKQszYlkelfN3x7mC3jQH3Rim5uPY33WglsRY1Goo0eSj9rYDj@vger.kernel.org
X-Gm-Message-State: AB4q+uGL3xIMG2+bTVnUHJrxKpuK/k44P2/b2jQZ4XRDCsBbCjkmtZid
	vT+PZGhIMxZbfR+026gVcwiZCmQ5WlcA6v+fgySDNO6HXXcKGXwHQ5dYl+yh1wR1mKkKaFdimBc
	ZfYoptgmZGSHy3A8t8yxD6HNRg9+QKEruHZV0DNdQxmRvpmP4SwTqFrzQ1FKpgpY+
X-Gm-Gg: AZFdTZfP2FkiBPjxjN+o1dOPyYwq+Z8ZjfKwy++oNZ5rdHWGrePRKlYXEmcaJJttOHA
	kpKm0Up2OJXalhLZIC/bd+F7O5d8Azc5xVCAjbdzNUd0Dc/bSV0KqTBHCUC3ODEMqlYs6vEq3CP
	BZsU8iMstNdpObxfgoezIWI/DIMhUQVarjeo5VTfq6oqM/HY3eXxZCHc/LCof1wL/WnpI6BNIbt
	NgLbyWQ5b2LeZKpZ7kQy5i1jAFfXvp+UhJLQVDJAI9O2uoZttRzwDteOWAwXGzu+hXKzS0+YuZG
	MrS3b76XOx03wgMw2EsN4vFW6jgcTPuum4h3gXwq02/pbBIqPR8+XuEYADAHrG1NJUbktEHbvvY
	3l3Vbb/PnXtm5SxsWUB5rKBgYjfhg3EvBVJGgwuBwrsp+X24TkXPPuJst9EVLql2SODTq4y27mk
	7qFHXpZ/jfBuVF774VCMau0J12WAyT0JWS
X-Received: by 2002:a17:90a:c2c7:b0:3b8:e0a6:2046 with SMTP id 98e67ed59e1d1-3b8ea025b24mr4685908a91.32.1797260260123;
        Mon, 14 Dec 2026 06:57:40 -0800 (PST)
X-Received: by 2002:a17:90a:c2c7:b0:3b8:e0a6:2046 with SMTP id 98e67ed59e1d1-3b8ea025b24mr4685855a91.32.1797260259527;
        Mon, 14 Dec 2026 06:57:39 -0800 (PST)
Received: from yli42-gv.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b6221dasm265609a91.14.2026.12.14.06.57.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:57:39 -0800 (PST)
From: Yin Li <yin.li@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:55:29 +0800
Subject: [PATCH v6 1/6] dt-bindings: arm: Add MPAM MSC binding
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
Message-Id: <20261214-mpam-resctrl-dt-knp-support-v6-1-d66399ede171@oss.qualcomm.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
In-Reply-To: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
To: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Ben Horgan <ben.horgan@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>,
        Johan Hovold <johan@kernel.org>, Conor Dooley <conor@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Yin Li <yin.li@oss.qualcomm.com>, Andre Przywara <andre.przywara@arm.com>,
        Drew Fustini <fustini@kernel.org>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797260232; l=3721;
 i=yin.li@oss.qualcomm.com; s=20260811; h=from:subject:message-id;
 bh=b83QZ87lvDW7cVqZFQ78BzpHRgeIAf3mNUnBNSqgzMY=;
 b=LCXQcIJT92QGtwN7uDBMhIJaMHTqi2OhziuHld3nId6p0MrIUaDzLDcwfJvShk0Etc4a+YJXp
 RHXKNenT8DXBiS0sAa5VgQFBkKfbahvTtDLl4pea/PjFyAdI5C+a3i6
X-Developer-Key: i=yin.li@oss.qualcomm.com; a=ed25519;
 pk=e/2LM97aSWGBMrxY240URBi9Zi8/kL5hXgB+VHkYvW0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfXwTr3rqnsY+Q/
 z9bkl8d0jVd73eW8rGitfqg0CHRAoGDC5vbxRQSGeHUxCvuAqJbQQuZaJkh4o6KGlO2aM36bFVu
 i9W4rTzGQzp+I8I5LwYM5G58nZnrQ5NBZD5AQHYUL4UkDJdqZWIJBOmo90Z2nQEIMXX8DOh7Dig
 31GuhenrETtVxznblC2p/uAKNIRxWbxhB0Wf62vYpCeAGDS+9JCCrLwt5T4zgA8w4jI4QsfJn/O
 7hwKAHuP1z/R4XhwFYJYdzX+lr25XIQAUK6OBgitSBvUTDnDFJNCTKDNXG/sNPc8Hdn9Xdk2w4L
 K7U4xEMqaMG7XOl+F5E5kQ0OEF82F4e9ktOHLQgBXQo5Y0pibQ9y2b3GxEPf3mds8HvjpEXkfFe
 O/Ch5ejp80B71qr83oF7P6ux63PNCNA31dTc9fekPQHhPWsJkrtl8uYVnxatwYNL8mHT7hkHufd
 K1qZeYg5cZPT73JpYoA==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b2003e5 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=gEfo2CItAAAA:8 a=7CQSdrXTAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=UiIo4169r_Lw2UoxLg4A:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
 a=sptkURWiP4Gy88Gu7hUp:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: 8eX2UqTRJ8l0JDyIPQwsneVCXtPfTEad
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX3aqMK/IQEFdd
 3v4seKt4Lg9+8BxZJjBQ6N4A2FLE+DgO2Rs0aSIuol9Vr9F3UPKy4wBCTlcCw7Iq14jzsfYh6jc
 Vw01OO01jH3Qu9BpLoZotR+TNE7an/g=
X-Proofpoint-GUID: 8eX2UqTRJ8l0JDyIPQwsneVCXtPfTEad
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140059

From: Rob Herring <robh@kernel.org>

The binding is designed around the assumption that an MSC will usually
be a sub-block of something else such as a memory controller or cache
controller. A memory-controller MSC may also stand on its own as a
top-level node, without being nested under a dedicated controller
node.

A key part of MPAM is we need to know about all of the MSCs in the system
before it can be enabled. This drives the need for the genericish
'arm,mpam-msc' compatible. Though we can't assume an MSC is accessible
until a h/w specific driver potentially enables the h/w.

This binding covers only the properties currently used in practice; it
can be extended as additional features are needed.

Cc: James Morse <james.morse@arm.com>
Signed-off-by: Rob Herring <robh@kernel.org>
Signed-off-by: James Morse <james.morse@arm.com>
[ Yin Li and Huang Yiwei: use oneOf for the compatible to allow both
  standalone arm,mpam-msc and the two-item combination; fix schema
  field order and yamllint spacing; reduce to minimal binding covering
  only properties in current use, dropping RIS child nodes, the
  explicit arm,mpam-device phandle form, cpus and interrupt-names;
  replace the memory-controller example with a new top-level one,
  showing the MSC as a direct child of the root node ]
Co-developed-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
---
 .../devicetree/bindings/arm/arm,mpam-msc.yaml      | 66 ++++++++++++++++++++++
 1 file changed, 66 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml b/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml
new file mode 100644
index 000000000000..c703cb87c3f4
--- /dev/null
+++ b/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml
@@ -0,0 +1,66 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/arm/arm,mpam-msc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Arm Memory System Resource Partitioning and Monitoring (MPAM)
+
+maintainers:
+  - Rob Herring <robh@kernel.org>
+
+description: |
+  The Arm MPAM specification can be found here:
+
+  https://developer.arm.com/documentation/ddi0598/latest
+
+properties:
+  compatible:
+    oneOf:
+      - const: arm,mpam-msc                   # Further details are discoverable
+      - items:
+          - const: arm,mpam-memory-controller-msc
+          - const: arm,mpam-msc
+
+  reg:
+    maxItems: 1
+    description: A memory region containing registers as defined in the MPAM
+      specification.
+
+  arm,not-ready-us:
+    description: The maximum time in microseconds for monitoring data to be
+      accurate after a settings change. For more information, see the
+      Not-Ready (NRDY) bit description in the MPAM specification.
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    cache-controller@30000000 {
+        compatible = "foo,a-l3-cache", "cache";
+        reg = <0x30000000 0x2000>;
+        ranges = <0x0 0x30000000 0x2000>;
+        cache-level = <3>;
+        cache-unified;
+        #address-cells = <1>;
+        #size-cells = <1>;
+
+        msc@0 {
+            compatible = "arm,mpam-msc";
+            reg = <0x0 0x2000>;
+            arm,not-ready-us = <1>;
+            /* CPU affinity implied by parent cache node  */
+        };
+    };
+
+    msc@40000000 {
+        compatible = "arm,mpam-memory-controller-msc", "arm,mpam-msc";
+        reg = <0x40000000 0x1000>;
+        arm,not-ready-us = <10>;
+    };
+
+...

-- 
2.34.1

