Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260339;
	b=3vSQ4k2R6r6sKCHOgB5mN3jpeLx2+ys+r2B+XH0PhHY9UGfJ60sdPndOlNEz02e1eI33
	 LKWryW+Z+jim7g6+xuktfroyrsnUEWbuH4Fmy7gCvC60I2l3CDpBJftlhHSmHtNgj9ptL
	 w3Z8IkHHS/xlnreOxlPT6kGJhWfbauWJl0L2QQRnRFopKSoCTiJHAST+rO+WO4EdtCQ5k
	 8S/Vncf6KyZdykz933JM8FkRkspKj51JCihCpHgfGiwMcyRmZJJTFyleZVCfd9rqTkvh6
	 wlydRrGCEtBPA2vu/6mIFS3ZXvq6mfT7Xc/4FWi4AdfbizzyMoPbDT+UUx7eAntgslQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260339;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=B4skF7POMpdcEcCtKvxTQER2k6KNKRe1fQyWMFBTg80=;
	b=mol05xaNfRZOoQFCvKnbSASGqwiFfwUmN+fIa8RZACdqd40c/HBEyFxZJZfzkjF7y/Nc
	 fE8iS4xfZqIXP+lshelveahqQ8Sb9w7U4YP08EfgDiuSTUGIlxqRAPCmowH0CNOPxH/1e
	 Xu5QcUaJtVaJccNkzdU3t0tFbuPxG4Ou00HWAAt662ZjGTgoO3cIddSHHJLRoNkwc+t7Y
	 Djb0Ru7rcpt/p46rzntXFHt2Gopnr0GRvxc0e5aigO77jJIja6J39DTCgV+pmmUCNLGzl
	 NbOwK8nGuJZq+mj47lJHcTAMdOGYRJmVWyWh3kcm1pBjEgTD76JKrDQIe6rNERu901g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TRP1c97h;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bx2Sc35H;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7889D606A32C
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:58:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7889D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TRP1c97h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bx2Sc35H
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjtAh367553
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:58:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	B4skF7POMpdcEcCtKvxTQER2k6KNKRe1fQyWMFBTg80=; b=TRP1c97hEfgaIrtZ
	k5BVNHEtR2WxQrlyR/dRsHd97q2OQC9E9e9GdCOqS9r/cI/DNs2+IMcdHZOavXV5
	9BPK88fPg6OlGDDqem9i1g/Nzu9rxhajJosCtCZ5zA3GWEDXrO7HgqJW2PVVMYIl
	p1QYChBrdazfQrGfFc7bp2rb+zezrA4y2ZyyMrExUyiw4G4BuyZQfuKCWz9tgCpv
	AbpWlANB0B9N8rxAe3OUE5Z5+Aqrb5lknwMgRaXiMMz7IfDcp4V8jhUCd9IMyBrX
	f4VFCElpMKzHUuAGS2B2xk1DdvYlLkgYEWVoBHEvSLVtJpRNNoyofP4q9cok8HxP
	NZrB+A==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2hayd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:58:57 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b58410c467so4161011a91.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:58:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260337; x=1797865137; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B4skF7POMpdcEcCtKvxTQER2k6KNKRe1fQyWMFBTg80=;
        b=Bx2Sc35HWfcsc3Q4UpUG2MO8UOK94r/xNjR8FASIxpxZobnP2hM5wfH6+DVoTVSGJS
         jwxXZ5QdIle0AYwE/9PYer7SDq0Xyt8HI5AvwqhvH37tOqJfDK+Sqbyo7mvhzU8KajQw
         jQVv1/x45HRicyr/mOMEqdMNkED1bvLiBCXB8Mk4qb01aKxTBwHftl3V6TP16NACRkLo
         4nyPvcOIKMUpscwGkNUCmGNYkbJnozRjH/YY3rJOxv5+omCraudEJ2TgA7G15d9zUPlc
         wh/v55l9Ae6SbwFvhJ8yRljFLWQAH0QSU75Ac5QjOPljysU9yU5zHOMR5PCTMLnJKQlZ
         R9nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260337; x=1797865137;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B4skF7POMpdcEcCtKvxTQER2k6KNKRe1fQyWMFBTg80=;
        b=tAKOppc5fopV1s6frtJ4h7PCTT8MHIVQuhS08d9SveZoWj112hfXwq7g0nw5RQpxVT
         DYUxWq9dqDS6+Cty+a96lXg0ltnqkMfRAJwBODTFufcMiscoiTCoi0N+jxPXppD0qjH6
         mnndqZ0G2KXryvyOOH8R/3jZ8afmo7BVBLB9i+2qneaQIi0yJDhUDrJo3p9p8DdT6XGh
         FNYuw3I1M6nYjs7SZkGLdePmQfnAh8f0YuY4ojD9Vt1mmqQ4bvpOsIckgf3mhl/QMw88
         7iJ7dDkm7ya/fndrXjPqav4Uyf0sxmywr3fmy/K+6itFAg8x+Qowd6xKG8qvGT5+sLQ3
         rjUA==
