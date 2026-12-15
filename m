Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377933;
	b=mVOIIARyNxnI+xVeTTltW52hdHqTGXUiJs4xlP5ZeExVehYFz56RDU/zG51WkCKjLPST
	 WyXQVROfrbQn8RyHUg8czCfyFYggkEEiKMSM1GXiIWqK4xTCg57w3ov62e8KjoIW5ZDQZ
	 CX/28DGVeZV1qd2UZIh2NNKkbYLzzJ8vk2YUU6tVlCTgaNlpaluXumr3P0wGg+4bQTZA3
	 emseFtMyCjUgraMWZmAMtBK0u1Hh4dgs0pk4NjvUE6Paa/pJS7XBQxPsbLj9lTISV+bYq
	 Za3o8H3UpgjOQ7ybljkNDdMZJH+GLoTANSfEjKlMVN9UKJ64mgtuvu+HHWe5MDNdwHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377933;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bLPe4LL+DlRtTLB8MGAHIMrV5pYG4Z41SJj/q5oliPY=;
	b=l3g4f1UNDQH/qB7jSbJPv4Q5NmLe6Gea5zUGEmrSFk6bonxuHBCmZlDXKW62zKDr71Nc
	 ns45ncIm1kgVNwil9BhbhtqCz2AyHzw/Lt3eJfXF7ZL1YHa01Qw+d/ZENKrrmVhomiBiC
	 EdyCS26LnG78QJtbv9QcqlBacXLiSsTTWxI2Tud7t93BzGAqn1Ih0s/HW5AYN3yzj99N4
	 r4MjHlGaIewbyWvrifYvjDYXrORSZ1ETkxki0w9iHbFqmYAWq5yv+n5dR1cuVb1O59swG
	 xu+Lwt6w3rzVEnUPUmPKwXdF/VaQG1sLaBkQrO4f7uKBakJXcgs+5uXblvQzlnyP5wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cqo97FRr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19DD6606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 23:38:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cqo97FRr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C182D1F00936;
	Tue, 15 Dec 2026 23:38:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797377933;
	bh=bLPe4LL+DlRtTLB8MGAHIMrV5pYG4Z41SJj/q5oliPY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cqo97FRrvQXcuoxpQSmwUmVPQlrEiXEnhll78XmHztIdde4hqcV2+JGMRgpoezFr2
	 D9GBJinDW29pv9tVBLdSdG2cX2OBGD/H+MeglBbVY+wr3qRXl7EYpWusMfQTrAaj/d
	 9loKVgve+B1OiINAqSIA9SMGCikjKjUUqkjKrRIg3Beq4XF3QTADPn6DX8jVl/+ZNh
	 7eIGcZJQ+Y9odGJaDaJ1buYvVLzlhrzKuUf+snJ2veJ6Jk/uhj8XzB+1q6qwFjGtvy
	 6hxu5TGRqPhg8VYoz5YMnWT8KZbUTjW0S5+p37MlD9TPMSMyDDmt07IA1wEml5rfFZ
	 onyZG6MqPiDrQ==
Message-ID: <sashiko-outbox-271615@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v14 07/15] net: ethernet: oa_tc6: Support for
 hardware timestamp
Reply-To: sashiko-reviews@lists.linux.dev
To: "Selvamani Rajagopal" <Selvamani.Rajagopal@onsemi.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-s2500-mac-phy-support-v14-7-75475944266b@onsemi.com>
References: <20261214-s2500-mac-phy-support-v14-0-75475944266b@onsemi.com>
 <20261214-s2500-mac-phy-support-v14-7-75475944266b@onsemi.com>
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
Date: Tue, 15 Dec 2026 23:38:52 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] net: oa_tc6: unreclaimed TTSC bits wedge TX timestamping and
  TX_OFF
- [Medium] net: oa_tc6: per-chunk 14-reg SPI reads on EXST bursts in
  threaded IRQ
- [Medium] net: oa_tc6: unsynchronized ERR_PTR publication in
  oa_tc6_ptp_register()
- [Medium] net: oa_tc6: race and dangling ptp_clock in
  oa_tc6_ptp_unregister()
- [Medium] net: oa_tc6: early return skips INT_MASK0 restore on CONFIG0
  rollback error
- [Low] net: oa_tc6: commit message omits dropping waiting TX skb on
  NETDEV_DOWN
