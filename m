Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798148497;
	b=Nm/8HB9H0imeElm9Z7Tv6pmDHvTKN0BqvTFvZmve7YujLTDAqNFPTWZfDH1sj/kDp2zF
	 umf7fb1wEK9exN4JVMf7CJWlRYJGh5GWOd65XPM13g2TNVQyv9hNtOjThnHtq7Fl154vx
	 KHZCyYHOKg7rcfh4fNIbvbfMDvzMWvlksEAD7A7KTzVnG1Lx0F2vqhrAQvruWAncd3Hxm
	 +zwuHT6mjr8mkKJw7D6aphJUHYhNOwkkcJTStPG5hbdnvekIXqoSS8jvo6VLputWOnNDQ
	 XTHPC0RpVPcw+lMu4BtKQ6HATpuIO/Jc2nWCbaWdB5d4ecdBPJ29Xg0940f94ccNngA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148497;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=w3FX+FpuKw4rASJEdoIOoIT//8C+S576dxofNqfXLE4=;
	b=O/WfMgoojKEE1u4AtN/SfwU5Z75ysmN07yiyPk5yzOvRxZBRk1lQoFcq0Xs+1px3UAoP
	 TnBzppqQtqP9u0F4rpRRDaILOVgTFrtJSkO1naYGGH3Un8U/CsvyqNYL6dadnliAJllkf
	 QrfVq/O1rCQLB+5tG+8Okyr1/pEtC2lZNg3jm/AITcnaAnDIT/OXIUaMpZhrTSvZ895/P
	 UD/oKHQQrGxSxSrD1ZOx3/dQ8JYYtCBCSAkI8AO0ca8NSfRr4QDpEydpWtDzXhBqynYq0
	 bDN2/sCQhNzQzzig/vLFHLn7cswYvXvch2EKqSLuEVZo1jf9nCXD9smmftn+fdW1Z0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ku9lUmKp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70BD1606A31A;
	Thu, 24 Dec 2026 21:41:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ku9lUmKp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AD341F000D9;
	Thu, 24 Dec 2026 21:41:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798148497;
	bh=w3FX+FpuKw4rASJEdoIOoIT//8C+S576dxofNqfXLE4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ku9lUmKp9ra3oDWKmiDwxkof9c/UwZaJXJ+etURPQ7IP4USX5rprogut2BJaqk1Gw
	 QWEr+Esfus/+6hUZTujM1D4cnD2PEPUOMGCIFlseo30QVZqP8ThdKH4LVQN9nyCP79
	 oLtGEhWe5CcDJC61g2pRsTpc6m1NUZ7e6ntxQvBLUJpA52kEJJA02xAQ+jpSlNOSzB
	 GPvnW0sIA5x2ROOuz8pQq3VnYfmTGoR01jbSpwI8GlE98tHPIh82GKMcCCKwX4gl9u
	 VPup9cXe2ABaIbpD0a+4teQJdcJ+un4Y/+KW6k7ZjgjP8LSKeEzkwtHemjtNpvY/Qz
	 NH2IeIuGqJ7/Q==
Message-ID: <sashiko-outbox-287703@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: display: panel: anapass,ana38407: Make
 vddio-supply optional
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nizat Mikayilli" <nacht@dxdmail.cc>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224-gts9wifi-enable-display-v1-1-59c9ce2acecd@dxdmail.cc>
References: <20261224-gts9wifi-enable-display-v1-0-59c9ce2acecd@dxdmail.cc>
 <20261224-gts9wifi-enable-display-v1-1-59c9ce2acecd@dxdmail.cc>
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
Date: Thu, 24 Dec 2026 21:41:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: anapass,ana38407: optional vddio-supply lacks
  hardware basis
--

commit 546af6a44d6ce89d5eae7697d413d943af0760ed
Author: Nizat Mikayilli <nacht@dxdmail.cc>

dt-bindings: display: panel: anapass,ana38407: Make vddio-supply optional

This commit removes vddio-supply from the required properties list and the
example node in the Anapass ANA38407 panel binding, leaving it defined as an
optional property.

> diff --git a/Documentation/devicetree/bindings/display/panel/anapass,ana3=
8407.yaml b/Documentation/devicetree/bindings/display/panel/anapass,ana3840=
7.yaml
> index 7811ea3550261..78de96074074a 100644
> --- a/Documentation/devicetree/bindings/display/panel/anapass,ana38407.ya=
ml
> +++ b/Documentation/devicetree/bindings/display/panel/anapass,ana38407.ya=
ml
> @@ -36,7 +36,6 @@ required:
>    - compatible
>    - reg
>    - vci-supply
> -  - vddio-supply
>    - reset-gpios

[Severity: Low]
Should vddio-supply be made optional without confirming whether the hardware
actually has a separate I/O supply?

Observing that the panel still works on the Galaxy Tab S9 Wi-Fi with L12B
turned off only shows that L12B does not power the panel I/O rail, not that
the supply is optional.  Bindings should describe the hardware rather than
bringup uncertainty (Documentation/devicetree/bindings/writing-bindings.rst=
).

If the panel physically requires a separate I/O supply, removing vddio-supp=
ly
from required weakens schema validation.  If it does not have one, keeping
vddio-supply in properties leaves an unverified property in the binding.

Since there are no in-tree devicetree users yet, the actual hardware rails
should be verified so vddio-supply can either stay required or be removed
from properties as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-gts9wifi-e=
nable-display-v1-0-59c9ce2acecd@dxdmail.cc?part=3D1
