Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798002135;
	b=l3cBXFpt7/h4XiarQDB3WGWm+NA1TXByqqWXzvrvwa1Bc+9HjMEVDmTrSmxQ4T39qQq2
	 BalO3SzrXbTzHv4qh+wx9PZWim3MrVhDV6LcQzabPc1rQWS00Bnlsp6Z7KXu/iysIz4yF
	 nHVdnPuqTPdLXTnNdGnmWmD2QZVoLqvBfqKlHyIHbF7z4vj+u+RnQho/y8s/oFc6VnSxW
	 avY1gWBbvo+mYqkkiVTvQ1Z2XmgpZzZXtBP5K8S9uM9GZlrqXvpyQ3+S7Qz5RgiAbWT/z
	 KtHMga6qDE3aLK+iweLbWU/ij9D6UAgySlQqXrF9lvY/Pv5PXNr2MbpakvZx89NerzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798002135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ULVLom+3vx2Gqt3tbWR4FyL6QATEUzCMqhbsgXsv8WY=;
	b=RZ2QJpbTMrn+mjSfHNnu/lV1wT9Y09IlirFo1li9S4aHfbywAByJuvHdAKvkZJLJ19Xn
	 xHBvvU7ceyM/7dy7MsuOT7jPOhuqW/r+THt0PRZMG8wu23U7tNOiiCxbvYl4UKj69cGIz
	 fMu1Dh5AvCJcBveDKGcNuo4E06V+ZFgVQxbxMRw+GWM+SVCi7dpcYnbvh6vOhVM46Qy6q
	 GUXzkRQygrA49gBpyxak8dHYymo9XzjGAv72l3jNHG/ZU0qygkpp8gaFToLpimvgXKI0p
	 o4/CutvAei9BvGeGTW8SKtHX2jV90O0gKSp9nJ3mNsr6IkBWcmL18h7o/dEtHObW4dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=QnvtetmY;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CB44606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:02:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CB44606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=QnvtetmY
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bba3c1e0ccso589255a91.3
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 21:02:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1798002134; x=1798606934; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ULVLom+3vx2Gqt3tbWR4FyL6QATEUzCMqhbsgXsv8WY=;
        b=QnvtetmYTyUrQc5nwzhhhwO3KM/QV7sd7S3szSP1XpHXSS9rqcFq8LvzOqACTaPX/D
         B6r4Hxf2Q5bICD3CxZq6OeFy19PwAaSLpASfl09filV+E3PYIOFpzHwaSxd7dtBbuRiE
         pkInUa88XzG1pYaJK2jQ0GLQGU6TRvc9HpKzC5lejJK7Bxehwg+BH3SaQADQ/1Jh7ZjF
         DPKqUvZHFKYhALQhFjCCIY93DvSwKFBWQBS+mhqOJ2xQfuJi1YaXuwit/si3LNk/00FN
         tg8Qi1KCtoEMzvCmepoliUQtRc+Ci5cdJG1zfYaLNdfuh/DxjgmXL3+S6Yflk9PpED6f
         vS5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798002134; x=1798606934;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ULVLom+3vx2Gqt3tbWR4FyL6QATEUzCMqhbsgXsv8WY=;
        b=yLM6ZcHe9i0j8aR/pKLVkyYIQclE8zl+8oLimr+gPHMCUxIRpcZhPh0ygT90uxSwcA
         XfzmyubTgXsFJWifw1oZ06ZZv/2ei4V1gBcrn6ZQrNr2Z9YKkpRnVEduUhrK4MDyQERC
         PHMQg+ZUV7LYyBkmOfbYtdAKqZPCCVRG4VJmmAQP8OEhgNz1d4cj0MmBQp/5+5jZNhQl
         /Lir9X2LEXM7be9GQEkF7kOVmOXm0XwmMHZk6RO1sWsd6OyEtFhDCYVERrGpp33dCvwG
         rZRnwiGFVU/APJgNyGQkpiQBdlq5bgqw6X9/N+ZjoOiTZql+0nvMrOlmdiHIzOfCuPvm
         jbZg==
X-Forwarded-Encrypted: i=1; AL+hErFE6AzIY62H/egYOKsvX67K16NYPzXwrZrhibnqSKHif5SZ8vQZ+Pxzw7+QIEBrn7EUD7f0bhAsfk3R@vger.kernel.org
X-Gm-Message-State: AB4q+uEA23PWnotCKrmMTG6rI+lVc1J42Wa4+8KVKLxMA29KfNFbA4Fy
	3qeOxQiJhQ0t83xcESX7sHl82RvERDpSosJEI6fUd1vZM9gGzZihG2VpYS5Qh4U8NGU=
