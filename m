Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421648;
	b=0rKwW9cgwaJtsJWd2Y9Zw5V5r1r0bXFknQ4ALbDSqZPCDTQPrs9fEg7jze0DZp5k/Dej
	 vbSMOxxeWa3K5lYaCBLug8wQFuCDOywjKXRB5vtEdGLk+dckRv2cRsLEwzZTpEjhgg2s4
	 92U6axJ0pd9oSxS/Z13UyH8/CSDfsIcym5qfMvBOTnCC8cCM0Q5dIQLUSDfKrXyz5gL50
	 jYYIUpig7hkbeCEk7kCEEqmuT4pJz99D4qkNlRh+L67uHEVTIfFX13DYS7bTYNz6noL04
	 a99MZ/znz9TD7+EgQpHamUDtM06MJ3T7Z2mjbfTDnwYTulJl1MxSzPVWjxreCbk4WQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421648;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FAkzX8S2ixbjRpvqOQ3v/qZ7hbBeLTcvAEqA7nNr+PQ=;
	b=4b7KoFLtH34txcbPWUDQydbvg0ysKHhaE1TfwvyEiUuYZEAMgFEgJ/qdDuS68dLrSWLH
	 FReRPo8etbe45phhfMshx3g98LyuPHrstSjZHhjoqLpz0Wfz2nvQXviwAB6xYC0kS0SGa
	 vqlaVyGwrNLGT+yppH9Cf27DTjhx+ktbmjI/67xtlZ7lTS3Uo8raZa7jmzLKYyJSn/Tay
	 wVQJU7R46yHpH0nEDumyY/rBGuoVzfY4ApOOzP4LCEmgM4pfGbMGWQu6cqTYuUbSEqv6v
	 A+pq5tuAt6wZDSk/8uWMvNfyBZXVBLH5Sy0iTQv56nm589zZv1JU/qmdXTYRzB6cTQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RRytCdHY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 421EA606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:47:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RRytCdHY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBC4D1F00936;
	Wed, 16 Dec 2026 11:47:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421647;
	bh=FAkzX8S2ixbjRpvqOQ3v/qZ7hbBeLTcvAEqA7nNr+PQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RRytCdHYBJTAqeYJjHTUMWhTLovo1t56bu/jjR2Pg/Gaf9D0ievCMHnXfa/bmJomB
	 SKWZt0uiyCHaVsmEEnkZYN5RoDnNdmqym0n75YVWlOFMrGB8KOpsUGO2Tr/IJnEm2M
	 rXF+n6CmQorxrR6Hp18XewFWroUMHk1fJDkhE4pjIU5CM8ktYu9MLECqWBmDJPaxzh
	 TxDkoiYSu0GBYausH3q6hfg4EXu4fWjG8zZUvjjzLxLzMZixxSy14TvmvPDDeUmQlb
	 Cri3nGE+Jc1wxQ3FW0SzW/IRtfm1kD8GH2gNqzGT75oMl/ifE3wcYzz6fpvt9UYBMp
	 h9c9Q53AkL/pg==
Message-ID: <sashiko-outbox-272923@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] platform: arm64: Add a driver for the EC of the
 ASUS Zenbook A14 UX3407QA
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandru Marc Serdeliuc" <serdeliuk@yahoo.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-b4-asus-hamoa-ec-v1-2-54a0ac6944de@yahoo.com>
References: <20261216-b4-asus-hamoa-ec-v1-0-54a0ac6944de@yahoo.com>
 <20261216-b4-asus-hamoa-ec-v1-2-54a0ac6944de@yahoo.com>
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
Date: Wed, 16 Dec 2026 11:47:27 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] platform/arm64: unscoped input filter swallows
  KEY_KBDILLUMTOGGLE globally
- [Medium] platform/arm64: asus_ec_kbd_filter() notifies hw change
  before async write
- [Medium] platform/arm64: stale led->brightness in asus_ec_kbd_filter()
  sticks cycling
- [Medium] platform/arm64: unsynchronized LED state updates in
  asus_ec_kbd_filter()
- [Medium] platform/arm64: suspend TOCTOU race between
  asus_ec_kbd_filter() and LED PM
- [Low] platform/arm64: asus-hamoa-ec duplicates 0x5b EC logic from
  asus-glymur-ec
- [Low] platform/arm64: positional initializer in new i2c_device_id
  entry
- [Low] platform/arm64: trailing sleep without final poll in
  asus_ec_wait_mailbox()
--

commit a9136e53dc137a422e90d041c2a6ea02cecedbe1
Author: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>

platform: arm64: Add a driver for the EC of the ASUS Zenbook A14 UX3407QA

This commit adds an I2C embedded controller driver for the ASUS Zenbook
A14 (UX3407QA) exposing the keyboard backlight as an LED class device and
cycling its levels on KEY_KBDILLUMTOGGLE via an input handler.

