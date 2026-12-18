Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624500;
	b=bvQI9eX6JB1ykLuowVKVaIvys6wZVQM6EVq2plx6I/MGEe1P24aQZiXQ19RS+0I/AD7B
	 fHHGqX3blCBgrfPPZZdS6L3KJL08WSuxIraknGw8Kb6aacbCzvLzxH295H1O+wpHhXbuX
	 Pk1DgXtmYbh7eAc6EFeynihxGm/RDLFka6EVpGwIUfpLwXSX/lvjMvIzK73DLtQeTYVP9
	 izkAngOvYdmOiWyc7Y8DfXkFrKmWGQJNbOKQuwxe7sgeawOjEpk7YDALAPPtg09/MtewI
	 e73ZoApiRTApNJDmFLaiPMMoyocGNZCid7Q/OqiFhem+Ya3aUlbLYm5oYz/vt2EJ4Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Oi0jiLQGxR0Dplq15YNmJOILyPD3y1ynnRPTpEr914A=;
	b=xTN56KSJ67tu39omcZ5emJejerEyoCYPEaKD+LkT8V21YXll3WTbj60AP7ey5VBZDUFm
	 PI/7neorTSY3JhQyrTJhwXbT+XQNTf8mXUDRsBxXejM2VYL+p6k6M21kCCl0fzoIMfq9M
	 krOFgyqTHUE7r8eaoPDR+bB5FM0LzEZ3OQzEyzk5uhuseOOBi+xwSlR0jTOsgIqVwa3qX
	 Wp5P7lMl3F5Jo1c69ALIjP9R7f2jVFFcvBSSuFUrTTdZaRdqtc5VR9AGT65S7t4KoD+uD
	 b2ZMi8ecs319Wi448FQ7ED/c7RaXNyX/1vlM2ux9e9n6Z/yMf1EqrxxK564GtTZV/fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cqpwXWVw;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F75960A2601
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 20:08:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F75960A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cqpwXWVw
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so19625665e9.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:08:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797624499; x=1798229299; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Oi0jiLQGxR0Dplq15YNmJOILyPD3y1ynnRPTpEr914A=;
        b=cqpwXWVww3ksYPLDsZLsTI2C14Ky+xQhmsxa4/Jo197xXzkokRfMV2Qmv8blqZ00S+
         e9Su/lejjlHurr0yWPdCo7u32Zn01Og2N+AhswNx1Y3CJ9KoosMAmqhen64PlwnvGNhI
         9L9KRp1HXzRHZwtPnhUyg+77HICTXIREI0pPetb56dbIo+Wm6/mp8mTrTiFvJUO8nxYs
         jwKrMrt/mozgRKAo1jXBhmv98wUTqK44/QTK9MGq7cnXYlVMrysMGa+tTnVjsc244QuJ
         XRiWuVe7WRsg/5jWzx0j/wqci7pYIEIgCBR07s781qm4lbsv8ZhdmTKU28mB6adbjo54
         CZYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624499; x=1798229299;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Oi0jiLQGxR0Dplq15YNmJOILyPD3y1ynnRPTpEr914A=;
        b=VgjbHxN1oUEvSUy7kCtR8OodYR6QrUvf8DGsvlPX795C5FIAAYdC5h8hvapEpmRGyk
         EwZJzma3BcRhnGBiSpG7Aj0WBZ47NODzsA1MH0dj1PBq5xLVaR0CrbHiLt7r79VmQZ3M
         9ir8q2907WHr4M6h87uz3FQN3kPiIlslMkoUw1v9kM4yQd2ognmRJeT+hC5Lz5aW9kAn
         uuP9Py0L0jba2EBQwrAYdpnFRbrVfQUVGMAIyHhG2keISQgYqZVr0tYIrUEg017hRxbO
         GvoIw63n0Fp67CgrbpawBLEmJ3NduVg+9U8nfwfjBYdXiiq2HZTJMO+v5Q7Dtd46XnsD
         Kw0w==
X-Forwarded-Encrypted: i=1; AL+hErEOLPytudh/B0T4D0Y7EvzHjZ1phEpwyC+dVZxDVwdeIPJhqjZqtKZr0ZbpumcghsqHpB3sraK6exti@vger.kernel.org
X-Gm-Message-State: AB4q+uGIftMYLKKoBN2GFQJgfzT1iAL+QySsXjWGkm8TQKb33t0MbIJU
	Y45E97edc/xNjyo1h4Yh2lSCcNtaSlc8MCXbIBg4ckJXP8rwUEwKfJq95PNR6g==
