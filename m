Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744638;
	b=PUYe8MDSNVM3JJo/ehdXIWkJeBjqi5P9dziPyeRNUXM8GdWJymCtsoYAbxRLHAeb9Mgp
	 Ei0d4g0slOfyvAyqeEb7X6bzBe6M+jvnby54SLtLjQruWEwrF2Mn9Psi9pc2RutAOTuH7
	 PpOYBwCGMB36XbeV8VWuXUeMPV+fDWW9dWl5r6Rsf3tj2q1HrUfsfAYlcTyLHHNoFSuJ9
	 KoX7iEnGwHpPzbaNN/Z2CHVtmWxYsnF0YCrgpA1Vcu94SYKabonALuObsAiHFQCro6VUw
	 UNcKOr6UT++irMt8r83k3T8Qlo+mZYANpNOQNrfCOUuOggjQPs+MUI7KqghSvJd4elQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=jOrTS5nLAuWiq2uBYJJVtbQT+H0nmZEu8vrwJyPV6HE=;
	b=yEarkkADXomceV1FE6u/LlBK6IXDChWnlg7NEhzcNUbe7MPX9JLkKkCk3I3VKg4iDADR
	 ZWsc8vQuPcfPzlXudOQUjNCsApWjsB6Iv3wYwR5BT9y0t9ef/0tTz2IXMDRcBJ5FQuEH4
	 jzIm+2PXoBM/rmVpPiiXV9HMnw+L2aVqP9oq5ZR3BU6mqSepfaAmd75aY041xzi8H63Kj
	 6EZTGBWV90IAGDBWsgfTfkvhcQFsSuGCl0CBvdj/gJJ5BPOhV+68ckv3YH0lkPSeH4/6/
	 c4j1xYs0RpXp1GlEu1NS/k65DddHQzPIpfh9sqeUX3UyBbSSRNv/9PNLLk65hLP77nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nrfPJMwh;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30231606A32D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 15:43:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30231606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nrfPJMwh
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso592015f8f.2
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 07:43:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796744636; x=1797349436; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jOrTS5nLAuWiq2uBYJJVtbQT+H0nmZEu8vrwJyPV6HE=;
        b=nrfPJMwh51HSoF1kzMvFaE8HCCkToMfFuc+zV2a+NwBQXndpnOPf69C/7+C86Nx4jL
         7Yr4PSJeFQawHVKrLWFDMH9wBpRRI03+hHRbqfuOC+uufmvK7mBKKgRXadMt6GUbC/af
         q0LbD3sFwnea4XRTXkHzfnq2ko9AYzY+xxhtTpD2aC2aCbXFo/3ks3lFHPc8ql5h3wlo
         xNPEIRutsPEdklQt07dg11+OwZJpjtmRjszDdhbCKwv1B8mv1Z1f2fCEur8r0d5RKdp0
         zzrcCfKHDTctUbYVuVaO3GMd/knyu3LoBfv1d9ctASJhVQ3nxm/KvnrEdbCY8t7FG4/7
         cC2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744636; x=1797349436;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jOrTS5nLAuWiq2uBYJJVtbQT+H0nmZEu8vrwJyPV6HE=;
        b=nynCcbOKz/ICwKHZdAedOjYimMgWce3M1+G/7mcHIJcoXrtV5mYijgx7svWPAYOs/J
         AVCYaiDWAxwWDIw1Y/o6BrJmihNfSEcbD/kirZqFy9kYns1cihMpG+7rw46zLNIHGxYU
         LQ/3zR4BD63eT3qz+TZ2umfKw1ias626VET+RV/VIhF9kjNCHDkEpvHMYqHLu6N+9c6T
         SOp3PcglJuzGz5eYmx6cuTJwe9fGELuXgN+CtXS4egi91Bq3OZzY2RFhBW/mCimEOKOO
         IarupeUuf2HoqrNqrcfuN+60PVsUwgD7rXiuEQDHBZUBUOL6dowhnBVOCc8ban694tJN
         oBOw==
X-Gm-Message-State: AB4q+uF0FW87Dsu4HHkgDREpPZQPzZblwbjsIzYpFHmgKjXTUdJX6SGT
	YFBUH/J9x/TS2YuADr5+jvxySBpH48xCmWs0bit4O1CCWLp6o8f3DRPl8H3CnWwK6Ic=
X-Gm-Gg: AZFdTZeRZYd6n8EWm+ESjAAkzMKwRl7NdcdQCdLfGlOwxDJvq0ruVpsDw1UfKdKQ1EG
	ZlVc3mnnLFp5DxLEEDlVFlIltRXmaHM8PbPEJTjRB6AZdJh6/rTv7OSaT2y+mJ5zII5q+MDVxKP
	80r82CGjEIPQm1fOgSOzlcgkFLerEbpY8Ms4dBjjUFwfFnMXgB+RUPILvHTUjH3CirQg0te8e8J
	R1vDtkTb62KTlPE83PlCzJ5lAsUts0YM6f5qawQ8E6/De4xssqeFKSYe8TDzTcWzguyt+uqJZwb
	sZ2ecyfsYBJ+d6dDIKlVeU1xqmCrMMYESNItcTYeD+lkYFgSuUdWoDenO/aKOM72jpOqwnQsSZZ
	HgGxb+jnq3PB/hSGQ9UXl7KXwC7QJdZF4ZMFb+nuGn40l/Xyi3z9HlomJ+fb56soU/46u1B9mjE
	811BcCkW/AF87allI7AAho2vovmdhkjwWXDoQMQI29mwIboEjdnmgen+784brkiiYWKvtteOAn/
	vzwQUZfUuSVJjMdI+ZrwBut+0IgrTLPRBSzHh/vJrtjlIZIU1WnnOXOUX+o9ei4qUd7MJQOKvQJ
	x4l6FdPCWhTg/ZH9XVUxAZ6NhLAFcdvy7w==
