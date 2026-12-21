Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797828832;
	b=bZSJ9PA4Z0G6KIwJ60o6UjG+Z86oatu1IaDJGCHVNqEXyDNJoG8I+jOll64SWRGBWEms
	 m9A5yku28OBoNz3QjsLPxdfDCYtVGqoLA0RXByCVrkt/tteJUuqFmAy8xuZvg7cZu6uv2
	 KwYdG7TBKnek2D9GMeBhjhl6ut+0fRsSnwF+N4cSvOZa25nnXOXOP8/y3JCuixDCIUOTX
	 7VN3ZxsHo3bpd82E1D1Z7o4+ukix7eAuDyiCqOY1RUqxLkjcZpZfixBgeyNwkuwigLcsZ
	 ltOBNDQogm3WLILjif/PLdWJurTP46lMnRJxT08zvtFAKFub62RvmHivOYN1ijmkWgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797828832;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=c1MfdtdKcmDr0WUYba1LSxr+L0ICi0Wigy2cHoRaoKo=;
	b=F2GXxUjxxieBDjj2iWDxwO116Zd/78DWT9GMYme47/IKOttYZq3peoPaw3JmgdmzSwzG
	 CZtCby1M6ZhhjRR+KRXGR+RScu0BLcFKW4nYziVuVco4uy6E6ENaZnMPOm5YdLswD8r5+
	 cSA7wIl+LpFx0TsQHur88zj3pTn3G0AsWjLMUPRkvmRSFCnBYIieYCSC7Sd0E0YNfvvZ+
	 7Yb0/cJyQQgoM2qWeCypXJl8A/YEECet9J1BFhKSuRFcH4AsQEN3QbafSx++ESYAdZNuN
	 hl2Rqx4zClDBKwDJFoInSdV37zhuksuoDON2VYy1LEtCy6MUAsnsMbOcBf24v0qUz0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ApUUUEF/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42909606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 04:53:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ApUUUEF/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A06DE1F000D9;
	Mon, 21 Dec 2026 04:53:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797828831;
	bh=c1MfdtdKcmDr0WUYba1LSxr+L0ICi0Wigy2cHoRaoKo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ApUUUEF/2NDGQ6fpFfXOryuJSIdhgboJ3xm5eYpJkWstCJo+inbzOpbj4rBZzlOo5
	 liDxfHsl6bTFe2+oWFvBkx6QbO1ncmcIroP3gPjT3sNhoacDaJhLOg3cVBTWSkTmNN
	 u+K77FQ/1JM3lmlu9M9YinPj3jzh5rdlPnsbxdKzddFDdtHJNinJTPLGnnqsjIsUvf
	 jVbC9yMKrnw/51rA3hyukabW2XG6af5yiiSSaSt9zXqsClQWtSLTs1nG9ZsOZGbXD2
	 KE9lqTp/xemZ7tjhbiVgeUyg6Pwm0uFcQvQFHAx8WNbXN7SWnzyOy1g5EXUerw8zxx
	 Fk7lkbS76gPtA==
Message-ID: <sashiko-outbox-280942@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/2] dt-bindings: iio: chemical: Add aosong acd10
Reply-To: sashiko-reviews@lists.linux.dev
To: "Akhilesh Patil" <akhilesh.patil@linux.dev>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <7a740caba51bce5a6015d679829b993fe5ed047c.1797825470.git.akhilesh.patil@linux.dev>
References: <cover.1797825470.git.akhilesh.patil@linux.dev>
 <7a740caba51bce5a6015d679829b993fe5ed047c.1797825470.git.akhilesh.patil@linux.dev>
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
Date: Mon, 21 Dec 2026 04:53:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] MAINTAINERS: AOSONG ACD10 entry placed out of alphabetical order
--

commit 743c4b79300cd9ac0a90b04c2669d89b593cea59
Author: Akhilesh Patil <akhilesh.patil@linux.dev>

dt-bindings: iio: chemical: Add aosong acd10

This commit adds the Device Tree binding schema for the Aosong ACD10 CO2
sensor and adds a MAINTAINERS entry for it.

> diff --git a/MAINTAINERS b/MAINTAINERS
> index 3ee846e37066d..1aa87d3b9837f 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -4087,6 +4087,11 @@ S:	Supported
>  W:	http://www.akm.com/
>  F:	drivers/iio/magnetometer/ak8974.c
> =20
> +AOSONG ACD10 CARBON DIOXIDE SENSOR DRIVER
> +M:	Akhilesh Patil <akhilesh.patil@linux.dev>
> +S:	Maintained
> +F:	Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml
> +
>  AOSONG AGS02MA TVOC SENSOR DRIVER
>  M:	Anshul Dalal <anshulusr@gmail.com>
>  L:	linux-iio@vger.kernel.org

[Severity: Low]
Should this entry be placed in alphabetical order between the AOA and APEX
entries?

It is currently inserted after the Asahi Kasei AK8974 entry alongside the
existing out-of-order Aosong entries, whereas MAINTAINERS asks for new
entries to be kept in alphabetical order (as enforced by
scripts/parse-maintainers.pl --order).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797825470.gi=
t.akhilesh.patil@linux.dev?part=3D1