X-Gm-Gg: AZFdTZed6utnU198nGCQS9kmj5AjlS3r9bXKlkIzPLvswJcpNJsn37MGkpDaCiywEt5
	IIyH767eESUTliCpi50vm9mERd9uSpCNU7o+4fWHVD6ghIxAwt/g67niaeg4HXe69F/YPUbHGNF
	SNpig6r5znxVR9RKeKl8jehPFvzFvAovtmIe4vG40pPtl9vVd0Ktq4kctHDw2IQltqMhHACLR19
	Hcdc2UWELbRtR05aluK6ifHRTT7x+cBXe9xnLMiiuHi3kQfa0Sn04f8rO2UsBlhdizaQSGLAcSq
	1qjfmnkJNs/9TbSkgIVI6DpfIbD2bDLJ9CBg9dpLFIOSythmW1YahU+225/Y97V+PiA3LYJiCtl
	Y9W2yrzQULp1/HavQazZ6YPoBn0Lrs13tWTe7BwICKclWNWevLCzwx5zB7V3DNEGp5xnPhCjgRm
	UKTEOofVJR2d+AFbT8XC4MZeW2i8xyb0aspLV24v4N2LZITGaemc2/rQP9uK0i8r+8Opt5zURNE
	P87aSXAs37luwvt3IXiXxqR/nxuVbAtHMcYlM4/heSjlOsnZj5cB+SVvBsSTBWjQ+rnuTEldK/m
	sb5pJ0nx4hPprbl05c0ySVdQSOHUQbu9ZgBnkZm5Py6nYXL/bfVzyXnRxT5CmBjabS77veTl0pN
	11HJBs2Yd3lM=
X-Received: by 2002:a05:600c:3b97:b0:4bd:99cb:5dbc with SMTP id 5b1f17b1804b1-4bd9df4b3f1mr116132175e9.4.1797624498881;
        Fri, 18 Dec 2026 12:08:18 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ccf6:690b:d30c:896b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm21946571f8f.8.2026.12.18.12.08.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:08:18 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Fri, 18 Dec 2026 20:08:15 +0000
Subject: [PATCH v2 6/9] clk: renesas: rzt2h: Move common CGC/CLMA code to a
 shared file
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
Message-Id: <20261218-t2n_bringup-v2-6-ffed55f99d27@bp.renesas.com>
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
In-Reply-To: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797624491; l=12654;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=QpPSr5d9HNogPpvNS0CsfEgivY2aruJDxzbp9zl00UA=;
 b=fSbDkTjeE/idizPfS5v9dk/Wf9W3ZfDXvwnLOgik4wVLTdq4QMZaCbSqhXCQFisOU2lPFwTcn
 BNicxlcE3RRCHmEbsJKXdwz7IRFzb67mlD0niut5EQ3bb/5aipJaYRq
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

The RZ/T2H CPG driver (r9a09g077-cpg.c) contains the register
configuration encoding macros (RZT2H_REG_CONF(), CONF_PACK(), etc.) and
the divider/mux clock registration helpers. The same code is needed by
the RZ/T2N clock driver, which uses the same CGC/CLMA register scheme.

Move these into a new rzt2h-cgc-clma.{c,h}, built under the new
CLK_RZT2H family symbol, and rename the helpers to
rzt2h_div_clk_register() and rzt2h_mux_clk_register(). Select CLK_RZT2H
from the RZ/T2H and RZ/N2H clock configs.

This is a preparatory change for RZ/T2N support, with no functional
change.

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v2
- Collected tag
---
 drivers/clk/renesas/Kconfig          |   5 ++
 drivers/clk/renesas/Makefile         |   1 +
 drivers/clk/renesas/r9a09g077-cpg.c  | 105 +----------------------------------
 drivers/clk/renesas/rzt2h-cgc-clma.c |  78 ++++++++++++++++++++++++++
 drivers/clk/renesas/rzt2h-cgc-clma.h |  69 +++++++++++++++++++++++
 5 files changed, 156 insertions(+), 102 deletions(-)