> diff --git a/drivers/platform/arm64/asus-hamoa-ec.c b/drivers/platform/ar=
m64/asus-hamoa-ec.c
> new file mode 100644
> index 0000000000000..875d0b56005b6
> --- /dev/null
> +++ b/drivers/platform/arm64/asus-hamoa-ec.c
> @@ -0,0 +1,322 @@

[ ... ]

> +static int asus_ec_readb(struct asus_ec *ec, u8 page, u8 reg, u8 *out)
> +{
> +	u8 sel[2] =3D { page, reg };
> +	int ret;
> +
> +	lockdep_assert_held(&ec->lock);

[Severity: Low]
Could the 0x5b paged-register, mailbox, and keyboard LED logic be shared
with drivers/platform/arm64/asus-glymur-ec.c instead of duplicating it?

The register definitions, asus_ec_kbd_levels[], asus_ec_readb(),
asus_ec_writeb(), asus_ec_wait_mailbox(), asus_ec_mailbox_write(), and
asus_ec_kbd_led_set() match the existing 0x5b implementation in
asus-glymur-ec.c, which already isolates 0x5b transfers through
ec->subdev_client.

Parameterizing asus-glymur-ec.c via match data or factoring the shared
helpers into a common file would avoid maintaining two copies of the same
protocol.

[ ... ]

> +static int asus_ec_wait_mailbox(struct asus_ec *ec)
> +{
> +	int ret, tries;
> +	u8 status;
> +
> +	lockdep_assert_held(&ec->lock);
> +
> +	for (tries =3D 5; tries > 0; tries--) {
> +		ret =3D asus_ec_readb(ec, ASUS_EC_PAGE_MAILBOX,
> +				    ASUS_EC_MBOX_REG_CMD, &status);
> +		if (ret < 0)
> +			return ret;
> +		if (!status)
> +			return 0;
> +		usleep_range(5000, 6000);
> +	}
> +
> +	return -ETIMEDOUT;
> +}

[Severity: Low]
Should asus_ec_wait_mailbox() check ASUS_EC_MBOX_REG_CMD one last time
after the final sleep, or use read_poll_timeout()?

On the last iteration, the loop sleeps 5-6 ms and immediately returns
-ETIMEDOUT without re-reading the status register, wasting that sleep and
reporting a timeout if the EC finishes during the final wait window.

[ ... ]

> +static bool asus_ec_kbd_filter(struct input_handle *handle, unsigned int=
 type,
> +			       unsigned int code, int value)
> +{
> +	struct asus_ec *ec =3D handle->private;
> +	struct led_classdev *led =3D &ec->kbd_led;
> +	unsigned int level;
> +
> +	if (type !=3D EV_KEY || code !=3D KEY_KBDILLUMTOGGLE)
> +		return false;
> +
> +	if (value =3D=3D 1) {
> +		level =3D (led->brightness + 1) % (led->max_brightness + 1);
> +		led_set_brightness(led, level);

[Severity: Medium]
Can rapid Fn+F4 presses leave led->brightness stale and cause cycling to
repeat or get stuck?

Because only brightness_set_blocking is set, led_set_brightness() queues
set_brightness_work with LED_SET_BRIGHTNESS set while the EC mailbox
transfers run.  If another non-zero press arrives before that work clears
LED_SET_BRIGHTNESS, led_set_brightness() returns early without updating
led->brightness:

drivers/leds/led-core.c:led_set_brightness() {
	...
		if (test_bit(LED_SET_BRIGHTNESS, &led_cdev->work_flags) ||
		    test_bit(LED_BLINK_DISABLE, &led_cdev->work_flags)) {
			led_cdev->delayed_set_value =3D brightness;
			set_bit(LED_SET_BRIGHTNESS, &led_cdev->work_flags);
			queue_work(led_cdev->wq, &led_cdev->set_brightness_work);
			return;
	...
}

set_brightness_delayed() then applies delayed_set_value to hardware
without updating led->brightness, and brightness_get is NULL, so
led->brightness stays behind the EC state and the next press computes the
same level again.  The same early return happens when LED_BLINK_SW is set.

> +		led_classdev_notify_brightness_hw_changed(led, level);
> +	}
> +
> +	return true;
> +}

[Severity: Medium]
Is it valid to call led_classdev_notify_brightness_hw_changed() here
before the asynchronous EC update runs?

led_set_brightness() only queues set_brightness_work for a
brightness_set_blocking LED, and skips hardware programming when
LED_SUSPENDED is set.  If the queued I2C mailbox write later fails or the
LED is suspended, userspace still receives a brightness_hw_changed
notification for a level that was never applied to the hardware.

Deferring the notification until after the hardware write succeeds in
workqueue context, as asus-wmi does in kbd_led_update_all(), would keep
it accurate.

[Severity: Medium]
Can concurrent sysfs brightness writes or a second matching input device
race with asus_ec_kbd_filter() on LED state?

asus_ec_kbd_filter() runs in atomic context under only that input
device's event_lock and RCU, without led->led_access or any driver-wide
lock.  Concurrent led_set_brightness() calls from brightness_store() or
another matching input device can interleave updates to led->brightness,
delayed_set_value, and work_flags:

CPU0 (asus_ec_kbd_filter)         CPU1 (brightness_store)
                                  mutex_lock(&led->led_access)
level =3D (3 + 1) % 4  /* 0 */
led_set_brightness_nosleep(0)
  led->brightness =3D 0
                                  led_set_brightness_nosleep(2)
                                    led->brightness =3D 2
                                    delayed_set_value =3D 2
                                    set_bit(LED_SET_BRIGHTNESS)
  led_set_brightness_nopm(0)
    delayed_set_value =3D 0
    clear_bit(LED_SET_BRIGHTNESS)
    set_bit(LED_SET_BRIGHTNESS_OFF)  <-- hw turns off, brightness stays 2

Because brightness_get is NULL, led->brightness remains out of sync with
the EC.  Concurrent filter calls can also lose a step on the unlocked
read-modify-write of led->brightness or emit out-of-order
brightness_hw_changed notifications.

Deferring the step and update to a driver work item serialized with
led->led_access would avoid these races.

[ ... ]

> +static const struct input_device_id asus_ec_kbd_ids[] =3D {
> +	{
> +		.flags =3D INPUT_DEVICE_ID_MATCH_EVBIT | INPUT_DEVICE_ID_MATCH_KEYBIT,
> +		.evbit =3D { BIT_MASK(EV_KEY) },
> +		.keybit =3D { [BIT_WORD(KEY_KBDILLUMTOGGLE)] =3D BIT_MASK(KEY_KBDILLUM=
TOGGLE) },
> +	},
> +	{}
> +};

[Severity: Medium]
Should asus_ec_kbd_ids be restricted to the built-in ASUS keyboard
instead of matching every input device advertising KEY_KBDILLUMTOGGLE?

Standard external USB and Bluetooth HID keyboards map consumer usage
0x035 to KEY_KBDILLUMTOGGLE in drivers/hid/hid-input.c, so this handler
binds to them, swallows their KEY_KBDILLUMTOGGLE events from userspace,
and cycles the laptop's internal backlight instead.

Because passive_observer is not set, asus_ec_kbd_connect() also opens
every matched external device via input_open_device(), keeping it active
even when no userspace consumer has it open.

In addition, CONFIG_EC_ASUS_HAMOA does not select
CONFIG_LEDS_BRIGHTNESS_HW_CHANGED, so when that option is disabled,
userspace loses the input event without receiving any
brightness_hw_changed notification.

Scoping the match to the built-in ASUSTeK I2C-HID keyboard (BUS_I2C,
0B05:0220) or handling it in a scoped HID driver like
drivers/hid/hid-asus.c would avoid affecting external keyboards.

[ ... ]

> +	ec->kbd_led.name =3D "asus::kbd_backlight";
> +	ec->kbd_led.max_brightness =3D ASUS_EC_KBD_MAX_BRIGHTNESS;
> +	ec->kbd_led.brightness_set_blocking =3D asus_ec_kbd_led_set;
> +	ec->kbd_led.flags =3D LED_CORE_SUSPENDRESUME | LED_BRIGHT_HW_CHANGED;

[Severity: Medium]
Can asus_ec_kbd_filter() race with led_classdev_suspend() and schedule an
I2C transfer after the adapter has suspended?

The HID keyboard is on a separate bus from the EC and this driver defines
no PM callbacks to quiesce the input handler during suspend, while
leds_wq is not WQ_FREEZABLE:

CPU0 (asus_ec_kbd_filter)         CPU1 (led_classdev_suspend)
led_set_brightness_nosleep()
  check LED_SUSPENDED  /* clear */
                                  led->flags |=3D LED_SUSPENDED
                                  led_set_brightness_nopm(0)
                                  flush_work(&led->set_brightness_work)
                                  /* I2C adapter suspends */
  led_set_brightness_nopm(level)
    queue_work(leds_wq, ...)      <-- I2C xfer on suspended adapter

When set_brightness_work then runs asus_ec_kbd_led_set(),
__i2c_check_suspended() triggers a dev_WARN and fails with -ESHUTDOWN.
If LED_SET_BRIGHTNESS is already set, led_set_brightness() queues work
without checking LED_SUSPENDED at all.

[ ... ]

> +static const struct i2c_device_id asus_hamoa_ec_id[] =3D {
> +	{ "asus-hamoa-ec" },
> +	{}
> +};

[Severity: Low]
This isn't a bug, but new struct i2c_device_id entries should use named
initializers, i.e. { .name =3D "asus-hamoa-ec" }.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-b4-asus-ha=
moa-ec-v1-0-54a0ac6944de@yahoo.com?part=3D2
