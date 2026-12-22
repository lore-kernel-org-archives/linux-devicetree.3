Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797917445;
	b=DPGQyv9IVVsQ+mp7giW2QsgEc0agaZnmNLjUt4lNKgOT768f4cxElxwkM07xCCbyrd8s
	 JrR6/QYTcnMPjh9QVNeuY1qKGmlEiHGLLj+1myVTmHyiZldWlHnN2MPy9UstuduXqIfQ6
	 6I8m2KV+4ekgJgeXksfxzlutFioOclLDt9D846Jw2I4K5ZPQH5UfGs2qPpyimu6EjJXq9
	 kwGhZGfUPdpKEVPpKI3qvxurAO4IpM5G7tUe6o5hbxKD6mIaE/xLoNOMEwPkcdiYhLq31
	 2sMZLyGqJK3l42M0VoUTy/Uu4E8GtMkznwDf8szzhlNww8VvyIKuqsPEw1yTesSLc6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797917445;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=JL3Qgy6Zdu9V5GN8HWvkTl1Wq1sYl2OXZMXf1JcFhGo=;
	b=stX+YUmdC12NKcs0K0ZxWG5rndm/kgejFCeC6qTX9CxFOuqTdFfDc1gf28+hU1rrUuSd
	 kOlNBzHLftGd02K6SrRtrEX67/U69lP/4z6oHKpg5vPV0iLdrjuCIi3WUfvHe7ksfBOeq
	 poxjdpE4/bW2dU4W8cbH92Bs7YWX7HENY1344rjfpq1h5Fa4b46Qa0qAo0oEVy5uVO2v6
	 rYE7q0u0w7EpBddDr6TVGMPLIyfPOt0yQjiVaGOKMME7NClpB2YFt0+dZ+3HdlYwkWi8q
	 xzwoP1GdALnyLx5djjRLxkdXd0LN93YFsgFaDigZ3Ro5thYf0DIH+BJ1qAX49YRvrSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gahingwoo.com;
	spf=pass smtp.mailfrom=gahingwoo.com;
	dkim=pass header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=HS71J74u;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=kmUr5Btt;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74AE2606A33A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 05:30:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74AE2606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gahingwoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gahingwoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=HS71J74u;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=kmUr5Btt
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.phl.internal (Postfix) with ESMTP id A2025140023B
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 00:30:43 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Tue, 22 Dec 2026 00:30:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gahingwoo.com;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1797917443; x=
	1798003843; bh=JL3Qgy6Zdu9V5GN8HWvkTl1Wq1sYl2OXZMXf1JcFhGo=; b=H
	S71J74ur5S0Qeq+D2wEmnMPCX7eRolqLvSHdVqaoGQfKZUrV6GMDr6VnWCg+LrBZ
	XwLynPso1EninXvkK3SSEiMSgau3S3UUTSI8B7mXeTQMgPq7bthW1s1+ay4ZcnY7
	aH4pJd/OI0JITTJg7iDua9aIH1Z9VevBI7OJTpyR7WsAgsdqS7GzWA4XAdatH1C4
	nJ2icYIvnHIsAwk8sNv9pEqu24lkcBRyzACoKdtyVOWNsuAQY179EoTkGDT+ZQrv
	VA8o1jestpD7nEckpWdWNd5NLaPWaaDbeqt44HIemSWRWKZkkCvpZXUehFd0WgJu
	FuiTTQmsoP4efnEGt2R2g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797917443; x=1798003843; bh=J
	L3Qgy6Zdu9V5GN8HWvkTl1Wq1sYl2OXZMXf1JcFhGo=; b=kmUr5BttDGlzJfcJT
	xHTCM3QyunxsRhzqKQZHrhVAahIoBacNvKWk0AxQYI0lfvGbDFXmGV110mYo2UKh
	Rbnqwds8KMG/kElo1fRU5YDJd2ag8YdhD1Uzpa35X2AxUfKW8wpqhCIV+L16j8Pe
	AttPnGiYv8TUxaaR/elYZ7zIjhEhF3S0jO5QP0liqV0Y1SNFU6KDEeUDAa4nn9gh
	0AVbHmWDu/V0OTk1iRt8tVMiePE68UQQebEdqk0xFtCoVzJN+ymNIoWcUOYsXtSC
	qcy/uAZkUpPBVKD+Cu2v+vHumLsPpMAche8Mm1mb2Yd3o7Mc6re94nW13wODu8+e
	A2Xwg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=gahingwoo.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797917443; d=gahingwoo.com;
	mf=PGdhaGluZ0BnYWhpbmd3b28uY29tPg==;
	rt=PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:jCOxQfJs2lq9Xx663UuDaFHZgs9RkFt19OeNm0eN5lItcQy
	5uT2hYjsPIW36YCziO1I8MqoshWbMzFi0j/3xE4FAN3RMcVqbrzruxTaax0/fIM4
	FrWOD/ei9jnMu21J1lD647XXMr5mR9Q+c1V8YN6OMeTsTlVpfNfi/j6cqvOW/cAw
	V1e5xFPZQT2JEkNN+2iF85ohmTryq6ATGQtTJW18P/CPEHCZEpvpz+vt7WWSokWK
	IR3HSuFPziVC07o3daf5L/IItxxxt1uGrpqqdsuNGLjP6dpoRPMIDl5dGulE4vSk
	CliW95t2XJQYsgLEhgyWppOTpL5HBWr64Ib5Zqw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:mO98Y35sMw2Ht9C0Zqk865Ra7CexTiw+lwsyC1A1q2c=:ANkstA5lYKTOgLdpX3zjs2D2gIDyAH3ceoRvnlM8StI=;
