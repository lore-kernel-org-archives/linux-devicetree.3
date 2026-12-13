Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797153742;
	b=pgZflxbaS0dO0JAvLjQgPGONhb61wxLI09N9940DfydRhqyap77prA66XLT4zK4tG7kA
	 WZ8A8RAhEvCxoW0iV7mK2P3orkFLCYRhJXULdRDO7CL0LzbRpLasIFkibMwnKN0RJW92Z
	 SPPlhTlmwYCWFnb0tjOCR+cgoX+c2lrWTPGgUiZ1HbBAU9SO7SalfcWCv+5f7S/Z7I89w
	 l7RtSpNL376NPiXaxKs76nfUkep4mPOKdNcY1nfWnfRCGb3f5ZAs4/iX+vKvZ3CH8JfPG
	 9ng4qNIfrs7P4Biv22ie2IlccRRLloO2ZJJsFQ+ZSJlMOqpDGI8yw2lCdAzEU+vlJgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153742;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GEBKucia4ZvsF2zvBUSdV2zele91d7Ho96UiFITBC/k=;
	b=kAUu/Kbok82P+skKcDGPPEx/6IPxjWX2HzyvUtdAGKlul8nS/dwKuedOXllC6O4hXJRS
	 ETBieyR44w/6pQ5ICQ3AHOLmDi1XzZ3OH2qUHB9pA8Hg8cTjm+jiztShzUnLwDrqPuflf
	 OlXdj7CgWBPr0rlg3Ru2z84nkx6x2L2zwQhKW93J4pgvilnR1aZd33urw6i02kM6E2E5/
	 lyiU3LsC8KziT+kM/QyKUQmF3Jn5lzUEaem6mPZjDJonW5rP5/o5eND+78p/WPEw2w1wz
	 MMwyY8REHlkK82fCNKQD8TsnGPVVSDoOARmrKMZ/N/LOEEkQbEOpX1QTgPNf1hsrhjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WSqH4ksG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1849606A32C
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 09:22:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WSqH4ksG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C91D1F00936;
	Sun, 13 Dec 2026 09:22:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797153741;
	bh=GEBKucia4ZvsF2zvBUSdV2zele91d7Ho96UiFITBC/k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WSqH4ksGXqWZDfsLqr0PHNgkw5gqLuvohh491+Vn8t6XGxTOS0CqSxRVVUvCU89Kx
	 iT4MMugEE0udi4g6nk8AKIyt6TKNLduFplkz1rSzSknuzGQrO3LJLhJWx25mQQgo3B
	 eU9n+1fsqCKdtPSVxpH1WCeEELjBOHPmfeoXUcnQSFlmBIg7yPwUr5zExHU92P51EQ
	 yGCpJePgeKrqVTacfBc7VcDXmx9jo47YNSCvgChV+ymGcP2yLYK7tnAS882Q+/qNS7
	 BT/HkH8rRlXDmNUGkCLPz3LXGKyHpxGXPJtbW2ztq+Kvsg7nEoC6sC/+jsAZ8rf+9m
	 s5nvo1epUchGA==
Message-ID: <sashiko-outbox-266545@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/6] soc: mediatek: Add the MT6983 tinysys SCP driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-aries-scp-v1-3-c971ecd4f07f@yahoo.com>
References: <20261213-aries-scp-v1-0-c971ecd4f07f@yahoo.com>
 <20261213-aries-scp-v1-3-c971ecd4f07f@yahoo.com>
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
Date: Sun, 13 Dec 2026 09:22:21 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] soc: mediatek: UAF and NULL deref on scp_release_channels()
  teardown
- [High] soc: mediatek: stack UAF in mtk_tinysys_scp_ipi_send() via
  mailbox
- [Medium] soc: mediatek: mtk_tinysys_scp_probe() swallows infracfg
  syscon errors
- [Medium] soc: mediatek: scp_awake() leaks awake_count and send ignores
  failure
- [Medium] soc: mediatek: duplicate MTK_SCP_EVENT_READY race on notifier
  register
- [Medium] soc: mediatek: mtk_tinysys_scp_get() lacks lock, driver
  check, and pin
