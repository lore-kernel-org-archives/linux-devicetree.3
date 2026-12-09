Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812837;
	b=teLrtPh5E/JXZJSQueJphIBSy/L/THHuA+xwFEgSGHTXMXBexsXnP9jz6W81Q5g18MrT
	 42RbZNcV/wrMOfeFBbqkVaJQNobC7VYiy+YaODU668H2bS2kFxzB4SURRz1M2Qt0JOC6t
	 b1Xwt/EqTiCEL3BZzi7RfT70QRxVzmEKUyFbJuPSLlBD1Dv4bh74ar4o4FhA+rVTqpSTO
	 LkzM2XotT70IcZo9P8J8IpVkqvYMhGabzzmYMqTJ5GSl8Aqd0jQaUwl4TIvIv5AKCMu6K
	 DQRTLHvx9js2l7ZmAUxtkVgSQGCSBygFEz1dG/Par7uXthwnlor9sMeeSNT/OY4pEDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Ye/1lxo8ap271nq8PZRvNpWap3J2zTr40lhY9WPhxCs=;
	b=J7XyrVa6/U3FsPyudIosNu8gFkDi5/3/QexPs7mieT+k2EQPetAbeJah4BEQ9LooijDq
	 EfGTb6SM/9n2R6Xv8PQvjSpXlJ037FNjiTmwYGjmO5ZNlqa12M6MkojTkfVgetSgyNvBH
	 /YG7dy4pybv60EKUDYjUyUD3G7yS+R4MdynDNh3hiXIr9sNNNHG1CF/wG2JMEnu1e2MsI
	 cjNVcqivrRLy9tX6WFwYStKAHrYd17kGf7+5LLD9DHcVY+5S0JdzrxrmbhVixRXa1sK3p
	 LdurArArzrwShYee9cHsZRqf7CVBQxcRiyZicD/RGV9rnFfoxKSlo7r5R0KOGjQEQLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=UjaVwxuG;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3164606A338
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 10:40:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3164606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=UjaVwxuG
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e07f81c279so503717b3a.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 02:40:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796812836; x=1797417636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ye/1lxo8ap271nq8PZRvNpWap3J2zTr40lhY9WPhxCs=;
        b=UjaVwxuG/32TubnEgS+vC910qFA3HO5PTcBZjLkROjBbfZQC9Ljc0ksf2f6j9pLBgi
         qoCzFY4e7mt41YO8KmyyTHNAXUuv2uBv5Yn7HFo9bz4SGlYaVO/CzP27sJp0dLz4BfiS
         tRJL8qWOglLawQ/GyXlP5dwhiI3hmTCVlQgt91zcrvaE9rXT28+ig18mHhLa443MuMS1
         p6ozPNPP2qOOgoDz0AFMYmbkTK6HSzxx38lFCk15y/WrG8D94Oy0cSpGmlB365Wq+Qfi
         yL7rH/IPHfDzX4ryfHa3Gui1DX9Tk+ahOmV5ZGzlZsD4el/0uC0INqdMuLAm3KXBIf7P
         Y4ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812836; x=1797417636;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ye/1lxo8ap271nq8PZRvNpWap3J2zTr40lhY9WPhxCs=;
        b=l2dytjtQVtMwR5D6N8DdlVODmQCrKP/j7YfSMWy3on4TEZp9lm09GGuMTZjQGF25L/
         r03eKwHYsYiTwgU9zzS3HXXGD7NGMmHF23fttW5cz+wYy2R36Kx3cZcyvSXbp9pOJtQ6
         yOkPOi2PGnbYPIUhxqNUUQjupSq/lNz8YR2Hi7K+YXRc2E3XHbJqW1UdOsNveSLjiGdU
         aSiRLN2J5StdUQ0cT6zWJj+cRwFZ/g59SSuU4WJnChA7q10UNr4IbXHU0xLMyO4cCVFl
         i6jYwSXGrde9ZoqD8Go2lAsf3kAt4h1Y/+77CMQzAL/ICkbC7a6eqf3bNCIadVjDoPbf
         S19g==
X-Gm-Message-State: AB4q+uFqEc/ioz6g5FNSSaw/5n4CKNuthaMiSlK4eY/RCDIGkAOUKdGu
	lWKJVE8a//FZIsuLh1/uoOpGsWWMRV03ekIm2pHTtRif14UMKlpwp5mwpfjHYHCLmGXTRkKQdA7
	/kOeYpcGNvTwTfRk3r9iRvUIv//nWhiiGNlo98OdW9XZW+6TgLJPyElYKMbvvW0xa491Xr6Cvfi
	GmT5satDrtg/RQvSJxI2/qbPQCT3Gly8Oau3asTqrdDvmA7L+csUSC
