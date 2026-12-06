Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581489;
	b=GpZrwMMrkZgIdw819dyxxdjQ4wPsscP246/1lzQqiiclYdDDU0I1suIZf9dWvWTy7NWq
	 rHNY5QrptyAMC75Yf3A7wSsB5NiKICXtYBKRIH4rBEk+fHL5cgMmGFzs9BZo2MCyrfVtq
	 JigIsR3VctrE9ysNY/ErBVZKbKshbEajsdE+mwadrmjjgGiS+S3SVrzNp2wI8AN/3Bv49
	 HU3hr6KvjpS7QDuOCaRV+2SJzbTcTE2Upc1eaNrG11mowaPusHmhWzvcQdFVTDbpUbE6w
	 wgSbDwAwmrnIXfgFLYrHrGZ6eLZXo4OExPoNDiU01Babtiw932a5XC7o34RA+tCuiUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w1773JaZdHJ9uuJnzZg0ltVolqmQhLrUS7CzPBPvHs0=;
	b=roDTxOxAG7dG9S88N8wig25EJWL/16HQyAe+DXIZNkipoUMRPAqQz7NaXSqZW5y2D4Ru
	 EFpaV65Ue4KLuiGQ4aUreo6FJ8s04AmhmQUHvEV6uVQhH4dPd/x599smr5gXIrI2NqfYV
	 dk1eLE9MCMCyeP6Qj8jmYhjtshKsuqoKiP0vIrKy96xRKnrzlZkRQ0KbN/IFTPjHVTm1G
	 riQjR816uyJhEt2eqSJ0MzFQ/UcTFmeOpBs/TkJuwm5x3f/uzyZPf/Xpz78nEvSAYkdxW
	 yOJg+y6g2HmBvkQRvge1yXE63tjT7dgEJo3WCMnYRFVb2moItgNHFbq1lLXf12cqYmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hv7leF/8";
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F13BF606A322
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 18:24:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F13BF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hv7leF/8
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b59dfe466bso3307627c88.1
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 10:24:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796581488; x=1797186288; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w1773JaZdHJ9uuJnzZg0ltVolqmQhLrUS7CzPBPvHs0=;
        b=hv7leF/8b3gR5/1PXIWl4VG88/P/OEUjSt5i9vpmJhiBqBYCOeW+60ESnYTqxO9tJY
         Q4ipSnFkRqZOKkMao0aZg6ri1b1Wv+zGVcc82iGGJ/ROqOEgJ3YR37jr/B4ZENIbJmJi
         MxHrCqJRtBTECub3ckBmcJG2ucH3b+0TXJ4Ab9ZwVidIyWM4Ht7Bv4pC4LMZEeG4bgWB
         vXsfVtNMYWcYrqiVyLO/GLcV6hgyG4lI79iwIgOu6fUGH/pRhta+CyqTTGARY6c5ai00
         BNdBIDiygpouGl42pS4dFk7D0Zd9pMP6uQzFvtkhhQPos/i1mZb3ZLl2Xu+LHBEppyM0
         kmvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796581488; x=1797186288;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w1773JaZdHJ9uuJnzZg0ltVolqmQhLrUS7CzPBPvHs0=;
        b=wNTE1fAVouoZdYR5vfcoccEMFkZVHI5lzwmrLh+eBeHwVUCoaKILUPR659FJryT6NU
         S9EuK17RYUxZQmyIK1G/LWW83abuV0z8HMoIMJ3lt0KaDHCoc0zzpkx/51EqJPLHYz6E
         zLbPQLFN7o6NBM3FwM+mHw31OkePVDXAWEbgY1K2j8BwnW696fYwS9mf1m5dOtK/SlLk
         lm4DUnHxI7bT2Q8cNG26K2thkP9gS7Zwfs3SnN+IbCA3hosYe6WB1BQTkjaIgP3/YMOw
         02Y3SyHbPf2Yk1nB2E/kCJx7qMbwVRPFcpxImx+UeW/F+danycf6WY29DPb5Ut8VprmY
         ZLfQ==
X-Forwarded-Encrypted: i=1; AL+hErHqnrk8PGoSeYc/a24lVv7CzW/8N17dAe+zQd6ZUHseHQDLm3dWgct9LznLHecwj99xtuqIrcGvvUmE@vger.kernel.org
X-Gm-Message-State: AB4q+uF1RLTmA/ocnn2z8+TXehnwp7xFx+ze/5iKae7kLMvTG2S94/YX
	yAj6Xkeryffldz4BGWbhe7XFCt9gpnIz9Y/hTuue0o3iLg2tWniG3gDe
