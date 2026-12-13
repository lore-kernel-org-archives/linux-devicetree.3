Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198531;
	b=p4wiYlYY6NUwUGFEzAmKUjTROB11F/EgIY2laGb0+JAzLkhhbo5Z8pd5hrRGQjc/gwJx
	 pYY89x2PlTD2wkahnBqrrGxQzT4M+7GmdLiW1Ej3ISNdG4YWmlc8nxWxEOhuRF//V0Gfl
	 4jfX4LLeE5fYIjNr4wd64ZEP6JxGzmyjjKjXDUG56QcM0ds3TFcqHywZdrK79hcMdsYTH
	 9NtdWItfNRZwzNpJMVGR1t+ndsIvyn8mQMr5W7ti7+Mx+XOSgZZ1g5rnp4SkRH6EYomC/
	 CDBHm7zwezuc6kl0ivv/QgzpMdLE5tXFW3WarbPnjIn+JmDY8BY1LTmciSHYn8bl7iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wye8vx5RtvyfNGwV53Xe41kmLWnqqzj7TAGIeMkuGgI=;
	b=y5wsbB+8+IoDhKrP5NuZOOLvWMLQwKTR80lFq7fJP8Yo7LxA7d2YKSLjbpeS2mjh1CIy
	 boL5qVB8suj0WmSaMHzFrWhpYwM011WCBsIFv8sc7FR8Wac0WK8TmHsGTEKuykSesZMg5
	 6QhcTKq+0Ad2d6BjNw74WYPF0nyDqLzqgk6GZP2ZTHNtFzjHqskbviMIBo74Rj49UHOhP
	 0iIVjuWsPIv7z5hpewyH5xvqEwKi/lYjJzFVLttPDnDnxh8Dh9ma9+87R2+DHQIe/n5Jc
	 RZ3JGKr1xmTcSRmsCOxAGIc9w9KwAqEE8XJ3khJCWVitA72TPC/UqCcWd3w7rtQnd7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FDG4pxlH;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D7A1606A327
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 21:48:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D7A1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FDG4pxlH
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6c413d329b5so1548705a12.0
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 13:48:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797198530; x=1797803330; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wye8vx5RtvyfNGwV53Xe41kmLWnqqzj7TAGIeMkuGgI=;
        b=FDG4pxlHnebTOZMZC4Gr2A6A+LR0ljiQlheG2Z0r7tKEOi38P7TLdaWBKqFAQf5B4x
         NLYvvx9AVG/EEChPY9dM6q2dmMHcRsV52nPRw8FPlOGCVwfSzfPjvPJJinEBbvSJmVq7
         l3XQ8Kb8qRrZggx/uK4c0nG/HwnAifvNzKUsPjFScShbDieDGJCQuFYrSCLisT1ccRnq
         A4u06fDCF2cqYauLQRAse+1H4bkdiV6xD10+h6J53oKlT/h2c6yG3pZa2Sz6eUcee0yv
         7kS118MetFLcXFakQ2fPlaTtSeopjxsy4DAr63pj7sTziYfxrR7/ux87J39OVLzcXq0z
         plnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797198530; x=1797803330;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wye8vx5RtvyfNGwV53Xe41kmLWnqqzj7TAGIeMkuGgI=;
        b=l6FYHA/HhBlnMnulsjkkOtdQRt1Vtk7pzIvb1uedVI9iP7SvNV/3UHmV9eLTIaEc7N
         Oav+lm1dRDRwLjUFx6Nl+2HDqvXimuDFgYHiR+tOBA6M07dBQXMKWKMDc2eu2OyvuWg6
         4BCbSibffxabeGP9ZzTh5VYv3c2LRrUio/ui6BEzfbY3Ij8BQf/fDhwCitOkAmmNrKcP
         PcH6ENeMfe28yq3+6ceyd7YvqHp+uITxGUKRvyzrOU9vEfuAxXeR11McIVFAeXEjjpn2
         5KauZEvZiCMApFssbl9lF9EZ21tPhaR7vIScownpmRcYom3fUbLa0gsCDkNj6uLvqxG3
         aeNg==
X-Forwarded-Encrypted: i=1; AL+hErF9gfGLqQtNLUnozdRwul7WFZp/m4UyVy4L1/MBVXdzJYBhbdEFTKxKb4I/Jel8OKDKo04K71wgeVw+@vger.kernel.org
X-Gm-Message-State: AB4q+uGwl+3ZQpsPxwYg3gm9gzi2OFrDFX0uu3d7KX3gCUB4nSAqEJqk
	0Unh3pd6gMc0sOkr6Zp0a83WBIXtfFlfgWBY906dct0mZvaJ+FNQeiseaif9qff1
