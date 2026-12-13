Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797162830;
	b=R8zgB1SRHQW1j50Vb6Q20LOkoT/QN7RfGvhFAurRGr0SoJcfmx+SQ3KS4EOFk3LoOoy4
	 rTR6LX9I6fA8A7avnxXKTMdnleiefvXVc7OrJVPFvoctvEkxWYDfKROt5/iJhS295BTVC
	 hzsVWLTwj3EbDWF5LnUhDTQDwLZBvFieQRLOO6wmmIQR+y3CUXpF2Vdva38fZGfGIOe0R
	 Wpkdqihe51UK+dkZ83CK1P+BX/JJo2PPqBg3/FRKur5EF5XxTs0fyGjtSLHKCg1entIkF
	 h9vORby3Hd5C5BZBipCAD+4cCsBy+qky0x6jSK+SCE3R9WzxKgJ5fFz+5j/Pn2I763w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797162830;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bp/kIas8ta+1TYMfZOidwhQt05j8A2jlPTHQ8r4Od7I=;
	b=ajxEtMax5cmkvnfxMBqbjbicqJklOFLSKD37uMabP/sYxyLF4agJlxjgaXzVlvFuvgzQ
	 5ZY756j31WbKbxx9XLSX09OTLnOW50hudMPcJPLnpvJiHFfNhGKDBW53odgOsLuabb0Ke
	 0lT+QJ5avqc2r0Qm34/eK8POxdulHlAGHCMMHIzRUkoetAbbmPxWgvJvvumsPaeScmkvX
	 Y8m8Mw0thbKHjwNnPqz+Ro4Wub5c0YyQ+Shsmu1VzzlWbeycCB3owaBYM85ax3dAsPmg8
	 VZbnjyae6PkdzJgfKs+C2Q39tIdGHbVtXkB48JC2iUN0tl3leb2+dCzleBuTuvDnvLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LiYpT76E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3428606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:53:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LiYpT76E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8ED8E1F00936;
	Sun, 13 Dec 2026 11:53:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797162829;
	bh=bp/kIas8ta+1TYMfZOidwhQt05j8A2jlPTHQ8r4Od7I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LiYpT76EjEmBBm3cbdjgp7IZxyNk/dWkfswWI/Jfl2PiGEwiPM5coRKkWGHJ/cWBW
	 g70V3zFPUPjJOGVkrpqmX8aL0OBS5GaDPjIOAApf617W3QEIXufXijZClVTKVYxERg
	 +eIWPe9CK4bkhfYmlI70zjeARySurg8hK2ApZXIWkIL/waRTk9SVadAnyQBBGK0LFd
	 yLHmIUGvO4QHN2BRdjMCHIBaMm054aUPyj1G07zj7vcaUUeF6YNweHT8DumIR//DSF
	 cWuMneEj3FvoFglepYkKm/Cow04hB9f8I6DDyuK6se6GW3BGW5kWsqcZ2L5caj1E89
	 xPlyrQXEKGXiA==
Message-ID: <sashiko-outbox-266747@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 19/25] wifi: brcmax: add RX calibrations and noise
 measurement
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213113411.2139181-20-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
 <20261213113411.2139181-20-wafgo01@gmail.com>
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
Date: Sun, 13 Dec 2026 11:53:49 +0000

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [Medium] brcmax: brcmax_c2c_dac() leaks ACPHY_AFE_OVR and skips TX2RX
  on RFSeq error
- [Medium] brcmax: read_poll_timeout_atomic() busy-waits up to 200-400
  ms under mutex
- [Medium] brcmax: brcmax_dcc_dcoe() clears 5 GHz RADIO_TIA_DC2 bit on
  2.4 GHz slice
- [Medium] wifi: brcmax: BRCMAX_NOISE_UNSET sentinel collides with valid
  noise readings
- [Medium] wifi: brcmax: reinit_completion() races with
  brcmax_noise_irq() after timeout
- [Medium] wifi: brcmax: brcmax_noise_sample() holds bx->lock up to 1s
  stalling DTIM work
- [Low] brcmax: brcmax_dccal() ignores brcmax_rx_part() errors before
  PHY pulses
- [Low] brcmax: brcmax_dcoe_done() compares ACPHY_DCOE_ST(c, 2) without
  0xf mask
- [Low] wifi: brcmax: 32-bit overflow in est[c].ii + est[c].qq in
  brcmax_rx_iq_est()