- [Low] soc: mediatek: MTK_TINYSYS_SCP omits select MFD_SYSCON
- [Low] soc: mediatek: host-endian payload reads in SCP ready/error
  handlers
- [Low] soc: mediatek: unused MTK_SCP_EVENT_STOP and undocumented SCP
  public API
--

commit 0cac981a3f53c1a638a9a277a72e73bf38bb3917
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

soc: mediatek: Add the MT6983 tinysys SCP driver

This commit adds a platform driver for the MediaTek MT6983 tinysys System
Companion Processor, releasing the RISC-V core from reset via SMC and
exposing IPI send, receive, and ready-notifier APIs over mtk-vcp-mailbox to
child devices.

> diff --git a/drivers/soc/mediatek/Kconfig b/drivers/soc/mediatek/Kconfig
> index d7293977f06e8..152f2fb65b8d0 100644
> --- a/drivers/soc/mediatek/Kconfig
> +++ b/drivers/soc/mediatek/Kconfig
> @@ -16,6 +16,17 @@ config MTK_CMDQ
>  	  driver. The CMDQ is used to help read/write registers with critical
>  	  time limitation, such as updating display configuration during the
>  	  vblank.
> +config MTK_TINYSYS_SCP
> +	tristate "MediaTek Tinysys SCP support"
> +	depends on ARM64
> +	select MAILBOX
> +	select MTK_VCP_MBOX

[Severity: Low]
Should MTK_TINYSYS_SCP also select MFD_SYSCON?

When CONFIG_MFD_SYSCON is disabled, syscon_regmap_lookup_by_phandle() compi=
les
to a stub returning ERR_PTR(-ENOTSUPP), which mtk_tinysys_scp_probe() turns
into NULL and silently disables the infracfg awake handshake.

> diff --git a/drivers/soc/mediatek/mtk-tinysys-scp.c b/drivers/soc/mediate=
k/mtk-tinysys-scp.c
> new file mode 100644
> index 0000000000000..655072d869c84
> --- /dev/null
> +++ b/drivers/soc/mediatek/mtk-tinysys-scp.c

[ ... ]

> +/* Keep the SCP from entering its sleep state while the AP talks to it. =
*/
> +static int scp_awake(struct mtk_tinysys_scp *scp, bool lock)
> +{
> +	u32 bit =3D lock ? AP_AWAKE_LOCK : AP_AWAKE_UNLOCK;
> +	u32 val =3D 0;
> +	int ret;
> +
> +	if (!scp->infracfg)
> +		return 0;
> +
> +	guard(mutex)(&scp->awake_lock);
> +	if (lock && scp->awake_count++ > 0)
> +		return 0;
> +	if (!lock && --scp->awake_count > 0)
> +		return 0;
> +
> +	/*
> +	 * The SCP clears the request bit once it has handled it, or the
> +	 * whole magic if it reset meanwhile, which is a failure too.
> +	 */
> +	regmap_write(scp->infracfg, INFRA_IRQ_SET, AP_AWAKE_MAGIC | bit);
> +	ret =3D regmap_read_poll_timeout(scp->infracfg, INFRA_IRQ_SET, val,
> +				       (val & AP_AWAKE_MAGIC) !=3D AP_AWAKE_MAGIC ||
> +				       !(val & bit), 10, 20 * USEC_PER_MSEC);
> +	if (!ret && (val & AP_AWAKE_MAGIC) !=3D AP_AWAKE_MAGIC)
> +		ret =3D -EIO;
> +	regmap_write(scp->infracfg, INFRA_IRQ_CLEAR, AP_AWAKE_MAGIC | bit);
> +	if (ret)
> +		dev_err_ratelimited(scp->dev, "awake %s failed (%#x): %d\n",
> +				    lock ? "lock" : "unlock", val, ret);
> +	return ret;
> +}

[Severity: Medium]
Can scp_awake() leave scp->awake_count elevated when the awake-lock handsha=
ke
fails?

