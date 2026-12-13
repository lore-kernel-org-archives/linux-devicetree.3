Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797163158;
	b=MCh8/ktVXJCuX9FGTgBWZAMX1l4fKSJis0JvZMMPv34iYCKqjIWB3NnPbjDZEzjTLc4q
	 i7JP7XpatOb1CIMJtwpVFT2ABZfRZ0ed/RJBX5e6UEd+W3xjEh8oMZ0Bs+c6tY39z+YG5
	 A686mGdVPSqllYePOvvfXDNgr5+WfCP91yT1ybX/bplF25RIEUk7XEpwqEH7ZyTzIeLuK
	 jKSg+E7eeLgknoXKo8OltRfzhCr7iz31DrkFlcjjfKwy4ikVkKEmlhwIFjBnqpMGBthup
	 kH7JUu50X0jDYhn7D4DRTfWNOltqQ479YC6VfEbfx1DOkNf8ueMTpAUoJiWI3otnjcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797163158;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KLmUw2s4zGaIYghDKx+OSQ9eUVaPjjRyhpTDK666K8Y=;
	b=azJ5ulCi369wOrrHnR+sSq51qdv6ju8rQZxv9ysaLjqo+lpyFmfKEDSXj6RxOHq81MNU
	 qoEZ9pXJnKb9oEi3GWUjk3XK5c4AKramb1paoiJsKpGqzHvoldOyz88ZkQy35V2B4F8nn
	 PfWSQr0vI2M7CaY09N+Je+R4w571urR89/Nue4YJ9lOROjHeD32knDpkPxXxI0lbD+UdY
	 Ut9LQx4VqkxzPo5MqZlUekTl1EyEemv9z6VnMBIdEahg47MAG+kyIgnraCPQ/twhiEPnZ
	 vmeBEOJ5H2aaaoP8N8by+YASl+bdbAgKzZoQ2xhxZaV5kmDDMZqwAZwXCyLeXtnmamQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TV8hsypV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C2B1606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TV8hsypV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54D961F00936;
	Sun, 13 Dec 2026 11:59:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797163157;
	bh=KLmUw2s4zGaIYghDKx+OSQ9eUVaPjjRyhpTDK666K8Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TV8hsypV/he484flfsHuYKa2F5fziyDPdzYCt33L5oqf419mU+50elcYzuAesf0fu
	 aqnbU7S+m2AudbogsebZJCmjCMXyLNm4QoBZ51KUWAX3ROdUwvaMKtIa2ONVVbsfcx
	 BdMPYbgfmFWKBAEdiHCulE+5ai992lqbc9V49ofVt+Kxn168KPMbtBIV/XobiuYtAX
	 g3sLHg28wjv0Pxwf56y1xNIwQtzB1pkKcddJ47gphhYpoheQqX/LlfxrXwjKY6YxQF
	 GCTLOI1r9tKi4Xfir+/m539qKoe0kO3ZPvRawWqa/TD4m5gZ3UeOKSEWr5nEPJhMPM
	 KLyTaoHHxUZxw==
Message-ID: <sashiko-outbox-266749@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 23/25] wifi: brcmax: add TX path and rate entries
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213113411.2139181-24-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
 <20261213113411.2139181-24-wafgo01@gmail.com>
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
Date: Sun, 13 Dec 2026 11:59:16 +0000

Thank you for your contribution! Sashiko AI review found 24 potential
issues to consider:
- [High] wifi: brcmax: brcmax_tx_frame() drops control frames shorter
  than 24 bytes
- [High] wifi: brcmax: brcmax_tx_fill_txd() strips probe bit from A-MPDU
  epoch key
- [High] wifi: brcmax: brcmax_tx_status_poll() cap leaves unread TX
  statuses
- [High] wifi: brcmax: TX queue stop/wake race can permanently stall AC
  queue
- [Medium] wifi: brcmax: hardcode of VHT AP GID 63 in
  brcmax_rate_block() breaks STA mode
- [Medium] wifi: brcmax: stale chanspec and he_color in
  brcmax_rate_sel() cache
- [Medium] wifi: brcmax: mishandled BME errors and chain truncation in
  brcmax_rate_sel()
- [Medium] wifi: brcmax: brcmax_sta_link() commits HW link state after
  MACREQ failure
