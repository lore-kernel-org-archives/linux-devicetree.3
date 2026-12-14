Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281690;
	b=W2ft68ue+YgfUixdVm4dZhVxwoCe1hraxheKppgOAkQa6KCo0LTQ73lvS+uysVhexIq+
	 q+PHCPTgKADukBplke0AOiiiuQqgOgydmfjbG21UHR4HNxxQVEzZfC+Dk1uwl1TZ6ynAO
	 /aQOlc5P6bfG8hPFrGqGg+bJycljJTiPxduN3gj9DSGF0geAqH51aT/OzYaPPD6LARCea
	 uhf1INjWXJseeDQmCLsKSjQ8vnnfU6Pe5mLTsWX43IPcsxXUJgr/PLzuW/jrv9b4meqIw
	 LLU1pgeUcWIP0FRkVSzsaZf2FPT10yaX1kdo1gFeUIYZOSq2LJj9I1L0LUfkqaG84Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UoGCXtY31qQRDc0rYgWZzqHe3Uu3RO2vsvjCKnpNY9I=;
	b=UtsXa7CmDvDxYUfwoSfqPi7KsZm6pIfknW36Nse5ZgOxlu2yjXE5pKuZreGVg3U75GKE
	 5PSE8U7nrqH3JencAXE/qh58wbQyOBfJvpRYHL+vcmW8N3Rxn/fhvrz9p5ZQEZSlZokM1
	 NiXAL0hmD1t1u7cJHt+FQOzD4f9kcU8NS7LRopR+lASZecU6kJ97Nhcs1PtqVO1xrQasu
	 rLg4gmo/Eq/O2Ba8mChfmjq1+nnqh2VluupHOx9Fn6c7OBmj7SvgM4uDWY5z/x5+nVfPp
	 EofOPp9E0+9O1Gm1PIW/144cZIOwesIJn6vkcLUdH0JhBpEHZMXT/3kVTLyWTRjiqhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P91RaZjp;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF18D606A33E
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 20:54:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF18D606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P91RaZjp
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so630055e9.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:54:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797281688; x=1797886488; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UoGCXtY31qQRDc0rYgWZzqHe3Uu3RO2vsvjCKnpNY9I=;
        b=P91RaZjp5tkQMesoWa2BcsTvZGPvikGiADW1l6je6r3pFtSV/6vwXvmSVY6rSNYlSm
         Ywnf3vdM4/tMd9iarbRsiB9SfFWlejTq2zVIBYnrU0rPIjZiJeRvKa1J3131gVC0JDaj
         vNGNxl/NtS/kYm4wG/9oHUc8DmRCb9aMEmL+YKc9SYCXTOpC0hVXpPGP+2fmxY/w1dQJ
         2gdvzCPcdPWzffyE0BwUhatT+mOOtD/1KVPggHonzhtcvZe1e3fr8sphE4TZhAUHmwGB
         s15ZfpCs0+kFn0W7mEl2LqzQaS+hgAUQ8nNWgiskTSvxDo116kSk8zDqIK0+sI2rzOzv
         xopA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797281688; x=1797886488;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UoGCXtY31qQRDc0rYgWZzqHe3Uu3RO2vsvjCKnpNY9I=;
        b=ZW7tDksGIN2lCQGTImTMz29y6T0/vIjKOv08A2cnLCt+fBVWwurHpGmvMyU30Gv219
         M5HVCdQlkK7dhWSGIaaDptwQgHRC05m0n9sWuaCUtqMADkNLTMQQRyqj2QbegYvZp/aC
         Lppn8lpqxWcKhk1AcML3W2o13eJjsZP86OFI+ISgMhErtV3Ymdub7ogvnOXbN08WsvtD
         LJpHCPA5fp9njIUQRKX13ewv2WVWcuf6gFmbPOFufg3ge6B9qtQIAmlk6WrYBy0xlb+C
         PHUStn3bY2VsdvlCxeRl4VsVWZSUi6xkUhLxggilWVcQL0dum9xkp6jTFtoKXwURWpi9
         9Tfw==
X-Forwarded-Encrypted: i=1; AL+hErFy3w54PgxfsaKmx34MQdJ5AyL03N7UqGjZlpWZNcRUdWN/nX3GTHHUZQVtC4uXGlJ02rW2OPMIEsYx@vger.kernel.org
X-Gm-Message-State: APuU4Z+xcWD6KKzsYhcoXtl+dMo1I7uzNUF3tI4OJPkX78NgPKVDJRPB
	9vxNzK4m6zEFeczQvB7mZIUHwX3W0jbKDPqFzSKuhIpV5JQ3AcSmu0Q=
