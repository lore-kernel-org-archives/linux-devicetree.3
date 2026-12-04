Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796423981;
	b=h0nmb7nuA6/MHDMyOdWhnaQwOP7BRz+Xj7kuEre0H6IXe5nBbI4VZj2JuPfwgHfOpTi6
	 I3UVTjdw1+XNOVMqSeCAK1gIPrqcyYRxGZxHck7MvIAPGoYbjgGvh0l6SytGVmpcH2pTB
	 Z7LZUMmsFzGCixmvJ1DsI8rwQTnzF8uxIGpxbDEbl0hJvlv2rAqYOn2b2csw4DIFq07dJ
	 uOHN8VcVvEnlwAnZrGFO8fwjQrauVXwQKzgYZFzoIRHoObFYkmciVJMvEkEvy8sN/zycu
	 /eq2a198QfwzwTvyoZG+2EYbuxukfpOswryw6ZY8M1Gu8epLoSPtdl+35bMAimJ9ITw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423981;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=he6oc0YTQRR0Y5eQ09Cvyg7eZ6k8ZmtmoZZnyHj25vg=;
	b=qVB4/ZObd3bmNeG/Z4lYfEcoDO8h386xeCKsV31Occ91UD9ZutRw+WOoJB1i9bhcT9Kq
	 wYoLueXdD0YRtG0TCl+r/uGzl5nCdHaQejejdwTBYQ13X/CmtNnSsfwmzg2s4tG4kobwj
	 oUR5tPiYb8pGwl15UJTiqqKd2mudFrUkfhYKyTWMpWZi5ue3Js793E791RW+aTtc8a4eo
	 cCzjjk0NfUKfspolB0dBfIYBpSXHQ+hqwAtUTikM9qS6PXpNzHsMalCnUFdj/mmMSV/xr
	 jebJQcSm3Bw69AwXUkpAYIdpFWJGgPB46FEJLKf7bhb7497WyfSsYoaJ4tt0gePxtPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WlET9jJs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C0D8606A322
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 22:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WlET9jJs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF23A1F00936;
	Fri,  4 Dec 2026 22:39:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796423980;
	bh=he6oc0YTQRR0Y5eQ09Cvyg7eZ6k8ZmtmoZZnyHj25vg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WlET9jJsBlbsWnIZfjbffKOjPOPB+v2pnJUyX7i1gfYxSVUqjC4gzV7xJpEzV5+cd
	 lnIMcM8ur2xNH659+H1ovARt5yydXU79rPapMJMdzf3fcMZMXXeb6EtNxU/rzS6bc6
	 NaHIM2bHvGcOAFtn/1uMdjn49ONmEprMQnG9o3Bbwqw2GeGPmc5gpaHDXum3HWJuPt
	 eP4Et/UsUa2zjALpZwx9RNUXLvrqZHfwO2QolsxAQ6SiMHS668blAQzLy0qeolAPt1
	 4UFrnu3NGLx6zD7KLtML4Ygg06KrCH2tg1bqjjFX3N0PUAzq4K4Y4hAalVWLomE50X
	 gh8Gfzq3vK1AA==
Message-ID: <sashiko-outbox-250767@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND v12 3/5] clocksource/timer-econet-en751221:
 Disable IRQ until cevt registered
Reply-To: sashiko-reviews@lists.linux.dev
To: "Caleb James DeLisle" <cjd@cjdns.fr>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204222334.1085123-4-cjd@cjdns.fr>
References: <20261204222334.1085123-1-cjd@cjdns.fr>
 <20261204222334.1085123-4-cjd@cjdns.fr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 22:39:40 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] clocksource: timer-econet-en751221 missing Fixes trailer for
  3b4c33ac87d0
- [Low] clocksource: commit message falsely claims clockevents
  registration can fail
--

commit 02da027d26bfed25bd73cf8ce9f2c3bb51c4ecd4
Author: Caleb James DeLisle <cjd@cjdns.fr>

> clocksource/timer-econet-en751221: Disable IRQ until cevt registered
>
> Eliminate a race condition where cevt_interrupt may trigger before
> clockevents_config_and_register has been called, and dev->event_handler
> is at that point NULL. Additionally, NULL check dev->event_handler in
> interrupt callback just in case clockevents_config_and_register failed.

[Severity: Low]
Is this explanation for the NULL check accurate?
clockevents_config_and_register() returns void and cannot fail.
dev->event_handler can remain NULL if a higher-rated clockevent device
is already active on the CPU and this device stays detached.

> Signed-off-by: Caleb James DeLisle <cjd@cjdns.fr>

[Severity: Low]
This fixes a bug introduced when the driver was added.  Should this
include:

  Fixes: 3b4c33ac87d0 ("clocksource/drivers: Add EcoNet Timer HPT driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204222334.1085=
123-1-cjd@cjdns.fr?part=3D3
