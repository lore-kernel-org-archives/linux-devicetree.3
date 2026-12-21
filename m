Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797871191;
	b=pcj76rpLWwVCV9oduWrS0jgRvZ+9Ria7NIB4UA/9ZtLMSpN+fSJBWpsApz5YkaiWhD6t
	 52RiK5C7yQUSTqpNY3VsBUSRxL+VBmJpYsyAJFdKIqlUduYGcCavNps0C5Ou1tUWlyqWP
	 /xBUUeKJ10cNO9lQX4m3ae4Xu+H50anMBNCVmLCmvMM44qQMSFbdGxYvqHyqHdOXNO4lj
	 Xdl1NZTS3TW5SXO3cazTj1ApM25ZEfc/vZ15hXsUlDk+yTGqvnm/p7jA4dPQ//eBl45Ne
	 Lt+3yP4ZGGvX1cZForOIv1n7VHaNoJMnf3nTJPtJnUZdUZuZ/QOTPxDfJaFfaBuNb8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=e1nzZ+i2IcgB1TanvtASmUyjp7NfEknOFmTlXJtQEK8=;
	b=DCQVOHuwU2uu/ULZ6QlWEz7SYmtVDMuEV6KBC9N61e7noRSNAUDYhxzYiyGfoBezr/MR
	 UuTUlepgZNkCOyOmrNneWkBahIPXm1tnJuC1Tzl1p8iwyNMBdWhbV0tQ8QrR8ReCJ/1oH
	 fCyG12r8xCCftElxF/m3rdlfL3+UoS+EalsoJmLaEosW69m/SvTsugg9LtvUqathUWthl
	 bZILEKl31q6pc3oPIzQw1uTr6ngCh3CQj5HRhN6KfFGVeK16XApf1wkTyUa5VECwoqFvz
	 yZsxNEHagCL+/v8a4cFm1YcwngBSNnxNWRC4f4FYmv2u5hEFiECWGqQw3+2AuUXcTKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Gs2lWkvu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 726F1606A330
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 16:39:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 726F1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Gs2lWkvu
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-681d53ff8f8so1631510d50.3
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:39:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797871190; cv=none;
        d=google.com; s=arc-20260327;
        b=acV5StauHYOUNVtfDkDmGZQJwit/+tHEhNzKCeVyWBuNb9SFoCXgHpWX4SHTkC2Ytw
         hsO49qWNQo/dGjtwLe32IbeZS6aHdiggBlyxPXuU2PUCP7R8aZj/q4trAVl58u4oIKig
         r6IRGrEgxnMMsQjldL7FtLehVXwO4VgW87U5+5H1OQT4KYtl+9ExKEkKIapObnN5GfHD
         /6Tbv6RPpqYzx4dD1Uq94qfu/Ea3MCIAGzLb6PLHe51HQw6W+RsRCVVFc8S0R7ht8L7i
         zk5H4p2JtfLJP0sumgLrsktNRH9YIftbhgXXeKR4n4qk3GC9q0GW2a72ElRkgFqFp7JB
         42pw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=e1nzZ+i2IcgB1TanvtASmUyjp7NfEknOFmTlXJtQEK8=;
        fh=ZYZFicJBmVar2q//vCuDBA38C6phwxH1ZPayH8rraOc=;
        b=nV42Sa5cKZn5bXtu+u2qSR4idEcKSHDsBoww7BV/7ZCQ/zVp0B3ztnTFhWDH+zPBHk
         VUXfxXVCSSw994tpe+vT0yVSGD/Bs2nXO3/awwXYFpOBpC4NP1l0MzuWW1t8wEU5kIiQ
         aoYD9SrIGc9DZDWuXxa0upGytKxeZcCJk9dzrYRhwcHRGSsOh16aLhND/pZtPihahLBP
         4p+6Ga/L5uW1NzWkw4AAQzD6c7suCEPsQ0A3os7R8Ao7sYugC3LGbRYrQZJEqrm7s0o0
         Gf0uOV9iGz6c/RBXhaGIxTvDmaRitcrr+SpZnJZjWduQrDf/buX6PTvT20clg8MK6zLq
         /tRw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797871190; x=1798475990; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e1nzZ+i2IcgB1TanvtASmUyjp7NfEknOFmTlXJtQEK8=;
        b=Gs2lWkvu44ya/+EySyWrGuvsWBxCnSeNgzQUEbPPLia4ta+DF7SP5bP0M/si7pxySb
         tMSLDH5miXg9ngTXoNHTL/UIJUCkguxfcnGokoKK11k27DYK3nXE+1vpUgZeZ93Hk2eP
         mL8MuevQEtI57bIIhYlFcMyounS4OPLp/0Ox8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871190; x=1798475990;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e1nzZ+i2IcgB1TanvtASmUyjp7NfEknOFmTlXJtQEK8=;
        b=KHtOWjr1Kob7QMFOlpt8pBpUG4H+ZLHjhksuYryzCDmgJgpZXQRTcDe2voJLIzOqFw
         rH3qD6cwY54Y41I+wA5VeEteSRx/5O1Puiw/z+6Dmi7q5znx4Ix4zRHSjv7CM1QzzzUs
         StsrqBZNt/inmd2HUeWUlUg8cacKE9nyaPF4yiAM/NdNTmNI8ys+BzSTDTP3lJkBWe1c
         fZSj7eDzozFJFB8xAjzCaFe22TwCTmcTGEuFgBQ1dwWP53Ol6fAo+ZJbjEnJgJOuLvwP
         0dWTAK6ERZlfxlKm/SqnF4RGp3IxxN02ue/y6Va5EjPo2xFtByAlMGVFTrwh1bf3WXSm
         mFsQ==
