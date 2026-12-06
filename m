Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796591776;
	b=IzWcNynK5d8kc5E1ujNl1YnWUl+qX1voA9LQE8bkF/PP64OUzUqkDv7Jn73dFDRkz5Cm
	 7dK582HVJ+Xx6eKGJx9/oV6PwCHiruYrgj/5EopnbiI8eA0b1Eo2EwwRDVX5JlJxvsjmB
	 Y83MbCiPAkHUr+YMruQPfkheel7THJf0lCWuXrW9++lmKbTvnu0C1j8j+NMNyS9HGWaD1
	 aiO9fYENNy91BXmU5nP7znkYQ+cDvuAnnF66o1f4wSfMMM+sVKcUlXNKc5URzEAYE7dz9
	 Mw5dqAEaei9JsJTBDnxQoP0ncSUhJN1INIrBYlbNjlzAa5jlFWwFNqcL1w1lcIH08Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796591776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Cef90DOrtQLskmsayQxE4etZEr1YJLkb4XPe1vka0Pw=;
	b=OsswvBBo9m1W9gGR72JHues8d1b48chFezpnem2c8CLHEHCSpabK8l7FKfToRshJCibr
	 8MmRaycU2d9/BE/BcRfzXeTMcWsXjosmqlZHGhUTvZ1TVyiHV8atiiKJBwmf2O4le5qdF
	 0sxCDHVBSZJRdXp032owIFwPcSD5m61qLojSNLoZH5cFelodUOcws30W0yiMH2QLVoCfr
	 Lp86X4AHp9eDCGP2ylNxqytSIVvaTf/FWTj76vINQuf/FlpsLHVah0DQjT2Gb1guKtsd+
	 nepF6ppWkeu6B627x6D9bEKDlLcXrmUD6oH9PMDiOPN4mp8uxlnkrAp744HTIP/bHWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vv6ksmiY;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3C2D606A31F
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 21:16:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3C2D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vv6ksmiY
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-33e48934fa8so771964eec.0
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 13:16:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796591775; x=1797196575; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cef90DOrtQLskmsayQxE4etZEr1YJLkb4XPe1vka0Pw=;
        b=vv6ksmiYLwGUt5HC/oZdKCW63woFyLuez7NEFw93wPtz9GD377TvMqjY+ClHHQXs4K
         rbAfJWIzyeZGgkZBdyG7OlIjbbgeseaxAkN7hxLPFLa151wqe3NMlcfdDKSuEW/9xeQw
         cEHX5yL1ESx3D3snmeJ6YbE3q/Wf9ybDJrBofAR+dRfYfTBSzy7hIXHyLRwhvygkzmZ9
         qLsQEyyosx07C2hsAmgSoZKCTa0tx0TCbETK1eLCBgZ6yPxxMW/hB47QzxNezZKkTNNw
         y7ETguXh8G7UfqSTf2319YMBq82Wa1fvCoUImSebatjM5+SWQ+WxnMFLkjVNaYUbzLfb
         1Mqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796591775; x=1797196575;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Cef90DOrtQLskmsayQxE4etZEr1YJLkb4XPe1vka0Pw=;
        b=z0lrANncwNIS9dLU5ajRMHLKb01BpaRAyX6aPZUupmP5n835hDMSdLOqSIjIiOjdED
         7AMgxM4m9+w8pbC0hUY86H9hIKuAiO/MJHMrC0H6W5U9HRlm0/SUnW3SGzC8wTLS5xbM
         b6oqpgbSy+4QADy4iG1UnMIDX5w/5uSsbdXMTc+qAf5rsVAkZF78QlwglgHmOwlVsW+i
         rHX9QU8cjJ/TrCdcroHxwDym2Tj3dMDQVC+7Ic8hx62xHpYqvPmYANl8iHGj2KjHDVA2
         a3i1AB4u7UZwlH8v1aZNi0OK2k1DVzeAoGrxTZ5DmSpzDEA6ezI2kM5MXnODZlkXDBFd
         HyLQ==
X-Forwarded-Encrypted: i=1; AL+hErFyfqmbFeaZ+eWXAJxxCzYk7sDVH0aUBqFs+1plKFz7OV9+kwdmkjVtLVWpCgBPnqKHhfood+m5RHPs@vger.kernel.org
X-Gm-Message-State: AB4q+uGDSBBrm/+1WEO+h6zkN+juMGmsiFraoUqjdLh/jnJr2Aqq+6Qe
	Ioxc/R/VOULwJiECjVqZgVQQZw14IE/cX4KEsLSIWlvdr896j3vdJU49p5BNGzVU