If regmap_read_poll_timeout() times out or the SCP resets and clears
AP_AWAKE_MAGIC, scp->awake_count remains incremented at 1.  Because
mtk_tinysys_scp_ipi_send() ignores the return value of scp_awake(scp, true)
and sends anyway, a concurrent sender on another mailbox sees awake_count >=
 0
and skips waking the SCP while the failing thread stalls in the mailbox and
then issues a mismatched unlock.

Decrement scp->awake_count on lock failure and check the return value of
scp_awake(scp, true) in mtk_tinysys_scp_ipi_send() before calling
mbox_send_message().

> +int mtk_tinysys_scp_ipi_send(struct mtk_tinysys_scp *scp, unsigned int i=
d,
> +			     const void *data, unsigned int len)
> +{
> +	struct scp_pin *pin =3D scp_find_send(scp, id);
> +	u32 buf[MTK_VCP_MBOX_SLOT_MAX_SIZE / 4] =3D {};
> +	struct mtk_ipi_info info;
> +	struct scp_mbox *mb;
> +	int ret;
> +
> +	if (!pin)
> +		return -ENOENT;
> +	if (len > pin->desc->size * SCP_SLOT_SIZE)
> +		return -EMSGSIZE;
> +	if (!READ_ONCE(scp->ready))
> +		return -ENODEV;
> +
> +	memcpy(buf, data, len);
> +	info.msg =3D buf;
> +	/* mtk-vcp-mailbox copies @len 32-bit words */
> +	info.len =3D pin->desc->size;
> +	info.id =3D id;
> +	info.index =3D pin->index;
> +	info.slot_ofs =3D pin->offset * SCP_SLOT_SIZE;
> +
> +	mb =3D &scp->mbox[pin->desc->mbox];
> +	mutex_lock(&mb->lock);
> +	scp_awake(scp, true);
> +	ret =3D mbox_send_message(mb->chan, &info);
> +	scp_awake(scp, false);
> +	mutex_unlock(&mb->lock);
> +
> +	return ret < 0 ? ret : 0;
> +}

[Severity: High]
Can passing stack-allocated info and buf to mbox_send_message() cause a sta=
ck
use-after-free on timeout or retry?

If a previous timeout leaves BIT(pin->index) set in the mailbox hardware, t=
he
next mtk_tinysys_scp_ipi_send() hits -EBUSY in mtk_vcp_mbox_send_data().
msg_submit() leaves &info queued in chan->msg_data[], and when
wait_for_completion_timeout() expires after 100 ms, tx_tick() retries
msg_submit() right before mbox_send_message() returns -ETIME and this stack
frame unwinds.

If the hardware bit cleared during the wait, msg_submit() installs &info as
chan->active_req and starts poll_hrt, so txdone_hrtimer() ->
mtk_vcp_mbox_last_tx_done() dereferences the freed stack pointer in hardirq
context.  If the bit is still set, &info stays queued in chan->msg_data[] a=
nd
the next send passes corrupted stack data to mtk_vcp_mbox_send_data().

Store the mtk_ipi_info and message buffer in struct scp_mbox instead of on
the stack, or ensure the mailbox channel cannot retain the pointer past
return.

[ ... ]

> +int mtk_tinysys_scp_register_notifier(struct mtk_tinysys_scp *scp,
> +				      struct notifier_block *nb)
> +{
> +	int ret;
> +
> +	mutex_lock(&scp->notifier_lock);
> +	ret =3D blocking_notifier_chain_register(&scp->notifier, nb);
> +	if (!ret && READ_ONCE(scp->ready))
> +		nb->notifier_call(nb, MTK_SCP_EVENT_READY, NULL);
> +	mutex_unlock(&scp->notifier_lock);
> +	return ret;
> +}

[Severity: Medium]
Can mtk_tinysys_scp_register_notifier() deliver MTK_SCP_EVENT_READY twice to
the same consumer?

Both scp_handle_ready() and scp_boot() set scp->ready via xchg() and schedu=
le
ready_work outside scp->notifier_lock.  On driver rebind when core0 is alre=
ady
running, devm_of_platform_populate() can probe a child driver before
ready_work runs:

