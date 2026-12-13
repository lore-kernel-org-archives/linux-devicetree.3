Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797163082;
	b=XkcgoUFpLGFosIKSbbPxjS8Wy/+GRSyaaNDs7mhqQTWGopUenBQOGQS8QrNM7ePOZgi/
	 xPUyhXmr2GUq5CO6pZDpZkDXFnek1jK/PXjnxRqwjer7zHIB7X6DB0N2Likmw3ELbqPey
	 hniN2WNSXbMsFE1sBwL5qzbtMUfu6t4xzC2GRqVf0fP0aHLVJKFRadijUyOIFAmK7nIT2
	 UkCWvUDSBou8bTLI8vzgpDZp9+wMASFlMelthKQKniVMGWYyuCfTTHOyo6iHGfcXYx9a5
	 zO9soKOl71FpnMlVTul/AUVDy2FL7EGyTW4O09LtN+Sfz6Nu4NzbQOGCmIGLQCmej6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797163082;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=C1uVITHJ5BWdJ7Kj7tHoDLzxMeW1C4O7Ed+5xKG5FGI=;
	b=Slag/7FyDqnnlpYBfyBdlVU6C8+Nipm9z55QSM8+16lIrEZs0ioh+8rPRJlqBTCZZn1B
	 tLGMuApe5vWClLqLavHQoWyz6e9RqCUwfpSq+64Mx0ifdMHBPhRkmPRocZZY43Tk94iUH
	 X/zTCscTAXLM4Vg1kmFRksetzHdzBA227L5fcNObyDNhcevq3gFRgsM5pZRie++HGZQe2
	 5Cg147r8H4pKUybTBmuZU8PYzBhvSWo4l3m4r4+vASvVO2EsnI4yU9HYP1l5vO0GxrLKY
	 qe4tNaxv+ZwqNxKkAA8IVzxEdV55H+1dH15UrqQekumboIDzqFgtYtVHL/m/Psit/qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLiqO71H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0519E606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:58:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLiqO71H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63A0D1F00936;
	Sun, 13 Dec 2026 11:58:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797163081;
	bh=C1uVITHJ5BWdJ7Kj7tHoDLzxMeW1C4O7Ed+5xKG5FGI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QLiqO71H2vI+3uQeV9JdoUwi0t0PiSlxUKM6pY63x+sHZxdv9X01qjV5HCGN3pKrZ
	 7otMLxsiEL/+ctW42Vfa2/OwxKlbsqcLHd+90mjj5SMGkqbkYzu5x5KKSClkVL5s84
	 S5L/24T44gsYKXlRxiNdj4MUtK5OCeJlZb1eUWX8MZ5IlwD3402NxR79X93tILpmLc
	 rtgQNNB3f8nCTJpxp69gV3JaBk50lBqbVz/f726AiKFC4cY88TOKKX/2AI5kmBlElN
	 iIYHYmURn96bKVoTcbisPAvqBNmzyElQxfvqjFKcw1miR+lslSO+JLFgRLq40EleAV
	 sEIdLl9QR58lg==
Message-ID: <sashiko-outbox-266748@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 24/25] wifi: brcmax: add mac80211 support and
 debugfs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213113411.2139181-25-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
 <20261213113411.2139181-25-wafgo01@gmail.com>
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
Date: Sun, 13 Dec 2026 11:58:00 +0000

Thank you for your contribution! Sashiko AI review found 20 potential
issues to consider:
- [High] wifi: brcmax: brcmax_set_key() truncates 5-bit sid into 3-bit
  LE_KEY_STA
- [High] wifi: brcmax: TX status NAPI runs after
  ieee80211_unregister_hw() teardown
- [Medium] wifi: brcmax: brcmax_tx_show() calls brcmax_shm_read()
  without bx->lock
- [Medium] wifi: brcmax: debugfs noise/rssi readers stall bx->lock and
  DTIM work
- [Medium] wifi: brcmax: stale HE BSS color not reset on AP stop or
  interface removal
- [Medium] wifi: brcmax: advertised channels 40-48 fail without optional
  tune table
- [Medium] wifi: brcmax: shared brcmax_rates mutated in-place across
  2.4/5 GHz slices
- [Medium] wifi: brcmax: bcn_work canceled before napi_synchronize() and
  not on remove
