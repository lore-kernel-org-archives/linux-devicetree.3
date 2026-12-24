Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798102061;
	b=GYuTPK3J7olCpmh6m7DksMq0jizk1cUV0DfT2lhMBNTto121C5+hGa7dOg8eJq7oHNEZ
	 l/wEZbOlktoXRB6QcH0634Ek4Lx8kY0DKmN9E2+CZpRk7dLcHAntg8Tzq2VAFIAX4kYFi
	 RlJgAN11QaZ1+XlWJS/vJ64zPfmypy69P2ULxA4vGihoWKEI7lNoYCkPPHiVX+0eI1VuA
	 EYq2fvAsSsiXYU5A2emFQUN8/UrNFy7VwEXxoK8ZOG7za4W4+ON2L6meCDKKttg1Elxem
	 Zwz8gThjt/3Jm5sb+QzcGsUr5HgNQshKcGN9QF30FdyRBrEy4HG/SsJNGoTu2/0okqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102061;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=P2sV8C/pcxp0Cx1YrY3KJWE3S0rmCWPO9eqOdumCdl0=;
	b=Kry2teK0MmTzzFcNnbDHQ4gFcybRHOlYt5tCyDDu0sIAFgdSAuiGDQ+qRqj8Pq4Gd7iY
	 J5D3cZr9u4e9hGl9d3hWbfoXj2y+4tKmQkj5SYw35HEkYy25OJoMVDwWdaWIKTgaq9rHH
	 8bvQqEQ8NXyW3ujhWVv9g5/41Dzq2+GLBP18mcO7YJdb7KplZToMH/T9NQxxT0rJ0fqcm
	 IS3VCA5qQSN4kgoJ62P+5QmVtCWM7DlnMsobtqK9v7VMHwmFE5xuMOCH6YnZdT6KDXbJX
	 wFktJoR+3GlRA+Xie5RndRoTJJ78iw3fVm9pYcCU82S3qvf9OfXuN/dSQ/MgNghqAyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aS592KSZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A33CC606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 08:47:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aS592KSZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798102061;
	b=SFqDwBeiE4HiCNLIPQrJEqFz8fYOmU+BPelT5i20KJIRt8dLkzqJjS6adRiATSoSxr08
	 ITEQrzVGv8DijGmY4zoVXkcbNHLvpivQ/0Bk4ZSbcggemnaLGNDWJeM9QTQMowZ5Z/V8r
	 7uijlpOJyomEH16rqF/lb/P4QOl2l7HZeCWEKPmH7UE565I00ng2La9++qh3QwKPZQ6ou
	 XNO/EmkJdZhv6lBHZn4a4S9c4IHUS7Jq/65ahM2xQS4h2SLlSB/JBhunv1nK7aAi/rFnH
	 ARwVQIjSK3uAEogiS3MEiedqVhfNF+0dbDwxkdJGwkMgBcdZm+HlsNYjoA+iRCnvMZw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798102061;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=P2sV8C/pcxp0Cx1YrY3KJWE3S0rmCWPO9eqOdumCdl0=;
	b=VF6jx8bbIQPfMqcbb/wdXezPVOb6aaaYoD9Ayr6qefxCKr74ct0SjPKE3TztGa6a+ylN
	 VFuXIszW0pUJW3GFmPCtOTT5EWV2vEjWU8YCuZLGjQC/4zP3qptAJa7S6qTVbdE/eQNA4
	 dmGHR1SJJKrjLkm01YqXx8pDz6lr1NvdxQ+xDhhz2B41ZtfXd5JzyabYuxanjCsaOSv/Z
	 j4R35KhAKNGCGKoRrOTZaXQviD+AFDt4LiwVr6OorPQDrnL0+PlyFnd7ZXi/FZLAZmgtt
	 ZHvIm6m5CMgh2FAP+KjMLltmpfZxqVVmHQ8PPwA7D0SH/wBgyvBH9s+XI1GU8LAmaMw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E51571F000DB;
	Thu, 24 Dec 2026 08:47:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798102061;
	bh=P2sV8C/pcxp0Cx1YrY3KJWE3S0rmCWPO9eqOdumCdl0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aS592KSZRIR8eO6v3xRPJBmPgGFJVB/aAXuhRZdjd15oGE0vc/2VNy5RFiUh6pzJz
	 yjPBePW3L44zaffOSY6S4fLl7YLD/fVtpTPc1nkqgIa8viuS2OBplZ4+ouYx3lcUej
	 hqwN08b8sDVfl3p4UqJX14rxzgoWIzsx1kn4PXlSviOEj62KBB1tbDJ+jcna2jykYn
	 2+s7cAmWGui29DV9qegySizBFRJnl2KheaTCSBmFDQ//AWa9f3dek5ZuiH2h0h0Pz/
	 Eh/d1fI2b/UmMwiQoLOiNv//FT5fWRv1JNegPflRpwmSR07speEgJf3F26W9er6Mhj
	 FvLkgLJtkNoVg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6ED7557429;
	Thu, 24 Dec 2026 08:47:40 +0000 (UTC)