CPU0                              CPU1 (kworker)
scp_boot()
  xchg(&scp->ready, true)
  schedule_work(&scp->ready_work)
devm_of_platform_populate()
  mtk_tinysys_scp_register_notifier()
    mutex_lock(&scp->notifier_lock)
    blocking_notifier_chain_register(...)
    nb->notifier_call(...)        <-- 1st READY
    mutex_unlock(&scp->notifier_lock)
                                  scp_ready_work()
                                    mutex_lock(&scp->notifier_lock)
                                    blocking_notifier_call_chain(...)
                                      <-- 2nd READY

Setting scp->ready inside scp_ready_work() under scp->notifier_lock (with a
separate flag to deduplicate schedule_work()) prevents the duplicate
notification.

[ ... ]

> +struct mtk_tinysys_scp *mtk_tinysys_scp_get(struct device *dev)
> +{
> +	struct mtk_tinysys_scp *scp =3D NULL;
> +	struct platform_device *pdev;
> +	struct device_node *np;
> +
> +	np =3D of_parse_phandle(dev->of_node, "mediatek,scp", 0);
> +	if (!np)
> +		np =3D of_node_get(dev->parent ? dev->parent->of_node : NULL);
> +	if (!np)
> +		return ERR_PTR(-ENODEV);
> +
> +	pdev =3D of_find_device_by_node(np);
> +	of_node_put(np);
> +	if (!pdev)
> +		return ERR_PTR(-EPROBE_DEFER);
> +
> +	scp =3D platform_get_drvdata(pdev);
> +	put_device(&pdev->dev);
> +	return scp ?: ERR_PTR(-EPROBE_DEFER);
> +}

[Severity: Medium]
Can mtk_tinysys_scp_get() return a freed or soon-to-be-freed struct
mtk_tinysys_scp?

It reads platform_get_drvdata(pdev) without holding device_lock(&pdev->dev)
and drops the device reference immediately, without adding a device link or
providing a paired put API.  During driver unbind or probe failure (since
platform_set_drvdata() runs before scp_boot()), device_unbind_cleanup() fre=
es
devm-allocated scp before clearing drvdata, leaving a phandle consumer with=
 a
dangling pointer.

It also never verifies that pdev->dev.driver =3D=3D &mtk_tinysys_scp_driver=
.driver,
so a mediatek,scp phandle or dev->parent fallback pointing at an unrelated
platform device casts that driver's private data to struct mtk_tinysys_scp =
*.

[ ... ]

> +static void scp_handle_ready(void *priv, const void *data, unsigned int =
len)
> +{
> +	struct mtk_tinysys_scp *scp =3D priv;
> +
> +	dev_dbg(scp->dev, "firmware ready (image size %#x)\n",
> +		*(const u32 *)data);
> +	if (!xchg(&scp->ready, true))
> +		schedule_work(&scp->ready_work);
> +}
> +
> +static void scp_handle_error(void *priv, const void *data, unsigned int =
len)
> +{
> +	struct mtk_tinysys_scp *scp =3D priv;
> +	const u32 *d =3D data;
> +
> +	dev_err(scp->dev, "firmware error info: case %u sensor %u\n",
> +		d[0], d[1]);
> +}

[Severity: Low]
Should these handlers convert the payload words with le32_to_cpu()?

mtk_vcp_mbox_irq_thread() copies the mailbox SRAM with __ioread32_copy(),
which preserves the little-endian layout written by the RISC-V firmware, so
direct u32 reads print byte-swapped values on CONFIG_CPU_BIG_ENDIAN ARM64
kernels.

[ ... ]

> +static void scp_release_channels(void *data)
> +{
> +	struct mtk_tinysys_scp *scp =3D data;
> +	unsigned int i;
> +
> +	for (i =3D 0; i < scp->data->num_mbox; i++)
> +		if (!IS_ERR_OR_NULL(scp->mbox[i].chan))
> +			mbox_free_channel(scp->mbox[i].chan);
> +	cancel_work_sync(&scp->ready_work);
> +}

[Severity: High]
Can unbinding the driver or failing devm_of_platform_populate() after
scp_boot() cause a NULL pointer dereference or use-after-free from the
mailbox IRQ?

