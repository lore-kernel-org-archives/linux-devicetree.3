Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978145;
	b=LXf8c4+RPz4hJX5fnlTXf5yxVeAhdXEU+Qc1hYyJzsoC8spGKiyhn07HB6cMRuBg4Rxz
	 RQDwsmllrUIHOw2V88cFCWkpA7/UwHzaf1LD6HrF5LKBba6P982DVFWqr+XXNJUo3XCzI
	 klQZ3kN9LHMXkkqmoM+fN65PX4W35tNDgUxjprehzJ40rnEgyQ6/FxTplzsJkhvfkZN3B
	 /a4ZAcGeIDRu8h1PlSXpnwTufgtnASqMLVgz1hKn/npNIuJrmGBXn+RICb2GVZXwDukco
	 gGZOPOv9YUKhgulho1nwtsYZ2t75qPACldDg0BX2mrKtmiNyBS3oMhY+pH548gM4nwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978145;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Xqyah3EwwQQVKSQGyiU3IR2aRu4lcgkLCremJxK/k9Y=;
	b=OssFsY3MZ4USYb+6XR3l3z2q/OCBH0cRh9jleEmMT8macLvrTO+/I2rixGoliWerRwLc
	 9dRVJNXKLMg7wiSEEBMkKLD38e6DtrPuqb0D+awUWqXrS0tFq3x4rXnnRCDgNX+xg3rSn
	 XANvMTAH0GDya7PGoivw5dp/NlNNy9jvU9MoJcQ5/meLvpiqtosw+Fepzc0cIkhcQ9CfK
	 gIY+BNz3hs15GBLBqoaFfyREJD9a5E8eRO+8sB+f5lS3IuW4sBQL6Es/1NxxnA1ycrAM7
	 NuPL/+RWqYnwTsIhuEBNUzC4rxpJaSGEUPxfTfjw/VzIFEQa2uL2ZzJ9dqknRgq+HcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M78ASqEM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18976606A6B8
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:35:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M78ASqEM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DCDC1F0092B;
	Fri, 11 Dec 2026 08:35:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796978144;
	bh=Xqyah3EwwQQVKSQGyiU3IR2aRu4lcgkLCremJxK/k9Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M78ASqEM55licsYhUbGan+pF6xag+TrSTjU+nqzGSktaYSs1SL6cjDRQfBCkxQK/s
	 U96TZOK9lp45AjS+WE8x9uf8wKqVrJe5wihZhoj0r5U1a1Zm0C2Z/OqBUMDM2pdyUm
	 TJX2oucNHXlRijMkttgMyjwsovAF4/UqWoAd1VosKvXdwGXBL/CiNRoR065ahbRJni
	 9FtqLNOeZ45rrAHVyXYpmb28hzGhTCQxN19Zf+Sle6TPG2HYTjrE5iRGdhGuM7mdtC
	 GI1wmo24xhXYebnPClIiNfvezi5jEhAQZK3VrfGZLcqxzkNddfkT9MCkIQQBKhoU51
	 VRBErYEhtba3A==
Message-ID: <sashiko-outbox-262889@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v21 7/8] qcom-tgu: Add timer/counter functionality for
 TGU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Songwei Chai" <songwei.chai@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211082115.3718471-8-songwei.chai@oss.qualcomm.com>
References: <20261211082115.3718471-1-songwei.chai@oss.qualcomm.com>
 <20261211082115.3718471-8-songwei.chai@oss.qualcomm.com>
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
Date: Fri, 11 Dec 2026 08:35:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] qcom-tgu: tgu_set_dev_caps() collapses DEVID2 timer/counter
  fields into counts
--

commit ed4a6a91467710f7f8fed592909bb3a8b8a2dcb3
Author: Songwei Chai <songwei.chai@oss.qualcomm.com>

qcom-tgu: Add timer/counter functionality for TGU

This commit adds per-step timer and counter sysfs attributes and register
programming to the Qualcomm TGU driver, discovering the number of available
timers and counters from CORESIGHT_DEVID2.

> diff --git a/drivers/hwtracing/qcom/tgu.c b/drivers/hwtracing/qcom/tgu.c
> index 520d1fd3f26a8..a0896fa338e3d 100644
> --- a/drivers/hwtracing/qcom/tgu.c
> +++ b/drivers/hwtracing/qcom/tgu.c

[ ... ]

> @@ -308,6 +363,21 @@ static void tgu_set_dev_caps(struct tgu_drvdata *drv=
data)
>  		num_condition_select =3D TGU_MAX_CONDITION_SELECT;
>  	}
>  	drvdata->num_condition_select =3D num_condition_select;
> +
> +	devid2 =3D readl(drvdata->base + CORESIGHT_DEVID2);
> +
> +	if (TGU_DEVID2_TIMER0(devid2))
> +		num_timers++;
> +	if (TGU_DEVID2_TIMER1(devid2))
> +		num_timers++;
> +
> +	if (TGU_DEVID2_COUNTER0(devid2))
> +		num_counters++;
> +	if (TGU_DEVID2_COUNTER1(devid2))
> +		num_counters++;
> +
> +	drvdata->num_timer =3D num_timers;
> +	drvdata->num_counter =3D num_counters;
>  }

[Severity: Low]
Can collapsing the per-slot DEVID2 fields into num_timer and num_counter
program the wrong register when only timer 1 or counter 1 is present?

If CORESIGHT_DEVID2 has TGU_DEVID2_TIMER0 =3D=3D 0 and TGU_DEVID2_TIMER1 !=
=3D 0,
drvdata->num_timer becomes 1 and the slot index is lost. tgu_node_visible()
then exposes reg0 instead of reg1, and tgu_write_all_hw_regs() writes
TIMER_OFFSET(step, 0) while leaving TIMER_OFFSET(step, 1) unprogrammed.

Tracking implemented slots with a bitmask, or explicitly enforcing dense
slot numbering if hardware guarantees it, would avoid silently misrouting
sparse configurations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211082115.3718=
471-1-songwei.chai@oss.qualcomm.com?part=3D7
