Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663902;
	b=HF6eM6aQ9jCIqdx5y9MwVmXrCArhnoDvpie/pm2hETTIUGZLUzkDvsij27HKf9vW6xQm
	 jwT1uyI7RhbZP2hhBqpme+VA1DSCpvsN4Fxx+8Z8t931NSN1PWl0oDDPq1i+QHWdDxwRk
	 TXXGlNvwc2SdbcyAq+P0hYCTtGjCH0jyKWv6lUIEhJNmubKtsqrLLFSqMUtdJREXababP
	 4MAcMVgh5PI5PqLFtwxWynk50akOpL5LCpxpuzvKIboYGsSFwItytv1K0jdgIcVAmXMxu
	 MIZoKCHD0ZHkQ1KEPfJWGjzaqPmo2WnGLqszT5nC+2XR+cJypc4CL79OU8qSVL+xdsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663902;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=wZAoyej6KBzo5YBUQ+aXeKAIlEt2uTw7lbZurde0nwQ=;
	b=BstuxxTt9+3B5BsdQ046oYOkwjwUFkUhDB9jQSeaEpVDCJnZIk7Xsgp1eHdr2YpfeKI/
	 QqcuvSrWzBzdg4kjacGza8qzHN732lwnhE4H966aPUphOlPA6j+j3C3DCjjk1nMVHEfXb
	 77uV0rFX65Kbcoqya9Mt651fb/op9Y60hcpsX5tnEPtFi96/JIO/xHEx+mEtY2wE/0NT0
	 61GCa1GvGCYGV7LBvYDpUhl8W+NsDx/5/1S8TmxLseEWGB4nDOAShP0BzD+NwReWyty4r
	 7KArVGoz8hZrCOSqe2LEDaczGBMSXoUD4cMDPbbdYsvkwTqNOhuXu68WSp/seAupCGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dr7tHlCZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99699606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 17:18:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dr7tHlCZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0442D1F0093B;
	Mon,  7 Dec 2026 17:18:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796663902;
	bh=wZAoyej6KBzo5YBUQ+aXeKAIlEt2uTw7lbZurde0nwQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dr7tHlCZs3j243LvlaZnMB+gngNrUrjuTVX3qtbAjJB3O1o+U4q3jzI1duIYZvaSm
	 V3lq9PuAFiwlWceI6p3cvl1gJTtfOhHRNAgOGNjB9kw2LVnSh1atgJyMad2cnJcEOl
	 Lcbukir+Idb4LzAEfS32ICW4j6JKjT9lxUKLsn+qAgJNYZoNIADK8azw5ECNXXkwe/
	 6B76ynNM+zAeGLbVJnRqjE5eAZrAnDozMo2gSLmSp4DEXo6XGEHBEqEORfreLtAWkO
	 oBtji/X6430TCgHubt16aEHXvLBf21k17S7nb/tnPUpnjS8mzApb4fJ8TpA1fXPdH4
	 GY7qnigNQXXzQ==
Message-ID: <sashiko-outbox-254579@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] thermal/drivers/mediatek: Add GPUEB thermal
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Mergnat" <amergnat@baylibre.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-mtk-mfg-thermal-v2-3-794816882aa8@baylibre.com>
References: <20261207-mtk-mfg-thermal-v2-0-794816882aa8@baylibre.com>
 <20261207-mtk-mfg-thermal-v2-3-794816882aa8@baylibre.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:18:21 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] thermal/mediatek: data race on genpd->status in
  mtk_mfg_get_temp()
--

commit 2691a3d52d48566b3b76a91cd4956d8fbadf463b
Author: Alexandre Mergnat <amergnat@baylibre.com>

thermal/drivers/mediatek: Add GPUEB thermal driver

This commit adds a thermal sensor driver for the auxiliary device created
by the mtk-mfg power domain driver on MT8196, exposing the GPUEB GPU
temperature to the thermal framework.

> diff --git a/drivers/thermal/mediatek/gpueb_thermal.c b/drivers/thermal/m=
ediatek/gpueb_thermal.c
> new file mode 100644
> index 0000000000000..076520968d05c
> --- /dev/null
> +++ b/drivers/thermal/mediatek/gpueb_thermal.c
> @@ -0,0 +1,51 @@

[ ... ]

> +static int gpueb_thermal_get_temp(struct thermal_zone_device *tz, int *t=
emp)
> +{
> +	/* GPU off: -ENODATA would get the zone disabled by the thermal core */
> +	if (mtk_mfg_get_temp(thermal_zone_device_priv(tz), temp))
> +		*temp =3D THERMAL_TEMP_INVALID;
> +
> +	return 0;
> +}

[Severity: Low]
Can calling mtk_mfg_get_temp() here race on mfg->pd.status with genpd power
transitions?

gpueb_thermal_get_temp() runs without genpd_lock(&mfg->pd), and
mtk_mfg_get_temp() (from commit "pmdomain: mediatek: mfg: Expose GPU
temperature") reads mfg->pd.status with READ_ONCE() while genpd_power_off()
and genpd_power_on() update genpd->status with plain writes under the lock.

During GPU runtime PM power-off, genpd_power_off() also runs
mtk_mfg_power_off() before clearing genpd->status:

CPU0                              CPU1
genpd_power_off()
  genpd_lock(&mfg->pd)
  mtk_mfg_power_off()
                                  gpueb_thermal_get_temp()
                                    mtk_mfg_get_temp()
                                      READ_ONCE(mfg->pd.status)
                                      readl(... + GF_REG_TEMP_RAW)
  genpd->status =3D GENPD_STATE_OFF;  <-- data race / stale read
  genpd_unlock(&mfg->pd)

This triggers KCSAN data-race warnings under CONFIG_KCSAN, reaches into an
internal generic_pm_domain field, and can return a stale temperature instead
of THERMAL_TEMP_INVALID.  mtk_mfg_remove() also calls mtk_mfg_power_off()
directly without updating mfg->pd.status while the thermal device is active.

Tracking a driver-private powered flag in struct mtk_mfg, updated in
mtk_mfg_power_on() and mtk_mfg_power_off() with paired
WRITE_ONCE()/READ_ONCE() or a driver lock, would avoid both the data race on
genpd->status and the direct power-off mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-mtk-mfg-th=
ermal-v2-0-794816882aa8@baylibre.com?part=3D3