X-Gm-Gg: AZFdTZdoLqhcaUuEO+TRju9U8Ecq9WVa/dO1XOzNvQkAi3ZMjQPqDAVGH0w/xxpUIer
	uuV70VDzv117IrFlBNeOm8rcAymdrQw8X6eNF30MASpnkd7FiSTZTW9AsYAxPbsddyy66790NE8
	t/J1G44hVHIye+qqzL6LQh5bWl3bhkDwsHQtmjxdHB2gPo0FIlanSHcvmSJEZ5gM64ZYkzyeJGM
	WjbdGRUW2BQ7c7DYmzATVbK54Fi653i+a2TPhxtX1SOnzXX3SugWkQedMb998FVHuooTsttj8nr
	vdcJiNYPNA6+33cRHPxrGwmKh7VGeFntYrWS/AOkF9tStGGZ2LX+5D7mmGwUDPPgLugqoD1Rz9Z
	iTiODBq/i1s+8RuRpXoUBhljLGofjQ0sNk6U3Pngjy2Kqxcbg8omSytnVRgSGU/OjNG8MrDXNFM
	56ciSGuuKNaueeQRmBwCTKCx5eXsh5Lx+BlNvQIVReTIsOfKvEH0eyOr/B3ZdivkX7so4BoAbB+
	RTXaouxz7ojYABe3/NjHMFLgNvBdkiSdD/xZuEb7tJeP5PA9gMxW1xAktS9KO9N6TTjg1bUkBei
	dL5u7JkgATFO4Nh1PuR2+/grkqcDVHHw/CIgYeP1QljL2znlxgDsyRF+my2g7kNcetnEec6X/8O
	fSrs2YyQ7SQiNutXPpQQoXpTQn94rbul58jwykMN6qMWOApuxc07Ew3RXp5epfqvHHRGtdRFmSP
	1bkdb2s6f+EVdNGBoT79U=
X-Received: by 2002:a05:7300:4351:b0:383:71a:2b14 with SMTP id 5a478bee46e88-3875216184emr11178202eec.10.1796591774535;
        Sun, 06 Dec 2026 13:16:14 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm32648109eec.6.2026.12.06.13.16.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:16:14 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	devicetree@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: [PATCH] powerpc: dts: replace GPLv2 license headers with SPDX-License-Identifier
Date: Sun,  6 Dec 2026 13:15:55 -0800
Message-ID: <20261206211605.145412-1-enelsonmoore@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Many files in arch/powerpc/boot/dts contain GPLv2 boilerplate text in
their header comments. Replace this text with SPDX-License-Identifier
comments. Also take the opportunity to fix a few typos and formatting
issues noticed while reviewing these changes.

These changes were largely scripted.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 arch/powerpc/boot/dts/akebono.dts     |  5 +----
 arch/powerpc/boot/dts/bamboo.dts      |  5 +----
 arch/powerpc/boot/dts/canyonlands.dts |  5 +----
 arch/powerpc/boot/dts/currituck.dts   |  5 +----
 arch/powerpc/boot/dts/ebony.dts       |  5 +----
 arch/powerpc/boot/dts/eiger.dts       |  5 +----
 arch/powerpc/boot/dts/fsp2.dts        |  5 +----
 arch/powerpc/boot/dts/glacier.dts     |  5 +----
 arch/powerpc/boot/dts/holly.dts       |  5 +----
 arch/powerpc/boot/dts/icon.dts        |  5 +----
 arch/powerpc/boot/dts/iss4xx-mpic.dts |  5 +----
 arch/powerpc/boot/dts/iss4xx.dts      |  5 +----
 arch/powerpc/boot/dts/katmai.dts      |  5 +----
 arch/powerpc/boot/dts/ksi8560.dts     |  7 ++-----
 arch/powerpc/boot/dts/kuroboxHD.dts   | 11 +++--------
 arch/powerpc/boot/dts/kuroboxHG.dts   | 11 +++--------
 arch/powerpc/boot/dts/mvme5100.dts    |  5 +----
 arch/powerpc/boot/dts/rainier.dts     |  6 +-----
 arch/powerpc/boot/dts/redwood.dts     |  5 +----
 arch/powerpc/boot/dts/sam440ep.dts    |  5 +----
 arch/powerpc/boot/dts/sequoia.dts     |  6 +-----
 arch/powerpc/boot/dts/storcenter.dts  |  5 +----
 arch/powerpc/boot/dts/taishan.dts     |  5 +----
 arch/powerpc/boot/dts/warp.dts        |  5 +----
 arch/powerpc/boot/dts/yosemite.dts    |  5 +----
 25 files changed, 30 insertions(+), 111 deletions(-)