X-Gm-Gg: AZFdTZf6K0jjGSYBDYdO1OX0TaP0Mn78mDvSz2eX1s/DxCpRtt/lw0MDDeSdj9WUTcc
	izFf/+3EyCYLuuAt5IjqUkU4h6wsPt6VdjW/5MNepToFQxSylfP/BoaArpzZEztbevdzukrjsa+
	a4CurBwIvw+GWVG+Jro6AupWPeqSf8LkxHujMNT3ss9cLfpQXip7YPFxWwNrUPt5HJiAZR84GkG
	bpFiNkkDbzPmEVutF0uVjmy5+cTQLKTCE5m6lHOSl2z29rrinH5l+SQ7WZ4OMmdmT0cTx0g7kPi
	TnOkl1sYSyQ18tWGC6qGz0tXA4tY8orOJxUdIgWq2JQWMQBaUD+Y8icvHNkC/L2wFhrI47zgGe9
	F57HkGXQWftBeE5pzhiVSGNrPUfys87u8qKAlaeJ7yEmXyPPVoLicL00Pp/kxtEdlXR6yQmRzk9
	gjUfhKoglXLwuJh9JdpMyhpdM6aw56gr4V1a+AVuVVbJQjYR07ezJ+w+K7Dq0naUI2IxyjXP8l9
	p11MgkBZXgfSCPHHund68A5jPdQTFQZLN0gd6+4oxKsv4fQj/g5hCfDN+LgPiOBnPox5xCaRG/L
	g0WIK/av34d+B6fJEH17QWQTPbM=
X-Received: by 2002:a05:6a00:92a6:b0:8e0:5374:19a8 with SMTP id d2e1a72fcca58-8e4ff0fa9efmr2871446b3a.9.1796812835773;
        Wed, 09 Dec 2026 02:40:35 -0800 (PST)
Received: from localhost ([136.226.240.181])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc378a16sm1395339b3a.39.2026.12.09.02.40.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:40:35 -0800 (PST)
From: Yu-Chien Peter Lin <peter.lin@sifive.com>
To: devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	pjw@kernel.org,
	samuel.holland@sifive.com,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	peter.lin@sifive.com,
	jim.shu@sifive.com,
	zong.li@sifive.com,
	greentime.hu@sifive.com,
	robin.randhawa@sifive.com,
	raymond.mao@riscstar.com,
	anup@brainfault.org
Subject: [PATCH] dt-bindings: access-controllers: Add SiFive WorldGuard Checker
Date: Wed,  9 Dec 2026 18:40:31 +0800
Message-Id: <20261209104031.190581-1-peter.lin@sifive.com>
X-Mailer: git-send-email 2.34.1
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

Add binding for the SiFive wgChecker, a programmable access controller
integrated in the interconnect fabric of RISC-V Worlds-capable SoCs.

At this initial stage, the binding is designed for M-mode firmware
to configure wgChecker partitions during platform initialization.
Linux typically runs as an untrusted World and does not require a
wgChecker driver; instead, it operates within the constraints enforced
by firmware-configured partitions.

wgChecker acts as an access-controllers provider, with consumers
(protected devices) referencing it via the standard access-controllers
phandle to declare their access requirements.

Link: https://github.com/riscvarchive/security/blob/main/papers/worldguard%20proposal.pdf
Signed-off-by: Yu-Chien Peter Lin <peter.lin@sifive.com>
---
Note: This patch is split from the RISC-V Worlds and SiFive WorldGuard DT
bindings series v3 [1]. It is submitted separately so that the pending
RV-Worlds ISA DT bindings do not block the review and integration of this
SiFive wgChecker binding.

[1] https://lore.kernel.org/linux-devicetree/20260812122131.1534906-1-peter.lin@sifive.com/
---
 .../access-controllers/sifive,wgchecker2.yaml | 178 ++++++++++++++++++
 1 file changed, 178 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/access-controllers/sifive,wgchecker2.yaml