- [Medium] wifi: brcmax: unsynchronized bx->chanspec access across
  bx->lock and tx->lock
- [Medium] wifi: brcmax: brcmax_link63_key() omits PSMx MACREQ_CMD_UPD
  handshake
- [Medium] wifi: brcmax: stale rates[0].flags kept on fixed-rate TX
  status
- [Medium] wifi: brcmax: TXH_FIXRATE on non-AMPDU frames conflicts with
  TX status
- [Medium] wifi: brcmax: suppressed A-MPDU and fixed frames fabricate TX
  attempts
- [Medium] wifi: brcmax: brcmax_tx_alloc() leaks tx->bme_buf if
  ioremap() fails
- [Medium] wifi: brcmax: BRCMAX_TXHDR not pulled before
  ieee80211_free_txskb()
- [Medium] wifi: brcmax: TX status sequence mismatch wedges FIFO and
  leaks SKBs
- [Medium] wifi: brcmax: brcmax_tx_status_poll() wakes all AC queues on
  every NAPI poll
- [Medium] wifi: brcmax: tx->lock wraps BME udelay polling, double-lock,
  and DMA unmaps
- [Medium] wifi: brcmax: missing BME channel idle check, error handling,
  and teardown
- [Low] wifi: brcmax: unsynchronized bs->he access between link update
  and TX path
- [Low] wifi: brcmax: brcmax_tx_done() sets TX_STAT_ACK on NO_ACK frames
- [Low] wifi: brcmax: unlocked concurrent u64 bx->txdrop increment on TX
  drop
- [Low] wifi: brcmax: missing upper length check truncates TX descriptor
  fields
- [Low] wifi: brcmax: brcmax_tx_frame() mutates A-MPDU epoch state
  before DMA map
--

commit 031f5204e0a7043a61b3c010e43b4d0c984216a1
Author: Wadim Mueller <wafgo01@gmail.com>

wifi: brcmax: add TX path and rate entries

This commit adds the TX path with per-AC and BCMC DMA rings, A-MPDU
aggregation and TX status handling, and per-station rate and link entry
management for HT, VHT, and HE-SU rates.

> diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/rate.c b/driv=
ers/net/wireless/broadcom/brcm80211/brcmax/rate.c
> new file mode 100644
> index 0000000000000..cbf66f9687968
> --- /dev/null
> +++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/rate.c

[ ... ]

> +		a1 =3D VHTA1_FIXED | VHTA1_GID_AP | FIELD_PREP(VHTA1_BW, bw) |
> +		     FIELD_PREP(VHTA1_NSTS, nss - 1);

[Severity: Medium]
Does hardcoding VHTA1_GID_AP here break uplink VHT frames in station mode?

brcmax_mac80211_register() advertises NL80211_IFTYPE_STATION alongside
5 GHz VHT support.  Encoding Group ID 63 and Partial AID 0 is only valid
for AP downlink PPDUs; uplink VHT frames from a non-AP STA require Group
ID 0 and the 9-bit Partial AID derived from the AP BSSID, so APs that
filter on Group ID or Partial AID will drop them.

[ ... ]

> +	b[10] =3D brcmax_phyctl1(bx->chanspec, bw);

[Severity: Medium]
Is bx->chanspec synchronized between brcmax_set_chanspec() and the TX
path?

CPU0                              CPU1
brcmax_set_chanspec()             brcmax_tx_frame()
  mutex_lock(&bx->lock)             spin_lock_irqsave(&bx->tx.lock)
  ...                               brcmax_tx_fill_txd()
                                      brcmax_rate_block()
                                        read bx->chanspec (old)
  bx->chanspec =3D cs                 ...
                                      put TXD_CHANSPEC (new)  <-- mismatch

brcmax_set_chanspec() writes bx->chanspec under bx->lock without taking
bx->tx.lock, while the TX path reads it twice under bx->tx.lock alone.
During a channel switch, brcmax_rate_block() can program the old primary
subband into PhyCtl1 while brcmax_tx_fill_txd() writes the new chanspec
into TXD_CHANSPEC.  Updating bx->chanspec under bx->tx.lock nested inside
bx->lock would keep both reads consistent.

[ ... ]