X-Received: by 2002:adf:e012:0:10b0:492:7efe:3fc4 with SMTP id ffacd0b85a97d-4d1e974d949mr21732288f8f.21.1796744636521;
        Tue, 08 Dec 2026 07:43:56 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d2e8886eb1sm25690229f8f.1.2026.12.08.07.43.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:43:56 -0800 (PST)
Message-ID: <6b3a1c3ec0663092c800111d8eeb95385a70a147.camel@linaro.org>
Subject: Re: [PATCH v3 7/7] thermal/drivers/samsung: acpm-tmu: add
 .get_trend()
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Date: Tue, 08 Dec 2026 15:44:22 +0000
In-Reply-To: <sashiko-outbox-254815@kernel.org>
References: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
	 <20261207-b4-acpm-tmu-irq-storm-v3-7-cf7a288d17cb@linaro.org>
	 <sashiko-outbox-254815@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi,

The main point about omitting THERMAL_TREND_STABLE is valid: in v4
acpm_tmu_get_trend() returns THERMAL_TREND_STABLE when
sensor->temp =3D=3D trip->temperature so step_wise can hold its cooling
state at the trip temperature.

One factual note on the lock contention claim in the review:

On Mon, 2026-12-07 at 19:03 +0000, sashiko-bot@kernel.org wrote:
> With polling-delay-passive =3D <10> on the GS101 CPU zones, this drives u=
p
> to 100 OPP transitions per second per throttled cluster via
> cpufreq_set_cur_state() -> acpm_dvfs_set_rate() -> acpm_do_xfer(),
> contending on achan->tx_lock with udelay(20) polling each time.

Neither the lock scope nor the channel matches the code in
drivers/firmware/samsung/exynos-acpm.c:

1. acpm_do_xfer() holds achan->tx_lock only while enqueuing the TX
   message and ringing the doorbell; tx_lock is released before
   acpm_wait_for_message_response() calls acpm_dequeue_by_polling().
   Inside that loop, achan->rx_lock is only taken inside acpm_get_rx()
   to drain the RX ring, and released before udelay(20). Neither lock
   is held across udelay(20).

2. DVFS and TMU use separate ACPM mailbox channels, each with its own
   struct acpm_chan and mutexes: acpm_clk_gs101 uses mbox_chan_id =3D 0
   (drivers/clk/samsung/clk-acpm.c), while acpm-tmu uses
   mbox_chan_id =3D 9 (drivers/thermal/samsung/acpm-tmu.c). DVFS calls
   cannot contend with TMU IPCs on tx_lock.

3. All callers of ops->dvfs go through drivers/clk/samsung/clk-acpm.c
   (via CCF's clk_set_rate() / clk_recalc_rate()), which already
   serialise on the global clock prepare_lock mutex before reaching
   acpm_do_xfer(). That is the lock held across acpm_dvfs_set_rate()
   and its udelay(20) polling loop, not achan->tx_lock.

4. With arm64 defconfig's default CONFIG_HZ=3D250 (4 ms tick),
   polling-delay-passive =3D <10> rounds via msecs_to_jiffies(10) to 3
   jiffies (12 ms, ~83 Hz ceiling; measured 57-62 Hz under step_wise in
   the v3 debug-kernel trace because delayed work runs past the tick
   and re-arms after the update finishes), rather than 100 Hz (which
   needs CONFIG_HZ=3D1000).

Still, avoiding unnecessary OPP flips when sensor->temp equals
trip->temperature cuts those DVFS transfers (in the v3 KASAN+lockdep
trace, cpucl2 updated on 483/495 polls in 8 s dual-X1 and 3414/3417 in
60 s all-core). v4 will return THERMAL_TREND_STABLE for that case,
together with a fix ahead of it for an unsigned cur_state - 1
underflow exposed in drivers/thermal/gov_step_wise.c.

(For completeness on the other two v3 automated reviews:
- v3 5/7 <sashiko-outbox-254710@kernel.org>: all three items are
  addressed in v4 (reordered .get_trend() before fix IRQ storm with
  Cc: stable; added rollback of cached hw state on set_hysteresis() /
  set_interrupt_enable() failure; added a post-clear read_temp() check
  on unpolled zones). Minor hardware note on item 2: the RISE/FALL
  comparators are edge-triggered rather than level-triggered, so
  underflowing FALL[0] to the high clamp leaves the comparator
  mismatched and fires at most once per probe rather than causing a
  continuous storm, though rolling back is still worthwhile.
- v3 6/7 <sashiko-outbox-254757@kernel.org>: both items are addressed
  in v4 (same hw-state rollback keeps fall_low in sync with the
  hardware comparator; clear_pending_irq() and the post-clear
  read_temp() check are unified under one sensor->lock acquisition in
  acpm_tmu_handle_irq(), checking both rise_high and fall_low).)


Cheers,
Andre'
