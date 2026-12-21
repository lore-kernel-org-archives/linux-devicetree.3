Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797863472;
	b=xTuo+oOq0slGE23fyYjPDTMSYy+H5h6SuwRtqqeoGp5yRaJpYJ3PfjgiLaLPKuiD0mC9
	 XsDNNI4oxQgr1JHUH1l5yCI2K9i6UD1ZkEkQjsFUPC/fC+4eYRm1HKeeECwElE4KZlfEi
	 EIbWpO0mBGdHfJ7YkXgQjSUN8zV62d110XJzF00HBQU4/d/yaGsOy84t4z3Z2dapBZvkc
	 oqDkOxEzZY2fZcbhpDS3/3P9Xjm8gNzWsZO6QR12+oILbodLYowFq2DNj7KpwLjuTRZBC
	 Qd/kZ8nh70XJoCIOk0XGL3ENPv6rmn/Vd3MVUDGIgl+JplhgSBFWN8o90PFgrEVv91A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1efkh0toDtyLv25PPyt9RSyT0/LipMGNy/fZDdQQ6tE=;
	b=bwbu2Yhf29LxEh5jEfEI7lLj30Vnq+RmieZ+uu3AXReq/ayBqoCRrYoMpz+5OxHx+MTN
	 Umalh6OaMB3jopNX/LF1sRxp2Fx+XxxhUgzoWjiHTJ849QxrrALytXNpwH/6yqw5T5yRS
	 9Mm1JFu9ThoP9qgI5GE5FZHVWC/Es86/TQmKc9BbVPaLw3kOF51BiTLyBR8dcL99aGTuh
	 0Ks7oas7aXrjq8aYBASmHPw6Z6gggJCVcYM6HXTbjyDCEW0SCuCBLmPUqw4FcMCYNQIlM
	 2HTISAEMjb0LGPuynIPcxIcLgKZLTKOzt3Im3S1LNbfrOcJX13aiAMVzE5R+N5IaXmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=R5g09g6X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61B7E606A68F
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:31:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61B7E606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=R5g09g6X
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-681ed1a6cf0so1027931d50.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:31:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797863471; cv=none;
        d=google.com; s=arc-20260327;
        b=AtjBG8YTQjLZ/oznDVQfYvXEpiLWpF6Efcsvp1kYUVQahf5lW1Gt0vxQuhiyGIbXsE
         Fh/mDX6YiJz5lrLgeCisDi1HkH4ywIWgh8lQxgiXIrWUZ1sqGQAbwWxFxs01OQcxcD2g
         4wwDAYfHbe0m69iQsPReC+50TyB3FZKk+AkIC8OgHnYRBzEepZU4kcczGwy18v4qODBz
         zDTH7RQAXQm26XlugCkrJe/9kSKsj0+mVFSnMxc8kwxJ0ITiZxToPl2Tk117AxSIT8B9
         hI7OtA8li+ia1PaGpvPNIPMEMNkS4VIhRC+7BziGHLCA1rkxShwnwKawOFXElxdJFjEk
         U4bA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1efkh0toDtyLv25PPyt9RSyT0/LipMGNy/fZDdQQ6tE=;
        fh=xvoP9s4zBVVxYklwsnOuvT4pojSmZyg6n0Zj8e32IlI=;
        b=cUHfv3gYRneBZTccdedAtoIm7s6fV+ELzLnaIdVHAL4UQGbdUIkILmZga7Pnzktr+f
         9uUGhEFn5ULLl4YLslI3LwWfuH3JcFKQ2vHxOS/4M+PeKrEKqinhPsF244e3AlqZ4Ym/
         DPj3EMhTGw8xqZJCCo1c84XuiA0uAo/WRZ8bbf3TSWV0ZfWAVSm+vc2aJfUIpvU1mekc
         UBZM3KukOh4ul3RWgpP7f+tlBCOz6gVRpq8kVjo7+p9QNXbH0vSQ/UOFCgZxRWOrOKnN
         cpqiOl6nJM2uwU8ZGJVfK6tNQg4DZNT3y5j/8QTePVxMIBFQbJZ2J3+c9nkrBGkTjjwp
         k8zw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797863471; x=1798468271; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1efkh0toDtyLv25PPyt9RSyT0/LipMGNy/fZDdQQ6tE=;
        b=R5g09g6XOvZMoHdg/ry8RHMPXhHgu7gSIIQQkAT/U+yzF+E/iMwTzIH7OW00AbExNI
         JI7i9X+1HESj4h/ERQ04lRi7A2nSv2IHv0s24mP/J9VVPT5Beq1IGPQdN5Iuf+h+ULtV
         PavtYF1GAAcOOjXg7InbXS67rnnMMcUxuRgTM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797863471; x=1798468271;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1efkh0toDtyLv25PPyt9RSyT0/LipMGNy/fZDdQQ6tE=;
        b=VO7NK9w4OxjRs0jUqQuRjFCaA4HtkQhrSJzGYgrlAdcx0Ap7tgz/U4gyH/K/5fzK1+
         m+5yTQBGvYxBHAZkvlLi4VU5V54KIhMdtfBrcsgJ1SPCnsLwaO1Xczfa0WxNBQRLuJnq
         2jJqJOzRN/4gs+7Fd1ROZOoi0klTz6ldsyJ6HqcXfNIyCetIL1kxIpgQ38svwCwid+4G
         f28Ejb5MSODq4ysWXvijGbAm65WgSNN3eIWOeo50p5TNp4FhlhovDFiqF/+id9l7iwkV
         k2O0AMHo6leyjSwb5y0amtpx5YhY7IysFh+RI+coSo4F0B2auOWqKg8phxm0t79gRjP2
         hCrQ==