X-ME-Sender: <xms:Agsqa7-GzB3oVukqzti4NZmTqFXvyCwBfyuftnRNulMxnacvH_DJaQ>
    <xme:AgsqayHhqemH1Sx_btD4gWFP5qrYd3y2mKuXIdqmL3nvlfoBVsPuOsNTiC1B4d5pe
    KNS8OmP8_8A0q261BKi3oPU62A1TpnmR4_00Km6fUQIxqnDI_3gbvo2>
X-ME-Received: <xmr:Agsqa0kC3uHpF8BNCkbl64r-iZv8wrqgNs1UMU5lRYunVfL8BrRQlH_knYxUsHiTR9BGUEpQnlDS7opqzUcDVQaIb6d2tox1ZVCfMSPXmg>
X-ME-Proxy-Cause: dmFkZTEd6pAJDXwq+2rzR/auOvu5FL3o2HMjGiwNUXaWZ8QvQFCIp2UeBxSbuH6wR2/1QZ
    Wu5Vz99WPpoGPmdjPSzmySqxEm3HF2l5A67tCawzJBRWYP811deoZbYdTLT1eK+Y4rrUWw
    sAmGb16lwLIoxht2TPWOchT23wie4eQfZFJLdMYIwtuCKx3SbLLDWK+wbSbWEQBdxM5ssL
    eNe51SdFCdcKH/zJmFsuvHn2eIcCg3tZIpFbP1PZT9sIUI5JzivzyCfrmcITTYTKeIvWBH
    4sZK5JIRcfdliqJJD9Va6vxt0hvEPetvqQQBOG5Ycu32E6OqtoV4EqP7nVS+1yCfSFz2Mu
    tbnZCEtzk3/F8yLiu+PvBc7CkRDPKgz26Zzc1u9dWjtojRdXay/ns+nTIShE+OUBgtmByE
    KpaHVf1ybnvpsdedYZ5iehshA7QD2NxQrRMz56HzyjuO4ELFzh34eossjGI/ZBK0GIWy/K
    2WBlgSQMaaFg8AUaYPmbkJ+WQTGN06SE/dXU983QdH25SAOPqIFYwxYBjbmXUo67BIkfTs
    ACwIVd+VVDKyv76lfr/gT2Jv/ySca0g1u2EYOM2Zh4NubUGfoXVOqoMLlv2fSydA1vWMwJ
    /dkaPWHUpPtj0ShMVM8vUFbejIVqHIhk4EE0Zw+4vngMTL3BlMHEZf+8qJSA