diff --git a/drivers/clk/renesas/Kconfig b/drivers/clk/renesas/Kconfig
index a02ca6b096c0..5004bfb07e6c 100644
--- a/drivers/clk/renesas/Kconfig
+++ b/drivers/clk/renesas/Kconfig
@@ -227,12 +227,14 @@ config CLK_R9A09G057
 config CLK_R9A09G077
 	bool "RZ/T2H clock support" if COMPILE_TEST
 	select CLK_RENESAS_CPG_MSSR
+	select CLK_RZT2H
 	select CLK_RZV2H_CPG_LIB
 	select MFD_SYSCON
 
 config CLK_R9A09G087
 	bool "RZ/N2H clock support" if COMPILE_TEST
 	select CLK_RENESAS_CPG_MSSR
+	select CLK_RZT2H
 	select CLK_RZV2H_CPG_LIB
 	select MFD_SYSCON
 
@@ -271,6 +273,9 @@ config CLK_RZG2L
 	bool "RZ/{G2{L,UL},G3{S,L},V2L} family clock support" if COMPILE_TEST
 	select RESET_CONTROLLER
 
+config CLK_RZT2H
+	bool "RZ/T2H family clock support" if COMPILE_TEST
+
 config CLK_RZV2H
 	bool "RZ/{G3E,V2H(P)} family clock support" if COMPILE_TEST
 	select CLK_RZV2H_CPG_LIB
diff --git a/drivers/clk/renesas/Makefile b/drivers/clk/renesas/Makefile
index 5c1b798118db..f76ae538d712 100644
--- a/drivers/clk/renesas/Makefile
+++ b/drivers/clk/renesas/Makefile
@@ -54,6 +54,7 @@ obj-$(CONFIG_CLK_RCAR_GEN3_CPG)		+= rcar-gen3-cpg.o
 obj-$(CONFIG_CLK_RCAR_GEN4_CPG)		+= rcar-gen4-cpg.o
 obj-$(CONFIG_CLK_RCAR_USB2_CLOCK_SEL)	+= rcar-usb2-clock-sel.o
 obj-$(CONFIG_CLK_RZG2L)			+= rzg2l-cpg.o
+obj-$(CONFIG_CLK_RZT2H)			+= rzt2h-cgc-clma.o
 obj-$(CONFIG_CLK_RZV2H_CPG_LIB)		+= rzv2h-cpg-lib.o
 obj-$(CONFIG_CLK_RZV2H)			+= rzv2h-cpg.o
 
diff --git a/drivers/clk/renesas/r9a09g077-cpg.c b/drivers/clk/renesas/r9a09g077-cpg.c
index 7dd1f44b26e3..394c7cd5e96a 100644
--- a/drivers/clk/renesas/r9a09g077-cpg.c
+++ b/drivers/clk/renesas/r9a09g077-cpg.c
@@ -28,34 +28,10 @@
 #include <dt-bindings/clock/renesas,r9a09g077-cpg-mssr.h>
 #include <dt-bindings/clock/renesas,r9a09g087-cpg-mssr.h>
 #include "renesas-cpg-mssr.h"
+#include "rzt2h-cgc-clma.h"
 
 MODULE_IMPORT_NS("RZV2H_CPG");
 
-#define RZT2H_REG_BLOCK_SHIFT	11
-#define RZT2H_REG_OFFSET_MASK	GENMASK(10, 0)
-#define RZT2H_REG_CONF(block, offset)	(((block) << RZT2H_REG_BLOCK_SHIFT) | \
-					((offset) & RZT2H_REG_OFFSET_MASK))
-
-#define RZT2H_REG_BLOCK(x)		((x) >> RZT2H_REG_BLOCK_SHIFT)
-#define RZT2H_REG_OFFSET(x)		((x) & RZT2H_REG_OFFSET_MASK)
-
-#define SCKCR		RZT2H_REG_CONF(0, 0x00)
-#define SCKCR2		RZT2H_REG_CONF(1, 0x04)
-#define SCKCR3		RZT2H_REG_CONF(0, 0x08)
-
-#define OFFSET_MASK	GENMASK(31, 20)
-#define SHIFT_MASK	GENMASK(19, 12)
-#define WIDTH_MASK	GENMASK(11, 8)
-
-#define CONF_PACK(offset, shift, width)  \
-	(FIELD_PREP_CONST(OFFSET_MASK, (offset)) | \
-	FIELD_PREP_CONST(SHIFT_MASK, (shift)) | \
-	FIELD_PREP_CONST(WIDTH_MASK, (width)))
-
-#define GET_SHIFT(val)         FIELD_GET(SHIFT_MASK, val)
-#define GET_WIDTH(val)         FIELD_GET(WIDTH_MASK, val)
-#define GET_REG_OFFSET(val)    FIELD_GET(OFFSET_MASK, val)
-
 #define FSELXSPI0	CONF_PACK(SCKCR, 0, 3)
 #define FSELXSPI1	CONF_PACK(SCKCR, 8, 3)
 #define DIVSEL_XSPI0	CONF_PACK(SCKCR, 6, 1)
