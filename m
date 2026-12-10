Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895457;
	b=yz0seExAKBtEhh3WV3Juhm/JCC1bu9j+FkNg9VGpMSG8tN+U+WL7dgRWrqJnkUB/t03X
	 X5fLAx2DFhWtISE9sJ6qXLR2ZAdFTi/vuYA5RjXICPyYZje0QOlfbJB77UwwWvAsNMPC+
	 KAo8DgQ3A8YQPZvVHvhIXBfhAXkETmSUJBFVFlTm/vxYkUWm+CGys0uFG/KCrlLAZe9X+
	 FLEE/e3fh/sIUN0HS1RQXiOAunKI4kMlfR47gRIaKWBLEXAZtkXsyVy5qfqnqbo8hJg+z
	 llzt/i3WF+9/iATCXH4DzEYQbFy5iF90IfWZhSEm8qQkHFclrnmMZ9az+YbPvalGptA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895457;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4zEr+7veoDmdNO38yw0fIBxZ0DyWVgbfc6UmJWGYb/s=;
	b=fuqh+qXg6AU7vCsd9WIIaXelrjktaJO3aFDSVTOeYhpJAqLvm8+OCDQWeDxFatPe2hk8
	 T3o1n6MWoRf4ZX2ihR4gYfL2RInR7PpW5i1zWfaE71yfAUNF71D7/FsmQyDqsJOGskr73
	 V39XSzrjQSMbAKb7kouwlkRrOVsNTjRRAIj3d8LX3LGIpTSf9EqwLZhF/fj2ztRfEwWFV
	 3hxiDd1h5BB6VtyYR/UN51ghliWD/jSDNjBm3WLtkKftbjI9vCO9bR9ulBOBvDUpXtcu5
	 +BVjo92oPC5PjhwleOsu/6F1FNxu4h2Hi+WPSzkyHptpD1Y6c1so8T6Yu1A6IuyLZLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1Ycr6LA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46CB5606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 09:37:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1Ycr6LA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFFB31F00A06;
	Thu, 10 Dec 2026 09:37:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895457;
	bh=4zEr+7veoDmdNO38yw0fIBxZ0DyWVgbfc6UmJWGYb/s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j1Ycr6LAM9y3P+KIMKfy+XdKp2Wr1weR0hdDuJuQKSsZjhoBP+wrggAKHQj4Arc0Q
	 8dkjPWYn+O+WsAadsW4rOb2YnlBAZg2YWhwaPr0JKwi0i0SlYL385a3mFLt6VGzC7k
	 UCCf1txAwyrAdtPByGbcG1NGYfyjF0xRUZ71FTBgCla7z8JhII5no8tzc7veC0A9Do
	 xBFNbNcfvrGDhmdU8XOgET6WG6b5zwfBGICKEoKfBdHJOjuNFEyfSoYN0BD1om766U
	 MujEk/sX8zNjW8XwjvNu/AQCV2IZUvQHGZh7Asu5g1typjN8ctMsvLigQNFbJQBtaN
	 LjAb5sQPy0UdA==
Message-ID: <sashiko-outbox-260694@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v20 3/8] qcom-tgu: Add TGU driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Songwei Chai" <songwei.chai@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210092122.288828-4-songwei.chai@oss.qualcomm.com>
References: <20261210092122.288828-1-songwei.chai@oss.qualcomm.com>
 <20261210092122.288828-4-songwei.chai@oss.qualcomm.com>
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
Date: Thu, 10 Dec 2026 09:37:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] qcom-tgu: missing pm_runtime_get_noresume() in tgu_remove()
- [Low] MAINTAINERS: QUALCOMM HARDWARE TRACING DRIVER entry out of
  alphabetical order
--

commit 4c3ce9bdeffe92df0aa3c0483ea59554ec0af30e
Author: Songwei Chai <songwei.chai@oss.qualcomm.com>

qcom-tgu: Add TGU driver

This commit adds the Qualcomm Trigger Generation Unit (TGU) AMBA driver
with basic probe, remove, and sysfs enable/disable support.