> +	for (i =3D 0; i < e->n; i++) {
> +		if (!brcmax_rate_block(bx, &e->r[i], e->he,
> +				       m + 4 + i * BRCMAX_RATE_BLK))
> +			break;
> +		n++;
> +	}
> +	/* cut the chain before an unsupported rate */
> +	e->n =3D n;
> +	if (n)
> +		m[4 + (n - 1) * BRCMAX_RATE_BLK] |=3D RB_LAST;
> +	e->cnt =3D (e->cnt + 1) & 0xf;
> +	m[0] =3D e->cnt;
> +	brcmax_bme_copy(bx, idx * BRCMAX_RATE_LEN, BRCMAX_RATE_USED);

[Severity: Medium]
What happens here if brcmax_bme_copy() times out or brcmax_rate_block()
rejects a rate?

brcmax_rate_sel() updates e->r[], e->n, and e->he before calling
brcmax_rate_entry_write(), and the return value of brcmax_bme_copy() is
ignored.  On a BME timeout, brcmax_rate_sel() still returns idx pointing
at stale or uninitialized hardware rate memory, and later frames with the
same rates hit the cache and never retry the copy.

If the first rate is unsupported (n =3D=3D 0), this still bumps e->cnt and
copies an all-zero entry without RB_LAST into hardware rate memory,
clobbering entry idx for any in-flight frames even though
brcmax_rate_sel() falls back to -1.

If a later fallback rate is unsupported, overwriting e->n with the
truncated count makes brcmax_rates_equal() fail on every subsequent
packet with the same rate chain, triggering a synchronous atomic BME poll
under tx->lock on every frame.

[ ... ]