- [Low] net: oa_tc6: plain writes to ts_cfg_req race with READ_ONCE()
--

commit d85183b6ea3df633da66405784ad3970e9e38f43
Author: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>

net: ethernet: oa_tc6: Support for hardware timestamp

This commit adds hardware timestamping and PTP clock registration support to
the OPEN Alliance TC6 MAC-PHY framework, including RX/TX timestamp handling,
ethtool timestamp info and stats helpers, and threaded-IRQ-driven hwtstamp
configuration.

> A netdevice notifier registered in oa_tc6_init() releases the skbs
> waiting for a TX timestamp when the interface goes down.

[Severity: Low]
Does this commit message omit that oa_tc6_netdev_event() also drops any
queued normal TX skb (waiting_tx_skb) and increments netdev->stats.tx_dropp=
ed
on NETDEV_DOWN?

Because tc6->netdev_nb is registered unconditionally in oa_tc6_init(), this
behavioral change affects all OA TC6 drivers, including those without a PTP
clock.  It is currently noted only in the v13 changelog below the ---
separator.

> diff --git a/drivers/net/ethernet/oa_tc6/oa_tc6_main.c b/drivers/net/ethe=
rnet/oa_tc6/oa_tc6_main.c
> index 341d13c97f91f..3bb274d0f647d 100644
> --- a/drivers/net/ethernet/oa_tc6/oa_tc6_main.c
> +++ b/drivers/net/ethernet/oa_tc6/oa_tc6_main.c

[ ... ]