diff --git a/arch/powerpc/boot/dts/akebono.dts b/arch/powerpc/boot/dts/akebono.dts
index 343326c30380..38ac55764695 100644
--- a/arch/powerpc/boot/dts/akebono.dts
+++ b/arch/powerpc/boot/dts/akebono.dts
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for IBM Embedded PPC 476 Platform
  *
  * Copyright © 2013 Tony Breeds IBM Corporation
  * Copyright © 2013 Alistair Popple IBM Corporation
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/bamboo.dts b/arch/powerpc/boot/dts/bamboo.dts
index b5861fa3836c..07e862cec5c2 100644
--- a/arch/powerpc/boot/dts/bamboo.dts
+++ b/arch/powerpc/boot/dts/bamboo.dts
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for AMCC Bamboo
  *
@@ -5,10 +6,6 @@
  * Josh Boyer <jwboyer@linux.vnet.ibm.com>
  *
  * FIXME: Draft only!
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/canyonlands.dts b/arch/powerpc/boot/dts/canyonlands.dts
index 5db1bff6b23d..35c2df6fb62a 100644
--- a/arch/powerpc/boot/dts/canyonlands.dts
+++ b/arch/powerpc/boot/dts/canyonlands.dts
@@ -1,11 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for AMCC Canyonlands (460EX)
  *
  * Copyright 2008-2009 DENX Software Engineering, Stefan Roese <sr@denx.de>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/currituck.dts b/arch/powerpc/boot/dts/currituck.dts
index aea8af810106..956a89153798 100644
--- a/arch/powerpc/boot/dts/currituck.dts
+++ b/arch/powerpc/boot/dts/currituck.dts
@@ -1,11 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for IBM Embedded PPC 476 Platform
  *
  * Copyright © 2011 Tony Breeds IBM Corporation
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/ebony.dts b/arch/powerpc/boot/dts/ebony.dts
index 5d11e6ea7405..c7cf1ff7cbf9 100644
--- a/arch/powerpc/boot/dts/ebony.dts
+++ b/arch/powerpc/boot/dts/ebony.dts
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for IBM Ebony
  *
@@ -5,10 +6,6 @@
  * Josh Boyer <jwboyer@linux.vnet.ibm.com>, David Gibson <dwg@au1.ibm.com>
  *
  * FIXME: Draft only!
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/eiger.dts b/arch/powerpc/boot/dts/eiger.dts
index 7a1231d9d6f0..bba12f7a95d1 100644
--- a/arch/powerpc/boot/dts/eiger.dts
+++ b/arch/powerpc/boot/dts/eiger.dts
@@ -1,11 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for AMCC (AppliedMicro) Eiger(460SX)
  *
  * Copyright 2009 AMCC (AppliedMicro) <ttnguyen@amcc.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/fsp2.dts b/arch/powerpc/boot/dts/fsp2.dts
index 9311b86b1bd9..44fb76b68577 100644
--- a/arch/powerpc/boot/dts/fsp2.dts
+++ b/arch/powerpc/boot/dts/fsp2.dts
@@ -1,11 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for FSP2
  *
  * Copyright 2010,2012 IBM Corp.
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
  */
 
 
diff --git a/arch/powerpc/boot/dts/glacier.dts b/arch/powerpc/boot/dts/glacier.dts
index e84ff1afb58c..9c80e3bfea31 100644
--- a/arch/powerpc/boot/dts/glacier.dts
+++ b/arch/powerpc/boot/dts/glacier.dts
@@ -1,11 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for AMCC Glacier (460GT)
  *
  * Copyright 2008-2010 DENX Software Engineering, Stefan Roese <sr@denx.de>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/holly.dts b/arch/powerpc/boot/dts/holly.dts
index 02bd304c7d38..173bbd7bf22e 100644
--- a/arch/powerpc/boot/dts/holly.dts
+++ b/arch/powerpc/boot/dts/holly.dts
@@ -1,13 +1,10 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for IBM Holly (PPC 750CL with TSI controller)
  * Copyright 2007, IBM Corporation
  *
  * Stephen Winiecki <stevewin@us.ibm.com>
  * Josh Boyer <jwboyer@linux.vnet.ibm.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/icon.dts b/arch/powerpc/boot/dts/icon.dts