- [Medium] wifi: brcmax: omitted VHT/HE max RX A-MPDU exponent caps RX
  to 8 KB
- [Medium] wifi: brcmax: brcmax_he_caps() writes unshifted packet
  padding value
- [Medium] wifi: brcmax: brcmax_rx_rate() misdecodes HE ER SU, Doppler,
  GI and VHT MU
- [Medium] wifi: brcmax: brcmax_chanspec() ignores center_freq1 for
  40/80 MHz 5 GHz
- [Medium] wifi: brcmax: brcmax_sta_link() leaks HW AMT and link entries
  on failure
- [Medium] wifi: brcmax: TX drop/flush paths free skbs without pulling
  BRCMAX_TXHDR
- [Low] wifi: brcmax: brcmax_ucode_show() always returns -EBUSY when MAC
  is up
- [Low] wifi: brcmax: unsynchronized lazy init of brcmax_dbg_root in
  probe
- [Low] wifi: brcmax: brcmax_tx_show() holds tx->lock across
  seq_printf() calls
- [Low] wifi: brcmax: unlocked data race on bx->he_color in
  brcmax_he_plcp()
- [Low] wifi: brcmax: unsynchronized 64-bit stats updates and debugfs
  reads
- [Low] wifi: brcmax: RX-TX cacheline false sharing on bx->tx.decrypted
--

commit 5460997ce288cdbaa89cb4194f01716ccc55e3a8
Author: Wadim Mueller <wafgo01@gmail.com>

wifi: brcmax: add mac80211 support and debugfs

This commit adds the mac80211 integration (AP, station, and monitor modes,
RX frame delivery with per-frame signal, and band/channel setup) along with
read-only debugfs status files for the brcmax driver.

> diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/debugfs.c b/d=
rivers/net/wireless/broadcom/brcm80211/brcmax/debugfs.c
> new file mode 100644
> index 0000000000000..8eb2894875981
> --- /dev/null
> +++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/debugfs.c

[ ... ]

> +static int brcmax_rxframes_show(struct seq_file *s, void *unused)
> +{
> +	struct brcmax *bx =3D s->private;
> +
> +	seq_printf(s,
> +		   "frames %llu bytes %llu err %llu multi %llu short %llu phy %llu txd=
rop %llu\n",
> +		   bx->rxframes, bx->rxbytes, bx->rxerr, bx->rxdrop_multi,
> +		   bx->rxdrop_short, bx->rxdrop_phy, bx->txdrop);
> +	return 0;
> +}

[Severity: Low]
Can reading these 64-bit counters without synchronization produce torn valu=
es
on 32-bit ARM?

NAPI updates bx->rxframes and the other RX/STS counters concurrently while
brcmax_op_tx() and brcmax_tx_frame() increment bx->txdrop without a lock
across concurrent TX CPUs, which can also lose increments.  The same applies
to brcmax_sts_show() reading the u64 counters and sts->last, brcmax_rx_fram=
e()
updating bx->tx.decrypted and bx->tx.decrypt_err without tx->lock,
brcmax_tx_status_poll() writing tx->last_status without tx->lock, and
brcmax_irq_show() reading bx->intmask without bx->irq_lock.

[ ... ]

