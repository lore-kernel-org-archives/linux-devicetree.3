Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798019091;
	b=n6yse1wmMwFaLtKJyOfZnqiKNtbXzUTrhwGykORHegOtKRI97vCAv+SDxfpGAnLsyDEB
	 98QxdBw/EPozIIDxC0hwA7GyOCepleNPdGF5mX17hSNVmIiNNmxvsxwh3yxE2OqGPkymm
	 eClcjrIJaQNAAaS3rfAKUg9WeaZRCb3D7alBGDD/x/lWTBoH+fmkSHM/QqAT45FZW2YW9
	 EXo1WhtWX/v4b4kd1h6NuGqzBKkrNOZcVp1xzfSDnfN70jAxm/h6VavDWWQGTw2ogv6oX
	 2Vv1WfbKoOE8eEL6mr44hT24Q7ZAeCsUIHg/sEJBCZZkym/By3CJ2/x9Sb/GajCjEwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798019091;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iRDcdiJdijyAUPLW4OrNtKfG6sg3eLPznYZxZufmsuA=;
	b=y+nwZ7hlSay8HLuqXRkvwyUBZ/yo9O6ggp9Pl97cgQdVEX2B0DMdei9KZv5a2lxHi0e+
	 h7iLStjg4ee1JNqe8GjXzEPACLNXuaaZ3O5dLQ5fcULKZS0jguCkCMGrOp0zSXDbIg9XN
	 0Hb6CvPhNypP7Bp9RnlX0Kjtiz3uIhA6g6PTPzjMn/vOag5z5df3OnixE8eah3gkJGlyv
	 GRlb5KGulJImhwmVmWfbOh1fGKCZCzUV/4L/hMtMp4AfYtJJw+t85/NAAZR9wnRU4lCPK
	 ZUTOfovWitsgevpmCmlL69oHWYPcWAnW/dJn38TbBgn7gJzW6G9O0LeAoBwf86Z9/fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ikd7gDKx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E332D606A31A;
	Wed, 23 Dec 2026 09:44:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ikd7gDKx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 461761F000D9;
	Wed, 23 Dec 2026 09:44:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798019090;
	bh=iRDcdiJdijyAUPLW4OrNtKfG6sg3eLPznYZxZufmsuA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ikd7gDKxdIuiDWsDWSRg9NR3MiAJldvuLFr/VlTkkgxSlPXrTXU8GLdexdXlvZXCu
	 MNB38Dg7PIbT8D/0+Q5phK14EmPzhaVrPM696CgQReJoeJJck0E3x3LpHhs7KBj1zR
	 GmtBWU/6PHhF+sbMHpEudDGfYcroD99ZHhzsmnC2nnPJmakcE/RtEGyPFq1rYEz4OU
	 UzKkxPQWTzTA0rA6I53lk0dVc/d5h10lrcr36qzHjBP/hQ0MD2yisji9CHWeQxKz55
	 KMEraqwQ0/CaUjzS7FCT9TgIfjAdgmSTGOYgY9hLBmL74QozzEmgKuk5Zx2pllJLok
	 Wg5W46tHtn1Hw==
Message-ID: <sashiko-outbox-285877@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/2] power: supply: qcom_battmgr: add OPLUS OTG VBUS
 quirk
Reply-To: sashiko-reviews@lists.linux.dev
To: Coldboot48 <fpestudios48@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <179801817593.382350.12904699340527986988@gmail.com>
References: <179801817593.382350.17491054554636592651@gmail.com>
 <179801817593.382350.12904699340527986988@gmail.com>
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
Date: Wed, 23 Dec 2026 09:44:49 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] power: supply: qcom_battmgr: out-of-session OTG notifications
  replayed
- [Medium] power: supply: qcom_battmgr: PDR race corrupts
  oplus_otg_ready and otg_pending
- [Medium] power: supply: qcom_battmgr: qcom_battmgr_otg_worker()
  ignores otg_pending
- [Medium] power: supply: qcom_battmgr: missing barrier between
  otg_enable and otg_pending
--

commit 04364ada42abafa353835fa78e4a15ae5ea546ec
Author: Coldboot48 <fpestudios48@gmail.com>

power: supply: qcom_battmgr: add OPLUS OTG VBUS quirk

This commit adds a board-specific OPLUS OTG quirk to qcom_battmgr for
"oneplus,salami-pmic-glink" devices, setting USB_OTG_AP_ENABLE on service
setup and handling NOTIF_OTG_ENABLE/DISABLE notifications via a workqueue
to toggle USB_OTG_VBUS_REGULATOR_ENABLE.

