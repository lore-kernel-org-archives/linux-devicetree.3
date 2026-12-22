Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965931;
	b=APJy+gAMMnEj7E84SIDemlbiC5UmQhVYsCO3Uf1BoGmkV40IUJ0hKIqG9fY6VWthHkVf
	 9CdA+Gk4F7bzprYpsh0WlGhBEM41ODc0Fecju3TjG8dbArA60I7f1lk88HvmzHqDq8ZNz
	 Mnej+YOdwR09jWfxGUFS7stX/pdQlKdaZR7UeA2MmizA+3HkO07XIsvbD6Xa0acEYhHNR
	 ZF4R9kAohZGTDRpmGBf3Z9h+zy8bqeGmMq7OqHp+uc8J9vbrc4A4vgUx8oRlERdLkrmyr
	 MmgVnd+eifcaqherlJxA2zqznLWdlbc559mLkS6GOqBJ3RGoq9fmbkKaQRAm5ueOJzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type;
	bh=cn2i/VWAQyKzs8AbKAykUBc27Iwbix7hlD2F18W8nCA=;
	b=hysVvgeRENeNMJY+mqBpKKKmSwMF3gN9/JpJEsAo+a9gDpP0oTH5i0ScywoZh/RaeaIL
	 NIfBY0ksy24Sh5o8D9yBkgNGnXz2JqqqFEvpVoobaAFjFJ4s468BylosuXMsEjI5Sjvl9
	 tIvJ6V/DJSmLnUTEPdqKaSQwsDx8lqRp29TuQo+qNZiikHWVSQyBhDyWJUA8AoAb0qxqz
	 JoZWrA5BNB/2tVJ8EscTbNF8XWoQLPXd+SZT7VTJq8A8BqGjyslXswFTkCe045AnWUkVw
	 A+yHBgUHOSbImXhBOnrwjQfgDa1/S9kfKfdYXozZ4gyrmJwrJY9IKJjQv53NEgxpVMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Td+nXxTj;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2848F606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 18:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2848F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Td+nXxTj
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5f9938cso645354c88.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 10:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797965930; x=1798570730; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cn2i/VWAQyKzs8AbKAykUBc27Iwbix7hlD2F18W8nCA=;
        b=Td+nXxTjWMGLe0y5XC60iY+RJOHdXAXyUhsa6Crj5R9HXpj/ShjCRnqD7HT/tpSZGJ
         d5/IPBt1kbjdKafOuxFiZXd+bBGlsAUSI+iv5xQSk1yZJEJU6k2rmsgiM9sh7AHDB+ZL
         oVH3dliG3pGPMzQehr11wAFezgkG8wliI+ObJAzFb2cwZ0F/64GRY7SeMCcfpUej8+rb
         wmk0aV6QSdqgAHDv/59UOSA2rTi+AojJO7GoeBACUpA7NkfcZJZadE47FbsPqJE6Qcz7
         SKFaOoSNeuFAZuQv6ayqsMY4unGCenjGooJ9M80yxqkLf0598THI3krtvCuv/o4lDxSp
         uILg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797965930; x=1798570730;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cn2i/VWAQyKzs8AbKAykUBc27Iwbix7hlD2F18W8nCA=;
        b=HXeY7IzkuljsWloyo1ol05vT+hl2fVwv0WEsym6SU0GmsmjNVd+fWpyH0ELypqApXy
         7wAiqsKYi8dI24axVYu97vcM0hjplNDE26ZN4IK9Xn7L/Ks3btOUxN2E9NLf/Bo5hn7j
         0kJFS12BOyrADS+XTUy73jm56X55OYV/Ra2jgg+VEai0ZLMrHLlWnP4Ij8/iNCq2+QOr
         WSSVbiuuwLlL0zUE8ewGmHYVsr538mihipsAKE/H/z9Koq++DrYMtjIIkdVHOyNI4O8u
         IiaE+MWfkQoz1K93/OPVq9/SjqhBCitJTJmlfOKqAWxgBZzwjYzvM7w2glnfd/0nUKAr
         N0Ig==
