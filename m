Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831118;
	b=WNS/Iq5tZ8mvJNcpbchlbRIxKJ1KXZdH2rROQ6oRrP/pwf0zDff3Eu7CTzzrdmghI1AD
	 rR7SKZr/g0AptgtDKiaIlKvKwiDk0q8blI/MFAXUOckGVksm2O2JdeLrFcigGejX8MNLV
	 eHjkcXMXA4hegZ0AorFEGpTQT8Z4L9KNrEotp5e/WH7jgTnrRwdzzd7+GGY8K9MKcuvBc
	 mizPEHfrTIpSKkA4pWiQBbe2VMo3zVoeq9Z2XCzQrTlx4OtcI2kone9Np8v/pkrijIj05
	 NOQTv8+HexmfqvB/HABsKsOb1Db8PZzp3BurwK09NqioalutrCB/YjK8mpEyd9nF8cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831118;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=P+mtaHYQ2mMWv2O/SMYHn7HdbrP7UvzC/4CdUZ8CUaQ=;
	b=p1yUWwMEyk6ffuxch+EDk4yBtiBR8Fp5htlTlDMWn6Vr4mQly4b92uq2BL40AQGOCm71
	 QsAp9e7xrpaF7Oj6MM2AIGLN8pz7lOJgM2olRsw6TpRD8O84pawO/LZdwsz6FspwY7oSS
	 P0mV8v9p7TdlB2akNIgAGpBQ0aRyeL9k41QWeMo9frZ2HPPBJoFu/obiWyg+69jN6dzJj
	 R/r/SIm3RCQ/QLnXIID99uYTleA0UYp4fge9ntaLTD9hslIXD4VTy1hg8Vh7NZgBnU3Dt
	 kZdjeCjkFuKoRt9UYmYbBj0+pI3dpTGkK0IyyRN/s7SegWU0GVuG88HYjRvva8L0CDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WEKpPEA9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30205606A339
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 15:45:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WEKpPEA9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8155B1F00A10;
	Wed,  9 Dec 2026 15:45:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831117;
	bh=P+mtaHYQ2mMWv2O/SMYHn7HdbrP7UvzC/4CdUZ8CUaQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WEKpPEA9vklAzt5kmzTa3v8AeI7BFdNLhNkQLm8mbwVD4asxB5O6XtXm76AUQ7GEo
	 QGW7THB8xYI+dZ74ms9lkeqKcrzex5MpIrerOyL1RVnL1GUt7+kADp1+zpbA6aycAD
	 gtxmoCkdhagbW5r0lfDaeboHKsYbzEloeU8cbqUS/i+v6I/8cHUEWbH7cjwZnquTBC
	 BayN1I9cGdfrMxpfctyiN+KpAktOzHQtKVIkyZJHpOOn9UWA1Ls/c0xGzi/cX80asM
	 25WCXyu+8T8m3QUu3GBIUqWIG0MmLxr1FrWBajXK5ZBoXoOmfQTZjZumbK6n1paTPt
	 I6NqkVHhjBTfA==
Message-ID: <sashiko-outbox-259089@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/7] t-bindings: arm: bcm2835: Document the Raspberry Pi
 500
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peter Robinson" <pbrobinson@gmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209153639.727669-7-pbrobinson@gmail.com>
References: <20261209153639.727669-1-pbrobinson@gmail.com>
 <20261209153639.727669-7-pbrobinson@gmail.com>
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
Date: Wed, 09 Dec 2026 15:45:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: typo in commit subject prefix t-bindings instead of
  dt-bindings
--

commit abe7d2fa782413dff52cf8d51c1979b8caec938b
Author: Peter Robinson <pbrobinson@gmail.com>

t-bindings: arm: bcm2835: Document the Raspberry Pi 500

This commit adds the raspberrypi,500 compatible string to the BCM2712 D0
board list in the bcm2835 devicetree binding.

> t-bindings: arm: bcm2835: Document the Raspberry Pi 500

[Severity: Low]
There is a typo in the subject prefix: "t-bindings:" is missing the
leading "d" from "dt-bindings:", which can break subject-based patch
filtering and automated dt-bindings tooling.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209153639.7276=
69-1-pbrobinson@gmail.com?part=3D6