> +/* Pause new timestamp requests while an off request is pending. */
> +static void oa_tc6_req_tx_hwtstamp(struct oa_tc6 *tc6, struct sk_buff *s=
kb)
> +{
> +	u8 tsc;
> +
> +	lockdep_assert_held(&tc6->tx_skb_lock);
> +
> +	if (!skb || !(skb_shinfo(skb)->tx_flags & SKBTX_HW_TSTAMP))
> +		return;
> +
> +	if (tc6->ts_cfg.tx_type !=3D HWTSTAMP_TX_ON ||
> +	    (tc6->ts_cfg_req &&
> +	     tc6->ts_cfg_new.tx_type !=3D HWTSTAMP_TX_ON))
> +		return;
> +
> +	tsc =3D tc6->ttsc_current_id;
> +	if ((tc6->ttsc_pending | tc6->ttsc_held) &
> +	    BIT(tsc - OA_TC6_TTSCA_REG_ID)) {
> +		tc6->tx_hwtstamp_err++;
> +		return;
> +	}
> +
> +	tc6->ttsc_pending |=3D BIT(tsc - OA_TC6_TTSCA_REG_ID);
> +	tc6->ttsc_current_id =3D oa_tc6_next_tsc(tsc);

[Severity: Medium]
As reported by Willem de Bruijn on v13 [1], what frees a capture register
bit in tc6->ttsc_pending or tc6->ttsc_held if the MAC-PHY never raises its
STATUS0 TTSCAx event?

On interface down, ndo_stop() (for example lan865x_net_close()) disables the
PHY and MAC TX before NETDEV_DOWN invokes oa_tc6_netdev_event().  Any
buffered timestamped frame will never complete on the wire, yet
oa_tc6_cleanup_tx_tstamp_skbs(tc6, true) latches its bit into tc6->ttsc_held
with no timeout or reset path.  A MAC TX abort on a half-duplex link can
similarly leave a bit permanently set in tc6->ttsc_pending.

Because oa_tc6_req_tx_hwtstamp() only checks tc6->ttsc_current_id without
advancing or probing the other two capture registers, one stuck bit wedges
all subsequent TX timestamp requests.  It also causes
oa_tc6_hwtstamp_req_process() to refuse HWTSTAMP_TX_OFF so
oa_tc6_hwtstamp_set() permanently fails with -ETIMEDOUT, pins unacknowledged
skbs on tc6->ttsc_skb_list, and leaves a bit stuck in tc6->ttsc_held if
oa_tc6_cleanup_ongoing_tx_skb() later drops ongoing_tx_skb (which clears
only tc6->ttsc_pending).

[ ... ]

> @@ -685,15 +952,25 @@ static void oa_tc6_disable_traffic(struct oa_tc6 *t=
c6)
> =20
>  static int oa_tc6_process_extended_status(struct oa_tc6 *tc6)
>  {
> +	u32 regs[OA_TC6_STATUS0_TTSC_REG_COUNT];
> +	bool ts_valid =3D !!tc6->ptp_clock;
>  	u32 value;
>  	int ret;
> =20
> -	ret =3D oa_tc6_read_register(tc6, OA_TC6_REG_STATUS0, &value);
> +	/* Only STATUS0 is read without a PTP clock. With a PTP clock, the
> +	 * registers up to TTSCC_LOW are read in the same transaction. That
> +	 * is cheaper than a second SPI transaction when a capture is pending,
> +	 * and costs extra register reads otherwise.
> +	 */
> +	ret =3D oa_tc6_read_registers(tc6, OA_TC6_REG_STATUS0, regs,
> +				    ts_valid ?
> +				    OA_TC6_STATUS0_TTSC_REG_COUNT : 1);

[Severity: Medium]
Can this trigger redundant 14-register SPI control reads for every remaining
chunk in a multi-chunk burst?

oa_tc6_process_spi_data_rx_buf() calls oa_tc6_process_rx_chunk_footer() ->
oa_tc6_process_extended_status() for each chunk whose already-received
footer has EXST set.  Because the MAC-PHY keeps EXST set in every remaining
chunk footer of an in-flight SPI data transfer until STATUS0 is cleared
afterward, a single TX timestamp capture causes the first matching chunk to
read 14 registers and clear STATUS0, and every subsequent chunk in the same
buffer to perform another synchronous 14-register spi_sync() read just to
see regs[0] =3D=3D 0.

Gating on !!tc6->ptp_clock also incurs the 14-register read on RX buffer
overflows when TX timestamping is disabled.  Tracking whether STATUS0 was
already cleared during the current oa_tc6_process_spi_data_rx_buf() pass and
only reading TTSC registers when TX timestamping is active or pending would
avoid the redundant SPI traffic.

> diff --git a/drivers/net/ethernet/oa_tc6/oa_tc6_ptp.c b/drivers/net/ether=
net/oa_tc6/oa_tc6_ptp.c
> new file mode 100644
> index 0000000000000..6b6f2205a0617
> --- /dev/null
> +++ b/drivers/net/ethernet/oa_tc6/oa_tc6_ptp.c

[ ... ]

> +	tc6->ptp_clock =3D ptp_clock_register(info, &tc6->spi->dev);
> +	if (IS_ERR(tc6->ptp_clock)) {
> +		ret =3D PTR_ERR(tc6->ptp_clock);
> +		tc6->ptp_clock =3D NULL;
> +		dev_err(&tc6->spi->dev, "Registration of %s failed\n",
> +			info->name);
> +		return ret;
> +	}

[Severity: Medium]
Can this expose a transient ERR_PTR in tc6->ptp_clock to the threaded IRQ
handler?

oa_tc6_init() requests and wakes the threaded IRQ before returning tc6, so
the IRQ thread can already be running when oa_tc6_ptp_register() is called:

CPU0                            CPU1 (IRQ thread)
oa_tc6_init()
  devm_request_threaded_irq()
  irq_wake_thread()
oa_tc6_ptp_register()
  tc6->ptp_clock =3D ERR_PTR(...)
                                oa_tc6_process_extended_status()
                                  ts_valid =3D !!tc6->ptp_clock; <-- true
  if (IS_ERR(tc6->ptp_clock))
    tc6->ptp_clock =3D NULL;

Storing the return value of ptp_clock_register() in a local variable,
checking IS_ERR() before publishing with WRITE_ONCE(), and pairing with
READ_ONCE() in oa_tc6_process_extended_status() avoids both the transient
ERR_PTR and the data race.  Documenting that oa_tc6_ptp_register() must be
called before register_netdev() would also prevent a caller from exposing
tc6->ptp_clock to oa_tc6_get_ts_info() prematurely.

[ ... ]

> +void oa_tc6_ptp_unregister(struct oa_tc6 *tc6)
> +{
> +	if (tc6->ptp_clock) {
> +		ptp_clock_unregister(tc6->ptp_clock);
> +		tc6->ptp_clock =3D NULL;
> +	}
> +}

[Severity: Medium]
Does calling ptp_clock_unregister() before clearing tc6->ptp_clock leave a
dangling pointer visible to the active threaded IRQ handler?

The threaded IRQ stays enabled until oa_tc6_exit() calls disable_irq():

CPU0                           CPU1 (IRQ thread)
oa_tc6_ptp_unregister()
  ptp_clock_unregister(...)
                               oa_tc6_process_extended_status()
                                 ts_valid =3D !!tc6->ptp_clock;
                                   <-- dangling pointer / data race
  tc6->ptp_clock =3D NULL;
oa_tc6_exit()
  disable_irq(...)

Detaching tc6->ptp_clock into a local variable and clearing it with
WRITE_ONCE(tc6->ptp_clock, NULL) before calling ptp_clock_unregister()
avoids the data race and dangling pointer window.  Documenting the required
teardown ordering relative to unregister_netdev() would also prevent
oa_tc6_get_ts_info() from calling ptp_clock_index() on a freed clock.

> diff --git a/drivers/net/ethernet/oa_tc6/oa_tc6_tstamp.c b/drivers/net/et=
hernet/oa_tc6/oa_tc6_tstamp.c
> new file mode 100644
> index 0000000000000..8ad9767df87e1
> --- /dev/null
> +++ b/drivers/net/ethernet/oa_tc6/oa_tc6_tstamp.c

[ ... ]

> +	ret =3D oa_tc6_write_register(tc6, OA_TC6_REG_INT_MASK0, irqm);
> +	if (!ret) {
> +		ret =3D oa_tc6_write_register(tc6, OA_TC6_REG_CONFIG0, cfg0);
> +		if (!ret) {
> +			spin_lock_bh(&tc6->tx_skb_lock);
> +			tc6->ts_cfg =3D *ts_cfg;
> +			spin_unlock_bh(&tc6->tx_skb_lock);
> +
> +			return 0;
> +		}
> +
> +		dev_err(&tc6->spi->dev, "Failed to write CONFIG0\n");
> +
> +		cfg0 =3D regs[OA_TC6_CFG0_VAL_OFFSET];
> +		restore_ret =3D oa_tc6_write_register(tc6, OA_TC6_REG_CONFIG0,
> +						    cfg0);
> +		if (restore_ret) {
> +			dev_err(&tc6->spi->dev,
> +				"Failed to restore CONFIG0: %d\n",
> +				restore_ret);
> +			return ret;
> +		}
> +	} else {
> +		dev_err(&tc6->spi->dev, "Failed to write INT_MASK0\n");
> +	}
> +
> +	irqm =3D regs[OA_TC6_IRQM_VAL_OFFSET];
> +	restore_ret =3D oa_tc6_write_register(tc6, OA_TC6_REG_INT_MASK0,
> +					    irqm);

[Severity: Medium]
Does this early return skip restoring OA_TC6_REG_INT_MASK0 when the CONFIG0
restore fails?

OA_TC6_REG_INT_MASK0 was already modified before the CONFIG0 write failed,
so returning here leaves the hardware TTSC interrupt mask out of sync with
tc6->ts_cfg.  Dropping the early return lets it fall through to attempt the
INT_MASK0 restore as well.

[ ... ]

> +	tc6->ts_cfg_new =3D *ts_cfg;
> +	tc6->ts_cfg_req =3D true;
> +	spin_unlock_bh(&tc6->tx_skb_lock);
> +	irq_wake_thread(tc6->spi->irq, tc6);
> +
> +	if (!wait_for_completion_timeout(&tc6->ts_cfg_done, wait)) {
> +		spin_lock_bh(&tc6->tx_skb_lock);
> +		if (tc6->ts_cfg_req) {
> +			tc6->ts_cfg_req =3D false;

[Severity: Low]
Should the writes to tc6->ts_cfg_req use WRITE_ONCE()?

oa_tc6_hwtstamp_req_process() reads tc6->ts_cfg_req locklessly via
READ_ONCE(), so plain stores under tc6->tx_skb_lock here (and in
oa_tc6_hwtstamp_req_process() and oa_tc6_hwtstamp_req_abort()) are a data
race under KCSAN.

[1] https://lore.kernel.org/r/willemb.175d27d088f61@google.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-s2500-mac-=
phy-support-v14-0-75475944266b@onsemi.com?part=3D7