@@ -107,21 +83,6 @@ struct r9a09g077_sysc_reg {
 	void __iomem *base[2];
 };
 
-enum rzt2h_clk_types {
-	CLK_TYPE_RZT2H_DIV = CLK_TYPE_CUSTOM,	/* Clock with divider */
-	CLK_TYPE_RZT2H_MUX,			/* Clock with clock source selector */
-	CLK_TYPE_RZT2H_FSELXSPI,		/* Clock with FSELXSPIn source selector */
-	CLK_TYPE_RZT2H_PLL3,			/* PLL3 Clock */
-	CLK_TYPE_RZT2H_LCDCDIV,			/* LCDC divider clock */
-};
-
-#define DEF_DIV(_name, _id, _parent, _conf, _dtable) \
-	DEF_TYPE(_name, _id, CLK_TYPE_RZT2H_DIV, .conf = _conf, \
-		 .parent = _parent, .dtable = _dtable, .flag = 0)
-#define DEF_MUX(_name, _id, _conf, _parent_names, _num_parents, _mux_flags) \
-	DEF_TYPE(_name, _id, CLK_TYPE_RZT2H_MUX, .conf = _conf, \
-		 .parent_names = _parent_names, .num_parents = _num_parents, \
-		 .flag = CLK_SET_RATE_PARENT, .mux_flags = _mux_flags)
 #define DEF_DIV_FSELXSPI(_name, _id, _parent, _conf, _dtable) \
 	DEF_TYPE(_name, _id, CLK_TYPE_RZT2H_FSELXSPI, .conf = _conf, \
 		 .parent = _parent, .dtable = _dtable, .flag = 0)
@@ -394,66 +355,6 @@ static const struct mssr_mod_clk r9a09g077_mod_clks[] __initconst = {
 	DEF_MOD("sdhi1", 1213, R9A09G077_CLK_PCLKAM),
 };
 
