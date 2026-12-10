Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796892937;
	b=Vsl/CBkpRrn1tYUfGgc0AYeZTSaxoH84Xob+/JnpMCoyyEMrkaqRV8Dz+3cfGPvh8qsz
	 vzVWgz4nb0hJjLyDnGPmPDGzc70Si4MEHWHVxRPtyX38vn3djRojikP0M3Uso3/ntTEUL
	 hiCjdLG+KeXZc6GXLX+iqpm5gkcTKFSupqkOtzkrP8tv/u7tzNmvEJqecXHRx6f1SkeS6
	 tAgIGyGjvncbgqKoIWkTBwNTj0mGXSxu5idwAdmxWck6Vy/6xCQmEuRsprDAEN2OEyiYY
	 YTvbxt1gtQCyHaFn/9AU8yOl8Bq8zJ2UPZdzjlHLOtI6tKrs5Vv4Y+QXswHcxmX/x3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zFVorOji8RLB6rNBHYWUvZADN59ceO8CDwUyickXtzo=;
	b=SUXuv5wzIovLOCqx7GBRCdcXG/aaHVZICh90Q6AbOWdy8rmOYqV2RVZZdble8QbvGdaI
	 rB/nEIaIuqHN1t0ujU20rkaxv7P6+qDhQgYoVRKYh52zzSVhZ0WpShxx3cxMbKoJXMeZ1
	 ERDht9IWZxg57//n1b63D0po4Tm0R+WNbO6HZ0nvsMFeoaRJTt1pQBV8TQ1lQ5LIF5JpM
	 48cz7W7xdwgubdyoSb6EEta102VSm2TCU0WnRg6iZx2m66b552jPB+thw/vby0sjW9vSn
	 +qviX4YxU6+xKb8cmQViaTCC5Bui7I0K4q5xwSuFRySD6fLaqOOe57oR4IsOSEh9F9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=thingy.jp;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=thingy.jp header.i=@thingy.jp header.a=rsa-sha256 header.s=google header.b=UqJsm441;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BEF9606A681
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:55:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BEF9606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thingy.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=thingy.jp header.i=@thingy.jp header.a=rsa-sha256 header.s=google header.b=UqJsm441
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so701052c88.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 00:55:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796892936; cv=none;
        d=google.com; s=arc-20260327;
        b=IhkmyS6KJObXZ2ObxHnzITkkw6qWj0S1Yl+0IhsHxSXgyOMDknHoIJVnAPPBBkmVhp
         xk+SUReRjyT00zXk0cKkdotvHHd45Cwtw75Pgm2Lemznyt4bEUXyFxeHHW/vu7cocECj
         /EbUJ5C2I8mhdSyuzGkIncYFwhS3cnT7De1P2YyTSBFZ1Q90uxFWPp5MUW4v0XGaZtbV
         QpW2K7ldkEctF+46hp1iQftVY4pC0fE15a3d2V69TAvtgIvOacn+cvp/Jh7w1RbJmVeT
         FhzTd5y7NVtVYk3d6FN7xrZexSZMt515A+SLcTGimboISRL+f2H07/zfkAz2Axs0OD0a
         DYAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=zFVorOji8RLB6rNBHYWUvZADN59ceO8CDwUyickXtzo=;
        fh=t8ziQcfHXYulEHv9hYDaIy1aDqTwW68uF9fWtrU8gQc=;
        b=MhPdrnuIngESRuzNBHjXrcofA0kpmZtwlUGWRxHoL7goaTr3UKLiAKu5sI/RcHmFsK
         ixY3tf6akH0AwFbpygy3KloGC2m6QW77BCpZ1yA7O45e3rlAJOnr+lAw+ck2TAhjuqFX
         WFIYnJc90qefdnNf5xYrXdj4nPNBwPTQBF8J1F+/Y8vdgYH2SoSajgtLtNYF9Io/Q7nr
         Ll2cZnTNa7F2n5jZ+uGwqG61iXkivsdRScdEx1riEETsBWIENjAkwQPOFb+YbdgKaYvY
         /3KtcVsDN8g5/TqZBKt3elf8ZwKAvVsC9EA9ovclfkrY6YSrNS3bJ96YYjqN97MDMo4A
         7o8A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thingy.jp; s=google; t=1796892936; x=1797497736; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zFVorOji8RLB6rNBHYWUvZADN59ceO8CDwUyickXtzo=;
        b=UqJsm441QoY0PrF3CCJveffsCPAsgNITIIQ7/pT+FSAPMY1C7j9NwnYC7nUtjUHl7m
         zeojPc4xT7bY2HifiJaD71yn8SfUQbfYL4S+8Ijv7wMpWgdD9Byanq/mDeOaaFwSCCoF
         ZAJNRp9Kg/evH9F7KnvMgPXt2pyMa3TbGWjJE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796892936; x=1797497736;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zFVorOji8RLB6rNBHYWUvZADN59ceO8CDwUyickXtzo=;
        b=DKxarGx9eDFg3oO59sxyWdDc/So9FA42DDAEG5W312fzqSV0EAAZM18Z69qxi7PfC6
         xUdwLjX1CzP6ntdtIUcWjuD8uQYp+c7w/slKcE8Hpja6np1QknCmEySC2qP5/b8oKMUv
         hwwg98mgph+ACueYj9RlCq3tfdgCbp43j6kTHwGUnujBzqB9Jb9d/Xi51FzPS/Om4zVH
         yiEShVq4LaSWLkEOvbk0BMcNOxx41hcmVjLjifOrazUjr2grUJuszQdpisaQnD9V+Mbj
         WJr+PwFXpYCEhvFxUHsIby+OS0FEmqETXB/uIhXDwMn5+zy+9HY4jsKT778ZEU+vUtCw
         6QGQ==