[ ... ]

> diff --git a/MAINTAINERS b/MAINTAINERS
> index 3ee846e37066d..b815cc39a11a2 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -23174,6 +23174,17 @@ S:	Maintained
>  F:	Documentation/tee/qtee.rst
>  F:	drivers/tee/qcomtee/
> =20
> +QUALCOMM HARDWARE TRACING DRIVER
> +M:	Songwei Chai <songwei.chai@oss.qualcomm.com>
> +M:	Jie Gan <jie.gan@oss.qualcomm.com>
> +M:	Suzuki K Poulose <suzuki.poulose@arm.com>
> +L:	linux-arm-msm@vger.kernel.org
> +S:	Maintained
> +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/coresight/linux.git
> +F:	Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
> +F:	Documentation/devicetree/bindings/arm/qcom,tgu.yaml
> +F:	drivers/hwtracing/qcom/
> +
>  QUALCOMM TRUST ZONE MEMORY ALLOCATOR

[Severity: Low]
Should this entry be kept in alphabetical order in MAINTAINERS, between
"QUALCOMM HAMOA EMBEDDED CONTROLLER DRIVER" and "QUALCOMM HEXAGON
ARCHITECTURE"?

[ ... ]

> diff --git a/drivers/hwtracing/qcom/tgu.c b/drivers/hwtracing/qcom/tgu.c
> new file mode 100644
> index 0000000000000..faa2658cdedbf
> --- /dev/null
> +++ b/drivers/hwtracing/qcom/tgu.c

[ ... ]

> +	pm_runtime_put(&adev->dev);
> +
> +	return 0;
> +}
> +
> +static void tgu_remove(struct amba_device *adev)
> +{
> +	struct device *dev =3D &adev->dev;
> +	struct tgu_drvdata *drvdata =3D dev_get_drvdata(dev);
> +
> +	sysfs_remove_groups(&dev->kobj, tgu_attr_groups);
> +
> +	/*
> +	 * If the device is still enabled through sysfs, disable the hardware
> +	 * and drop the PM runtime reference taken in tgu_enable_store() so the
> +	 * usage counter stays balanced. Use the synchronous put: the driver co=
re
> +	 * disables runtime PM right after ->remove() returns, and the barrier =
in
> +	 * pm_runtime_disable() would cancel a still-queued async idle/suspend,
> +	 * leaving the runtime-PM state inconsistent.
> +	 */
> +	scoped_guard(mutex, &drvdata->lock) {
> +		if (drvdata->enabled) {
> +			tgu_disable(drvdata);
> +			pm_runtime_put_sync(dev);
> +		}
> +	}
> +}

[Severity: Medium]
Should tgu_remove() call pm_runtime_get_noresume(dev) to balance the
pm_runtime_put(&adev->dev) in tgu_probe()?

amba_probe() acquires a runtime PM reference via pm_runtime_get_noresume()
before calling the driver's probe, and amba_remove() drops that reference
after ->remove() returns:

drivers/amba/bus.c:amba_remove() {
	...
	pm_runtime_get_sync(dev);
	if (drv->remove)
		drv->remove(pcdev);
	pm_runtime_put_noidle(dev);

	/* Undo the runtime PM settings in amba_probe() */
	pm_runtime_disable(dev);
	pm_runtime_set_suspended(dev);
	pm_runtime_put_noidle(dev);
	...
}

Without a matching pm_runtime_get_noresume() in tgu_remove(), a
probe/remove cycle leaves a net -1 usage_count imbalance.  If userspace
writes "on" to power/control (pm_runtime_forbid()), unloading tgu steals
that reference, leaving usage_count at 0 while runtime_auto is false.

Writing "auto" to power/control then triggers a "Runtime PM usage count
underflow!" warning in rpm_drop_usage_count(), and reloading the module
allows runtime-suspend despite power/control reporting "on".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210092122.2888=
28-1-songwei.chai@oss.qualcomm.com?part=3D3
