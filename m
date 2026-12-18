Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603627;
	b=M5HFJerAYiygmbYLQI4nSY65fhD8/hMvfhzVPfyxlyODL3FZNFMK1MlJgpWrQUDAw9YP
	 mwP4aEMuDT/3h7W/JDzw6AYKbxpnjOQyzcurexTN5GLEc2C4nus3DvyWSeqdDYrZV/5Hw
	 BUrJV+b17LLnbH8oVJYz4vIcyD4h4iLjgmpc4SW5J+HpufP4EpWeBoV7H4wosnBAOrtrm
	 oBD2+W/0okev268ETaKCV3X10lnMW80vur97cVb92DVt+GtT/fizc2oLKuuNYq6ER2obm
	 vRxj2KIzi2H07tG4UXopZebxp5aDBJqryPGUtrooBtF4GaWcChaNVIUYoKQIew44BoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603627;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DjkKDoHu/3sS+KUl8ozHonPIoDDfWzo5InOkAb0VGHk=;
	b=yilNYHZzdIN3fH4GJkL3YGB6lSfzvv7dIcfVTE7eeB+LDNc0CU6mOtRv1rUeN9QY9fyO
	 eaeKyOPTsKqygUgeA/P1cDN1ise0OK2ieaxPKNlB1GwfyDY33qQNRKqEZX9k7hoMmYhyc
	 sCD+yPhgdoFU/bGL5rd/5Lt2uWO0s+nU4XUg2pfz0KQJ5+tdxpJaPglLXHkXPeJq37M0R
	 J7EWYVcYZID6ljVBiSH3nx6coSli9XIY1MqA+FbkCOJ5XbuAnelfMsTobfDsVbPaFI0G2
	 Ezvbq9vbBd740s9m4SvYHi264jcxkbuWSE5XaYJttw12QzTPgOPLYpolu3afprods/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ip84SFUw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83F41606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:20:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ip84SFUw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE1EA1F000DB;
	Fri, 18 Dec 2026 14:20:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797603627;
	bh=DjkKDoHu/3sS+KUl8ozHonPIoDDfWzo5InOkAb0VGHk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ip84SFUw7mZCcrOlFd/eoCv8KR+6ojbBW6m/nketGAlaHLHN6dfCAH4eFSeJW1KDN
	 /AAjbJAl2RVuZ1xqadXI8RY2R2Y9Z02CnUPP/GyTytctu7qW5yXq3+rUMNR8sx6Fym
	 rsCJ32vZfxVXOot8vx+BhhSty/D4lAa+d2+7MNHDizwdbYFBgaBO7EHN1ua2NJCw/x
	 zqRTSrp7PRCgHZgk+IYxP8owuEX5EhM3KPjw2dt0LRxDYy4KI6IBizLE2lTjyfKlR7
	 foqi6Cd7m5wZiJxp+R3mXQ+sZycjFNNWfRdzFDYg8Qns/3n8Lrt7UIp8GY5aS1rndk
	 SSRIuoqQfqO6w==
Message-ID: <sashiko-outbox-277894@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 2/4] net: pse-pd: si3474: add interrupt support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniel Golle" <daniel@makrotopia.org>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <10f29f3c198598ff918d687eccd07093872b7485.1797515533.git.daniel@makrotopia.org>
References: <cover.1797515533.git.daniel@makrotopia.org>
 <10f29f3c198598ff918d687eccd07093872b7485.1797515533.git.daniel@makrotopia.org>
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
Date: Fri, 18 Dec 2026 14:20:26 +0000

Thank you for your contribution! Sashiko AI review found 18 potential
issues to consider:
- [High] net: pse-pd: si3474: si3474_pi_map_event() re-powers ports on
  fault
- [Medium] net: pse-pd: si3474_map_event() returns IRQ_NONE and
  zero-event notifs
- [Medium] net: pse-pd: si3474 misses unpowered PD disconnect and stale
  class_pis
- [Medium] net: pse-pd: si3474: si3474_setup_irq() misuses private pw_d
  pointer
- [Medium] net: pse-pd: si3474: si3474_pi_hosted_init() leaves AUTO PIs
  in AUTO mode
- [Medium] net: pse-pd: si3474: missing DISCONNECTION on fault/supply
  shutdown
- [Medium] net: pse-pd: si3474: si3474_pi_fet_change() stale clear and
  ignored errors
- [Medium] net: pse-pd: si3474: si3474_pi_map_event() queues zero-event
  notifications
