Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370565;
	b=l5lqbZUpDB1zzwo2R6N6SVG+dFyAirAn8VTW3bF8+xuucK0Sa31aXwQPgpRbcPO95Io1
	 lvB5b/HqnjidcJU79hivYaSRho3x47zHqgvXh6eFdMs2e5DpktZniYbcUVx1doQSuDBYz
	 jq//Rdk9q0aAWPwxFCutdyZpVr97aV1zIRZICt5L/BuqHmtN/0nB2RDmDUVaQhKwfiG8s
	 SVoUy6scg6c+I2y0q7xAbZtvztqPkg+e0Au0W2bFh2f3a4dAbTkczKDyit5XPl1ZXZRXe
	 JQ9qsPomAnls123BS6w/ULzzc/c+ZDxU09iWSaNse+of73ZJkmoZRlfNe9WMSWDJalw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370565;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=eixyPRR4PGLLwQvHjLw70o+mhaZ4eyPPuZ3SQY7VKKA=;
	b=l065tHBTlcFxTdRQ8wXK2bmzGt4OR/Hk8bQESGGopKLloA18Gu+k775mEmEiHoWuBsWT
	 2OzTLURjO8EM8nmPvXLTWO3R8ZYeZI3U8exw6manyER/MAIZ1Nz+oguGZ9utWz4N2fJCy
	 hFYoelbW1je2eeqqttWxM2cy1RdcGShCcYpqZIzG2Tvv5c1WWPyy7KPJLNYLzy//guHHk
	 +6blMht7AJ6TT/vOy/YB3ArDCwOIRDFxAJX+KjwzYOXBwYQSrtrjNjy6OSdKLlOXzQN/J
	 2kZXdq+++WcRkMre2Gd2s6+qAZrBaHsoHb6qMnTW0HuI3yyyATHnkYR5xNpaqqyYjjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gdMtf4gc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEFED606A333
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 07:49:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gdMtf4gc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C0911F000C2;
	Fri,  4 Dec 2026 07:49:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796370565;
	bh=eixyPRR4PGLLwQvHjLw70o+mhaZ4eyPPuZ3SQY7VKKA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gdMtf4gc79WFg6LWa9LrxYFDrMmMSdXr6SGXIubY5DG0HIpq9jOFP62AZt5vadQF4
	 ajxzn+E3JZYQB0UJGE8UUOhB79u3qkEMerh5DoVl/HOohWt85RxyPmv6w70fFSUJ0q
	 N1AwAXTrLwEF6wIgkTM3P8XvTPJh+viAZi5ASkqlVliC72kxRto5rYs4dAQU+aTnDe
	 HGbqHylnO68AfPo50f3MRJoBYwDdKMpXJC0xlcZ00TH2IaklIdTOd1mF+/Zjgskc89
	 dKc014lTQ20l45E+tIDdZJBk0rGo1z9JYIS5T8hgz3f2jtfE6KbrucbhaqsX+N6qfy
	 1gE2gMM0eacxg==
Message-ID: <sashiko-outbox-249341@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: input: touchscreen: st,stmfts: add
 st,fts
Reply-To: sashiko-reviews@lists.linux.dev
To: "sthho law" <17236081@qq.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <tencent_24E2E7771214F73657B404816A24822DDE08@qq.com>
References: <1796369755.32249.0@17236081.qq.com>
 <tencent_24E2E7771214F73657B404816A24822DDE08@qq.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 07:49:24 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: st,stmfts: generic device-family compatible
  string st,fts
--

commit c6f7ae3dc40b93a6dc1df1428737c87e1e61a263
Author: sthho law <17236081@qq.com>

dt-bindings: input: touchscreen: st,stmfts: add st,fts

This commit adds "st,fts" to the compatible enum in the STMicroelectronics
FingerTip touchscreen binding for panels running FTM5 firmware.

> diff --git a/Documentation/devicetree/bindings/input/touchscreen/st,stmft=
s.yaml b/Documentation/devicetree/bindings/input/touchscreen/st,stmfts.yaml
> index 64c4f24ea3dd0..c0fd879dda3ab 100644
> --- a/Documentation/devicetree/bindings/input/touchscreen/st,stmfts.yaml
> +++ b/Documentation/devicetree/bindings/input/touchscreen/st,stmfts.yaml
> @@ -19,7 +19,13 @@ allOf:
>
>  properties:
>    compatible:
> -    const: st,stmfts
> +    enum:
> +      - st,stmfts
> +      - st,fts
> +    description: |
> +      Panels running the FTM4 firmware use "st,stmfts", panels running t=
he
> +      FTM5 firmware use "st,fts".  Both are FingerTip controllers with t=
he
> +      same wiring.

[Severity: Medium]
Should "st,fts" be replaced with a specific controller IC model compatible?

Documentation/devicetree/bindings/writing-bindings.rst requires specific
compatible strings and forbids device-family names.  "st,fts" only names the
FingerTip S family, creating a permanent DT ABI that cannot cleanly separate
specific FTM5 controller variants, hardware quirks, or future generations.

The schema and commit message also distinguish "st,stmfts" and "st,fts" by
firmware generation rather than controller silicon.  In addition, the commit
message states that panels report these compatibles, whereas DT compatibles
are defined by bindings and written in DTS files.

Defining compatible string(s) for the specific ST controller IC model(s)
being supported (with an explicit fallback only when multiple models share
the same programming interface) would avoid locking in a generic family nam=
e.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_24E2E777121=
4F73657B404816A24822DDE08@qq.com?part=3D1