index 4fd7a4fbb4fb..9fc54eaa07f6 100644
--- a/arch/powerpc/boot/dts/icon.dts
+++ b/arch/powerpc/boot/dts/icon.dts
@@ -1,11 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for Mosaix Technologies, Inc. ICON board
  *
  * Copyright 2010 DENX Software Engineering, Stefan Roese <sr@denx.de>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/iss4xx-mpic.dts b/arch/powerpc/boot/dts/iss4xx-mpic.dts
index c9f90f1a9c8e..e90f1cb6d023 100644
--- a/arch/powerpc/boot/dts/iss4xx-mpic.dts
+++ b/arch/powerpc/boot/dts/iss4xx-mpic.dts
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for IBM Embedded PPC 476 Platform
  *
@@ -6,10 +7,6 @@
  * Based on earlier code:
  *     Copyright (c) 2006, 2007 IBM Corp.
  *     Josh Boyer <jwboyer@linux.vnet.ibm.com>, David Gibson <dwg@au1.ibm.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/iss4xx.dts b/arch/powerpc/boot/dts/iss4xx.dts
index 5533aff25e41..8ffa83fd1185 100644
--- a/arch/powerpc/boot/dts/iss4xx.dts
+++ b/arch/powerpc/boot/dts/iss4xx.dts
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for IBM Embedded PPC 476 Platform
  *
@@ -6,10 +7,6 @@
  * Based on earlier code:
  *    Copyright (c) 2006, 2007 IBM Corp.
  *    Josh Boyer <jwboyer@linux.vnet.ibm.com>, David Gibson <dwg@au1.ibm.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/katmai.dts b/arch/powerpc/boot/dts/katmai.dts
index 4262b2bbd6de..e001936e56b6 100644
--- a/arch/powerpc/boot/dts/katmai.dts
+++ b/arch/powerpc/boot/dts/katmai.dts
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for AMCC Katmai eval board
  *
@@ -6,10 +7,6 @@
  *
  * Copyright (c) 2006, 2007 IBM Corp.
  * Josh Boyer <jwboyer@linux.vnet.ibm.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/ksi8560.dts b/arch/powerpc/boot/dts/ksi8560.dts
index 37a7eb576d02..64fc8c88aaed 100644
--- a/arch/powerpc/boot/dts/ksi8560.dts
+++ b/arch/powerpc/boot/dts/ksi8560.dts
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for Emerson KSI8560
  *
@@ -5,11 +6,7 @@
  *
  * Based on mpc8560ads.dts
  *
- * 2008 (c) MontaVista, Software, Inc.  This file is licensed under
- * the terms of the GNU General Public License version 2.  This program
- * is licensed "as is" without any warranty of any kind, whether express
- * or implied.
- *
+ * 2008 (c) MontaVista, Software, Inc.
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/kuroboxHD.dts b/arch/powerpc/boot/dts/kuroboxHD.dts
index 0a4545159e80..3a4115cddd1f 100644
--- a/arch/powerpc/boot/dts/kuroboxHD.dts
+++ b/arch/powerpc/boot/dts/kuroboxHD.dts
@@ -1,5 +1,6 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
- * Device Tree Souce for Buffalo KuroboxHD
+ * Device Tree Source for Buffalo KuroboxHD
  *
  * Choose CONFIG_LINKSTATION to build a kernel for KuroboxHD, or use
  * the default configuration linkstation_defconfig.
@@ -9,13 +10,7 @@
  * 2006 (c) G. Liakhovetski <g.liakhovetski@gmx.de>
  * Copyright 2008 Freescale Semiconductor, Inc.
  *
- * This file is licensed under
- * the terms of the GNU General Public License version 2.  This program
- * is licensed "as is" without any warranty of any kind, whether express
- * or implied.
-
-XXXX add flash parts, rtc, ??
-
+ * XXXX add flash parts, rtc, ??
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/kuroboxHG.dts b/arch/powerpc/boot/dts/kuroboxHG.dts
index 0e758b347cdb..068cb6288d07 100644
--- a/arch/powerpc/boot/dts/kuroboxHG.dts
+++ b/arch/powerpc/boot/dts/kuroboxHG.dts
@@ -1,5 +1,6 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
- * Device Tree Souce for Buffalo KuroboxHG
+ * Device Tree Source for Buffalo KuroboxHG
  *
  * Choose CONFIG_LINKSTATION to build a kernel for KuroboxHG, or use
  * the default configuration linkstation_defconfig.
@@ -9,13 +10,7 @@
  * 2006 (c) G. Liakhovetski <g.liakhovetski@gmx.de>
  * Copyright 2008 Freescale Semiconductor, Inc.
  *
