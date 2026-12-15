Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330776;
	b=mGpXv08GO47mathDQi4EqPjKLQcrRLJpYZIXIygNAnUBBWvw/x3GfFnc5MkEZiQcuHag
	 IS2g0xBAMKb/KWvuh2go4Zd4SQ4zdNtnCUIFDKV5uU4UFhz8P7Mph6VovJHJt/r5Nt60H
	 rF9uznIbgtPS/eDN8Wx6Wq40DUHJ17AGgLWtT2lh9q3LDimrgqEZYWEAMb6clpulxhzgj
	 3bGy2TI/r1L6M1uUzoRxfTCL80jvg5JGGfPXZMYQ9Wzc37BXFnvkOrd2yQJk4OUkuDvFn
	 fMvbaNPKC+8UmoSuDQdGYAl0/+MVFKKSPCpy6SSOD/lbMEavn/L4c2Nft3vGNAUHDSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330776;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=vMZ1kw+xUOhAG30NxkAj3nTZx4BdvBW0PxEY2p5uBsI=;
	b=UhtlWfpVzXs8TcFm2MNzH2ALBmkmIAe2g30AueKvBxoCSPtZZYkgzR8s62+3udG0ajsd
	 pwRLIU2AcGB0pNmaAqOv4+88/WcM+GVyT7JoVUaOVPRk4ugZTHu5MTMtbDtwot49f/PxJ
	 bZQ6F7d4G4F/m0doiLmlXPxERm+vlCVkWZSAvEoiDfySB3FddR6O+Gku7LAtTXKz0xggY
	 apoYnIWuEt4AZMZBga/d6OEd9U67aTq++QuhlX2H+lw2a13Q9NRkH0k1XGmWBu8CzXPbO
	 GXQSHXVMU5gwd6LiGD/EBIBOH2Td5XGUEhph7Be3YGZn9Vj/q7D8srvPPR3vDN/GhSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=BruE8wS+;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1A02606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:32:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1A02606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=BruE8wS+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797330775; x=1828866775;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=/V8KHW69W0OVafomryhbyervED41q6OAM1gKjDc7KTA=;
  b=BruE8wS+SrBDgWAq8mpVMbAxCnLrhyRPfD+cqny+loQbIlieSnEctb3W
   LhEXXwH8oGMnXWOvF44e4OqGb/NR7D0qXNh/Ab4aQqM8tVyk0oi0R6T21
   S85dRAMmb3IyeEiw/wAaqfkpsyrdGnhhhE8Q/2QeXr9AA4XnOs3qr3LPP
   luIErBGkJCYwM1z+YXTT2sG78Uq31R+wZG8V42D/aN3SQZRm7sTLFeZSS
   K7taJOjchocYNKEPHw/DdEf+g0WNJjMC5/ZJli2IDtPiXz0S/oEfjXQlg
   vMQqeP95hHF+UpQ5Y6QajWypup/Y8CcbV2aV5pv0JgDbqhOelloYwwnnu
   g==;
X-CSE-ConnectionGUID: bNqZhQ+hToyqk/4s4GUtwA==
X-CSE-MsgGUID: 0KUj4omuSiu4903J/yx5RA==
X-IronPort-AV: E=Sophos;i="6.29,103,1794898800"; 
   d="scan'208";a="299342911"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 15 Dec 2026 03:32:55 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.85.152) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Tue, 15 Dec 2026 03:32:54 -0700
Received: from hyd-ld-i35088.microchip.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Tue, 15 Dec 2026 03:32:51 -0700
From: shravan kumar <shravan.chippa@microchip.com>
To: <conor.dooley@microchip.com>, <valentina.fernandezalanis@microchip.com>,
	<daire.mcnamara@microchip.com>
CC: <robh@kernel.org>, <krzk+dt@kernel.org>, <pjw@kernel.org>,
	<aou@eecs.berkeley.edu>, <alex@ghiti.fr>, <praveen.kumar@microchip.com>,
	<shravan.chippa@microchip.com>, <linux-riscv@lists.infradead.org>,
	<devicetree@vger.kernel.org>
Subject: [PATCH 1/2] dt-bindings: riscv: microchip: document Motor Control Kit
Date: Tue, 15 Dec 2026 16:02:41 +0530
Message-ID: <20261215103242.1039298-2-shravan.chippa@microchip.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215103242.1039298-1-shravan.chippa@microchip.com>
References: <20261215103242.1039298-1-shravan.chippa@microchip.com>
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
Content-Type: text/plain

From: Shravan Chippa <shravan.chippa@microchip.com>

Document the PolarFire SoC Motor Control Kit base board (RTL v2601)
with the "microchip,mpfs-motor-control-kit-base-rtl-v2601" compatible,
built on the MPFS095 SoM ("microchip,mpfs095-som").

Signed-off-by: Shravan Chippa <shravan.chippa@microchip.com>
---
 Documentation/devicetree/bindings/riscv/microchip.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/riscv/microchip.yaml b/Documentation/devicetree/bindings/riscv/microchip.yaml
index 137a6f413430..989d9950558d 100644
--- a/Documentation/devicetree/bindings/riscv/microchip.yaml
+++ b/Documentation/devicetree/bindings/riscv/microchip.yaml
@@ -38,6 +38,12 @@ properties:
           - const: microchip,mpfs-disco-kit
           - const: microchip,mpfs
 
+      - items:
+          - const: microchip,mpfs-motor-control-kit-base-rtl-v2601
+          - const: microchip,mpfs-motor-control-kit
+          - const: microchip,mpfs095-som
+          - const: microchip,mpfs
+
       - items:
           - enum:
               - aldec,tysom-m-mpfs250t-rev2
-- 
2.43.0

