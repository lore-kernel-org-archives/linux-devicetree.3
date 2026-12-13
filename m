Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797163242;
	b=qGnOPHV4YrTGjsUPCqL3MaNkXATeJtPmx3SI3l+qm8/NB7FSgGNvfd3eBWio+kqbYC3d
	 YRpiotRZbv+J2CyY2isbfwLhOm5Ob2TgMCceXGeJlibSDAduy1tBFjbu1N1M3LFGaqidZ
	 lPAzf04gqfXmaFUg8OzTShA3jowevr0RU41217pqgbJRzfr9g5u4Usj/QRBLSfkvfpJGA
	 wPU1yMmaHil1DrvY5ulb1vUqGJqMgc3ao9JHZRduYftqhd9gdRunQKk7xBcaUzHc+J/OB
	 wTf+oPlra/u/XGCO/mTB3he3gdCBpzlX6n+r8/qMTVub4swjyIVzT7ow9tywdBQsXoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797163242;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nbtgzEE3cmDGmMqpfNLxvAKu3+j/R5n3nkBUBH9hE1o=;
	b=GCUDp9XY0d2uh0nryDwXyyGVQjXtd8vLUsU0OCP15CVorQdcTgrcyPeSAufmxCoZVaLp
	 5Qs+V1bJx0rapy9gzLDtadmJ7IcgCsbZ7RbONfiTT783/ZsoB89OBXV3d6jVzo5rfFDEz
	 wrfuyFXvtqMtNjl8MIlxjgM0+2+OeOHr0v1yau0isyMjDHRECj7GuTiOl0E2fE66V3hfM
	 KfCs6qcA0cpTUTqI4e6DLYzp5dd7JIfWyFKMa8FSWF+uHY2w8zqFCgAsS+dInGa+9SiO+
	 KF465GQq/owtXbZiwrhoB0qWXkqZbI5sGTGiN0+tI0+HkVcE0vmazhNCVOccghMx01Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ixrribgs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47D56606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 12:00:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ixrribgs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF58E1F01562;
	Sun, 13 Dec 2026 12:00:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797163241;
	bh=nbtgzEE3cmDGmMqpfNLxvAKu3+j/R5n3nkBUBH9hE1o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ixrribgsE2aikdWk3B5ZsAOV6kSgmOoXIU7tH5sbokKoxZjSIXlQz+W52Y69yEKN1
	 rZcH9/J7N5icCTrwiIOPcAzoI288MetH0pIGTExY2/Alme9VOqNY+Fsv8XNzlrHtCb
	 qYQbiK78sshzLsoqKU39GT8cOd6xKAI4uKYPXY7/tYTO5UQb8MkbSGz9oj4BFvq6IK
	 4NVO/ZnoA+V/I7YapaARjx+XCheqOEC4pRmHjiV1Cx2uDsk+7AnNnmphAJniyleiB6
	 HNCKPH6qPQio8g5YdAfNdvI6o/glh23g2F2uNr15NFDwsaUO/wk6DjZduugFZ1hkJJ
	 iPNH/iukuIVYA==
Message-ID: <sashiko-outbox-266751@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 22/25] wifi: brcmax: add MAC control, beacons and
 keys
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213113411.2139181-23-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
 <20261213113411.2139181-23-wafgo01@gmail.com>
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
Date: Sun, 13 Dec 2026 12:00:41 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] wifi: brcmax: station index truncated in 3-bit LE_KEY_STA in
  brcmax_set_key()
- [Medium] wifi: brcmax: use ieee80211_beacon_get_template() in
  brcmax_bcn_write()
- [Medium] wifi: brcmax: stale MBSS SHM beacon slots not cleared on
  stop/start
- [Medium] wifi: brcmax: inconsistent TSF timers and bcn_on on
  brcmax_bcn_start() error
- [Medium] wifi: brcmax: missing hardware key rollback on
  brcmax_set_key() error
- [Medium] wifi: brcmax: DTIM and beacon work blocked by sleeping
  bx->lock mutex
- [Medium] wifi: brcmax: MCTL_EN_MAC desync on
  brcmax_mac_suspend()/enable() failure
- [Low] wifi: brcmax: missing MCTL_TBTTHOLD around TSF writes in
  brcmax_bcn_stop()