X-Forwarded-Encrypted: i=1; AL+hErGLlsy9U92P5FbK7Cl+GKDj0npFHYxJH98YawF1ZEGoCyLQ8IUq+CtsE+TNhq48uTFOfbmy0FiJVx0N@vger.kernel.org
X-Gm-Message-State: AB4q+uENGo5TdjiyJK+kml291zqjnUlaTyH3NIQswJus95S3Uc30xdVM
	NBSFFyICeiiQsdrwWXosejLXFA8l3eHiZNY1tTLVh+rO/er/KsORvy1eoZZ4Pb0CVyzQerh0BL8
	657KqLJtUuscabtwxJ6GImMu0eiMS6Dzq5s1zflto5w==
X-Gm-Gg: AZFdTZeTKbW1O++PizqJ5gdytSdD85puGybZu7BB/e/u4eigMhhwjmjXuncIniLmkVQ
	EAsTixfIUj3VVlgii6puhGap0WYlbxYkBpCxu0Eh5EbviDgr/78fu9SnnTPj0M/HMUc3/YPSsGY
	H+ALiji3Cp/QWJsyY8xha/L4yV/nh9NcnKsdWibNZvBDAdM9M7VtlhLEb6WhW8xi5NEAMWI0wax
	5tBci0CoIEe9kzpvI5W/9E0yAQdW1h0dVJhXrwI4i8yFjkqoWp7iDbfq4LdQmuwfNRaZm5Z4GAr
	qf70y00P1EgRhCDITJfqdDGkDxUqMg4FCZCfEEdZGR8JyQMAKcLlzZrJYtY+Qrvb4q4mUFRF0Ri
	VJGnSX4PLEcFRgsNjdciyFLLu2NbMmunA4/PvUXIPlGno4mWKaZKvWhwhJ2jCGRGcqlclRAHcbM
	mPLyoFxAd8sCCkvQ==
X-Received: by 2002:a05:690e:4853:b0:67d:994d:3923 with SMTP id
 956f58d0204a3-681da78b007mr1020258d50.70.1797863471561; Mon, 21 Dec 2026
 06:31:11 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219075052.3490810-1-dario.binacchi@amarulasolutions.com>
 <20261221101846.GO7232@e132581.arm.com> <20261221-new-sage-elephant-bdcd20@sudeepholla>
 <20261221115957.GQ7232@e132581.arm.com> <20261221-comical-righteous-anaconda-f6c911@sudeepholla>