- * This file is licensed under
- * the terms of the GNU General Public License version 2.  This program
- * is licensed "as is" without any warranty of any kind, whether express
- * or implied.
-
-XXXX add flash parts, rtc, ??
-
+ * XXXX add flash parts, rtc, ??
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/mvme5100.dts b/arch/powerpc/boot/dts/mvme5100.dts
index a7eb6d25903d..4842a9830f7f 100644
--- a/arch/powerpc/boot/dts/mvme5100.dts
+++ b/arch/powerpc/boot/dts/mvme5100.dts
@@ -1,11 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for Motorola/Emerson MVME5100.
  *
  * Copyright 2013 CSC Australia Pty. Ltd.
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/rainier.dts b/arch/powerpc/boot/dts/rainier.dts
index e59829cff556..bc1df62b81f2 100644
--- a/arch/powerpc/boot/dts/rainier.dts
+++ b/arch/powerpc/boot/dts/rainier.dts
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for AMCC Rainier
  *
@@ -5,11 +6,6 @@
  * Copyright (c) 2007 MontaVista Software, Inc.
  *
  * FIXME: Draft only!
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
- *
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/redwood.dts b/arch/powerpc/boot/dts/redwood.dts
index 3c849e23e5f3..0c7264e377ab 100644
--- a/arch/powerpc/boot/dts/redwood.dts
+++ b/arch/powerpc/boot/dts/redwood.dts
@@ -1,11 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for AMCC Redwood(460SX)
  *
  * Copyright 2008 AMCC <tmarri@amcc.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/sam440ep.dts b/arch/powerpc/boot/dts/sam440ep.dts
index 7d15f18e1180..69f5cfdadd4a 100644
--- a/arch/powerpc/boot/dts/sam440ep.dts
+++ b/arch/powerpc/boot/dts/sam440ep.dts
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for ACube Sam440ep  based off bamboo.dts code 
  * original copyrights below 
@@ -7,10 +8,6 @@
  *
  * Modified from bamboo.dts for sam440ep:
  * Copyright 2008 Giuseppe Coviello <gicoviello@gmail.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/sequoia.dts b/arch/powerpc/boot/dts/sequoia.dts
index 60d211da9593..230bfedb62ed 100644
--- a/arch/powerpc/boot/dts/sequoia.dts
+++ b/arch/powerpc/boot/dts/sequoia.dts
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for AMCC Sequoia
  *
@@ -5,11 +6,6 @@
  * Copyright (c) 2006, 2007 IBM Corp.
  *
  * FIXME: Draft only!
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
- *
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/storcenter.dts b/arch/powerpc/boot/dts/storcenter.dts
index 99f6f544dc5f..0e279b74b9ce 100644
--- a/arch/powerpc/boot/dts/storcenter.dts
+++ b/arch/powerpc/boot/dts/storcenter.dts
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for IOMEGA StorCenter
  *
@@ -5,10 +6,6 @@
  * Copyright 2007 Jon Loeliger
  *
  * Based on the Kurobox DTS by G. Liakhovetski <g.liakhovetski@gmx.de>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/taishan.dts b/arch/powerpc/boot/dts/taishan.dts
index 803f1bff7fa8..69c00e6ff254 100644
--- a/arch/powerpc/boot/dts/taishan.dts
+++ b/arch/powerpc/boot/dts/taishan.dts
@@ -1,13 +1,10 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for IBM/AMCC Taishan
  *
  * Copyright 2007 IBM Corp.
  * Hugh Blemings <hugh@au.ibm.com> based off code by
  * Josh Boyer <jwboyer@linux.vnet.ibm.com>, David Gibson <dwg@au1.ibm.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/warp.dts b/arch/powerpc/boot/dts/warp.dts
index aa62d08e97c2..72f383921b86 100644
--- a/arch/powerpc/boot/dts/warp.dts
+++ b/arch/powerpc/boot/dts/warp.dts
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for PIKA Warp
  *
  * Copyright (c) 2008-2009 PIKA Technologies
  *   Sean MacLennan <smaclennan@pikatech.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/yosemite.dts b/arch/powerpc/boot/dts/yosemite.dts
index 56508785ce13..ecd7b0dc085c 100644
--- a/arch/powerpc/boot/dts/yosemite.dts
+++ b/arch/powerpc/boot/dts/yosemite.dts
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for AMCC Yosemite
  *
  * Copyright 2008 IBM Corp.
  * Josh Boyer <jwboyer@linux.vnet.ibm.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
  */
 
 /dts-v1/;
-- 
2.43.0