From: Aaron Kling via B4 Relay <devnull+webgeek1234.gmail.com@kernel.org>
Date: Thu, 24 Dec 2026 02:47:18 -0600
Subject: [PATCH 1/5] dt-bindings: display: himax,hx83112a: Add Retroid
 Pocket Duo Lite top panel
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
Message-Id: <20261224-duolite-top-panel-v1-1-a06d7cbf8022@gmail.com>
References: <20261224-duolite-top-panel-v1-0-a06d7cbf8022@gmail.com>
In-Reply-To: <20261224-duolite-top-panel-v1-0-a06d7cbf8022@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 Aaron Kling <webgeek1234@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798102059; l=1400;
 i=webgeek1234@gmail.com; s=20250217; h=from:subject:message-id;
 bh=mRLLgh1uzUTsPojOKkszf2s0drB2hvGBLOtCYslYE/c=;
 b=6+S4FNIo28kPoYJrTg92+NhSqJy37LCmqHxxM7PIxxeCZoKHALP6ZdSS+AVFdZRYUZ95gpmxy
 WiY1GAtUvTSCJRGXlqRy+7uwmu0fTnlzHv5A/r60asEByEC7Vbgd6Bi
X-Developer-Key: i=webgeek1234@gmail.com; a=ed25519;
 pk=TQwd6q26txw7bkK7B8qtI/kcAohZc7bHHGSD7domdrU=
X-Endpoint-Received: by B4 Relay for webgeek1234@gmail.com/20250217 with
 auth_id=342
X-Original-From: Aaron Kling <webgeek1234@gmail.com>
Reply-To: webgeek1234@gmail.com
Content-Transfer-Encoding: 7bit

From: Aaron Kling <webgeek1234@gmail.com>

The hx83112a is a display driver integrated circuit, a common chip used
for various panels. One such panel is used in the Retroid Pocket Duo
Lite.

This panel lists six different regulators on downstream. Add the three
extra regulators as optional. The panel is rotation 270 degrees to
natural, so also add rotation as an allowed property.

Signed-off-by: Aaron Kling <webgeek1234@gmail.com>
---
 .../devicetree/bindings/display/panel/himax,hx83112a.yaml     | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/panel/himax,hx83112a.yaml b/Documentation/devicetree/bindings/display/panel/himax,hx83112a.yaml
index 008a94608c424..9036dadd7f64f 100644
--- a/Documentation/devicetree/bindings/display/panel/himax,hx83112a.yaml
+++ b/Documentation/devicetree/bindings/display/panel/himax,hx83112a.yaml
@@ -18,8 +18,11 @@ allOf:
 
 properties:
   compatible:
-    contains:
-      const: djn,9a-3r063-1102b
+    oneOf:
+      - const: djn,9a-3r063-1102b
+      - items:
+          - const: retroidpocket,duolite-panel-top
+          - const: himax,hx83112a
 
   reg:
     maxItems: 1
@@ -33,6 +36,10 @@ properties:
   vsp-supply:
     description: Negative source voltage rail
 
+  vci-supply: true
+  vdd-supply: true
+  vddio-supply: true
+
 required:
   - compatible
   - reg

-- 
2.56.1