> diff --git a/drivers/power/supply/qcom_battmgr.c b/drivers/power/supply/q=
com_battmgr.c
> index 9015e735941de..435d509143145 100644
> --- a/drivers/power/supply/qcom_battmgr.c
> +++ b/drivers/power/supply/qcom_battmgr.c

[ ... ]

> @@ -1333,6 +1351,18 @@ static void qcom_battmgr_notification(struct qcom_=
battmgr *battmgr,
>  	case NOTIF_WLS_PROPERTY:
>  		power_supply_changed(battmgr->wls_psy);
>  		break;
> +	case NOTIF_OTG_ENABLE:
> +	case NOTIF_OTG_DISABLE:
> +		if (!battmgr->oplus_otg) {
> +			dev_err(battmgr->dev, "unknown notification: %#x\n",
> +				notification);
> +			break;
> +		}
> +		WRITE_ONCE(battmgr->otg_enable,
> +			   notification =3D=3D NOTIF_OTG_ENABLE);
> +		WRITE_ONCE(battmgr->otg_pending, true);
> +		schedule_work(&battmgr->otg_work);
> +		break;

[Severity: Medium]
Can an OTG notification that arrives while service_up is false be latched
and replayed into the next service session?

pmic_glink_rpmsg_callback() dispatches incoming messages without checking
pg->pdr_state, while pg->ept is open before PDR is up and after PDR down.
qcom_battmgr_notification() sets otg_pending without checking service_up,
and qcom_battmgr_pdr_notify() only clears it on down, not on up.

When the next session starts, qcom_battmgr_enable_worker() replays that
stale request and can spuriously enable or disable 5V VBUS output.  This
also contradicts the commit message and the inline comment in
qcom_battmgr_enable_worker().

Ignoring NOTIF_OTG_ENABLE/DISABLE while service_up is false (synchronized
with qcom_battmgr_pdr_notify()) and aligning the comment would fix this.

[Severity: Medium]
Is a memory barrier or shared lock missing between writing otg_enable and
otg_pending?

qcom_battmgr_notification() writes otg_enable then otg_pending with plain
WRITE_ONCE() under pg->client_lock.  qcom_battmgr_enable_worker() reads
otg_pending then otg_enable with plain READ_ONCE() under battmgr->lock.

On weakly ordered ARM64 CPUs, qcom_battmgr_enable_worker() can observe
otg_pending as true with a stale otg_enable and send the inverted VBUS
state to firmware.  Protecting both fields with a shared spinlock or using
paired smp_store_release() and smp_load_acquire() would prevent this.

[ ... ]

> @@ -1739,6 +1769,28 @@ static void qcom_battmgr_callback(const void *data=
, size_t len, void *priv)
>  		qcom_battmgr_sm8350_callback(battmgr, data, len);
>  }
> =20
> +static void qcom_battmgr_otg_worker(struct work_struct *work)
> +{
> +	struct qcom_battmgr *battmgr =3D container_of(work, struct qcom_battmgr=
, otg_work);
> +	bool enable;
> +	int ret;
> +
> +	mutex_lock(&battmgr->lock);
> +	if (!READ_ONCE(battmgr->service_up) ||
> +	    !READ_ONCE(battmgr->oplus_otg_ready))
> +		goto out;
> +
> +	enable =3D READ_ONCE(battmgr->otg_enable);
> +	ret =3D qcom_battmgr_request_property(battmgr, BATTMGR_USB_PROPERTY_SET,
> +					    USB_OTG_VBUS_REGULATOR_ENABLE,
> +					    enable ? 1 : 0);
> +	if (ret)
> +		dev_warn(battmgr->dev, "failed to %s OTG VBUS: %d\n",
> +			 enable ? "enable" : "disable", ret);
> +out:
> +	mutex_unlock(&battmgr->lock);
> +}

[Severity: Medium]
Should qcom_battmgr_otg_worker() check and clear otg_pending before sending
USB_OTG_VBUS_REGULATOR_ENABLE?

If otg_work is queued before a PDR down-to-up restart,
qcom_battmgr_pdr_notify() clears otg_pending and otg_enable without
cancelling the work item.  Once the new session sets oplus_otg_ready, the
leftover otg_work sends a spurious USB_OTG_VBUS_REGULATOR_ENABLE =3D 0.

Similarly, if a notification arrives while qcom_battmgr_enable_worker()
holds battmgr->lock, enable_worker sends the replay inline and clears
otg_pending, then the queued otg_work runs and sends the same request a
second time (normal otg_work runs also leave otg_pending set until down).