X-Forwarded-Encrypted: i=1; AL+hErFCgvEyLKLiSgyl4DAQls0JV6uPISmov2OMfxN0HJs15zmVteDNXkC05PSxEdGV8gqAlaUhwvBlHNp/@vger.kernel.org
X-Gm-Message-State: AB4q+uEMw+6ta/glsQAx5UzALliAyAZIX9M4zEhOn3EUn2jRvfMHYteT
	lXFP7S4QbzdZk2xuX+EtgcWSd4l96TJopHDoFW7UufaQsGX3pKnG7Due0a/G+JyMEAs2QBb56IN
	sJowKV6EUG2ae9W67NErq++8LdgpH8DIcGNKY8BaNwm3kb9B8K7BQuzmiR6lBWKWg
X-Gm-Gg: AZFdTZdmE6sMNiiZgD1c+aD+i3W6GggaDgFqfTG6xhLS/HFpz/Pp86CvYNOynKXQBdv
	1epJHpDAyp6AXoQEFeyoblGs1LYGEy8NAcTIILfpVHJ/cqYT3DURpNgqU/jzBDJzE3t5Xni68q4
	gsr/rlUtJIbQTy81ZcyshVbzeqzBrcoEPLx7Om75khNpogpVe9SmE9uf4W4dDKRCK6aABwtuNx5
	KipplyxwxoHXV8jhY3a+eskFU6VbK1Xn1mfvq6UZ+0OU0zXY/ybSVesphY4cxP+KjYEKwDy9d81
	izN/1ASINs3lU5ia9WzOHuX7EcOkGBdorqAj0NKG01zn2wN6Z5QfgdvyvOAwy4f6eWqgz/LBOXJ
	kwb5QMWhoBIryTdtweurnXFhWd5Qg8hpNCLZ0p1HN1bSVzOUYPl4KxTb0DJWR6M3s7ma71eF+x+
	GiRuTLz2lsAIShTd3FFahCUFZhRsSTJjXh
X-Received: by 2002:a17:90b:1cc8:b0:3a8:59d3:5317 with SMTP id 98e67ed59e1d1-3b8ea0028a5mr4961169a91.32.1797260336902;
        Mon, 14 Dec 2026 06:58:56 -0800 (PST)
X-Received: by 2002:a17:90b:1cc8:b0:3a8:59d3:5317 with SMTP id 98e67ed59e1d1-3b8ea0028a5mr4961141a91.32.1797260336412;
        Mon, 14 Dec 2026 06:58:56 -0800 (PST)
Received: from yli42-gv.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b6221dasm265609a91.14.2026.12.14.06.58.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:58:56 -0800 (PST)
From: Yin Li <yin.li@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:55:33 +0800
Subject: [PATCH v6 5/6] dt-bindings: cache: Add qcom,nord-l2-cache binding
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
Message-Id: <20261214-mpam-resctrl-dt-knp-support-v6-5-d66399ede171@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797260236; l=2833;
 i=yin.li@oss.qualcomm.com; s=20260811; h=from:subject:message-id;
 bh=AY9n6Si+XRz7CE1qb+zV3ZhcdOU9RLJ7dL6t999LmTQ=;
 b=kqnaOV6QStrfVAUWc/GvRwaMLV4wBvZtMGpsxH++FoD95cKsHQjPgPBXos9ld7rRVE5yV46bB
 GP1mcIRG28DDUOXn2Zu3rTS/S/C+vaF+ymHpCO4cbCpeAdCnp3Cvy7E
