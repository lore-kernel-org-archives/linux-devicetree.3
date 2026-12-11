Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017330;
	b=chVLY8GjBCbRTrUesUMyq55Xj/4ue7HzObbHDZeKIVsYqdAVzgbzqtdJNYA385cKr6gj
	 qbFviMBipi4s7ed3HBpKFvXhu7XLsvHfgLGBkNddc9KpxSvNi1h5bxeBUMPiFKhcuz7lY
	 B+xT4o5Sj+BMPNO7cW+/yCZmD+L3q1HcPVWj0nR/l5Yjy8c+pNDNtBKbnKOe8PTz/wkGY
	 BysyqC/d1D8JEwiTZvaZoJgiMyQmKjQo9lYWfo6LwA/mAQFar/UPVQ55b89T5hJOCGKgA
	 PZVTGILehSRtbPRfwQDq8OTL8zjJkp0hAVXkb4CfqbqKy2PF0wr/RzibkrrDEKPSDKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017330;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=punY1S7FGbXCmy75tZ3CagO5JWOjk3eXxhM78Cq3uyM=;
	b=MN8uZrJ5k08CXo3O/t/W1dUuuxl6Qj3VNzvJA93qvMokHXgfFookyPVkz47bOiCUreYH
	 hU3cjtrGXHauQGvxBqY9NiZFJTFuR512jNi1v47EPYnAU+XekEA1b8SKRjcdcleowpqvG
	 GKsbCBRxIe/JjLAUDCnp/RE9+URHjTxyDKAeRSgEovBBNLJcChEnAVjemY/CFNCFyCO04
	 xoz+0zMEv/9SOIBBB15X4IQMUGaoeVKWgHvKLCaNse6xn6Vkgs41I81ERUUgQKQ1ob/Lh
	 kh3nt37gs9XpEfc+fI3JVkWqUfo9loavfYc+vwIEOeGUbweDYOWgSzgfHc3u22mqc/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=USXTaw6K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 566C2606A32F
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 19:28:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=USXTaw6K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0275C1F01564;
	Fri, 11 Dec 2026 19:28:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797017330;
	bh=punY1S7FGbXCmy75tZ3CagO5JWOjk3eXxhM78Cq3uyM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=USXTaw6KQwLefJfHxag87IACnwrmAgOHeePV8YTQz0OVFrYQQOVklLA+muZtOvhK8
	 nVPCpVsqY3Oh6w1On9MLMyVA9CpAZfTGq26m8RUZa6/NzMU3lTNEKj4m7lwdLmduxC
	 jVldPVUfw9iPt3ThZurZ/KtOiZYg4uuR5BB+goLLn/bE6E4W47FhelWyMWHQEBZB+4
	 rqmyx7phqJT7+gCQO20tOW8v/3ezZvUXHFAudHfd44oTwjIk5CDBIGFqCvOlB/RtaG
	 9At10YW3gHfHOV/JICnsNrr0MVrfCnhkg6If0qzwjBh/Q4xnTu8hQBnjJ4FEuDw0Am
	 Bu4W5xnE5T/DA==
Message-ID: <sashiko-outbox-264408@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] coresight: tmc: Add support for Embedded Trace
 Streamer (ETS)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Chan" <ericchancf@google.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211191316.1122535-3-ericchancf@google.com>
References: <20261211191316.1122535-1-ericchancf@google.com>
 <20261211191316.1122535-3-ericchancf@google.com>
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
Date: Fri, 11 Dec 2026 19:28:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] coresight: tmc: double ETS disable and disclaim after
  tmc_shutdown()
--

commit 9f4a3010f5ded6064bce88c817c0c37b3f9939f4
Author: Eric Chan <ericchancf@google.com>

coresight: tmc: Add support for Embedded Trace Streamer (ETS)

This commit adds support for the Embedded Trace Streamer (ETS)
configuration of the CoreSight TMC as a sysfs-mode port sink without a
misc character device, and stops active ETS streams in tmc_shutdown().

> diff --git a/drivers/hwtracing/coresight/coresight-tmc-core.c b/drivers/h=
wtracing/coresight/coresight-tmc-core.c
> index 2e67e4a6d9639..f46705c07f9c8 100644
> --- a/drivers/hwtracing/coresight/coresight-tmc-core.c
> +++ b/drivers/hwtracing/coresight/coresight-tmc-core.c
[ ... ]
> @@ -910,6 +936,8 @@ static void tmc_shutdown(struct amba_device *adev)
> =20
>  	if (drvdata->config_type =3D=3D TMC_CONFIG_TYPE_ETR)
>  		tmc_etr_disable_hw(drvdata);
> +	else if (drvdata->config_type =3D=3D TMC_CONFIG_TYPE_ETS)
> +		tmc_ets_disable_hw(drvdata);
> =20
>  	/*
>  	 * We do not care about coresight unregister here unlike remove

[Severity: Medium]
Can tmc_shutdown() and tmc_disable_ets_sink() disable and disclaim the
ETS device twice during kexec?

tmc_shutdown() calls tmc_ets_disable_hw(), clearing the self-hosted
claim tag while leaving csdev->mode as CS_MODE_SYSFS.  During arm64
kexec, device_shutdown() runs before machine_shutdown() offlines
secondary CPUs via coresight_dying_cpu() -> tmc_disable_ets_sink().

tmc_disable_ets_sink() then calls tmc_ets_disable_hw() again, even if
csdev->mode were already CS_MODE_DISABLED.  The second
coresight_disclaim_device() hits dev_WARN_ONCE("External agent took
claim tag") in coresight_disclaim_device_unlocked().

Setting csdev->mode to CS_MODE_DISABLED in tmc_shutdown() and skipping
the hardware disable in tmc_disable_ets_sink() when already disabled
would avoid the double disclaim.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211191316.1122=
535-1-ericchancf@google.com?part=3D2