- [Low] wifi: brcmax: unlocked bx->intmask read in brcmax_mac_suspend()
- [Low] wifi: brcmax: signed left shift overflow of u16 attr in
  brcmax_amt_write()
- [Low] wifi: brcmax: missing BCMA_IOCTL readback flush in
  brcmax_core_reset()
--

commit f43010fa9424a46e996c147071e10d46426c0679
Author: Wadim Mueller <wafgo01@gmail.com>

wifi: brcmax: add MAC control, beacons and keys

This commit adds core reset and MAC bring-up, hardware MBSS beacons with
DTIM multicast support for AP mode, and hardware CCMP key setup for the
brcmax wireless driver.

> diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/beacon.c b/dr=
ivers/net/wireless/broadcom/brcm80211/brcmax/beacon.c
> new file mode 100644
> index 0000000000000..0acc83dbb4ef6
> --- /dev/null
> +++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/beacon.c

[ ... ]

> +/* bx->lock held */
> +int brcmax_bcn_write(struct brcmax *bx, struct ieee80211_vif *vif)
> +{
> +	unsigned int idx =3D brcmax_bcn_idx(vif);
> +	u16 i, tim_off =3D 0, tim_len =3D 0;
> +	u8 plcp[BCN_PLCP_LEN];
> +	u8 ssid_len =3D vif->cfg.ssid_len;
> +	struct sk_buff *skb;
> +	int ret =3D 0;
> +
> +	lockdep_assert_held(&bx->lock);
> +	skb =3D ieee80211_beacon_get_tim(bx->hw, vif, &tim_off, &tim_len, 0);

[Severity: Medium]
Should this call ieee80211_beacon_get_template() instead of
ieee80211_beacon_get_tim()?

Because the ucode transmits the stored beacon template autonomously at
each TBTT, calling ieee80211_beacon_get_tim() violates the mac80211
hardware-beaconing contract: it decrements ps->dtim_count (and any
countdown counters) on every template update rather than per TBTT, and
injects spurious beacon copies into active monitor interfaces via
ieee80211_tx_monitor().

[ ... ]

> +	brcmax_shm_write(bx, OBJADDR_SHM, M_MBSS_IDXMASK, 0xf);
> +	brcmax_shm_write(bx, OBJADDR_SHM, M_TPL_SIZE, BCN_TPL_MAX);
> +	brcmax_shm_write(bx, OBJADDR_SHM, M_MBSS_TPL_END, BCN_TPL_END);
> +	brcmax_shm_write(bx, OBJADDR_SHM,
> +			 M_MBSS_BCMC_FID(brcmax_bcn_idx(vif)), BRCMAX_FID_NONE);

[Severity: Medium]
Can stale MBSS SHM slots remain populated across AP restarts when the AP
MAC address low nibble changes?

M_MBSS_IDXMASK enables all 16 slots, but brcmax_bcn_params() only resets
M_MBSS_BCMC_FID for the current index and never clears M_BCN_LEN across
unused slots, and brcmax_bcn_stop() does not clear M_BCN_LEN(idx) or
reset M_MBSS_BCMC_FID(idx) either.  Stopping an AP and restarting it with
a different MAC low nibble leaves the previous slot's non-zero M_BCN_LEN
and BCMC FID active in SHM alongside the new slot.

[ ... ]

> +	brcmax_bcn_params(bx, vif);
> +	brcmax_shm_write(bx, OBJADDR_SHM, M_DTIM_PERIOD, dtim ?: 1);
> +	ret =3D brcmax_bcn_write(bx, vif);
> +
> +	brcmax_mctrl(bx, MCTL_TBTTHOLD, MCTL_TBTTHOLD);
> +	brcmax_w32(bx, D11_TSF_TIMERLOW, 0);
> +	brcmax_w32(bx, D11_TSF_TIMERHIGH, 0);
> +	brcmax_w32(bx, D11_TSF_CFPREP, bi_us << CFPREP_CBI_SHIFT);
> +	brcmax_w32(bx, D11_TSF_CFPSTART, bi_us);
> +	brcmax_mctrl(bx, MCTL_TBTTHOLD, 0);
> +	bx->bcn_on =3D !ret;
> +	if (enabled) {
> +		int err =3D brcmax_mac_enable(bx);
> +
> +		ret =3D ret ?: err;
> +	}
> +	return ret;
> +}