> +static int brcmax_tx_show(struct seq_file *s, void *unused)
> +{
> +	struct brcmax *bx =3D s->private;
> +	struct brcmax_tx *tx =3D &bx->tx;
> +	unsigned long flags;
> +	int i;
> +
> +	spin_lock_irqsave(&tx->lock, flags);
> +	seq_printf(s,
> +		   "frames %llu acked %llu suppressed %llu bad_status %llu\n",
> +		   tx->frames, tx->acked, tx->suppressed, tx->bad_status);
> +	for (i =3D 0; i < BRCMAX_NTXFIFO; i++)
> +		seq_printf(s, "fifo %d frames %llu in %u out %u\n", i,
> +			   tx->q[i].frames, tx->q[i].txin, tx->q[i].txout);
> +	seq_printf(s, "bcn on %d written %llu tsf %#x nbss %#x\n",
> +		   bx->bcn_on, bx->bcn_sent,
> +		   brcmax_r32(bx, D11_TSF_TIMERLOW),
> +		   bx->bcn_on ? brcmax_shm_read(bx, OBJADDR_SHM, M_MBSS_NBCN) : 0);

[Severity: Medium]
Does calling brcmax_shm_read() here violate lockdep_assert_held(&bx->lock)
and race on D11_OBJADDR/D11_OBJDATA?

brcmax_shm_read() requires bx->lock because indirect SHM access is a two-st=
ep
write to D11_OBJADDR followed by a read of D11_OBJDATA.  Reading this file
while beacons are active trips the lockdep assertion and can redirect a
concurrent SHM write under bx->lock (such as from brcmax_bcn_dtim_work()) to
the wrong offset.  bx->bcn_on, bx->bcn_sent, and bx->dtim_cnt are also
updated under bx->lock; snapshotting the beacon fields and SHM under bx->lo=
ck
before taking tx->lock avoids both issues.

> +	seq_printf(s, "dtim %u bcmc fid %#x\n", bx->dtim_cnt, tx->bcmc_fid);
> +	seq_printf(s, "noack %llu supr", tx->noack);
> +	for (i =3D 0; i < ARRAY_SIZE(tx->supr); i++)
> +		seq_printf(s, " %u", tx->supr[i]);
> +	seq_printf(s, "\nampdu status %llu mpdus %llu acked %llu",
> +		   tx->ampdu_status, tx->ampdu_mpdus, tx->ampdu_acked);
> +	seq_printf(s, "\nrx decrypted %llu decrypt_err %llu link63 key %#x",
> +		   tx->decrypted, tx->decrypt_err, tx->link63_key);
> +	seq_puts(s, "\ntries");
> +	for (i =3D 0; i < ARRAY_SIZE(tx->tries); i++)
> +		seq_printf(s, " %u", tx->tries[i]);
> +	seq_putc(s, '\n');
> +	seq_printf(s, "last %08x %08x %08x %08x\n", tx->last_status[0],
> +		   tx->last_status[1], tx->last_status[2], tx->last_status[3]);
> +	spin_unlock_irqrestore(&tx->lock, flags);
> +	return 0;
> +}

[Severity: Low]
Does brcmax_tx_show() need to hold tx->lock with IRQs disabled across all t=
he
seq_printf() formatting calls?

tx->lock is the hot-path spinlock for TX submission in brcmax_tx_frame() and
TX completion in NAPI.  Copying the counters to local variables under
tx->lock and formatting after spin_unlock_irqrestore() would avoid stalling
TX traffic and local IRQs while printing.