mtk-vcp-mailbox enables its threaded IRQ at probe time and provides no
.startup or .shutdown callbacks in mtk_vcp_mbox_chan_ops, while scp_boot()
leaves the SCP firmware running across unbind.  mbox_free_channel() clears
chan->cl without disabling or synchronizing mtk_vcp_mbox_irq_thread():

CPU0                              CPU1 (irq thread)
scp_release_channels()
  mbox_free_channel()
    chan->cl =3D NULL
                                  mtk_vcp_mbox_irq_thread()
                                    mbox_chan_received_data()
                                      chan->cl->rx_callback(...)
                                        <-- NULL dereference
  cancel_work_sync(&scp->ready_work)
devres_release_all()
  kfree(scp)

An in-flight scp_mbox_rx() can also access freed scp state or re-queue
ready_work after cancel_work_sync() concurrently with devres teardown.
Implementing .startup and .shutdown in mtk-vcp-mailbox to enable and
disable/synchronize the IRQ would quiesce callbacks before
mbox_free_channel() returns.

[ ... ]

> +	scp->infracfg =3D syscon_regmap_lookup_by_phandle(dev->of_node,
> +							"mediatek,infracfg");
> +	if (IS_ERR(scp->infracfg)) {
> +		dev_warn(dev, "no infracfg, no awake handshake\n");
> +		scp->infracfg =3D NULL;
> +	}

[Severity: Medium]
Should this propagate errors from syscon_regmap_lookup_by_phandle() with
dev_err_probe() instead of clearing scp->infracfg?

The DT binding marks mediatek,infracfg as required, and
syscon_regmap_lookup_by_phandle() can return -EPROBE_DEFER if the infracfg
syscon is not registered yet.  Swallowing the error permanently disables
scp_awake() for the lifetime of the device.

> diff --git a/include/linux/soc/mediatek/mtk-tinysys-scp.h b/include/linux=
/soc/mediatek/mtk-tinysys-scp.h
> new file mode 100644
> index 0000000000000..65eb076802dfd
> --- /dev/null
> +++ b/include/linux/soc/mediatek/mtk-tinysys-scp.h

[ ... ]

> +/* notifier events */
> +#define MTK_SCP_EVENT_READY	0
> +#define MTK_SCP_EVENT_STOP	1
> +
> +typedef void (*mtk_tinysys_scp_ipi_handler_t)(void *priv, const void *da=
ta,
> +					       unsigned int len);
> +
> +struct mtk_tinysys_scp *mtk_tinysys_scp_get(struct device *dev);
> +int mtk_tinysys_scp_ipi_register(struct mtk_tinysys_scp *scp, unsigned i=
nt id,
> +				 mtk_tinysys_scp_ipi_handler_t handler,
> +				 void *priv);
> +void mtk_tinysys_scp_ipi_unregister(struct mtk_tinysys_scp *scp,
> +				    unsigned int id);
> +int mtk_tinysys_scp_ipi_send(struct mtk_tinysys_scp *scp, unsigned int i=
d,
> +			     const void *data, unsigned int len);
> +unsigned int mtk_tinysys_scp_ipi_size(struct mtk_tinysys_scp *scp,
> +				      unsigned int id);
> +int mtk_tinysys_scp_register_notifier(struct mtk_tinysys_scp *scp,
> +				      struct notifier_block *nb);
> +void mtk_tinysys_scp_unregister_notifier(struct mtk_tinysys_scp *scp,
> +					 struct notifier_block *nb);

[Severity: Low]
Is MTK_SCP_EVENT_STOP intentionally unused, and should these exported APIs
have kernel-doc comments?

MTK_SCP_EVENT_STOP is never emitted anywhere in the driver, including during
unbind in scp_release_channels().  The seven exported functions also lack
documentation for their locking, callback context (IPI handlers run under
scp->handler_lock and notifier_call runs synchronously under
scp->notifier_lock during registration), and lifetime expectations
(mtk_tinysys_scp_get() has no paired put helper).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-scp-=
v1-0-c971ecd4f07f@yahoo.com?part=3D3
