Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797152326;
	b=K/hWEYR3+H5JOsKRiln/1M7vuRtfq3VhlngO0Ngcba+pMkrxN0A+wcSjQMnDfEnJu8SF
	 RvcLn9tr4WZ+JJij3EYTG7zXWc5kqLdQUT76d1EqDtH3E8t6+brhwM44H54/dZksGJRIb
	 5l2bcR7l/F+ehBmJBXfdRfARR1U3MqkryoPXw5D89k4TwQqvgubpzRL1AeSSaHUaX3Jf7
	 g90D8Aglh/FMGJUYwnbsluvrAEYTVBxmQF80nkFAbUu+4caQrUaYMYDqRpmEB8Ik0Rq+/
	 rkLKtFdLsiF360onGEMyL1Fw7IPjva1qwrJ1gAVQ+JMWSqkqlIEZnG9dRZob+UQ1Viw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797152326;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rDevMmxuG3TNOb/GeqdgTJX8q1iIX6GK9jI57XtAipU=;
	b=5hMRnixK8seekP2QunSlrhiI/1Kj7V8U6ltDL/pmKYS9fDjqLUsFyFiyCaqO8/Dd1Ioe
	 316afkUbSv7rfmbolji/Ro62Owt4SX5dIB26uuuJtBx8DPVJSr8hmOfnCdDuLte5X7xsd
	 2kuzd+2gpf3q7eO3p9qGIVoJdaxNjLpzLV7VdY7AoEfQFTVHBuldYbonQCdc9a8CCjdJJ
	 gid5Nu3YhHGhNdb52IxAB4ykQHKwcC9ivSKxyKVydzpdI6M4QTE43HS6SdWdulnsqUUrN
	 rKXeTgT07INIeByrCecnOg4npX2bV/f4GtGKXJyQPbmJLEZCb8Tfiuu3pFn54z1Zxcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VGKoHFlb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 300B0606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 08:58:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VGKoHFlb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B92281F00936;
	Sun, 13 Dec 2026 08:58:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797152325;
	bh=rDevMmxuG3TNOb/GeqdgTJX8q1iIX6GK9jI57XtAipU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VGKoHFlbjyEFbRqhKQRdAOerb3LVGDoh3DJ6AZ2A/WX8BXNbDjW5KoeFZXi/dtvT3
	 QNW6cf0vqlajs88HHwuqqbYdJ+VT+Ogdk06sIfuPvwaOgygfzUtJsgjlw6nHaaEcHb
	 0Oe8nVT1rR0aF8FkH5J4gajkvo9lpQRfp+k5/uBm4sZJzIHtCHXmH+cYUprd//JbKW
	 MaHDzC/JGw8cWEe6pZ9vfPWXOjSH2loLt6oTL2x5paqxn7i2hgNZ25UQj0L3tKte4a
	 pZwXuqiGQa5NMT7xWlyI+jvWLbbVFUNnVZb+hrjIeEQeVVV0iQaUt2UaYeei9f7+WB
	 JTsuAJdt0rEGQ==
Message-ID: <sashiko-outbox-266506@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/6] dt-bindings: soc: mediatek: Add the MT6983 tinysys
 SCP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-aries-scp-v1-2-c971ecd4f07f@yahoo.com>
References: <20261213-aries-scp-v1-0-c971ecd4f07f@yahoo.com>
 <20261213-aries-scp-v1-2-c971ecd4f07f@yahoo.com>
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
Date: Sun, 13 Dec 2026 08:58:45 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Low] dt-bindings: soc: mediatek: missing items descriptions for
  5-entry mboxes
- [Low] dt-bindings: soc: mediatek: dead allOf conditional with
  unreachable else
- [Low] dt-bindings: soc: mediatek: custom mount-matrix properties lack
  vendor prefix
- [Low] dt-bindings: soc: mediatek: missing examples section in
  standalone binding
- [Low] dt-bindings: soc: mediatek: non-canonical property order mboxes
  before clocks
--

commit 0efffd615879b0924ccf68b2bfaecd2ffc43b1c9
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

dt-bindings: soc: mediatek: Add the MT6983 tinysys SCP

This commit adds a devicetree binding schema for the MediaTek MT6983
Tinysys System Companion Processor and its sensorhub child node.

> diff --git a/Documentation/devicetree/bindings/soc/mediatek/mediatek,tiny=
sys-scp.yaml b/Documentation/devicetree/bindings/soc/mediatek/mediatek,tiny=
sys-scp.yaml
> new file mode 100644
> index 0000000000000..9a88aa42eccf7
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/soc/mediatek/mediatek,tinysys-scp=
.yaml

[ ... ]

> +  mboxes:
> +    minItems: 4
> +    maxItems: 5

[Severity: Low]
Should mboxes define an items list with a description for each entry?
Without per-entry descriptions (or mbox-names), the schema leaves the
positional order and role of the five mailbox banks undocumented in the DT
ABI.

> +
> +  clocks:
> +    maxItems: 1

[Severity: Low]
Can clocks be listed before mboxes to match the canonical property order
(compatible, reg, reg-names, clocks, then other standard properties)?  The
same order should be kept in required once clocks is moved there.

[ ... ]

> +    patternProperties:
> +      "^(accel|gyro|magn)-mount-matrix$":
> +        $ref: /schemas/types.yaml#/definitions/non-unique-string-array
> +        minItems: 9
> +        maxItems: 9
> +        description: Rotation matrix from the firmware coordinate system=
 to the board.

[Severity: Low]
Do these custom mount-matrix properties need a mediatek, vendor prefix?

Only mount-matrix is a standard generic DT property, so device-specific
variants need a vendor prefix (such as
^mediatek,(accel|gyro|magn)-mount-matrix$) unless individual sensors are
modeled using the standard mount-matrix property.

[ ... ]

> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          const: mediatek,mt6983-scp
> +    then:
> +      properties:
> +        mboxes:
> +          minItems: 5
> +      required:
> +        - clocks
> +    else:
> +      properties:
> +        mboxes:
> +          maxItems: 4

[Severity: Low]
Is this allOf block needed?

Since compatible only allows mediatek,mt6983-scp, the if branch always
matches and the else branch (along with mboxes minItems: 4) is dead schema
logic.  Moving clocks into required and declaring the five mboxes entries
directly under properties lets this block be dropped.

> +
> +additionalProperties: false

[Severity: Low]
Is an examples section missing from this standalone binding?  Without a
top-level examples key, dt_binding_check skips compiling and validating a
sample SCP and sensorhub node against the schema.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-scp-=
v1-0-c971ecd4f07f@yahoo.com?part=3D2
