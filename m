Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245737;
	b=VBbhik2xSuLUEtiR8Ho6DX6EL+RdB/ItajQXyB0tIdemkZc0qilyILkvqbyygLLs3sn0
	 2WwQMWTABiWb3mi6DVyN5gxHvSfEySbqxgSw9uSsxQ9nOw025EYMxReiFOGXXuu8t+qyS
	 m4k7bdWB12u6Heiv1mW/ft6LKFhGhfJuhBa8qQVN5iH5vbuE5yZ8tf6E/2/wlWUv3e0pb
	 xcR+JNNWWlxzPRg0EEoZJ6zzUnrqFK4ngmu7d9UnI9aK83+kHrNpi/1B5c94I7Bg25RB3
	 lJztBqmj3bWNN/f3ciDti4y0yZvDIZvib0B9CQNuaguwiN2CzrDoRHwAVyOpkK574hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245737;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5RVbK7nxpYk5PGC3j9E/bz54ka/PBMzhOr3y82BEh1U=;
	b=ofcWQvF6dsEWtyYjf780+OFDTpg40jhLIz9HqDcE0rwD0PiXURPMs18rFgoucXS/b7Mg
	 aHGFj/OcaljtRGy7uSDdF1fDKq8LUeia5sJguE2+e0CWt1N3onaky6HzKwAifzo8sdjpc
	 DrFDHZziCgP55ogvVAsFxuFN4d3ds0AE7q8XTqc4+/x6Hip5Q8hdY7sd2QhWuotnARv/L
	 GsyqtDdz7a/2QqoCMRXbammWrgNJxwB0kqnJQrQV7sT6rok2QxQAq0KMss9H7PRRgrnZW
	 Aqy68kco5LSZrr4lsUZ2r+r1atX7252DRonvMNa93YRRFxIUFcSEfjkQmqChlUt2ZIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ImC72V7R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2890A606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:55:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ImC72V7R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8F901F00936;
	Mon, 14 Dec 2026 10:55:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797245736;
	bh=5RVbK7nxpYk5PGC3j9E/bz54ka/PBMzhOr3y82BEh1U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ImC72V7Rci4j1pzmdjYVY6KseofY9ITQADU28ShXw+x1HSzBiG4MHANBBKHaAwOA/
	 0TgQDTLaX1xvdLSCgPsCUKzz0hS0YWEEwi8wTM4jN/Eh29z5nMbaijJDzqAwJWYpQd
	 TwM/s/61k1NfCx9mz2Az1LXd9nBjVaRMb8CE7bmrohFbynZEtjg+oXpvicF31dRj20
	 Mhtmpg/pJS7Lz5KyIzTI77pGJTryuTbvFyzUjzsAoSyTe+YGmYDKUSpNN2WusIovqj
	 ex0K3pLeaVxa62O1Mk2tk+/Ffev8GJqdwVReKPOp7fBkRxTx3KG7QN5YjykETD4upn
	 TfTwFeUPavr8g==
Message-ID: <sashiko-outbox-268347@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v25 1/8] coresight: core: refactor ctcu_get_active_port
 and make it generic
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jie Gan" <jie.gan@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-enable-byte-cntr-for-ctcu-v25-1-3b2a3b132149@oss.qualcomm.com>
References: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
 <20261214-enable-byte-cntr-for-ctcu-v25-1-3b2a3b132149@oss.qualcomm.com>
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
Date: Mon, 14 Dec 2026 10:55:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] coresight: commit message omits NULL-deref and bounds-check bug
  fixes
--

commit 62d1169fd2c5205b631ac33ead4e4085237278ad
Author: Jie Gan <jie.gan@oss.qualcomm.com>

> coresight: core: refactor ctcu_get_active_port and make it generic
>
> Remove ctcu_get_active_port from CTCU module and add it to the core
> framework.
>
> The port number is crucial for the CTCU device to identify which ETR
> it serves. With the port number we can correctly get required parameters
> of the CTCU device in TMC module.
>
> Reviewed-by: Mike Leach <mike.leach@arm.com>
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>

[Severity: Low]
Should the commit message mention the two bug fixes bundled with this
refactor, or should they be split into a separate fix commit?

coresight_get_in_port() adds a NULL check on pdata->in_conns[i] before
dereferencing src_dev, avoiding a NULL pointer dereference when
coresight_remove_conns() leaves sparse entries.

ctcu_set_etr_traceid() also adds a port_num >=3D ETR_MAX_NUM check before
__ctcu_set_etr_traceid(), preventing out-of-bounds indexing into
drvdata->atid_offset[] and drvdata->traceid_refcnt[].

Describing these changes or splitting them out with:

  Fixes: f78d206f3d73 ("Coresight: Add Coresight TMC Control Unit driver")

would keep them visible to reviewers and stable backport selection.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-enable-byt=
e-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com?part=3D1