[Severity: Medium]
Does brcmax_bcn_start() leave the TSF timers and bx->bcn_on out of sync
on error?

If brcmax_bcn_write() fails (for example with -EMSGSIZE on an oversized
beacon), D11_TSF_CFPREP and D11_TSF_CFPSTART are still armed while
bx->bcn_on is set to false, so a later brcmax_bcn_stop() returns early on
!bx->bcn_on without disarming the timers or clearing M_MBSS_NBCN.

Conversely, if brcmax_bcn_write() succeeds and brcmax_mac_enable() fails,
bx->bcn_on and the hardware beacon registers remain armed despite
returning an error.

> +
> +/* bx->lock held */
> +void brcmax_bcn_stop(struct brcmax *bx)
> +{
> +	lockdep_assert_held(&bx->lock);
> +	if (!bx->bcn_on)
> +		return;
> +	bx->bcn_on =3D false;
> +	brcmax_shm_write(bx, OBJADDR_SHM, M_MBSS_NBCN, 0);
> +	brcmax_shm_write(bx, OBJADDR_SHM, M_MBSS_NBCN2, 0);
> +	brcmax_shm_write(bx, OBJADDR_SHM, M_MBSS_BCMC_MAP, 0);
> +	brcmax_w32(bx, D11_TSF_CFPREP, 0x80000000);
> +	brcmax_w32(bx, D11_TSF_CFPSTART, 0x02000000);
> +}

[Severity: Low]
Should these writes to D11_TSF_CFPREP and D11_TSF_CFPSTART be bracketed
with MCTL_TBTTHOLD (with a D11_MACCONTROL readback commit), as in
brcms_c_set_beacon_period()?

brcmax_bcn_stop() runs while the MAC and TSF hardware are live, so
updating the coupled TBTT comparator pair without holding TBTTHOLD can
expose an intermediate comparator state or a spurious MI_DTIM_TBTT
interrupt between the two writes.  brcmax_bcn_start() also omits the
flushing readback after setting MCTL_TBTTHOLD.

