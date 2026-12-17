Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479140;
	b=zKUq8p2FJ+5aF6RF/V5510lEQd3AhxBaHUuRD7cA2Ck/+2ZK/jHg+gCi+IQZoOS3cO7z
	 qehmCAwf1Beb6PAGv/1ruMxFRgXZtogACfWFrlNV9ux3cwNYscFuuLus+n65X2t6uT8Yt
	 TgPEJP4hzi1P08wiYDoEMII12NJQSccLDlD50ekoqrF4Ze/BBSN37b86cKCiR2AxPAMJV
	 xIa8Xh3TWFwM3qMujdMZYbRpfMxEIPqVi918vFm066xHjq9fgH1f9pQn6lPrAHJY++GZP
	 6uDs7toFxwl4TXdnvlA/cIugF9MzAwRUJFmKx0lFuQNMQP+1KQ/+nYn9VNJ2Yl70/0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479140;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TpKwC68EURkxVRbXAid4TLEMob/x8B9pu92EVcmQfjY=;
	b=fCGHKgaL2EDkV/Hz21Ol6oFBRQdiJaG8Ihdrm7czDRF5s9WKyrosFDdimk8p22NbIYC+
	 eiuKu86PV6GiWUFRPdbHFqb2ubVxalTmPHtA7lje8ZYZ6EVua755w2EZYubry0NY0T/Od
	 4uMKkp+8E5/+ZerJk6uRdT0VoYWuE3XphEtUz815p9YhJof32JX3r483R+cGd3jh/44Lm
	 iTlWZm6juUI793aHgRF+G9ikAoMAcJEyRK2VVzJeAn20nRiS9ICt7pI/dzpk76yBhBIvX
	 ivVI5a5PWEn0kN9Oq31X7qJM4v6MaIbJYHmqqW8iQ0P6kOZtaBd+QncmDA4/+OX00nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mkteDTME;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48F1F606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:45:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mkteDTME
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89EA41F00936;
	Thu, 17 Dec 2026 03:45:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797479139;
	bh=TpKwC68EURkxVRbXAid4TLEMob/x8B9pu92EVcmQfjY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mkteDTME97Rf57qJo6RiGuWUxmBSLgKl4xtaPAReqd43QRGE4JMYUR7/TNrPTsOD3
	 UNfoeViCFl5YgRoNRZn1BeOCTJTJEVlOlaTvPRH4FEc25dvaqqxugV36fmR06tAWg+
	 XTc6Mpbs567ff5xdg74+PE7Mlu/M9hMgZLZPk23VoYriv+FFu32p8gWyy0pCDcfAAN
	 0JNR3NO8YvbXB89QzwEDMBkfnQlLadFiJOjNbDHEx7EaXdsQKEyzLFC3jmjIU7DD9n
	 iOE/L5YYoIDjSnemT9LEv9RIO7v4OvzOXSnsFPU+zrolSTdKgplz8ex4Z5Qhru30dY
	 sR2EJMNS+WIAQ==
Message-ID: <sashiko-outbox-274419@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH wireless-next v6 3/3] wifi: aic: Add the AIC8800D80 and
 D80N FullMAC driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yanli Yang" <yanli.yang@bedmex.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <fb5b4d91ba3d889743631c34e1a3bb9a75c2bc51.1797474519.git.yanli.yang@bedmex.com>
References: <cover.1797474519.git.yanli.yang@bedmex.com>
 <fb5b4d91ba3d889743631c34e1a3bb9a75c2bc51.1797474519.git.yanli.yang@bedmex.com>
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
Date: Thu, 17 Dec 2026 03:45:39 +0000

Thank you for your contribution! Sashiko AI review found 51 potential
issues to consider:
- [High] wifi: aic: probe fails and SDIO activity rejects all work when
  PM_SLEEP=3Dn
- [High] wifi: aic: incomplete TXQ, roc_elem, and connection teardown in
  aicwf_close()
- [High] wifi: aic: UAF of aicwf_vif after aicwf_cfg80211_del_iface()
- [High] wifi: aic: recursive wiphy_lock deadlock in
  aicwf_reg_notifier()
- [High] wifi: aic: unsynchronized aicwf_hw->roc_elem UAF and
  double-free race
- [High] wifi: aic: OOB write reversing SMS4 key in
  aicwf_cfg80211_add_key()
- [High] wifi: aic: RX vif list/table and reorder UAF racing with
  del_iface()
- [High] wifi: aic: FragAttacks vulnerabilities in aicwf_rxdataind()
  defrag and A-MSDU
- [High] wifi: aic: remote unbounded GFP_ATOMIC leaks in RX reorder and
  defrag paths
- [High] wifi: aic: broken TXQ credit accounting and s8 overflow in
  aicwf_tx_retry()
- [High] wifi: aic: in-place mutation of cloned SKBs without COW in
  aicwf_start_xmit()
- [High] wifi: aic: races on txq->idx and sk_list across TX submit and
  TXQ init/deinit
- [High] wifi: aic: s8 txq->credits overflow corrupts sk_list in
  skb_queue_extract()
- [Medium] wifi: aic: aicwf_cfg80211_del_key() skips firmware deletion
  without disconnect
- [Medium] wifi: aic: wire descriptors lack endian conversion and
  CPU_LITTLE_ENDIAN dep
- [Medium] wifi: aic: shared global mod_params and shared 2.4/5 GHz
  he_capa corrupt caps
- [Medium] wifi: aic: aicwf_cfg80211_init() omits
  wiphy_read_of_freq_limits()
- [Medium] wifi: aic: NL80211_FEATURE_VIF_TXPOWER advertised despite
  wiphy-wide TX power
- [Medium] wifi: aic: aicwf_cfg80211_get_key() stub returns -1 instead
  of omitting op
- [Medium] wifi: aic: invalid rate_info and inactive_time in
  aicwf_fill_station_info()
- [Medium] wifi: aic: uninitialized stack cfm structs read without min
  length checks
- [Medium] wifi: aic: missing AICWF_DEV_STARTED and FW start rollback in
  aicwf_open()
- [Medium] wifi: aic: stale vif state and leaked TXQs in
  aicwf_cfg80211_change_iface()
- [Medium] wifi: aic: stuck DISCONNECTING state on error in
  aicwf_cfg80211_disconnect()
- [Medium] wifi: aic: ignored control-port error in
  aicwf_cfg80211_change_station()
- [Medium] wifi: aic: sw_txhdr and skb leaks before kmem_cache_destroy()
  on teardown
- [Medium] wifi: aic: missing TXQ cleanup in aicwf_close() and
  change_iface()
- [Medium] wifi: aic: interface creation race before wiphy_unregister()
- [Medium] wifi: aic: missing wiphy_lock for netdev registration in
  aicwf_cfg80211_init()
- [Medium] wifi: aic: unlocked vif->sta.ap reads cause NULL deref races
- [Medium] wifi: aic: missing wiphy_lock on channel config in
  aicwf_open() and close()
- [Medium] wifi: aic: unchecked firmware inst_nbr causes OOB writes in
  aicwf_open()
- [Medium] wifi: aic: mdelay(35) busy-wait and rtnl polling loops in
  aicwf_close()
- [Medium] wifi: aic: broken 4-addr and non-QoS Order-bit parsing in
  aicwf_rxdataind()
- [Medium] wifi: aic: wrong FT Action IE offset and 768-byte cap in
  aicwf_rx_mgmt()
- [Medium] wifi: aic: sk_buff leak on non-FORWARD paths in
  aicwf_rxdataind()
- [Medium] wifi: aic: double skb_pull on frag A-MSDU and non-data RX in
  aicwf_rxdataind()
- [Medium] wifi: aic: RX reorder holds locks across netif_receive_skb()
  and BH churn
- [Medium] wifi: aic: missing cfg80211_mgmt_tx_status() for SAE Auth and
  other mgmt frames
- [Medium] wifi: aic: signed-to-unsigned wrap of txq->credits in
  aicwf_ps_bh_traffic_req()
- [Medium] wifi: aic: dangling tx_host_id on TX error and wraparound
  leak in aicwf_tx_push()
- [Medium] wifi: aic: missing skb->len < ETH_HLEN check causing OOB read
  in aicwf_start_xmit()
- [Medium] wifi: aic: disabled netdev TX backpressure, SDIO bufferbloat,
  and zero hysteresis
- [Medium] wifi: aic: list_rotate_left() mis-rotates hwq->list in
  aicwf_hwq_process()
- [Medium] wifi: aic: per-packet complete() on bustx_trgg causes TX
  wakeup churn
- [Low] wifi: aic: cmd_mgr_llind() pairs spin_lock_bh() with
  spin_unlock()
- [Low] wifi: aic: Makefile adds unnecessary -I$(srctree) to ccflags-y
- [Low] wifi: aic: aicwf_ic_system_init() and aicwf_ic_rf_init() mask
  errnos with -1
- [Low] wifi: aic: stale SURVEY_INFO_NOISE_DBM flag in
  aicwf_cfg80211_dump_survey()
- [Low] wifi: aic: unlocked net_stats rx counter data race in aicwf_rx.c
- [Low] wifi: aic: wrong bit shift for VHT PSDU length in
  aicwf_rx_vector_convert()
--

commit 2afa8abdebf7fa3e084e63ec4a713e8799e03ba2
Author: Zhirun Liu <zhirunliu@aicsemi.com>

wifi: aic: Add the AIC8800D80 and D80N FullMAC driver

