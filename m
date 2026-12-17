Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535765;
	b=Kaw/vPLjXoAjWPZ/qpowDah0o5+YzWG+tYdf6mpGt5KPXpFDqWxFh+xmLpqLdbmaZ2QX
	 1InEyIcZYXKfY6DDubDG+edayNj7H91SMih87mIn4J1D3zCXSDzAt2UfFzuMe1VnzqKNi
	 wgK8E87SBShvLo+ylvsUifmz3fkV9SG77SbBhMx5I4/Y8d0DSoceJuOJaA0vyhbqcNT2s
	 RQPxP0mfpHtUhzZAQr6FoMnKEID6nSEA7IHs+j2TfPtgu3Zy4UUC9/DVXL1H7ZlMvHk7M
	 RE8yzL9vJJMuwiVhvnQnNFn5bOU/hRLHUDiBDUSCnvM2PamoaXN0fB8+9nIKLzSYPTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535765;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zkJeRKjWJxzwTddFuFUnFN/BYh5mKxFp/QFMVPq1mQU=;
	b=mEyTqrstgjMDkNPaEdf9GI6iw58fU9jGKbP1auWzJiA2ev5JYpZZ+af1bRv+CKOpdd5N
	 ZAiDNSgivsEW6zuDskMRVKPZiq7DX61bgrPRYIOETsLg+f4mMD+FgA7VPpfKELiHWP411
	 ggxMSvUDoK9m+0g0qcrV8QOGZtCpEq8TFmFViaj0sotQW2IjH82nfSf4RfhTIuT8AWAPE
	 iKjfgrksWYA1A0yciZYJ33TKZcjrdmL86TCrn/hyaXFQ8wDhrK6OMuSfi/a5yJLsPDklU
	 jw3m99orbVBaOsb+a2S4dwpaOT2nV4tFt79TQu7laTHYczkop1NhHp5QgFjEwpq6sYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kw5+AWaW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D2AD606A6B7
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:29:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kw5+AWaW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E5631F000E4;
	Thu, 17 Dec 2026 19:29:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797535764;
	bh=zkJeRKjWJxzwTddFuFUnFN/BYh5mKxFp/QFMVPq1mQU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Kw5+AWaWGtku5yTA8fg17XJyQO2be3bNcBv9Bd8QHEID1sumrWLYQCLG3dPeEVhWA
	 cYfFdBK48EWZwsIAaCmWbqtyJZUYLGGo6SDTPRiG0GKTKNarAIZuf+Pj6K6Ea8cKDw
	 0ffXiJeG0btY5Fw07VcszfWk5H1z9sI9DyMGwDl6vdqBp8S2fTklAWtS07sXjYOqSl
	 6up2VhqgH4Papvjy6uRaJUkyFEBzIjd7JZ7TaFNfntBJe0sSoRHB6yH34ARBZcHRg8
	 BZTcs3LiR5QiKL6U6pIHE7WOw/bBX+Fuft0wqjd4pS56hAVi3jWZ7BuNiFKSXnBB3e
	 nuOrOkL6LMODQ==
Message-ID: <sashiko-outbox-276053@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 17/36] media: qcom: av1e: Track the firmware fence
 completion
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dipayaan Roy" <dipayaan.roy@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261217184700.2460913-18-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
 <20261217184700.2460913-18-dipayaan.roy@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 19:29:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] media: qcom: av1e: missing ordering and TOCTOU race in
  av1e_core_init()
--

commit 22cca995989682468d2f2bd66c6ec424fdb6759f
Author: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>

media: qcom: av1e: Track the firmware fence completion

This commit adds a sync buffer after the SFR in the HFI allocation, adds
start and close fence packet builders, and updates the IRQ thread to wake
fence_wq when a fence completes.

> diff --git a/drivers/media/platform/qcom/av1e/av1e_core.c b/drivers/media=
/platform/qcom/av1e/av1e_core.c
> index 7cb181c5ca4f3..c26244a71e113 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_core.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_core.c
> @@ -176,6 +176,10 @@ int av1e_core_init(struct av1e_core *core)
> =20
>  	core->hwl_state =3D AV1E_HWL_STATE_UNINIT;
>  	core->irq_events =3D 0;
> +	/* The sync buffer is zeroed by av1e_hfi_queues_init(), fences restart =
*/
> +	core->last_fence_id =3D 0;
> +	WRITE_ONCE(core->completed_fence_id, 0);
> +	core->curr_sync_id =3D 0;
> =20
>  	ret =3D av1e_core_hwl_start(core, fw);
>  	if (ret)

[Severity: Medium]
Can the lockless fast path in av1e_core_init() expose stale or zeroed
core->caps to a concurrent av1e_open() on arm64?

av1e_core_init() returns early when READ_ONCE(core->state) =3D=3D AV1E_CORE=
_INIT,
and publishes core->state =3D AV1E_CORE_INIT with a plain store.  Without
smp_store_release() and smp_load_acquire(), a concurrent first open can pass
the fast path before the writes to core->caps are visible:

CPU0                              CPU1
av1e_open()
  av1e_core_init()
    av1e_core_hwl_start()
      core->caps =3D ...
    core->state =3D AV1E_CORE_INIT
                                  av1e_open()
                                    av1e_core_init()
                                      READ_ONCE(core->state) =3D=3D INIT
                                    av1e_dim_limits()
                                      reads core->caps  <-- stale/zero

av1e_open() then initializes the instance with stale or zeroed codec limits,
and the plain stores to core->state in av1e_core_init() and
av1e_core_deinit() also data-race with READ_ONCE(core->state).

In addition, v4l2_open() drops videodev_lock before calling av1e_open(), so
an in-flight open can hit the fast path while av1e_core_deinit() has set
core->removed and is tearing down the hardware before clearing core->state,
bypassing the core->removed check.

Later in the series, commit "media: qcom: av1e: Recover from firmware
exceptions" converts the plain core->state stores to WRITE_ONCE()/cmpxchg(),
but still lacks release/acquire ordering and keeps the core->removed race
window.

Dropping the lockless fast path in favor of core->lock (or pairing
smp_store_release()/smp_load_acquire() on core->state with proper removal
serialization) would close both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217184700.2460=
913-1-dipayaan.roy@oss.qualcomm.com?part=3D17