- [Medium] net: pse-pd: si3474: si3474_pi_power_off() clears pending_pis
  prematurely
- [Medium] pse-pd: si3474: si3474_pi_power_on() mutates state before
  fallible I2C writes
- [Medium] pse-pd: si3474: non-hosted si3474_pi_disable() leaves
  class_pis set
- [Medium] pse-pd: si3474: si3474_pi_fet_change() ignores I2C errors on
  forced power-off
- [Medium] pse-pd: si3474: si3474_setup_irq() never masks
  INTERRUPT_MASK_REG on teardown
- [Medium] pse-pd: si3474: si3474_setup_irq() races with PSE ops without
  pcdev->lock
- [Medium] pse-pd: si3474: periodic INT_CLASS_DONE causes I2C storm and
  IRQ_NONE returns
- [Medium] pse-pd: si3474: edge-triggered INTb can wedge at probe or
  during IRQ handling
- [Medium] pse-pd: si3474: si3474_pi_map_event() conflict fallback
  sticks port off
- [Low] net: pse-pd: si3474: stale fault_pis on non-hosted AUTO-mode PIs
--

commit 0a3706f880073af49363f83784f88dcef3c18eb7
Author: Daniel Golle <daniel@makrotopia.org>

net: pse-pd: si3474: add interrupt support

This commit adds INTb interrupt support to the Si3474 PSE driver to report
over-current, over-temperature, classification, and disconnection events to
the PSE core.  For hosted PIs in a power domain, it switches them to
SEMI_AUTO mode and controls power with pushbutton commands.

> diff --git a/drivers/net/pse-pd/si3474.c b/drivers/net/pse-pd/si3474.c
> index c18df3c2ceb6e..966a47cd026e2 100644
> --- a/drivers/net/pse-pd/si3474.c
> +++ b/drivers/net/pse-pd/si3474.c

[ ... ]

> @@ -216,11 +332,15 @@ static int si3474_pi_get_pw_status(struct pse_contr=
oller_dev *pcdev, int id,
> =20
>  	delivering =3D ret & (CHAN_UPPER_BIT(chan0) | CHAN_UPPER_BIT(chan1));
> =20
> -	if (delivering)
> +	if (delivering) {
> +		clear_bit(id, &priv->fault_pis);
>  		pw_status->c33_pw_status =3D
>  			ETHTOOL_C33_PSE_PW_D_STATUS_DELIVERING;
> -	else
> +	} else if (test_bit(id, &priv->fault_pis)) {
> +		pw_status->c33_pw_status =3D ETHTOOL_C33_PSE_PW_D_STATUS_FAULT;
> +	} else {
>  		pw_status->c33_pw_status =3D ETHTOOL_C33_PSE_PW_D_STATUS_DISABLED;
> +	}

[Severity: Low]
Can priv->fault_pis stay set indefinitely on a non-hosted AUTO-mode PI after
it recovers from an over-current fault?

For non-hosted PIs, pse_isr() never calls si3474_pi_enable() or
si3474_pi_disable(), and si3474_pi_map_event() never clears fault_pis.  If
the port recovers autonomously and the PD is later unplugged before
si3474_pi_get_pw_status() is polled, ethtool --show-pse will keep reporting
ETHTOOL_C33_PSE_PW_D_STATUS_FAULT on an idle healthy port.

[ ... ]

> @@ -295,6 +415,68 @@ static int si3474_setup_pi_matrix(struct pse_control=
ler_dev *pcdev)
>  	return ret;
>  }
> =20
> +static int si3474_pi_power_on(struct si3474_priv *priv, int id)
> +{
> +	struct i2c_client *client;
> +	u8 chan0, chan1;
> +	int ret;
> +
> +	si3474_get_channels(priv, id, &chan0, &chan1);
> +	client =3D si3474_get_chan_client(priv, chan0);
> +
> +	ret =3D si3474_pi_enabled(priv, chan0, chan1);
> +	if (ret < 0)
> +		return ret;
> +
> +	set_bit(id, &priv->power_pis);
> +	clear_bit(id, &priv->fault_pis);
> +
> +	/* A second PB_POWER_ON during the power-up sequence trips ILIM */
> +	if (ret || test_bit(id, &priv->pending_pis))
> +		return 0;
> +
> +	ret =3D si3474_pi_semi_auto(priv, chan0, chan1);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D i2c_smbus_write_byte_data(client, PB_POWER_ENABLE_REG,
> +					CHAN_BIT(chan0) | CHAN_BIT(chan1));
> +	if (ret)
> +		return ret;
> +
> +	set_bit(id, &priv->pending_pis);
> +
> +	return 0;
> +}