X-Gm-Gg: AZFdTZdBYhiO/VIXVJQv6vKHzH3AGz/AEeDiorl19I+6SwNZGRHP3OVYtqW9XVNDj1M
	jCbzJrjt0Cwugpfjm3asL0m135jB8t+Mk1mfrg/Z9VebzIYylycZj0tl/mL7Qq5Yx+2vKAU8b+P
	Bv0kQMLiI4C1JPWDcFw5eGR8k67gM12G9hroypazSYDb6DSNia9Fb3H72if0zYRLa5tmKBgbh9A
	OBmL7KAc+do7scPDH4OU8bRyHIHercSvibXO/JgSwEGrU/h0VePpy7bMHGVbf3MIKj4WHN9/PD/
	fNvTEL+xWn5vuOyArNaDbwkSOFtdXk8S+rUF+lcOIv4kXh8cA1gIZ3AajBA24Gc4x9nyH8CBPBd
	Xka8DlgCvUHov1p2CSSMp8/Ooi3Zu1B5W3+Q+527NOtn29E7qmmY77aCVQhl88iJwAfIaeh6cJP
	JeZFMTovcz59ZQFDoJxAp/BoPkdJrcrkLVV5C9YN8jRS0Jo3heRRgr61ineUawxk4zn2pzH3wOB
	yWXnLPL/0R7529tRh73JC1+cqVRzB+kEmb99pcgtznCAsup2IRLapwgThLMzDBOQrQfAKTuxmgF
	ee3kf8tVRlb0h7VQXRAuGdQ50ruBNO+fZvtvK2j6REZ4KuI=
X-Received: by 2002:a05:6402:1955:b0:6c5:dff7:4f1c with SMTP id 4fb4d7f45d1cf-6c5dff75385mr383747a12.15.1797198529591;
        Sun, 13 Dec 2026 13:48:49 -0800 (PST)
Received: from localhost.localdomain ([195.155.168.196])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d5331cesm1464689a12.19.2026.12.13.13.48.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:48:47 -0800 (PST)
From: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	Joshua Crofts <crofts@kernel.org>
Subject: Re: [PATCH v4 2/2] iio: proximity: add Imagis ISG5320A SAR sensor driver
Date: Mon, 14 Dec 2026 00:48:44 +0300
Message-ID: <20261213214843.2830338-2-tadilhusrev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206234409.0ac7d635@jic23-hlaptop>
References: <20261206234409.0ac7d635@jic23-hlaptop>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sun, 6 Dec 2026 23:44:09 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

Thanks for the review. v5 is out; what it picks up from your comments,
and what is still open, below.

Done in v5:

> Any reason to not just make buf __be16 and be able to use
> be16_to_cpu() as well as making it obvious what the data type is.

Done, in both isg5320a_initialize() and isg5320a_read_sample(): the
bulk-read buffers are __be16[] and the fields are set with
be16_to_cpu(). <linux/unaligned.h> is dropped.

> 	for (unsigned int tries = 3...
> Might as well make the scope of that obvious.

Done.

> Also the need to check there is an irq.

Done: probe() now rejects client->irq <= 0 with dev_err_probe() before
the chip is powered and calibrated, so a device instantiated through
the i2c_device_id table cannot pass irq 0 to
devm_request_threaded_irq().

The synchronize_irq() in the events shutdown you liked is still there,
and events_off() now also keeps the state and the runtime PM reference
on an IRQFUNC-disable error so a retry is not short-circuited.

Also in v5, power management is now runtime-PM only: the chip is left as
it is over system sleep (RUNTIME_PM_OPS() alone, no
DEFINE_RUNTIME_DEV_PM_OPS()), which matches the vendor and lets an
enabled grip event still wake the system. I tested that on the device
(probe/bind, runtime suspend/resume, raw reads and grip events with the
exact code; the runtime-PM-only behaviour over an s2idle cycle on the
device).

Still open (I did not want to hold v5 on these; planned for the next
revision unless you would rather I respin):

> For some of the corners of error handling it may not be worth trying
> to paper over them. If we have to reset the device to recover that is
> fine.

Agreed in principle. Could you point me at the corners you have in
mind? Most error paths already just propagate the regmap error; the
chip is re-run through reset + initialize + mode_normal on the next
bring-up, so "reset to recover" is the existing model. I am happy to
drop any handling that only papers over a transient bus error.

> I'd be tempted to use the __must_held() marking for the function
> rather than runtime checks for this.

read_irq_status() still uses lockdep_assert_held() in v5. I can switch
it to __must_hold(&data->lock) if you prefer the static annotation over
the runtime check; I kept the runtime check for now so the lock-not-held
case is caught without sparse.

> Not sure I like the getting two references part of this ...
> Go back to old style manual handling of the pm state for this one.
> That may also mean manual unlocking depending on how you do it.

Not reworked in v5. I will switch events_on()/events_off() to manual
pm_runtime_get_sync()/put handling (with manual unlock) in the next
revision rather than the PM_RUNTIME_ACQUIRE_AUTOSUSPEND() +
pm_runtime_get_noresume() pair, so there is a single explicit reference.

Thanks again,
Adil
