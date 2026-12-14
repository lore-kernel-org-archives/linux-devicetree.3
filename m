Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797212299;
	b=tgM9+ddUw+cNWDkQYAmNhGJbKntWINbVTuKhoH67Rps5z7JxPFYJeNXOJNdJ/GvsuRt7
	 UqAPdZf2ZijML8Hu4Pfcxi0vQ5Nu1yF17pj0y3kXl1lt3kZ5X+J3/JA6TxNFbcjsk9kJo
	 yLUyvARhlqrN8GQod770I5mbjks5A7SZSxLi+W8ELmAVnsBhVVKgKeL19eH5qVAqFcLf4
	 kJ/pUxVC92E2KNZa9DsjC2bUV0tN66/DR12U6vaUHH5kWZnZqoMM/UISAGJ6MyguuBYhx
	 FdsC6hvim6tyI4XK9tE7rp3bCdA/e4qJ2zGkVvZFFAOMrDCYmkPSPzqdUTRw6rZj1dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=99t1PJQXsUEIDvNYlu+9dLeOV7kcbrp8gr1DjYwvj9I=;
	b=xfv7vAb+gGamX/EmX1k596cxerDRjywGQ40l9OooaeICRbbS0VMy+zQk0VCCTc+004Ht
	 JC03/ka9hq+FDVafEj7Si3RJ5W6eluD56VdvnirM6egUrJ+T1wngNQEGhD9KzVcUDPatB
	 +pwEvbUxWPE41jdTTchJ0TzG42MI5zY+Zp0fO1VHyZNhbIxMyDOirvmIdntRvwA7V2+U6
	 4HkYFfxnPrApd9HQT9w354BvoSDRr5GyZ6KnqO5dgKNPpwtGynJ3eWJj5YiGm1SFOlusb
	 JHMv9BYj/po5tKdSMWCORib8DFrrNarYkA6BZ9C44VNd5GGUVp8lMhTc7Ji63kkAo/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cUEW+j8z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA881606A32C
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 01:38:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA881606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cUEW+j8z
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-56020306a65so39891cf.1
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 17:38:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797212298; cv=none;
        d=google.com; s=arc-20260327;
        b=mYhKmDmM0uZyZ89eprCcgZE8WTm2XSZTOeIgPa83ZrxRbmkP/3IKF8T0WWIKB9qXHq
         wpE1UnG0Iw4X2O6FmzIM89yvnl8JI4fhLr5VLyClgM+iZsANM/u8UV5IXXCBw+Lobof1
         mpOM2SxGeHW05YcnouPTOgfFjhQm+ql/JaCnXZqc6S/eIFw0eLbFc9KA625VHpH2vL5L
         8IK0Vbeg4nC8lOfLtYedFKTMJKJmzShoieR1ikzvOV8KIW4BQwpvkmZ0chnssecM59Ih
         xCOPBM+jpT+JpM4TQJnUrJMCbjhWbVZRe9V4DZKqALBU9PYuyCBPLQFCRN2rlcEho5HE
         RgLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=99t1PJQXsUEIDvNYlu+9dLeOV7kcbrp8gr1DjYwvj9I=;
        fh=vSw9Knh7k0LK59gvoQv/KJQiF7eUvk87Q9dDYqlpk/w=;
        b=n5ifeNOgdl6bJ3h742H/ECS+0Z7/tp1YBMpFcCX4K1Egllyb+cq22PHVhxG7lkdYVm
         Fe8LfHDsb+RYOAxicJA6wR7BU2fX8T5+8YzlIQkzMEYV1WLt7Of3UdQLWlNRGZiRFOdT
         oQ0S5emTidtS6lAMXA1FOtG4krQ/UgqFJvWN/paRDTw21mUub/AF7LbdjC5mHLB6Cnw+
         L38JKXm9Ta7OlXcwsijBHzj6E+hodWl+GejDos6D9yKXz4frwnmqyKwfJN8COObhPo6S
         Hd/wk6iCpjArRf31xQxlhHJ1zY00khjAaaaqaCb1blb9fH7i+g7liAX3yw4qtD9m1B+v
         96hQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797212298; x=1797817098; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=99t1PJQXsUEIDvNYlu+9dLeOV7kcbrp8gr1DjYwvj9I=;
        b=cUEW+j8zgvPiURkTKCIuzDqdmrTq3J9qRm89kVZkRcgxxX4/4OlXIItidDhZ7yLIeW
         DxQn0atbc1t0yRtXtMvr9FOZ4+QiNnM5Z0YsHUo0djUNfJhZyYEndhB3AJJvMMmAMLAO
         mZ1vUxVt1TXULMEzY05siYxeT5LsbXZHnclW1x9Qgbqv8XmoLubakERmIjvUs8kvgDbB
         FSnqStr5yJTsxt/qRXjiorTeiFS3ZnterclqClFuGWjHue6FOcNlmTGbeZdQqLKVUG3z
         uk1nYZgdTuVvwi2FkV0ewYrwKpGznt5ynLkei6Zt8w7bnOYa1dvhDPpOyspgiAiLrdFL
         Qftg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797212298; x=1797817098;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=99t1PJQXsUEIDvNYlu+9dLeOV7kcbrp8gr1DjYwvj9I=;
        b=MZj4GEhJvBLGW8o6zZcM+CUpvi6DUAX/aAnAdjbnqTCZoCiYGwCUv6oJUOKvhIMMb7
         G+bFZAa7VHAiPDtviBIVVBzyj1zE6q47EO17ItC6VaGc0cVmicKHgBbrJABzwoRb9kuP
         TUqqMhgYQuchqfC81J6yEJ4H9DWaQYQn7tvV4m0zu/B7TMHVbAfhG09+c+TbotOlQ6+Q
         k3xQcdnbKfQPi+PKVlGVt44KUTFGXb08CuSMnWXnjmo3TfiYi2BCZxKfifPwoOYNfEwH
         RfHhRR+yrc+gM25+bBW0gRBjUdWf0SZT7LWQiM6U2ksAckeb4IW9SNvVT0l/J+QYxxBN
         Ygpg==
