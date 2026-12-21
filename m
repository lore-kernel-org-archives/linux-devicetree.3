Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839904;
	b=dyP9gFOghkUijYNQsbfjeOq55HZsPVTtJYVTGr8WqVz8F+a9ydIUHJWtNtw4OwLADK64
	 l2cq6S012/qPBB2uZm/UBaw6JnmHS5Fbbji/blaNkmelkvZb4n+Uo91aubyklBnYNCFjy
	 M7N3clgAnugJ/NYpXfzH3og1DJvhGar/QYTmnJBWFBs16M7UozGbzYO0FfcYOwE85kXtr
	 dGc1PTshVZbbKwBy0Ey0o14JLhRldXz/F2+sKm8z3Y9wfqGpjgN9VT6xwtS0cZ91mtN/N
	 BP8TyOXAEzrnPjziI28m2sd/2pXxBg7U6zye6d2XVslkAOqqWA4VJuLwiilsm17UHzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839904;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WHaJgU2dHHYJGYgVnVigNrq1dwucC65MWfXvcOP8mwE=;
	b=tIVvHwaXVz+43fsZ2mqlaWNd5WTZPEZ/Ts7anaWrGGo610MErXEEmkxHig6/cgu8umjX
	 r+Jf5JwLbGVL4pK7A6dlC6rjrCHqBh32+ywq64A/jYMo8JsQFOgk6rEGEGLPD+hX4szgd
	 uxER2PIjmIxNL1OY+6FyMhQdPm0EDjivMQ//nUig6r5T5KRQBfU/HYtEuePXsuouzMG+g
	 dp1a7+V3xc5j0A1wGo3runXECl7qjdUr0jbDqR/Uswee7SJqIg7/Kk6UQ6CYHqSdkVEMd
	 TvFdLlB63PkHyymnT6DQsvHoAqa4Lh5wqFU57Pw+sI6JhQLgN8YapEBCYs+oPZK2bow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BTj0l0RT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80112606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 07:58:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BTj0l0RT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8A391F000D9;
	Mon, 21 Dec 2026 07:58:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839904;
	bh=WHaJgU2dHHYJGYgVnVigNrq1dwucC65MWfXvcOP8mwE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BTj0l0RT7ECJHxmPzI5XWvIAhiUWJmcM4vdeXdLtsi+FzOYkjo9M0p8s8sETaTbz7
	 0dHYVRa+33w+vROe2U1ahkCq7yVMhuxC8kVywcwyaiKA8xYTt32hc/ursbcGEgUxkV
	 LhzRN1D1UPPXRxS8imF9idnDw1JyV85DDEEwbt6rIym1cGIi7QbRzSWXmNIG0D+/cL
	 Ukeis6z6Qx4F5giB/t/uNSPiLS6sEzerzOJiHj2zC5ytEaWg7Sxr80qOXUOIq8fknj
	 eeyjIKfA5EXh4xLamytGtEpJRd39oISd9/6/QetCzOVm5IM5f5nyBmn2wogkYC82sG
	 kYZGj8nuIpjQg==
Message-ID: <sashiko-outbox-281159@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/5] power: supply: max17042_battery: Treat a missing
 platform IRQ as no IRQ
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erik Peterson" <emcp@enser.io>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221-b4-max17042-v1-1-90ae61a26cc5@enser.io>
References: <20261221-b4-max17042-v1-0-90ae61a26cc5@enser.io>
 <20261221-b4-max17042-v1-1-90ae61a26cc5@enser.io>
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
Date: Mon, 21 Dec 2026 07:58:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] power: supply: max17042: missing Fixes trailer for platform IRQ
  bug fix
--

commit 55a0dae66f28ba853093a118eadfd1202857fe91
Author: Erik Peterson <emcp@enser.io>

> power: supply: max17042_battery: Treat a missing platform IRQ as no IRQ
>
> The platform driver serves gauges that a multi-function device registers
> as a cell, such as the MAX77705's. Such a cell may have no interrupt,
> and max17042_probe() supports that: irq 0 means "no ALRT interrupt".
> But max17042_platform_probe() uses platform_get_irq(), which logs an
> error and returns -ENXIO when there is no interrupt, and
> max17042_probe() then passes that negative number to
> devm_request_threaded_irq():
>
>   max17042 max77705-battery.0.auto: error -ENXIO: IRQ index 0 not found
>   max17042 max77705-battery.0.auto: Failed to get IRQ
>
> This happens on a Samsung Galaxy Tab S7+, whose MAX77705 gauge is
> registered by simple-mfd-i2c without an interrupt. The gauge then works
> without alerts, as it should, after two misleading errors.
>
> Use platform_get_irq_optional(). Pass a probe deferral on, and treat any
> other error as no interrupt, as the I2C probe path does for a client
> without one.
>
> The code and this changelog were prepared with the help of an AI coding
> assistant. The submitter has reviewed both and takes responsibility for
> them.
>
> Signed-off-by: Erik Peterson <emcp@enser.io>

[Severity: Low]
This fixes the unchecked platform_get_irq() call in
max17042_platform_probe().  Should this include:

  Fixes: 0cd4f1f77ad4 ("power: supply: max17042: add platform driver varian=
t")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-max1704=
2-v1-0-90ae61a26cc5@enser.io?part=3D1
