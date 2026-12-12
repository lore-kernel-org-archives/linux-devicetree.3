Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797115757;
	b=zjibn87UgxlNy79MqoJgzTntKj1Yg1XzqNVparGnkBfV3Pv/LT6QKNBUrJl+H3f+C92a
	 uI5q4qY5u3bJFWTDwSedvJzoDKKOue9Cpb6DeqAdfv2sL4N5AHy9LKIIJaHlb6nupZYvz
	 VRt8XRvEuXKXbU0s7hE8xhYATMWwY+NDzraGPK+QBW9cU6m40SvhfHGGIynzgxdmKuO56
	 buqZSDwzezfzQQ4YF25ueruFF5pm713FKVYSdqMqw8c/AW4Dft8IxKqoN/1D5LFkcA7ub
	 Pqjat6lKYD7rp8juqPW5Gbe4NyxSzYurkcydfHrUSriyBW3Os8IgdBZ+6PPMdjbdB/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797115757;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RIxftqhcU79U1A+kda6F6OMSLc9LzjpbKhFtwNOd0qM=;
	b=aeJmpOP0a4Vxo3wIZ3T6EsNdIgTL0VHdQAAnYKeVarJvEvc/xJ/q3ORwxff71yevL4MH
	 rj6omDdxyIvMgMCeVFEK5CisaXSdK3+NZZm85hq3WjiI5y2VCdUUTc3HB1SR6Q+ZC+78w
	 tv87sIEdhJLG1XyFt/O3bkeAM1Ws+1hdycdcRpoZdUt72z8N7Y31K8GHWwuI+69MBm6En
	 sbJDTVCED3wEBNy5tPnYMprl9AHf6q7O5lRQU5VodjnJXP/5UosP3x5vCYn2r4M0fpxfw
	 Jh/7sqUrUHPGaag8NStkMZiLJ/nNgQeuC5xVMMCz6UyALXWZLiLowbRZJHzaBiqL9uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AWRm90Hr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 993CF606A32F
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 22:49:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AWRm90Hr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B6A51F01568;
	Sat, 12 Dec 2026 22:49:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797115757;
	bh=RIxftqhcU79U1A+kda6F6OMSLc9LzjpbKhFtwNOd0qM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AWRm90HrND3fmWcFtYh4KkJhLnqxX4b7SPtg2IgZy1m4U2mxI9RIeo1iqgRtdJvMI
	 C5/Qp6wCOsdH6yLGM2pKAHYUm+aXMOvKzG+LPPD/BUURuvgyRGe36UU5/SZa6M9LTI
	 DLtpP9ir9hAqyymsj1sTE9Phh+2Jo0rloidLnUwXIiiaOcdO8CRxXLbmwKSEIooKte
	 CJOIZ7BjGQyo28X6U2BmE9t49uE9LJUwrsaHVAgMiWdp4xHLjkB4CQh9lz3/JVgQHV
	 0jtf0YDHgj0dU4I9Sqqh6TRpbNRot6eiN0mwhTtuwJxkBrz5hjZSlIZeH8tA/tOF6U
	 AP8AOJbPJ3OYg==
Message-ID: <sashiko-outbox-266104@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v18 11/13] dpll: sit9531x: add support to
 adjust output phase
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ali Rouhi" <arouhi@sitime.com>
Cc: =?utf-8?b?ZGV2aWNldHJlZUB2Z2VyLmtlcm5lbC5vcmc=?= <devicetree@vger.kernel.org>, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211224841.8862-12-arouhi@sitime.com>
References: <20261211224841.8862-1-arouhi@sitime.com>
 <20261211224841.8862-12-arouhi@sitime.com>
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
Date: Sat, 12 Dec 2026 22:49:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dpll: sit9531x: unguarded retry loops repeat failing prg/flush
  retries
--

commit 18e8f2c1e36a97b2aa450b88538b0e00958347c5
Author: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>

dpll: sit9531x: add support to adjust output phase

This commit adds output phase adjustment support to the sit9531x DPLL
driver, including delay register encoding and readback, divider phase
flushing, and poll/removal retries for pending delays and flushes.

> diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c
> index d0654c1fbf605..01038088487cc 100644
> --- a/drivers/dpll/sit9531x/core.c
> +++ b/drivers/dpll/sit9531x/core.c

[ ... ]

> @@ -2946,12 +3646,21 @@ sit9531x_dev_chan_states_update(struct sit9531x_d=
ev *sitdev)
>  	} else if (sitdev->outsys_key_pending) {
>  		sit9531x_outsys_debug_close(sitdev);
>  	}
> +	sit9531x_phase_flush_undo_retry(sitdev);
> +	for (i =3D 0; i < sitdev->info->num_outputs; i++)
> +		sit9531x_retime_retry(sitdev, i);
>
>  	sit9531x_input_off_retry(sitdev);
>  	for (i =3D 0; i < SIT9531X_NUM_PLLS; i++) {
>  		sit9531x_table_back_retry(sitdev, i);
>  		sit9531x_ho_release_retry(sitdev, i);
>  		sit9531x_debug_back_retry(sitdev, i);
> +		/*
> +		 * A flush pulse sent into open loops may be lost when they
> +		 * re-lock; a bank update after it changes the dividers again.
> +		 */
> +		if (!sitdev->loops_open && !sitdev->bank_pending)
> +			sit9531x_flush_retry(sitdev, i);
>  		rc =3D sit9531x_chan_state_fetch(sitdev, i);
>  		if (rc) {
>  			sitdev->chan[i].stale =3D true;

[Severity: Low]
Can these retry loops repeatedly re-run failing sit9531x_prg_retry() and
sit9531x_phase_flush_undo_retry() calls while holding sitdev->multiop_lock?

In sit9531x_dev_chan_states_update(), sit9531x_retime_retry() runs for every
output even if sit9531x_prg_retry() just failed and left loops_open or
bank_pending set.  Because pending retimes also set phase_stale,
sit9531x_output_phase_adjust_set() skips its unchanged fast path and
re-enters sit9531x_prg_retry() -> sit9531x_prg_relock(), hitting its
unconditional msleep(100) for each pending output on a flaky bus where reads
succeed while programming writes fail.

Similarly, sit9531x_flush_retry() checks loops_open and bank_pending but not
flush_ctrl_pending or flush_arm_pending.  When
sit9531x_phase_flush_undo_retry() fails, each PLL with flush_pending enters
sit9531x_output_phase_flush() and immediately repeats the failing undo and
its usleep_range() retry loops up to four more times per poll.

Holding sitdev->multiop_lock across these amplified retries stalls
sit9531x_irq_thread_fn() and concurrent DPLL netlink callbacks holding
dpll_lock.  sit9531x_dev_stop() has the same unguarded loops after
sit9531x_prg_retry() and its removal warnings.

Guarding sit9531x_retime_retry() on !sitdev->loops_open &&
!sitdev->bank_pending and sit9531x_flush_retry() on
!sitdev->flush_ctrl_pending && !sitdev->flush_arm_pending would avoid these
redundant retries.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211224841.8862=
-1-arouhi@sitime.com?part=3D11