[Severity: Medium]
Should priv->power_pis and priv->fault_pis be updated only after the I2C
writes succeed?

If si3474_pi_semi_auto() or the PB_POWER_ENABLE_REG write fails, the core
treats the enable as failed, but priv->power_pis stays set and an active
priv->fault_pis is lost.  A stale power_pis bit then prevents
si3474_pi_fet_change() from turning off an unintended power-on.

> +static int si3474_pi_power_off(struct si3474_priv *priv, int id)
> +{
> +	struct i2c_client *client;
> +	u8 chan0, chan1;
> +	int ret;
> +
> +	si3474_get_channels(priv, id, &chan0, &chan1);
> +	client =3D si3474_get_chan_client(priv, chan0);
> +
> +	ret =3D si3474_pi_semi_auto(priv, chan0, chan1);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D i2c_smbus_write_byte_data(client, PB_POWER_ENABLE_REG,
> +					CHAN_UPPER_BIT(chan0) |
> +					CHAN_UPPER_BIT(chan1));
> +	if (ret)
> +		return ret;
> +
> +	clear_bit(id, &priv->power_pis);
> +	clear_bit(id, &priv->pending_pis);
> +	clear_bit(id, &priv->fault_pis);
> +	clear_bit(id, &priv->class_pis);
> +
> +	/* PB_POWER_OFF also clears DETECT_CLASS_ENABLE */
> +	return si3474_pi_semi_auto(priv, chan0, chan1);
> +}

[Severity: Medium]
Does clearing priv->pending_pis here defeat the duplicate PB_POWER_ON guard
while a power-up is still in flight?

As si3474_pi_fet_change() notes, PB_POWER_OFF does not cancel an in-progress
PB_POWER_ON.  If a hosted PI is disabled and quickly re-enabled via ethtool
before the FET closes, pse_pi_enable() sees isr_pd_detected still set and
calls si3474_pi_power_on(); with pending_pis already cleared, it issues a
second PB_POWER_ON and trips ILIM.

[ ... ]

> @@ -361,6 +551,8 @@ static int si3474_pi_disable(struct pse_controller_de=
v *pcdev, int id)
>  	if (ret)
>  		return ret;
> =20
> +	clear_bit(id, &priv->fault_pis);
> +
>  	return 0;
>  }

[Severity: Medium]
Should this non-hosted disable path also clear priv->class_pis, as
si3474_pi_power_off() does?

Entering SHUTDOWN does not emit a DC disconnect event, while
si3474_pi_map_event() deduplicates classification via priv->class_pis for
all PIs.  Leaving class_pis set suppresses the next
ETHTOOL_C33_PSE_EVENT_CLASSIFICATION notification after the PI is
re-enabled.

[ ... ]