- [Low] wifi: brcmax: unlocked bx->intmask read in brcmax_noise_sample()
- [Low] wifi: brcmax: s64 overflow in sa * sa before bounds check in
  brcmax_iq_coeffs()
- [Low] wifi: brcmax: unbounded firmware-sized kcalloc() in
  brcmax_rxiqcal()
- [Low] wifi: brcmax: brcmax_noise_one() overwrites D11_MACCOMMAND
  instead of RMW OR
--

commit 0d8cfbc9ad00b3adc3621e5f5a21684f32d237a4
Author: Wadim Mueller <wafgo01@gmail.com>

wifi: brcmax: add RX calibrations and noise measurement

This commit adds AC PHY RX calibrations (AFE, DC offset, core-to-core sync,
and RX IQ) along with ucode background noise and PHY RSSI measurement.

> diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/cal.c b/drive=
rs/net/wireless/broadcom/brcm80211/brcmax/cal.c
> new file mode 100644
> index 0000000000000..f3360bc374972
> --- /dev/null
> +++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/cal.c

[ ... ]

> +int brcmax_rfseq(struct brcmax *bx, enum brcmax_rfseq cmd)
> +{
> +	u16 mode, stall, ctl, v;
> +	int ret;
> +
> +	lockdep_assert_held(&bx->lock);
> +	if (cmd >=3D ARRAY_SIZE(brcmax_rfseq_cmd))
> +		return -EINVAL;
> +
> +	mode =3D brcmax_phy_read(bx, ACPHY_RFSEQ_MODE);
> +	stall =3D brcmax_phy_read(bx, ACPHY_STALL_CTL);
> +	ctl =3D brcmax_r16(bx, D11_PHY_CTL);
> +
> +	brcmax_w16(bx, D11_PHY_CTL, PHY_CTL_CLK_EN | PHY_CTL_FORCE_CLK);
> +	brcmax_phy_mod(bx, ACPHY_STALL_CTL, ACPHY_STALL_DIS | BIT(0),
> +		       ACPHY_STALL_DIS | BIT(0));
> +	udelay(1);
> +	brcmax_phy_mod(bx, ACPHY_RFSEQ_MODE, RFSEQ_MODE_OVR, RFSEQ_MODE_OVR);
> +	brcmax_phy_mod(bx, ACPHY_RFSEQ_TRIG, brcmax_rfseq_cmd[cmd].trig,
> +		       brcmax_rfseq_cmd[cmd].trig);
> +	ret =3D read_poll_timeout_atomic(brcmax_phy_read, v,
> +				       !(v & brcmax_rfseq_cmd[cmd].done), 10,
> +				       10 * BRCMAX_RFSEQ_TRIES, false, bx,
> +				       ACPHY_RFSEQ_STATUS);

[Severity: Medium]
Should this use read_poll_timeout() instead of read_poll_timeout_atomic()?

brcmax_rfseq() runs with the sleepable mutex bx->lock held, and its callers
already sleep with fsleep() and usleep_range().  Using
read_poll_timeout_atomic() busy-waits with udelay(10) for over 200 ms on a
timeout, and brcmax_afecal() runs a second brcmax_rfseq() immediately after
a failed RX2TX, stalling the CPU for over 400 ms and starving NAPI and other
work on non-preemptible kernels.

The same applies to read_poll_timeout_atomic() in brcmax_tx_tone() and
brcmax_tone_wait_idle() in iqcal.c (up to 3 ms chained on timeout), which
also run under bx->lock.  Switching these to read_poll_timeout() with
sleep_before_op =3D false preserves the zero-sleep fast path.

[ ... ]

> +static bool brcmax_idacc_done(struct brcmax *bx, unsigned int c)
> +{
> +	return brcmax_phy_read(bx, ACPHY_IDACC_ST0(c)) =3D=3D 0xffff &&
> +	       (brcmax_phy_read(bx, ACPHY_IDACC_ST1(c)) & 0xff) =3D=3D 0xff;
> +}
> +
> +static bool brcmax_dcoe_done(struct brcmax *bx, unsigned int c)
> +{
> +	return brcmax_phy_read(bx, ACPHY_DCOE_ST(c, 0)) =3D=3D 0xffff &&
> +	       brcmax_phy_read(bx, ACPHY_DCOE_ST(c, 1)) =3D=3D 0xffff &&
> +	       brcmax_phy_read(bx, ACPHY_DCOE_ST(c, 2)) =3D=3D 0xf;
> +}

[Severity: Low]
Should ACPHY_DCOE_ST(c, 2) be masked with 0xf before comparing, like
ACPHY_IDACC_ST1(c) in brcmax_idacc_done() directly above?  If any upper bits
[15:4] read non-zero, DCOE calibration would exhaust all retries, clear
DCC_MISC_IDACC_OK, and return -ETIMEDOUT.

[ ... ]

> +static int brcmax_dcc_dcoe(struct brcmax *bx)
> +{
> +	unsigned int c, t, done =3D 0;
> +
> +	for (c =3D 0; c < BRCMAX_NCORES; c++) {
> +		brcmax_phy_mod(bx, ACPHY_IDACC_CTL(c), BIT(4), 0);
> +		brcmax_phy_mod(bx, ACPHY_DCC_SEL(c), BIT(0), BIT(0));
> +	}
> +	for (c =3D 0; c < BRCMAX_NCORES; c++) {
> +		/* 5 GHz only */
> +		if (bx->slice) {
> +			brcmax_radio_mod(bx, RADIO_LNA_DC(c), BIT(11), 0);
> +			brcmax_radio_mod(bx, RADIO_TIA_DC2(c), BIT(12),
> +					 BIT(12));
> +		}

[ ... ]

> +	for (c =3D 0; c < BRCMAX_NCORES; c++) {
> +		brcmax_radio_mod(bx, RADIO_TIA_DC2(c), BIT(12), 0);
> +		brcmax_radio_mod(bx, RADIO_TIA_DC(c), BIT(11), BIT(11));
> +		brcmax_phy_mod(bx, ACPHY_DCC_EN(c), BIT(0), 0);
> +	}

[Severity: Medium]
Should the teardown clear of RADIO_TIA_DC2(c) BIT(12) also be guarded by
if (bx->slice)?  The setup loop only sets BIT(12) on the 5 GHz slice, so
clearing it unconditionally could clobber 2.4 GHz radio state if the
firmware sequence programs that bit non-zero.

[ ... ]

> +	for (c =3D 0; c < BRCMAX_NCORES && !ret; c++) {
> +		ret =3D brcmax_rx_part(bx, RX_DC_HEAD0 + c);
> +		brcmax_phy_pulse(bx, ACPHY_IDACC_CTL(c), BIT(0));
> +		brcmax_phy_pulse(bx, ACPHY_DCOE_CTL(c), BIT(15));
> +	}
> +	for (c =3D 0; c < BRCMAX_NCORES && !ret; c++) {
> +		ret =3D brcmax_rx_part(bx, RX_DC_DIG0 + 2 * c);
> +		if (ret)
> +			break;
> +		brcmax_phy_pulse(bx, ACPHY_DCOE_CTL(c), BIT(15));
> +		ret =3D brcmax_rx_part(bx, RX_DC_DIG0_B + 2 * c);
> +		brcmax_phy_pulse(bx, ACPHY_IDACC_CTL(c), BIT(0));
> +		brcmax_dcc_tbl_clear(bx, c, true);
> +	}

[Severity: Low]
Should the first and third brcmax_rx_part() calls break out on error before
pulsing the PHY and clearing the DC cal tables?  If a later sequence part is
missing in the firmware blob, brcmax_rx_part() returns -EINVAL, yet this
code still pulses ACPHY_IDACC_CTL(c)/ACPHY_DCOE_CTL(c) and wipes the tables
via brcmax_dcc_tbl_clear() before aborting.

[ ... ]

> +static int brcmax_c2c_dac(struct brcmax *bx, bool en)
> +{
> +	u16 save[BRCMAX_NCORES];
> +	int c, ret;
> +
> +	for (c =3D 0; c < BRCMAX_NCORES; c++) {
> +		save[c] =3D brcmax_phy_read(bx, ACPHY_AFE_OVR(c)) &
> +			  (BIT(5) | BIT(12));
> +		brcmax_phy_mod(bx, ACPHY_AFE_OVR(c),
> +			       BIT(12) | BIT(5) | BIT(6) | BIT(7) | BIT(10),
> +			       BIT(12) | BIT(7) | BIT(10));
> +	}

[ ... ]

> +		ret =3D brcmax_rfseq(bx, BRCMAX_RFSEQ_RX2TX);
> +		fsleep(10);
> +		ret =3D ret ?: brcmax_rfseq(bx, BRCMAX_RFSEQ_TX2RX);
> +		if (ret)
> +			return ret;

[ ... ]

> +	if (en) {
> +		for (c =3D 0; c < BRCMAX_NCORES; c++)
> +			brcmax_phy_write(bx, ACPHY_AFE_OVR(c), 0x1c00);
> +		ret =3D brcmax_c2c_dac(bx, true);
> +		if (ret)
> +			return ret;
> +		for (c =3D 0; c < BRCMAX_NCORES; c++)
> +			brcmax_phy_write(bx, ACPHY_AFE_OVR(c), 0);
> +		brcmax_phy_mod(bx, ACPHY_C2C_16B, 0x1e0, 0x20);
> +	}

[Severity: Medium]
If brcmax_rfseq(bx, BRCMAX_RFSEQ_RX2TX) fails here, does the short-circuit
?: skip BRCMAX_RFSEQ_TX2RX and return without restoring ACPHY_AFE_OVR(c)?

Returning directly from brcmax_c2c_dac() bypasses both its save[c] restore
loop and the trailing ACPHY_AFE_OVR(c) zeroing in brcmax_c2c_setup().  On a
runtime channel switch in brcmax_set_chanspec(), the caller jumps to out:
and re-enables the MAC with AFE overrides stuck at 0x1c80 and the RF
sequencer potentially left out of RX state.

> diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/iqcal.c b/dri=
vers/net/wireless/broadcom/brcm80211/brcmax/iqcal.c
> new file mode 100644
> index 0000000000000..e86035e2b315c
> --- /dev/null
> +++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/iqcal.c

[ ... ]

> +	sa =3D div64_s64(-iq * 1024 + (iq < 0 ? ii / 2 : -(s64)ii / 2), ii);
> +	t =3D div64_u64(qq << 20, ii) - sa * sa;
> +	sb =3D t > 0 ? (s64)int_sqrt64(t) - 1024 : -1024;
> +	if (abs(sa) > BRCMAX_IQCAL_MAX || abs(sb) > BRCMAX_IQCAL_MAX) {

[Severity: Low]
Can sa * sa overflow s64 before abs(sa) > BRCMAX_IQCAL_MAX is checked?

ii is only checked against < 1000 while iq is the sum of two s32 reads, so a
wrapped accumulator or bad PHY read can produce |sa| up to ~4.4e9,
overflowing s64 when squared.  Checking abs(sa) > BRCMAX_IQCAL_MAX before
computing t bounds sa * sa to 65536.

[ ... ]

> +	s->seq =3D brcmax_iqcal_seq(bx);
> +	s->val =3D kcalloc(s->seq->len / BRCMAX_OP_LEN, sizeof(*s->val),
> +			 GFP_KERNEL);

[Severity: Low]
Should s->val use kvcalloc()/kvfree() instead of kcalloc()?  s->seq->len
comes from the firmware header with no upper bound in brcmax_fw_parse(), so
a large or corrupted SEQ_IQ section exceeding KMALLOC_MAX_SIZE will trigger
WARN_ON_ONCE in ___kmalloc_large_node(), and this CPU-only array does not
need physically contiguous memory.

> diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/noise.c b/dri=
vers/net/wireless/broadcom/brcm80211/brcmax/noise.c
> new file mode 100644
> index 0000000000000..d046bb551aaa1
> --- /dev/null
> +++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/noise.c

[ ... ]

> +	reinit_completion(&bx->noise_done);
> +	for (c =3D 0; c < M_NOISE_WORDS; c++)
> +		brcmax_shm_write(bx, OBJADDR_SHM, M_NOISE_BASE + 2 * c, 0);
> +	brcmax_w32(bx, D11_MACCOMMAND, MCMD_BG_NOISE);

[Severity: Low]
Should this be a read-modify-write OR instead of overwriting D11_MACCOMMAND?
D11_MACCOMMAND is shared with other MAC command bits, and brcmsmac, b43, and
b43legacy all preserve existing bits when setting MCMD_BG_NOISE.

> +	if (!wait_for_completion_timeout(&bx->noise_done, timeout))
> +		return -ETIMEDOUT;

[Severity: Medium]
Can reinit_completion(&bx->noise_done) race with brcmax_noise_irq() after a
timeout?

Near the end of the 1000 ms budget in brcmax_noise_sample(), left can be
small enough that wait_for_completion_timeout() times out while the ucode is
still running MCMD_BG_NOISE.  On the next call, brcmax_noise_one() performs
an unlocked reinit_completion() while the late IRQ can fire:

CPU0                              CPU1 (<hardirq>)
brcmax_noise_one()
  reinit_completion(&noise_done)
  ...                             brcmax_isr()
                                    brcmax_noise_irq()
                                      complete(&noise_done)  <-- data race
  brcmax_w32(..., MCMD_BG_NOISE)
  wait_for_completion_timeout()   <-- wakes early on stale IRQ

Besides the data race on noise_done.done, a late MI_BG_NOISE arriving before
wait_for_completion_timeout() wakes the new wait early, causing
brcmax_noise_one() to read SHM concurrently with the ucode writing the new
measurement.

[ ... ]

> +	*res =3D BRCMAX_NOISE_UNSET;
> +	for (c =3D 0; c < BRCMAX_NCORES; c++) {
> +		val =3D lo[c] | (u32)hi[c] << 16;
> +		/* vendor: sum of 512 samples, rounded */
> +		dbm[c] =3D val ? brcmax_pwr_dbm(bx, c, (val >> 9) +
> +					      ((val >> 8) & 1)) :
> +			       BRCMAX_NOISE_UNSET;
> +		*res =3D max(*res, dbm[c]);
> +	}
> +	if (flags & NOISE_HI_CORE0)
> +		*res =3D dbm[0];
> +	return *res =3D=3D BRCMAX_NOISE_UNSET ? -ENODATA : 0;

[Severity: Medium]
Does BRCMAX_NOISE_UNSET (-101) collide with valid noise readings?

With BRCMAX_PWR_OFS =3D 115 and zero rxgainerr, brcmax_pwr_dbm() returns
values in [-115, -101] dBm for rounded power sums <=3D 27.  Seeding *res wi=
th
-101 clamps quiet-channel readings <=3D -101 dBm and rejects them with
-ENODATA, and brcmax_noise_sample() silently drops per-core -101 dBm
readings from the average.  Using an out-of-range sentinel such as INT_MIN
internally and converting to BRCMAX_NOISE_UNSET only for the s8 output would
avoid the collision.

[ ... ]

> +	lockdep_assert_held(&bx->lock);
> +	if (!(bx->maccontrol & MCTL_EN_MAC) || !(bx->intmask & MI_BG_NOISE))
> +		return -ENETDOWN;

[Severity: Low]
Is reading bx->intmask without bx->irq_lock a data race?  brcmax_isr()
modifies bx->intmask under bx->irq_lock in hardirq context without bx->lock,
so reading it here under only bx->lock races with MI_GP0 handling.

> +	while (nres < BRCMAX_NOISE_SAMPLES) {
> +		long left =3D (long)(end - jiffies);
> +
> +		if (left <=3D 0)
> +			break;
> +		ret =3D brcmax_noise_one(bx, left, dbm, &res);
> +		if (ret =3D=3D -ENODATA) {
> +			usleep_range(BRCMAX_NOISE_GAP, 2 * BRCMAX_NOISE_GAP);
> +			continue;
> +		}

[Severity: Medium]
Does holding bx->lock across the entire sampling loop stall DTIM beacon
work?

brcmax_noise_sample() can sleep for up to BRCMAX_NOISE_BUDGET (1000 ms)
across wait_for_completion_timeout() and 2-4 ms usleep_range() gaps while
holding bx->lock.  brcmax_bcn_dtim_work() (queued from brcmax_isr() on
MI_DTIM_TBTT) needs bx->lock within a 5 ms pre-TBTT window to program BCMC
frame IDs, so reading debugfs noise on an active AP can cause missed DTIM
windows and delayed beacon updates.  Releasing bx->lock during the waits
with separate noise-measurement serialization would avoid this.

[ ... ]

> +	for (c =3D 0; c < BRCMAX_NCORES; c++)
> +		pwr[c] =3D (est[c].ii + est[c].qq) / nsamp;

[Severity: Low]
Can est[c].ii + est[c].qq overflow 32 bits before dividing by nsamp?  Both
fields are u32 accumulators, and brcmax_rxiqcal() already widens the sum to
u64; using div_u64((u64)est[c].ii + est[c].qq, nsamp) avoids wraparound on
strong signals.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213113411.2139=
181-1-wafgo01@gmail.com?part=3D19
