Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797075258;
	b=pSfw1s/F1wBvtXF1R/MYYykCf1NHF2qWUWRVCsQidtyzdV8oddkv0NiMyDkpHXotXjmq
	 Fvr3uY0Zg91MosFoWGbuCf3Jfh0xLeJb4hGIH3/JE9KmikbBkQCxa9oAfncA+2OU5eMiO
	 s90z0jZasboS0mbc3BI9yk+Ff6PAAHQInPpx2k4w2mf8SzJanD+CBTxF/Frri8qq3M43T
	 VwdyZCWU0+fU322rTBb/hecqJdaWlpStqmNkOXrClrdwFC22FUiAAsBLZZ39Uk3+0Heau
	 CAfBZDzpkT15odKqYFl90CAhEfRC9Vi7BpTQCXeBWFXZz/sLdtoeyoaMOi81P5hdSXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797075258;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HJaLfajozIZsvrZlW8dpKjmHki5kO+BOTAgES+brb6k=;
	b=arlGzchjQ7E28UIhFdsF9wnYy0epwg5m+WmI4AM0dlsrI3pNaKnhZwsVSrsOOfgLq0bM
	 v21IGmjWnJSZcM9FsyBpfVvq32RP4HNHLPh9LeOfq3oqQqWMYrp/pFNAQMlGvyst1Z9sQ
	 QZ+hUHexXb03L7f14/y9cRoqbimocm+xZC4G8iLb0RXM58gnwhd28MeBkTiaRKvM26Vie
	 +a//qdvJuufkk2P6XtqxyBY+TZNF5b7mM9H/DhURG/XLmutlq6FESaXsBkoTaxnwxLJai
	 fJZe5tJlDUnNtLMLMCiVCiIesdSMZUwnhyA9CCC5y0uD9EWdTEb4Lq0kZuIpBzPeNmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOlXPaeY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1442606A329;
	Sat, 12 Dec 2026 11:34:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOlXPaeY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797075258;
	b=wiyAreWJZZCv2hQYujsteHkdCD6sJcz3iP9psVH7nsnJF7cdeDVfIozDOnozgiMcB0gs
	 vhYTevswlxMgoQ7ZEh3dylKTrEOcpgmwKVa2rK1RpWoMNa4U/7FB1EPXNSFyYuLrM0RZ1
	 UUlN+BZTzeQND8t7hF5xXWpO6EVRjV5bsQ9kauKIlMvyxjFY0HjGXZ+znya420WNfkp/f
	 OXhLssHCk4tisT97upt7JjmGqe6z05y0L3hCPlFC3tMXSafdHOO8xQzIsqU6wWTJSRTs1
	 RHQOWKFYUzzPeWs/bc2hUaOWlHd0TsRETlz9tvAFCo5RWxYl+0MoWx2B+6tJCmwFSHg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797075258;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HJaLfajozIZsvrZlW8dpKjmHki5kO+BOTAgES+brb6k=;
	b=sPbdPug/iHuFDjYMkczx9//fTaGSm0IRYFMpXSAVMPdJjtyd+uUxG/pGc94AF7qsgfCC
	 Hz1eBL5rkXiBjl9N6kqE4GYrKS//u0zQ39tImQe3gLB6l9juNFq+qdt3u82JKBEd4+2Qo
	 jNhroBUtc4QwA+hI3BA+dOf9tYXovC1AK3bALI4VpOtaXxhHnLmUX4VzOiDnaMMCTJfba
	 7LwaBLysaAgSe1dM6tRi+L6aaliSEzroanurHl2QYKccLlVSAikvPEYrxqv7c+20WxZnM
	 3u86sT0k2HLKYAGUiQ+Komfru74jcKtr1rA0Q/vPqINvhvEC6IDiO9Vp4E2LXCxxYfg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1950C1F01565;
	Sat, 12 Dec 2026 11:34:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797075258;
	bh=HJaLfajozIZsvrZlW8dpKjmHki5kO+BOTAgES+brb6k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aOlXPaeYwuI0YTq08rSrIh4SqsU+UN+N4c6MEwrkIDGQgxSx8Dy3Un1iUhmiaVVZz
	 ytxF88Ibomrc57HetPj+588aDsKy2LR62PJOnwkBAHAJC6rENmCrseIunOdiQLtAcn
	 Upa2yctt+IZlHbfrtnty2IkYIQTs4002NynHp7gbQrcxRsJdcbhMQnMgQkPsn77xDo
	 O9eljtpW9FHTLlnoTFKKOrXnpxbSMCkSepgWNO5Sk9PzJ8CEIQ7lJ/x443k3SFe2xc
	 Sh9a/b1KGg+kJjsSMA4B1Jv0cHci/mgZJ44ZFXf8svpnuMfwpIXc7kPous5B9zHjsk
	 FkrnFyBOXKosQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9373552E0F;
	Sat, 12 Dec 2026 11:34:17 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Sat, 12 Dec 2026 12:34:16 +0100
Subject: [PATCH v2 1/2] dt-bindings: arm: qcom: Document Motorola Moto G5S
 (montana)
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
Message-Id: <20261212-b4-montana-dts-v2-1-df7648bf1c51@proton.me>
References: <20261212-b4-montana-dts-v2-0-df7648bf1c51@proton.me>
In-Reply-To: <20261212-b4-montana-dts-v2-0-df7648bf1c51@proton.me>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797075255; l=688;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=yaYJ5OMhus9ccgUpwBlSzzDjKa445d+0XU07jogVWm8=;
 b=BB7G2VPAFBmPe/ke6gy1OIJj1LDetB2GcgU218KIW3cBZDdSIMQMd3lFHUtrj2z6w3LF+LyY1
 no2GVYoPK19CuDKY7N7tjR4mbo/9q8nZHlVFlrA70cMiPLvlp93gJPV
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

Add the motorola,montana compatible for the Motorola Moto G5S,
based on the MSM8937 SoC.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index 121ca557c..d4d56e5a3 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -295,6 +295,7 @@ properties:
 
       - items:
           - enum:
+              - motorola,montana
               - xiaomi,land
           - const: qcom,msm8937
 

-- 
2.56.1