X-Gm-Message-State: AB4q+uH4aMMYfS/QheyEMTJe7hExiF+qp7AgcBVToWUdEIe6nUgCH9BW
	sghWqQY+PaTkLHAHOf073V2YdM+1NPmrvSHrS3noZVSL4uHBME0M+fA1
X-Gm-Gg: AZFdTZdVpLxuXJLoowp6+HKkut5ijdScAyCU9GSaJffCtYuJ5EcgDNUjSw6U3fceeZh
	e/GnV1ciyaJYdolQ/gE54WvZ9NfLqaGeSgBntILCcvNLyNp9wQWijbOdJVa+Y8F1dZKD1RYkKdW
	RMPDiXUw7GIYxc4t00/PrXsDpPH6UiN4Xsm2NDl6TkwBgdCvRziRBh0n3sDynrZpKwgy5GbvKMk
	MRNVw4XtyE7Sg7VZ1YlkbOdwj8nqqNdrRvoNSp9E6wJCpyWta2jzMH5heVyUgrq7a88LyFmGEND
	pJlPrs8Ddq4l8c03nOIiUTaazDuKjASOEMyVNl4D3yS6hiotipTTxFp+Kr3ytRNDGZHie3HoHPP
	MP771fdTtlmJPg7mfm66d2vm5uuEJFdiZMxyhMUqBsgteRHCpyEVGViYLkA4croxqp2/247RaLh
	i1BPx9YhA1wCdZP2qSbKYx+CiGPfB34EI7Gfq1abBM599ltcvHKT/oulXdAgz6oUZUndcpUO7Mn
	AoparRXTqhqTm7Yl+kICXDznAfBC7ftURbnYZTZ6Y3U4QtY63+Cjkw6+5KlyudhJ53iKO2TZyLn
	fmN9JJ+SafYUhhrVKobxaVjXUrxKecCE/JMwJdmJumPQy9rOg8Wm3nOszrgEhdFR6ZEqgCbHWf6
	YZc1lS1S2
X-Received: by 2002:a05:701b:4518:10b0:1b7:7922:68b8 with SMTP id a92af1059eb24-1c9b5de42edmr2688560c88.5.1797965930042;
        Tue, 22 Dec 2026 10:58:50 -0800 (PST)
Received: from silicon.doe.home ([197.250.83.30])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm33892034c88.9.2026.12.22.10.58.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:58:49 -0800 (PST)
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com,
 lee@kernel.org, Ulf Hansson <ulfh@kernel.org>
Subject:
 Re: [PATCH v2 3/6] pmdomain: zte: Add a zx297520v3 power domain driver
Date: Tue, 22 Dec 2026 21:58:34 +0300
Message-ID: <IN3scuC5RH2QPvucIgh6UQ@gmail.com>
In-Reply-To: <sashiko-outbox-283386@kernel.org>
References:
 <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
 <20261222-zx29usb-v2-3-24b72874c3e5@gmail.com>
 <sashiko-outbox-283386@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPartZU39k-pNRc-TbPaq6fIheQ";
 micalg="pgp-sha256"; protocol="application/pgp-signature"

--nextPartZU39k-pNRc-TbPaq6fIheQ
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: sashiko-reviews@lists.linux.dev
Subject:
 Re: [PATCH v2 3/6] pmdomain: zte: Add a zx297520v3 power domain driver
Date: Tue, 22 Dec 2026 21:58:34 +0300
Message-ID: <IN3scuC5RH2QPvucIgh6UQ@gmail.com>
In-Reply-To: <sashiko-outbox-283386@kernel.org>
MIME-Version: 1.0

Am Dienstag, 22. Dezember 2026, 01:11:02 Ostafrikanische Zeit schrieb sashiko-
bot@kernel.org:

> [Severity: Low]
> Is the dev field in struct zx29_pm_domain needed?  zx29_pd_probe() assigns
> it, but nothing reads it because zx29_pd_on() and zx29_pd_off() log through
> &domain->dev instead.

