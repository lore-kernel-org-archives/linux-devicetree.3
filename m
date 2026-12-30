Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798605061;
	b=R51p+z+JHXpshW54bkQN24DrZT7/1MuqZftxS7w4JROo2a+eCFmY58Izeo70zK0k7GuL
	 yQ1w90UeCVSxW+lwOQNGgC6MP10bW/o7b9rnGEvxAzmlMnNKv1DsJZx3AV2nKUeThjZRp
	 sL9qMXmb6f131FMBaF3pN1787cZ3jRH0pDCog5RveYvpcAl8qXTnlftqmhmUpYZp1tYFZ
	 Fhze/7s3YDZFP2ADShMY1NvD400WXLSP99EwdsjbhgcwpUGPcLn8e7P8c8uvSqe5vi7V4
	 erwXJYmngLOY067koD521ufPaGA7jVDanNFKalQWVZBYOL0mu0/HPagPchYlr0cQFUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798605061;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IniCCPFl3o6mO27pC0Cp48uDrk3TNN5Mo4o7RhoZSek=;
	b=nxEFRds+LljE3OvLkBCrml7pkU7fdVAdk7BAFgWBfO8WHZ1JgYRCpDpskyTxAQk6Uwqy
	 f8x6pZDO8SD6AyPKsHPj/DXVRjjliG4/BCcL20+uBD+ZSNCvv1dV4cvNbeqTkkON9dxJp
	 jvfu+KRczJZh6bGCwVjnMMl6VMvV5B/cg5LJNNiQbdcPtJO7LdHble87x5OMSHFanoBmF
	 dghhXUkAqaBE8f0pxAfEwRRVLPQmjU8k1ppM29+QhoJKlbsbXI+CbP/NUMKVZC/VnPcQH
	 RmW8ZVe1qwNkc/z2rwYfjXNUfJRKahWEk4k1z+jQ8XYE+C0jaTAUcikGUR86ONTVRYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gahingwoo.com;
	spf=pass smtp.mailfrom=gahingwoo.com;
	dkim=pass header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=YXCkljAE;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=USkt9Pk9;
	arc=none smtp.remote-ip=202.12.124.157
