Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797481768;
	b=MkOwI+htRRLAFPu6bMwQqULFFuSd/EIENjGVKSf/XJHTacRIJgANUQILDUcrPP7WMrp2
	 6uo/aBzCiRcTFn4luziaEw3vVeVNNWzxcIPxXggncF2jQ6RBShky+MsRj+oDLwGev5cNf
	 Bs+hrwZRgtRKSlc94QPomi5Tdod7tXhqE/Te4XPOeBcfMlordy5dRxSkHSBWWu0g0Np9S
	 mbjwx0GW2MYuEi3PsoLRIIjGvrB6+ttQZYCQu9OwHFYRcINpv18XtXrkbxhZ4r5vgq7SL
	 OumtM5dyQHDICsqM5jira0JmvHUsrShPFQTIIIStT5hEWNAwfGHl+gjaj5SrvTcXKWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797481768;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZL7bax4bUckBskAyCiNSd5nbVAlE7q0I8dAyhXIpJbA=;
	b=bDTBd/ZIzrLB8bpOygwf3GnY3V+qnYYneRkcxUYFf8/sF66y3HDSd0cuct+g8mF6P9bm
	 09o6KzgA8RDnFgCtM2qNexGr2YG+GjAZpnvrbIvk3EZMMTcnmpp4Yazdh+/Vm4eOo0yvO
	 QQfX74SieC4xhsdJ1rLQG6IVJOtA6v5DqiVL/QQvQBqUJ8da+p/evvDNDU6myMRhQqIqb
	 TVMawXnK7zlJtbwD8Tx9TnZoBtwE6dImfQkkyMqQhHaEsMEyqF2UsyDzU53cOHqBUnCDY
	 +2LIjNGGNoOpKgJH7UPXFJdB18Ifg6xUd0Zft2kBAzFyMb0ltlxeiekTLwle10fQM/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QKA+Xvi2;
	arc=none smtp.remote-ip=95.215.58.125
Received: from mta1.migadu.com (out-125.mta1.migadu.com [95.215.58.125])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FB43606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 04:29:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FB43606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QKA+Xvi2
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=srLFlQAIz9LqrxsYAwaAw1U6yXNIjyK1ngAiUf0d4UM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797481765; v=1; x=1798086565;
 b=QKA+Xvi2a983FLocT0SgAAmKto8V0AFWaS1m/u50LjtiKCX4v8eKoWGfZSMnYywFSr19Tiv7
 Rrs0wiFN7O9Uk9XyT1UvRSsLV5f2Sz6e4BKKax/pKcLh8JGYMcQvv7rzA7UP9n/GYtxOHJXoaDQ
 ufQsS0IbeStxzSpxAt++ECeo=
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9aa643b78ecba85d;
	Thu, 17 Dec 2026 04:29:25 +0000
X-Mizu-Trace-ID: 9aa643b78ecba85d
X-Migadu-Flow: FLOW_OUT
Date: Thu, 17 Dec 2026 04:29:10 +0000
From: Akhilesh Patil <akhilesh.patil@linux.dev>
To: jic23@kernel.org, andy@kernel.org, krzk+dt@kernel.org, robh@kernel.org,
	dlechner@baylibre.com, nuno.sa@analog.com, conor+dt@kernel.org,
	joshua.crofts1@gmail.com, siratul.islam@linux.dev,
	maxwell@maxwelld.cc, u.kleine-koenig@baylibre.com
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, akhileshpatilvnit@gmail.com,
	akhilesh@ee.iitb.ac.in
Subject: [PATCH v4 1/2] dt-bindings: iio: chemical: Add aosong acd10
Message-ID: <7a740caba51bce5a6015d679829b993fe5ed047c.1797475662.git.akhilesh.patil@linux.dev>
References: <cover.1797475662.git.akhilesh.patil@linux.dev>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797475662.git.akhilesh.patil@linux.dev>

Add bindings for acd10 CO2 sensor. This sensor has UART serial interface
with 1200 baudrate and can measure CO2 concentrations in the range of 400
to 5000 ppm.

Signed-off-by: Akhilesh Patil <akhilesh.patil@linux.dev>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 .../bindings/iio/chemical/aosong,acd10.yaml   | 37 +++++++++++++++++++
 MAINTAINERS                                   |  5 +++
 2 files changed, 42 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml

diff --git a/Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml b/Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml
new file mode 100644
index 000000000000..ae80ef1ee3c8
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml
@@ -0,0 +1,37 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/iio/chemical/aosong,acd10.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: aosong acd10 carbon dioxide sensor
+
+maintainers:
+  - Akhilesh Patil <akhilesh.patil@linux.dev>
+
+description:
+  aosong acd10 is NDIR CO2 sensor with measurement range of 400 to 5000 ppm.
+  It provides serial interface over UART communication with fixed baud rate
+  of 1200.
+
+properties:
+  compatible:
+    const: aosong,acd10
+
+  vcc-supply: true
+
+required:
+  - compatible
+  - vcc-supply
+
+additionalProperties: false
+
+examples:
+  - |
+    serial {
+        co2-sensor {
+            compatible = "aosong,acd10";
+            vcc-supply = <&vcc_5v0>;
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index e8f06145fb54..3c8018002a72 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3743,6 +3743,11 @@ S:	Supported
 W:	http://www.akm.com/
 F:	drivers/iio/magnetometer/ak8974.c
 
+AOSONG ACD10 CARBON DIOXIDE SENSOR DRIVER
+M:	Akhilesh Patil <akhilesh.patil@linux.dev>
+S:	Maintained
+F:	Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml
+
 AOSONG AGS02MA TVOC SENSOR DRIVER
 M:	Anshul Dalal <anshulusr@gmail.com>
 L:	linux-iio@vger.kernel.org
-- 
2.47.3