X-Gm-Gg: AZFdTZcFH7yZ1eWk4RprBQkcwTVtov1MPTA8FBK10d16cbah/2HSqqKlGfSskRFjvt6
	c5/UCBV/TrqYzjqaXcnVvjKVgjdLWgjen/QSTWSf7fEpo9gCI9mfKSgDz4XoHY8vnlZ/aEw8r8t
	2/5t8ntS3sxQ6s+/mpiyNTx7zkltuZ1EeBxZbID4WAQxAaeupe+UVScQLB2VvRh71vhaCaLYhVj
	K/RGZxKzmMr3x0ij8BybG6GyHxvqZC/HJXa8ezPljmP/j+PDnfWoP+DQdixmjP6kk/Rb3TJf+ON
	l9F3JAyzGGD9tIGwKTZoQ7CFcmyPoDM774ZooGJs8i78sbw76z6QdrwV5PVWeZzxoJJP99ckGk2
	Js4kYiTlzVxAqJTGY2o5NYfA09jOj6KKCWY95gF0MG4Bbed8J6lNxV4WHqS30zgIY3xSJFMFWt1
	30V1C1qTJmsnkKrGS8D6vM7r4LKH7ONqwjm6ToN8vPHZeMCpMY5e3ZER9HpGbaKxaiQj1ip2Scf
	kZ4q3BsBm8IC41nlMb6NQfjHYwsF/12fqsvqI6Xxcpqu+XCjPHtKNJWFVMqjGvsHbGQxIpZihyY
	7r0//IUVhvRElNRqYoPmMgfkjqin/dtHHk3OqLe+DWJr+C4=
X-Received: by 2002:a05:7300:2a93:b0:389:9662:df38 with SMTP id 5a478bee46e88-3899662dfd1mr1663305eec.5.1796581488043;
        Sun, 06 Dec 2026 10:24:48 -0800 (PST)
Received: from debian.prasanth ([103.175.135.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm33301315eec.12.2026.12.06.10.24.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:24:47 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: linux-remoteproc@vger.kernel.org
Cc: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Shuah Khan <shuah@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [RFC PATCH v1 5/6] selftests: firmware: Add AST2600 SSP counter test image
Date: Sun,  6 Dec 2026 23:53:03 +0530
Message-ID: <20261206182304.105150-6-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
References: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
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

Provide a minimal Cortex-M3 ELF source for the B650D4U SSP bring-up
test. Use the same vector, stack and observation addresses as the
driver validator.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 .../selftests/firmware/ast2600-ssp/counter.S  | 40 +++++++++++++++++++
 .../firmware/ast2600-ssp/counter.lds.S        | 18 +++++++++
 2 files changed, 58 insertions(+)
 create mode 100644 tools/testing/selftests/firmware/ast2600-ssp/counter.S
 create mode 100644 tools/testing/selftests/firmware/ast2600-ssp/counter.lds.S

diff --git a/tools/testing/selftests/firmware/ast2600-ssp/counter.S b/tools/testing/selftests/firmware/ast2600-ssp/counter.S
new file mode 100644
index 000000000000..32f2fa8cbdd0
--- /dev/null
+++ b/tools/testing/selftests/firmware/ast2600-ssp/counter.S
@@ -0,0 +1,40 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#include "aspeed_ast2600_ssp_layout.h"
+
+#ifndef SSP_RUN_ID
+#define SSP_RUN_ID 1
+#endif
+
+.syntax unified
+.cpu cortex-m3
+.thumb
+
+.section .vectors, "a", %progbits
+.word AST2600_SSP_STACK_TOP
+.word reset_handler
+.rept 14
+.word default_handler
+.endr
+
+.section .text, "ax", %progbits
+.global reset_handler
+.thumb_func
+reset_handler:
+	ldr	r0, =AST2600_SSP_COUNTER
+	movs	r1, #0
+	str	r1, [r0]
+	dmb	sy
+	ldr	r2, =AST2600_SSP_RUN_ID
+	ldr	r3, =SSP_RUN_ID
+	str	r3, [r2]
+	dmb	sy
+1:
+	adds	r1, #1
+	str	r1, [r0]
+	b	1b
+
+.thumb_func
+default_handler:
+	b	default_handler
+
+.ltorg
diff --git a/tools/testing/selftests/firmware/ast2600-ssp/counter.lds.S b/tools/testing/selftests/firmware/ast2600-ssp/counter.lds.S
new file mode 100644
index 000000000000..d6ecc6ccdfbb
--- /dev/null
+++ b/tools/testing/selftests/firmware/ast2600-ssp/counter.lds.S
@@ -0,0 +1,18 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#include "aspeed_ast2600_ssp_layout.h"
+
+ENTRY(reset_handler)
+
+PHDRS
+{
+	image PT_LOAD FLAGS(5);
+}
+
+SECTIONS
+{
+	.vectors AST2600_SSP_VECTOR_BASE : { KEEP(*(.vectors)) } :image
+	.text : { *(.text) } :image
+
+	ASSERT(SIZEOF(.vectors) == 64, "invalid Cortex-M3 vector table")
+	ASSERT(. <= AST2600_SSP_STACK_BASE, "image overlaps the SSP stack")
+}
-- 
2.47.3

