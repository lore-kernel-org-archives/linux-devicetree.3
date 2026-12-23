Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014550;
	b=nRbql5NkjxnPtamqfJwW10VVD5NX5OLIYCYlfk7aTRtWp0D2dJOAy61L1juX9IYka0lZ
	 NVZ6foozDoPeqktnEp+oYh2yATPUyOP4AJJxPY8qTixcBf4ZkUdr3KDr1WE6LQwAx/4F7
	 IsIepKTussPEgTArhPR0FyR0ZFyMnY2Iv/vOEBkXTTMa6M8WntjJkWczMiXOC+QF1ymcI
	 Mlr0svjfedl8ntW5C2850Ex4nacYCAEg/0FishTm6HQ4UzU0WOwcz5Vn7irquCyac9D5n
	 cVRVqh7rUHRAUiDJ1Esl7DO5qrJrS9LuzbvHD3y3xO7oKbhh5peSLZyNSrCX0ao8fUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014550;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vSkjeNBRkS0an4lbHNHNmW0vhaUoHT2MrhWBZzweAXc=;
	b=fpXmi7YeDuTtzT7RKU95e2JBtjPxVTE1WM18kZZ3KmrZk/KwRfO4klHvATnhcl86fjTh
	 5F/rMOPt+eJLZgyaILYXNiZ1N4Uw3NKQwwYfesmLpdiSifpWbr2VAKUqROuxFC3j5Bv0y
	 a98ktTOX9m2TtYrxxfWI9oC5qrrO+fFGChv/CsIhe9TkSL7zgjx2K77s/5uh6NNoZmVwG
	 ThB92MzQbiwEgyGBpOVr6PSYEXgeCew/wuLoRNB+yDyUznGtfFjBJEw2Z4INN6KgbxyI9
	 x1tmFdz9BJwvX+4BH8+APlrjdV7Hlk3tsTMETfN4oRMxVPsS1NxkJvgZWNnd2yMuy8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jXV0fisZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16020606A31A;
	Wed, 23 Dec 2026 08:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jXV0fisZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7004A1F000D9;
	Wed, 23 Dec 2026 08:29:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798014549;
	bh=vSkjeNBRkS0an4lbHNHNmW0vhaUoHT2MrhWBZzweAXc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jXV0fisZl2qrldK8QTSy7+ZFsq1WBORpjd36veTFUDpfG4lMZIO9RSArjEH1X1hJ7
	 muCK5VzQfd5bPxszbYIBFu65Es2lvQuQmLA7o+Z9TcJgGrTgtMvrAAixSHqzrDcmOS
	 VOpgm0VHi+mcKaRg7FmGY9jY0j5Om8d00a9ocPcHXdkqernaVr/9graw2O+qD5YTdc
	 qxzAudBqjj82sUSnDbvf+0NIVJBCUsEjZz0l39DFulQreN9n+HKtMW70DH2v/naZA1
	 ro3js7NQUXu0xYqm2s0flPTzpa/QE/u1Iwf+G/MiMKaBFId9Ubcq1CIp7byDEBXV61
	 iezLnGGmLLr+A==
Message-ID: <sashiko-outbox-285805@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] power: supply: qcom_battmgr: add OPLUS OTG VBUS
 quirk
Reply-To: sashiko-reviews@lists.linux.dev
To: Coldboot48 <fpestudios48@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <179801381207.356402.12700758006454351619@gmail.com>
References: <179801381206.356402.17576132083309258900@gmail.com>
 <179801381207.356402.12700758006454351619@gmail.com>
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
Date: Wed, 23 Dec 2026 08:29:09 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] power: supply: qcom_battmgr: unconditional VBUS replay and
  stale otg_enable
- [Medium] power: supply: qcom_battmgr: otg_work can run before
  USB_OTG_AP_ENABLE
- [Medium] power: supply: qcom_battmgr: TOCTOU race in
  qcom_battmgr_otg_worker()
- [Low] power: supply: qcom_battmgr: OPLUS notifications handled without
  oplus_otg
- [Low] power: supply: missing error bail-out in
  qcom_battmgr_enable_worker()
- [Low] power: supply: missing OTG teardown in
  qcom_battmgr_release_client()
--

commit 055f87569056ac273ee37b23da0703e22ca52a85
Author: Coldboot48 <fpestudios48@gmail.com>

power: supply: qcom_battmgr: add OPLUS OTG VBUS quirk

This commit adds an OPLUS OTG quirk for boards matching the
oneplus,salami-pmic-glink compatible.  It enables USB_OTG_AP_ENABLE when
the PMIC GLINK service comes up and updates USB_OTG_VBUS_REGULATOR_ENABLE
in response to NOTIF_OTG_ENABLE and NOTIF_OTG_DISABLE notifications.