Making qcom_battmgr_otg_worker() the sole sender that consumes and clears
otg_pending under a shared spinlock, and having enable_worker schedule
otg_work when otg_pending is set, would avoid both issues.

>  static void qcom_battmgr_enable_worker(struct work_struct *work)
>  {
>  	struct qcom_battmgr *battmgr =3D container_of(work, struct qcom_battmgr=
, enable_work);
> @@ -1750,19 +1802,69 @@ static void qcom_battmgr_enable_worker(struct wor=
k_struct *work)
>  	int ret;
> =20
>  	mutex_lock(&battmgr->lock);
> +	if (!READ_ONCE(battmgr->service_up))
> +		goto out;
> +
>  	ret =3D qcom_battmgr_request(battmgr, &req, sizeof(req));
> -	mutex_unlock(&battmgr->lock);
> -	if (ret)
> +	if (ret) {
>  		dev_err(battmgr->dev, "failed to request power notifications\n");
> +		goto out;
> +	}
> +
> +	if (battmgr->oplus_otg) {
> +		/*
> +		 * OPLUS firmware requires the AP-side OTG enable property before
> +		 * it reports an attached OTG adapter through UCSI. Keep @lock
> +		 * held so otg_work cannot run before that prerequisite is sent.
> +		 */
> +		ret =3D qcom_battmgr_request_property(battmgr, BATTMGR_USB_PROPERTY_SE=
T,
> +						    USB_OTG_AP_ENABLE, 1);
> +		if (ret) {
> +			dev_warn(battmgr->dev, "failed to enable OTG AP: %d\n", ret);
> +			goto out;
> +		}
> +
> +		WRITE_ONCE(battmgr->oplus_otg_ready, true);
> +
> +		/*
> +		 * A NOTIF_OTG_ENABLE/DISABLE notification may have arrived before
> +		 * the service was up; replay the last requested VBUS state once.
> +		 */
> +		if (READ_ONCE(battmgr->otg_pending)) {
> +			ret =3D qcom_battmgr_request_property(battmgr,
> +							    BATTMGR_USB_PROPERTY_SET,
> +							    USB_OTG_VBUS_REGULATOR_ENABLE,
> +							    READ_ONCE(battmgr->otg_enable) ? 1 : 0);
> +			if (ret)
> +				dev_warn(battmgr->dev, "failed to replay OTG VBUS: %d\n",
> +					 ret);
> +			else
> +				WRITE_ONCE(battmgr->otg_pending, false);
> +		}
> +	}
> +out:
> +	mutex_unlock(&battmgr->lock);
>  }

[Severity: Medium]
Can a concurrent PDR restart race with qcom_battmgr_enable_worker() and
leave oplus_otg_ready stuck true or drop a new session's otg_pending?

qcom_battmgr_pdr_notify() resets the OTG state under pg->client_lock,
while qcom_battmgr_enable_worker() holds only battmgr->lock and sleeps
across GLINK requests:

CPU0 (enable_worker)              CPU1 (pdr_notify / otg_worker)
mutex_lock(&battmgr->lock)
qcom_battmgr_request_property(
  ..., USB_OTG_AP_ENABLE, 1)
                                  qcom_battmgr_pdr_notify(DOWN)
                                    service_up =3D false
                                    oplus_otg_ready =3D false
oplus_otg_ready =3D true  <-- stale
mutex_unlock(&battmgr->lock)
                                  qcom_battmgr_pdr_notify(UP)
                                    service_up =3D true
                                    schedule_work(&enable_work)
                                  qcom_battmgr_otg_worker()
                                    sees service_up && oplus_otg_ready
                                    sends USB_OTG_VBUS_REGULATOR_ENABLE
                                      <-- before USB_OTG_AP_ENABLE

Because qcom_battmgr_pdr_notify() does not clear oplus_otg_ready on up, a
stale true flag lets qcom_battmgr_otg_worker() bypass the
USB_OTG_AP_ENABLE prerequisite (and stays stuck true if the new session's
enable_work fails).

The same disjoint locking allows WRITE_ONCE(battmgr->otg_pending, false)
to wipe out a new session's pending notification after a PDR down-to-up
cycle, permanently dropping it.  A PDR down between reading otg_pending
and otg_enable can also send a spurious USB_OTG_VBUS_REGULATOR_ENABLE =3D 0
while the service is down.

Protecting service_up, oplus_otg_ready, otg_pending, otg_enable, and a
session generation counter under a shared spinlock would close all three
races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179801817593.382350=
.17491054554636592651@gmail.com?part=3D2
