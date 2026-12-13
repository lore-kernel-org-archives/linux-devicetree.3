Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797151337;
	b=bBLfRtyRG72ODT0ApYclTtiPpZaN8GziaGQ/pCg5AR+cSELouK9JgoCegqbJw+lgovi4
	 JLM/ZR70BEx9LhWLSv57/glJqJfOi9QLFtBuBPYLUsO8uLyNJ1HRZ//FG7LfkvxdTJCul
	 sEYCVUbNjLEOZ44ijLqru1J7ZHCYTGptahUrQGJGrMSWwB69rO2S2N+zQ7A7EoW0OiW80
	 T1pvisikP3lLVhz5j3OiJRi8NDSc8rH17FS077w3gxPvBtgTn+fpH5NJ9nzoiRGfP5Rzm
	 5ZzmDpUssz8Zn02jxcmqiojufl2lCsZ5qfPBiRZXXyEcldSKHM1fAtI0pMAJPzm8NBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797151337;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Y9f89GcuSoW5ZwUlTHd+vC+yjmIiINz1q5NSJ+jKCcw=;
	b=zrNFZ1hHE2exCP/7HzMp1qJ5Csn/8jv2SPCxrRhLO2KCpUHw6st93nmfNav1FPIrsA3j
	 5BNCgxLXvrsoQ5oQcKcEVvIkyN0LNqrHAX6RjjodST9gVGWoaiX5FqykzouN+h8jPLQK2
	 x5NYE7jEi3ouQWA8bf5FO+LU7dbRdfDmgiFO0qrnlalQ7DvNzPaMw/EjPKLrIBFsAMx02
	 A91a548XYJJwWXsLCVTcGYNskoVBDbi194qv9AgyozzrTd7HX6MbpEYIP0ZPQveiEXbQ3
	 P+o1UpFui2tDDm1HMd//Ach00QSK+cg6t5ZVRFzKf4n0qMrkkez1VUfnml+ppMEzT2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dF/654Ld";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFADB606A331
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 08:42:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dF/654Ld
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C6B01F00936;
	Sun, 13 Dec 2026 08:42:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797151336;
	bh=Y9f89GcuSoW5ZwUlTHd+vC+yjmIiINz1q5NSJ+jKCcw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dF/654LdYLs0vUQI7azQVCxxRfEwBps3fk4Bxqah5rd2L83eywLyFCavcYsLIgcwe
	 6D+2hPgaqc7ZlTyNA3uozXn381MBqJMWimjUzhtU58HUWBUeqxCOOQPoxGJmWIQE5I
	 gipMzjA4J8DxH+KFa+QKpD+Oa4wWWqa1WZEUfeUkRuK/sHEUB0F6pNw5rZlUlgVPF8
	 CetV/K5R4OTtvqlBMmTzkeo//7H/5vFbzoOIo6HoAZvClGOEp4UQfovk6q9Y6qPFys
	 3X6F7r6/nZvPgjgAHcLQAL6W5yRGx+SHn1bzOiBYXxd6xq5cZR96oiq+s+AhXcQuU+
	 sjmeq949JFROg==
Message-ID: <sashiko-outbox-266445@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dt-bindings: cpufreq: mediatek-hw: Allow three
 performance domains
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-aries-cpufreq-v1-1-301f6418863a@yahoo.com>
References: <20261213-aries-cpufreq-v1-1-301f6418863a@yahoo.com>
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
Date: Sun, 13 Dec 2026 08:42:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: cpufreq: mediatek-hw: missing SoC-specific
  compatible for MT6983
--

commit 035a00303dd764c6bc494a1e208d39c0156dd51d
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

dt-bindings: cpufreq: mediatek-hw: Allow three performance domains

This commit increases the maximum number of reg entries in the MediaTek
CPUFREQ HW devicetree binding from two to three to support the three CPU
clusters on MT6983.

> diff --git a/Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-h=
w.yaml b/Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml
> index d0aecde2b89b1..3cb32c1a84b81 100644
> --- a/Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml
> +++ b/Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml
> @@ -20,7 +20,7 @@ properties:
> =20
>    reg:
>      minItems: 1
> -    maxItems: 2
> +    maxItems: 3
>      description:
>        Addresses and sizes for the memory of the HW bases in
>        each frequency domain. Each entry corresponds to

[Severity: Low]
Should this also add a SoC-specific compatible for MT6983 instead of
keeping compatible fixed to const: mediatek,cpufreq-hw?

Keeping compatible as a single const prevents MT6983 devicetrees from
using a SoC-specific compatible as required by writing-bindings.rst.  It
also prevents per-SoC reg count validation and leaves the driver unable to
distinguish MT6983 from earlier SoCs if register differences arise later.

Using oneOf under compatible to keep the legacy mediatek,cpufreq-hw
alongside a mediatek,mt6983-cpufreq-hw entry with mediatek,cpufreq-hw as
fallback would preserve existing devicetrees and allow per-SoC reg limits.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-cpuf=
req-v1-1-301f6418863a@yahoo.com?part=3D1