X-Forwarded-Encrypted: i=1; AL+hErEf/tfAZ5s3EBMv0EdyLvbbZhReJ5pj6ju0eWrnANbEq5e4W1ilRqtcqQrLIbbeR5qWLclGqGqfwc7G@vger.kernel.org
X-Gm-Message-State: APuU4Z9iZBePyN/Uhcr6qoFFHqDgbSM45Q9yn/GDHPp2AowGMkF1HSna
	zfYQKmo4JRleNbMqJa8HtIuKZYhUmKU0nNMshP4YtOgIx8JtdmVTfOylWP49j4t94b+iGRr9edE
	6OqEWVqjBvGMPGvxnJ9m+Gdi/XDhuRYhysAUJluSm
X-Gm-Gg: AZFdTZekBZDyO+4Y2D2CH5j9dcBwIcNGdUm8PVVXrXfJhk4Syhz1cAclbXH9efNQ1nu
	Xd265G/fk7esnT0zZcn0co/w3U7vzGgiThlaSJc25W6POkQTko+vd9wtPhEQPB3AkSwC3IvML6U
	/s46N/M9vLFDfa+Wn4bXIuevxZ6483k9HiCGCGq4u//gOd9+8wWTkzfwHCBtkIvHGf4dPvZwNKk
	R/aWV7gre30hO1Uu36GLSeQVfJmVFVLoKjxGOG0qVuC1OT3/GgC6HAblQz3QY2xSi6xgOyqLmz0
	AfODe+3e2gLv9AvcGOhmWofrLtUIrcR82k6b8EupYrYU5gYk0t20tmMJkR7VNgawu5JxFpN7oy7
	CmXbIhBp3tMIUIZNZThnhazm2eP9JMc3OO2xQV+8jXb94yKDhDB69bsCdRMjOslVK8g56RrlAqK
	dEVLs=
X-Received: by 2002:a05:622a:1b24:b0:55e:36f3:8152 with SMTP id
 d75a77b69052e-55ea6d32195mr13386251cf.24.1797212297340; Sun, 13 Dec 2026
 17:38:17 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109080126.417161-1-irogers@google.com>
In-Reply-To: <20261109080126.417161-1-irogers@google.com>
From: Ian Rogers <irogers@google.com>
Date: Sun, 13 Dec 2026 17:38:06 -0800
X-Gm-Features: Aa3M54p_3x2lLWLch5P5DUE4ObeCzw6LOUMj0Iq51DSTQfguks3dA9Jbq2q7gG0
Message-ID: <CAP-5=fU8BcGXVUW3J-t+XSR8Yes9TOSopgxiHwnxQKABQgeH6A@mail.gmail.com>
Subject: Re: [PATCH v19 0/3] perf: Add Raspberry Pi AXI PMU driver
To: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Dom Cobley <popcornmix@gmail.com>, Uwe Kleine-Koenig <u.kleine-koenig@baylibre.com>, 
	Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, bcm-kernel-feedback-list@broadcom.com, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	devicetree@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rpi-kernel@lists.infradead.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 9, 2026 at 12:01=E2=80=AFAM Ian Rogers <irogers@google.com> wro=
te:
>
> Motivation & Background
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> Currently, Linux lacks a standard perf-API compatible driver for the
> Broadcom AXI bus-watcher performance monitor blocks on Raspberry Pi
> platforms (BCM2835, BCM2711, and BCM2712). Prior out-of-tree vendor
> solutions relied on custom debugfs nodes and ad-hoc kthreads, preventing
> integration with standard Linux perf tooling (`perf stat`, `perf list`,
> etc.).

Hi,

Friendly ping on this v19 series after five weeks:
https://lore.kernel.org/linux-perf-users/20261109080126.417161-1-irogers@go=
ogle.com/

Current status:
- Patch 1 (dt-bindings) has Rob Herring's Reviewed-by.
- All three patches passed Sashiko review with no issues.
- Dom Cobley tested v19 across BCM2837 (Pi 3B+), BCM2711 (Pi 4),
  BCM2712 C0 (Pi 5), and BCM2712 D0 (Pi 500) on the Raspberry Pi PR,
  and another contributor independently reproduced the v18 multiplexing
  timer starvation on BCM2712 D0 and verified the v19 fix restores the
  100 ms polling cadence:
  https://github.com/raspberrypi/linux/pull/7671

One note: looking at the list archives, Patch 2/3 (145 KB) did not make
it through linux-arm-kernel (likely due to lists.infradead.org's 100 KB
message limit), though it is archived on linux-perf-users/devicetree:
https://lore.kernel.org/linux-perf-users/20261109080126.417161-3-irogers@go=
ogle.com/

Thanks,
Ian
