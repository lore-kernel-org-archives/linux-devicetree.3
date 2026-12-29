Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572671;
	b=HfDFm5/suyweoM3wLMtCo0ApIwLtfLfYlK9GrcKTDoHlgvtcAeKPH/FcArR8+C0n9cku
	 7udkx2fQLdCBsxyqb8Mc4rOP2asEKT6m+MA+F3xugg1VuYAf8GHVO3o5qGzkTX3j6EyHJ
	 JcGvU4zbjPax5nT9f48ouB0n/h1wzgKPCv5usnzrC7GrDTOf7qHJjeDmjXCwibcrqgbKB
	 oqzVeDPpIUvSadv5O7tkwIaWbxeKgaevnPORYzxLQCOLdIVKDoH/AkB9ivRWp48zKSJvC
	 jtj3xIfPqniWGv0Tx3H8vzGDYRFn+FVetnjYaIP7puZ4FpAC1mKU2HZKkdokV4BmVPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572671;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+UygxxAJYGcbghkHsQo6XcK7dbyOoLBgtp45C9rrKGw=;
	b=vtcX9bwfr5zOIgIrCqytpQlbxCW+1ybP7snhesvemIZ1v8Wu2A3Ce88y4VsnvOeNm247
	 sm/o9KROC24bMCRTg742ximV15eyAgkGd48uaeDBoxB9GqdCLwjgr6MvGYpf3+OX9vKDd
	 /iKU/TiYAnlUz6gQ1kOAzEzi1TfyxQ6wlQFLSW4g5DvYXASW3P3dNXZZ3eGtBJeWhQKz6
	 zxHW/HpGsDbDZomGfHPeqgUp9Uroe9qHtNF5GL9VGocEvMMCK8En4eSDDo77JS+CYDpkL
	 SmxcuXCqDo3OALtzBx6vUAzFtFSW8oh5nufgo9a3VRiCO3hTvDbp/eRMq8w+ZPSpk8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GBZ1YFwk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8351606A31F;
	Tue, 29 Dec 2026 19:31:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GBZ1YFwk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 307781F000D9;
	Tue, 29 Dec 2026 19:31:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798572671;
	bh=+UygxxAJYGcbghkHsQo6XcK7dbyOoLBgtp45C9rrKGw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GBZ1YFwkamj/jCsHSUPa+zYBDD4573yIUSS/pGOIhgY4M5xsIOuOSXSaAXJlymuOP
	 4897npI+Cwz5J63e1g244CiEVeePZI8QCd5n7vhdcpLefFHHuOQALOjCipi7jUwpaq
	 Wx7GwxWv4sP+0J+SvmHIy1Bpe5UdqU8Q4CknBtSs50vHbbhN4dR9e9bD/PbKkhcBqy
	 cxozDblIoxvszmeYRqB/V+eErHe6EPQWmKLWIxS/6Bs0x7zVClDNf2QHiRZZwjf9XT
	 Rk/6hsL7Dot5Kw3+J1VPdngWXO/nLBy4NC24eaNEo6bi+sutaK4+Kjf0gxEoKNuw0L
	 w8ffQtKvHuRtw==
Message-ID: <sashiko-outbox-292008@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] media: dt-bindings: qcom,sc8280xp-camss: Allow
 required-opps
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Reilly" <jreilly1821@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261229192320.30-2-jreilly1821@gmail.com>
References: <20261229192320.30-1-jreilly1821@gmail.com>
 <20261229192320.30-2-jreilly1821@gmail.com>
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
Date: Tue, 29 Dec 2026 19:31:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: media: sc8280xp-camss: use items list for
  required-opps
--

commit 2862886d6577f89d7ef27c9c97c607ce97d7505e
Author: James Reilly <jreilly1821@gmail.com>

media: dt-bindings: qcom,sc8280xp-camss: Allow required-opps

This commit adds the required-opps property to the Qualcomm SC8280XP CAMSS
DT binding schema so that minimum performance levels can be specified for
its five power domains.

> diff --git a/Documentation/devicetree/bindings/media/qcom,sc8280xp-camss.=
yaml b/Documentation/devicetree/bindings/media/qcom,sc8280xp-camss.yaml
> index 354130aba9fc9..b52878ac9773d 100644
> --- a/Documentation/devicetree/bindings/media/qcom,sc8280xp-camss.yaml
> +++ b/Documentation/devicetree/bindings/media/qcom,sc8280xp-camss.yaml
> @@ -117,6 +117,9 @@ properties:
>        - const: ife3
>        - const: top
> =20
> +  required-opps:
> +    maxItems: 5

[Severity: Low]
Should required-opps use a five-element items list with per-entry
descriptions instead of bare maxItems: 5?

Bare maxItems: 5 allows fewer than five entries and omits the positional
mapping to power-domains.  Because genpd_set_required_opp() looks up entries
by power-domains index and ignores -ENODEV, a shorter list passes validation
while silently leaving trailing domains like top without a performance vote.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229192320.30-1=
-jreilly1821@gmail.com?part=3D1