> diff --git a/drivers/power/supply/qcom_battmgr.c b/drivers/power/supply/q=
com_battmgr.c
> index 9015e735941de..19092f828108d 100644
> --- a/drivers/power/supply/qcom_battmgr.c
> +++ b/drivers/power/supply/qcom_battmgr.c

[ ... ]

> @@ -1333,6 +1349,14 @@ static void qcom_battmgr_notification(struct qcom_=
battmgr *battmgr,
>  	case NOTIF_WLS_PROPERTY:
>  		power_supply_changed(battmgr->wls_psy);
>  		break;
> +	case NOTIF_OTG_ENABLE:
> +		WRITE_ONCE(battmgr->otg_enable, true);
> +		schedule_work(&battmgr->otg_work);
> +		break;
> +	case NOTIF_OTG_DISABLE:
> +		WRITE_ONCE(battmgr->otg_enable, false);
> +		schedule_work(&battmgr->otg_work);
> +		break;
>  	default:
>  		dev_err(battmgr->dev, "unknown notification: %#x\n", notification);
>  		break;

[Severity: Low]
Should NOTIF_OTG_ENABLE and NOTIF_OTG_DISABLE check battmgr->oplus_otg
before updating otg_enable and scheduling otg_work?

On non-OPLUS platforms whose firmware sends notification 0x50 or 0x51, this
suppresses the unknown notification log and wakes a worker only for
qcom_battmgr_otg_worker() to return immediately.  Gating both cases on
battmgr->oplus_otg and falling through to default otherwise keeps the
vendor quirk isolated.

[ ... ]

> @@ -1739,6 +1763,25 @@ static void qcom_battmgr_callback(const void *data=
, size_t len, void *priv)
>  		qcom_battmgr_sm8350_callback(battmgr, data, len);
>  }
> =20
> +static void qcom_battmgr_otg_worker(struct work_struct *work)
> +{
> +	struct qcom_battmgr *battmgr =3D container_of(work, struct qcom_battmgr=
, otg_work);
> +	bool enable =3D READ_ONCE(battmgr->otg_enable);
> +	int ret;
> +
> +	if (!battmgr->oplus_otg || !READ_ONCE(battmgr->service_up))
> +		return;
> +
> +	mutex_lock(&battmgr->lock);
> +	ret =3D qcom_battmgr_request_property(battmgr, BATTMGR_USB_PROPERTY_SET,
> +					    USB_OTG_VBUS_REGULATOR_ENABLE,
> +					    enable ? 1 : 0);
> +	mutex_unlock(&battmgr->lock);
> +	if (ret)
> +		dev_warn(battmgr->dev, "failed to %s OTG VBUS: %d\n",
> +			 enable ? "enable" : "disable", ret);
> +}

[Severity: Medium]
Can qcom_battmgr_otg_worker() send a stale VBUS state because otg_enable
and service_up are read before taking battmgr->lock?

CPU0 (otg_work)                   CPU1 (notification / enable_work)
enable =3D otg_enable (true)
mutex_lock(&battmgr->lock)        (held by enable_work)
  [blocks]                        NOTIF_OTG_DISABLE:
                                    otg_enable =3D false
                                    schedule_work(&otg_work)
                                  enable_work replays VBUS =3D 0
                                  mutex_unlock(&battmgr->lock)
  [acquires lock]
  sends VBUS =3D 1                  <-- stale VBUS glitch after disconnect

This briefly re-energizes 5V VBUS on a disconnected port until the
re-queued work runs (or briefly drops VBUS on an active host device in the
reverse order).  Similarly, if qcom_battmgr_pdr_notify() clears service_up
while otg_work waits on battmgr->lock, otg_work still issues a request to
the downed service and can stall for HZ under the mutex.  Reading
otg_enable and re-checking service_up after acquiring battmgr->lock closes
this window.

[ ... ]