In-Reply-To: <20261221-comical-righteous-anaconda-f6c911@sudeepholla>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Mon, 21 Dec 2026 15:31:00 +0100
X-Gm-Features: Aa3M54oe_JbbocIUchO2pWyuHxoBEtu4XINVJ0bVUSGam47wW0JrqHLALYopYC8
Message-ID: <CABGWkvoGch4tV5toNXPzu+L+J56YTzkHnPxV+RGaXWUONDYG7w@mail.gmail.com>
Subject: Re: [PATCH v2] arm64: dts: imx8mp: Set arm,primecell-periphid in the
 ETM nodes
To: Sudeep Holla <sudeep.holla@kernel.org>
Cc: Leo Yan <leo.yan@arm.com>, Frank Li <Frank.Li@nxp.com>, coresight@lists.linaro.org, 
	regressions@lists.linux.dev, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Thorsten Leemhuis <regressions@leemhuis.info>, "Rafael J . Wysocki" <rafael@kernel.org>, 
	Ulf Hansson <ulfh@kernel.org>, James Clark <james.clark@linaro.org>, linux-pm@vger.kernel.org, 
	Mike Leach <mike.leach@arm.com>, Christian Loehle <christian.loehle@arm.com>, 
	linux-amarula@amarulasolutions.com, Peng Fan <peng.fan@nxp.com>, 
	michael@amarulasolutions.com, Conor Dooley <conor+dt@kernel.org>, 
	Fabio Estevam <festevam@gmail.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Shawn Guo <shawnguo@kernel.org>, devicetree@vger.kernel.org, 
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Sudeep,

On Mon, Dec 21, 2026 at 3:00=E2=80=AFPM Sudeep Holla <sudeep.holla@kernel.o=
rg> wrote:
>
> On Mon, Dec 21, 2026 at 11:59:57AM +0000, Leo Yan wrote:
> > On Mon, Dec 21, 2026 at 11:33:54AM +0000, Sudeep Holla wrote:
> >
> > [...]
> >
> > > > The change below uses a CPU hotplug callback to read the ID on that
> > > > CPU, either at device registration or when the CPU comes online.
> > > > Could you confirm if it can fix the issue?
> > > >
> > >
> > > Well that is still not complete solution as we may need to take care =
of
> > > the same in CPU suspend/resume path ?
> >
> > If the CPU is already online, cpuhp_state_add_instance() runs the
> > callback on that CPU. If the CPU is idle, it has to wake up to read
> > the ID. So I don't see how the local read could race with CPU
> > suspend or resume. Am I missing anything?
> >
>
> OK, if it is always local read, then it should be fine. I was thinking if
> there is any sysfs entry that can be force read on any CPUs.

On this SoC a local read does not seem to be enough. A read of the etm1
registers done on CPU1 blocks while CPU0 is in cpu-pd-wait, until CPU0
wakes up. With CPU0 offline it never returns. CPU1 powered down does no
harm to a read done on CPU0.

So here the access depends on the power of CPU0, whatever CPU the ETM
belongs to. I asked Frank and Peng about it in the notes of the patch.

>
> > > Just disable coresight on this
> > > platform or don't do power management. Looks like both are mutually
> > > exclusive features on this platform(either because of h/w or f/w limi=
tations)
> >
> > It's common to enable both CoreSight and CPU PM.
> >
>
> Understood, I was referring only this platform.
>
> > The ETMv4 driver already reads the ETM registers on the local CPUs.
> > CoreSight also has callbacks to save and restore context across CPU
> > suspend and resume.
> >
>
> Agreed.
>
> > I think we can keep both features enabled if the AMBA bus driver
> > also reads the ID on the associated CPU.
> >
>
> Ideally, it should be just power domain needs to be turned on to read
> those registers.

That matches what I see. The ETM nodes of imx8mp.dtsi have no
power-domains property today.

Thanks and regards,
Dario
> We can't may AMBA peripheral ID register reads CPU
> specific, that may need some new binding. As Suzuki points out, the cpu
> property doesn't explicitly call this out today and (re)using that may
> cause issues as it was never intended for that and we may break
> compatibility if we try to use it now.
>
> --
> Regards,
> Sudeep



--=20
Dario Binacchi
Senior Embedded Software Engineer
M. +39 328 0625246
dario.binacchi@amarulasolutions.com
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=
=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
Amarula Solutions SRL
 Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
info@amarulasolutions.com
www.amarulasolutions.com