X-Forwarded-Encrypted: i=1; AL+hErHfLeLvFRcURk5LsyL6pgbmBnfuaVvCTmy9BWeiYwpMOjoOYnsS+yv27Mv0pfC9bxGDvRv+6w/cHsT5@vger.kernel.org
X-Gm-Message-State: APuU4Z+QXeUa+LwgpwZeg1gHPqulAxEPvoeaWwA0TdxNQE6xQ3zxbqFe
	bXePItxMrwT10F8qqhE36ylL8WPf+RdtReQ9+rpVbeStBK+cFkQgDDBJKLNy7Evjpdcf/BGA/gc
	Lvm/VyOJJhqOVmR46/MiU5IUw8X1jWEoS5WnqMA/w7w==
X-Gm-Gg: AZFdTZftBBda6UmpZzGKstTcdizrpF4gW3Kw+f9GV7ANPsEKnAIijQtR+m/w7YW1Lvj
	Dhzb5n6o4MwIoCctJyQYr8iniuYxsdJh+Zi+B9tHeNC4FDMkCiv0vQheqvZARF7k/Spz4VfUobS
	gyH+nGksmbwD9IOfICS6S/KfrDdwoF8IKf/tBv9rUdhxynvN5rbvXGyZSxS4ADxNI5UX1yC+JJd
	k/PC/RhVBbimoaoZ960TyKx3pJms/2CLDwf/skRIaqdt6hx/TJeELdYmpJDilovVl62Vpqoi/eT
	2pTBxeflGruct2GcMXM5+SASWoNuOajaSTPVaM2UpUgFDxd4ccxVX5+caBhme+szHyZ6Ich+Aqo
	G5ZOQIun8qUraEH9Z0o17WjLGc4o6NNSpgf+OTez6CRJdVc239c7Yw/fx4J4=
X-Received: by 2002:a05:701b:2815:b0:1b5:5fe5:78d1 with SMTP id
 a92af1059eb24-1b5fe8139f3mr4470019c88.11.1796892935717; Thu, 10 Dec 2026
 00:55:35 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210085155.7-1-emfox@debian.org> <20261210085155.7-3-emfox@debian.org>
In-Reply-To: <20261210085155.7-3-emfox@debian.org>
From: Daniel Palmer <daniel@thingy.jp>
Date: Thu, 10 Dec 2026 17:55:24 +0900
X-Gm-Features: Aa3M54qMshVGg8XZkrUEsfMDx7NfHCZJuW9o6B8rETvXEc8cJievi-nQPdciHWk
Message-ID: <CAFr9PXn_ofCNYdMWqA731izLX4KmJH7i-yFSiZSxot2qRj_Jcg@mail.gmail.com>
Subject: Re: [PATCH 2/2] watchdog: mstar: add the M7642 watchdog
To: Emfox Zhou <emfox@debian.org>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Romain Perier <romain.perier@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-watchdog@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Emfox,

On Thu, 10 Dec 2026 at 17:52, Emfox Zhou <emfox@debian.org> wrote:
> + *     0x00    byte, write 1 to load the counter
> + *     0x10    u16, timeout in ticks, low half
> + *     0x14    u16, timeout in ticks, high half

Looks a lot like:

drivers/watchdog/msc313e_wdt.c
The stuff we did manage to get mainlined so far is called msc313e
because that's the chip I was working on.

Thanks,

Daniel