> @@ -1754,6 +1797,31 @@ static void qcom_battmgr_enable_worker(struct work=
_struct *work)
>  	mutex_unlock(&battmgr->lock);
>  	if (ret)
>  		dev_err(battmgr->dev, "failed to request power notifications\n");
> +
> +	if (battmgr->oplus_otg) {
> +		/*
> +		 * OPLUS firmware requires the AP-side OTG enable property before
> +		 * it reports an attached OTG adapter through UCSI.
> +		 */
> +		mutex_lock(&battmgr->lock);
> +		ret =3D qcom_battmgr_request_property(battmgr, BATTMGR_USB_PROPERTY_SE=
T,
> +						    USB_OTG_AP_ENABLE, 1);
> +		mutex_unlock(&battmgr->lock);
> +		if (ret)
> +			dev_warn(battmgr->dev, "failed to enable OTG AP: %d\n", ret);

[Severity: Low]
Should qcom_battmgr_enable_worker() bail out when
BATTMGR_REQUEST_NOTIFICATION or USB_OTG_AP_ENABLE fails, or when
service_up drops to false?

If charger_pd goes down right after SERVREG_SERVICE_STATE_UP while the
rpmsg endpoint is still open, each failed request waits up to HZ under
battmgr->lock.  Falling through into USB_OTG_AP_ENABLE and then
USB_OTG_VBUS_REGULATOR_ENABLE adds up to two extra seconds of blocking and
sends the VBUS update even after its prerequisite AP enable failed.

> +
> +		/*
> +		 * A BC_OTG_ENABLE/DISABLE notification may have arrived before
> +		 * the service was up; replay the last requested VBUS state.
> +		 */
> +		mutex_lock(&battmgr->lock);
> +		ret =3D qcom_battmgr_request_property(battmgr, BATTMGR_USB_PROPERTY_SE=
T,
> +						    USB_OTG_VBUS_REGULATOR_ENABLE,
> +						    READ_ONCE(battmgr->otg_enable) ? 1 : 0);
> +		mutex_unlock(&battmgr->lock);
> +		if (ret)
> +			dev_warn(battmgr->dev, "failed to replay OTG VBUS: %d\n", ret);
> +	}
>  }

[Severity: Medium]
Can this unconditional replay send a spurious VBUS=3D0 on boot or energize =
5V
VBUS with stale state after a PDR restart?

Because otg_enable is a plain bool with no pending flag, every boot writes
USB_OTG_VBUS_REGULATOR_ENABLE =3D 0 even when no OTG notification has
arrived.  In addition, qcom_battmgr_pdr_notify() never clears otg_enable
when the service goes down; if OTG was enabled before an ADSP restart and
unplugged while the service was down, enable_work replays the stale
otg_enable =3D true and enables 5V VBUS on the restarted firmware.

Tracking whether an OTG notification is pending and clearing it on PDR down
would ensure only a notification from the current session is replayed.

> =20
>  static void qcom_battmgr_release_client(void *data)
>  {
> @@ -1761,6 +1829,7 @@ static void qcom_battmgr_release_client(void *data)
>  	struct qcom_battmgr *battmgr =3D data;
> =20
>  	disable_work_sync(&battmgr->enable_work);
> +	disable_work_sync(&battmgr->otg_work);
> =20
>  	mutex_lock(&battmgr->lock);
>  	battmgr->client_gone =3D true;

[Severity: Low]
Should qcom_battmgr_release_client() also disable
USB_OTG_VBUS_REGULATOR_ENABLE and USB_OTG_AP_ENABLE when battmgr->oplus_otg
and service_up are true?

This devm action runs before the pmic_glink client is released, so firmware
requests still work here.  If the driver is unbound while an OTG adapter is
attached, both properties remain enabled in charger firmware with no AP
client left to handle NOTIF_OTG_DISABLE on unplug.

> @@ -1772,10 +1841,10 @@ static void qcom_battmgr_pdr_notify(void *priv, i=
nt state)
>  	struct qcom_battmgr *battmgr =3D priv;
> =20
>  	if (state =3D=3D SERVREG_SERVICE_STATE_UP) {
> -		battmgr->service_up =3D true;
> +		WRITE_ONCE(battmgr->service_up, true);
>  		schedule_work(&battmgr->enable_work);
>  	} else {
> -		battmgr->service_up =3D false;
> +		WRITE_ONCE(battmgr->service_up, false);
>  	}
>  }

[Severity: Medium]
Can qcom_battmgr_otg_worker() send USB_OTG_VBUS_REGULATOR_ENABLE before
qcom_battmgr_enable_worker() finishes USB_OTG_AP_ENABLE?

CPU0 (pdr_notify / enable_work)   CPU1 (otg_work)
service_up =3D true
schedule_work(&enable_work)
                                  checks service_up (true)
                                  mutex_lock(&battmgr->lock)
                                  sends USB_OTG_VBUS_REGULATOR_ENABLE
                                    <-- runs before USB_OTG_AP_ENABLE
enable_work:
  mutex_lock(&battmgr->lock)
  sends BATTMGR_REQUEST_NOTIFICATION
  sends USB_OTG_AP_ENABLE

Because enable_work and otg_work are independent work items and
enable_worker releases battmgr->lock between requests, an early OTG
notification can run otg_work ahead of USB_OTG_AP_ENABLE (or
BATTMGR_REQUEST_NOTIFICATION).  Holding battmgr->lock across the OPLUS
startup sequence and gating otg_work on an init-done flag, or combining
both into a single work item, would preserve the firmware ordering.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179801381206.356402=
.17576132083309258900@gmail.com?part=3D2
