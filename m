Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619454;
	b=PaAHTu0pA40GqPlB22SWxJvLsTYPqDLKANaYRlgpBRP9mv/AosovbA+9Q7GnPL8M3P8x
	 i1EsSnHrec1+cbOhSGF5V3b2VmsRnJhZQrWezEv34BbfPuOp+nVegvRrGrPzp3NsVCAb1
	 qSf8kwu3SKcfh68z1ipOYm94uq9a3oYzGs1hTPy8G7xllRgk1yGWkg+y7+iI5MAAWhQKS
	 gMCDKR89MwD9I+S8BqpUK00W1cRF6+RWrtpzRM50usVMnNxS2HUnr1D6F/jX7SQmMKz9g
	 kKQ9xrK48/ob3EEeHzcayAV8J8KFCwhtNZFrBBznhxWDT2A7CRxh1vcRjWnX55t5IEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619454;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=c63ZN7G5fgbvX2OZtoeeEKsml/+NDV0T92iIoJVAWc0=;
	b=GgKGc+jwfhF9sqABAFn2CcNdc3hmCzA7e8yuxPRz6fhDHq8LHQ2sNieBQxj8KlTeENmr
	 A858NS5t/EK8pHQ6EcPS6MfbU+2HmYCkL4HwuSqAMkaRhdiMWFSsVfG226EQaV0VOUXTK
	 ihF+5I3rs5wCJwvXQKmzTpHheqQUBUKDJ8IfZsYwXFivzEq39DDMyAuwwTh/V0ArwIhNU
	 LhCZKHvsYXku/MONahzOiSSSYH3bQ5oW8gjtxuP5kgOSKBVDAGl4GJGBuKGnSUg9sOUH0
	 URrIuJ5FlEDKYh2KBgzHIS6UuPo/J7IL4tX7bGXQknyam43CNolTwEDArXuXuvgBaoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AV42wT72;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D372F606A689
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AV42wT72
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59EBA1F000DA;
	Wed, 30 Dec 2026 08:30:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798619454;
	bh=c63ZN7G5fgbvX2OZtoeeEKsml/+NDV0T92iIoJVAWc0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AV42wT72zu0j3pex6Q/9UJ0U5msLW4C59YyMghZhqTzuZwR8BHYN6zst6fi7TWqpe
	 FmZDdc5U/7ujD6NK8SR8SQRbPlrZn47Ru8+GfIvWw9kKUYUBCuuu+v+JHRzjLFEtTr
	 6teswVGcRzKijCKmQojCE7yMrDeM/ydr5D99YRwFGeEm1sXB5VZ6j/k6PTHrpF6KwB
	 o13zilfirChDxEfuqARcMy2tEJDWGOLj+kK0L2PE/5tM8Fzdh8kL+V1nIciA3xl1T1
	 QIU4ZiOWuvMEyxfqdwYXEXfbZam+t00SYdC2LSqirJLvO8c6PEqfXnrPQSWxa4xh+m
	 mLmWtWEOaWjmA==
Message-ID: <sashiko-outbox-292488@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/12] dt-bindings: iio: gyroscope: bosch,bmg160:
 document interrupt-names
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jun Yan" <jerrysteve1101@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230082334.1664618-9-jerrysteve1101@gmail.com>
References: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
 <20261230082334.1664618-9-jerrysteve1101@gmail.com>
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
Date: Wed, 30 Dec 2026 08:30:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: iio: bosch,bmg160: interrupt-names ignores
  INT3/INT4 pins
--

commit 03008096cf98b6e3015dc97906ea64af0d206467
Author: Jun Yan <jerrysteve1101@gmail.com>

dt-bindings: iio: gyroscope: bosch,bmg160: document interrupt-names

This commit adds the interrupt-names property with values INT1 and INT2
to the Bosch BMG160 gyroscope binding and updates the interrupts
description to note the default ordering when interrupt-names is omitted.

> diff --git a/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160=
.yaml b/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml
> index e298443de9333..d044ba06f0bac 100644
> --- a/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml
> +++ b/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml
> @@ -38,7 +38,16 @@ properties:
>      description:
>        Should be configured with type IRQ_TYPE_EDGE_RISING or
>        IRQ_TYPE_EDGE_FALLING.
> -      If two interrupts are provided, expected order is INT1 and INT2.
> +      Without interrupt-names, the first interrupt is assumed to be INT1
> +      and the second (if present) INT2.
> +
> +  interrupt-names:
> +    minItems: 1
> +    maxItems: 2
> +    items:
> +      enum:
> +        - INT1
> +        - INT2

[Severity: Low]
Should interrupt-names also allow INT3 and INT4 for the multi-die parts,
or document how INT1 and INT2 map to them?

This binding also covers bosch,bmi055_gyro, bosch,bmi088_gyro, and
bosch,bmx055-gyro.  On those packages, INT1 and INT2 belong to the
accelerometer die (see bosch,bmi088.yaml under iio/accel/), while the
gyroscope die interrupt pins are named INT3 and INT4 in the datasheets.

Restricting interrupt-names to INT1 and INT2 causes dtbs_check failures
if a board DTS uses INT3 or INT4 for these parts.  Allowing INT3 and INT4
for the multi-die compatibles, or noting that INT1 and INT2 correspond to
package pins INT3 and INT4, would clarify the DT ABI.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230082334.1664=
618-1-jerrysteve1101@gmail.com?part=3D8