> +static int brcmax_noise_show(struct seq_file *s, void *unused)
> +{
> +	struct brcmax *bx =3D s->private;
> +	s8 core[BRCMAX_NCORES], noise;
> +	int c, ret;
> +
> +	mutex_lock(&bx->lock);
> +	ret =3D brcmax_noise_sample(bx, core, &noise);
> +	mutex_unlock(&bx->lock);
> +	if (ret)
> +		return ret;
> +	for (c =3D 0; c < BRCMAX_NCORES; c++)
> +		seq_printf(s, "core%d %d\n", c, core[c]);
> +	seq_printf(s, "noise %d\n", noise);
> +	return 0;
> +}
> +DEFINE_SHOW_ATTRIBUTE(brcmax_noise);
> +
> +static int brcmax_rssi_show(struct seq_file *s, void *unused)
> +{
> +	struct brcmax *bx =3D s->private;
> +	struct brcmax_rssi r;
> +	int c, ret;
> +
> +	mutex_lock(&bx->lock);
> +	ret =3D brcmax_rssi_get(bx, &r);
> +	mutex_unlock(&bx->lock);

[Severity: Medium]
Can reading the noise or rssi debugfs files stall bx->lock long enough for
brcmax_bcn_dtim_work() to miss its pre-TBTT deadline?

brcmax_noise_sample() sleeps on wait_for_completion_timeout() and
usleep_range() for up to 1000 ms while bx->lock is held, and
brcmax_rssi_get() suspends the MAC across 32 PHY IQ estimator polling loops.
brcmax_bcn_dtim_work() needs bx->lock within its 5 ms pre-TBTT window to
program BCMC state before the DTIM beacon, and mac80211 control callbacks
also block on bx->lock.  For noise sampling, bx->lock is only needed around
the short SHM accesses and MCMD_BG_NOISE write, not across the sleeps.

[ ... ]

> +static int brcmax_ucode_show(struct seq_file *s, void *unused)
> +{
> +	struct brcmax *bx =3D s->private;
> +	int ret;
> +
> +	mutex_lock(&bx->lock);
> +	if (bx->maccontrol & MCTL_EN_MAC) {
> +		mutex_unlock(&bx->lock);
> +		return -EBUSY;
> +	}

[Severity: Low]
Is the ucode verification body reachable during normal operation?

brcmax_hw_up() sets MCTL_EN_MAC during probe before brcmax_debugfs_init()
runs, and no mac80211 stop or remove callback suspends the MAC;
brcmax_hw_down() only clears MCTL_EN_MAC in brcmax_remove() after
brcmax_debugfs_exit() has already removed the file.  Suspending and
re-enabling the MAC under bx->lock here would make the file usable.

[ ... ]

> +void brcmax_debugfs_init(struct brcmax *bx)
> +{
> +	if (!brcmax_dbg_root)
> +		brcmax_dbg_root =3D debugfs_create_dir(KBUILD_MODNAME, NULL);
> +	bx->dbg =3D debugfs_create_dir(dev_name(&bx->core->dev), brcmax_dbg_roo=
t);

[Severity: Low]
Can concurrent probes of the two BCMA slices race on this lazy creation of
brcmax_dbg_root?

If both slices see !brcmax_dbg_root (for example under driver_async_probe),
the second debugfs_create_dir() returns ERR_PTR(-EEXIST) and can overwrite
brcmax_dbg_root.  That breaks debugfs creation for the second slice and mak=
es
brcmax_debugfs_cleanup() a no-op on module unload, leaking the root
directory.  Creating brcmax_dbg_root once in module init avoids the race.

> diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/mac80211.c b/=
drivers/net/wireless/broadcom/brcm80211/brcmax/mac80211.c
> new file mode 100644
> index 0000000000000..51c1238107da1
> --- /dev/null
> +++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/mac80211.c

[ ... ]

> +	case RXS2_FT_VHT:
> +		v =3D get_unaligned_le16(plcp);
> +		nsts =3D FIELD_GET(VHTA1_NSTS, v) + 1;
> +		rs->encoding =3D RX_ENC_VHT;
> +		rs->rate_idx =3D FIELD_GET(VHTA2_MCS, plcp[3]);
> +		rs->nss =3D v & VHTA1_STBC ? max(nsts / 2, 1U) : nsts;
> +		rs->bw =3D brcmax_rx_bw[FIELD_GET(VHTA1_BW, v)];
> +		if (plcp[3] & VHTA2_SGI)
> +			rs->enc_flags |=3D RX_ENC_FLAG_SHORT_GI;
> +		if (plcp[3] & VHTA2_LDPC)
> +			rs->enc_flags |=3D RX_ENC_FLAG_LDPC;
> +		if (v & VHTA1_STBC)
> +			rs->enc_flags |=3D 1 << RX_ENC_FLAG_STBC_SHIFT;
> +		rs->flag |=3D RX_FLAG_AMPDU_DETAILS;
> +		return rs->rate_idx <=3D 9;
> +	case RXS2_FT_HE:
> +		/* only single user frames */
> +		if (FIELD_GET(RXS2_HEFMT, st2) > 1)
> +			return false;
> +		v =3D get_unaligned_le32(plcp);
> +		rs->encoding =3D RX_ENC_HE;
> +		rs->rate_idx =3D FIELD_GET(HESIGA_MCS, v);
> +		rs->nss =3D plcp[4] & HESIG4_STBC ? 1 :
> +			  FIELD_GET(HESIGA_NSTS, v) + 1;
> +		rs->bw =3D brcmax_rx_bw[FIELD_GET(HESIGA_BW, v)];
> +		rs->he_dcm =3D !!(v & HESIGA_DCM);
> +		switch (FIELD_GET(HESIGA_GI, v)) {
> +		case 2:
> +			rs->he_gi =3D NL80211_RATE_INFO_HE_GI_1_6;
> +			break;
> +		case 3:
> +			rs->he_gi =3D NL80211_RATE_INFO_HE_GI_3_2;
> +			break;
> +		default:
> +			rs->he_gi =3D NL80211_RATE_INFO_HE_GI_0_8;
> +		}
> +		if (plcp[4] & HESIG4_LDPC)
> +			rs->enc_flags |=3D RX_ENC_FLAG_LDPC;
> +		rs->flag |=3D RX_FLAG_AMPDU_DETAILS;
> +		return rs->rate_idx <=3D 11;

[Severity: Medium]
Does brcmax_rx_rate() misdecode HE ER SU, HE Doppler, HE DCM+STBC, and VHT
MU-MIMO frames?

RXS2_FT_HE accepts HE ER SU (RXS2_HEFMT =3D=3D 1) and indexes brcmax_rx_bw[=
], but
for HE ER SU a bandwidth value of 1 means the upper 106-tone RU rather than
40 MHz.  When the Doppler bit (plcp[5] BIT(1)) is set, the top bit of
HESIGA_NSTS is Midamble Periodicity rather than NSTS, inflating rs->nss by =
4;
when GI is 3 with both DCM and STBC set, 802.11ax specifies 0.8 us GI rather
than 3.2 us.  In RXS2_FT_VHT, Group ID (bits 9:4 of v) is not checked, so V=
HT
MU-MIMO frames (GID 1..62, received in monitor or promiscuous mode) have
their MU coding bits decoded as VHT-MCS and can be dropped or reported with
bogus rate metadata.

[ ... ]

> +	if (st1 & RXS1_DECATT) {
> +		if (st1 & RXS1_DECERR) {
> +			bx->tx.decrypt_err++;
> +			return;
> +		}
> +		bx->tx.decrypted++;
> +		rx.flag |=3D RX_FLAG_DECRYPTED;
> +	}

[Severity: Low]
Does incrementing bx->tx.decrypted here cause cacheline false sharing with
the TX hot path?

In struct brcmax_tx, decrypted and decrypt_err sit immediately before
tx->frames in the same 64-byte cacheline, so every encrypted RX MPDU in NAPI
bounces the cacheline against brcmax_tx_frame() on other CPUs.  Moving these
two counters into the RX stats area of struct brcmax would avoid the
contention.

[ ... ]

> +static void brcmax_op_tx(struct ieee80211_hw *hw,
> +			 struct ieee80211_tx_control *control,
> +			 struct sk_buff *skb)
> +{
> +	struct brcmax *bx =3D hw->priv;
> +
> +	if (!READ_ONCE(bx->started)) {
> +		bx->txdrop++;
> +		ieee80211_free_txskb(hw, skb);
> +		return;
> +	}
> +	brcmax_tx_frame(bx, control->sta, skb);
> +}

[Severity: Medium]
Do the error and flush paths in brcmax_tx_frame() and brcmax_tx_flush() pass
skbs to ieee80211_free_txskb() with BRCMAX_TXHDR still pushed?

brcmax_tx_frame() calls skb_push(skb, BRCMAX_TXHDR) before checking for a
full TX ring or DMA mapping failure, then jumps to drop: and calls
ieee80211_free_txskb() without pulling the header back off; brcmax_tx_flush=
()
does the same for queued ring skbs.  ieee80211_free_txskb() calls
ieee80211_report_used_skb(), which expects skb->data to point at the 802.11
header, so the station lookup fails and leaks mac80211 AQL pending airtime.

[ ... ]

> +static void brcmax_op_stop(struct ieee80211_hw *hw, bool suspend)
> +{
> +	struct brcmax *bx =3D hw->priv;
> +
> +	WRITE_ONCE(bx->started, false);
> +	cancel_delayed_work_sync(&bx->bcn_work);
> +	/* pairs with napi_schedule_prep(): no frame after stop returns */
> +	smp_mb();
> +	napi_synchronize(&bx->napi);
> +}

[Severity: Medium]
Can an in-flight NAPI RX poll re-arm bx->bcn_work after
cancel_delayed_work_sync() returns, leading to a use-after-free on device
removal?

brcmax_op_set_tim() unconditionally calls mod_delayed_work() without checki=
ng
bx->started, and neither brcmax_mac80211_unregister() nor brcmax_remove()
cancels bx->bcn_work after disabling IRQs and NAPI:

CPU0                              CPU1 (NAPI)
brcmax_op_stop()
  WRITE_ONCE(bx->started, false)  brcmax_rx_frame() /* saw started =3D=3D t=
rue */
  cancel_delayed_work_sync(...)
                                    ieee80211_rx_napi()
                                      ... -> brcmax_op_set_tim()
                                        mod_delayed_work(&bx->bcn_work, 0)
  napi_synchronize(&bx->napi)
brcmax_remove()
  brcmax_mac80211_free(bx)
                                  brcmax_bcn_work()
                                    mutex_lock(&bx->lock)  <-- use-after-fr=
ee

The same premature cancel order appears in brcmax_op_remove_interface(), and
removing the device while suspended also skips drv_stop().  Canceling
bx->bcn_work after napi_synchronize() in brcmax_op_stop() and after
napi_disable() in brcmax_remove() would close both paths.

[ ... ]

> +/* bx->lock held. BSS color for the PHY, the HE PLCP and new links. */
> +static void brcmax_he_color(struct brcmax *bx, u8 color)
> +{
> +	bx->he_color =3D color;
> +	brcmax_phy_mod(bx, ACPHY_HE_COLOR, HE_COLOR_CFG,
> +		       FIELD_PREP(HE_COLOR_CFG, 4));
> +	brcmax_phy_mod(bx, ACPHY_HE_COLOR, HE_COLOR_MASK, color);
> +	brcmax_phy_mod(bx, ACPHY_HE_CTL, HE_CTL_COLOR,
> +		       FIELD_PREP(HE_CTL_COLOR, 2));
> +}

[Severity: Low]
Is there a data race on bx->he_color between brcmax_he_color() and
brcmax_he_plcp()?

brcmax_he_color() writes bx->he_color under bx->lock, while brcmax_he_plcp()
reads it on the TX path under tx->lock without READ_ONCE()/WRITE_ONCE().

[ ... ]

> +	if (changed & (BSS_CHANGED_BEACON_ENABLED | BSS_CHANGED_BEACON_INT)) {
> +		if (info->enable_beacon && info->beacon_int)
> +			ret =3D brcmax_bcn_start(bx, vif, info->beacon_int,
> +					       info->dtim_period);
> +		else
> +			brcmax_bcn_stop(bx);
> +	} else if (changed & BSS_CHANGED_BEACON && bx->bcn_on) {
> +		mod_delayed_work(system_wq, &bx->bcn_work, 0);
> +	}
> +	if (changed & BSS_CHANGED_HE_BSS_COLOR)
> +		brcmax_he_color(bx, info->he_bss_color.enabled ?
> +				info->he_bss_color.color : 0);

[Severity: Medium]
Does stopping an AP or removing the interface leave a stale HE BSS color
programmed in bx->he_color and the PHY registers?

ieee80211_stop_ap() only notifies BSS_CHANGED_BEACON_ENABLED, and
brcmax_op_remove_interface() does not reset HE BSS color either.  Starting a
subsequent non-colored AP (where mac80211 does not set
BSS_CHANGED_HE_BSS_COLOR) or a station interface will then keep filtering a=
nd
building HE-SU TX PLCP headers with the old color.

[ ... ]

> +static int brcmax_chanspec(struct brcmax *bx,
> +			   const struct cfg80211_chan_def *def, u16 *cs)
> +{
> +	unsigned int ch =3D def->chan->hw_value, start;
> +
> +	if (def->width > NL80211_CHAN_WIDTH_80 ||
> +	    (bx->bw !=3D BRCMAX_BW_80 && def->width > NL80211_CHAN_WIDTH_20))
> +		return -EINVAL;
> +	if (def->chan->band =3D=3D NL80211_BAND_2GHZ) {
> +		*cs =3D FIELD_PREP(CS_BW, BRCMAX_BW_20 + 2) | ch;
> +		return 0;
> +	}
> +	if (bx->bw !=3D BRCMAX_BW_80) {
> +		*cs =3D CS_BAND_5G | FIELD_PREP(CS_BW, BRCMAX_BW_20 + 2) | ch;
> +		return 0;
> +	}
> +	if (ch >=3D 149)
> +		start =3D 149;
> +	else if (ch >=3D 100)
> +		start =3D 100;
> +	else
> +		start =3D 36;
> +	start +=3D (ch - start) / 16 * 16;
> +	*cs =3D CS_BAND_5G | FIELD_PREP(CS_BW, BRCMAX_BW_80 + 2) |
> +	      FIELD_PREP(CS_SB, (ch - start) / 4) | (start + 6);
> +	return 0;
> +}

[Severity: Medium]
Should brcmax_chanspec() validate def->center_freq1 for 40 MHz and 80 MHz
5 GHz channels?

cfg80211 allows HT40+ and HT40- pairings that cross the fixed 40 MHz
half-block boundaries (such as channel 40 HT40+ bonding 40 and 44), whereas
brcmax_phyctl1() can only transmit 40 MHz on the aligned lower or upper half
of the fixed 80 MHz block.  Ignoring def->center_freq1 silently accepts
unaligned 40/80 MHz chandefs and transmits on the wrong secondary channels
instead of returning -EINVAL.

[ ... ]

> +	else if (old =3D=3D IEEE80211_STA_AUTH && new =3D=3D IEEE80211_STA_ASSO=
C)
> +		ret =3D brcmax_sta_link(bx, vif, sta, true);
> +	else if (old =3D=3D IEEE80211_STA_ASSOC && new =3D=3D IEEE80211_STA_AUT=
H)
> +		brcmax_sta_link(bx, vif, sta, false);

[Severity: Medium]
Does brcmax_sta_link() leak active hardware AMT and link-memory entries when
the AUTH to ASSOC transition fails?

In rate.c, brcmax_sta_link() writes AMT_VALID | AMT_A2 before calling
brcmax_macreq(), and even if brcmax_macreq() fails it still copies a valid
link entry to link memory and writes M_LINK_UPD before returning the error.
mac80211 then aborts the transition without calling the ASSOC to AUTH path,
and brcmax_sta_remove() only clears the bit in bx->sta_map, leaving the sta=
le
AMT and link entries active in hardware.

> +static int brcmax_op_set_key(struct ieee80211_hw *hw, enum set_key_cmd c=
md,
> +			     struct ieee80211_vif *vif,
> +			     struct ieee80211_sta *sta,
> +			     struct ieee80211_key_conf *key)
> +{
> +	struct brcmax *bx =3D hw->priv;
> +	int ret;
> +
> +	mutex_lock(&bx->lock);
> +	ret =3D brcmax_set_key(bx, cmd, vif, sta, key);
> +	mutex_unlock(&bx->lock);
> +	return ret;
> +}

[Severity: High]
Does brcmax_set_key() truncate station IDs into the 3-bit LE_KEY_STA field,
corrupting pairwise CCMP key entries from the 7th associated station onward?

BRCMAX_NSTA is 32 so brcmax_sta_add() allocates bs->sid in 1..31, but key.c
packs bs->sid into a 3-bit mask whose maximum value equals LE_KEY_GROUP:

drivers/net/wireless/broadcom/brcm80211/brcmax/key.c:brcmax_set_key() {
    ...
	if (pairwise) {
		bs =3D (void *)sta->drv_priv;
		idx =3D KEY_GROUP_MAX + bs->sid;
		le =3D FIELD_PREP(LE_KEY_STA, idx - KEY_GROUP_MAX);
    ...
}

With LE_KEY_STA defined as GENMASK(15, 13) and LE_KEY_GROUP as 0xe000,
bs->sid =3D=3D 7 collides with LE_KEY_GROUP and bs->sid >=3D 8 wraps modulo=
 8,
breaking hardware pairwise encryption for remote clients associating to an
AP once 7 or more stations are present.

[ ... ]

> +	he->he_cap_elem.phy_cap_info[9] =3D
> +		IEEE80211_HE_PHY_CAP9_NOMINAL_PKT_PADDING_16US;

[Severity: Medium]
Should IEEE80211_HE_PHY_CAP9_NOMINAL_PKT_PADDING_16US be encoded into
IEEE80211_HE_PHY_CAP9_NOMINAL_PKT_PADDING_MASK (bits 7:6)?

IEEE80211_HE_PHY_CAP9_NOMINAL_PKT_PADDING_16US is the unshifted value 0x2,
which is IEEE80211_HE_PHY_CAP9_NON_TRIGGERED_CQI_FEEDBACK in phy_cap_info[9=
].
Assigning it directly advertises 0 us nominal packet padding (contradicting
LE_HE_PPE_16US in rate.c) and falsely advertises non-triggered CQI feedback.

[ ... ]

> +	vht->vht_supported =3D true;
> +	vht->cap =3D IEEE80211_VHT_CAP_MAX_MPDU_LENGTH_3895 |
> +		   IEEE80211_VHT_CAP_RXLDPC;
> +	if (bx->bw =3D=3D BRCMAX_BW_80)
> +		vht->cap |=3D IEEE80211_VHT_CAP_SHORT_GI_80;

[Severity: Medium]
Does omitting IEEE80211_VHT_CAP_MAX_A_MPDU_LENGTH_EXPONENT_* cap VHT and HE
RX A-MPDUs to 8,191 bytes?

Leaving bits 25:23 of vht->cap at 0 advertises IEEE80211_VHT_MAX_AMPDU_8K
(smaller than the 64 KB HT limit set above), and brcmax_he_caps() leaves
mac_cap_info[3] at 0 so HE peers inherit the same 8 KB cap, severely limiti=
ng
5 GHz VHT/HE RX throughput.

[ ... ]

> +		if (!tune && ch !=3D FIELD_GET(CS_CHAN, bx->chanspec) &&
> +		    (bx->bw !=3D BRCMAX_BW_80 || ch > 48))
> +			continue;

[Severity: Medium]
Can channels 40, 44, and 48 actually be configured on an 80 MHz slice when
the optional BRCMAX_FW_CHAN_S1 tune table is absent?

This check advertises channels 36..48, and brcmax_chanspec() produces
non-zero CS_SB values for channels 40, 44, and 48 that differ from the
initial chanspec.  brcmax_set_chanspec() then calls brcmax_radio_tune(),
which searches the empty tune table and returns -EINVAL even though the
center channel (42) did not change.

[ ... ]

> +	if (sband->band =3D=3D NL80211_BAND_2GHZ) {
> +		sband->bitrates =3D brcmax_rates;
> +		sband->n_bitrates =3D ARRAY_SIZE(brcmax_rates);
> +	} else {
> +		sband->bitrates =3D brcmax_rates + BRCMAX_NCCK;
> +		sband->n_bitrates =3D ARRAY_SIZE(brcmax_rates) - BRCMAX_NCCK;
> +	}

[Severity: Medium]
Can sharing the mutable global brcmax_rates[] array across both slices
corrupt band bitrate flags?

ieee80211_register_hw() calls set_mandatory_flags_band(), which ORs
band-specific flags into sband->bitrates[i].flags in place.  Because both
slices alias brcmax_rates[4..11], 5 GHz OFDM rates end up with
IEEE80211_RATE_ERP_G and IEEE80211_RATE_MANDATORY_G (affecting CTS-protecti=
on
decisions in mac80211) while 2.4 GHz rates get IEEE80211_RATE_MANDATORY_A.
Giving each struct brcmax its own copy of the bitrate table avoids the
cross-band pollution.

[ ... ]

> +void brcmax_mac80211_unregister(struct brcmax *bx)
> +{
> +	ieee80211_unregister_hw(bx->hw);
> +}

[Severity: High]
Can TX status NAPI completions still call into mac80211 after
ieee80211_unregister_hw() has torn down rate control and killed
local->wake_txqs_tasklet?

brcmax_op_stop() does not disable NAPI or drain in-flight TX DMA,
brcmax_tx_status_poll() never checks bx->started, and brcmax_remove() calls
brcmax_mac80211_unregister() before brcmax_irq_off() and napi_disable():

CPU0                              CPU1 (NAPI)
brcmax_remove()
  ieee80211_unregister_hw()
    brcmax_op_stop()
    tasklet_kill(&local->wake_txqs_tasklet)
    rate_control_deinitialize()
                                  brcmax_tx_status_poll()
                                    ieee80211_tx_status_skb()
                                    ieee80211_wake_queue()
                                      tasklet_schedule(&local->wake_txqs_ta=
sklet)
  brcmax_irq_off()
  napi_disable(&bx->napi)
  brcmax_mac80211_free(bx)
                                  ieee80211_wake_txqs()  <-- use-after-free

This causes a use-after-free when unbinding or unloading the module under
active TX traffic.  Disabling TX/NAPI or gating TX status delivery before
ieee80211_unregister_hw() tears down mac80211 would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213113411.2139=
181-1-wafgo01@gmail.com?part=3D24