diff --git a/Documentation/devicetree/bindings/access-controllers/sifive,wgchecker2.yaml b/Documentation/devicetree/bindings/access-controllers/sifive,wgchecker2.yaml
new file mode 100644
index 000000000000..a43dc737bfeb
--- /dev/null
+++ b/Documentation/devicetree/bindings/access-controllers/sifive,wgchecker2.yaml
@@ -0,0 +1,178 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+# Copyright (C) 2026 SiFive, Inc.
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/access-controllers/sifive,wgchecker2.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SiFive WorldGuard Checker
+
+maintainers:
+  - Yu-Chien Peter Lin <peter.lin@sifive.com>
+
+description: |
+  The RISC-V Worlds ISA extension defines World IDs (WIDs) as architectural
+  identifiers that tag each system transaction with its originating context.
+  System integrators assign WIDs to execution contexts such as privilege
+  modes, trusted execution environments, or other isolation boundaries.
+
+  The SiFive WorldGuard Checker is a hardware firewall positioned in the
+  system interconnect fabric. It supports up to 32 WIDs and inspects every
+  transaction, evaluating the WID against access control policies encoded
+  in checker slots for each protected resource. Transactions from
+  unauthorized WIDs are blocked and reported as bus errors, interrupts, or
+  both.
+
+  This enables spatial partitioning of memory regions and memory-mapped
+  devices across execution contexts. Different address ranges can enforce
+  distinct policies, allowing isolated workloads to coexist with
+  hardware-enforced protection.
+
+  The wgChecker acts as an access-controller provider as defined in the
+  access-controllers framework. Protected devices are consumers that
+  declare their access policy via the access-controllers property.
+
+allOf:
+  - $ref: /schemas/access-controllers/access-controllers.yaml#
+
+properties:
+  compatible:
+    items:
+      - enum:
+          - qemu,wgchecker2
+      - const: sifive,wgchecker2
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+    description:
+      Interrupt line asserted when a WID access violation is detected and
+      interrupt reporting is enabled in the slot configuration (IR or IW
+      bits set).
+
+  "#access-controller-cells":
+    const: 1
+    description:
+      Specifies the partition identifier to reference a partition child
+      node that defines the access control region, WID permissions, and
+      access failure configuration. The special ID 0xFFFFFFFF indicates
+      that the consumer is not associated with any partition. No partition
+      applies to it and no access is granted.
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 0
+
+patternProperties:
+  "^partition@[0-9a-f]+$":
+    type: object
+    additionalProperties: false
+
+    properties:
+      reg:
+        maximum: 0xFFFFFFFE
+        description:
+          Partition identifier. Must be unique within the wgChecker node.
+          The value 0xFFFFFFFF is reserved and must not be used.
+
+      sifive,wg-region:
+        $ref: /schemas/types.yaml#/definitions/uint32-array
+        description:
+          Protected memory region encoded as a base address and size.
+        items:
+          - description: Upper 32 bits of the base address
+          - description: Lower 32 bits of the base address
+          - description: Upper 32 bits of the region size
+          - description: Lower 32 bits of the region size
+
+      sifive,slot-permissions:
+        $ref: /schemas/types.yaml#/definitions/uint64
+        description: |
+          64-bit WID permission bitmap. Each WID N uses two consecutive bits:
+            - bit[2*N]  : Read  permission for WID N
+            - bit[2*N+1]: Write permission for WID N
+          Set bits grant access.
+
+      sifive,slot-config:
+        $ref: /schemas/types.yaml#/definitions/uint32
+        maximum: 0x1F
+        description: |
+          Access failure configuration flags for this slot:
+            bit[0] (ER): report read  violations as bus errors
+            bit[1] (EW): report write violations as bus errors
+            bit[2] (IR): report read  violations via interrupt
+            bit[3] (IW): report write violations via interrupt
+            bit[4] (L) : lock this slot against further modification
+          Bits[5:31] are reserved and must be zero.
+
+    required:
+      - reg
+      - sifive,wg-region
+      - sifive,slot-permissions
+      - sifive,slot-config
+
+required:
+  - compatible
+  - reg
+  - "#address-cells"
+  - "#size-cells"
+  - "#access-controller-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    // Example 1: Peripheral device protection
+
+    access-controller@c1000 {
+        compatible = "qemu,wgchecker2", "sifive,wgchecker2";
+        reg = <0xc1000 0x1000>;
+        #access-controller-cells = <1>;
+        #address-cells = <1>;
+        #size-cells = <0>;
+        interrupts = <80 4>;
+
+        partition@0 {
+            reg = <0>;
+            sifive,wg-region = <0x0 0x000c0000 0x0 0x00001000>;
+            sifive,slot-permissions = <0x0 0x000000c3>;
+            sifive,slot-config = <0x0f>;
+        };
+    };
+
+  - |
+    // Example 2: DRAM partitioning with multiple regions
+
+    access-controller@40000000 {
+        compatible = "qemu,wgchecker2", "sifive,wgchecker2";
+        reg = <0x40000000 0x1000>;
+        #access-controller-cells = <1>;
+        #address-cells = <1>;
+        #size-cells = <0>;
+        interrupts = <82 4>;
+
+        partition@0 {
+            reg = <0>;
+            sifive,wg-region = <0x0 0x80000000 0x0 0x40000000>;
+            sifive,slot-permissions = <0x0 0x000000cf>;
+            sifive,slot-config = <0x0f>;
+        };
+
+        partition@1 {
+            reg = <1>;
+            sifive,wg-region = <0x0 0xc0000000 0x0 0x01000000>;
+            sifive,slot-permissions = <0x0 0x000000cc>;
+            sifive,slot-config = <0x0f>;
+        };
+
+        partition@2 {
+            reg = <2>;
+            sifive,wg-region = <0x0 0xc1000000 0x0 0x3f000000>;
+            sifive,slot-permissions = <0x0 0x000000cf>;
+            sifive,slot-config = <0x0f>;
+        };
+    };
-- 
2.43.7

