Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537985;
	b=2uIYAItsTgSrmCJ2FO3JIxXWtQETgg2zpVJFR7yq7VGvNEhfOcmp9kEfL/huKuy0+KWb
	 2WHkPXnjHHfSmUDn7ewFtTwVHUol1MV4rI1acgi+/Pvzxifjs4Uql/DJ3GfW8oPrLKldS
	 4RdNd2WfEeM8+TSjmVT+j25HcNMEvoxSeb3V2ssiB488Ql54A1VKjIFC2ngbBi6uGUjia
	 arGYaO7qWJTqSkHNre0SH3mXNBuUPDoHPCuETNk2rPQaE93zIho39Gq91H8Ev4+BZg07Q
	 CO3g5Ib9F8qVPFr4D37NSy5Q5NrkDAEXqsl4EuRtLnflQPRSyObasayZyD/VnM2nXrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537985;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pr1ZGZlGhLrfD3Qf67+6WfjFAQWxeGmb4kNZyS4DV7I=;
	b=Ut4B+B12C0VohxCQ5eVWOK1xHDbdtkSMPl5mtNOZyznAWKJjrikkXGn0jJch92xWTR8T
	 z553GN1vEj2f9GjuyVfICpUtlue2nuOv6iTStyoNLv1xquResLvECNPTfpCMSscYzPCk8
	 Zla1ufIwfqJfl4DA+XMxP2g0PYCZFMLgm7XA0WaJ9EdJCpq0ulAPQWRFTalAjZ9EAHowe
	 tCu57VAESM3XGTsaaX5rxXOYnXTJLIwS/S0+IP+QFnXiGmJBotn5YV33Afl0X4qKGHJ7I
	 JHiS9tZCCJg0yjEibUbT8Ldgr04R4j+tZDbz7/sgeyB26oKNh/6EHheB80x/vxRhzbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H+Fyu8xt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50680606A32C
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 20:06:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H+Fyu8xt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFE171F000D9;
	Thu, 17 Dec 2026 20:06:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797537984;
	bh=pr1ZGZlGhLrfD3Qf67+6WfjFAQWxeGmb4kNZyS4DV7I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H+Fyu8xt1L3zcqdh+7BzKib14TzUGDKHVMDBF5dvUGSRGdwJHbrAZ6kXYqAI2No4H
	 9CdFMX2oXtEWiBDfWcH20yBQfEuN+LW+/lPwnQ9V1wfnNvzfgOPnFjItGs6GzK9xV8
	 QHgMmxACJmPSyKHd++/GUQMIy8f+fXKA1IRoSi2CwIY9ztch9iLQtEYJdOzUP47NR+
	 R+jut05+Ec1drH+GBcTS778ptYWYBB8U/iVIt24I2Fb+yHJbbJ3GBIGgzGLtojUJfx
	 xoYrBcmXA88W6Z56e8pD+svnUw06spDYISeitXi7+t4VH79jJA7xIj+ZbGnx93oka7
	 EpDDaLRYRDA9A==
Message-ID: <sashiko-outbox-276111@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 32/36] media: qcom: av1e: Scale the clock and bandwidth
 with the load
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dipayaan Roy" <dipayaan.roy@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261217184700.2460913-33-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
 <20261217184700.2460913-33-dipayaan.roy@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 20:06:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] media: qcom: av1e: stale sess->mbps inflates load after reset
  or suspend
--

commit 6df1268e7c3b97c720a599ea96eb561e77a522df
Author: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>

media: qcom: av1e: Scale the clock and bandwidth with the load

This commit tracks each started encoder session's load in macroblocks per
second and scales the AV1E core clock OPP and DDR interconnect vote
linearly with the total load across active sessions.

> diff --git a/drivers/media/platform/qcom/av1e/av1e_core.c b/drivers/media=
/platform/qcom/av1e/av1e_core.c
> index 2e437ec7cd3fc..7e57f0163c1bd 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_core.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_core.c

[ ... ]

> @@ -464,6 +470,42 @@ void av1e_core_fatal(struct av1e_core *core, const c=
har *reason)
>  	queue_work(system_freezable_wq, &core->reset_work);
>  }
> =20
> +/*
> + * Sum the session loads and rescale the clock and the bandwidth when th=
e sum
> + * changes. Called under core->lock; a collapsed core picks the load up =
at the
> + * next power on.
> + */
> +void av1e_core_update_load(struct av1e_core *core)
> +{
> +	struct av1e_session *sess;
> +	u64 sum =3D 0;
> +	u32 load;
> +	int ret;
> +
> +	lockdep_assert_held(&core->lock);
> +
> +	spin_lock(&core->sess_lock);
> +	list_for_each_entry(sess, &core->sessions, list)
> +		sum +=3D READ_ONCE(sess->mbps);
> +	spin_unlock(&core->sess_lock);

[Severity: Medium]
Can this loop count stale sess->mbps values from dead sessions after a
core reset or system suspend?

sess->mbps is only cleared in av1e_session_stop().  When
av1e_core_teardown() resets the core after a firmware error, aborted
sessions stay on core->sessions with their old sess->mbps until userspace
stops or closes them.

Once another client reboots the core and bumps core->boot_id,
av1e_core_update_load() still counts those dead sessions, pinning the
core clock OPP and DDR bandwidth vote at an inflated level.

Filtering by sess->boot_id =3D=3D core->boot_id here would prevent dead
sessions from carrying their load across boots.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217184700.2460=
913-1-dipayaan.roy@oss.qualcomm.com?part=3D32