> @@ -468,6 +660,273 @@ static int si3474_pi_get_actual_pw(struct pse_contr=
oller_dev *pcdev, int id)
>  	return DIV_ROUND_CLOSEST_ULL(tmp_64, 1000000000);
>  }
> =20
> +static int si3474_events_read(struct i2c_client *client,
> +			      struct si3474_events *ev)
> +{
> +	s32 ret;
> +
> +	ret =3D i2c_smbus_read_byte_data(client, INTERRUPT_REG);
> +	if (ret < 0)
> +		return ret;
> +
> +	if (!(ret & SI3474_INT_MASK))
> +		return 0;
> +
> +	ret =3D i2c_smbus_read_byte_data(client, POWER_EVENT_COR_REG);
> +	if (ret < 0)
> +		return ret;
> +	ev->power =3D ret;

[Severity: Medium]
Can periodic INT_CLASS_DONE probes on unpowered SEMI_AUTO PIs cause an I2C
storm and trip spurious IRQ disablement?

While a PD stays attached to a disabled or over-budget hosted PI, SEMI_AUTO
keeps firing INT_CLASS_DONE.  Each interrupt wakes pse_isr() under
pcdev->lock, reads all six COR registers per active quad even when only
INT_CLASS_DONE is set in INTERRUPT_REG, and then suppresses the duplicate in
si3474_pi_map_event() with an empty notifs_mask so pse_isr() returns
IRQ_NONE.  With multiple unpowered PIs probing within HZ/10,
note_interrupt() can disable INTb permanently.

[ ... ]

> +static void si3474_pi_fet_change(struct si3474_priv *priv, int id,
> +				 u8 chan0, u8 chan1)
> +{
> +	clear_bit(id, &priv->pending_pis);

[Severity: Medium]
Can clearing priv->pending_pis unconditionally here race with a newly issued
PB_POWER_ON?

If a powered PI is disabled and re-enabled before pse_isr() services the
turn-off PWR_EN_CHG interrupt, si3474_pi_fet_change() runs on the stale
turn-off event and clears pending_pis while the new PB_POWER_ON is still in
flight, allowing a second PB_POWER_ON to trip ILIM.  Checking that the FET
actually turned on before clearing pending_pis would avoid this.

> +	if (!test_bit(id, &priv->hosted_pis) ||
> +	    test_bit(id, &priv->power_pis))
> +		return;
> +
> +	/* PB_POWER_OFF does not cancel a PB_POWER_ON still in progress */
> +	if (si3474_pi_enabled(priv, chan0, chan1) > 0)
> +		si3474_pi_power_off(priv, id);
> +}

[Severity: Medium]
What happens if si3474_pi_enabled() or si3474_pi_power_off() fails with an
I2C error here?

Both negative returns are silently ignored, and because POWER_EVENT_COR_REG
was already cleared on read, no further fet_change interrupt arrives,
leaving an administratively disabled PI powered on in hardware.

[ ... ]

> +		chan_class =3D quad_ev->class_detect & CHAN_UPPER_BIT(chan[i]);
> +		chan_dis =3D quad_ev->pcut & CHAN_UPPER_BIT(chan[i]);

[Severity: Medium]
Does mapping disconnection only from DC disconnect miss PD unplugs on
unpowered SEMI_AUTO ports?

DC disconnect only fires when a powered port loses MPS, so unplugging a PD
from a disabled or over-budget hosted PI never emits
ETHTOOL_C33_PSE_EVENT_DISCONNECTION and never clears priv->class_pis or
pcdev->pi[id].isr_pd_detected.  Enabling the now-empty PI then causes
pse_pi_enable() to call si3474_pi_power_on() and issue PB_POWER_ON on an
empty port, while replugging a PD while disabled emits no classification
event.

[ ... ]

> +	if (classification && disconnection) {
> +		if (!si3474_pi_pgood(priv, chan[0], chan[1]))
> +			classification =3D false;
> +		else
> +			disconnection =3D false;
> +	}

[Severity: Medium]
When si3474_chan_pgood() or si3474_pi_pgood() returns a negative I2C error
on a simultaneous CLASS_DONE and DISCONNECTION, does clearing disconnection
here leave the port stuck off?

Because disconnection is set to false before the clear_bit(id,
&priv->class_pis) check below, priv->class_pis stays set from the prior
delivery and test_and_set_bit(id, &priv->class_pis) then suppresses
classification as well.  With the FET already off, neither event is reported
and all future SEMI_AUTO classification probes stay suppressed until the PI
is manually toggled.

> +	/* A refused PB_POWER_ON only shows in POWER_ON_FAULT, without INTb */
> +	if (over_current || disconnection || power_on_fault || supply_off) {
> +		clear_bit(id, &priv->class_pis);
> +		clear_bit(id, &priv->pending_pis);
> +	}
> +
> +	if (fet_change)
> +		si3474_pi_fet_change(priv, id, chan[0], chan[1]);
> +
> +	/* SEMI_AUTO repeats the class probe for as long as the PI is off */
> +	if (classification && test_and_set_bit(id, &priv->class_pis))
> +		classification =3D false;

[Severity: High]
Can this immediately re-power a port that just tripped over-current,
power-on fault, or supply shutdown?

Clearing priv->class_pis before test_and_set_bit() lets a concurrent
CLASS_DONE pass deduplication even when over_current, power_on_fault, or
supply_off is set.  In pse_set_config_isr(),
ETHTOOL_C33_PSE_EVENT_CLASSIFICATION triggers
_pse_pi_delivery_power_sw_pw_ctrl() regardless of concurrent fault flags,
which calls si3474_pi_power_on(), clears priv->fault_pis, and immediately
re-writes PB_POWER_ON to the faulted or over-temperature port.

> +	if (over_current) {
> +		set_bit(id, &priv->fault_pis);
> +		notifs[id] |=3D ETHTOOL_PSE_EVENT_OVER_CURRENT;
> +	}
> +
> +	if (over_temp)
> +		notifs[id] |=3D ETHTOOL_PSE_EVENT_OVER_TEMP;
> +	if (classification)
> +		notifs[id] |=3D ETHTOOL_C33_PSE_EVENT_CLASSIFICATION;
> +	if (disconnection)
> +		notifs[id] |=3D ETHTOOL_C33_PSE_EVENT_DISCONNECTION;

[Severity: Medium]
Should over_current and supply_off also report
ETHTOOL_C33_PSE_EVENT_DISCONNECTION, as tps23881 does?

When hardware shuts off a FET on over-current or SUPPLY_SHUTDOWN, DC
disconnect does not fire, and pse_set_config_isr() only calls
_pse_pi_disable() and clears isr_pd_detected on
ETHTOOL_C33_PSE_EVENT_DISCONNECTION.  Omitting it leaves isr_pd_detected and
priv->power_pis set, leaks any allocated static budget, and lets
pse_pw_d_retry_power_delivery() later wipe fault_pis and re-power a faulted
or empty port.

> +	if (over_current || over_temp || classification || disconnection ||
> +	    power_change)
> +		set_bit(id, notifs_mask);
> +}

