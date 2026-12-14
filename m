Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245933;
	b=raJA0bNbEyv/Q+ApSD8s7oYx2X5jagxOL+CtbN2pLvvVwX4osUlGGEAAebfKS6YRXuRX
	 3pu60MaCCPrErQctFUKbQHcxmW9JHs3Etska6SFxNA+c9AmsMwyPMA+Gm325rF1w7KGmm
	 ZnGzjveS7qxzlxhmMQ7tUI/Wz+dzAPzuPuH1yswVM3Uf2tls+5Aeabdb1PqGHMd3Jj/DJ
	 BHci9b51NevzW0TApjaK1aPXiwP/htiAsUYqpOPAC0O53YYVRZx7tww6cYLHP5l+r1aWu
	 p/SWChgtlJMz3z63pv1P00DRr/Ms2uZmPLwRoSZK9zUqA6vbfqkLz51W0GL3NqmTi1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245933;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jEehtMJQsTE16lduo9mzPtycGZklIvWQEh9qFl5Gmsw=;
	b=ZWGlAzsCY5gf5i1HZ9VYaOq2IsFob7fO3mJwD7BUSxBxvmJu7PlC082uiBwpdKbtM5RI
	 MIKUC3XhrFDfsuqqfWGI7tqUj4nAjBUiYhxKuqeS82+1Zj4eAerOTLEJVoUAp78l7QfiT
	 ehfpHoWETe6AxxazTogU/LmvWQTZHeFeR881u+UH6hPfRrVSP0m1F0LTSEnIVuJKYUKbx
	 eK4Vdda20CHq0NsApwsRCkUCZ9ztieHtD2EvKocCyjyPCWxcwws8d7yxHlUAREidQiCTt
	 cn3ympnrHmgSi4mqffgmc4fc9O2N/OKz5yD8VI3/UPetp0IFj+Mwmsjd1WuEFt51Gog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hiFfgHgF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08324606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:58:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hiFfgHgF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68CB31F00936;
	Mon, 14 Dec 2026 10:58:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797245932;
	bh=jEehtMJQsTE16lduo9mzPtycGZklIvWQEh9qFl5Gmsw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hiFfgHgFh3CrnAROG3Sy5sSGkbB+v5GHWe14htI86saQ4g+TcgZ4zBRu0wCYFgpy6
	 zVdr5tm20jW0Ek47pF4v8FGmIZxdk1Ax50s/e7M9qwNbaVR61MRokhFnaE40/Bt6Ix
	 IjOof/815d9vqK/pVhTzw/gcPySCpsnnAisIPx2bZ4vXFPRVsU9/nz2748irDFel5+
	 10eVc7ZngTIHm9huSNh/NaADJcCA3mE+6J2BdB78/p9XnibRnxF3wDjkvynlvZZcvQ
	 vgk/XmFKN/rKPGe029SK9EGo+Nik1m5yhnkVoSFfgJO1ux8izI+CuX9yrMMOXEBc+h
	 h0qNEeteM7IAA==
Message-ID: <sashiko-outbox-268358@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: media: i2c: Merge os05e10 into
 os05b10 bindings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bhavin Sharma" <bhavin.sharma@siliconsignals.io>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261214105015.77205-2-bhavin.sharma@siliconsignals.io>
References: <20261214105015.77205-1-bhavin.sharma@siliconsignals.io>
 <20261214105015.77205-2-bhavin.sharma@siliconsignals.io>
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
Date: Mon, 14 Dec 2026 10:58:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: media: i2c: redundant bindings word and inaccurate
  merge subject
--

commit ba4c546f011725890d2654cc713cc53ae27bcbf1
Author: Elgin Perumbilly <elgin.perumbilly@siliconsignals.io>

dt-bindings: media: i2c: Merge os05e10 into os05b10 bindings

This commit adds the ovti,os05e10 compatible string and updates the title a=
nd
description in Documentation/devicetree/bindings/media/i2c/ovti,os05b10.yam=
l.

> dt-bindings: media: i2c: Merge os05e10 into os05b10 bindings

[Severity: Low]
There is no existing os05e10 binding in the tree to merge; this patch adds
ovti,os05e10 to ovti,os05b10.yaml.  Also, "bindings" is redundant with the
"dt-bindings:" prefix.  A clearer subject would be:

  dt-bindings: media: i2c: ovti,os05b10: Add OS05E10 sensor

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214105015.7720=
5-1-bhavin.sharma@siliconsignals.io?part=3D1