X-Forwarded-Encrypted: i=1; AL+hErF4no/RNzT44SXkSpoMYNKPqSBwe031S3wqSMIOsfkGibhHRzVA6Ulp4AjqS/L4eSBQixzM8AtVw12v@vger.kernel.org
X-Gm-Message-State: AB4q+uFzCF7A+4eQW+SlY8Z6oAFU9GAuJ0WP6ILNbJG8QzoGTWQQxCA2
	8cslic69rDBza3dxeDplw2N9vr+rh7zoGYezOaFdK+i7a/d5qWPxyXjehi7kO13QqKdwP7HvB8B
	ksRSyGPQV/whZuOSDeTzOAugw0OkJrYTqwn7ZC50O9A==
X-Gm-Gg: AZFdTZdWFJPFXCICbU+CNTFgAkhQE2Aszx6JEJiE0aB6SkpY5Q/WrR3KY5FyMz2M74c
	NLkWOFlRdAWGEkc7lRhgN0+XAoxQips7mnX9PdZi/85T5Tp88wUexRkY88hTH6fANj8m63x2yxD
	96f9p9DojLUJGcS5SDFF3JTZR4aYCxn/jrOr7UHdoYfikBlNlSIxejkZT8ZObV5cQCoHRqnkPTS
	zBSR/iYquneQbDTCst5w9sIPAjYZoAs5XsM/rUgSv//Dq9V+Bz7zY0xxQNZvX06BOmjB+3VyEzW
	9LD+AYx6Y1noyRRRbCbt0J+u75qx35i47Nl2oU2E1RudKb5Yz+Beq4K/k49LmyOieJal/KKgzPm
	tELZ00EuPb6t3ngNU6tv0DKJNzA6Y7X6FI55jR2Xx8edZIiRlSlty6oLI2QzChp5CcCtCrVYG9y
	rwF/+ZGxQx+b+kcg==
X-Received: by 2002:a05:690e:4396:b0:680:b23c:6eae with SMTP id
 956f58d0204a3-681da78997cmr1037481d50.68.1797871190398; Mon, 21 Dec 2026
 08:39:50 -0800 (PST)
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
 <CABGWkvoGch4tV5toNXPzu+L+J56YTzkHnPxV+RGaXWUONDYG7w@mail.gmail.com> <20261221-dragon-of-splendid-renovation-dee2d8@sudeepholla>