> +
> +/* process context: refresh the beacon after a change (TIM) */
> +void brcmax_bcn_work(struct work_struct *work)
> +{
> +	struct brcmax *bx =3D container_of(to_delayed_work(work), struct brcmax,
> +					 bcn_work);
> +
> +	mutex_lock(&bx->lock);
> +	if (bx->vif && bx->bcn_on)
> +		brcmax_bcn_write(bx, bx->vif);
> +	mutex_unlock(&bx->lock);
> +}
> +
> +/*
> + * Process context, queued at the DTIM TBTT: the ucode sends the BCMC fi=
fo
> + * after this DTIM beacon up to the frame ID written here (the vendor do=
es it in
> + * the interrupt; the pre-TBTT time is 5 ms).
> + */
> +void brcmax_bcn_dtim_work(struct work_struct *work)
> +{
> +	struct brcmax *bx =3D container_of(work, struct brcmax, dtim_work);
> +	unsigned int idx;
> +	u16 fid;
> +
> +	mutex_lock(&bx->lock);
> +	if (!bx->vif || !bx->bcn_on)
> +		goto out;
> +	idx =3D brcmax_bcn_idx(bx->vif);
> +	if (brcmax_tx_bcmc_take(bx, &fid)) {
> +		brcmax_shm_write(bx, OBJADDR_SHM, M_MBSS_BCMC_FID(idx), fid);
> +		brcmax_shm_write(bx, OBJADDR_SHM, M_MBSS_BCMC_MAP, BIT(idx));

[Severity: Medium]
Can acquiring the sleeping bx->lock mutex here cause
brcmax_bcn_dtim_work() to miss the 5 ms pre-TBTT window?

brcmax_isr() queues dtim_work on system_highpri_wq, but bx->lock is held
across sleeping waits while beacons are active, including up to 1000 ms in
brcmax_noise_sample() and up to 83 ms in brcmax_mac_suspend() during
station, BA, or key updates.  Blocking on bx->lock causes priority
inversion, delays buffered multicast delivery until a later DTIM interval,
and similarly stalls TIM template refreshes in brcmax_bcn_work().

> diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/key.c b/drive=
rs/net/wireless/broadcom/brcm80211/brcmax/key.c
> new file mode 100644
> index 0000000000000..c0e63cdf4515f
> --- /dev/null
> +++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/key.c

[ ... ]

> +#define LE_KEY_GROUP		0xe000
> +#define LE_KEY_STA		GENMASK(15, 13)

[ ... ]

> +	if (pairwise) {
> +		bs =3D (void *)sta->drv_priv;
> +		idx =3D KEY_GROUP_MAX + bs->sid;
> +		le =3D FIELD_PREP(LE_KEY_STA, idx - KEY_GROUP_MAX);
> +	} else {
> +		idx =3D key->keyidx;
> +		le =3D LE_KEY_GROUP;
> +	}

[Severity: High]
Does FIELD_PREP(LE_KEY_STA, idx - KEY_GROUP_MAX) truncate bs->sid for
stations with sid >=3D 8 and collide with LE_KEY_GROUP?

BRCMAX_NSTA is 32, so brcmax_sta_add() allocates bs->sid in 1..31, while
LE_KEY_STA is only 3 bits wide (GENMASK(15, 13)).  That silently masks
bs->sid to 3 bits, producing 0xe000 (LE_KEY_GROUP) for sid 7, 15, 23, and
31, wrapping to 0 for sid 8, 16, and 24, and aliasing bits 15:13 to lower
station IDs for other sid >=3D 9, corrupting hardware TX link-entry key
metadata once an AP serves 7 or more encrypted stations.

[ ... ]

> +	if (pairwise) {
> +		/* like the vendor driver: no RX match while the key changes */
> +		if (bs->linked)
> +			brcmax_amt_write(bx, bs->sid, sta->addr, 0);
> +		brcmax_key_skl_write(bx, idx, skl);
> +		brcmax_key_tbl_write(bx, idx, skl ? key->key : NULL);
> +		if (bs->linked)
> +			brcmax_amt_write(bx, bs->sid, sta->addr,
> +					 AMT_VALID | AMT_A2);
> +		bs->key_le =3D le;
> +		if (bs->linked)
> +			ret =3D brcmax_sta_link_upd(bx, vif, sta);
> +	} else {
> +		brcmax_key_skl_write(bx, idx, skl);
> +		brcmax_key_tbl_write(bx, idx, skl ? key->key : NULL);
> +		/* a rekey adds the new group key before it removes the old */
> +		if (skl || FIELD_GET(SKL_HWIDX, bx->tx.link63_key) =3D=3D idx)
> +			brcmax_link63_key(bx, le);
> +	}
> +	if (enabled) {
> +		err =3D brcmax_mac_enable(bx);
> +		ret =3D ret ?: err;
> +	}
> +	if (!ret && cmd =3D=3D SET_KEY) {
> +		key->hw_key_idx =3D idx;
> +		key->flags |=3D IEEE80211_KEY_FLAG_GENERATE_IV |
> +			      IEEE80211_KEY_FLAG_SW_MGMT_TX;
> +	}
> +	return ret;
> +}

[Severity: Medium]
If brcmax_sta_link_upd() or brcmax_mac_enable() fails on SET_KEY, should
brcmax_set_key() roll back the hardware key table, SKL slot, and
bs->key_le / link63_key?

When SET_KEY returns a non-zero error, ieee80211_key_enable_hw_accel()
does not set KEY_FLAG_UPLOADED_TO_HARDWARE and falls back to software
CCMP, so mac80211 will never call DISABLE_KEY on revocation or rekey.
Without rollback, the secret key bytes remain in hardware memory, the
armed SKL slot keeps hardware RX decryption active on a key mac80211
treats as software-only, and bs->key_le or bx->tx.link63_key retains
stale state.

> diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/mac.c b/drive=
rs/net/wireless/broadcom/brcm80211/brcmax/mac.c
> new file mode 100644
> index 0000000000000..c61f28b41803c
> --- /dev/null
> +++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/mac.c

[ ... ]

> +void brcmax_amt_write(struct brcmax *bx, unsigned int idx, const u8 *add=
r,
> +		      u16 attr)
> +{
> +	brcmax_w32(bx, D11_OBJADDR, OBJADDR_AMT | (idx * 2));
> +	brcmax_r32(bx, D11_OBJADDR);
> +	brcmax_w32(bx, D11_OBJDATA, get_unaligned_le32(addr));
> +	brcmax_w32(bx, D11_OBJADDR, OBJADDR_AMT | (idx * 2 + 1));
> +	brcmax_r32(bx, D11_OBJADDR);
> +	brcmax_w32(bx, D11_OBJDATA, get_unaligned_le16(addr + 4) | attr << 16);
> +}

[Severity: Low]
Does attr << 16 trigger signed shift overflow when AMT_VALID (BIT(15)) is
set?

u16 attr promotes to signed int before shifting left by 16 into bit 31,
which triggers CONFIG_UBSAN_SHIFT on every valid AMT entry write.  Casting
to (u32)attr << 16 avoids the undefined behavior.

[ ... ]

> +int brcmax_mac_suspend(struct brcmax *bx)
> +{
> +	u32 v;
> +	int ret;
> +
> +	lockdep_assert_held(&bx->lock);
> +	reinit_completion(&bx->suspended);
> +	brcmax_mctrl(bx, MCTL_EN_MAC, 0);
> +	if (bx->intmask & MI_MACSSPNDD)

[Severity: Low]
Is this unmarked read of bx->intmask a data race with brcmax_isr()?

CPU0 (process)                    CPU1 (<hardirq>)
brcmax_mac_suspend()              brcmax_isr()
  mutex_lock(&bx->lock)             spin_lock(&bx->irq_lock)
  if (bx->intmask & MI_MACSSPNDD)   bx->intmask &=3D ~MI_GP0  <-- data race

brcmax_mac_suspend() holds only bx->lock while brcmax_isr() updates
bx->intmask under bx->irq_lock, so KCSAN can report a data race when
MI_GP0 fires during a suspend.  Reading bx->intmask under bx->irq_lock
(or using READ_ONCE()/WRITE_ONCE() consistently) avoids the race.

> +		ret =3D wait_for_completion_timeout(&bx->suspended,
> +						  msecs_to_jiffies(83)) ?
> +		      0 : -ETIMEDOUT;
> +	else
> +		ret =3D read_poll_timeout(brcmax_r32, v, v & MI_MACSSPNDD, 10,
> +					83000, false, bx, D11_MACINTSTATUS);
> +	if (ret)
> +		dev_err(&bx->core->dev, "MAC suspend timed out, pc %#x\n",
> +			brcmax_r16(bx, D11_PSM_PC));
> +	return ret;
> +}

[Severity: Medium]
Can a timeout in brcmax_mac_suspend() leave MCTL_EN_MAC permanently
desynchronized in bx->maccontrol?

brcmax_mac_suspend() clears MCTL_EN_MAC before waiting for MI_MACSSPNDD,
and leaves it cleared when returning -ETIMEDOUT.  Because every runtime
caller checks bx->maccontrol & MCTL_EN_MAC to decide whether to suspend
and re-enable the MAC, a suspend timeout either leaves the radio wedged
suspended if the MAC finishes suspending late, or causes later callers to
mutate live registers without suspending (and brcmax_hw_down() to skip
suspending before DMA teardown).

Symmetrically, brcmax_mac_enable() leaves MCTL_EN_MAC set in
bx->maccontrol and hardware when it fails to reach DBGST_ACTIVE.

[ ... ]

> +	brcmax_cflags(bx, 0x8ce, SICF_FGC | SICF_PCLKE | SICF_PRST |
> +		      SICF_BW20 * (bx->bw + 1));
> +	udelay(2);
> +	brcmax_cflags(bx, 0x300, 0x100);
> +	brcmax_cflags(bx, SICF_PRST, 0);
> +	udelay(1);
> +	brcmax_cflags(bx, SICF_FGC | SICF_PCLKE, 0);
> +	udelay(1);
> +	brcmax_cflags(bx, SICF_PCLKE, SICF_PCLKE);
> +	udelay(1);

[Severity: Low]
Does brcmax_core_reset() need a BCMA_IOCTL readback flush in
brcmax_cflags() before these udelay() waits?

brcmax_cflags() issues a posted bcma_awrite32() without a trailing
bcma_aread32(), so the write may stay buffered across the 1-2 us reset
and clock-gating hold times instead of reaching the wrapper first (unlike
bcma_core_enable_wrap() in drivers/bcma/core.c, which reads BCMA_IOCTL
back before each udelay(1)).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213113411.2139=
181-1-wafgo01@gmail.com?part=3D22