X-ME-Proxy: <xmx:AgsqaxdKgFiyGJXx-ak9_Xxq6svS5763NIy5NMpEzb4PJtXWGnlBHw>
    <xmx:Agsqa6DHnP9FRswphVjNjNLlejJdISI4kGIPym2CKefKv0AMpJmtZA>
    <xmx:Agsqa4yLwkoog8Hem3T3giCIDpAz4PF-raPY0HP9iO3_dMgEeL195w>
    <xmx:Agsqa6jqLLV5g_ykDfEGvhjr73Q06SrvY56dVa3MaBqtvZUUZybZVA>
    <xmx:Awsqa5QN5kU1faHFa3yeXCythgLvGwG1R5_NjI6J08pOgOMHs9H7_iIf>
Feedback-ID: i7a5e4b5f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 00:30:35 -0500 (EST)
From: Jiaxing Hu <gahing@gahingwoo.com>
To: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	p.zabel@pengutronix.de,
	ogabbay@kernel.org,
	zhangqing@rock-chips.com
Cc: ddrake@baylibre.com,
	royalnet026@gmail.com,
	sidong.yang@furiosa.ai,
	ulf.hansson@oss.qualcomm.com,
	abel.vesa@oss.qualcomm.com,
	sebastian.reichel@collabora.com,
	chaoyi.chen@rock-chips.com,
	shawn.lin@rock-chips.com,
	finley.xiao@rock-chips.com,
	diederik@cknow-tech.com,
	alchark@flipper.net,
	leonard@lausen.nl,
	vlwwwwww@gmail.com,
	jeff.hugo@oss.qualcomm.com,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v19 2/7] dt-bindings: npu: rockchip: add rockchip,rk3576-rknn-core
Date: Tue, 22 Dec 2026 18:29:41 +1300
Message-ID: <7031c1b5dc20ae3b41cd1278887d6435950b42e7.1797916149.git.gahing@gahingwoo.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797916149.git.gahing@gahingwoo.com>
References: <cover.1797916149.git.gahing@gahingwoo.com>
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

The RK3576 uses the same NPU block as the RK3588. Each of its two cores
has six clocks (aclk_cbuf and hclk_cbuf on top of the RK3588's four), one
reset and no sram-supply. Describe each SoC in allOf; the RK3588 still
requires sram-supply.

Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../npu/rockchip,rk3588-rknn-core.yaml        | 40 ++++++++++++++++++-
 1 file changed, 38 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
index caca2a4903cd..2eb9337819e6 100644
--- a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
+++ b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
@@ -21,6 +21,7 @@ properties:
 
   compatible:
     enum:
+      - rockchip,rk3576-rknn-core
       - rockchip,rk3588-rknn-core
 
   reg:
@@ -33,14 +34,18 @@ properties:
       - const: core # Main NPU core processing unit registers
 
   clocks:
-    maxItems: 4
+    minItems: 4
+    maxItems: 6
 
   clock-names:
+    minItems: 4
     items:
       - const: aclk
       - const: hclk
       - const: npu
       - const: pclk
+      - const: aclk_cbuf
+      - const: hclk_cbuf
 
   interrupts:
     maxItems: 1
@@ -54,9 +59,11 @@ properties:
     maxItems: 1
 
   resets:
+    minItems: 1
     maxItems: 2
 
   reset-names:
+    minItems: 1
     items:
       - const: srst_a
       - const: srst_h
@@ -75,7 +82,36 @@ required:
   - resets
   - reset-names
   - npu-supply
-  - sram-supply
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: rockchip,rk3588-rknn-core
+    then:
+      properties:
+        clocks:
+          maxItems: 4
+        clock-names:
+          maxItems: 4
+        resets:
+          minItems: 2
+        reset-names:
+          minItems: 2
+      required:
+        - sram-supply
+    else:
+      properties:
+        clocks:
+          minItems: 6
+        clock-names:
+          minItems: 6
+        resets:
+          maxItems: 1
+        reset-names:
+          maxItems: 1
+        sram-supply: false
 
 additionalProperties: false
 
-- 
2.43.0