X-Gm-Gg: AZFdTZfQTwhtb9nIiQysvKpA26CBfGKpNj4W1vr442VW1NkcLQIK1P9Vxyca5LydaXm
	9/GRcUATk2N7V6jV+udypBlqGcnGn/IYzPWJN7OP6beMMKCYEKQvBZerrlUPr7Z3aWdTRs1pds7
	fCUQCqQ3WY8Wf+tgTl8lDiVF/aRfxU7j2bqmXQ0ROzf6oBKW/qRJUxI7GZ09dFuKt+9TYKwjOmA
	a+InQzdnFTqMKqWpPVE+weslIfM25rSKjob23utTYZnrjh9RsX2LKxK/el1crPF8EARYaBjqplJ
	X0EEMSiwDRFP8CBgpR3zKssHrcVYdceXmHJTR09+CkkYYUMyvDn7kg1WEOw33UVZyNcCEHwwC9w
	1penU4nhtt0q3TxH+zE27wAjrEy1gtehNRStx72+lNjJxmDFrkYZs+ho9XxCoagDd50bb+F2J5P
	iMCkNDoMoIf7hlxmzZM+WZXCbH0diZr11Rg3kdlv+CP8WULY9GbV01yELuLvVc8AhBDMh64L0c8
	YFzzaRoADdsPuzw86SM9KrTVD32QKqxtVgQjoO1AhYtsjMBzuj9Q9TA2wCxQJPyjnH75nPRtz5k
	J/ZzSn984a1rlL2eBwYgfZNn67fxEVeZmpXprBLEEDZEMiuheiTUJYNOqrQPCWiF4AgS9ooB
X-Received: by 2002:a05:600c:620a:b0:4bc:549a:d50 with SMTP id 5b1f17b1804b1-4bc549a0ec0mr100708965e9.17.1797281688132;
        Mon, 14 Dec 2026 12:54:48 -0800 (PST)
Received: from gm-5411 ([193.207.92.227])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd80859f15sm53162835e9.0.2026.12.14.12.54.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:54:47 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: andy.shevchenko@gmail.com
Cc: brgl@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	emanuele.ghidoli@toradex.com,
	francesco.dolcini@toradex.com,
	francesco@dolcini.it,
	gianfranco.mariotti94@gmail.com,
	krzk+dt@kernel.org,
	linusw@kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mwalle@kernel.org,
	robh@kernel.org
Subject: Re: [PATCH v2 4/5] gpio: fxl6408: Add pull-up and pull-down bias configuration
Date: Mon, 14 Dec 2026 21:54:39 +0100
Message-ID: <20261214205439.141980-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <CAHp75Vd7eSK2ArEThxbrPY-wSOfNZR7MKjCcxURoW_Xe-KH9UQ@mail.gmail.com>
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-5-gianfranco.mariotti94@gmail.com> <CAHp75Vd7eSK2ArEThxbrPY-wSOfNZR7MKjCcxURoW_Xe-KH9UQ@mail.gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello Andy,

On Mon, Dec 14, 2026 at 07:30:35PM +0200, Andy Shevchenko wrote:
> On Mon, Dec 14, 2026 at 7:06 PM Gianfranco Mariotti
> <gianfranco.mariotti94@gmail.com> wrote:
> >
> > The FXL6408 and PI4IOE5V6408 GPIO expanders provide per-pin programmable
> > pull-up / pull-down resistor selection (register 0x0d) and enable
> > control (register 0x0b).
> >
> > Expose both registers in the regmap access tables and wire up the
> > gpio-regmap .set_config callback to support PIN_CONFIG_BIAS_DISABLE,
> > PIN_CONFIG_BIAS_PULL_UP, and PIN_CONFIG_BIAS_PULL_DOWN.
> 
> Ah, I don't think this is the right path to go. The proper one is to
> consider this as a pin control + GPIO I believe. We already made a
> mistake with gpio-pca953x to not converting it to pin control at a
> time, and now the burden is much higher.

I used .set_config here because gpio-regmap recently added it in commit
ab91ecbc3224 for this purpose, and the chip is a pure 8-pin GPIO
expander with no pinmux or alternate functions, only pull-up and
pull-down resistors.

Since gpiolib already handles GPIO_PULL_UP and GPIO_PULL_DOWN flags from
DT consumers, hogs, and userspace directly through .set_config,
registering a full pinctrl device and adding pinctrl DT bindings seems
like a lot of overhead for just three bias settings.

Thanks,
Gianfranco