[Severity: Medium]
Does setting notifs_mask on power_change enqueue zero-event notifications
into pcdev->ntf_fifo?

When only power_change occurred, notifs[id] is 0, yet pse_isr() still pushes
an entry into the 8-slot pcdev->ntf_fifo, schedules pcdev->ntf_work (which
takes rtnl_lock() before ethnl_pse_send_ntf() discards it), and invokes
regulator_notifier_call_chain() with event 0.  Under rtnl_lock() contention
these empty entries can fill the FIFO and drop real fault or disconnect
notifications.

> +static int si3474_map_event(int irq, struct pse_controller_dev *pcdev,
> +			    unsigned long *notifs, unsigned long *notifs_mask)
> +{
> +	struct si3474_priv *priv =3D to_si3474_priv(pcdev);
> +	struct si3474_events ev[2] =3D {};
> +	int quad, id, ret =3D 0, err;
> +
> +	/* Events of a quad that was read are consumed even if the other fails =
*/
> +	for (quad =3D 0; quad < 2; quad++) {
> +		err =3D si3474_events_read(priv->client[quad], &ev[quad]);
> +		if (err)
> +			ret =3D err;
> +	}
> +
> +	for (id =3D 0; id < SI3474_MAX_CHANS; id++)
> +		si3474_pi_map_event(priv, id, ev, notifs, notifs_mask);
> +
> +	return bitmap_empty(notifs_mask, pcdev->nr_lines) ? ret : 0;
> +}

[Severity: Medium]
Can si3474_map_event() return an empty notifs_mask after servicing and
clearing real hardware COR events, causing pse_isr() to return IRQ_NONE?

This happens for suppressed SEMI_AUTO INT_CLASS_DONE repeats, UVLO bits in
SUPPLY_EVENT, POWER_ON_FAULT without ilim_start or power_change, and events
on channels without a configured 4p PI.  Returning IRQ_NONE for handled
interrupts feeds note_interrupt() spurious-IRQ accounting and can disable
INTb permanently.