In-Reply-To: <20261221-dragon-of-splendid-renovation-dee2d8@sudeepholla>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Mon, 21 Dec 2026 17:39:39 +0100
X-Gm-Features: Aa3M54p5Mht9gzLUKu8cWFKCNBZBDHz97KFlijMhsKmPNTxeNRR5xSJPWfBlLEw
Message-ID: <CABGWkvo9TmHUO2q14eioNNaMWGcjzJR8xdLhZ95hezX-WwVOWg@mail.gmail.com>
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

On Mon, Dec 21, 2026 at 5:33=E2=80=AFPM Sudeep Holla <sudeep.holla@kernel.o=
rg> wrote:
>
> On Mon, Dec 21, 2026 at 03:31:00PM +0100, Dario Binacchi wrote:
> > Hi Sudeep,
> >
> > On Mon, Dec 21, 2026 at 3:00=E2=80=AFPM Sudeep Holla <sudeep.holla@kern=
el.org> wrote:
> > >
> > > On Mon, Dec 21, 2026 at 11:59:57AM +0000, Leo Yan wrote:
> > > > On Mon, Dec 21, 2026 at 11:33:54AM +0000, Sudeep Holla wrote:
> > > >
> > > > [...]
> > > >
> > > > > > The change below uses a CPU hotplug callback to read the ID on =
that
> > > > > > CPU, either at device registration or when the CPU comes online=
.
> > > > > > Could you confirm if it can fix the issue?
> > > > > >
> > > > >
> > > > > Well that is still not complete solution as we may need to take c=
are of
> > > > > the same in CPU suspend/resume path ?
> > > >
> > > > If the CPU is already online, cpuhp_state_add_instance() runs the
> > > > callback on that CPU. If the CPU is idle, it has to wake up to read
> > > > the ID. So I don't see how the local read could race with CPU
> > > > suspend or resume. Am I missing anything?
> > > >
> > >
> > > OK, if it is always local read, then it should be fine. I was thinkin=
g if
> > > there is any sysfs entry that can be force read on any CPUs.
> >
> > On this SoC a local read does not seem to be enough. A read of the etm1
> > registers done on CPU1 blocks while CPU0 is in cpu-pd-wait, until CPU0
> > wakes up. With CPU0 offline it never returns. CPU1 powered down does no
> > harm to a read done on CPU0.
> >
> > So here the access depends on the power of CPU0, whatever CPU the ETM
> > belongs to. I asked Frank and Peng about it in the notes of the patch.
> >
>
> It is clear from the DT, the cpus can independently enter cpu-pd-wait,
> but if CPU1 is running and shares some power-domain with CPU0, then the
> platform firmware is expected to keep it on even if CPU0 enters deeper
> idle state where that shared power domain is powered off. The platform
> firmware will retain CPU0 at shallower state though the requested state
> is deeper. This sounds like a platform firmware bug and it just seem to
> be showing up now but I still wonder how this hasn't happened before the
> commit that moves idle driver initialisation early.

The commit changed the order at boot. The AMBA bus reads the IDs of
the ETMs in pl330_driver_init. With initcall_debug:

  v7.3       pl330_driver_init 0.837 s, psci_idle_init 1.092 s
  v7.4-rc2   psci_idle_init 0.609 s, pl330_driver_init 0.972 s

On v7.3 the IDs are read before the idle driver starts, so CPU0 cannot
be in cpu-pd-wait yet. On v7.4 they are read after it.

The problem is not new. On v7.3, once the system is up and CPU0 is in
cpu-pd-wait, the same read from CPU1 blocks.

About the firmware, I tried a TF-A that does the whole power down
sequence of core 0 except the final power cut in the PGC. With it the
read from CPU1 works. So it is the power cut of core 0 that blocks the
access.

Thanks and regards,
Dario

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