Received: from fhigh-b6-smtp.messagingengine.com (fhigh-b6-smtp.messagingengine.com [202.12.124.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78D0D606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 04:31:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78D0D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gahingwoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gahingwoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=YXCkljAE;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=USkt9Pk9
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id EDA3C7A0172
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 23:30:59 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Tue, 29 Dec 2026 23:31:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gahingwoo.com;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to; s=fm3; t=1798605058; x=1798691458; bh=IniCCPFl3o
	6mO27pC0Cp48uDrk3TNN5Mo4o7RhoZSek=; b=YXCkljAEu16dfp5kGR8q1bPgYx
	hFccJkJb/SxDp8+qEteSnLF7DgmVXc5p+S4sQ9M80wBG4swYjMcKYGjbfPrAEop6
	wdwmL545xFtLkli0nfljMOlgFH4hJmU70+FVLkwfA06r71MZJdcg2S2lkHqDNAoG
	ZEsfTikVF1y4qlFtLSnNZsHAGesyLzSOyCEXpQvJMoV2KOD7bfgr7dCyhGGW9SX7
	+G242pDXFWTHAyHo4VIPk7OGXiLaEXtk7ny7EuoXyHkgGxbVkjFQiPWhMPWf582N
	qmx/1nlEMN00iVrbLUkGiZ9hT4vvAXe5lWwbggo8KxPPTracyJ/B3r8i27AA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798605058; x=1798691458; bh=IniCCPFl3o6mO27pC0Cp48uDrk3TNN5Mo4o
	7RhoZSek=; b=USkt9Pk9nh9cMjsd4t8H4FQsCEuLfdUvep5onskRuqNfmstjlpN
	yHoIntN5Gm2dy0btGoIpXtTZglj2jSgnirT1FCqvZ/tl/KNvugzs3LzkW3IlLw2v
	842DIbG88Ws6+5dVfpOl4QPTOxdZDcndHTsGkID0+4flKBIP/fohDRYjroaHadw4
	H7CtOF55ct/YhiWclXH3WSZKDFUlzp4C/AMpbo2rUJclIa7kQ0qsXaeyX4vVadEA
	TaJFVMgH+QLupdg8TczIAUf3CIdt9m8jrwDkrIh1zokE/teHfkuu7uARejWnlBTY
	6QFPN1JgAYzzbAel6bwbFrgGW/bsqhIggQQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=gahingwoo.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798605058; d=gahingwoo.com;
	mf=PGdhaGluZ0BnYWhpbmd3b28uY29tPg==;
	rt=PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:MSjXk4WG1rPX4KwUQiwatHUXo4yrTuMOtNjfgfMqNGWT0gM
	4/NHDuw0JUgcvi1SomhQA338l9jWMlt5VuBgKr0/9wrBwcvXt2FaYAGIXUJ6a82S
	LOoxWIdSlT6syMbFi92N6fs6lk2l22ER2JJ6CQYWswlar3Zzc0CZEgHs295qT04U
	sIMOxMGpkhulC548XpG0fxJ3e1E8ObBT3bzLRAFZqPRAo7asfXyX7CNcUpDs6DuB
	/5AjOiiZKba+tabW1af1tlwOCWdc4cjVTdq5Fb3E5S2JjZZmc2LzHz84hspfeBqj
	od2NoWguAqwyFbIBS3M3xcTG8dwfgMO55UOQlbw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:q9+wycHyPPWPFvnVbLZ078TR8TL/BadoSi6AQv3Xcxw=:W60/GO3V67GmtKCccti+9PoXvPX8r8CjgEO7uph0tZM=;
X-ME-Sender: <xms:AYk0a5FXcf2u13WLn01X8VNHhFX-vBKYKu4Ng6DBd46d-9-Qb61M2A>
    <xme:AYk0a5BnQFgPmgszavvj0ki0tBXt_TKfrL1WXMEO2GmwAlILRLYKvHNbhBTkCBixa
    Dw3wnoX6J4YShTT4H2HH32sK7B0WfuLegYnD9Ut2utEEApdLJeVZp5S>
X-ME-Received: <xmr:AYk0axwr99V4X1pHtCmOV_AUgw_B2AdZrapJ-jXDZ8sBo3DCdMcHneQwx-P9i58p0jKl9LKS_oUa0fAlXB4LQxMkLSogFCib0M9d1BEiZA>
X-ME-Proxy-Cause: dmFkZTFsRD+6l39p1iHrc4mY77+Kay4yHfU1pnpkSIYjFay3qJt1ONiH6nGdn2FlHbTDWj
    kNPBrTVg2vOdlXvoetH56a8LWjdvtIjtQObXcH4Jk8HBnrc0eDpTz1Ki2EP+50mW2j4HwJ
    4OPrWQxlNL36NXdQk8GitqysvJrfkAPFNOsqY0VSR6AeIYk+MDNqksyRmSJitMSYiVXB1j
    6JJuU7fMpTPBcGMbLB/VNDJZpyzkp20AFZVE/lS40lauQb/BglUFryznmmwddUMke3clnK
    ljzhr0NUFexeaHnooAwQc1+TPVbWlp7IGxXZzdrOg4oYDFQ/T/pp7uTHsDxt4tguuU1jRm
    bWDdv1VXQFKM3kRlpmej0qmvjDjWu7MdjpA2fsz9mmD6ebzGaor3xQRoYGnG6Zm6h9PemM
    xE7SDSrePOndw5i0IRszjOK+1Q27DIOedSV3hdmE3vJKOzTXFdKmOxOXJRidGbXvIJCphI
    VHmMvtHi1JUtChfabrvCNkBqtwIQ2Rm4XTH9LPzY0Hrz9CTLElCTPdIMfryRY6l4XNw8MH
    pUeSiaU9hB+js6wtbQbwRRGrWFaHSSC+IexAHIjl5Mdt6OAcX94BLAtiq14HUpBxPYRBXz
    gs30JRRaG5NxHzy34G8ifMpcytBwsZ2csd8BMLmLv2yZ7iTVALq5k8LTvMjQ
X-ME-Proxy: <xmx:AYk0a6Ae8c2ubTeiVnuLWMju7-8-exHo3bi73suScCGoy7vvVO1zlA>
    <xmx:AYk0a6DpTJce_CpNNSThu0Wm9JYT1kqYMPIuPbo_2NtYEiP0_P3__A>
    <xmx:AYk0a17QPweJdAkuclTnSGvL5_N_jzJ6-YCQ85AcjV-eFW23Ake5Ug>
    <xmx:AYk0a23rvqGh9xoPUTs91kRKCK7YtVTQidYbnbUch3dw3d82xEyCXA>
    <xmx:Aok0a9xUlvHJMKkC7JL81sfjmPM5Q9mMXuScdhhvLHMh4Mic7cV8obJ->
Feedback-ID: i7a5e4b5f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 29 Dec 2026 23:30:53 -0500 (EST)
From: Jiaxing Hu <gahing@gahingwoo.com>
To: Heiko Stuebner <heiko@sntech.de>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>,
	Igor Velkov <iav@iav.lv>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: iommu: rockchip: allow a third clock on the RK3576
Date: Wed, 30 Dec 2026 17:30:29 +1300
Message-ID: <20261230043030.3150867-1-gahing@gahingwoo.com>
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
Content-Transfer-Encoding: 8bit

The IOMMU of the RK3576 video decoder needs a second bus clock,
ACLK_RKVDEC_ROOT_BAK. The other IOMMUs with this compatible have two
clocks, so make the third one optional.

Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
---
The binding patch for the RK3576 NPU MMU, reviewed but not applied yet,
touches the same lines:
https://lore.kernel.org/all/20261222041731.2543354-1-gahing@gahingwoo.com/
I will rebase whichever of the two is applied later.

 .../bindings/iommu/rockchip,iommu.yaml         | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
index 6ce41d11ff5e..c8848650c5b0 100644
--- a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
+++ b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
@@ -42,14 +42,18 @@ properties:
     minItems: 1
 
   clocks:
+    minItems: 2
     items:
       - description: Core clock
       - description: Interface clock
+      - description: Second bus clock
 
   clock-names:
+    minItems: 2
     items:
       - const: aclk
       - const: iface
+      - const: aclk_bak
 
   "#iommu-cells":
     const: 0
@@ -72,6 +76,20 @@ required:
   - clock-names
   - "#iommu-cells"
 
+allOf:
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              const: rockchip,rk3576-iommu
+    then:
+      properties:
+        clocks:
+          maxItems: 2
+        clock-names:
+          maxItems: 2
+
 additionalProperties: false
 
 examples:

base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.43.0