-static struct clk * __init
-r9a09g077_cpg_div_clk_register(struct device *dev,
-			       const struct cpg_core_clk *core,
-			       void __iomem *addr, struct cpg_mssr_pub *pub)
-{
-	const struct clk *parent;
-	const char *parent_name;
-	struct clk_hw *clk_hw;
-
-	parent = pub->clks[core->parent];
-	if (IS_ERR(parent))
-		return ERR_CAST(parent);
-
-	parent_name = __clk_get_name(parent);
-
-	if (core->dtable)
-		clk_hw = devm_clk_hw_register_divider_table(dev, core->name,
-							    parent_name,
-							    CLK_SET_RATE_PARENT,
-							    addr,
-							    GET_SHIFT(core->conf),
-							    GET_WIDTH(core->conf),
-							    core->flag,
-							    core->dtable,
-							    &pub->rmw_lock);
-	else
-		clk_hw = devm_clk_hw_register_divider(dev, core->name,
-						      parent_name,
-						      CLK_SET_RATE_PARENT,
-						      addr,
-						      GET_SHIFT(core->conf),
-						      GET_WIDTH(core->conf),
-						      core->flag, &pub->rmw_lock);
-
-	if (IS_ERR(clk_hw))
-		return ERR_CAST(clk_hw);
-
-	return clk_hw->clk;
-}
-
-static struct clk * __init
-r9a09g077_cpg_mux_clk_register(struct device *dev,
-			       const struct cpg_core_clk *core,
-			       void __iomem *addr, struct cpg_mssr_pub *pub)
-{
-	struct clk_hw *clk_hw;
-
-	clk_hw = devm_clk_hw_register_mux(dev, core->name,
-					  core->parent_names, core->num_parents,
-					  core->flag,
-					  addr,
-					  GET_SHIFT(core->conf),
-					  GET_WIDTH(core->conf),
-					  core->mux_flags, &pub->rmw_lock);
-	if (IS_ERR(clk_hw))
-		return ERR_CAST(clk_hw);
-
-	return clk_hw->clk;
-}
-
 static unsigned int r9a09g077_cpg_fselxspi_get_divider(struct clk_hw *hw, unsigned long rate,
 						       unsigned int num_parents)
 {
@@ -880,9 +781,9 @@ r9a09g077_cpg_clk_register(struct device *dev, const struct cpg_core_clk *core,
 
 	switch (core->type) {
 	case CLK_TYPE_RZT2H_DIV:
-		return r9a09g077_cpg_div_clk_register(dev, core, addr, pub);
+		return rzt2h_div_clk_register(dev, core, addr, pub);
 	case CLK_TYPE_RZT2H_MUX:
-		return r9a09g077_cpg_mux_clk_register(dev, core, addr, pub);
+		return rzt2h_mux_clk_register(dev, core, addr, pub);
 	case CLK_TYPE_RZT2H_FSELXSPI:
 		return r9a09g077_cpg_fselxspi_div_clk_register(dev, core, addr, pub);
 	case CLK_TYPE_RZT2H_PLL3:
diff --git a/drivers/clk/renesas/rzt2h-cgc-clma.c b/drivers/clk/renesas/rzt2h-cgc-clma.c
new file mode 100644
index 000000000000..fffad31f9fed
--- /dev/null
+++ b/drivers/clk/renesas/rzt2h-cgc-clma.c
@@ -0,0 +1,78 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Renesas RZ/T2H Clock Generation Circuit / Monitor Circuit
+ *
+ * Copyright (C) 2026 Renesas Electronics Corp.
+ *
+ * Based on rzg2l-cpg.c
+ *
+ * Copyright (C) 2015 Glider bvba
+ * Copyright (C) 2013 Ideas On Board SPRL
+ * Copyright (C) 2015 Renesas Electronics Corp.
+ */
+
+#include <linux/clk-provider.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/init.h>
+
+#include "renesas-cpg-mssr.h"
+#include "rzt2h-cgc-clma.h"
+
+struct clk * __init
+rzt2h_div_clk_register(struct device *dev, const struct cpg_core_clk *core,
+		       void __iomem *addr, struct cpg_mssr_pub *pub)
+{
+	const struct clk *parent;
+	const char *parent_name;
+	struct clk_hw *clk_hw;
+
+	parent = pub->clks[core->parent];
+	if (IS_ERR(parent))
+		return ERR_CAST(parent);
+
+	parent_name = __clk_get_name(parent);
+
+	if (core->dtable)
+		clk_hw = devm_clk_hw_register_divider_table(dev, core->name,
+							    parent_name,
+							    CLK_SET_RATE_PARENT,
+							    addr,
+							    GET_SHIFT(core->conf),
+							    GET_WIDTH(core->conf),
+							    core->flag,
+							    core->dtable,
+							    &pub->rmw_lock);
+	else
+		clk_hw = devm_clk_hw_register_divider(dev, core->name,
+						      parent_name,
+						      CLK_SET_RATE_PARENT,
+						      addr,
+						      GET_SHIFT(core->conf),
+						      GET_WIDTH(core->conf),
+						      core->flag, &pub->rmw_lock);
+
+	if (IS_ERR(clk_hw))
+		return ERR_CAST(clk_hw);
+
+	return clk_hw->clk;
+}
+
+struct clk * __init
+rzt2h_mux_clk_register(struct device *dev, const struct cpg_core_clk *core,
+		       void __iomem *addr, struct cpg_mssr_pub *pub)
+{
+	struct clk_hw *clk_hw;
+
+	clk_hw = devm_clk_hw_register_mux(dev, core->name,
+					  core->parent_names, core->num_parents,
+					  core->flag,
+					  addr,
+					  GET_SHIFT(core->conf),
+					  GET_WIDTH(core->conf),
+					  core->mux_flags, &pub->rmw_lock);
+	if (IS_ERR(clk_hw))
+		return ERR_CAST(clk_hw);
+
+	return clk_hw->clk;
+}
diff --git a/drivers/clk/renesas/rzt2h-cgc-clma.h b/drivers/clk/renesas/rzt2h-cgc-clma.h
new file mode 100644
index 000000000000..5c3c9d3f7a48
--- /dev/null
+++ b/drivers/clk/renesas/rzt2h-cgc-clma.h
@@ -0,0 +1,69 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Renesas RZ/T2H Clock Generation Circuit / Monitor Circuit
+ *
+ * Copyright (C) 2026 Renesas Electronics Corp.
+ *
+ */
+
+#ifndef __RENESAS_RZT2H_CGC_CLMA_H__
+#define __RENESAS_RZT2H_CGC_CLMA_H__
+
+#include <linux/bitfield.h>
+#include <linux/types.h>
+
+struct cpg_mssr_pub;
+struct cpg_core_clk;
+
+#define RZT2H_REG_BLOCK_SHIFT	11
+#define RZT2H_REG_OFFSET_MASK	GENMASK(10, 0)
+#define RZT2H_REG_CONF(block, offset)	(((block) << RZT2H_REG_BLOCK_SHIFT) | \
+					((offset) & RZT2H_REG_OFFSET_MASK))
+
+#define RZT2H_REG_BLOCK(x)		((x) >> RZT2H_REG_BLOCK_SHIFT)
+#define RZT2H_REG_OFFSET(x)		((x) & RZT2H_REG_OFFSET_MASK)
+
+#define SCKCR		RZT2H_REG_CONF(0, 0x00)
+#define SCKCR2		RZT2H_REG_CONF(1, 0x04)
+#define SCKCR3		RZT2H_REG_CONF(0, 0x08)
+
+#define OFFSET_MASK	GENMASK(31, 20)
+#define SHIFT_MASK	GENMASK(19, 12)
+#define WIDTH_MASK	GENMASK(11, 8)
+
+#define CONF_PACK(offset, shift, width)  \
+	(FIELD_PREP_CONST(OFFSET_MASK, (offset)) | \
+	FIELD_PREP_CONST(SHIFT_MASK, (shift)) | \
+	FIELD_PREP_CONST(WIDTH_MASK, (width)))
+
+#define GET_SHIFT(val)         FIELD_GET(SHIFT_MASK, val)
+#define GET_WIDTH(val)         FIELD_GET(WIDTH_MASK, val)
+#define GET_REG_OFFSET(val)    FIELD_GET(OFFSET_MASK, val)
+
+enum rzt2h_clk_types {
+	CLK_TYPE_RZT2H_DIV = CLK_TYPE_CUSTOM,	/* Clock with divider */
+	CLK_TYPE_RZT2H_MUX,			/* Clock with clock source selector */
+	CLK_TYPE_RZT2H_FSELXSPI,		/* Clock with FSELXSPIn source selector */
+	CLK_TYPE_RZT2H_PLL3,			/* PLL3 Clock */
+	CLK_TYPE_RZT2H_LCDCDIV,			/* LCDC divider clock */
+};
+
+#define DEF_DIV(_name, _id, _parent, _conf, _dtable) \
+	DEF_TYPE(_name, _id, CLK_TYPE_RZT2H_DIV, .conf = _conf, \
+		 .parent = _parent, .dtable = _dtable, .flag = 0)
+#define DEF_MUX(_name, _id, _conf, _parent_names, _num_parents, _mux_flags) \
+	DEF_TYPE(_name, _id, CLK_TYPE_RZT2H_MUX, .conf = _conf, \
+		 .parent_names = _parent_names, .num_parents = _num_parents, \
+		 .flag = CLK_SET_RATE_PARENT, .mux_flags = _mux_flags)
+
+struct clk *rzt2h_div_clk_register(struct device *dev,
+				   const struct cpg_core_clk *core,
+				   void __iomem *addr,
+				   struct cpg_mssr_pub *pub);
+
+struct clk *rzt2h_mux_clk_register(struct device *dev,
+				   const struct cpg_core_clk *core,
+				   void __iomem *addr,
+				   struct cpg_mssr_pub *pub);
+
+#endif	/* __RENESAS_RZT2H_CGC_CLMA_H__ */

-- 
2.43.0