X-Gm-Gg: AZFdTZdWK4nb7ZeD4euWy5mvVLPOk2MdDxAS1nlYK9bdm/ziJnRgEHZqEPpLIRPL8ey
	Ows/YaSDw9NsPcY6mJmRFtnGxHNn42ZOIWquoMOhQmKevx/gNVAmUOGWBoJjMmAg2q4Drx1P6bK
	Qk7DuvoehKJfMOqjrotoz3Ae4btclDsGU7QDmeFUXRRH/H0196CJFSGXw9VpaYNL53K5153q201
	A0A0TlUXptkZF2fE/dtQusPjwRAFXlUESgxUUp2mhnrQr9qogBj7nNBXlmlLGof72Engi+lVvPp
	dXkx2IcYHkBTs3zp3QTZFvu8hRssj4bajf4AItJ13ofPCgFiK+3S7ihQsXZZUzjedfEJcsE6zFm
	A0UMgATSlPds89ipOV0YM6c4hWRRGm5/QVhS2oGVeT2D+JL/rxuxLMXEdtrFR5wA25ynEFa1NSO
	i2vpIjrCp01kzc5wIEaIwDUkrFry+nS5FOd+Mgb6o/wETMurubJxzWNYjNtdoxCCuGwpc94ItlP
	D+szAwH96pzV3BUSL8J5Qz0DxJd7W3+yqNdPKBmWkauzrY1idmAkIEAct9hAYM7aW/6hJAyptqP
	1zOoLPJHN2FnBGlaU2x/UTq+RTLuYuQmHviXMfHnz0omYLgGZk8mRrynhS/nENz8xYZqSVEDXfb
	5rxqJ3eOme3QgfvQ8oqIoyG3BXKdkK+j+8NA=
X-Received: by 2002:a17:90b:5185:b0:3bb:a327:a34c with SMTP id 98e67ed59e1d1-3bbbb7dab94mr3845577a91.47.1798002133851;
        Tue, 22 Dec 2026 21:02:13 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm14653387a91.14.2026.12.22.21.02.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:02:13 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-aspeed@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] dt-bindings: clock: ast2600: Fix PCIe reset definitions
Date: Wed, 23 Dec 2026 05:02:12 +0000
Message-ID: <20261222205600.1-1-william@wkennington.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the AST2600 datasheet (SCU040 Reset Control Set Register #1),
the PCIe reset output and output-enable bit assignments are:
  - bit 21: PCIe device PERST# output enable (active-high OE)
  - bit 20: PCIe device PERST# output control
  - bit 19: PCIe RC SSPRST# output enable (active-high OE)
  - bit 18: PCIe RC SSPRST# output control

Commit d3d04f6c330a ("clk: Add support for AST2600 SoC") swapped the
output-control (*_O) and output-enable (*_OEN) bit numbers and named the
active-high output-enable bits *_OEN.
drivers/pinctrl/aspeed/pinctrl-aspeed-g6.c already programs SCU040 bit 19
as the PCIERC1 output-enable bit, while
Documentation/devicetree/bindings/pci/aspeed,ast2600-pcie.yaml uses
ASPEED_RESET_PCIE_RC_O for PERST# reset control. With the swapped values,
any DTS referencing ASPEED_RESET_PCIE_RC_O (19) toggles the pinmux
output-enable bit instead of the reset output bit (18), breaking PCIe RC
reset on hardware.

Fix the bit numbers for ASPEED_RESET_PCIE_DEV_O (20) and
ASPEED_RESET_PCIE_RC_O (18), and replace the misnamed *_OEN macros with
active-high ASPEED_RESET_PCIE_DEV_OE (21) and ASPEED_RESET_PCIE_RC_OE
(19).

ABI impact rationale:
- Pre-compiled binary DTBs are unaffected because
  drivers/clk/aspeed/clk-ast2600.c maps numeric reset IDs directly 1:1
  to SCU040 bits without referencing these macros.
- No in-tree DTS or C driver currently references these four macros.
- External or out-of-tree DTS files rebuilding against this header that
  referenced *_O for PERST# previously compiled the wrong hardware bit
  (OE instead of reset output) and are fixed by the corrected numbering.
- The *_OEN names are intentionally removed rather than retained as
  aliases for bits 21/19: aliasing *_OEN to flipped numeric values would
  silently break any out-of-tree DTS that worked around the swapped 2019
  header via *_OEN (20/18), whereas removal forces a loud compile-time
  error so affected consumers are audited.

Tested on real Aspeed AST2600 hardware with PCIe root complex enabled:
verified live DT reset cells (18/20), PCIe RC link up, and downstream
NIC traffic passing with 0 errors.

Fixes: d3d04f6c330a ("clk: Add support for AST2600 SoC")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 include/dt-bindings/clock/ast2600-clock.h | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/include/dt-bindings/clock/ast2600-clock.h b/include/dt-bindings/clock/ast2600-clock.h
index f60fff261130e..262b98a5a869e 100644
--- a/include/dt-bindings/clock/ast2600-clock.h
+++ b/include/dt-bindings/clock/ast2600-clock.h
@@ -118,10 +118,10 @@
 #define ASPEED_RESET_DEV_MCTP		24
 #define ASPEED_RESET_RC_MCTP		23
 #define ASPEED_RESET_JTAG_MASTER	22
-#define ASPEED_RESET_PCIE_DEV_O		21
-#define ASPEED_RESET_PCIE_DEV_OEN	20
-#define ASPEED_RESET_PCIE_RC_O		19
-#define ASPEED_RESET_PCIE_RC_OEN	18
+#define ASPEED_RESET_PCIE_DEV_OE	21
+#define ASPEED_RESET_PCIE_DEV_O		20
+#define ASPEED_RESET_PCIE_RC_OE		19
+#define ASPEED_RESET_PCIE_RC_O		18
 #define ASPEED_RESET_MAC2		12
 #define ASPEED_RESET_MAC1		11
 #define ASPEED_RESET_PCI_DP		5

base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
-- 
2.47.0
