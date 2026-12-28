Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469703;
	b=AaXiwgnMVExiL+dsROjo6cA89BwPGKe1z6Agjg90Yaot+TfMQgA+yCA6bF6JhAAX+DKK
	 dpgBVgUGkhLF/o4R2ttlR8pzxQsOKl0POiraRFEvmcVmr5yFR72JonsHskMI0YLVrXcTX
	 PqqroBbpCFXaFNReqSJrufektMtgd9ZyVjxYhF1pesUml0pM3WDEb6TI5xttlSMHomO6V
	 OjaOe7YpQanvxDyqBXSz586cZntS7FYuECm1zeJ3ByxYhDWSmig5MmE3gYsGGXg8xDUfx
	 sI8cUQ5VsdvzkjzjTNrDU0lEf5kCC2kgxuJ4zAAc6xJLx8QoQPbzBxUDSEQARfde59g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TwKWfSrgNcAAY+cFq++LtomArDmr/xer8vj79kjg0Zo=;
	b=Ge6ZA+lCw5+8WLuFuj9DTsDYSKPR/ix87nPF3/Uhuo899J31rYpaegK/v3pWib2OD7bL
	 fJnLAEAHqnEvfQZjjSVDx91u1SwOd3wP9SwGfLhJjYCL36hBLDucVIgsfEk5GK3cmIy+t
	 RY4WLjk9S7LqEL5LRWSD8ud7fTWO3tge/LqbagfWiSlPPvnGZT3+1HK/Mq5acaAbHZ6RP
	 44k+QmlR5xq2idqUPbSwUBPzWg65yI6BmrKjhymvwdYsoe+sh3gAl9K6rBTe8EBHE3Wsx
	 RM+jJiL30tQOdTZun1RW8/iEm2BuK7NQSSHmUwcW2FmexrssljkWD/FgguCg72+6Czg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eRVZYocg;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B2BD606A6AC
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 14:55:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B2BD606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eRVZYocg
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so2232688a12.2
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 06:55:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798469702; x=1799074502; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TwKWfSrgNcAAY+cFq++LtomArDmr/xer8vj79kjg0Zo=;
        b=eRVZYocgdxRlHntVgC+CR3MximaM+wivsd0G0lHMsN07UDprhguq1ldwcHNZ+TBCI4
         u7YS/soPj0jWx0/Mb2nfbLJNoIjH9rhEi0MXFO7815xa2KIFJHm7fkEckOjR9OQBf35M
         iJHb1ajdEDDXm6YZUlZ+XH3eRG7hSjXHnhQ8ZV/5yC5Ex9sCbAzuFHXPkewfhie5cDgK
         rhkZaRPY63Np33He/pin++LllAVN9ZQcwyj13YYiHaQYw6KEfG/s8if/ygzd17KjaHI4
         pmJhibagb3Lovm6cZ64ehpt7ITLwczdna0yPsURmb4exNyEdKlcsGA6ToAffGGEPUO+1
         07nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469702; x=1799074502;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TwKWfSrgNcAAY+cFq++LtomArDmr/xer8vj79kjg0Zo=;
        b=LJlH7epYWyP3tP3+u0xPA8Nrb4SvVGJWOBn+NyCZa4P6NQ1PfFNTagd+MyFmFZr0HE
         k7ctXTn/RtHbGtR4INWue2G9zNt0dvrbs93C+pYtLCfsh0GgZ4RfAU4eFrMAWK2pd0Fx
         esZIkKk0pqV4lhmSErJVv/wLs4W9LurKm+spUpZsPcTbppBTUrif6l9tpC36BB8GlMqK
         5pRxulPNdK9/ydkkX0BX0Fr5FlENpWc+FgRdyUzaNNTJ+4jN0t1x3sTFjVDAymeFY8Sh
         1hCr2RjzBkcosiWCoqtYx5hIX/DDJ9fT9Wlcg6kyMQbND3cr8ybw88jjMegQuGp+fkkM
         WeWQ==
X-Forwarded-Encrypted: i=1; AL+hErEpsDAFHob74jUOmYWWi74j1J8LVgs4TnPBlzqIoK4l9cXvHSVFDuND4Du+O8dalgXIMSuTNlEvEZFW@vger.kernel.org
X-Gm-Message-State: AB4q+uGkZENfIsaVQ7FpWfzwzJ+juDW9YfXmB5kPMVlx2X48RfO2O7Y6
	yP8zerRupMrb4Kqb4zAZGJfd1jJ3iimVMdLaaCbfEP6ExVfcNXDn1P/V