This commit adds the cfg80211 station interface, transmit/receive paths,
packet reordering, capability setup, Kconfig/Makefile wiring, and MAINTAINE=
RS
entry for the AIC8800D80 and AIC8800D80N SDIO FullMAC Wi-Fi driver.

> diff --git a/drivers/net/wireless/aic/aic8800_fdrv/Kconfig b/drivers/net/=
wireless/aic/aic8800_fdrv/Kconfig
> new file mode 100644
> index 0000000000000..603cc89fe58b8
> --- /dev/null
> +++ b/drivers/net/wireless/aic/aic8800_fdrv/Kconfig
> @@ -0,0 +1,28 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +
> +menuconfig AIC8800_WLAN_SUPPORT
> +	tristate "AIC8800D80 U02 / AIC8800D80N SDIO station support"
> +	depends on MMC
> +	depends on CFG80211
> +	select CRYPTO_LIB_MD5

[Severity: High]
Does probe fail unconditionally when CONFIG_PM_SLEEP is disabled?

When CONFIG_PM_SLEEP=3Dn, wakeup_source_register() in include/linux/pm_wake=
up.h
returns NULL, so aicwf_wakeup_sources_init() fails aicwf_cfg80211_init() wi=
th
-ENOMEM.  Even past probe, aicwf_sdio_activity_get() rejects a NULL ws and
blocks all SDIO work.  Either depend on PM_SLEEP here or tolerate NULL wake=
up
sources when CONFIG_PM_SLEEP is disabled.

[Severity: Medium]
Can this driver work on big-endian hosts without depends on CPU_LITTLE_ENDI=
AN
or endian conversions on its wire descriptors?

aicwf_start_xmit() and aicwf_tx_push() write host-endian fields into struct
hostdesc copied raw to SDIO, aicwf_rxdataind() casts raw RX data to struct
hw_rxhdr with endian-dependent bitfields, and aicwf_fill_station_info() rea=
ds
native-endian cfm.txfailed and union aicwf_rate_ctrl_info bitfields.  Adding
depends on CPU_LITTLE_ENDIAN or converting the wire structures to __le16 and
__le32 with FIELD_GET()/FIELD_PREP() would avoid broken big-endian builds.

> diff --git a/drivers/net/wireless/aic/aic8800_fdrv/Makefile b/drivers/net=
/wireless/aic/aic8800_fdrv/Makefile
> new file mode 100644
> index 0000000000000..4012d9eb64168
> --- /dev/null
> +++ b/drivers/net/wireless/aic/aic8800_fdrv/Makefile
> @@ -0,0 +1,30 @@
[ ... ]
> +aic8800_fdrv-y :=3D \
> +	aicwf_msg_tx.o \
> +	aicwf_msg_rx.o \
> +	aicwf_utils.o \
> +	aicwf_cmds.o \

[Severity: Low]
In aicwf_cmds.c (now compiled into the module here), does cmd_mgr_llind()
pair spin_lock_bh(&cmd_mgr->lock) with spin_unlock(&cmd_mgr->lock)?

If cmd_mgr->llind is ever called, bottom-halves would remain disabled.  Sin=
ce
cmd_mgr_llind() currently has no callers, it can either use spin_unlock_bh()
or be removed along with the unused llind callback.

[ ... ]

> +ccflags-y +=3D -I$(srctree)
> +ccflags-y +=3D -I$(src)

[Severity: Low]
Is -I$(srctree) needed in ccflags-y?  Every quoted include in this driver is
a sibling header in the same directory, and adding the top-level kernel tree
to the include path risks unintended header collisions.