Ack, I forgot to remove that when I removed the custom devlink

> [Severity: High]
> Can unbinding the driver or unloading the module while a consumer is
> attached cause a use-after-free on zx29_pd?

As mentioned in the patch node, this is a known problem pending a fix in the 
mfd core.

If I temporarily let this pmdomain driver bind to the zte,zx297520v3-socsys 
compatible directly until the Ethernet-related reset driver is added, the 
issue goes away for now. It will come back again when I add a reset driver (or 
anything else in the grab bag of registers that socsys is).

> [Severity: Medium]
> Can registering the provider on dev->parent->of_node without
> GENPD_FLAG_NO_STAY_ON leave genpd->stay_on permanently true?
> 
> When this driver loads as a module after zx297520v3_crm has bound to socsys,
> socsys had no sync_state callback at probe time, so state_synced was never
> created and sync_state was never queued.  of_genpd_add_provider_onecell()
> only writes dev->driver->sync_state via dev_set_drv_sync_state().
> 
> If the domain was powered on at probe time and no consumer of socsys probes
> afterward, of_genpd_sync_state() never runs and genpd_power_off() keeps
> returning early because genpd->stay_on stays true.  The same happens after a
> child unbind and rebind once socsys has already synced state.
> 
> In addition, dev_set_drv_sync_state() performs an unlocked write to
> zx297520v3_crm.driver.sync_state, which is shared across sibling CRM
> instances.  Setting GENPD_FLAG_NO_STAY_ON or handling sync_state in the
> parent MFD driver would avoid sticking stay_on.
To be honest I don't fully understand what Sashiko is saying here. It seems 
that with some probe orders, power domains will remain enabled even if no 
consumer gets activated.

The GENPD_FLAG_NO_STAY_ON description doesn't sound like I want the flag, 
although I can't think of anything that would break either.

--nextPartZU39k-pNRc-TbPaq6fIheQ
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEQxb0tqoFWyeVMl1sPRO8yFRPGiIFAmsqyFobFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMywyAAoJED0TvMhUTxoi/jIQAI94JDlgGmpvqTa6FR/w
pjfSJ8yO+IC7AZF34ZN3L8PxigGHbOLz0dNTLUPk7ryBeNiC8awBcPY7StEL+QQk
ND2Yxw/DjAnhk0Uix1fLg1sDro8mhIsSAvC0zUT47e0xRsy+AiDUIIvyAE8FJEF9
Fv6rWaavEYSi3JuZdC44ZZUrWaw8xGo1DVdV4hknYV16Mo5EpfZC0SeKxERmzQ6I
cRIUqOzIOznsaCyxokfq+sL8IODW9ImyDEedYVQaDpeAi1+PIzPo2Uao4SmOipmp
aoT7j5Y+t3iXW75PUHh10DViRdHvYft9mWHSgypNY1Swe1EBY/9V3W6B810Mu82r
CDpHOhK3zUdqqQg6Xc/2+bfG3cHpuR19Lf95GF0OxqrknDWpxyQqNvWeER4g9ISt
ykFvVCL0k87CoscAB/Kk9k+rAN5ESax3vg14kyEjoyk60wFtKKr5EegELOJXwAbR
y2o9boX2d7UxX7a3vAFWLGXrnMcXY9jtxURBkB7B39Imcij/5oMGZ65tOSFx1ayF
LB5A4SFHYhLUd2IsI0HC3Yz7Hu9l764XZ8+RiVlR/TKz20X4TXfi/F8lSWbK2JSa
hABGVsQOUtVSsI9UhUUDCUa3hOUIdr9wM8JBRnDopiPr5RFLpPnm/eN8ItGKNKWt
JnOPZ3mMYN6oLI59ANv8ytHk
=0dMM
-----END PGP SIGNATURE-----

--nextPartZU39k-pNRc-TbPaq6fIheQ--