> +	if (e->he !=3D bs->he || !brcmax_rates_equal(e, r, n)) {

[Severity: Medium]
Shouldn't this cache check also detect changes to bx->chanspec and
bx->he_color?

brcmax_rate_block() bakes bx->chanspec into PhyCtl1 and brcmax_he_plcp()
bakes bx->he_color into the HE-SU PLCP.  After a channel switch that
changes the primary 20 MHz subband or an AP HE BSS color change while
stations remain linked, cached per-station rate entries are not rewritten
until rate control picks a different rate tuple, sending 20/40 MHz frames
on the wrong subchannel or HE frames with the old BSS color.

[ ... ]

> +	bs->he =3D he->has_he;

[Severity: Low]
Can this write to bs->he race with brcmax_rate_sel()?

brcmax_sta_link_upd() calls brcmax_link_fill() under bx->lock while
bs->linked is already true (for example during key updates or BA window
changes), while brcmax_rate_sel() reads bs->he twice under bx->tx.lock
alone.  Updating bs->he under bx->tx.lock, or setting it once in
brcmax_sta_link() before publishing bs->linked, would avoid the data
race.

[ ... ]

> +	brcmax_amt_write(bx, bs->sid, sta->addr, on ? AMT_VALID | AMT_A2 : 0);
> +	if (on) {
> +		brcmax_w16(bx, D11_RLM_874, RLM_874_INIT | bs->sid);
> +		ret =3D brcmax_macreq(bx, MACREQ_CMD_ADD, MACREQ_TYPE_ADD,
> +				    bs->sid);
> +		brcmax_link_fill(bx, vif, sta, true, e);
> +	} else {
> +		ret =3D brcmax_macreq(bx, MACREQ_CMD_UPD, MACREQ_TYPE_UPD, bs->sid);
> +	}
> +	if (ret)
> +		dev_err(&bx->core->dev, "MAC request for link %u failed: %d\n",
> +			bs->sid, ret);
> +	brcmax_link_copy(le, e, BRCMAX_LINK_LEN);
> +	brcmax_shm_write(bx, OBJADDR_SHMX, M_LINK_UPD, 1);

[Severity: Medium]
If brcmax_macreq() fails while linking a station, should this still
commit AMT and link memory entries?

When on is true, AMT_VALID | AMT_A2 is written before brcmax_macreq(),
and on error brcmax_link_copy() still writes a valid link entry and sets
M_LINK_UPD while bs->linked stays false.  Because brcmax_op_sta_state()
returns the error to mac80211, the unlink path is never invoked and the
hardware AMT and link entries remain stranded after station removal.

Similarly, brcmax_sta_link_upd() still overwrites live link memory and
sets M_LINK_UPD after MACREQ_CMD_UPD fails.

[ ... ]

> +/* bx->lock held, MAC suspended: group key word of link 63 */
> +void brcmax_link63_key(struct brcmax *bx, u16 key)
> +{
> +	void __iomem *le =3D bx->tx.rlm + BRCMAX_LINK_MEM +
> +			   BRCMAX_RLM_IDX * BRCMAX_LINK_LEN;
> +
> +	writel(key, le + LE_KEY);
> +	brcmax_shm_write(bx, OBJADDR_SHMX, M_LINK_UPD, 1);
> +	bx->tx.link63_key =3D key;
> +}

[Severity: Medium]
Does link entry 63 need a MACREQ_CMD_UPD handshake before writing LE_KEY?

brcmax_rlm_init() registers link 63 via D11_RLM_874 the same way station
links are initialized, and brcmax_sta_link_upd() issues
brcmax_macreq(bx, MACREQ_CMD_UPD, MACREQ_TYPE_UPD, ...) before modifying
link memory even for key-only updates.  If PSMx caches link 63 the same
way, omitting MACREQ_CMD_UPD here could leave group and broadcast frames
encrypted with a stale GTK after rekeying.

[ ... ]

> diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/tx.c b/driver=
s/net/wireless/broadcom/brcm80211/brcmax/tx.c
> new file mode 100644
> index 0000000000000..7eeaa4296d4b5
> --- /dev/null
> +++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/tx.c

[ ... ]

> +	bcma_write32(m2m, BME_SRC_HI, 0);
> +	bcma_write32(m2m, BME_DST_HI, 0);
> +	bcma_write32(m2m, BME_DST_CTL, 0);
> +	bcma_write32(m2m, BME_DST_LO, BME_RLM_BASE + off);
> +	bcma_write32(m2m, BME_SRC_LO, lower_32_bits(bx->tx.bme_pa));
> +	/* buffer in memory before the engine reads it */
> +	wmb();
> +	bcma_write32(m2m, BME_SRC_CTL, BME_GO | BME_SRC_DDR |
> +		     FIELD_PREP(BME_LEN, len));

[Severity: Medium]
Is the BME channel guaranteed to be idle here and stopped before
tx->bme_buf is freed?

brcmax_bme_copy() reprograms the M2M BME channel 2 registers without
checking that BME_GO is clear from an earlier timed-out transfer.

brcmax_tx_rate63() also ignores a brcmax_bme_copy() failure while
incrementing tx->rate63_cnt, which can leave stale PhyCtl1 subband values
in rate entry 63 after a channel switch.

During teardown, brcmax_tx_reset() does not clear BME_CHAN_EN in
BME_CTL0/BME_CTL1 or wait for BME_GO before brcmax_tx_free() frees
tx->bme_buf, risking a DMA use-after-free if a BME copy is still in
flight.

> +	ret =3D read_poll_timeout_atomic(bcma_read32, v, !(v & BME_GO), 1, 1000,
> +				       false, m2m, BME_SRC_CTL);

[Severity: Medium]
Is it necessary to hold the device-wide tx->lock with IRQs disabled
across this 1 ms udelay() poll?

Every rate change or probe sample from minstrel_ht runs brcmax_bme_copy()
(and then dma_map_single()) under spin_lock_irqsave(&tx->lock), stalling
all five TX FIFOs and local interrupts.

On A-MPDU completion, brcmax_tx_done() also drops tx->lock right before
brcmax_tx_done_ampdu() immediately re-acquires it, and
brcmax_tx_done_ampdu() runs up to 64 dma_unmap_single() calls inside
tx->lock even though it already collects the SKBs in done[] for
processing outside the lock.

[ ... ]

> +	tx->rlm =3D ioremap(bx->core->addr - 0x1000 + BRCMAX_RLM_OFF,
> +			  BRCMAX_RLM_SIZE);
> +	if (!tx->rlm)
> +		return -ENOMEM;

[Severity: Medium]
Does this leak tx->bme_buf if ioremap() fails?

Returning directly skips brcmax_tx_free(), and the caller brcmax_hw_up()
does not call brcmax_tx_free() when brcmax_tx_alloc() returns an error.
Setting ret =3D -ENOMEM and jumping to err would free tx->bme_buf.

[ ... ]

> +		u16 seq =3D IEEE80211_SEQ_TO_SN(le16_to_cpu(hdr->seq_ctrl));
> +		u16 key =3D (ridx & 0x3f) | ieee80211_get_tid(hdr) << 8;
> +
> +		if (!q->last_ampdu || q->last_key !=3D key ||
> +		    seq !=3D ((q->last_seq + 1) & IEEE80211_SN_MASK))
> +			q->epoch =3D !q->epoch;

[Severity: High]
Does masking ridx with 0x3f merge normal and rate-control probe frames
into the same A-MPDU epoch?

BRCMAX_STA_RIDX(sid, 1) encodes probe entries with bit 6 (+64) set.
Stripping bit 6 keeps q->epoch unchanged across consecutive normal and
probe frames for the same station and TID, so the ucode aggregates them
under the first frame's rate entry.  Probe frames merged after a normal
frame are never sent at the probe rate and are ignored by
minstrel_ht_tx_status() because only the first MPDU carries
IEEE80211_TX_STAT_AMPDU, while normal frames merged after a probe frame
are sent at the experimental probe rate.

[ ... ]

> +		high =3D TXH_FIXRATE | (vht ? TXH_VHT : 0);
> +		/* A-MPDU frames: the ucode walks the rate chain itself */
> +		if (low & TXL_AMPDU)
> +			high &=3D ~TXH_FIXRATE;

[Severity: Medium]
Does setting TXH_FIXRATE on non-AMPDU station frames conflict with the
retry accounting in brcmax_tx_done()?

A-MPDU frames return early via brcmax_tx_done_ampdu(), so the non-fixed
fallback loop in brcmax_tx_done() only runs for non-AMPDU station frames
where TXH_FIXRATE was set.  That loop distributes tries across
rates[0..3] using q->sfbl assuming the ucode walked the rate chain, which
either means non-AMPDU retries never fall back or minstrel_ht gets
fabricated fallback counts.

[ ... ]

> +	mpdu_len =3D skb->len;
> +	if (mpdu_len < sizeof(struct ieee80211_hdr_3addr) ||
> +	    skb_cow_head(skb, BRCMAX_TXHDR))
> +		goto drop;

[Severity: High]
Doesn't this drop every 20-byte BlockAckReq and shorter control frame?

When an A-MPDU has unacked MPDUs, brcmax_tx_done_ampdu() sets
IEEE80211_TX_STAT_AMPDU_NO_BACK so mac80211 sends a 20-byte struct
ieee80211_bar via ieee80211_send_bar().  Rejecting frames shorter than 24
bytes drops every BAR (as well as 16-byte PS-Poll and RTS frames),
stalling peer RX Block Ack reorder buffers until timeout.  Relaxing this
check also requires guarding the hdr->seq_ctrl read in
brcmax_tx_fill_txd() for control frames without a sequence control field.

[ ... ]

> +	if (brcmax_tx_pending(q) >=3D BRCMAX_NTXD - 1) {
> +		spin_unlock_irqrestore(&tx->lock, flags);
> +		if (fifo !=3D BRCMAX_FIFO_BCMC)
> +			ieee80211_stop_queue(bx->hw, ac);
> +		goto drop;
> +	}

[Severity: High]
Can releasing tx->lock before ieee80211_stop_queue() permanently stall an
AC queue?

CPU0                              CPU1
brcmax_tx_frame()                 brcmax_tx_status_poll()
  spin_lock_irqsave(&tx->lock)
  pending >=3D BRCMAX_NTXD - 1
  spin_unlock_irqrestore(&tx->lock)
                                    drain all pending frames (pending =3D 0)
                                    ieee80211_wake_queue(hw, ac)
  ieee80211_stop_queue(hw, ac)  <-- queue stopped with 0 frames in flight

With no frames left in flight, no further TX status will arrive to wake
the queue again.  In addition, brcmax_tx_status_poll() reads
brcmax_tx_pending() and calls ieee80211_wake_queue() without tx->lock,
which races with q->txout updates and can wake a queue that
brcmax_tx_frame() just stopped.  Calling ieee80211_stop_queue() before
unlocking tx->lock and taking tx->lock around the wake check in
brcmax_tx_status_poll() closes both races.

> +	i =3D q->txout;
> +	brcmax_tx_fill_txd(bx, sta, skb, fifo, i, mpdu_len);
> +	pa =3D dma_map_single(dev, skb->data, skb->len, DMA_TO_DEVICE);
> +	if (dma_mapping_error(dev, pa) || upper_32_bits(pa)) {
> +		if (!dma_mapping_error(dev, pa))
> +			dma_unmap_single(dev, pa, skb->len, DMA_TO_DEVICE);
> +		spin_unlock_irqrestore(&tx->lock, flags);
> +		goto drop;
> +	}

[Severity: Low]
If dma_map_single() fails for an A-MPDU frame, doesn't q->last_seq and
q->epoch stay updated for a dropped frame?

brcmax_tx_fill_txd() updates q->epoch, q->last_ampdu, q->last_key, and
q->last_seq before DMA mapping succeeds.  If the frame is dropped on
mapping failure, the next A-MPDU frame with seq + 1 matches
q->last_seq + 1 and reuses the same hardware epoch across the sequence
gap instead of starting a new aggregate.

[ ... ]

> +	dd->ctrl2 =3D cpu_to_le32(FIELD_PREP(D64_CTRL2_BC, skb->len));
> +	dd->addrlo =3D cpu_to_le32(lower_32_bits(pa));
> +	dd->addrhi =3D 0;
> +
> +	c2 =3D FIELD_PREP(AQM2_LEN, mpdu_len) | AQM2_LONGHDR;

[Severity: Low]
Should brcmax_tx_frame() reject frames that exceed AQM2_LEN or
D64_CTRL2_BC?

Monitor interfaces have no upper MTU cap in mac80211, so an injected
frame larger than 16383 bytes reaches here and FIELD_PREP silently masks
AQM2_LEN to 14 bits (and D64_CTRL2_BC to 15 bits), feeding mismatched
lengths to DMA, AQM, and the ucode.

[ ... ]

> +drop:
> +	bx->txdrop++;

[Severity: Low]
Can concurrent TX drops on multiple CPUs race on bx->txdrop?

brcmax_tx_frame() jumps to drop without holding tx->lock, and bx->txdrop
is a plain u64, which is a non-atomic two-word read-modify-write on
32-bit ARM.  Using atomic64_t or updating it under tx->lock would prevent
lost updates and torn reads in debugfs.

> +	ieee80211_free_txskb(bx->hw, skb);

[Severity: Medium]
Does this pass skb to ieee80211_free_txskb() with BRCMAX_TXHDR still
pushed?

On the ring-full and DMA-mapping drop paths, skb_push(skb, BRCMAX_TXHDR)
has already run (leaving 36 uninitialized headroom bytes on the ring-full
path), and brcmax_tx_flush() likewise frees queued SKBs without pulling
BRCMAX_TXHDR.  ieee80211_free_txskb() -> ieee80211_report_used_skb() ->
ieee80211_report_ack_skb() expects skb->data to point at the 802.11
header, so nl80211 TX frames end up reading uninitialized headroom or
driver TX header bytes as struct ieee80211_mgmt.

[ ... ]

> +			info->flags |=3D IEEE80211_TX_STAT_AMPDU;
> +			info->status.ampdu_len =3D n;
> +			info->status.ampdu_ack_len =3D acked;
> +			last =3D 0;
> +			for (i =3D 0; i < BRCMAX_NRATES &&
> +			     info->status.rates[i].idx >=3D 0; i++)
> +				if (brcmax_txs_tx(p1, i))
> +					last =3D i;
> +			for (i =3D 0; i <=3D last; i++) {
> +				cnt =3D brcmax_txs_tx(p1, i);
> +				info->status.rates[i].count =3D
> +					max(DIV_ROUND_UP(cnt, n), 1U);
> +			}

[Severity: Medium]
Do suppressed A-MPDUs fabricate failed transmission attempts in
minstrel_ht?

When TXS_SUPR is set, bitmap is cleared to 0, yet k =3D=3D 0 still sets
IEEE80211_TX_STAT_AMPDU, initializes last =3D 0, and clamps rates[0].count
to at least 1 even when all per-block TX counts are 0, adding n failed
attempts for an aggregate that was never transmitted.  Similarly, the
fixed-rate branch in brcmax_tx_done() forces rates[0].count to 1 on
suppressed frames with tries =3D=3D 0.

[ ... ]

> +	q =3D &tx->q[fifo];
> +	i =3D q->txin;
> +	skb =3D q->skb[i];
> +	if (!skb || FIELD_GET(TXS_FID_SEQ, fid) !=3D i) {
> +		tx->bad_status++;
> +		spin_unlock_irqrestore(&tx->lock, flags);
> +		return;
> +	}

[Severity: Medium]
If a single TX status is missed or arrives out of sequence, doesn't this
permanently wedge the FIFO?

Because brcmax_tx_frame() leaves one ring slot free, q->txout can never
wrap back to q->txin once a status for q->txin is lost (for instance
after a TX status FIFO overflow).  Every subsequent valid status on that
FIFO then fails TXS_FID_SEQ !=3D i and is discarded, leaking the remaining
in-flight SKBs and DMA mappings until brcmax_tx_flush().

[ ... ]

> +	if (fixed) {
> +		info->status.rates[0].idx =3D 0;
> +		info->status.rates[0].count =3D max(tries, 1U);
> +		info->status.rates[1].idx =3D -1;
> +	} else {

[Severity: Medium]
Should this also clear info->status.rates[0].flags when reporting a
fixed-rate transmission?

ieee80211_tx_info_clear_status() preserves rates[0].flags from
info->control.rates.  When a frame falls back to fixed rate entry 63
(legacy 1M CCK or 6M OFDM), leaving stale HT/VHT/width/SGI flags in
rates[0].flags makes mac80211 and minstrel_ht misattribute the frame to
HT MCS0 or VHT MCS0 NSS1.

[ ... ]

> +	if (!FIELD_GET(TXS_SUPR, w0) &&
> +	    (w0 & TXS_ACK || info->flags & IEEE80211_TX_CTL_NO_ACK))
> +		info->flags |=3D IEEE80211_TX_STAT_ACK;

[Severity: Low]
Should IEEE80211_TX_CTL_NO_ACK frames set
IEEE80211_TX_STAT_NOACK_TRANSMITTED instead of IEEE80211_TX_STAT_ACK?

mac80211 distinguishes the two flags in __ieee80211_tx_status(), so
setting IEEE80211_TX_STAT_ACK on an unacknowledged frame falsely triggers
ieee80211_frame_acked() and reports acked=3Dtrue to cfg80211 TX status
consumers.

[ ... ]

> +	for (n =3D 0; n < TXS_MAX; n++) {
> +		p1[0] =3D brcmax_r32(bx, D11_TXSTATUS);
> +		if (p1[0] =3D=3D ~0U || !(p1[0] & TXS_VALID))
> +			break;

[Severity: High]
Can stopping at TXS_MAX leave unread TX statuses stranded in
D11_TXSTATUS?

brcmax_isr() acknowledges MI_TFS before scheduling NAPI, and
brcmax_napi_poll() completes NAPI and unmasks interrupts based solely on
the RX budget from brcmax_dma_rx_poll().  During TX-heavy workloads with
low RX traffic where more than 64 statuses accumulate (including skipped
TXS_INTERM entries), unread statuses remain in D11_TXSTATUS with no
pending interrupt, stalling SKB reclamation and stopped TX queues.
Returning whether TXS_MAX was hit so brcmax_napi_poll() keeps NAPI
scheduled would drain the FIFO.

[ ... ]

> +	for (f =3D 0; f < BRCMAX_NFIFO; f++)
> +		if (brcmax_tx_pending(&bx->tx.q[f]) < BRCMAX_NTXD / 2)
> +			ieee80211_wake_queue(bx->hw, BRCMAX_NFIFO - 1 - f);

[Severity: Medium]
Does calling ieee80211_wake_queue() for all four AC queues on every NAPI
poll cause unnecessary lock contention?

ieee80211_wake_queue() unconditionally acquires mac80211's global
queue_stop_reason_lock with IRQs disabled before checking whether the
queue is actually stopped.  Tracking per-queue stopped state in struct
brcmax_txq under bx->tx.lock would avoid four cross-CPU spinlock
acquisitions on every steady-state NAPI poll.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213113411.2139=
181-1-wafgo01@gmail.com?part=3D23