> diff --git a/drivers/net/wireless/aic/aic8800_fdrv/aicwf_main.c b/drivers=
/net/wireless/aic/aic8800_fdrv/aicwf_main.c
> new file mode 100644
> index 0000000000000..dd1d061c5ec61
> --- /dev/null
> +++ b/drivers/net/wireless/aic/aic8800_fdrv/aicwf_main.c
> @@ -0,0 +1,2471 @@
[ ... ]
> +static int aicwf_open(struct net_device *dev)
> +{
> +	struct aicwf_vif *aicwf_vif =3D netdev_priv(dev);
> +	struct aicwf_hw *aicwf_hw =3D aicwf_vif->aicwf_hw;
> +	struct mm_add_if_cfm add_if_cfm;

[Severity: Medium]
Can add_if_cfm be read uninitialized if firmware returns a short or empty
confirmation?

cmd_mgr_msgind() only checks minimum msg->param_len for MM_GET_MAC_ADDR_CFM,
MM_GET_STA_INFO_CFM, and MM_GET_FW_VERSION_CFM, and completes all other
confirmations with status 0 after copying only msg->param_len bytes.  The
same uninitialized stack confirmation pattern appears in
aicwf_cfg80211_change_iface(), aicwf_cfg80211_add_key(),
aicwf_cfg80211_remain_on_channel_(), aicwf_ic_system_init(), and
aicwf_cfg80211_init().

[ ... ]

> +	/* Check if it is the first opened VIF */
> +	if (aicwf_hw->vif_started =3D=3D 0) {
> +		error =3D aicwf_send_me_chan_config_req(aicwf_hw);

[Severity: Medium]
Does calling aicwf_send_me_chan_config_req() here (and in aicwf_close())
without wiphy_lock(aicwf_hw->wiphy) race with regulatory updates?

wiphy_update_regulatory() mutates wiphy->bands[]->channels[i].flags and
max_power under wiphy_lock() without holding rtnl_lock or aicwf_hw->reg_loc=
k,
so reading those fields in aicwf_send_me_chan_config() under rtnl_lock only
can push partially updated or stale channel limits to firmware.

[ ... ]

> +	set_bit(AICWF_DEV_STARTED, &aicwf_vif->drv_flags);
> +	aicwf_set_conn_state(&aicwf_vif->drv_conn_state, AICWF_DRV_STATUS_DISCO=
NNECTED);
> +	dev_dbg(&dev->dev, "aicwf_vif->drv_flags:%d\n",
> +		(int)aicwf_vif->drv_flags);
> +
> +	/* Forward the information to the LMAC,
> +	 * p2p value not used in FMAC configuration, iftype is sufficient
> +	 */
> +	error =3D aicwf_send_add_if(aicwf_hw, aicwf_vif->wdev.address,
> +				  AICWF_VIF_TYPE(aicwf_vif), false, &add_if_cfm);
> +	if (error) {
> +		dev_dbg(&dev->dev, "add if fail\n");
> +		return error;
> +	}
> +
> +	if (add_if_cfm.status !=3D 0) {
> +		dev_err(aicwf_hw->dev, "add_if: Status Error(%d)\n", add_if_cfm.status=
);
> +		return -EIO;
> +	}

[Severity: Medium]
Does an error here leave AICWF_DEV_STARTED set and firmware started while
vif_started stays 0?

Because ndo_stop is not called when ndo_open fails, every later aicwf_open()
will stall for 1 second under rtnl_lock waiting for AICWF_DEV_STARTED to cl=
ear
and then send duplicate ME_CHAN_CONFIG_REQ and MM_START_REQ commands.

> +	/* Save the index retrieved from LMAC */
> +	spin_lock_bh(&aicwf_hw->cb_lock);
> +	aicwf_vif->vif_index =3D add_if_cfm.inst_nbr;
> +	aicwf_vif->up =3D true;
> +	aicwf_hw->vif_started++;
> +	aicwf_hw->vif_table[add_if_cfm.inst_nbr] =3D aicwf_vif;

[Severity: Medium]
Can an out-of-range add_if_cfm.inst_nbr from firmware write past
aicwf_hw->vif_table[] here and in aicwf_cfg80211_change_iface()?

inst_nbr is a u8 (0..255), while vif_table[] has 36 entries and downstream
helpers such as aicwf_txq_vif_idx() and aicwf_get_tx_priv() assume
vif_index < NX_VIRT_DEV_MAX (4), overflowing txq[] and sta_table[] otherwis=
e.

[ ... ]

> +static int aicwf_close(struct net_device *dev)
> +{
[ ... ]
> +	test_counter =3D waiting_counter;
> +	while (atomic_read(&aicwf_vif->drv_conn_state) =3D=3D (int)AICWF_DRV_ST=
ATUS_DISCONNECTING ||
> +	       atomic_read(&aicwf_vif->drv_conn_state) =3D=3D (int)AICWF_DRV_ST=
ATUS_CONNECTING) {
> +		dev_dbg(&dev->dev, "wifi is connecting or disconnecting, waiting 200ms=
 for state to stable\n");
> +		msleep(200);
> +		test_counter--;
> +		if (test_counter =3D=3D 0) {
> +			dev_err(aicwf_hw->dev, "connecting or disconnecting, not finish\n");
> +			break;
> +		}
> +	}
> +
> +	netdev_info(dev, "close\n");
> +
> +	/* Abort scan request on the vif */
> +	if (aicwf_scan_complete(aicwf_hw, &aicwf_vif->wdev, true)) {
> +		ret =3D aicwf_send_scanu_cancel_req(aicwf_hw, NULL);
> +		mdelay(35); /* make sure firmware take affect */
> +		if (ret)
> +			netdev_warn(dev, "scan cancel failed during close: %d\n", ret);
> +	}

[Severity: Medium]
Why does aicwf_close() busy-wait for 35 ms with mdelay(35) in sleepable
ndo_stop context while holding rtnl_lock?

Passing NULL for cfm to aicwf_send_scanu_cancel_req() also makes deferred
commands non-blocking in cmd_mgr_queue(), so teardown can proceed before
firmware confirms scan cancellation.  Separately, the open-coded msleep(200)
and msleep(100) loops polling drv_conn_state can stall global rtnl_lock for
up to 6 seconds instead of waking immediately on a completion.

> +	if (aicwf_hw->roc_elem && aicwf_hw->roc_elem->wdev =3D=3D &aicwf_vif->w=
dev) {
> +		dev_dbg(&dev->dev, "clear roc\n");
> +		/* Initialize RoC element pointer to NULL, indicate that RoC can be
> +		 * started
> +		 */
> +		kfree(aicwf_hw->roc_elem);
> +		aicwf_hw->roc_elem =3D NULL;
> +	}

[Severity: High]
Can unsynchronized access to aicwf_hw->roc_elem cause a use-after-free or
double free between aicwf_close() (or aicwf_cfg80211_mgmt_tx()) and
busrx_thread?

aicwf_close() holds only rtnl_lock, aicwf_cfg80211_mgmt_tx() and
aicwf_cfg80211_remain_on_channel_() hold only wiphy_lock, and
aicwf_rx_remain_on_channel_exp_ind() in busrx_thread holds neither:

CPU0 (aicwf_close)                 CPU1 (busrx_thread)
                                   aicwf_rx_remain_on_channel_exp_ind()
                                     roc_elem =3D aicwf_hw->roc_elem
if (aicwf_hw->roc_elem && ...)
  kfree(aicwf_hw->roc_elem)
  aicwf_hw->roc_elem =3D NULL
                                     cfg80211_remain_on_channel_expired(...)
                                     kfree(roc_elem)  <-- double free

aicwf_rx_remain_on_channel_exp_ind() also calls kfree(roc_elem) before
clearing aicwf_hw->roc_elem =3D NULL, exposing concurrent readers in
aicwf_cfg80211_mgmt_tx() to a use-after-free, and
aicwf_cfg80211_remain_on_channel_() publishes roc_elem before aicwf_send_ro=
c()
so an error rollback can race with an expiration indication.

[ ... ]

> +	if (sdiodev && sdiodev->bus_if->state !=3D BUS_DOWN_ST) {
> +		test_counter =3D waiting_counter;
> +		mutex_lock(&aicwf_vif->conn_mutex);
> +		disconnect =3D atomic_read(&aicwf_vif->drv_conn_state) =3D=3D
> +			     AICWF_DRV_STATUS_CONNECTED;
> +		if (disconnect)
> +			aicwf_set_conn_state(&aicwf_vif->drv_conn_state,
> +					     AICWF_DRV_STATUS_DISCONNECTING);
> +		mutex_unlock(&aicwf_vif->conn_mutex);
> +		if (disconnect) {
> +			aicwf_send_sm_disconnect_req(aicwf_hw, aicwf_vif, 3);
> +			while (atomic_read(&aicwf_vif->drv_conn_state) =3D=3D
> +			       (int)AICWF_DRV_STATUS_DISCONNECTING) {
> +				dev_dbg(&dev->dev, "wifi is disconnecting, waiting 100ms for state t=
o stable\n");
> +				msleep(100);
> +				test_counter--;
> +				if (test_counter =3D=3D 0)
> +					break;
> +			}
> +		}
> +		aicwf_send_remove_if(aicwf_hw, aicwf_vif->vif_index, false);
> +	}

[Severity: High]
Does aicwf_close() leak TXQ buffers and sw_txhdr slab objects when
SM_DISCONNECT_IND does not arrive or an active RoC is cleared?

On surprise SDIO removal (BUS_DOWN_ST), during AICWF_DRV_STATUS_ROAMING, or
if SM_DISCONNECT_IND times out, aicwf_txq_sta_deinit() and
aicwf_external_auth_disable() never run, leaving STA/unknown-STA TXQs active
with stale sta.ap and drv_conn_state.  Clearing roc_elem above also omits
aicwf_txq_offchan_deinit(), so queued SKBs and sw_txhdr objects leak and
later fail kmem_cache_destroy(aicwf_hw->sw_txhdr_cache).

[ ... ]

> +static int aicwf_cfg80211_del_iface(struct wiphy *wiphy,
> +				    struct wireless_dev *wdev)
> +{
[ ... ]
> +	if (dev->reg_state =3D=3D NETREG_REGISTERED) {
> +		/* Will call aicwf_close if interface is UP */
> +		cfg80211_unregister_netdevice(dev);
> +	}
> +
> +	spin_lock_bh(&aicwf_hw->cb_lock);
> +	list_del(&aicwf_vif->list);
> +	spin_unlock_bh(&aicwf_hw->cb_lock);

[Severity: High]
Can deleting a virtual interface at runtime cause a use-after-free of
aicwf_vif and its net_device in asynchronous TX and RX paths?

Because dev->needs_free_netdev is true, cfg80211_unregister_netdevice()
schedules free_netdev(dev) on rtnl_unlock() while bustx_thread, busrx_threa=
d,
and system_wq are still active:

CPU0 (del_iface)                   CPU1 (busrx_thread / bustx_thread)
cfg80211_unregister_netdevice()
rtnl_unlock()
  free_netdev(dev)  /* frees vif */
                                   aicwf_txdatacfm()
                                     sw_txhdr->aicwf_vif->wdev  <-- UAF

In-flight packets in sdiodev->tx_priv->txq (aicwf_sdio_aggr()) and
sdio_env.tx_host_id (aicwf_txdatacfm()), as well as pending RX reorder work
in reord_timeout_worker() -> reord_single_frame_ind() using
rx_priv->aicwf_vif, are not drained before the VIF is freed.

[ ... ]

> +static int aicwf_cfg80211_change_iface(struct wiphy *wiphy,
> +				       struct net_device *dev,
> +				       enum nl80211_iftype type,
> +				       struct vif_params *params)
> +{
[ ... ]
> +	mutex_lock(&vif->conn_mutex);
> +	vif->sta.ap =3D NULL;
> +	vif->sta.external_auth =3D false;
> +	mutex_unlock(&vif->conn_mutex);

[Severity: Medium]
Does clearing vif->sta.ap and vif->sta.external_auth directly here without
calling aicwf_txq_sta_deinit() or aicwf_external_auth_disable() leak queued
SKBs and sw_txhdr objects?

The same missing TXQ cleanup occurs in aicwf_close(), which frees roc_elem
without calling aicwf_txq_offchan_deinit() and omits fallback teardown of
STA TXQs, unknown-STA TXQs, and reorder entries when SM_DISCONNECT_IND is
skipped.

[ ... ]

> +		ret =3D aicwf_send_remove_if(vif->aicwf_hw, vif->vif_index, false);
> +		if (ret) {
> +			dev_dbg(&wiphy->dev, "remove_if fail\n");
> +			return ret;
> +		}
> +		vif->aicwf_hw->vif_table[vif->vif_index] =3D NULL;
> +		dev_dbg(&wiphy->dev, "change_if from %d\n", vif->vif_index);
> +		ret =3D aicwf_send_add_if(vif->aicwf_hw, vif->wdev.address,
> +					AICWF_VIF_TYPE(vif), false, &add_if_cfm);
> +		if (ret) {
> +			dev_dbg(&wiphy->dev, "add if fail\n");
> +			return ret;
> +		}
> +		if (add_if_cfm.status !=3D 0) {
> +			dev_dbg(&wiphy->dev, "add if status fail\n");
> +			return -EIO;
> +		}

[Severity: Medium]
If aicwf_send_add_if() fails after aicwf_send_remove_if() succeeds, does
leaving vif->up true, vif_started unchanged, and vif->vif_index stale corru=
pt
another VIF later?

If another interface reuses that firmware inst_nbr, closing this VIF in
aicwf_close() will remove the other interface in firmware and clear its
vif_table[] slot.  Also, toggling use_4addr on a connected station VIF runs
change_virtual_intf without cfg80211_leave_locked(), so dropping sta.ap and
external_auth above leaks active TXQs.

[ ... ]

> +	case WLAN_CIPHER_SUITE_SMS4: {
> +		/* Need to reverse key order */
> +		u8 tmp, *key =3D (u8 *)params->key;
> +
> +		cipher =3D MAC_CIPHER_WPI_SMS4;
> +		for (i =3D 0; i < WPI_SUBKEY_LEN / 2; i++) {
> +			tmp =3D key[i];
> +			key[i] =3D key[WPI_SUBKEY_LEN - 1 - i];
> +			key[WPI_SUBKEY_LEN - 1 - i] =3D tmp;
> +		}
> +		for (i =3D 0; i < WPI_SUBKEY_LEN / 2; i++) {
> +			tmp =3D key[i + WPI_SUBKEY_LEN];
> +			key[i + WPI_SUBKEY_LEN] =3D key[WPI_KEY_LEN - 1 - i];
> +			key[WPI_KEY_LEN - 1 - i] =3D tmp;
> +		}
> +		break;
> +	}

[Severity: High]
Can installing an SMS4 key with params->key_len < WPI_KEY_LEN (32) read and
write out of bounds past the netlink attribute payload?

cfg80211_validate_key_settings() does not check key_len for
WLAN_CIPHER_SUITE_SMS4 and delegates validation to the driver, while
nl80211_parse_key_old() points params->key directly into the netlink sk_buf=
f.
Validating params->key_len =3D=3D WPI_KEY_LEN and reversing into a local bu=
ffer
also avoids mutating the const caller buffer in place.

[ ... ]

> +static int aicwf_cfg80211_get_key(struct wiphy *wiphy, struct wireless_d=
ev *wdev,
> +				  int link_id,
> +				  u8 key_index, enum nl80211_key_type key_type,
> +				  const u8 *mac_addr, void *cookie,
> +				  void (*callback)(void *cookie, struct key_params *))
> +{
> +	return -1;
> +}

[Severity: Medium]
Should aicwf_cfg80211_get_key() be dropped and .get_key left NULL in
aicwf_cfg80211_ops?  Returning -1 reports -EPERM to userspace, whereas
nl80211_get_key() automatically returns -EOPNOTSUPP when .get_key is omitte=
d.

[ ... ]

> +static int aicwf_cfg80211_del_key(struct wiphy *wiphy, struct wireless_d=
ev *wdev,
> +				  int link_id,
> +				  u8 key_index, enum nl80211_key_type key_type,
> +				  const u8 *mac_addr)
> +{
[ ... ]
> +	if (!vif->key_flag)
> +		return 0;

[Severity: Medium]
Does this check cause NL80211_CMD_DEL_KEY to silently skip firmware key
deletion during rekeying or after an AP-initiated disconnect?

aicwf_cfg80211_add_key() clears vif->key_flag =3D false, and the only place=
 it
is ever set to true is aicwf_cfg80211_disconnect().  Any key removal while
connected or after an AP-initiated disconnect returns 0 without calling
aicwf_send_key_del() or clearing key metadata, leaking firmware key slots.

[ ... ]

> +	if (atomic_read(&aicwf_vif->drv_conn_state) =3D=3D AICWF_DRV_STATUS_CON=
NECTED ||
> +	    atomic_read(&aicwf_vif->drv_conn_state) =3D=3D AICWF_DRV_STATUS_CON=
NECTING ||
> +	    atomic_read(&aicwf_vif->drv_conn_state) =3D=3D AICWF_DRV_STATUS_ROA=
MING) {
> +		aicwf_set_conn_state(&aicwf_vif->drv_conn_state, AICWF_DRV_STATUS_DISC=
ONNECTING);
> +		aicwf_vif->key_flag =3D true;
> +		mutex_unlock(&aicwf_vif->conn_mutex);
> +		ret =3D aicwf_send_sm_disconnect_req(aicwf_hw, aicwf_vif, reason_code);
> +		if (aicwf_hw->sdiodev->bus_if->state =3D=3D BUS_DOWN_ST) {
> +			dev_dbg(&wiphy->dev, "bus is down %d\n", ret);
> +			mutex_lock(&aicwf_vif->conn_mutex);
> +			aicwf_set_conn_state(&aicwf_vif->drv_conn_state,
> +					     AICWF_DRV_STATUS_DISCONNECTED);
> +			mutex_unlock(&aicwf_vif->conn_mutex);
> +		}
> +		return ret;
> +	}

[Severity: Medium]
If aicwf_send_sm_disconnect_req() fails with an error such as -ENOMEM or
-ETIMEDOUT while bus_if->state !=3D BUS_DOWN_ST, does drv_conn_state remain
wedged in AICWF_DRV_STATUS_DISCONNECTING?

Because firmware never sends SM_DISCONNECT_IND in that case, later connect
and disconnect calls fail with -EBUSY and aicwf_close() stalls for 4 seconds
under rtnl_lock.

[ ... ]

> +	if (params->sta_flags_mask & BIT(NL80211_STA_FLAG_AUTHORIZED))
> +		aicwf_send_me_set_control_port_req
> +		(aicwf_hw,
> +		 (params->sta_flags_set & BIT(NL80211_STA_FLAG_AUTHORIZED)) !=3D 0,
> +		 sta->sta_idx);
> +
> +	return 0;

[Severity: Medium]
Should aicwf_cfg80211_change_station() propagate the return value of
aicwf_send_me_set_control_port_req()?  Ignoring it tells cfg80211 and
wpa_supplicant that the 802.1X control port state changed even when the
firmware command failed.

[ ... ]

> +static int aicwf_cfg80211_set_tx_power(struct wiphy *wiphy,
> +				       struct wireless_dev *wdev,
> +				       int radio_idx,
> +				       enum nl80211_tx_power_setting type,
> +				       int mbm)
> +{
[ ... ]
> +	WRITE_ONCE(aicwf_hw->tx_power_limit, limit);
> +	ret =3D aicwf_send_me_chan_config_req(aicwf_hw);

[Severity: Medium]
Why does aicwf_cfg80211_init() advertise NL80211_FEATURE_VIF_TXPOWER when
aicwf_cfg80211_set_tx_power() ignores wdev and applies a single wiphy-wide
tx_power_limit?

With multiple station VIFs allowed, setting TX power on one VIF silently
overrides the limit for all other VIFs on the wiphy.

[ ... ]

> +	/* Fill the survey */
> +	info->channel =3D &sband->channels[idx];
> +	info->filled =3D aicwf_survey->filled;
> +
> +	if (aicwf_survey->filled !=3D 0) {
> +		info->time =3D (u64)aicwf_survey->chan_time_ms;
> +		info->time_busy =3D (u64)aicwf_survey->chan_time_busy_ms;
> +		info->noise =3D
> +			((IS_2P4GHZ(info->channel->center_freq)) ? DEFAULT_NOISE_FLOOR_2GHZ
> +			 : (IS_5GHZ(info->channel->center_freq))
> +				 ? DEFAULT_NOISE_FLOOR_5GHZ
> +				 : DEFAULT_NOISE_FLOOR_5GHZ);
> +
> +		/* Set the survey report as not used */
> +		if (info->noise =3D=3D 0)
> +			aicwf_survey->filled =3D 0;
> +		else
> +			aicwf_survey->filled |=3D SURVEY_INFO_NOISE_DBM;
> +	}

[Severity: Low]
Does setting SURVEY_INFO_NOISE_DBM on aicwf_survey->filled after copying
info->filled =3D aicwf_survey->filled drop the noise floor on the first sur=
vey
dump when firmware reported noise_dbm =3D=3D 0?

Also, info->noise is always assigned a non-zero constant (-89 or -92), so t=
he
info->noise =3D=3D 0 branch is dead code and aicwf_survey->filled is never =
reset.

[ ... ]

> +	sinfo->inactive_time =3D
> +		jiffies_to_msecs(jiffies - vif->aicwf_hw->stats.last_tx);
[ ... ]
> +	switch (rx_vect1->ch_bw) {
> +	case PHY_CHNL_BW_20:
> +		sinfo->rxrate.bw =3D RATE_INFO_BW_20;
> +		break;
> +	case PHY_CHNL_BW_40:
> +		sinfo->rxrate.bw =3D RATE_INFO_BW_40;
> +		break;
> +	case PHY_CHNL_BW_80:
> +		sinfo->rxrate.bw =3D RATE_INFO_BW_80;
> +		break;
> +	case PHY_CHNL_BW_160:
> +		sinfo->rxrate.bw =3D RATE_INFO_BW_160;
> +		break;
> +	default:
> +		sinfo->rxrate.bw =3D RATE_INFO_BW_HE_RU;
> +		break;
> +	}
> +
> +	switch (rx_vect1->format_mod) {
[ ... ]
> +	case FORMATMOD_HE_MU:
> +		sinfo->rxrate.he_ru_alloc =3D rx_vect1->he.ru_size;
> +		fallthrough;
> +	case FORMATMOD_HE_SU:
> +	case FORMATMOD_HE_ER:
> +		sinfo->rxrate.flags =3D RATE_INFO_FLAGS_HE_MCS;
> +		sinfo->rxrate.mcs =3D rx_vect1->he.mcs;
> +		sinfo->rxrate.he_gi =3D rx_vect1->he.gi_type;
> +		sinfo->rxrate.he_dcm =3D rx_vect1->he.dcm;
> +		break;
> +	default:
> +		return -EINVAL;
> +	}

[Severity: Medium]
Can a non-HE RX frame with ch_bw >=3D 4 trigger WARN_ON(!(info->flags &
RATE_INFO_FLAGS_HE_MCS)) in nl80211_put_sta_rate()?

Because default: sets RATE_INFO_BW_HE_RU unconditionally, legacy, HT, and V=
HT
frames with ch_bw >=3D 4 hit that warning.  In addition, FORMATMOD_HE_MU le=
aves
rxrate.bw as RATE_INFO_BW_20..160 so nl80211_put_sta_rate() drops
he_ru_alloc, FORMATMOD_HE_TB returns -EINVAL, and stats.last_tx is 0 before
the first non-confirmed TX frame, producing a bogus inactive_time.

[ ... ]

> +static int aicwf_cfg80211_get_station(struct wiphy *wiphy,
> +				      struct wireless_dev *wdev,
> +				      const u8 *mac,
> +				      struct station_info *sinfo)
> +{
> +	struct net_device *dev =3D wdev->netdev;
> +	struct aicwf_vif *vif =3D netdev_priv(dev);
> +	struct aicwf_sta *sta =3D NULL;
> +
> +	if (vif->sta.ap && ether_addr_equal(vif->sta.ap->mac_addr, mac))
> +		sta =3D vif->sta.ap;

[Severity: Medium]
Can unlocked reads of vif->sta.ap cause a NULL pointer dereference when
busrx_thread disconnects concurrently?

aicwf_rx_sm_disconnect_ind() clears aicwf_vif->sta.ap =3D NULL under conn_m=
utex
without wiphy_lock, while aicwf_cfg80211_get_station() reads vif->sta.ap
repeatedly without conn_mutex or READ_ONCE():

CPU0 (get_station)                 CPU1 (busrx_thread)
if (vif->sta.ap &&
                                   aicwf_rx_sm_disconnect_ind()
                                     aicwf_vif->sta.ap =3D NULL
    ether_addr_equal(
      vif->sta.ap->mac_addr, ...)) <-- NULL deref

aicwf_txq_vif_apply_sta() has the same race: it checks WARN_ON(!vif->sta.ap)
and reloads vif->sta.ap under tx_lock only, while aicwf_cfg80211_change_ifa=
ce()
clears vif->sta.ap =3D NULL under conn_mutex without tx_lock.

[ ... ]

> +static void aicwf_wdev_unregister(struct aicwf_hw *aicwf_hw)
> +{
> +	struct aicwf_vif *aicwf_vif, *tmp;
> +
> +	rtnl_lock();
> +	/* ndo_stop still needs TX, RX and firmware confirmations. */
> +	cfg80211_shutdown_all_interfaces(aicwf_hw->wiphy);
> +	wiphy_lock(aicwf_hw->wiphy);
> +	aicwf_sdio_quiesce(aicwf_hw->sdiodev);
> +	aicwf_platform_off(aicwf_hw);
> +	aicwf_cmd_mgr_deinit(aicwf_hw->cmd_mgr);
> +	list_for_each_entry_safe(aicwf_vif, tmp, &aicwf_hw->vifs, list)
> +		aicwf_cfg80211_del_iface(aicwf_hw->wiphy, &aicwf_vif->wdev);
> +	wiphy_unlock(aicwf_hw->wiphy);
> +	rtnl_unlock();
> +}

[Severity: Medium]
Can NL80211_CMD_NEW_INTERFACE create a new interface in the unlocked window
between aicwf_wdev_unregister() and wiphy_unregister()?

Because wiphy->registered stays true until wiphy_unregister() reacquires
rtnl_lock and wiphy_lock, a concurrent aicwf_cfg80211_add_iface() can
register a net_device after quiesce, hitting WARN_ON(!list_empty(&rdev->
wiphy.wdev_list)) in wiphy_unregister() and leaving a registered net_device
pointing to freed wiphy memory.

[ ... ]

> +static void aicwf_reg_notifier(struct wiphy *wiphy,
> +			       struct regulatory_request *request)
> +{
> +	struct aicwf_hw *aicwf_hw =3D wiphy_priv(wiphy);
> +	int ret;
> +
> +	/* cfg80211 has already applied the rules to this wiphy's channels. */
> +	ret =3D aicwf_send_me_chan_config_req(aicwf_hw);
> +	if (ret)
> +		cfg80211_shutdown_all_interfaces(wiphy);
> +}

[Severity: High]
Does calling cfg80211_shutdown_all_interfaces(wiphy) from
aicwf_reg_notifier() always self-deadlock on wiphy->mtx?

reg_call_notifier() invokes wiphy->reg_notifier with wiphy_lock(wiphy)
already held (and without rtnl_lock in update_all_wiphy_regulatory()), while
cfg80211_shutdown_all_interfaces() asserts RTNL and unconditionally acquires
wiphy_lock(wiphy):

reg_call_notifier()            /* holds wiphy->mtx */
  aicwf_reg_notifier()
    cfg80211_shutdown_all_interfaces()
      ASSERT_RTNL()            /* warning */
      guard(wiphy)(wiphy)      <-- recursive deadlock on wiphy->mtx

Using cfg80211_stop_iface() as in aicwf_cfg80211_set_tx_power() avoids both
the recursive lock and the RTNL violation.

> +int aicwf_ic_system_init(struct aicwf_hw *aicwf_hw)
> +{
> +	u32 mem_addr;
> +	struct dbg_mem_read_cfm rd_mem_addr_cfm;
> +
> +	mem_addr =3D 0x40500000;
> +
> +	if (aicwf_send_dbg_mem_read_req(aicwf_hw, mem_addr, &rd_mem_addr_cfm))
> +		return -1;
> +
> +	aicwf_hw->chip_id =3D (u8)(rd_mem_addr_cfm.memdata >> 16);
> +
> +	if (aicwf_send_dbg_mem_read_req(aicwf_hw, 0x00000020, &rd_mem_addr_cfm)=
) {
> +		dev_err(aicwf_hw->dev, "[0x00000020] rd fail\n");
> +		return -1;
> +	}
> +	aicwf_hw->chip_sub_id =3D (u8)(rd_mem_addr_cfm.memdata);
> +
> +	dev_dbg(aicwf_hw->dev, "chip_id=3D%x, chip_sub_id=3D%x!!\n", aicwf_hw->=
chip_id,
> +		aicwf_hw->chip_sub_id);
> +
> +	if (aicwf_platform_on(aicwf_hw))
> +		return -1;
> +	return 0;
> +}
> +
> +int aicwf_ic_rf_init(struct aicwf_hw *aicwf_hw)
> +{
> +	struct mm_set_rf_calib_cfm cfm;
> +	int ret =3D 0;
> +
> +	ret =3D aic_chip_set_rf_config(aicwf_hw, &cfm);
> +	if (ret)
> +		return -1;
> +	return 0;
> +}

[Severity: Low]
Should aicwf_ic_system_init() and aicwf_ic_rf_init() propagate the negative
errnos from their callees instead of returning -1 (-EPERM)?  Their return
values are returned directly from probe on failure.

[ ... ]

> +	ret =3D wiphy_register(wiphy);

[Severity: Medium]
Should aicwf_cfg80211_init() call wiphy_read_of_freq_limits(wiphy) before
wiphy_register(wiphy)?

The DT binding aicsemi,aic8800d80-fmac.yaml references ieee80211.yaml#
(ieee80211-freq-limit), which cfg80211 does not apply automatically during
wiphy_register().  Without that call, board-level DT frequency restrictions=
 are
ignored and omitted from ME_CHAN_CONFIG_REQ.

[ ... ]

> +	rtnl_lock();
> +
> +	/* Add an initial station interface */
> +	vif =3D aicwf_interface_add(aicwf_hw, "wlan%d", NET_NAME_UNKNOWN,
> +				  NL80211_IFTYPE_STATION, NULL);
> +
> +	rtnl_unlock();

[Severity: Medium]
Does calling aicwf_interface_add() -> cfg80211_register_netdevice() without
wiphy_lock(wiphy) trigger lockdep_assert_held(&rdev->wiphy.mtx) on every
probe?

Because wiphy_register(wiphy) has already exposed the wiphy, registering the
initial netdev also needs wiphy_lock(wiphy) inside rtnl_lock() to serialize
rdev->wiphy.wdev_list and avail_idx_map against concurrent nl80211 calls.

[ ... ]

> +void aicwf_cfg80211_deinit(struct aicwf_hw *aicwf_hw)
> +{
[ ... ]
> +	aicwf_wdev_unregister(aicwf_hw);
> +	wiphy_unregister(aicwf_hw->wiphy);
> +	aicwf_defrag_deinit(aicwf_hw);
> +	kmem_cache_destroy(aicwf_hw->sw_txhdr_cache);

[Severity: Medium]
Can kmem_cache_destroy(aicwf_hw->sw_txhdr_cache) be called with live sw_txh=
dr
objects still allocated during device removal or init rollback?

aicwf_sdio_bus_stop() flushes sdiodev->tx_priv->txq via
aicwf_frame_queue_flush(), which frees each sk_buff without returning its
txhdr->sw_hdr to sw_txhdr_cache.  In addition, unconfirmed need_cfm frames =
in
sdio_env.tx_host_id and any remaining entries in aicwf_hw->txq[] are never
drained before destroying the slab cache.

> diff --git a/drivers/net/wireless/aic/aic8800_fdrv/aicwf_mod_params.c b/d=
rivers/net/wireless/aic/aic8800_fdrv/aicwf_mod_params.c
> new file mode 100644
> index 0000000000000..0b3ff4861adc6
> --- /dev/null
> +++ b/drivers/net/wireless/aic/aic8800_fdrv/aicwf_mod_params.c
> @@ -0,0 +1,552 @@
[ ... ]
> +	he_cap->he_cap_elem.phy_cap_info[0] |=3D
> +		IEEE80211_HE_PHY_CAP0_CHANNEL_WIDTH_SET_40MHZ_80MHZ_IN_5G;
[ ... ]
> +	if (aicwf_hw->band_5g_support) {
> +		he_cap =3D &aicwf_hw->he_capa[0].he_cap;

[Severity: Medium]
Does sharing a single aicwf_hw->he_capa[0] between 2.4 GHz and 5 GHz bands
advertise wrong band-specific HE channel widths?

IEEE80211_HE_PHY_CAP0_CHANNEL_WIDTH_SET_40MHZ_80MHZ_IN_5G is set on the 2.4
GHz band (even when band_5g_support is false), the 5 GHz block duplicates
~100 lines mutating the same struct with 2.4 GHz-only bits still set, and
aicwf_set_vht_capa() similarly enables non-standard VHT on 2.4 GHz with a
duplicated 5 GHz block.  In addition, aicwf_cfg80211_init() points every
device at the same mutable global aicwf_mod_params struct, allowing
cross-device mutation if multiple adapters are probed.

> diff --git a/drivers/net/wireless/aic/aic8800_fdrv/aicwf_rx.c b/drivers/n=
et/wireless/aic/aic8800_fdrv/aicwf_rx.c
> new file mode 100644
> index 0000000000000..aff5f7d3718f4
> --- /dev/null
> +++ b/drivers/net/wireless/aic/aic8800_fdrv/aicwf_rx.c
> @@ -0,0 +1,1533 @@
[ ... ]
> +	case FORMATMOD_VHT:
> +		rx_vect1->vht.beamformed =3D !rx_vect1_leg.smoothing;
> +		rx_vect1->vht.fec =3D rx_vect1_leg.fec_coding;
> +		rx_vect1->vht.length =3D rx_vect1_leg.ht_length | rx_vect1_leg._ht_len=
gth	<< 8;

[Severity: Low]
Should rx_vect1_leg._ht_length be shifted left by 16 instead of 8?
rx_vect1_leg.ht_length is 16 bits wide, so shifting the upper 4 bits by 8
overlaps bits [11:8] and leaves bits [19:16] zeroed.

[ ... ]

> +		/* Update statistics */
> +		aicwf_vif->net_stats.rx_packets++;
> +		aicwf_vif->net_stats.rx_bytes +=3D rx_skb->len;

[Severity: Low]
Is this non-atomic update to aicwf_vif->net_stats a data race with
reord_single_frame_ind()?

reord_timeout_worker() runs on system_wq and increments the same
net_stats.rx_packets and rx_bytes fields concurrently with busrx_thread
without a shared lock, which can lose updates and violates the ndo_get_stats
contract.

[ ... ]

> +static void aicwf_rx_mgmt(struct aicwf_hw *aicwf_hw, struct aicwf_vif *a=
icwf_vif,
> +			  struct sk_buff *skb, struct hw_rxhdr *hw_rxhdr)
> +{
> +	struct ieee80211_mgmt *mgmt =3D (struct ieee80211_mgmt *)skb->data;
> +	struct rx_vector_1 *rxvect =3D &hw_rxhdr->hwvect.rx_vect1;
> +
> +	if (ieee80211_is_mgmt(mgmt->frame_control) &&
> +	    (skb->len <=3D 24 || skb->len > 768)) {
> +		dev_dbg(aicwf_hw->dev, "mgmt err\n");
> +		return;
> +	}
[ ... ]
> +	} else if ((AICWF_VIF_TYPE(aicwf_vif) =3D=3D NL80211_IFTYPE_STATION) &&
> +			   (ieee80211_is_action(mgmt->frame_control) &&
> +				(mgmt->u.action.category =3D=3D 6))) {
> +		struct cfg80211_ft_event_params ft_event;
> +
> +		ft_event.target_ap =3D (uint8_t *)&mgmt->u.action + ETH_ALEN + 2;
> +		ft_event.ies =3D (uint8_t *)&mgmt->u.action + ETH_ALEN * 2 + 2;
> +		if (skb->len < ft_event.ies - (uint8_t *)mgmt)
> +			return;
> +		ft_event.ies_len =3D skb->len - (ft_event.ies - (uint8_t *)mgmt);
> +		ft_event.ric_ies =3D NULL;
> +		ft_event.ric_ies_len =3D 0;
> +		cfg80211_ft_event(aicwf_vif->ndev, &ft_event);

[Severity: Medium]
Is ft_event.ies off by 2 bytes in FT Response Action frames, pointing at the
2-byte Status Code instead of the IEs?

In an 802.11r FT Response frame, IEs start at offset ETH_ALEN * 2 + 4 from
&mgmt->u.action, and this code also skips checking that FT Action =3D=3D 2 =
and
Status Code =3D=3D 0.  Separately, the skb->len > 768 check above drops val=
id
802.11ax/HE beacons and management frames larger than 768 bytes.

[ ... ]

> +static void aicwf_rx_mgmt_any(struct aicwf_hw *aicwf_hw, struct sk_buff =
*skb,
> +			      struct hw_rxhdr *hw_rxhdr)
> +{
> +	struct aicwf_vif *aicwf_vif;
> +	int vif_idx =3D hw_rxhdr->flags_vif_idx;
> +
> +	if (vif_idx =3D=3D AICWF_INVALID_VIF) {
> +		list_for_each_entry(aicwf_vif, &aicwf_hw->vifs, list) {
> +			if (!aicwf_vif->up)
> +				continue;
> +			aicwf_rx_mgmt(aicwf_hw, aicwf_vif, skb, hw_rxhdr);
> +		}
> +	} else {
> +		aicwf_vif =3D aicwf_rx_get_vif(aicwf_hw, vif_idx);
> +		if (aicwf_vif)
> +			aicwf_rx_mgmt(aicwf_hw, aicwf_vif, skb, hw_rxhdr);
> +	}

[Severity: High]
Can walking aicwf_hw->vifs without cb_lock or dereferencing unpinned
vif_table[] entries crash busrx_thread when aicwf_cfg80211_del_iface() runs
concurrently?

CPU0 (del_iface)                   CPU1 (busrx_thread)
                                   aicwf_rx_mgmt_any()
                                     list_for_each_entry(vif, &hw->vifs, ..=
.)
spin_lock_bh(&hw->cb_lock)
list_del(&vif->list)
spin_unlock_bh(&hw->cb_lock)
free_netdev(dev)  /* frees vif */
                                     vif->list.next  <-- LIST_POISON1 / UAF

The same unsynchronized traversal occurs in the channel-switch and CSA
handlers in aicwf_msg_rx.c, aicwf_rx_get_vif() returns an unpinned vif_tabl=
e[]
pointer with no busrx_thread drain on del_iface(), and reord_timeout_worker=
()
can dereference a freed rx_priv->aicwf_vif because reorder entries are not
torn down on interface close or deletion.

[ ... ]

> +	if (aicwf_vif->wdev.iftype =3D=3D NL80211_IFTYPE_STATION) {
> +		mac =3D eh->h_dest;
> +	} else {
> +		ret =3D -1;
> +		goto fail;
> +	}
> +
> +	mutex_lock(&rx_priv->stas_reord_mutex);
> +	list_for_each_entry(reord_info, &rx_priv->stas_reord_list, list) {
> +		if (!memcmp(mac, reord_info->mac_addr, ETH_ALEN)) {
> +			preorder_ctrl =3D &reord_info->preorder_ctrl[pframe->tid];
> +			break;
> +		}
> +	}
> +
> +	if (&reord_info->list =3D=3D &rx_priv->stas_reord_list) {
> +		reord_info =3D reord_init_sta(rx_priv, mac);
> +		if (!reord_info) {
> +			mutex_unlock(&rx_priv->stas_reord_mutex);
> +			ret =3D -1;
> +			goto fail;
> +		}
> +		list_add_tail(&reord_info->list, &rx_priv->stas_reord_list);

[Severity: High]
Can a remote peer exhaust GFP_ATOMIC memory and permanently leak
reord_ctrl_info entries by sending QoS A-MSDU frames with arbitrary
destination MACs?

For A-MSDU frames, skb->data starts at the first subframe header, whose
6-byte DA (eh->h_dest) is attacker-controlled and never matched against
ndev->dev_addr.  Each distinct DA allocates a new reord_ctrl_info with 8
timers and work items that aicwf_rx_sm_disconnect_ind() never frees (it only
removes the single entry matching ndev->dev_addr).  Likewise, the defrag pa=
th
in aicwf_rxdataind() allocates uncapped GFP_ATOMIC defrag_ctrl_info and
2000-byte SKBs for every unmatched (seq_num, tid) fragment 0.

[ ... ]

> +	reord_rxframes_ind(rx_priv, preorder_ctrl);
> +	spin_unlock_bh(&preorder_ctrl->reord_list_lock);
> +
> +out:
> +	mutex_unlock(&rx_priv->stas_reord_mutex);

[Severity: Medium]
Does holding stas_reord_mutex and reord_list_lock across
reord_rxframes_ind() -> netif_receive_skb() (here and in
reord_timeout_worker()) stall sdio_busrx_thread on contention?

Because sdio_busrx_thread also processes firmware command responses and TX
confirmations, running full network-stack delivery and A-MSDU copies under
these locks blocks RX draining.  In addition, aicwf_rx_data_skb() toggles
local_bh_disable()/local_bh_enable() on every A-MSDU subframe instead of on=
ce
around the batch; detaching ready SKBs to a local list and delivering them
after dropping the reorder locks would avoid both.

[ ... ]

> +	skb_put_data(defrag_info->skb, skb->data + pull_len - 8,
> +		     skb->len - (pull_len - 8));
> +	defrag_info->frm_len +=3D skb->len - (pull_len - 8);
> +	*is_frag =3D 1;
[ ... ]
> +	hw_rxhdr_copy =3D *hw_rxhdr;
> +	dev_kfree_skb(skb);
> +	*skb_tmp =3D defrag_info->skb;
> +	defrag_info->skb =3D NULL;
> +	list_del_init(&defrag_info->list);
> +	spin_unlock_bh(&aicwf_hw->defrag_lock);
> +	timer_shutdown_sync(&defrag_info->defrag_timer);
> +	kfree(defrag_info);
> +
> +	if (!aicwf_rx_data_skb(aicwf_hw, *aicwf_vif, *skb_tmp, &hw_rxhdr_copy))

[Severity: High]
Is this defragmentation and A-MSDU path vulnerable to FragAttacks frame
injection and mixed plaintext/encrypted reassembly?

A remote peer can set the unauthenticated QoS A-MSDU Present bit on the fin=
al
fragment so hw_rxhdr_copy.flags_is_amsdu is 1 and aicwf_rx_data_skb() parses
the reassembled payload as A-MSDU subframes (CVE-2020-24588).  Furthermore,
struct defrag_ctrl_info stores no decr_status, key index, or packet number =
to
reject mixed plaintext/encrypted fragments (CVE-2020-26147), the defrag cac=
he
is never flushed on disconnect or rekeying (CVE-2020-24586), and
aicwf_rxdataind() forwards a MOREFRAG fragment 0 as a complete frame when
flags_need_reord is set.

[ ... ]

> +	if (hw_rxhdr->is_monitor_vif) {
> +		status =3D RX_STAT_MONITOR;
> +		dev_dbg(aicwf_hw->dev, "monitor rx\n");
> +	}
> +
> +	if (hw_rxhdr->flags_upload)
> +		status |=3D RX_STAT_FORWARD;

[Severity: Medium]
Does aicwf_rxdataind() leak skb whenever hw_rxhdr->flags_upload is 0?

aicwf_process_rxframes() transfers full ownership of skb_inblock to
aicwf_rxdataind(), yet when RX_STAT_FORWARD is not set (or on the
RX_STAT_LEN_UPDATE, RX_STAT_SPURIOUS, and non-STATION branches) execution
reaches end: and returns 0 without calling dev_kfree_skb(skb).

[ ... ]

> +		if ((skb->data[0] & 0x0f) =3D=3D 0x08) {
> +			if ((skb->data[0] & 0x80) =3D=3D 0x80) { /* qos data */
> +				hdr_len =3D 26;
> +				if (skb->len < hdr_len)
> +					goto drop;
> +				tid =3D skb->data[24] & 0x0F;
> +				is_qos =3D 1;
> +				if (skb->data[24] & 0x80)
> +					is_amsdu =3D 1;
> +			}
> +
> +			if (skb->data[1] & 0x80) /* htc */
> +				hdr_len +=3D 4;
> +
> +			if ((skb->data[1] & 0x3) =3D=3D 0x1) { /* to ds */
> +				memcpy(ra, &skb->data[16], MAC_ADDR_LEN);
> +				memcpy(ta, &skb->data[10], MAC_ADDR_LEN);
> +			} else if ((skb->data[1] & 0x3) =3D=3D 0x2) { /* from ds */
> +				memcpy(ta, &skb->data[16], MAC_ADDR_LEN);
> +				memcpy(ra, &skb->data[4], MAC_ADDR_LEN);
> +			}
> +
> +			pull_len +=3D (hdr_len + 8);

[Severity: Medium]
Does this 802.11 header parser corrupt 4-address frames and non-QoS frames
with the Order bit set?

When both ToDS and FromDS are set ((skb->data[1] & 0x3) =3D=3D 0x3), Addres=
s 4
adds 6 bytes and shifts QoS Control to bytes 30..31, so leaving hdr_len
unadjusted leaves ra/ta zeroed and misreads tid, is_amsdu, and EtherType
(and unexpected 4-address frames are not dropped).  Also, skb->data[1] & 0x=
80
only indicates a 4-byte +HTC field on QoS frames; on non-QoS Data frames it
is the StrictlyOrdered bit and strips 4 bytes of payload.

[ ... ]

> +			if (is_amsdu)
> +				skb_pull(skb, pull_len - 8);
> +
> +			if (hw_rxhdr->flags_dst_idx !=3D AICWF_INVALID_STA)
> +				sta_idx =3D hw_rxhdr->flags_dst_idx;
> +
> +			if (!hw_rxhdr->flags_need_reord &&
> +			    ((frame_ctrl & MAC_FCTRL_MOREFRAG) || frag_num)) {

[Severity: Medium]
If a malformed QoS Data frame has both A-MSDU Present and fragmentation bits
set, does entering defragmentation after skb_pull(skb, pull_len - 8) pull t=
he
header a second time and corrupt the payload with a zeroed EtherType?

Also, if a non-data frame ((skb->data[0] & 0x0f) !=3D 0x08) arrives with
hw_rxhdr->flags_is_80211_mpdu =3D=3D 0, the 802.11-to-Ethernet conversion is
skipped and raw 802.11 bytes are delivered to the Ethernet stack.

> diff --git a/drivers/net/wireless/aic/aic8800_fdrv/aicwf_tx.c b/drivers/n=
et/wireless/aic/aic8800_fdrv/aicwf_tx.c
> new file mode 100644
> index 0000000000000..a754a357b3b29
> --- /dev/null
> +++ b/drivers/net/wireless/aic/aic8800_fdrv/aicwf_tx.c
> @@ -0,0 +1,864 @@
[ ... ]
> +	if (is_multicast_sta(sta->sta_idx)) {
> +		txq =3D aicwf_txq_sta_get(sta, 0, aicwf_hw);
> +		if (pkt_req > txq->credits)
> +			pkt_req =3D txq->credits;
> +		txq->push_limit =3D pkt_req;
> +		sta->ps.sp_cnt[ps_id] =3D pkt_req;
> +		aicwf_txq_add_to_hw_list(txq);
> +	} else {
> +		int i, tid;
> +
> +		for (i =3D 0, tid =3D nx_tid_prio[0],
> +		     txq =3D aicwf_txq_sta_get(sta, tid, aicwf_hw);
> +		     i < NX_NB_TID_PER_STA;
> +		     i++, tid =3D nx_tid_prio[i], txq =3D aicwf_txq_sta_get(sta, tid, =
aicwf_hw)) {
> +			u16 txq_len =3D skb_queue_len(&txq->sk_list);
> +
> +			if (txq->ps_id !=3D ps_id)
> +				continue;
> +
> +			if (txq_len > txq->credits)
> +				txq_len =3D txq->credits;
> +
> +			if (txq_len =3D=3D 0)
> +				continue;

[Severity: Medium]
If signed s8 txq->credits is negative, does assigning it to u16 pkt_req or
txq_len wrap to 65408..65535 instead of clamping to 0?

Because any non-negative u16 (including 0) compares greater than a negative
s8 after promotion to int, this bypasses the txq_len =3D=3D 0 check, corrup=
ts
push_limit and sp_cnt, and schedules a negative-credit queue onto hwq->list.

[ ... ]

> +	if (((sw_txhdr->desc.host.flags & TXU_CNTRL_MGMT) &&
> +	     (*(skb->data + sw_txhdr->headroom) =3D=3D 0xd0 ||
> +	      *(skb->data + sw_txhdr->headroom) =3D=3D 0x10 ||
> +	      *(skb->data + sw_txhdr->headroom) =3D=3D 0x30)) ||
> +		    sw_txhdr->desc.host.ethertype =3D=3D cpu_to_be16(ETH_P_PAE) ||
> +		    sw_txhdr->desc.host.ethertype =3D=3D cpu_to_be16(0x88b4)) {

[Severity: Medium]
Why are Authentication (0xb0) and other management subtypes excluded from
need_cfm =3D 1 when the driver advertises NL80211_FEATURE_SK_TX_STATUS and
NL80211_FEATURE_SAE?

With need_cfm =3D 0, aicwf_sdio_aggr() frees the SKB immediately and
cfg80211_mgmt_tx_status() is never called for SAE Authentication frames,
violating the mgmt_tx contract and potentially stalling wpa_supplicant.

> +		sw_txhdr->need_cfm =3D 1;
> +		sw_txhdr->desc.host.hostid =3D
> +			(BIT(31) | aicwf_hw->sdio_env.txdesc_free_idx[0]);
> +		aicwf_sdio_host_txdesc_push(&aicwf_hw->sdio_env, 0, (long)skb);
> +		dev_dbg(aicwf_hw->dev, "need cfm ethertype:%8x,user_idx=3D%d, skb=3D%p=
\n",
> +			sw_txhdr->desc.host.ethertype,
> +			aicwf_hw->sdio_env.txdesc_free_idx[0], skb);
> +	} else {
> +		sw_txhdr->need_cfm =3D 0;
> +		sw_txhdr->desc.host.hostid =3D 0;
> +
> +		sw_txhdr->aicwf_vif->net_stats.tx_packets++;
> +		sw_txhdr->aicwf_vif->net_stats.tx_bytes +=3D sw_txhdr->frame_len;
> +		aicwf_hw->stats.last_tx =3D jiffies;
> +	}
> +	aicwf_frame_tx((void *)(aicwf_hw->sdiodev), skb);

[Severity: Medium]
Can aicwf_sdio_bus_txdata() failing with -ENOSR or BUS_DOWN_ST leave a
dangling skb pointer in sdio_env.tx_host_id[0][]?

aicwf_tx_push() records skb in tx_host_id before calling aicwf_frame_tx()
(which ignores errors), while aicwf_sdio_bus_txdata() frees sw_txhdr and pkt
on error without clearing that slot.  Separately,
aicwf_sdio_host_txdesc_push() overwrites unconfirmed slots on ring wraparou=
nd
without freeing the old skb and sw_txhdr.

[ ... ]

> +	/* check whether the current skb can be used */
> +	if (skb_shared(skb) || (skb_headroom(skb) < max_headroom) ||
> +	    (skb_cloned(skb) && (dev->priv_flags & IFF_BRIDGE_PORT))) {
> +		struct sk_buff *newskb =3D
> +			skb_copy_expand(skb, max_headroom, 0, GFP_ATOMIC);
> +		if (unlikely(!newskb))
> +			goto free;
> +
> +		dev_kfree_skb_any(skb);
> +
> +		skb =3D newskb;
> +	}

[Severity: High]
Does restricting cloned-SKB copying to IFF_BRIDGE_PORT corrupt cloned SKBs
and cause sw_txhdr double frees on normal station interfaces?

Station interfaces routinely receive cloned SKBs (for example from tcpdump =
or
tc mirred) without IFF_BRIDGE_PORT set.  Writing struct aicwf_txhdr into the
shared linear head overwrites the Ethernet header seen by other clones, and
two clones sharing a buffer overwrite each other's txhdr->sw_hdr pointer,
leaking the first sw_txhdr and double-freeing the second.  Using
skb_cow_head() avoids this.

> +	memcpy(&eth_t, skb->data, sizeof(struct ethhdr));

[Severity: Medium]
Can a short frame with skb->len < ETH_HLEN (for example via AF_XDP generic
TX, which bypasses dev_validate_header()) read out of bounds here?

memcpy() reads up to 13 bytes past skb->tail into desc->host, and the later
skb_pull(skb, 14) fails silently, which can also trigger skb_under_panic() =
in
skb_push() if headroom does not include hdr_pads.

> +	/* Get the STA id and TID information */
> +	sta =3D aicwf_get_tx_priv(aicwf_vif, skb, &tid);
> +	if (!sta)
> +		goto free;
> +
> +	txq =3D aicwf_txq_sta_get(sta, tid, aicwf_hw);
> +	if (txq->idx =3D=3D TXQ_INACTIVE)
> +		goto free;
[ ... ]
> +	spin_lock_bh(&aicwf_hw->tx_lock);
> +	if (aicwf_txq_queue_skb(skb, txq, aicwf_hw, false))
> +		aicwf_hwq_process(aicwf_hw, txq->hwq);
> +	spin_unlock_bh(&aicwf_hw->tx_lock);

[Severity: High]
Can races between TX submission and unlocked aicwf_txq_init()/deinit() cause
a NULL pointer dereference or leak SKBs on inactive TXQs?

aicwf_txq_init() runs without tx_lock and sets txq->idx before initializing
txq->sk_list and txq->hwq, while aicwf_rx_sm_connect_ind() publishes sta.ap
before calling aicwf_txq_sta_init():

CPU0 (aicwf_start_xmit)            CPU1 (busrx_thread)
                                   aicwf_rx_sm_connect_ind()
                                     vif->sta.ap =3D sta
                                     aicwf_txq_init()
                                       txq->idx =3D idx
if (txq->idx =3D=3D TXQ_INACTIVE) /* no */
spin_lock_bh(&hw->tx_lock)
aicwf_txq_queue_skb(skb, txq, ...)
  &txq->hwq->list  <-- NULL deref
                                       txq->hwq =3D hwq

Similarly, checking TXQ_INACTIVE outside tx_lock here and in
aicwf_start_mgmt_xmit() lets a concurrent aicwf_txq_deinit() finish flushing
before TX enqueues onto the inactive queue, and aicwf_txq_deinit() flushes
txq->sk_list outside tx_lock where it can race with re-initialization.

[ ... ]

> +void aicwf_txq_credit_update(struct aicwf_hw *aicwf_hw, int sta_idx, u8 =
tid,
> +			     s8 update)
> +{
[ ... ]
> +	txq =3D aicwf_txq_sta_get(sta, tid, aicwf_hw);
> +	if (txq->idx !=3D TXQ_INACTIVE && txq->sta =3D=3D sta) {
> +		if (txq->credits <=3D 0)
> +			aicwf_txq_stop(txq, AICWF_TXQ_STOP_FULL);
> +		else
> +			aicwf_txq_start(txq, AICWF_TXQ_STOP_FULL);
> +	}

[Severity: High]
Does ignoring the update parameter here break TXQ credit flow control and l=
et
s8 txq->credits overflow into skb_queue_extract() list corruption?

txq->credits is initialized to 64, never decremented in aicwf_tx_push(), and
never updated here (and out-of-range tid is not rejected before
aicwf_txq_sta_get()).  Meanwhile, aicwf_tx_retry() unconditionally incremen=
ts
txq->credits++, so after 64 retries on EAPOL or WAPI frames, s8 txq->credits
wraps to -128 and aicwf_hwq_process() passes negative credits into
skb_queue_extract(), corrupting txq->sk_list and crashing the kernel.

> diff --git a/drivers/net/wireless/aic/aic8800_fdrv/aicwf_txq.c b/drivers/=
net/wireless/aic/aic8800_fdrv/aicwf_txq.c
> new file mode 100644
> index 0000000000000..bcd3640d76bb3
> --- /dev/null
> +++ b/drivers/net/wireless/aic/aic8800_fdrv/aicwf_txq.c
> @@ -0,0 +1,797 @@
[ ... ]
> +	/* If too many buffer are queued for this TXQ stop netdev queue */
> +	if (txq->ndev_idx !=3D NDEV_NO_TXQ &&
> +	    (skb_queue_len(&txq->sk_list) > AICWF_NDEV_FLOW_CTRL_STOP)) {
> +		txq->status |=3D AICWF_TXQ_NDEV_FLOW_CTRL;
> +		netif_stop_subqueue(txq->ndev, txq->ndev_idx);
> +	}

[Severity: Medium]
Can netdev subqueue backpressure ever engage under sustained TX when
txq->sk_list immediately drains into the 8192-SKB SDIO queue?

Because txq->credits is never decremented, frames pile up in
sdiodev->tx_priv->txq until aicwf_sdio_bus_txdata() silently tail-drops them
with -ENOSR while aicwf_tx_push() already counted them as transmitted and
aicwf_start_xmit() returns NETDEV_TX_OK without incrementing tx_dropped.
Also, AICWF_NDEV_FLOW_CTRL_STOP and AICWF_NDEV_FLOW_CTRL_RESTART are both 6=
4,
leaving zero hysteresis when txq->sk_list does buffer.

[ ... ]

> +static void skb_queue_extract(struct sk_buff_head *list,
> +			      struct sk_buff_head *head, int nb_elt)
> +{
> +	int i;
> +	struct sk_buff *first, *last, *ptr;
> +
> +	ptr =3D list->next;
> +	first =3D ptr;
> +	for (i =3D 0; i < nb_elt; i++)
> +		ptr =3D ptr->next;
> +
> +	last =3D ptr->prev;
> +
> +	/* unlink nb_elt in list */
> +	list->qlen -=3D nb_elt;
> +	list->next =3D ptr;
> +	ptr->prev =3D (struct sk_buff *)list;
> +
> +	/* append nb_elt at end of head */
> +	head->qlen +=3D nb_elt;
> +	last->next =3D (struct sk_buff *)head;
> +	head->prev->next =3D first;
> +	first->prev =3D head->prev;
> +	head->prev =3D last;
> +}

[Severity: High]
If nb_elt <=3D 0 reaches skb_queue_extract() (for instance after s8 txq->cr=
edits
wraps from 127 to -128 in aicwf_tx_retry()), does this corrupt both queue
heads and dequeue &txq->sk_list as a struct sk_buff?

With nb_elt <=3D 0, the loop runs zero times so last becomes (struct sk_buf=
f *)
list, linking &txq->sk_list onto stack-local sk_list_push and pointing
txq->sk_list.next at sk_list_push.  The subsequent __skb_dequeue() loop in
aicwf_hwq_process() then passes &txq->sk_list to aicwf_tx_push(), crashing
when dereferencing txhdr->sw_hdr.

[ ... ]

> +		while ((skb =3D __skb_dequeue(&sk_list_push)) !=3D NULL) {
> +			txhdr =3D (struct aicwf_txhdr *)skb->data;
> +			aicwf_tx_push(aicwf_hw, txhdr, 0);
> +		}

[Severity: Medium]
Does calling aicwf_tx_push() -> aicwf_sdio_bus_txdata() per packet while
holding aicwf_hw->tx_lock cause N - 1 redundant wakeup and PM cycles on eve=
ry
TX burst?

aicwf_sdio_bus_txdata() calls complete(&bus_if->bustx_trgg) for every SKB,
while sdio_bustx_thread() consumes only one completion per full queue drain
in aicwf_sdio_tx_process().  The remaining N - 1 completions force empty
iterations that each acquire ws_tx->lock and wake activity_waitq; coalescing
wakeups on empty-to-non-empty transitions or using wait_event_interruptible=
()
would avoid this churn.

[ ... ]

> +			if (txq->pkt_sent > hwq->size) {
> +				txq->pkt_sent =3D 0;
> +				list_rotate_left(&hwq->list);
> +			}

[Severity: Medium]
Does calling list_rotate_left(&hwq->list) inside list_for_each_entry_safe()
revisit queues in the same pass or rotate the wrong TXQ?

list_rotate_left() always moves the head of hwq->list rather than txq: when
the head rotates to the tail, the next iteration visits it again under
tx_lock, and when a non-head txq triggers rotation, an unrelated head TXQ is
rotated instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797474519.gi=
t.yanli.yang@bedmex.com?part=3D3