X-Gm-Gg: AZFdTZdWsK5C0MM7CRfj/twdC8eYBESQfq50qZA/iFzVqC4V0H/NCpTmkRoeRxycx+A
	BAdIrmVTGyg9pRQFJxBunLdWMRzZfuLp31bskm/4QAW39iMgUBVpYaweUWeJZ2b2O7Gjt1L34XG
	pbIfCFiadjRH65nF61zb+JXiB+3zf05cE8JCQZbpCzIDTZNImHvQX7sZzfseQbQtyS6fhkofuz8
	uf2nMauFApyzh8cEkt8qBOSu1fNGGI0QD1AROiMJoEps61l0Mta7LHZ87/IVANVMzNBhVTEgJK8
	ftiYhPuv1ARDZLQIbguw5uY6Nt1Lc2nCNiKYkhd8ehLTG4NxRc1ujdr6iaDbEkhGb1IOJI99li0
	HPrItGGRSK7YjuefNthhgI1Wt/t5smagqmvetUe5fOxg8s8nF3sQnYQeDT3y84vRLGmMF+CUr/K
	GN4KB3Dy4UJ1yT9Q0Be3cRBgF7ytV80DvXr+na7p5Z+Sxo5Amp9ODtigQYMq+LgvnPRG2QGIqxG
	OuguIg0Ez/7r8mt/24GU5EQlyaJbH2ZDUCJv/NVnBmnYTvRiGOXpP5ASvmUON0O49QAsIekBs7S
	Gq9lC5Pdj7dG2HMp3AOX6zuDcfuFCGOCRsGXqZRpoC1NHwkGGE+tIFi/2BFDAG4e1Kx5v6w=
X-Received: by 2002:a17:90b:1dce:b0:3bb:ac72:12de with SMTP id 98e67ed59e1d1-3bbbb458ceamr15435150a91.15.1798469702458;
        Mon, 28 Dec 2026 06:55:02 -0800 (PST)
Received: from duge-G3-3500.taila331c7.ts.net ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcad1da1bfsm259912a91.3.2026.12.28.06.54.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:55:02 -0800 (PST)
From: Jiayu Du <duge1256@gmail.com>
To: daniel.lezcano@kernel.org,
	rafael@kernel.org
Cc: rui.zhang@intel.com,
	lukasz.luba@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	dlan@kernel.org,
	troy.mitchell@linux.spacemit.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	p.zabel@pengutronix.de,
	me@ziyao.cc,
	linux.amoon@gmail.com,
	shuwei.wu@mailbox.org,
	ipedrosa@redhat.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jiayu Du <duge1256@gmail.com>
Subject: [PATCH 1/3] dt-bindings: thermal: Add SpacemiT K3 temperature sensor
Date: Mon, 28 Dec 2026 22:54:32 +0800
Message-ID: <20261228145434.47765-2-duge1256@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228145434.47765-1-duge1256@gmail.com>
References: <20261228145434.47765-1-duge1256@gmail.com>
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

Describe the K3 on-die temperature sensor controller, its seven sensor
channels, two clocks, reset and NVMEM voltage reference calibration cells.

Signed-off-by: Jiayu Du <duge1256@gmail.com>
---
 .../bindings/thermal/spacemit,k3-tsensor.yaml | 83 +++++++++++++++++++
 MAINTAINERS                                   |  5 ++
 2 files changed, 88 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml

diff --git a/Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml b/Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
new file mode 100644
index 000000000000..17eeeb125136
--- /dev/null
+++ b/Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
@@ -0,0 +1,83 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/thermal/spacemit,k3-tsensor.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SpacemiT K3 Thermal Sensor
+
+maintainers:
+  - Jiayu Du <duge1256@gmail.com>
+
+$ref: thermal-sensor.yaml#
+
+properties:
+  compatible:
+    const: spacemit,k3-tsensor
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: Core clock
+      - description: Bus clock
+
+  clock-names:
+    items:
+      - const: core
+      - const: bus
+
+  resets:
+    maxItems: 1
+
+  nvmem-cells:
+    items:
+      - description: Primary voltage reference calibration
+      - description: Backup voltage reference calibration
+
+  nvmem-cell-names:
+    items:
+      - const: soc_rtemp_trim
+      - const: soc_rtemp_trim1
+
+  "#thermal-sensor-cells":
+    const: 1
+    description:
+      Sensor ID, 0 for SoC, 2 for VPU, 3 for GPU and 4-7 for CPU clusters.
+      ID 1 is unused.
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - clock-names
+  - resets
+  - nvmem-cells
+  - nvmem-cell-names
+  - "#thermal-sensor-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/spacemit,k3-clocks.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+    #include <dt-bindings/reset/spacemit,k3-resets.h>
+
+    thermal@d4018000 {
+        compatible = "spacemit,k3-tsensor";
+        reg = <0xd4018000 0x100>;
+        interrupts = <61 IRQ_TYPE_LEVEL_HIGH>;
+        clocks = <&syscon_apbc CLK_APBC_TSEN>,
+                 <&syscon_apbc CLK_APBC_TSEN_BUS>;
+        clock-names = "core", "bus";
+        resets = <&syscon_apbc RESET_APBC_TSEN>;
+        nvmem-cells = <&soc_rtemp_trim>, <&soc_rtemp_trim1>;
+        nvmem-cell-names = "soc_rtemp_trim", "soc_rtemp_trim1";
+        #thermal-sensor-cells = <1>;
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index e0af83ecee37..b852a90873a0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -26531,6 +26531,11 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/nvmem/spacemit,k3-efuse.yaml
 F:	drivers/nvmem/spacemit-k3-efuse.c
 
+SPACEMIT K3 THERMAL DRIVER
+M:	Jiayu Du <duge1256@gmail.com>
+S:	Maintained
+F:	Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
+
 SPACEMIT RESET CONTROLLER DRIVER
 M:	Guodong Xu <docular.xu@gmail.com>
 L:	linux-riscv@lists.infradead.org
-- 
2.43.0

