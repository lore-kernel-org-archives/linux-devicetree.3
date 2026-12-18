Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561023;
	b=YcszDdmOds2u9LtfE9aeCGgezJw/1GVfQB0VvGZMvQPsNebVgk+akfc3LDOyjLBz9huD
	 N0tjkE+tuCu/qAqixZzjWvQtXT1P5S3xj/ZVpw5lDNJOROW997XDCIS+KuBAXIwI+NcnE
	 PDo365LcTSsiMAuQq2nOUHBX/OP0Pi5B/9s5dzbV6F+uPFf8w+GdYe7qciLKmWWGBIA8N
	 80CquIB8c4MpLzhBC4OXuulmecjZzJhEd7Ilp2bxjDG2mzsTHDS7GviEwf+f7/fmLj+KQ
	 pLhaRkrXMju2nQWRuEh8iadkh20bjpGhbH6qJpO2KdRRqx/ml/i2risj1hnmCn9nFxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561023;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2yAyjV4kzlP6B8YGAh4idXoIUtr5Hm7NsGet1AiJjt8=;
	b=Dp2KWZhhPgKc3MlRJSD58bTpIk9nHeAC2WM8hZNBJxIHDVuuoxlZiPDuBU1JhSX3T3zL
	 YdmBdRFranX9lcnUeKlNTXIkJjMZq06JUa6sIynp/FGaYTsiDu5rFkXh/53IIAXsFgsy3
	 qS3c+BZ+zwV2d4M92wwrCS7j2laaly10T+/qKQPgE6uaQ+8id0nTlQMqgvcNf8/cy3hZZ
	 8TW0nKq6iSDFXwWJazWfr+R12i1sH2nTfJ/LgZG5MbgnXSZp39DePQLwy3GQF7J1O9Hbz
	 McY+of57tuYlrHtlaCLVtZXgqDIIxNPSg5l1nHDtHK1eqnKrIjLfZi5qUR0dF7fowQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hH1H26Fu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DEB9606A31D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 02:30:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hH1H26Fu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32A5C1F000D9;
	Fri, 18 Dec 2026 02:30:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797561023;
	bh=2yAyjV4kzlP6B8YGAh4idXoIUtr5Hm7NsGet1AiJjt8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hH1H26Fu23G6cDHcWC8xgGzaGt5YJ+PWfxTpu4u4JgLj7YMvY2yxLAomGGEKNWAbB
	 Eyl5IQgnOfphGlVyARPjXpXskmYRtC9c4i7480hz4BNC/okn1YgZnVQYBsZ8orkiLQ
	 3h+6c0QB31LUYBm1sgBh6kczqNSvbMvpLYissF0URacqZ5kAdDIWT9DcVR2Wl7oKPI
	 gC3dmKONLBvhCG3L0B+40URu0aRglWiN2UdAesCASs2kBGgz7gkdSRlH8DW29RegPW
	 5cgKA9o08WIJOQRnODXl4F/Fk3EBbRmwloEFbRat39aLkt7Y1VemI+wX+X9o8Kd8wA
	 Mi9G0599ljsHA==
Message-ID: <sashiko-outbox-276574@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/2] dt-bindings: thermal: amlogic: Add A9 thermal
 bindings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xianwei Zhao" <xianwei.zhao@amlogic.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261218-a9-thermal-v6-1-7e7896eff6c7@amlogic.com>
References: <20261218-a9-thermal-v6-0-7e7896eff6c7@amlogic.com>
 <20261218-a9-thermal-v6-1-7e7896eff6c7@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 02:30:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: commit subject repeats redundant word bindings
--

commit 326a51540384837c50e37da38ed2a62e2ad3ab9b
Author: Xianwei Zhao <xianwei.zhao@amlogic.com>

dt-bindings: thermal: amlogic: Add A9 thermal bindings

This commit adds the amlogic,a9-thermal compatible to the Amlogic thermal
DT binding schema and enables the two-clock requirement for it.

> dt-bindings: thermal: amlogic: Add A9 thermal bindings

[Severity: Low]
The dt-bindings: prefix already indicates a binding change, so the word
"bindings" in the subject is redundant; something like "dt-bindings:
thermal: amlogic: Add A9 thermal controller" would match DT binding
conventions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-a9-thermal=
-v6-0-7e7896eff6c7@amlogic.com?part=3D1