> +static int si3474_pi_hosted_init(struct si3474_priv *priv, int id)
> +{
> +	struct i2c_client *client;
> +	u8 chan0, chan1;
> +	s32 ret;
> +
> +	si3474_get_channels(priv, id, &chan0, &chan1);
> +	client =3D si3474_get_chan_client(priv, chan0);
> +
> +	ret =3D i2c_smbus_read_byte_data(client, PORT_MODE_REG);
> +	if (ret < 0)
> +		return ret;
> +
> +	if (si3474_chans_auto(ret, chan0, chan1)) {
> +		set_bit(id, &priv->power_pis);
> +		return 0;
> +	}

[Severity: Medium]
Should hosted PIs that are in hardware AUTO mode at probe be switched to
SEMI_AUTO rather than returning early?

Because si3474_pi_enabled() also returns 1 for AUTO mode, neither
si3474_pi_hosted_init() nor si3474_pi_power_on() transitions such a port out
of AUTO.  An idle port strapped or left in AUTO mode will then power newly
attached PDs autonomously in hardware, bypassing PSE core software power
control and budget checks.

[ ... ]

> +static int si3474_setup_irq(struct si3474_priv *priv, int irq)
> +{
> +	struct pse_irq_desc irq_desc =3D {
> +		.name =3D "si3474-irq",
> +		.map_event =3D si3474_map_event,
> +	};
> +	int quad, id, ret;
> +
> +	/* The core only controls the power of a PI in a power domain */
> +	for (id =3D 0; id < SI3474_MAX_CHANS; id++) {
> +		if (!priv->pi[id].is_4p || !priv->pcdev.pi[id].pw_d)
> +			continue;
> +
> +		ret =3D si3474_pi_hosted_init(priv, id);
> +		if (ret)
> +			return ret;
> +
> +		set_bit(id, &priv->hosted_pis);
> +	}

[Severity: Medium]
Is checking priv->pcdev.pi[id].pw_d directly safe to decide whether the core
uses software power control?

struct pse_power_domain is private to pse_core.c, and a non-NULL pw_d does
not imply software power control: if si3474 shares a vpwr-supply regulator
with a PSE_BUDGET_EVAL_STRAT_DYNAMIC controller that probed earlier,
pse_register_pw_ds() attaches si3474 PIs to that domain and
pse_pw_d_is_sw_pw_control() returns false.  Placing those PIs in hosted
SEMI_AUTO mode then breaks power delivery and reports DISABLED while idle;
a PSE core helper would avoid reaching into private fields and match core
policy.

> +	/* Latched events stay pending to sync the PIs already powered */
> +	for (quad =3D 0; quad < 2; quad++) {
> +		ret =3D i2c_smbus_write_byte_data(priv->client[quad],
> +						INTERRUPT_MASK_REG,
> +						SI3474_INT_MASK);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
Should INTERRUPT_MASK_REG be masked back to 0 on probe error and driver
removal?

If unmasking quad 1 or devm_pse_irq_helper() fails, or when the driver is
unbound, the open-drain INTb output stays enabled in hardware with no
handler to drain the COR registers, which can hold a shared INTb line
asserted low indefinitely.  A devm action registered before unmasking would
handle both paths.

> +	return devm_pse_irq_helper(&priv->pcdev, irq, 0, &irq_desc);
> +}

[Severity: Medium]
Can passing irq_flags =3D 0 here wedge an edge-triggered INTb pin permanent=
ly
low?

Unmasking both quads with latched events still pending before registering a
falling-edge IRQ means INTb can drop before devm_request_threaded_irq()
runs, so pse_isr() never fires.  At runtime, si3474_map_event() reads each
quad only once without re-checking INTERRUPT_REG to confirm INTb was
released, and a mid-sequence I2C error in si3474_events_read() aborts
without draining the remaining COR registers, which can also leave INTb
stuck low.

[ ... ]

> @@ -558,7 +1017,10 @@ static int si3474_i2c_probe(struct i2c_client *clie=
nt)
>  		return dev_err_probe(dev, ret,
>  				     "Failed to register PSE controller\n");
> =20
> -	return 0;
> +	if (client->irq <=3D 0)
> +		return 0;
> +
> +	return si3474_setup_irq(priv, client->irq);
>  }

[Severity: Medium]
Can calling si3474_setup_irq() after devm_pse_controller_register() without
holding priv->pcdev.lock race with concurrent PSE operations?

Once devm_pse_controller_register() publishes the PI regulators and
registers pcdev, deferred PHY probes or ethtool callers can invoke
si3474_pi_enable() and si3474_pi_disable() under pcdev->lock:

CPU0                              CPU1
si3474_setup_irq()                pse_pi_disable()
  si3474_pi_hosted_init()           mutex_lock(&pcdev->lock)
    si3474_reg_update(PORT_MODE)    si3474_pi_disable()
                                      i2c_smbus_read_byte_data(PORT_MODE)
    i2c_smbus_write_byte_data(...)  i2c_smbus_write_byte_data(PORT_MODE)
                                      <-- clobbers shared quad bits
  set_bit(id, &priv->hosted_pis)    mutex_unlock(&pcdev->lock)

This unlocked RMW can clobber shared quad PORT_MODE_REG and
DETECT_CLASS_ENABLE_REG bits, desynchronize hosted_pis/power_pis from
hardware mode, and race with devm_pse_irq_helper() writing pcdev->irq while
pse_pw_d_is_sw_pw_control() reads it under pcdev->lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797515533.gi=
t.daniel@makrotopia.org?part=3D2