X-Developer-Key: i=yin.li@oss.qualcomm.com; a=ed25519;
 pk=e/2LM97aSWGBMrxY240URBi9Zi8/kL5hXgB+VHkYvW0=
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b200431 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=WeSgxEC_AlvYBYuHqRYA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: tOYKHEFRM9NulAAY4rmJr-yb7LvyBWdl
X-Proofpoint-GUID: tOYKHEFRM9NulAAY4rmJr-yb7LvyBWdl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfXzt7ATdMj0tmv
 gXP7PnckMHAgRCc8pZXkIThmkm0jZWBJfKph1tOil6RY+A8lkXdd8ESZG/gOxQolQZeGX5rtiYn
 2WsoZRJE8fh3kLXa+FtZ3ZwjkKJf4SNYMQZfTtDkxMKGEQUw4sqrDMiuULnXobtKOkUVhsVeKTH
 JMHet6iNyzsr1ZxcWTfu3dy89siLOQpm8EpEObvMlGldG5cOnG9MFvbHhPfVOfF5tvUDLohuYnf
 itW8S+K6Kb3QXsc04BnX1rXqgHvDG4Hooti+sREtvjJJPAiKiME71VmoJk5VVA2bFyWVTZdOKlv
 IDy22eQI40b/sLtNBSRICcvK9Frz/bfwhvlvt0Sc1YQAqKD8KAQAEf+N+aZez6viQ54E8XFJ5UP
 jzNhP9TF5k9JehMzEFrNX0YrOBcrLbt3Yq5WtqYqPtRxwsb8aD68w8h8wGVeGW+GyB8zeIDpgMh
 KtlglOJMjn6kw+Zz6Ow==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX6nJ+H1VaoAyJ
 cp/0jeuxPQkS7Gbb/6qRaAcVCzTA7Xehn2N14UcAyP9LSmdptjxtB16Rob6sw0tux8t3FvB+/fb
 n1asIH/vFCkgeMZbINKgP2YC+ElSpAE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140059

The Qualcomm Nord L2 cache has an MMIO register window that hosts an
Arm MPAM MSC, described as a child node of the cache. The generic
'cache' binding does not allow a reg, ranges or child nodes, so add a
Nord-specific schema that extends cache-controller.yaml with these
properties and references arm,mpam-msc.yaml for the MSC child.

Co-developed-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
---
 .../bindings/cache/qcom,nord-l2-cache.yaml         | 87 ++++++++++++++++++++++
 1 file changed, 87 insertions(+)

diff --git a/Documentation/devicetree/bindings/cache/qcom,nord-l2-cache.yaml b/Documentation/devicetree/bindings/cache/qcom,nord-l2-cache.yaml
new file mode 100644
index 000000000000..0b38455e89ec
--- /dev/null
+++ b/Documentation/devicetree/bindings/cache/qcom,nord-l2-cache.yaml
@@ -0,0 +1,87 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/cache/qcom,nord-l2-cache.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Nord L2 Cache with MPAM
+
+maintainers:
+  - Yin Li <yin.li@oss.qualcomm.com>
+
+description: |
+  The Qualcomm Nord L2 cache can be controlled and monitored by an Arm
+  MPAM Memory System Component (MSC). The MSC is described as a child
+  of the cache it controls, with its register address translated by
+  the cache node's ranges property.
+
+select:
+  properties:
+    compatible:
+      contains:
+        const: qcom,nord-l2-cache
+  required:
+    - compatible
+
+allOf:
+  - $ref: /schemas/cache-controller.yaml#
+
+properties:
+  compatible:
+    items:
+      - const: qcom,nord-l2-cache
+      - const: cache
+
+  reg:
+    maxItems: 1
+    description: MMIO window containing the MSC registers.
+
+  ranges: true
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 1
+
+  cache-level:
+    const: 2
+
+  cache-unified: true
+
+  cache-size: true
+
+  msc@0:
+    $ref: /schemas/arm/arm,mpam-msc.yaml#
+
+required:
+  - compatible
+  - reg
+  - ranges
+  - "#address-cells"
+  - "#size-cells"
+  - cache-level
+  - cache-unified
+  - msc@0
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    cache@19870000 {
+        compatible = "qcom,nord-l2-cache", "cache";
+        reg = <0x19870000 0x2000>;
+        ranges = <0x0 0x19870000 0x2000>;
+        #address-cells = <1>;
+        #size-cells = <1>;
+        cache-level = <2>;
+        cache-unified;
+        cache-size = <0xc00000>;
+
+        msc@0 {
+            compatible = "arm,mpam-msc";
+            reg = <0x0 0x2000>;
+            arm,not-ready-us = <1>;
+        };
+    };
+...

-- 
2.34.1

