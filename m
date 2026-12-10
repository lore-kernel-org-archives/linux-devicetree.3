Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891934;
	b=jfqN2ofIUFPkI98ynZRZOYtmmtl8p9PQvEqMBtiSCJsVilQNCUpspfBajTVRwVNxriGt
	 A8qolR+CGCD09SEDAL+rRR8JQKKFpFLHbX91Nn5jK+MBOhMEHP4IOMd2P3DpySy4pFbFh
	 tYSRxPLd0UMYux/YxJ2nBxu3HOMF1Ijdipp4AR1Fsn0iR7348CDsX88fRDLq7ws+m6gl7
	 ZiwIEBVTXxsW8ahMALKCjMgRu3KMGeoRGwvKqKCpbMlC0aE1/vveYNJpgXi2UMhjeGqAI
	 3NX6XC3HqouB/AgtMwolsoYDV8liLbo0tQY8v34dhM+8vzcNJXOBBmLMtxXK6/jeKsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891934;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+TT25T6+lD6WsN7JfvcRWffKlPt4l0TPH1vaf50Jo00=;
	b=RcSdotEdqWk7nRhtlrRnsRTCMmvK0a+BDprjCBtgeXgz42LriIzDddP75O8yyrtxDQJT
	 SAdVhIVwPVVG1A3BDkMA2aMxVoHtz5u6Or/ciBu7C0eH4tzIUmJLD9z0gypYS5yHzk5gF
	 05DKlZWYT+qoLSxAURiqfbmzZ1+uyUuHMNz2Y87lBeFJJ837A9JKktreIafNtwg3VhQa0
	 5mMLGcn8EuTl4nqhXPprEQ8TysXGPbdHf7/x8LlyoIW1oqat2aI6UKQOOEQmCCcNElrAT
	 wyO1CosKfG0wNHbJlqlPUgQwpbxmfLlZ4YXC+LqnaXtUuWi8oMUMgF+/93sVJZqEmwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=7wfXIi9W;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE66A606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:38:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE66A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=7wfXIi9W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=+TT25T6+lD6WsN7JfvcRWffKlPt4l0TPH1vaf50Jo00=; t=1796891933; x=1798101533; 
	b=7wfXIi9WjVlBCyi1tU4KQVFGnsKcGuYLADbCcZ998znUO/u76vN7AK5ERw4npbPETYtBZtn77Br
	c/8br+S20f2V4w+uBe64MeRt8Jde5gvQJtEI3Yh+57Y+mPOY8oBIllc0NDn5f/8u5mj7dvHnKyCdU
	KmMxo9pAGM247LZb7/wvC/R1tEMQhH85qkC9v8lBIbmTn0sTCHPJ81iuTOgVhpk4SQ/xxjb/0CHLZ
	6h681FVFhcbSPvN0K/xaYlelA2R5v9Mrom5FSB/+eOMFm4ZiVmV7CJIK0qhAmI1i/AMYHzuIGip0R
	+03Og/5XRCfBq1tweUXgLCFTmdsCqz5vdWpg==;
Date: Thu, 10 Dec 2026 09:38:46 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: sashiko-bot@kernel.org
Cc: sashiko-reviews@lists.linux.dev, imx@lists.linux.dev,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 Frank.Li@kernel.org
Subject: Re: [PATCH v3 2/5] ARM: imx: enable STOP-ON mode in idle if wakeup
 requirements permit
Message-ID: <20261210093846.6227ff4e@kemnade.info>
In-Reply-To: <sashiko-outbox-259703@kernel.org>
References: <20261209-imx6-idlestop-v3-0-802ae284208c@kemnade.info>
	<20261209-imx6-idlestop-v3-2-802ae284208c@kemnade.info>
	<sashiko-outbox-259703@kernel.org>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 09 Dec 2026 21:16:32 +0000
sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] ARM: imx: undisclosed CPUIDLE_FLAG_OFF and i.MX6SLL limit for
>   STOP ON
> - [Medium] ARM: imx: imx6sx_enter_wait() returns -EBUSY without WFI
>   fallback
> --
> 
> commit fbdefef46009e03369356dd0f8012adbee864487
> Author: Andreas Kemnade <andreas@kemnade.info>
> 
> ARM: imx: enable STOP-ON mode in idle if wakeup requirements permit
> 
> This commit adds a STOP ON cpuidle state to imx6sx_cpuidle_driver for
> i.MX6SLL that enters STOP_POWER_ON when no PLL-dependent peripheral
> clocks are active, and falls back to shallower enabled states otherwise.
> 
> > diff --git a/arch/arm/mach-imx/cpuidle-imx6sx.c b/arch/arm/mach-imx/cpuidle-imx6sx.c
> > index 83c5cbd3748e1..ce09452c2ca56 100644
> > --- a/arch/arm/mach-imx/cpuidle-imx6sx.c
> > +++ b/arch/arm/mach-imx/cpuidle-imx6sx.c
> > @@ -33,13 +33,38 @@ static int imx6sx_idle_finish(unsigned long val)
> >  static __cpuidle int imx6sx_enter_wait(struct cpuidle_device *dev,
> >  				       struct cpuidle_driver *drv, int index)
> >  {
> > -	imx6_set_lpm(WAIT_UNCLOCKED);
> > +	int ret;
> > +
> > +	if (index == 3) {
> > +		if (imx6sll_check_pll_are_used()) {
> > +			for (index--; index >= 0; index--)
> > +				if (!dev->states_usage[index].disable) {
> > +					if (!(drv->states[index].flags & CPUIDLE_FLAG_RCU_IDLE))
> > +						ct_cpuidle_enter();
> > +
> > +					ret = drv->states[index].enter(dev, drv, index);
> > +
> > +					if (!(drv->states[index].flags & CPUIDLE_FLAG_RCU_IDLE))
> > +						ct_cpuidle_exit();
> > +
> > +					return ret;
> > +			}
> > +
> > +			return -EBUSY;
> > +		}  
> 
> [Severity: Medium]
> Can returning -EBUSY here cause do_idle() to busy-spin at 100% CPU?
> 
> If states 0 through 2 are disabled via sysfs while state 3 is enabled and
> a PLL-backed clock is active, the governor keeps selecting state 3.
> cpuidle_enter_state() records the rejection without idling,
> cpuidle_reflect() ignores negative returns, and do_idle() loops without WFI.
> 
> Falling back to drv->safe_state_index (state 0) instead of returning -EBUSY
> would avoid the busy-wait.
> 
If state 0 is disabled, why should a fallback to that be ok? I think it is the
intended behaviour to do some busy-waiting then.

Regards,
Andreas
