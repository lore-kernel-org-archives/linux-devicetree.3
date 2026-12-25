Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798192225;
	b=tTzAlpiG6LU12O3gCldap0tJUiiFJi6H4e+PtFlKD+CpPIYjRKdzBnkl3+W9QGewVdqS
	 DMPg/022DfoYEOzG3IpT/gPAV1U4NcaGMyn2rtFviiKJst92FhuhbJZpL1JB3bOr0LY6W
	 cRDh68MEoHsVP7B3Tjiw8ZmPBNKHpz079uue6E3p7A76n0iKXQW8jEYOikePoSEtbPbLX
	 w7mejhkT4RRQ34LfmEWgI9pepZvfnbbEN+BmcZ7bCtdsUO3RGYd4VQC+nl/V3/Z8JLcn3
	 3rcKbLW++BKIGxzp0rH0qETTuFyCLMHqpXhSuW+Bgh52T8HTpbEsU7Gakx4UF7vou6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192225;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lFibTZpnA9Ayyg6FJ6ahkdlf6tImHFrJlRQFRqbLb/0=;
	b=FnEttNPc5UOhpvyg18BbbuJ0Mae4k5XNuh6PqP6CIOYTozvNi/guhZtF2LohxRY+tvMf
	 fzveONJPYwTZKyZV5/ryt/70Bxer0H+AyldCzATPLqVNvklx5INdG/4fzgeqBKPkSZlve
	 Z3lA3E90bS0+M+u/ZMCVBMgjVzz79r0+bQqZi4gfbbPNCovwnYivqdRYKJQFGsZn+SK4j
	 UIYCfNNKRywsZpZ15TVmsWsnZn+psPS6+x9bDL5d5rOuMef5OIN0K3X/6cj4w/r+0wBUL
	 LsiTeB3MzR0yedFTduSQ9PUH6EZeLC5Gmhp7ixTm7/6oB1obdQ8OlsHtr++OiGHwBgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PihdhNRy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC577606A33C
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 09:50:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PihdhNRy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9058A1F000D9;
	Fri, 25 Dec 2026 09:50:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798192224;
	bh=lFibTZpnA9Ayyg6FJ6ahkdlf6tImHFrJlRQFRqbLb/0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PihdhNRyOY4C+0LS/t0hzW5/NSaqHi0tBmrd3JrnS3SqSjXjaTWdFnAd9q01bnnla
	 c3uUx2kAbmir6Bhwfs60pmStEb65NdNpg8mBu6fWO3ZGXJwZnWLE6gnZm7LndMniBW
	 v5xrZnU4gC4yqXSIX5s2K3IMyiFCjao2jzs6K19mpMbLW0Cr6GkeGNDzfdayJcfM2o
	 1wfrMWKQep6IvYrf3EBx0qrj1aJdwHCg3+0UJLXkPYoDF7VjZlZIltFeRhRDWn2Vmf
	 XoZk9pTqCGLomo/PRXfIEJc22FOnO/ZBIFUDb8+8kugC8eeDrzajTRUTdlm7pHrrYg
	 dUAPLPEY/iYGQ==
Message-ID: <sashiko-outbox-288133@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 2/2] clocksource/drivers/dw_apb_timer_of: Use reset
 array API for all resets
Reply-To: sashiko-reviews@lists.linux.dev
To: dongxuyang@eswincomputing.com, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225093855.229-1-dongxuyang@eswincomputing.com>
References: <20261225093808.192-1-dongxuyang@eswincomputing.com>
 <20261225093855.229-1-dongxuyang@eswincomputing.com>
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
Date: Fri, 25 Dec 2026 09:50:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] clocksource: exclusive reset array breaks shared presetn in
  dw_apb_timer_of
- [Medium] clocksource: ignored reset get and assert/deassert errors in
  dw_apb_timer_of
--

commit 00a7b4d9b15a5876c8f918687e3f6363f43305ea
Author: Xuyang Dong <dongxuyang@eswincomputing.com>

clocksource/drivers/dw_apb_timer_of: Use reset array API for all resets

This commit replaces of_reset_control_get() with
of_reset_control_array_get_optional_exclusive() in
timer_get_base_and_rate() so all reset lines listed in the device tree
are asserted and deasserted during initialization.

> diff --git a/drivers/clocksource/dw_apb_timer_of.c b/drivers/clocksource/=
dw_apb_timer_of.c
> index 3245eb0c602d2..3788b46e49ed3 100644
> --- a/drivers/clocksource/dw_apb_timer_of.c
> +++ b/drivers/clocksource/dw_apb_timer_of.c
> @@ -29,9 +29,14 @@ static int __init timer_get_base_and_rate(struct devic=
e_node *np,
> =20
>  	/*
>  	 * Reset the timer if the reset control is available, wiping
> -	 * out the state the firmware may have left it
> +	 * out the state the firmware may have left it.
> +	 * Use the array variant to fetch and trigger all reset lines
> +	 * (e.g., timer and APB interface resets) together, without
> +	 * ordering requirements.
> +	 * The exclusive references are intentionally held to keep the
> +	 * resets deasserted while the timer is running.
>  	 */
> -	rstc =3D of_reset_control_get(np, NULL);
> +	rstc =3D of_reset_control_array_get_optional_exclusive(np);
>  	if (!IS_ERR(rstc)) {
>  		reset_control_assert(rstc);
>  		reset_control_deassert(rstc);

[Severity: High]
Can requesting the whole reset array exclusively break multi-channel
timers that share the APB presetn reset?

In DW_apb_timers blocks (such as EIC7700, where
EIC7700_RESET_TIMER0_0..7 share EIC7700_RESET_TIMER0_N), each channel
has its own index-0 timer_N_resetn while sharing the index-1 presetn
line.

When dw_apb_timer_init() initializes the second timer node, the first
node still holds presetn exclusively.  fwnode_reset_control_array_get()
then hits WARN_ON(!rstc->shared || !shared) in
__reset_control_get_internal() and returns -EBUSY.

On that failure, fwnode_reset_control_array_get() also releases the
index-0 reset.  Because timer_get_base_and_rate() ignores the error,
the second channel never deasserts its own timer_1_resetn, leaving
the clocksource and sched_clock timer in reset if firmware left it so.

Switching the array to shared alone would still hit
WARN_ON(atomic_read(&rstc->deassert_count) =3D=3D 0) in
reset_control_assert(), so the shared presetn line needs to be handled
as a shared deassert separately from the per-channel reset.

[Severity: Medium]
Should timer_get_base_and_rate() handle IS_ERR(rstc) and the return
values of reset_control_assert() and reset_control_deassert() instead
of silently continuing?

With of_reset_control_array_get_optional_exclusive(), a missing resets
property returns NULL, so any IS_ERR(rstc) is a real failure such as
-EPROBE_DEFER.  Platform-driver reset controllers like
eic7700_reset_driver probe after timer_probe(), so resets are skipped.

Likewise, if reset_control_array_deassert() fails on a later line in
the array, it rolls back by re-asserting the earlier lines before
returning the error.  Ignoring that return value lets add_clockevent()
and add_clocksource() access MMIO registers while the timer is in reset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225093808.192-=
1-dongxuyang@eswincomputing.com?part=3D2
